@echo off

echo === numbers ===
python .\src\main.py --output .\tests\out\numbers.xml < .\tests\config\numbers.conf

echo === arrays ===
python .\src\main.py --output .\tests\out\arrays.xml < .\tests\config\arrays.conf

echo === tables ===
python .\src\main.py --output .\tests\out\tables.xml < .\tests\config\tables.conf

echo === comments ===
python .\src\main.py --output .\tests\out\comments.xml < .\tests\config\comments.conf

echo === constants ===
python .\src\main.py --output .\tests\out\constants.xml < .\tests\config\constants.conf

echo === operations ===
python .\src\main.py --output .\tests\out\operations.xml < .\tests\config\operations.conf

echo === nested_expr ===
python .\src\main.py --output .\tests\out\nested_expr.xml < .\tests\config\nested_expr.conf

echo === example_server ===
python .\src\main.py --output .\tests\out\example_server.xml < .\tests\examples\example_server.conf

echo === example_game ===
python .\src\main.py --output .\tests\out\example_game.xml < .\tests\examples\example_game.conf

echo === example_greenhouse ===
python .\src\main.py --output .\tests\out\example_greenhouse.xml < .\tests\examples\example_greenhouse.conf

echo === error_syntax ===
python .\src\main.py --output .\tests\out\error_syntax.xml < .\tests\error\error_syntax.conf

echo === error_number ===
python .\src\main.py --output .\tests\out\error_number.xml < .\tests\error\error_number.conf

echo === error_unclosed ===
python .\src\main.py --output .\tests\out\error_unclosed.xml < .\tests\error\error_unclosed.conf

echo === error_undefined ===
python .\src\main.py --output .\tests\out\error_undefined.xml < .\tests\error\error_undefined.conf

echo === error_redefine ===
python .\src\main.py --output .\tests\out\error_redefine.xml < .\tests\error\error_redefine.conf

echo === error_duplicate_key ===
python .\src\main.py --output .\tests\out\error_duplicate_key.xml < .\tests\error\error_duplicate_key.conf

echo === error_division ===
python .\src\main.py --output .\tests\out\error_division.xml < .\tests\error\error_division.conf

echo === error_mod_zero ===
python .\src\main.py --output .\tests\out\error_mod_zero.xml < .\tests\error\error_mod_zero.conf

echo === error_operand ===
python .\src\main.py --output .\tests\out\error_operand.xml < .\tests\error\error_operand.conf