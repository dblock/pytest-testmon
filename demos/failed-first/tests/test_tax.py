from shop import tax


def test_tax_on_zero():
    assert tax.amount(0) == 0


def test_tax_on_small_order():
    assert tax.amount(1000) == 80


def test_tax_on_large_order():
    assert tax.amount(20000) == 1600
