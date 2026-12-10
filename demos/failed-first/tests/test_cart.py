from shop import cart


def test_empty_cart():
    assert cart.total([]) == 0


def test_small_cart():
    assert cart.total([500, 500]) == 1080
