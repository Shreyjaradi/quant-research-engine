"""
tests/test_scaffold.py
Smoke test — verifies the project scaffold is intact.
Real tests are added sprint by sprint.
"""


def test_imports():
    """Verify all package folders are importable."""
    import data
    import signals
    import global_sync
    import factors
    import execution
    import backtest


def test_config_exists():
    """Verify config.yaml is present and parseable."""
    import yaml
    from pathlib import Path

    config_path = Path(__file__).parent.parent / "config.yaml"
    assert config_path.exists(), "config.yaml not found"

    with open(config_path) as f:
        config = yaml.safe_load(f)

    assert "data" in config
    assert "signals" in config
    assert "backtest" in config
    assert config["backtest"]["initial_capital"] == 1_000_000