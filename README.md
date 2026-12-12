# k-digest-sha3

K 语言的海绵摘要库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SHA3-256，136 字节速率，Keccak-f[1600]，支持分段输入。参考为 hashlib.sha3_256。

## 使用

```k
import digest_sha3 from "kense-labs/k-digest-sha3@main";
```

[实际接口](digest_sha3.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为26 个长度（0 至 5000）输入字节为索引模 251，每项均核对中点分段和首位翻转的错误向量。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
