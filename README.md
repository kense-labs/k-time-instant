# k-time-instant

K 语言的时间戳换算库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix 纳秒时间戳与规范秒、纳秒对互转，支持负时间和溢出拒绝。

## 使用

```k
import time_instant from "kense-labs/k-time-instant@main";
```

[实际接口](time_instant.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为秒 -5..5 与负一、零、一和十亿等纳秒边界值。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
