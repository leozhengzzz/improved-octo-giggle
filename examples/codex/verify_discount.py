"""对照练习中的原实现和参考修复，完全离线运行。"""

from discount import amount_due


def corrected_amount_due(subtotal_cents: int) -> int:
    if subtotal_cents >= 10_000:
        return subtotal_cents - 1_000
    return subtotal_cents


def main() -> None:
    cases = [(0, 0), (9_999, 9_999), (10_000, 9_000), (10_001, 9_001), (20_000, 19_000)]
    failures = []
    print("原价（分）\t修复前\t修复后\t预期")
    for price, expected in cases:
        before = amount_due(price)
        after = corrected_amount_due(price)
        print(f"{price:>8}\t{before:>6}\t{after:>6}\t{expected:>6}")
        if after != expected:
            raise SystemExit(f"参考修复未通过 {price} 分用例")
        if before != expected:
            failures.append((price, before))
    if failures != [(10_000, 10_000)]:
        raise SystemExit(f"练习原实现的错误与预设不符：{failures}")
    print("已复现原价 100 元时多收 10 元的问题。参考修复通过全部 5 个用例。")


if __name__ == "__main__":
    main()
