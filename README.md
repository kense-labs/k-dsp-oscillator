# k-dsp-oscillator

K1573 · 波形振荡器 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 相位累加波形振荡器，支持方波/锯齿波/三角波并严格执行奈奎斯特频率上限(0 < freq < sr/2)。

## 架构与安装

根门面 [`dsp_oscillator.k`](dsp_oscillator.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_oscillator;`：

```sh
k add kense-labs/k-dsp-oscillator --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_oscillator.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：波形类型(0..3)、振荡频率(跨奈奎斯特)与相位步进共 24 组振荡器验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
