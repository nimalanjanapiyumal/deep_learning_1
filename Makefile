PYTHON ?= python

setup:
	$(PYTHON) -m pip install --upgrade pip
	$(PYTHON) -m pip install -r requirements.txt
	$(PYTHON) -m pip install -e .

sample-data:
	$(PYTHON) scripts/create_sample_data.py

train:
	$(PYTHON) scripts/train_ppo.py --config configs/small_demo.yaml

evaluate:
	$(PYTHON) scripts/evaluate_all.py --config configs/small_demo.yaml

test:
	pytest -q

dashboard:
	streamlit run dashboard/app.py
