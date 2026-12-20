# k-column-categorical

K0735 · 类别编码 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

字典类别编码器，将原始类别值映射为稠密整数编码，超出最大词典基数 max_dict 时拒绝而不静默截断。

## 架构与安装

根门面 [`column_categorical.k`](column_categorical.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_categorical;`：

```sh
k add kense-labs/k-column-categorical --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_categorical.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最大词典容量 1..3 与 3 元素重复/不同类别序列共 36 组类别编码。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
