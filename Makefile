PYTHON ?= python3

.PHONY: test stats figures blind-kit

test:
	$(PYTHON) -m pytest -v

stats:
	$(PYTHON) -m analysis.stats_pipeline --run-dir runs/combined-v1-v2-deepseek

figures:
	$(PYTHON) -m analysis.figures --summary runs/combined-v1-v2-deepseek/summary_tables.json --lang en --slide

blind-kit:
	$(PYTHON) -m analysis.human_coding_kit --export runs/combined-v1-v2-deepseek --n-memos 10 --n-thoughts 10 --n-forced 10
