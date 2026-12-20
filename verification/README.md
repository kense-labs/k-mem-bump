# 有限域契约验证

- 实现提交 `b19ed615deba698fbb32b44602f36ba83bc8b16c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为线性指针分配器，单调推进对齐偏移并支持按高水位快速重置，拒绝溢出与非对齐请求。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 33 个，为假的有 31 个。
- 输入边界为容量 32、当前游标 0..24、对齐 1/2/4/8、大小 0/4/8/16 共 64 组推进校验。
- 契约文件 SHA-256 为 `2019160cb2f54afb4a45a62513de7046eedf630f3286c2fad6fd5b1a6eb0e4b2`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if aligned > b.cap || size > b.cap - aligned {` 改为 `    if aligned > b.cap || size >= b.cap - aligned {` 后，第 35 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
