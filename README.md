# k-os-open

K1078 · 默认应用调用 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

默认应用 URI 唤起器，按白名单（https://, http://, mailto:, file://）放行安全协议并阻断命令注入或危险方案。

## 架构与安装

根门面 [`os_open.k`](os_open.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_open;`：

```sh
k add kense-labs/k-os-open --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_open.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：桌面服务可用性与各类安全/危险 URI 方案共 24 组唤起校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
