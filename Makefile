include .env

train:
	python3 src/train.py

dvc-setup:
	bash scripts/dvc-setup.sh