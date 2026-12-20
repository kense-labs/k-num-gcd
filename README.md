# k-num-gcd

K0173 · 整除与因数 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

欧几里得最大公约数、最小公倍数与贝祖系数求解器，支持负数与单零输入并显式拒绝双零未定义情形。

## 架构与安装

根门面 [`num_gcd.k`](num_gcd.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_gcd;`：

```sh
k add kense-labs/k-num-gcd --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_gcd.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：整数对 a, b 在 {-6,-4,0,3,6} 的全组合，核对双零拒绝、gcd 整除双方与贝祖恒等式 a*x + b*y == g。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
