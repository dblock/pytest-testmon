THRESHOLD = 10000


def amount(subtotal):
    """Takes 10% off orders of 100.00 or more."""
    if subtotal < THRESHOLD:
        return 0
    return subtotal // 10
