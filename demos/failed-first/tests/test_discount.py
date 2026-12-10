import time

from shop import discount


def test_no_discount_below_threshold():
    assert discount.amount(9999) == 0


def test_discount_at_threshold():
    time.sleep(0.4)
    assert discount.amount(10000) == 1000


def test_discount_on_large_order():
    time.sleep(0.4)
    assert discount.amount(20000) == 2000
