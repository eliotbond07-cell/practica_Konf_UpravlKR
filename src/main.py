import argparse
import math
import operator
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

from lark import Lark
from lark.exceptions import UnexpectedEOF, UnexpectedInput

EXIT_OK = 0
EXIT_ERROR = 1

GRAMMAR = r"""
start: statement*

?statement: let_stmt
          | value

let_stmt: "let" NAME "=" value

?value: number
      | ref
      | array
      | table
      | expr

number: NUMBER
ref: NAME
array: "#(" (value ("," value)*)? ")"
table: "table" "(" "[" (entry ("," entry)*)? "]" ")"
entry: NAME "=" value
expr: "|" OPERATOR value value "|"

OPERATOR: "+" | "-" | "*" | "/" | "mod"
NUMBER: /[+-]?\d+\.?\d*[eE][+-]?\d+/
NAME: /[_a-zA-Z]+/
COMMENT.2: /(?<![^\n])[ \t]*\*[^\n]*/
WS_INLINE: /[ \t\r]+/
NEWLINE: /\n/

%ignore COMMENT
%ignore WS_INLINE
%ignore NEWLINE
"""

OPERATIONS = {
    "+": operator.add,
    "-": operator.sub,
    "*": operator.mul,
    "/": operator.truediv,
    "mod": operator.mod,
}


class ConfigError(Exception):
    """Ошибка при вычислениях"""


def fail(token, message):
    """Выбрасывает ConfigError с указанием строки и сообщения ошибки"""
    raise ConfigError(f"строка {token.line}: {message}")


def eval_number(node, constants):
    """Преобразовывает строку в число"""
    return float(node.children[0])


def eval_ref(node, constants):
    """Возвращает значение константы"""
    token = node.children[0]
    if token not in constants:
        fail(token, f"константа '{token}' не определена")
    return constants[token]


def eval_array(node, constants):
    """Преобразовывает массив в список на Питоне"""
    return [evaluate(child, constants) for child in node.children]


def eval_table(node, constants):
    """Преобразовывает словарь в словарь на Питоне"""
    result = {}
    for entry in node.children:
        name, value_node = entry.children
        if name in result:
            fail(name, f"повторный ключ '{name}'")
        result[str(name)] = evaluate(value_node, constants)
    return result


def eval_operand(node, constants, token):
    """Вычисляет операнд"""
    value = evaluate(node, constants)
    if not isinstance(value, float):
        fail(token, "операнды вычисления должны быть числами")
    return value


def eval_expr(node, constants):
    """Вычисляет выражение, записанное в префиксной форме"""
    token, left_node, right_node = node.children
    left = eval_operand(left_node, constants, token)
    right = eval_operand(right_node, constants, token)
    try:
        result = OPERATIONS[token](left, right)
    except ZeroDivisionError:
        fail(token, "деление на ноль")
    if not math.isfinite(result):
        fail(token, "результат вычисления слишком велик")
    return result


HANDLERS = {
    "number": eval_number,
    "ref": eval_ref,
    "array": eval_array,
    "table": eval_table,
    "expr": eval_expr,
}


def evaluate(node, constants):
    """Вычисление"""
    return HANDLERS[node.data](node, constants)


def run_let(node, constants):
    """Выполняет объявление константы"""
    name, value_node = node.children
    if name in constants:
        fail(name, f"константа '{name}' уже определена")
    constants[str(name)] = evaluate(value_node, constants)


def run_program(tree):
    """Выполняет все операции"""
    constants = {}
    values = []
    for node in tree.children:
        if node.data == "let_stmt":
            run_let(node, constants)
        else:
            values.append(evaluate(node, constants))
    return values


def add_array(parent, items):
    """Добавляет массив в родительский элемент array"""
    element = ET.SubElement(parent, "array")
    for item in items:
        add_value(element, item)


def add_table(parent, items):
    """Добавляет словарь в родительский элемент table"""
    element = ET.SubElement(parent, "table")
    for name, item in items.items():
        entry = ET.SubElement(element, "entry", name=name)
        add_value(entry, item)


def add_value(parent, value):
    """Добавляет элемент в XML дерево"""
    if isinstance(value, dict):
        add_table(parent, value)
    elif isinstance(value, list):
        add_array(parent, value)
    else:
        element = ET.SubElement(parent, "number")
        element.text = repr(value)


def build_xml(values):
    """Строит XML дерево"""
    root = ET.Element("config")
    for value in values:
        add_value(root, value)
    return root


def write_xml(root, path):
    """Записывает XML дерево в файл"""
    ET.indent(root, space="  ")
    target = Path(path)
    target.parent.mkdir(parents=True, exist_ok=True)
    tree = ET.ElementTree(root)
    tree.write(target, encoding="utf-8", xml_declaration=True)


def translate(text):
    """Переводит текст конфигурационного языка в XML дерево"""
    parser = Lark(GRAMMAR, parser="lalr")
    tree = parser.parse(text)
    return build_xml(run_program(tree))


def format_syntax_error(error, text):
    """Формирует сообщение об ошибке синтаксиса"""
    if isinstance(error, UnexpectedEOF):
        return "синтаксическая ошибка: неожиданный конец ввода"
    context = error.get_context(text).rstrip()
    return (
        f"синтаксическая ошибка: строка {error.line}, "
        f"столбец {error.column}\n{context}"
    )


def read_input():
    """Считывает ввод в кодировке UTF-8"""
    data = sys.stdin.buffer.read()
    return data.decode("utf-8-sig", errors="replace")


def parse_args(argv):
    """Парсит аргументы командной строки"""
    arg_parser = argparse.ArgumentParser(
        description="Переводит конфигурационный язык из ввода в файл XML"
    )
    arg_parser.add_argument(
        "-o", "--output", required=True, help="путь к XML файлу вывода"
    )
    return arg_parser.parse_args(argv)


def main(argv=None):
    """Запускает программу"""
    args = parse_args(argv)
    text = read_input()
    try:
        root = translate(text)
        write_xml(root, args.output)
    except UnexpectedInput as error:
        print(format_syntax_error(error, text), file=sys.stderr)
        return EXIT_ERROR
    except (ConfigError, OSError) as error:
        print(f"ошибка: {error}", file=sys.stderr)
        return EXIT_ERROR
    return EXIT_OK


if __name__ == "__main__":
    sys.exit(main())