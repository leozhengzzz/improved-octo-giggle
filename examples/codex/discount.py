"""收银规则：每单满 100 元立减 10 元，每单最多减一次。"""


def amount_due(subtotal_cents: int) -> int:
    """输入为非负整数，原价与应付金额均以分计。"""
    if subtotal_cents > 10_000:
        return subtotal_cents - 1_000
    return subtotal_cents
