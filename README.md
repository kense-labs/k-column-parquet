# k-column-parquet

K 语言的列式文件读写库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取单列 required INT32 的首个未压缩 PLAIN V1 数据页，支持 PyArrow 18 无统计信息的页头布局。需调用方确认列类型、压缩配置。不解析完整 Thrift 文件元数据。

## 使用

```k
import column_parquet from "kense-labs/k-column-parquet@main";
```

[实际接口](column_parquet.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为合成紧凑协议页头 1 到 16 行和相应截断，另以 PyArrow 18.1.0 固定文件进行端到端检查。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
