## 招标文件澄清不足十五日、必须招标项目投标期不足二十日、逾期投标被接受、投标人少于三个未重新招标、串通投标、低于成本报价、开标时间地点不符、三十日内未订立合同、十五日内未提交书面报告、转让或违法分包，何时违反《招标投标法》？

[《中华人民共和国招标投标法》](https://www.gov.cn/banshi/2005-08/31/content_68753.htm)（cn_03_015）于 1999-08-30 通过，2017-12-27 修正，2017-12-28 起施行。本专题审查招标文件澄清或者修改的十五日期限与书面通知要件、依法必须进行招标项目的最短投标期限、逾期投标文件的拒收与投标人少于三个时的重新招标、投标截止前补充修改撤回的要件、禁止投标人相互串通、与招标人串通和行贿谋取中标、禁止低于成本报价和弄虚作假、开标时间与地点要件、中标通知书发出后三十日内订立书面合同、十五日内提交招标投标情况书面报告，以及禁止转让中标项目和违法分包。

模块 `CnLaw.Semantics.Economic.MarketDuties.BidDeadlinesAndProcedures`，命名空间 `CnLaw.Semantics.Economic.MarketDuties.BidDeadlinesAndProcedures`。

某招标人在投标截止前十日才发出招标文件澄清；某依法必须招标项目的投标期仅十五日；某招标人接受了截止后送达的投标文件；某项目投标人仅两家而招标人未重新招标；某投标人与招标人串通并以行贿手段谋取中标；某中标人将项目肢解后分包给不具备资格的单位并再次分包；某中标通知书发出三十五日后仍未订立书面合同；某招标人确定中标人二十日后仍未提交书面报告。各条期限、程序与禁止要件需分别核验。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 23 条（十五日期限） | 招标文件澄清或者修改（`clarifiedOrModified`）距投标截止时间不足十五日（`daysBeforeDeadline` 小于 15）的，违反成立；十五日以上的不成立；天数未核定（none）且存在澄清或者修改的，未定；未作澄清或者修改的，不成立。 | `art23_clarification_deadline_spec_none`, `art23_clarification_deadline_spec_some`, `art23_clarification_deadline_spec_some_true`, `art23_clarification_deadline_spec_some_false`, `art23_clarification_deadline_iff`, `art23_clarification_deadline_negated_iff`, `art23_clarification_deadline_undetermined_iff`, `art23_clarification_deadline_boundaries`, `art23_clarification_deadline_unknown_boundaries` |
| 第 23 条（书面通知） | 作澄清或者修改（`clarifiedOrModified`）而未书面通知所有招标文件收受人（`writtenNoticeToAllRecipients` 被否定）的，违反成立；未作澄清或者修改、或者已书面通知所有收受人的，不成立。 | `art23_written_notice_iff`, `art23_written_notice_negated_iff`, `art23_written_notice_undetermined_iff`, `art23_written_notice_boundaries`, `art23_written_notice_unknown_boundaries` |
| 第 24 条 | 属于依法必须进行招标的项目（`mandatoryBiddingProject`）且自招标文件开始发出之日起至投标截止之日的天数（`daysFromIssueToDeadline`）少于二十日的，违反成立；二十日以上的不成立；天数未核定的，未定；不属于依法必须招标项目的，不成立。 | `art24_minimum_period_spec_none`, `art24_minimum_period_spec_some`, `art24_minimum_period_spec_some_true`, `art24_minimum_period_spec_some_false`, `art24_minimum_period_iff`, `art24_minimum_period_negated_iff`, `art24_minimum_period_undetermined_iff`, `art24_minimum_period_boundaries`, `art24_minimum_period_unknown_boundaries` |
| 第 28 条第 2 款 | 投标截止时间后收到投标文件（`lateBidReceived`）且招标人接受（`acceptedByTenderer`）的，违反应当拒收义务成立；不存在逾期送达或者招标人拒收的，不成立。 | `art28_late_bid_iff`, `art28_late_bid_negated_iff`, `art28_late_bid_undetermined_iff`, `art28_late_bid_boundaries`, `art28_late_bid_unknown_boundaries` |
| 第 28 条第 1 款 | 投标人少于三个（`fewerThanThreeBidders`）而未依照本法重新招标（`retenderedAsRequired` 被否定）的，违反成立；投标人达到三个以上或者已重新招标的，不成立。 | `art28_retender_iff`, `art28_retender_negated_iff`, `art28_retender_undetermined_iff`, `art28_retender_boundaries`, `art28_retender_unknown_boundaries` |
| 第 29 条 | 对已提交投标文件补充、修改或者撤回（`modifiedOrWithdrawn`）发生在截止时间后（`beforeDeadline` 被否定）或者未书面通知招标人（`writtenNoticeToTenderer` 被否定）的，违反成立；在截止时间前且已书面通知的，不成立。 | `art29_modification_iff`, `art29_modification_negated_iff`, `art29_modification_undetermined_iff`, `art29_modification_boundaries`, `art29_modification_unknown_boundaries` |
| 第 32 条第 1 款 | 投标人相互串通投标报价（`colludedOnBidPrice`）或者排挤其他投标人公平竞争（`squeezedFairCompetition`）任一项成立的，违反禁止成立；两项均否定的，不成立。 | `art32_bidders_collusion_iff`, `art32_bidders_collusion_negated_iff`, `art32_bidders_collusion_undetermined_iff`, `art32_bidders_collusion_boundaries`, `art32_bidders_collusion_unknown_boundaries` |
| 第 32 条第 2 款 | 投标人与招标人串通投标（`colludedWithTenderer`）并损害国家利益、社会公共利益或者他人合法权益（`harmedPublicOrOthersInterests`）的，违反禁止成立；任一否定的，不成立。 | `art32_tenderer_collusion_iff`, `art32_tenderer_collusion_negated_iff`, `art32_tenderer_collusion_undetermined_iff`, `art32_tenderer_collusion_boundaries`, `art32_tenderer_collusion_unknown_boundaries` |
| 第 32 条第 3 款 | 投标人向招标人或者评标委员会成员行贿（`bribedTendererOrCommitteeMember`）并以行贿手段谋取中标（`soughtWinThroughBribery`）的，违反禁止成立；任一否定的，不成立。 | `art32_bribery_iff`, `art32_bribery_negated_iff`, `art32_bribery_undetermined_iff`, `art32_bribery_boundaries`, `art32_bribery_unknown_boundaries` |
| 第 33 条 | 以低于成本报价竞标（`belowCostBid`）、以他人名义投标（`bidInAnothersName`）或者以其他方式弄虚作假骗取中标（`otherFraudToWin`）任一项成立的，违反禁止成立；三项均否定的，不成立。 | `art33_below_cost_iff`, `art33_below_cost_negated_iff`, `art33_below_cost_undetermined_iff`, `art33_below_cost_boundaries`, `art33_below_cost_unknown_boundaries` |
| 第 34 条 | 开标未在投标截止时间同一时间公开进行（`openedAtDeadlineTime` 被否定）或者地点非招标文件预先确定的地点（`openedAtPredeterminedPlace` 被否定）的，违反成立；两项均确认的，不成立。 | `art34_opening_iff`, `art34_opening_negated_iff`, `art34_opening_undetermined_iff`, `art34_opening_boundaries`, `art34_opening_unknown_boundaries` |
| 第 46 条第 1 款 | 已发出中标通知书（`awardNoticeIssued`）而超过三十日未订立书面合同（`contractSigned` 被否定且 `daysSinceAwardNotice` 大于 30）的，违反三十日内订立书面合同义务成立；已订立或者三十日内未届满的，不成立；天数未核定的未定；未发出中标通知书的，不成立。 | `art46_contract_deadline_spec_none`, `art46_contract_deadline_spec_some`, `art46_contract_deadline_spec_some_true`, `art46_contract_deadline_spec_some_false`, `art46_contract_deadline_iff`, `art46_contract_deadline_negated_iff`, `art46_contract_deadline_undetermined_iff`, `art46_contract_deadline_boundaries`, `art46_contract_deadline_unknown_boundaries` |
| 第 47 条 | 属于依法必须招标项目且已确定中标人（`mandatoryProjectAwardDetermined`）而超过十五日未提交书面报告（`reportSubmitted` 被否定且 `daysSinceAwardDetermined` 大于 15）的，违反十五日内提交书面报告义务成立；已提交或者十五日内未届满的，不成立；天数未核定的未定；项目范围不符的，不成立。 | `art47_report_deadline_spec_none`, `art47_report_deadline_spec_some`, `art47_report_deadline_spec_some_true`, `art47_report_deadline_spec_some_false`, `art47_report_deadline_iff`, `art47_report_deadline_negated_iff`, `art47_report_deadline_undetermined_iff`, `art47_report_deadline_boundaries`, `art47_report_deadline_unknown_boundaries` |
| 第 48 条第 1 款 | 向他人转让中标项目（`transferredAwardProject`）或者将中标项目肢解后分别向他人转让（`dividedAndTransferred`）的，违反禁止成立；两项均否定的，不成立。 | `art48_transfer_iff`, `art48_transfer_negated_iff`, `art48_transfer_undetermined_iff`, `art48_transfer_boundaries`, `art48_transfer_unknown_boundaries` |
| 第 48 条第 2 款 | 中标人分包部分工作（`subcontractedWork`）时，分包不符合按照合同约定或者经招标人同意且属于非主体、非关键性工作（`lawfulSubcontractCondition` 被否定）、分包人不具备相应资格条件（`subcontractorQualified` 被否定）或者接受分包的人再次分包（`resubcontracted` 确认）任一项成立的，违反成立；分包条件均符合且未再次分包的，不成立；未分包的，不成立。 | `art48_subcontract_iff`, `art48_subcontract_negated_iff`, `art48_subcontract_undetermined_iff`, `art48_subcontract_boundaries`, `art48_subcontract_unknown_boundaries` |

第 22 条招标文件应当包括的内容、第 35 条邀请投标人参加开标、第 36 条开标程序、第 37 条评标委员会组成、第 38 条至第 40 条评标与中标候选人推荐、第 41 条中标人确定条件、第 42 条否决投标、第 43 条确定中标人前不得谈判、第 44 条评标保密、第 45 条中标通知书与三十日内订立合同义务的主体、第 46 条第 2 款履约保证金、第 48 条第 3 款分包连带责任，以及法律责任章节不在本专题模型范围。串通投标、弄虚作假的具体认定情形依照《招标投标法实施条例》等规定，不在本模型展开。

各项结论区分成立、不成立和待核。例如存在澄清或者修改且距投标截止十日，即使书面通知情况待核，第 23 条十五日期限违反已经成立；中标通知书已发出三十五日而未订立书面合同已成立，若合同是否订立待核，则违反结论待核；投标人少于三个成立而是否重新招标待核时，重新招标义务违反待核；开标时间与地点均待核时违反结论待核，但任一明确否定的违反成立。

### 示例

- E1：`clarifiedOrModified = .established`，`daysBeforeDeadline = some 10` ⇒ 第 23 条十五日期限违反成立。
- E2：`mandatoryBiddingProject = .established`，`daysFromIssueToDeadline = some 15` ⇒ 第 24 条违反成立。
- E3：`lateBidReceived = .established`，`acceptedByTenderer = .established` ⇒ 第 28 条第 2 款违反成立。
- E4：`colludedOnBidPrice = .negated`，`squeezedFairCompetition = .established` ⇒ 第 32 条第 1 款违反成立。
- E5：`awardNoticeIssued = .established`，`contractSigned = .negated`，`daysSinceAwardNotice = some 31` ⇒ 第 46 条第 1 款违反成立。
- E6：`mandatoryProjectAwardDetermined = .established`，`reportSubmitted = .negated`，`daysSinceAwardDetermined = some 16` ⇒ 第 47 条违反成立。
- E7：`subcontractedWork = .established`，`lawfulSubcontractCondition = .established`，`subcontractorQualified = .negated`，`resubcontracted = .negated` ⇒ 第 48 条第 2 款违反成立。

### 反例

- S1：`clarifiedOrModified = .negated`，`daysBeforeDeadline = some 5` ⇒ 第 23 条十五日期限违反否定（未作澄清或者修改）。
- S2：`mandatoryBiddingProject = .negated`，`daysFromIssueToDeadline = some 10` ⇒ 第 24 条违反否定（不属于依法必须进行招标的项目）。
- S3：`fewerThanThreeBidders = .established`，`retenderedAsRequired = .established` ⇒ 第 28 条第 1 款重新招标违反否定（已重新招标）。
- S4：`openedAtDeadlineTime = .established`，`openedAtPredeterminedPlace = .established` ⇒ 第 34 条违反否定（时间地点均符合）。
- S5：`awardNoticeIssued = .established`，`contractSigned = .established`，`daysSinceAwardNotice = some 45` ⇒ 第 46 条第 1 款违反否定（已订立书面合同）。
- S6：`reportSubmitted = .established`，其余任取 ⇒ 第 47 条违反否定（已提交书面报告）。

三态说明：事实取成立、否定、待核三值。当适用前提被明确否定时（未作澄清或者修改、不属于依法必须招标项目、未分包等），违反直接否定；当前提成立而期限天数未核定（none）且其他要件未被明确否定时，结论待核；当期限超过法定上限（如超过三十日、十五日）或者禁止要件被明确确认时，即使其他要件待核，违反也已经成立；期限未超过法定上限时，违反否定。
