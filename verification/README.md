# 有限域契约验证

- 实现提交 `b54bca9f593646cdd426afc51b1d008beee734b2`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 相位累加波形振荡器，支持方波/锯齿波/三角波并严格执行奈奎斯特频率上限(0 < freq < sr/2)。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 3 个，为假的有 9 个。
- 输入边界为波形类型(0..3)、振荡频率(跨奈奎斯特)与相位步进共 24 组振荡器验证。
- 契约文件 SHA-256 为 `8f2e3ff1eb779f103955f0d724bfd3d2728b92d46eea3144a8d15651f3aa85e2`。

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

在临时副本把 `    if req.freq_hz <= 0 || req.freq_hz * 2 >= req.sample_rate {` 改为 `    if req.freq_hz <= 0 || req.freq_hz >= req.sample_rate {` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
