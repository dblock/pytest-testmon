from shop import discount, tax


def total(prices):
    subtotal = sum(prices)
    return subtotal - discount.amount(subtotal) + tax.amount(subtotal)
