include .env

train:
	python3 src/train.py

dvc-setup:
	bash scripts/dvc-setup.sh

dvc-stage-add-train:
	dvc stage add \
		-n train \
		-d src/train.py \
		-d data/winequality-red.csv \
		-o models/model.joblib \
		-M metrics.csv \
		python3 src/train.py
