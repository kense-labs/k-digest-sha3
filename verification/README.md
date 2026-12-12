# 有限域契约验证

- 实现提交 `25a9d3b73a94dad9b8e22850d81b11a21b3e5bc0`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为SHA3-256，136 字节速率，Keccak-f[1600]，支持分段输入。参考为 hashlib.sha3_256。
- [独立判据及枚举](model.k) 生成 52 个观察值，期望为真的有 26 个，为假的有 26 个。
- 输入边界为26 个长度（0 至 5000）输入字节为索引模 251，每项均核对中点分段和首位翻转的错误向量。
- 契约文件 SHA-256 为 `63237004eca6603101839e4279f4d77f9e8dffd79a403eeeb126e2789d377a6d`。

## 结果

```text
states: 103 generated, 52 distinct, 0 left on queue, depth 2
actions (times enabled): Done=51 Evaluate=51
VERDICT: PASS
states: 105 generated, 53 distinct, 0 left on queue, depth 2
actions (times enabled): Done=52 Evaluate=52
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    var a = h.lane; a[h.used / 8] ^= (6 as u64) << (8 * (h.used % 8)); a[16] ^= 0x8000000000000000;` 改为 `    var a = h.lane; a[h.used / 8] ^= (6 as u64) << (8 * (h.used % 8)); a[16] ^= 0x4000000000000000;` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
