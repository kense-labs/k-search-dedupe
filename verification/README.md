# 有限域契约验证

- 实现提交 `aa78a886b74bd4631e29f148a4ea2435d6dc8df1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为SimHash 汉明距离近重复文档聚合器，按 max_hamming 阈值合并近重复指纹并统计唯一簇数与重复文档数。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 16 个，为假的有 4 个。
- 输入边界为最大汉明距离 -1..2 与 3 篇文档指纹组合共 32 组近重复去重。
- 契约文件 SHA-256 为 `8ffa0c439620ee3c96c3cdbf875a9a51bd367ae4872f64f64c1edc8223a6d674`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if search_dedupe_core::hamming16(fps[i], fps[j]) <= max_hamming {` 改为 `            if search_dedupe_core::hamming16(fps[i], fps[j]) < max_hamming {` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
