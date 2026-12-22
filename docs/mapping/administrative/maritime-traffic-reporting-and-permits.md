## 海上遇险未立即报告海上搜救中心或者瞒报、谎报海上险情，何时违反《海上交通安全法》？

[《中华人民共和国海上交通安全法》](https://flk.npc.gov.cn/)（cn_04_005）于 2021-04-29 修订，2021-09-01 起施行。本专题审查第 72 条第 1 款：船舶、海上设施、航空器及人员在海上遇险的，应当立即报告海上搜救中心，不得瞒报、谎报海上险情。

模块 `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`，命名空间 `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`。

某船舶在海上遇险但未立即报告海上搜救中心，或者事后瞒报、谎报险情；另一案中船舶明确未遇险但他人报告称有险情。遇险事实、立即报告与瞒报谎报三项要件的组合需要逐项核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 72 条第 1 款 | 在海上遇险（`inDistress`）且未立即报告海上搜救中心（`immediatelyReported` 否定）的，或者瞒报、谎报海上险情（`concealedOrMisreported`）的，违反成立；立即报告且不存在瞒报、谎报的，不成立；无明确否定而仍有未核实项的，未定。 | `art72_distress_reporting_iff`, `art72_distress_reporting_negated_iff`, `art72_distress_reporting_undetermined_iff`, `art72_distress_reporting_boundaries`, `art72_distress_reporting_unknown_boundaries` |

第 72 条第 2 款误发遇险报警信号报告与消除影响及第 72 条第 3 款其他单位、个人报告海上险情，不在本专题模型范围。遇险报告的具体方式与受理平台不在本模型展开。

各项结论区分成立、不成立和待核。例如在海上遇险明确否定而瞒报险情待核且未立即报告明确否定的，第 72 条第 1 款违反否定；遇险且未立即报告明确成立或者瞒报、谎报明确成立的，即使其余事实待核，违反也已成立。

### 示例

- E1：`inDistress = .established`，`immediatelyReported = .negated`，`concealedOrMisreported = .negated` ⇒ 第 72 条第 1 款违反成立。
- E2：`inDistress = .negated`，`immediatelyReported = .negated`，`concealedOrMisreported = .established` ⇒ 第 72 条第 1 款违反成立（瞒报、谎报海上险情）。
- E3：`inDistress = .established`，`immediatelyReported = .undetermined`，`concealedOrMisreported = .undetermined` ⇒ 第 72 条第 1 款违反待核。

### 反例

- S1：`inDistress = .established`，`immediatelyReported = .established`，`concealedOrMisreported = .negated` ⇒ 第 72 条第 1 款违反否定（已立即报告且无瞒报、谎报）。
- S2：`inDistress = .negated`，`immediatelyReported = .negated`，`concealedOrMisreported = .negated` ⇒ 第 72 条第 1 款违反否定（未遇险且无瞒报、谎报）。

三态说明：事实取成立、否定、待核三值。第 72 条第 1 款中，遇险且未立即报告明确成立，或者瞒报、谎报明确成立的，即使其余事实待核，违反也已成立；立即报告明确否定且遇险明确否定、瞒报谎报明确否定的，违反否定；其余情形待核。
