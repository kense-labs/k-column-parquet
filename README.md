# k-column-parquet

K0722 · 列式文件读写 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取单列 required INT32 的首个未压缩 PLAIN V1 数据页，支持 PyArrow 18 无统计信息的页头布局。需调用方确认列类型、压缩配置。不解析完整 Thrift 文件元数据。

## 架构与安装

公开接口与实现位于 [`column_parquet.k`](column_parquet.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_parquet;`：

```sh
k add kense-labs/k-column-parquet --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_parquet.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合成紧凑协议页头 1 到 16 行和相应截断，另以 PyArrow 18.1.0 固定文件进行端到端检查。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
