# 有限域契约验证

- 实现提交 `8ea071e625b289c46d4aee75025ba8b0c1d17bef`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为欧几里得最大公约数、最小公倍数与贝祖系数求解器，支持负数与单零输入并显式拒绝双零未定义情形。
- [独立判据及枚举](model.k) 生成 51 个观察值，期望为真的有 49 个，为假的有 2 个。
- 输入边界为整数对 a, b 在 {-6,-4,0,3,6} 的全组合，核对双零拒绝、gcd 整除双方与贝祖恒等式 a*x + b*y == g。
- 契约文件 SHA-256 为 `952f232b7a9fbcb2dc624a393935d12225a746f40be7f2e057836e5c34f755b1`。

## 结果

```text
states: 101 generated, 51 distinct, 0 left on queue, depth 2
actions (times enabled): Done=50 Evaluate=50
VERDICT: PASS
states: 103 generated, 52 distinct, 0 left on queue, depth 2
actions (times enabled): Done=51 Evaluate=51
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    out = 0;
    if a == 0 && b == 0 {
        return 1;` 改为 `    out = 0;
    if a == 0 || b == 0 {
        return 1;` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
