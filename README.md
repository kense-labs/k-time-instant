# k-time-instant

K0043 · 时间戳换算 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix 纳秒时间戳与规范秒、纳秒对互转，支持负时间和溢出拒绝。

## 架构与安装

公开接口与实现位于 [`time_instant.k`](time_instant.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_instant;`：

```sh
k add kense-labs/k-time-instant --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_instant.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：秒 -5..5 与负一、零、一和十亿等纳秒边界值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
