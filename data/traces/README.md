# Trace directory layout

The repository includes synthetic traces so the project works immediately.

## Included
- `synthetic_train/`
- `synthetic_test/`

## Add your own public traces
Create directories such as:
- `fcc/`
- `norway/`
- `pensieve/`

Supported formats:
- CSV with column `bandwidth_mbps`
- TXT / LOG with one bandwidth value per line
- JSON containing a list of numeric values
