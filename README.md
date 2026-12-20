# k-search-dedupe

K0718 · 近重复文档聚合 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SimHash 汉明距离近重复文档聚合器，按 max_hamming 阈值合并近重复指纹并统计唯一簇数与重复文档数。

## 架构与安装

根门面 [`search_dedupe.k`](search_dedupe.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_dedupe;`：

```sh
k add kense-labs/k-search-dedupe --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_dedupe.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最大汉明距离 -1..2 与 3 篇文档指纹组合共 32 组近重复去重。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
