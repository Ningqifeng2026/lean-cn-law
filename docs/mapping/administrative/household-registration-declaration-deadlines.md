## 未在经常居住地登记常住人口或者一地两地登记、婴儿出生超三十日未申报出生登记、死亡未申报注销或者意外死亡未立即报告、出生登记前死亡未同时申报两项登记、迁出前未申报迁出登记、农村迁往城市无证明、迁往边防地区未经批准、入伍前未申报迁出登记、逮捕后未通知注销户口、迁入城市超三日或者农村超十日未申报迁入登记、特殊身份人员迁移未经批准或者到达后未立即申报迁入、暂住超三日未在三日以内申报暂住登记、离开常住地超三个月未申请延长或者办理迁移手续，何时违反《户口登记条例》？

[《中华人民共和国户口登记条例》](https://flk.npc.gov.cn/)（cn_04_001）于 1958-01-09 通过并施行。本专题审查第 6 条公民应当在经常居住的地方登记为常住人口、一个公民只能在一个地方登记为常住人口；第 7 条婴儿出生后一个月以内申报出生登记；第 8 条第 1 款公民死亡申报死亡登记、注销户口与第 2 款意外事故致死或者死因不明立即报告；第 9 条出生后申报出生登记前死亡同时申报出生、死亡两项登记；第 10 条第 1 款迁出前申报迁出登记、领取迁移证件、注销户口，第 2 款由农村迁往城市须持有录用、录取或者准予迁入证明，第 3 款迁往边防地区须经公安机关批准；第 11 条被征集服现役公民入伍前持入伍通知书申报迁出登记、注销户口；第 12 条逮捕机关通知人犯常住地户口登记机关注销户口；第 13 条第 1 款迁移到达城市三日以内、农村十日以内申报迁入登记；第 14 条被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人迁移经批准办理迁出登记、到达迁入地后立即申报迁入登记；第 15 条第 1 款在常住地市、县范围以外的城市暂住三日以上由暂住地户主或者本人在三日以内申报暂住登记；第 16 条因私事离开常住地外出、暂住的时间超过三个月申请延长时间或者办理迁移手续。

模块 `CnLaw.Semantics.Administrative.HouseholdRegistration.DeclarationDeadlines`，命名空间 `CnLaw.Semantics.Administrative.HouseholdRegistration.DeclarationDeadlines`。

某公民有经常居住地但未在经常居住的地方登记为常住人口；某公民在甲地登记为常住人口又在乙地登记为常住人口；某婴儿出生后第三十一天才申报出生登记；某公民死亡后未申报死亡登记并注销户口；某公民因意外事故致死，户主、发现人未立即报告当地公安派出所或者乡、镇人民委员会；某婴儿出生后在申报出生登记前死亡，未同时申报出生、死亡两项登记；某公民迁出本户口管辖区前未申报迁出登记、领取迁移证件、注销户口；某公民由农村迁往城市而未持有录用、录取或者准予迁入证明；某公民迁往边防地区而未经常住地县、市、市辖区公安机关批准；某被征集服现役的公民入伍前未持入伍通知书申报迁出登记、注销户口；某逮捕机关逮捕人犯并通知家属时未同时通知人犯常住地户口登记机关注销户口；某公民到达城市迁入地第四日才申报迁入登记；某公民到达农村迁入地第十一日才申报迁入登记；某被假释、缓刑的犯人迁移而未经批准办理迁出登记；该等人员到达迁入地后未立即申报迁入登记；某公民在常住地市、县范围以外的城市暂住三日以上而自暂住之日起第四日才申报暂住登记；某公民因私事离开常住地外出、暂住的时间超过三个月而未申请延长时间或者办理迁移手续。各义务与期限义务的要件须分别核对。

| 条款 | 事实与结论 | 定理 |
|---|---|---|
| 第 6 条第 1 款前段 | 公民有经常居住地（`hasHabitualResidence`）时，在经常居住的地方登记为常住人口（`registeredAtHabitualResidence`）的义务（`dutyApplies`）成立；义务成立而未登记为常住人口的，违反（`violated`）成立；义务成立而登记情况未定的，违反未定；没有经常居住地的，义务与违反均否定。 | `art06_residence_duty_iff`, `art06_residence_duty_negated_iff`, `art06_residence_duty_undetermined_iff`, `art06_residence_violation_iff`, `art06_residence_violation_negated_iff`, `art06_residence_violation_undetermined_iff` |
| 第 6 条第 1 款后段 | 公民在第一个地方登记为常住人口（`registeredAtOnePlace`）且在另一地方也登记为常住人口（`registeredAtAnotherPlace`）的，违反一个公民只能在一个地方登记为常住人口的禁止成立；未在两地以上登记的，禁止否定；混合待核的，未定。 | `art06_duplicate_residence_iff`, `art06_duplicate_residence_negated_iff`, `art06_duplicate_residence_undetermined_iff`, `art06_duplicate_residence_boundaries`, `art06_duplicate_residence_unknown_boundaries` |
| 第 7 条 | 婴儿出生（`birthOccurred`）后，自出生之日起的日数（`daysSinceBirth`）超过三十日（以三十日为一个月）仍未申报出生登记的，违反出生后一个月以内申报出生登记的期限义务成立；三十日以内申报的不成立；日数未核定（none）且婴儿已出生的，未定；未出生的，不成立。 | `art07_birth_registration_spec_none`, `art07_birth_registration_spec_some`, `art07_birth_registration_spec_some_true`, `art07_birth_registration_spec_some_false`, `art07_birth_registration_iff`, `art07_birth_registration_negated_iff`, `art07_birth_registration_undetermined_iff`, `art07_birth_registration_boundaries`, `art07_birth_registration_unknown_boundaries` |
| 第 8 条第 1 款 | 公民死亡（`deathOccurred`）时，申报死亡登记并注销户口（`reportedDeathAndCancelledRegistration`）的义务（`dutyApplies`）成立；义务成立而未申报死亡登记并注销户口的，违反（`violated`）成立；义务成立而申报情况未定的，违反未定；未死亡的，义务与违反均否定。 | `art08_death_registration_duty_iff`, `art08_death_registration_duty_negated_iff`, `art08_death_registration_duty_undetermined_iff`, `art08_death_registration_violation_iff`, `art08_death_registration_violation_negated_iff`, `art08_death_registration_violation_undetermined_iff` |
| 第 8 条第 2 款 | 公民因意外事故致死或者死因不明（`accidentalOrUnknownDeath`）且户主、发现人未立即报告当地公安派出所或者乡、镇人民委员会（`immediatelyReportedToPoliceOrTownship` 否定）的，违反立即报告义务成立；不属于该情形或者已立即报告的，违反否定；混合待核的，未定。 | `art08_unexpected_death_report_iff`, `art08_unexpected_death_report_negated_iff`, `art08_unexpected_death_report_undetermined_iff`, `art08_unexpected_death_report_boundaries`, `art08_unexpected_death_report_unknown_boundaries` |
| 第 9 条 | 婴儿出生后在申报出生登记前死亡（`diedBeforeBirthRegistration`）时，同时申报出生、死亡两项登记（`reportedBothBirthAndDeath`）的义务（`dutyApplies`）成立；义务成立而未同时申报两项登记的，违反（`violated`）成立；义务成立而申报情况未定的，违反未定；不存在该情形的，义务与违反均否定。 | `art09_birth_death_duty_iff`, `art09_birth_death_duty_negated_iff`, `art09_birth_death_duty_undetermined_iff`, `art09_birth_death_violation_iff`, `art09_birth_death_violation_negated_iff`, `art09_birth_death_violation_undetermined_iff` |
| 第 10 条第 1 款 | 公民迁出本户口管辖区（`movingOutOfJurisdiction`）时，由本人或者户主在迁出前向户口登记机关申报迁出登记、领取迁移证件、注销户口（`reportedMoveOutAndCancelledBeforeMoving`）的义务成立；义务成立而未在迁出前履行的，违反成立；义务成立而履行情况未定的，违反未定；未迁出的，义务与违反均否定。 | `art10_move_out_duty_iff`, `art10_move_out_duty_negated_iff`, `art10_move_out_duty_undetermined_iff`, `art10_move_out_violation_iff`, `art10_move_out_violation_negated_iff`, `art10_move_out_violation_undetermined_iff` |
| 第 10 条第 2 款 | 公民由农村迁往城市（`ruralToCityMove`）而未持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入证明（`heldAdmissionProof` 否定）的，违反证明要求成立；不属于农村迁往城市或者已持有证明的，违反否定；混合待核的，未定。 | `art10_rural_to_city_proof_iff`, `art10_rural_to_city_proof_negated_iff`, `art10_rural_to_city_proof_undetermined_iff`, `art10_rural_to_city_proof_boundaries`, `art10_rural_to_city_proof_unknown_boundaries` |
| 第 10 条第 3 款 | 公民迁往边防地区（`movedToBorderArea`）而未经过常住地县、市、市辖区公安机关批准（`approvedByPublicSecurity` 否定）的，违反批准要求成立；未迁往边防地区或者已经批准的，违反否定；混合待核的，未定。 | `art10_border_approval_iff`, `art10_border_approval_negated_iff`, `art10_border_approval_undetermined_iff`, `art10_border_approval_boundaries`, `art10_border_approval_unknown_boundaries` |
| 第 11 条 | 公民被征集服现役（`enlistedForActiveService`）时，在入伍前由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记、注销户口（`reportedMoveOutWithEnlistmentNotice`）的义务成立；义务成立而未在入伍前履行的，违反成立；义务成立而履行情况未定的，违反未定；未被征集服现役的，义务与违反均否定。 | `art11_enlistment_move_out_duty_iff`, `art11_enlistment_move_out_duty_negated_iff`, `art11_enlistment_move_out_duty_undetermined_iff`, `art11_enlistment_move_out_violation_iff`, `art11_enlistment_move_out_violation_negated_iff`, `art11_enlistment_move_out_violation_undetermined_iff` |
| 第 12 条 | 逮捕机关逮捕人犯并通知家属（`arrestedAndFamilyNotified`）时，在通知人犯家属的同时通知人犯常住地户口登记机关注销户口（`notifiedHabitualResidenceRegistryToCancel`）的义务成立；义务成立而未通知的，违反成立；义务成立而通知情况未定的，违反未定；未逮捕人犯的，义务与违反均否定。 | `art12_arrest_cancellation_duty_iff`, `art12_arrest_cancellation_duty_negated_iff`, `art12_arrest_cancellation_duty_undetermined_iff`, `art12_arrest_cancellation_violation_iff`, `art12_arrest_cancellation_violation_negated_iff`, `art12_arrest_cancellation_violation_undetermined_iff` |
| 第 13 条第 1 款（城市） | 公民迁移到达城市迁入地（`arrivedAtUrbanDestination`）后，自到达迁入地的时候起的日数（`daysSinceArrival`）超过三日仍未申报迁入登记的，违反城市三日以内申报迁入登记的期限义务成立；三日以内申报的不成立；日数未核定（none）且已到达城市迁入地的，未定；未到达城市迁入地的不成立。 | `art13_urban_move_in_spec_none`, `art13_urban_move_in_spec_some`, `art13_urban_move_in_spec_some_true`, `art13_urban_move_in_spec_some_false`, `art13_urban_move_in_iff`, `art13_urban_move_in_negated_iff`, `art13_urban_move_in_undetermined_iff`, `art13_urban_move_in_boundaries`, `art13_urban_move_in_unknown_boundaries` |
| 第 13 条第 1 款（农村） | 公民迁移到达农村迁入地（`arrivedAtRuralDestination`）后，自到达迁入地的时候起的日数（`daysSinceArrival`）超过十日仍未申报迁入登记的，违反农村十日以内申报迁入登记的期限义务成立；十日以内申报的不成立；日数未核定（none）且已到达农村迁入地的，未定；未到达农村迁入地的不成立。 | `art13_rural_move_in_spec_none`, `art13_rural_move_in_spec_some`, `art13_rural_move_in_spec_some_true`, `art13_rural_move_in_spec_some_false`, `art13_rural_move_in_iff`, `art13_rural_move_in_negated_iff`, `art13_rural_move_in_undetermined_iff`, `art13_rural_move_in_boundaries`, `art13_rural_move_in_unknown_boundaries` |
| 第 14 条前段 | 被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人迁移（`specialStatusPersonMoved`）时，经户口登记机关转报县、市、市辖区人民法院或者公安机关批准办理迁出登记（`approvedForMoveOutByCourtOrPublicSecurity`）的义务成立；义务成立而未经批准办理迁出登记的，违反成立；义务成立而批准情况未定的，违反未定；不存在该等身份人员迁移的，义务与违反均否定。 | `art14_special_move_approval_duty_iff`, `art14_special_move_approval_duty_negated_iff`, `art14_special_move_approval_duty_undetermined_iff`, `art14_special_move_approval_violation_iff`, `art14_special_move_approval_violation_negated_iff`, `art14_special_move_approval_violation_undetermined_iff` |
| 第 14 条后段 | 该等人员到达迁入地（`specialStatusPersonArrivedAtDestination`）后，立即向户口登记机关申报迁入登记（`immediatelyReportedMoveIn`）的义务成立；义务成立而未立即申报迁入登记的，违反成立；义务成立而申报情况未定的，违反未定；未到达迁入地的，义务与违反均否定。 | `art14_immediate_move_in_duty_iff`, `art14_immediate_move_in_duty_negated_iff`, `art14_immediate_move_in_duty_undetermined_iff`, `art14_immediate_move_in_violation_iff`, `art14_immediate_move_in_violation_negated_iff`, `art14_immediate_move_in_violation_undetermined_iff` |
| 第 15 条第 1 款 | 公民在常住地市、县范围以外的城市暂住三日以上（`temporarilyResidingInOtherCityOverThreeDays`）的，自暂住之日起的日数（`daysToTemporaryRegistration`）超过三日仍未向户口登记机关申报暂住登记的，违反三日以内申报暂住登记的期限义务成立；三日以内申报的不成立；日数未核定（none）且符合暂住三日以上情形的，未定；不符合该情形的不成立。 | `art15_temporary_residence_spec_none`, `art15_temporary_residence_spec_some`, `art15_temporary_residence_spec_some_true`, `art15_temporary_residence_spec_some_false`, `art15_temporary_residence_iff`, `art15_temporary_residence_negated_iff`, `art15_temporary_residence_undetermined_iff`, `art15_temporary_residence_boundaries`, `art15_temporary_residence_unknown_boundaries` |
| 第 16 条 | 公民因私事离开常住地外出、暂住的时间超过三个月（`leftForPrivateReasonsOverThreeMonths`）时，向户口登记机关申请延长时间或者办理迁移手续（`appliedForExtensionOrTransfer`）的义务成立；义务成立而未申请延长时间或者办理迁移手续的，违反成立；义务成立而申请情况未定的，违反未定；未超过三个月的，义务与违反均否定。 | `art16_extended_stay_duty_iff`, `art16_extended_stay_duty_negated_iff`, `art16_extended_stay_duty_undetermined_iff`, `art16_extended_stay_violation_iff`, `art16_extended_stay_violation_negated_iff`, `art16_extended_stay_violation_undetermined_iff` |

本专题未覆盖第 1 条至第 5 条（立法目的、现役军人与外国人登记适用、户口登记机关与户口管辖区、户口登记簿与户口簿、户的设立与户主）；第 2 条第 2 款现役军人由军事机关办理户口的例外仅作背景说明；第 7 条第 2 款弃婴申报由收养人或者育婴机关办理、第 8 条第 1 款城市在葬前、农村在一个月以内申报死亡登记的时间区分与暂住地死亡由暂住地户口登记机关通知常住地注销的分工、第 13 条第 2 款没有迁移证件公民凭特定证件申报迁入的三种情形、第 15 条第 1 款离开前申报注销与第 2 款在常住地市、县范围以内或者范围以外农村暂住不办理暂住登记、第 16 条既无理由延长时间又无迁移条件应当返回常住地，均未单独建模；第 17 条至第 19 条户口登记内容变更更正、变更姓名、户口变动申报，第 20 条治安管理处罚与刑事责任，第 21 条至第 24 条户口登记机关提请追究刑事责任、簿册证件统一制定、民族自治地方单行办法与施行日期，不属于本专题范围。第 8 条第 1 款以义务结构建模，申报死亡登记并注销户口的履行要件合并为一个事实，不区分城市与农村的期限；第 13 条第 1 款的申报主体由本人或者户主持迁移证件办理，本模型仅审查到达后的期限。

各项结论区分成立、否定和待核。例如公民有经常居住地成立而登记情况待核时，第 6 条义务成立且违反对待核，已登记为常住人口的违反否定；婴儿出生成立而出生日数未核定时，第 7 条违反待核，日数明确为三十一日的违反成立、明确为三十日的不成立；到达城市迁入地成立而日数未核定时，第 13 条城市迁入违反待核，日数明确为四日的违反成立、明确为三日的违反否定；到达农村迁入地成立而日数未核定时，第 13 条农村迁入违反待核，日数明确为十一日的违反成立、明确为十日的违反否定；暂住三日以上成立而日数未核定时，第 15 条违反待核，日数明确为四日的违反成立、明确为三日的违反否定；因私事离开常住地外出、暂住超过三个月成立而申请情况待核时，第 16 条义务成立且违反对待核，未申请的违反成立。

### 示例

- E1：`hasHabitualResidence = .established`，`registeredAtHabitualResidence = .negated` ⇒ 第 6 条第 1 款常住人口登记义务成立、违反成立。
- E2：`registeredAtOnePlace = .established`，`registeredAtAnotherPlace = .established` ⇒ 第 6 条第 1 款禁止成立。
- E3：`birthOccurred = .established`，`daysSinceBirth = some 31` ⇒ 第 7 条违反成立。
- E4：`deathOccurred = .established`，`reportedDeathAndCancelledRegistration = .negated` ⇒ 第 8 条第 1 款义务成立、违反成立。
- E5：`accidentalOrUnknownDeath = .established`，`immediatelyReportedToPoliceOrTownship = .negated` ⇒ 第 8 条第 2 款违反成立。
- E6：`diedBeforeBirthRegistration = .established`，`reportedBothBirthAndDeath = .negated` ⇒ 第 9 条义务成立、违反成立。
- E7：`movingOutOfJurisdiction = .established`，`reportedMoveOutAndCancelledBeforeMoving = .negated` ⇒ 第 10 条第 1 款义务成立、违反成立。
- E8：`ruralToCityMove = .established`，`heldAdmissionProof = .negated` ⇒ 第 10 条第 2 款违反成立。
- E9：`movedToBorderArea = .established`，`approvedByPublicSecurity = .negated` ⇒ 第 10 条第 3 款违反成立。
- E10：`enlistedForActiveService = .established`，`reportedMoveOutWithEnlistmentNotice = .negated` ⇒ 第 11 条义务成立、违反成立。
- E11：`arrestedAndFamilyNotified = .established`，`notifiedHabitualResidenceRegistryToCancel = .negated` ⇒ 第 12 条义务成立、违反成立。
- E12：`arrivedAtUrbanDestination = .established`，`daysSinceArrival = some 4` ⇒ 第 13 条城市迁入违反成立。
- E13：`arrivedAtRuralDestination = .established`，`daysSinceArrival = some 11` ⇒ 第 13 条农村迁入违反成立。
- E14：`specialStatusPersonMoved = .established`，`approvedForMoveOutByCourtOrPublicSecurity = .negated` ⇒ 第 14 条前段义务成立、违反成立。
- E15：`specialStatusPersonArrivedAtDestination = .established`，`immediatelyReportedMoveIn = .negated` ⇒ 第 14 条后段义务成立、违反成立。
- E16：`temporarilyResidingInOtherCityOverThreeDays = .established`，`daysToTemporaryRegistration = some 4` ⇒ 第 15 条违反成立。
- E17：`leftForPrivateReasonsOverThreeMonths = .established`，`appliedForExtensionOrTransfer = .negated` ⇒ 第 16 条义务成立、违反成立。

### 反例

- S1：`hasHabitualResidence = .established`，`registeredAtHabitualResidence = .established` ⇒ 第 6 条第 1 款义务成立、违反否定（已在经常居住地登记为常住人口）。
- S2：`registeredAtOnePlace = .established`，`registeredAtAnotherPlace = .negated` ⇒ 第 6 条第 1 款禁止否定（仅在一地登记）。
- S3：`birthOccurred = .established`，`daysSinceBirth = some 30` ⇒ 第 7 条违反否定（三十日以内申报）。
- S4：`deathOccurred = .negated`，其余任取 ⇒ 第 8 条第 1 款义务与违反均否定（未死亡）。
- S5：`accidentalOrUnknownDeath = .established`，`immediatelyReportedToPoliceOrTownship = .established` ⇒ 第 8 条第 2 款违反否定（已立即报告）。
- S6：`diedBeforeBirthRegistration = .negated`，其余任取 ⇒ 第 9 条义务与违反均否定（不存在出生后申报出生登记前死亡情形）。
- S7：`movingOutOfJurisdiction = .established`，`reportedMoveOutAndCancelledBeforeMoving = .established` ⇒ 第 10 条第 1 款义务成立、违反否定（迁出前已履行）。
- S8：`ruralToCityMove = .established`，`heldAdmissionProof = .established` ⇒ 第 10 条第 2 款违反否定（已持有证明）。
- S9：`movedToBorderArea = .negated`，其余任取 ⇒ 第 10 条第 3 款违反否定（未迁往边防地区）。
- S10：`enlistedForActiveService = .negated`，其余任取 ⇒ 第 11 条义务与违反均否定（未被征集服现役）。
- S11：`arrestedAndFamilyNotified = .established`，`notifiedHabitualResidenceRegistryToCancel = .established` ⇒ 第 12 条义务成立、违反否定（已通知注销户口）。
- S12：`arrivedAtUrbanDestination = .established`，`daysSinceArrival = some 3` ⇒ 第 13 条城市迁入违反否定（三日内申报）。
- S13：`arrivedAtRuralDestination = .established`，`daysSinceArrival = some 10` ⇒ 第 13 条农村迁入违反否定（十日内申报）。
- S14：`specialStatusPersonMoved = .established`，`approvedForMoveOutByCourtOrPublicSecurity = .established` ⇒ 第 14 条前段义务成立、违反否定（已经批准）。
- S15：`specialStatusPersonArrivedAtDestination = .established`，`immediatelyReportedMoveIn = .established` ⇒ 第 14 条后段义务成立、违反否定（已立即申报）。
- S16：`temporarilyResidingInOtherCityOverThreeDays = .established`，`daysToTemporaryRegistration = some 3` ⇒ 第 15 条违反否定（三日内申报）。
- S17：`leftForPrivateReasonsOverThreeMonths = .negated`，其余任取 ⇒ 第 16 条义务与违反均否定（未超过三个月）。

三态说明：事实取成立、否定、待核三值。对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；履行要件明确否定时违反成立；履行要件明确成立时违反否定。对于期限义务，触发事实成立而日数未核定（none）时违反待核，日数明确超过法定期限的违反成立，明确在期限以内的违反否定，未触发的不成立。对于合取禁止，两项均明确成立时禁止成立，任一明确否定时禁止否定，其余情形待核。
