# 有限域契约验证

- 实现提交 `77034ffa27a491721a9ad88c1041967d3d7193f3`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为最长前缀优先 WordPiece 子词拆分器，对词表前缀切分并保留未知词的原位置回退 [UNK]。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 9 个，为假的有 3 个。
- 输入边界为词长、最大字符限制与已知前缀匹配组合共 24 组状态。
- 契约文件 SHA-256 为 `453d0b5e92021c4135f629cf170a14765b3300292a8398b8f4f38992aa79aa14`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if word.len < 1 || word.len > max_chars {` 改为 `    if word.len < 1 || word.len >= max_chars {` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
