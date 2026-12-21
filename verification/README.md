# 有限域契约验证

- 实现提交 `0e700d7b507051e922c0f300065640ba3b6d0122`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为字典类别编码器，将原始类别值映射为稠密整数编码，超出最大词典基数 max_dict 时拒绝而不静默截断。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 17 个，为假的有 10 个。
- 输入边界为最大词典容量 1..3 与 3 元素重复/不同类别序列共 36 组类别编码。
- 契约文件 SHA-256 为 `aced4d3c221bc5a35f41d8991496aafe7776805072a9765fb9fcabdf440e3cd6`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if dict_len >= max_dict {` 改为 `        if dict_len > max_dict {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
