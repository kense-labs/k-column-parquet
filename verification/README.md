# 有限域契约验证

- 实现提交 `801cfd3e79535ca67e7d06f45eee9f320f3d69e1`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为读取单列 required INT32 的首个未压缩 PLAIN V1 数据页，支持 PyArrow 18 无统计信息的页头布局。需调用方确认列类型、压缩配置。不解析完整 Thrift 文件元数据。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 16 个，为假的有 48 个。
- 输入边界为合成紧凑协议页头 1 到 16 行和相应截断，另以 PyArrow 18.1.0 固定文件进行端到端检查。
- 契约文件 SHA-256 为 `7b9de5093a5b5c2f5befd0657c4910aa014742f7030c295f989b406c9004b841`。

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

在临时副本把 `    if n < 0 || n > limit || n > 256 || size != 4 * n { return false; }` 改为 `    if n < 0 || n >= limit || n > 256 || size != 4 * n { return false; }` 后，第 15 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
