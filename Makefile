PYTHON   := python
MAIN     := ./src/main.py
OUT      := ./tests/out
CONFIG   := ./tests/config
EXAMPLES := ./tests/examples
ERROR    := ./tests/error

TARGETS := \
	run-numbers \
	run-arrays \
	run-tables \
	run-comments \
	run-constants \
	run-operations \
	run-nested-expr \
	run-example-server \
	run-example-game \
	run-example-greenhouse \
	run-error-syntax \
	run-error-number \
	run-error-unclosed \
	run-error-undefined \
	run-error-redefine \
	run-error-duplicate-key \
	run-error-division \
	run-error-mod-zero \
	run-error-operand

.PHONY: run $(TARGETS) clean

run: $(TARGETS)

run-numbers:
	@echo "=== numbers ==="
	$(PYTHON) $(MAIN) --output $(OUT)/numbers.xml < $(CONFIG)/numbers.conf

run-arrays:
	@echo "=== arrays ==="
	$(PYTHON) $(MAIN) --output $(OUT)/arrays.xml < $(CONFIG)/arrays.conf

run-tables:
	@echo "=== tables ==="
	$(PYTHON) $(MAIN) --output $(OUT)/tables.xml < $(CONFIG)/tables.conf

run-comments:
	@echo "=== comments ==="
	$(PYTHON) $(MAIN) --output $(OUT)/comments.xml < $(CONFIG)/comments.conf

run-constants:
	@echo "=== constants ==="
	$(PYTHON) $(MAIN) --output $(OUT)/constants.xml < $(CONFIG)/constants.conf

run-operations:
	@echo "=== operations ==="
	$(PYTHON) $(MAIN) --output $(OUT)/operations.xml < $(CONFIG)/operations.conf

run-nested-expr:
	@echo "=== nested_expr ==="
	$(PYTHON) $(MAIN) --output $(OUT)/nested_expr.xml < $(CONFIG)/nested_expr.conf

run-example-server:
	@echo "=== example_server ==="
	$(PYTHON) $(MAIN) --output $(OUT)/example_server.xml < $(EXAMPLES)/example_server.conf

run-example-game:
	@echo "=== example_game ==="
	$(PYTHON) $(MAIN) --output $(OUT)/example_game.xml < $(EXAMPLES)/example_game.conf

run-example-greenhouse:
	@echo "=== example_greenhouse ==="
	$(PYTHON) $(MAIN) --output $(OUT)/example_greenhouse.xml < $(EXAMPLES)/example_greenhouse.conf

run-error-syntax:
	@echo "=== error_syntax ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_syntax.xml < $(ERROR)/error_syntax.conf

run-error-number:
	@echo "=== error_number ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_number.xml < $(ERROR)/error_number.conf

run-error-unclosed:
	@echo "=== error_unclosed ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_unclosed.xml < $(ERROR)/error_unclosed.conf

run-error-undefined:
	@echo "=== error_undefined ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_undefined.xml < $(ERROR)/error_undefined.conf

run-error-redefine:
	@echo "=== error_redefine ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_redefine.xml < $(ERROR)/error_redefine.conf

run-error-duplicate-key:
	@echo "=== error_duplicate_key ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_duplicate_key.xml < $(ERROR)/error_duplicate_key.conf

run-error-division:
	@echo "=== error_division ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_division.xml < $(ERROR)/error_division.conf

run-error-mod-zero:
	@echo "=== error_mod_zero ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_mod_zero.xml < $(ERROR)/error_mod_zero.conf

run-error-operand:
	@echo "=== error_operand ==="
	-$(PYTHON) $(MAIN) --output $(OUT)/error_operand.xml < $(ERROR)/error_operand.conf

clean:
	rm -rf $(OUT) ./src/__pycache__ ./__pycache__