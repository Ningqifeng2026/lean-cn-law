import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国文物保护法》：民间收藏与文物经营

2024 年 11 月 8 日修订通过，2025 年 3 月 1 日起施行。全国库行政法 `cn_04_004`。

第 68 条禁止买卖下列文物：（一）国有文物，但是国家允许的除外；（二）国有不可移动文物中的壁画、雕塑、建筑构件等，但是依法拆除的国有不可移动文物中的壁画、雕塑、建筑构件等不属于本法第三十一条第四款规定的应由文物收藏单位收藏的除外；（三）非国有馆藏珍贵文物；（四）国务院有关部门通报或者公告的被盗文物以及其他来源不符合本法第六十七条规定的文物；（五）外国政府、相关国际组织按照有关国际公约通报或者公告的流失文物。
第 69 条国家鼓励文物收藏单位以外的公民、组织将其收藏的文物捐赠给文物收藏单位或者出借给文物收藏单位展览和研究。文物收藏单位应当尊重并按照捐赠人的意愿，对受赠的文物妥善收藏、保管和展示。国家禁止出境的文物，不得转让、出租、抵押、质押给境外组织或者个人。
第 70 条文物销售单位应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物销售许可证。文物销售单位不得从事文物拍卖经营活动，不得设立文物拍卖企业。
第 71 条依法设立的拍卖企业经营文物拍卖的，应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物拍卖许可证。文物拍卖企业不得从事文物销售经营活动，不得设立文物销售单位。
第 72 条文物行政部门的工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。文物收藏单位及其工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。禁止设立外商投资的文物销售单位或者文物拍卖企业。除文物销售单位、文物拍卖企业外，其他单位或者个人不得从事文物商业经营活动。
第 73 条文物销售单位不得销售、文物拍卖企业不得拍卖本法第六十八条规定的文物。文物拍卖企业拍卖的文物，在拍卖前应当经省、自治区、直辖市人民政府文物行政部门依照前款规定进行审核，并报国务院文物行政部门备案。文物销售单位销售文物、文物拍卖企业拍卖文物，应当如实表述文物的相关信息，不得进行虚假宣传。
第 74 条省、自治区、直辖市人民政府文物行政部门应当建立文物购销、拍卖信息与信用管理系统，推动文物流通领域诚信建设。文物销售单位购买、销售文物，文物拍卖企业拍卖文物，应当按照国家有关规定作出记录，并于销售、拍卖文物后三十日内报省、自治区、直辖市人民政府文物行政部门备案。拍卖文物时，委托人、买受人要求对其身份保密的，文物行政部门应当为其保密；法律、行政法规另有规定的除外。
第 75 条文物行政部门在审核拟拍卖的文物时，可以指定国有文物收藏单位优先购买其中的珍贵文物。购买价格由国有文物收藏单位的代表与文物的委托人协商确定。
-/

namespace CnLaw.Semantics.Administrative.CulturalRelics.CulturalRelicCollectionAndTrade
open CnLaw CnLaw.Organization


/-- 禁止买卖国有文物等第 68 条所列文物的禁止 -/
@[legal_model] def art68ProhibitedCulturalRelicSaleProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 68 "1"
        "禁止买卖下列文物："
     methods := [.literal]
     conclusion := "禁止买卖下列文物：（一）国有文物，但是国家允许的除外；（二）国有不可移动文物中的壁画、雕塑、建筑构件等，但是依法拆除的国有不可移动文物中的壁画、雕塑、建筑构件等不属于本法第三十一条第四款规定的应由文物收藏单位收藏的除外；（三）非国有馆藏珍贵文物；（四）国务院有关部门通报或者公告的被盗文物以及其他来源不符合本法第六十七条规定的文物；（五）外国政府、相关国际组织按照有关国际公约通报或者公告的流失文物。"
     scopeNote := "只核第 68 条禁止买卖所列五类文物的禁止，各类范围与但书由第一个事实承载；是否属于所列文物、是否发生买卖作为外部事实提供。"
     externalFacts := [
       "文物是否属于第 68 条所列五类范围（`relicFallsWithinArticle68Categories`）",
       "是否对该文物实施买卖（`tradedSuchRelic`）"
     ] },
   fun relicFallsWithinArticle68Categories tradedSuchRelic => relicFallsWithinArticle68Categories.and tradedSuchRelic⟩


theorem art68_prohibited_sale_iff (a b : FactStatus) :
    art68ProhibitedCulturalRelicSaleProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art68_prohibited_sale_negated_iff (a b : FactStatus) :
    art68ProhibitedCulturalRelicSaleProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art68_prohibited_sale_undetermined_iff (a b : FactStatus) :
    art68ProhibitedCulturalRelicSaleProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art68_prohibited_sale_boundaries :
    art68ProhibitedCulturalRelicSaleProhibition.expected .established .established = .established ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .negated .established = .negated ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .established .negated = .negated ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .negated .negated = .negated := by
  decide

theorem art68_prohibited_sale_unknown_boundaries :
    art68ProhibitedCulturalRelicSaleProhibition.expected .undetermined .established = .undetermined ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .established .undetermined = .undetermined ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .negated .undetermined = .negated ∧
      art68ProhibitedCulturalRelicSaleProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物收藏单位尊重并按照捐赠人意愿对受赠文物妥善收藏、保管和展示的义务 -/
@[legal_model] structure Art69DoneeOutcome where
  /-- 文物收藏单位尊重并按照捐赠人意愿对受赠文物妥善收藏、保管和展示的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art69DoneeRespectDonorWishesDuty :
    LegalModel (FactStatus → FactStatus → Art69DoneeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 69 "2"
        "文物收藏单位应当尊重并按照捐赠人的意愿，对受赠的文物妥善收藏、保管和展示。"
     methods := [.literal]
     conclusion := "文物收藏单位应当尊重并按照捐赠人的意愿，对受赠的文物妥善收藏、保管和展示。"
     scopeNote := "只核第 69 条第 2 款文物收藏单位对受赠文物按捐赠人意愿妥善收藏、保管、展示的义务。是否受赠、是否妥善收藏保管展示作为外部事实提供；第 1 款鼓励捐赠出借未单设模型。"
     externalFacts := [
       "文物收藏单位是否受赠文物（`donatedRelicsReceivedByCollectionUnit`）",
       "是否尊重并按照捐赠人意愿妥善收藏、保管和展示（`properlyCollectedPreservedAndDisplayedPerDonorWishes`）"
     ] },
   fun donatedRelicsReceivedByCollectionUnit properlyCollectedPreservedAndDisplayedPerDonorWishes =>
     let duty := donatedRelicsReceivedByCollectionUnit
     { dutyApplies := duty
       violated := donatedRelicsReceivedByCollectionUnit.and properlyCollectedPreservedAndDisplayedPerDonorWishes.not }⟩


theorem art69_donee_respect_duty_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art69_donee_respect_duty_negated_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art69_donee_respect_duty_undetermined_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art69_donee_respect_violation_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art69_donee_respect_violation_negated_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art69_donee_respect_violation_undetermined_iff (a b : FactStatus) :
    (art69DoneeRespectDonorWishesDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 国家禁止出境的文物不得转让、出租、抵押、质押给境外组织或者个人的禁止 -/
@[legal_model] def art69ExportProhibitedRelicTransactionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 69 "3"
        "国家禁止出境的文物，不得转让、出租、抵押、质押给境外组织或者个人。"
     methods := [.literal]
     conclusion := "国家禁止出境的文物，不得转让、出租、抵押、质押给境外组织或者个人。"
     scopeNote := "只核第 69 条第 3 款禁止出境的文物不得转让、出租、抵押、质押给境外组织或者个人的禁止。是否禁止出境、是否向境外组织或者个人实施上述行为作为外部事实提供。"
     externalFacts := [
       "文物是否属于国家禁止出境的文物（`relicProhibitedFromExport`）",
       "是否将文物转让、出租、抵押、质押给境外组织或者个人（`transferredLeasedMortgagedOrPledgedToOverseasEntity`）"
     ] },
   fun relicProhibitedFromExport transferredLeasedMortgagedOrPledgedToOverseasEntity => relicProhibitedFromExport.and transferredLeasedMortgagedOrPledgedToOverseasEntity⟩


theorem art69_export_prohibited_transaction_iff (a b : FactStatus) :
    art69ExportProhibitedRelicTransactionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art69_export_prohibited_transaction_negated_iff (a b : FactStatus) :
    art69ExportProhibitedRelicTransactionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art69_export_prohibited_transaction_undetermined_iff (a b : FactStatus) :
    art69ExportProhibitedRelicTransactionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art69_export_prohibited_transaction_boundaries :
    art69ExportProhibitedRelicTransactionProhibition.expected .established .established = .established ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .negated .established = .negated ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .established .negated = .negated ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .negated .negated = .negated := by
  decide

theorem art69_export_prohibited_transaction_unknown_boundaries :
    art69ExportProhibitedRelicTransactionProhibition.expected .undetermined .established = .undetermined ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .established .undetermined = .undetermined ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .negated .undetermined = .negated ∧
      art69ExportProhibitedRelicTransactionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物销售单位取得省、自治区、直辖市人民政府文物行政部门颁发的文物销售许可证的义务 -/
@[legal_model] structure Art70SalesLicenseOutcome where
  /-- 文物销售单位取得省、自治区、直辖市人民政府文物行政部门颁发的文物销售许可证的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art70SalesLicenseDuty :
    LegalModel (FactStatus → FactStatus → Art70SalesLicenseOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 70 "1"
        "文物销售单位应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物销售许可证。"
     methods := [.literal]
     conclusion := "文物销售单位应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物销售许可证。"
     scopeNote := "只核第 70 条第 1 款文物销售单位取得省级文物行政部门颁发的文物销售许可证的义务。是否作为销售单位、是否取得许可证作为外部事实提供。"
     externalFacts := [
       "是否作为文物销售单位从事销售（`actingAsCulturalRelicSalesUnit`）",
       "是否取得省级文物行政部门颁发的文物销售许可证（`obtainedProvincialCulturalRelicSalesLicense`）"
     ] },
   fun actingAsCulturalRelicSalesUnit obtainedProvincialCulturalRelicSalesLicense =>
     let duty := actingAsCulturalRelicSalesUnit
     { dutyApplies := duty
       violated := actingAsCulturalRelicSalesUnit.and obtainedProvincialCulturalRelicSalesLicense.not }⟩


theorem art70_sales_license_duty_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art70_sales_license_duty_negated_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art70_sales_license_duty_undetermined_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art70_sales_license_violation_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art70_sales_license_violation_negated_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art70_sales_license_violation_undetermined_iff (a b : FactStatus) :
    (art70SalesLicenseDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 文物销售单位不得从事文物拍卖经营活动、不得设立文物拍卖企业的禁止 -/
@[legal_model] def art70SalesUnitAuctionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 70 "2"
        "文物销售单位不得从事文物拍卖经营活动，不得设立文物拍卖企业。"
     methods := [.literal]
     conclusion := "文物销售单位不得从事文物拍卖经营活动，不得设立文物拍卖企业。"
     scopeNote := "只核第 70 条第 2 款文物销售单位不得从事文物拍卖经营活动或者设立文物拍卖企业的禁止，两项合并为一个违反要件。"
     externalFacts := [
       "是否属于文物销售单位（`isCulturalRelicSalesUnit`）",
       "是否从事文物拍卖经营活动或者设立文物拍卖企业（`engagedInRelicAuctionOrEstablishedAuctionEnterprise`）"
     ] },
   fun isCulturalRelicSalesUnit engagedInRelicAuctionOrEstablishedAuctionEnterprise => isCulturalRelicSalesUnit.and engagedInRelicAuctionOrEstablishedAuctionEnterprise⟩


theorem art70_sales_unit_auction_iff (a b : FactStatus) :
    art70SalesUnitAuctionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art70_sales_unit_auction_negated_iff (a b : FactStatus) :
    art70SalesUnitAuctionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art70_sales_unit_auction_undetermined_iff (a b : FactStatus) :
    art70SalesUnitAuctionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art70_sales_unit_auction_boundaries :
    art70SalesUnitAuctionProhibition.expected .established .established = .established ∧
      art70SalesUnitAuctionProhibition.expected .negated .established = .negated ∧
      art70SalesUnitAuctionProhibition.expected .established .negated = .negated ∧
      art70SalesUnitAuctionProhibition.expected .negated .negated = .negated := by
  decide

theorem art70_sales_unit_auction_unknown_boundaries :
    art70SalesUnitAuctionProhibition.expected .undetermined .established = .undetermined ∧
      art70SalesUnitAuctionProhibition.expected .established .undetermined = .undetermined ∧
      art70SalesUnitAuctionProhibition.expected .negated .undetermined = .negated ∧
      art70SalesUnitAuctionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 依法设立的拍卖企业经营文物拍卖的，取得省级文物行政部门颁发的文物拍卖许可证的义务 -/
@[legal_model] structure Art71AuctionLicenseOutcome where
  /-- 依法设立的拍卖企业经营文物拍卖的，取得省级文物行政部门颁发的文物拍卖许可证的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art71AuctionLicenseDuty :
    LegalModel (FactStatus → FactStatus → Art71AuctionLicenseOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 71 "1"
        "依法设立的拍卖企业经营文物拍卖的，应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物拍卖许可证。"
     methods := [.literal]
     conclusion := "依法设立的拍卖企业经营文物拍卖的，应当取得省、自治区、直辖市人民政府文物行政部门颁发的文物拍卖许可证。"
     scopeNote := "只核第 71 条第 1 款依法设立的拍卖企业经营文物拍卖时取得省级文物行政部门颁发的文物拍卖许可证的义务。"
     externalFacts := [
       "是否依法设立并经营文物拍卖（`lawfullyEstablishedAuctionEnterpriseOperatingRelicAuction`）",
       "是否取得省级文物行政部门颁发的文物拍卖许可证（`obtainedProvincialCulturalRelicAuctionLicense`）"
     ] },
   fun lawfullyEstablishedAuctionEnterpriseOperatingRelicAuction obtainedProvincialCulturalRelicAuctionLicense =>
     let duty := lawfullyEstablishedAuctionEnterpriseOperatingRelicAuction
     { dutyApplies := duty
       violated := lawfullyEstablishedAuctionEnterpriseOperatingRelicAuction.and obtainedProvincialCulturalRelicAuctionLicense.not }⟩


theorem art71_auction_license_duty_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art71_auction_license_duty_negated_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art71_auction_license_duty_undetermined_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art71_auction_license_violation_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art71_auction_license_violation_negated_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art71_auction_license_violation_undetermined_iff (a b : FactStatus) :
    (art71AuctionLicenseDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 文物拍卖企业不得从事文物销售经营活动、不得设立文物销售单位的禁止 -/
@[legal_model] def art71AuctionEnterpriseSalesProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 71 "2"
        "文物拍卖企业不得从事文物销售经营活动，不得设立文物销售单位。"
     methods := [.literal]
     conclusion := "文物拍卖企业不得从事文物销售经营活动，不得设立文物销售单位。"
     scopeNote := "只核第 71 条第 2 款文物拍卖企业不得从事文物销售经营活动或者设立文物销售单位的禁止，两项合并为一个违反要件。"
     externalFacts := [
       "是否属于文物拍卖企业（`isCulturalRelicAuctionEnterprise`）",
       "是否从事文物销售经营活动或者设立文物销售单位（`engagedInRelicSalesOrEstablishedSalesUnit`）"
     ] },
   fun isCulturalRelicAuctionEnterprise engagedInRelicSalesOrEstablishedSalesUnit => isCulturalRelicAuctionEnterprise.and engagedInRelicSalesOrEstablishedSalesUnit⟩


theorem art71_auction_enterprise_sales_iff (a b : FactStatus) :
    art71AuctionEnterpriseSalesProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art71_auction_enterprise_sales_negated_iff (a b : FactStatus) :
    art71AuctionEnterpriseSalesProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art71_auction_enterprise_sales_undetermined_iff (a b : FactStatus) :
    art71AuctionEnterpriseSalesProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art71_auction_enterprise_sales_boundaries :
    art71AuctionEnterpriseSalesProhibition.expected .established .established = .established ∧
      art71AuctionEnterpriseSalesProhibition.expected .negated .established = .negated ∧
      art71AuctionEnterpriseSalesProhibition.expected .established .negated = .negated ∧
      art71AuctionEnterpriseSalesProhibition.expected .negated .negated = .negated := by
  decide

theorem art71_auction_enterprise_sales_unknown_boundaries :
    art71AuctionEnterpriseSalesProhibition.expected .undetermined .established = .undetermined ∧
      art71AuctionEnterpriseSalesProhibition.expected .established .undetermined = .undetermined ∧
      art71AuctionEnterpriseSalesProhibition.expected .negated .undetermined = .negated ∧
      art71AuctionEnterpriseSalesProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物行政部门工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业的禁止 -/
@[legal_model] def art72AdministrationStaffParticipationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 72 "1"
        "文物行政部门的工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。"
     methods := [.literal]
     conclusion := "文物行政部门的工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。"
     scopeNote := "只核第 72 条第 1 款文物行政部门工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业的禁止。"
     externalFacts := [
       "是否属于文物行政部门工作人员（`isCulturalRelicAdministrationStaff`）",
       "是否举办或者参与举办文物销售单位或者文物拍卖企业（`establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise`）"
     ] },
   fun isCulturalRelicAdministrationStaff establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise => isCulturalRelicAdministrationStaff.and establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise⟩


theorem art72_admin_staff_participation_iff (a b : FactStatus) :
    art72AdministrationStaffParticipationProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art72_admin_staff_participation_negated_iff (a b : FactStatus) :
    art72AdministrationStaffParticipationProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art72_admin_staff_participation_undetermined_iff (a b : FactStatus) :
    art72AdministrationStaffParticipationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art72_admin_staff_participation_boundaries :
    art72AdministrationStaffParticipationProhibition.expected .established .established = .established ∧
      art72AdministrationStaffParticipationProhibition.expected .negated .established = .negated ∧
      art72AdministrationStaffParticipationProhibition.expected .established .negated = .negated ∧
      art72AdministrationStaffParticipationProhibition.expected .negated .negated = .negated := by
  decide

theorem art72_admin_staff_participation_unknown_boundaries :
    art72AdministrationStaffParticipationProhibition.expected .undetermined .established = .undetermined ∧
      art72AdministrationStaffParticipationProhibition.expected .established .undetermined = .undetermined ∧
      art72AdministrationStaffParticipationProhibition.expected .negated .undetermined = .negated ∧
      art72AdministrationStaffParticipationProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物收藏单位及其工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业的禁止 -/
@[legal_model] def art72CollectionUnitParticipationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 72 "2"
        "文物收藏单位及其工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。"
     methods := [.literal]
     conclusion := "文物收藏单位及其工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业。"
     scopeNote := "只核第 72 条第 2 款文物收藏单位及其工作人员不得举办或者参与举办文物销售单位或者文物拍卖企业的禁止。"
     externalFacts := [
       "是否属于文物收藏单位或者其工作人员（`isRelicCollectionUnitOrStaff`）",
       "是否举办或者参与举办文物销售单位或者文物拍卖企业（`establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise`）"
     ] },
   fun isRelicCollectionUnitOrStaff establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise => isRelicCollectionUnitOrStaff.and establishedOrParticipatedInRelicSalesUnitOrAuctionEnterprise⟩


theorem art72_collection_participation_iff (a b : FactStatus) :
    art72CollectionUnitParticipationProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art72_collection_participation_negated_iff (a b : FactStatus) :
    art72CollectionUnitParticipationProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art72_collection_participation_undetermined_iff (a b : FactStatus) :
    art72CollectionUnitParticipationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art72_collection_participation_boundaries :
    art72CollectionUnitParticipationProhibition.expected .established .established = .established ∧
      art72CollectionUnitParticipationProhibition.expected .negated .established = .negated ∧
      art72CollectionUnitParticipationProhibition.expected .established .negated = .negated ∧
      art72CollectionUnitParticipationProhibition.expected .negated .negated = .negated := by
  decide

theorem art72_collection_participation_unknown_boundaries :
    art72CollectionUnitParticipationProhibition.expected .undetermined .established = .undetermined ∧
      art72CollectionUnitParticipationProhibition.expected .established .undetermined = .undetermined ∧
      art72CollectionUnitParticipationProhibition.expected .negated .undetermined = .negated ∧
      art72CollectionUnitParticipationProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 禁止设立外商投资的文物销售单位或者文物拍卖企业的禁止 -/
@[legal_model] def art72ForeignInvestmentProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 72 "3"
        "禁止设立外商投资的文物销售单位或者文物拍卖企业。"
     methods := [.literal]
     conclusion := "禁止设立外商投资的文物销售单位或者文物拍卖企业。"
     scopeNote := "只核第 72 条第 3 款禁止设立外商投资的文物销售单位或者文物拍卖企业的禁止。是否设立相关企业、是否属于外商投资作为外部事实提供。"
     externalFacts := [
       "是否设立文物销售单位或者文物拍卖企业（`relicSalesUnitOrAuctionEnterpriseEstablished`）",
       "是否属于外商投资（`foreignInvested`）"
     ] },
   fun relicSalesUnitOrAuctionEnterpriseEstablished foreignInvested => relicSalesUnitOrAuctionEnterpriseEstablished.and foreignInvested⟩


theorem art72_foreign_investment_iff (a b : FactStatus) :
    art72ForeignInvestmentProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art72_foreign_investment_negated_iff (a b : FactStatus) :
    art72ForeignInvestmentProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art72_foreign_investment_undetermined_iff (a b : FactStatus) :
    art72ForeignInvestmentProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art72_foreign_investment_boundaries :
    art72ForeignInvestmentProhibition.expected .established .established = .established ∧
      art72ForeignInvestmentProhibition.expected .negated .established = .negated ∧
      art72ForeignInvestmentProhibition.expected .established .negated = .negated ∧
      art72ForeignInvestmentProhibition.expected .negated .negated = .negated := by
  decide

theorem art72_foreign_investment_unknown_boundaries :
    art72ForeignInvestmentProhibition.expected .undetermined .established = .undetermined ∧
      art72ForeignInvestmentProhibition.expected .established .undetermined = .undetermined ∧
      art72ForeignInvestmentProhibition.expected .negated .undetermined = .negated ∧
      art72ForeignInvestmentProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 除文物销售单位、文物拍卖企业外，其他单位或者个人不得从事文物商业经营活动的禁止 -/
@[legal_model] def art72OthersCommercialOperationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 72 "4"
        "除文物销售单位、文物拍卖企业外，其他单位或者个人不得从事文物商业经营活动。"
     methods := [.literal]
     conclusion := "除文物销售单位、文物拍卖企业外，其他单位或者个人不得从事文物商业经营活动。"
     scopeNote := "只核第 72 条第 4 款文物销售单位、文物拍卖企业以外的单位或者个人不得从事文物商业经营活动的禁止。主体性质与经营行为由外部事实提供。"
     externalFacts := [
       "是否属于文物销售单位、文物拍卖企业以外的单位或者个人（`notRelicSalesUnitOrAuctionEnterprise`）",
       "是否从事文物商业经营活动（`engagedInRelicCommercialOperation`）"
     ] },
   fun notRelicSalesUnitOrAuctionEnterprise engagedInRelicCommercialOperation => notRelicSalesUnitOrAuctionEnterprise.and engagedInRelicCommercialOperation⟩


theorem art72_others_commercial_iff (a b : FactStatus) :
    art72OthersCommercialOperationProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art72_others_commercial_negated_iff (a b : FactStatus) :
    art72OthersCommercialOperationProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art72_others_commercial_undetermined_iff (a b : FactStatus) :
    art72OthersCommercialOperationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art72_others_commercial_boundaries :
    art72OthersCommercialOperationProhibition.expected .established .established = .established ∧
      art72OthersCommercialOperationProhibition.expected .negated .established = .negated ∧
      art72OthersCommercialOperationProhibition.expected .established .negated = .negated ∧
      art72OthersCommercialOperationProhibition.expected .negated .negated = .negated := by
  decide

theorem art72_others_commercial_unknown_boundaries :
    art72OthersCommercialOperationProhibition.expected .undetermined .established = .undetermined ∧
      art72OthersCommercialOperationProhibition.expected .established .undetermined = .undetermined ∧
      art72OthersCommercialOperationProhibition.expected .negated .undetermined = .negated ∧
      art72OthersCommercialOperationProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物销售单位不得销售、文物拍卖企业不得拍卖第 68 条规定文物的禁止 -/
@[legal_model] def art73ProhibitedRelicSaleOrAuctionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 73 "1"
        "文物销售单位不得销售、文物拍卖企业不得拍卖本法第六十八条规定的文物。"
     methods := [.literal]
     conclusion := "文物销售单位不得销售、文物拍卖企业不得拍卖本法第六十八条规定的文物。"
     scopeNote := "只核第 73 条第 1 款文物销售单位不得销售、文物拍卖企业不得拍卖第 68 条规定文物的禁止。第 68 条范围由外部判断。"
     externalFacts := [
       "是否由文物销售单位销售或者文物拍卖企业拍卖（`soldBySalesUnitOrAuctionedByAuctionEnterprise`）",
       "文物是否属于第 68 条规定的文物（`relicFallsWithinArticle68Categories`）"
     ] },
   fun soldBySalesUnitOrAuctionedByAuctionEnterprise relicFallsWithinArticle68Categories => soldBySalesUnitOrAuctionedByAuctionEnterprise.and relicFallsWithinArticle68Categories⟩


theorem art73_prohibited_relic_sale_auction_iff (a b : FactStatus) :
    art73ProhibitedRelicSaleOrAuctionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art73_prohibited_relic_sale_auction_negated_iff (a b : FactStatus) :
    art73ProhibitedRelicSaleOrAuctionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art73_prohibited_relic_sale_auction_undetermined_iff (a b : FactStatus) :
    art73ProhibitedRelicSaleOrAuctionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art73_prohibited_relic_sale_auction_boundaries :
    art73ProhibitedRelicSaleOrAuctionProhibition.expected .established .established = .established ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .negated .established = .negated ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .established .negated = .negated ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .negated .negated = .negated := by
  decide

theorem art73_prohibited_relic_sale_auction_unknown_boundaries :
    art73ProhibitedRelicSaleOrAuctionProhibition.expected .undetermined .established = .undetermined ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .established .undetermined = .undetermined ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .negated .undetermined = .negated ∧
      art73ProhibitedRelicSaleOrAuctionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 文物拍卖企业拍卖的文物在拍卖前经省级文物行政部门审核并报国务院文物行政部门备案的义务 -/
@[legal_model] structure Art73AuctionReviewOutcome where
  /-- 文物拍卖企业拍卖的文物在拍卖前经省级文物行政部门审核并报国务院文物行政部门备案的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art73AuctionReviewAndFilingDuty :
    LegalModel (FactStatus → FactStatus → Art73AuctionReviewOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 73 "2"
        "文物拍卖企业拍卖的文物，在拍卖前应当经省、自治区、直辖市人民政府文物行政部门依照前款规定进行审核，并报国务院文物行政部门备案。"
     methods := [.literal]
     conclusion := "文物拍卖企业拍卖的文物，在拍卖前应当经省、自治区、直辖市人民政府文物行政部门依照前款规定进行审核，并报国务院文物行政部门备案。"
     scopeNote := "只核第 73 条第 2 款文物拍卖企业在拍卖前经省级文物行政部门审核并报国务院文物行政部门备案的义务，审核与备案合并为一个履行要件。"
     externalFacts := [
       "文物拍卖企业是否拟拍卖文物（`relicAuctionEnterprisePlansAuction`）",
       "拍卖前是否经省级文物行政部门审核并报国务院文物行政部门备案（`reviewedByProvincialDeptAndFiledWithStateCouncilDeptBeforeAuction`）"
     ] },
   fun relicAuctionEnterprisePlansAuction reviewedByProvincialDeptAndFiledWithStateCouncilDeptBeforeAuction =>
     let duty := relicAuctionEnterprisePlansAuction
     { dutyApplies := duty
       violated := relicAuctionEnterprisePlansAuction.and reviewedByProvincialDeptAndFiledWithStateCouncilDeptBeforeAuction.not }⟩


theorem art73_auction_review_duty_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art73_auction_review_duty_negated_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art73_auction_review_duty_undetermined_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art73_auction_review_violation_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art73_auction_review_violation_negated_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art73_auction_review_violation_undetermined_iff (a b : FactStatus) :
    (art73AuctionReviewAndFilingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 文物销售单位销售文物、文物拍卖企业拍卖文物进行虚假宣传或者不如实表述文物信息的禁止 -/
@[legal_model] def art73FalsePromotionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 73 "3"
        "文物销售单位销售文物、文物拍卖企业拍卖文物，应当如实表述文物的相关信息，不得进行虚假宣传。"
     methods := [.literal]
     conclusion := "文物销售单位销售文物、文物拍卖企业拍卖文物，应当如实表述文物的相关信息，不得进行虚假宣传。"
     scopeNote := "只核第 73 条第 3 款文物销售、拍卖中不得虚假宣传的义务性禁止。是否销售拍卖、是否存在虚假宣传或者表述不实作为外部事实提供。"
     externalFacts := [
       "是否由文物销售单位销售文物或者文物拍卖企业拍卖文物（`relicSoldBySalesUnitOrAuctionedByAuctionEnterprise`）",
       "是否进行虚假宣传或者不如实表述文物相关信息（`falsePromotionOrUntruthfulDescription`）"
     ] },
   fun relicSoldBySalesUnitOrAuctionedByAuctionEnterprise falsePromotionOrUntruthfulDescription => relicSoldBySalesUnitOrAuctionedByAuctionEnterprise.and falsePromotionOrUntruthfulDescription⟩


theorem art73_false_promotion_iff (a b : FactStatus) :
    art73FalsePromotionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art73_false_promotion_negated_iff (a b : FactStatus) :
    art73FalsePromotionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art73_false_promotion_undetermined_iff (a b : FactStatus) :
    art73FalsePromotionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art73_false_promotion_boundaries :
    art73FalsePromotionProhibition.expected .established .established = .established ∧
      art73FalsePromotionProhibition.expected .negated .established = .negated ∧
      art73FalsePromotionProhibition.expected .established .negated = .negated ∧
      art73FalsePromotionProhibition.expected .negated .negated = .negated := by
  decide

theorem art73_false_promotion_unknown_boundaries :
    art73FalsePromotionProhibition.expected .undetermined .established = .undetermined ∧
      art73FalsePromotionProhibition.expected .established .undetermined = .undetermined ∧
      art73FalsePromotionProhibition.expected .negated .undetermined = .negated ∧
      art73FalsePromotionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 省、自治区、直辖市人民政府文物行政部门建立文物购销、拍卖信息与信用管理系统并推动诚信建设的义务 -/
@[legal_model] structure Art74InfoSystemOutcome where
  /-- 省、自治区、直辖市人民政府文物行政部门建立文物购销、拍卖信息与信用管理系统并推动诚信建设的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art74InfoAndCreditSystemDuty :
    LegalModel (FactStatus → FactStatus → Art74InfoSystemOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 74 "1"
        "省、自治区、直辖市人民政府文物行政部门应当建立文物购销、拍卖信息与信用管理系统，推动文物流通领域诚信建设。"
     methods := [.literal]
     conclusion := "省、自治区、直辖市人民政府文物行政部门应当建立文物购销、拍卖信息与信用管理系统，推动文物流通领域诚信建设。"
     scopeNote := "只核第 74 条第 1 款前半句省级文物行政部门建立文物购销、拍卖信息与信用管理系统的义务。"
     externalFacts := [
       "是否为省级人民政府文物行政部门（`isProvincialCulturalRelicDepartment`）",
       "是否建立文物购销、拍卖信息与信用管理系统并推动诚信建设（`establishedRelicInfoAndCreditManagementSystem`）"
     ] },
   fun isProvincialCulturalRelicDepartment establishedRelicInfoAndCreditManagementSystem =>
     let duty := isProvincialCulturalRelicDepartment
     { dutyApplies := duty
       violated := isProvincialCulturalRelicDepartment.and establishedRelicInfoAndCreditManagementSystem.not }⟩


theorem art74_info_credit_system_duty_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art74_info_credit_system_duty_negated_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art74_info_credit_system_duty_undetermined_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art74_info_credit_system_violation_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art74_info_credit_system_violation_negated_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art74_info_credit_system_violation_undetermined_iff (a b : FactStatus) :
    (art74InfoAndCreditSystemDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 文物销售单位购买、销售文物，文物拍卖企业拍卖文物，按照国家规定作出记录并于销售、拍卖文物后三十日内报省级文物行政部门备案的义务 -/
@[legal_model] structure Art74RecordFilingOutcome where
  /-- 文物销售单位购买、销售文物，文物拍卖企业拍卖文物，按照国家规定作出记录并于销售、拍卖文物后三十日内报省级文物行政部门备案的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art74RecordAndThirtyDayFilingDuty :
    LegalModel (FactStatus → FactStatus → Art74RecordFilingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 74 "1"
        "文物销售单位购买、销售文物，文物拍卖企业拍卖文物，应当按照国家有关规定作出记录，并于销售、拍卖文物后三十日内报省、自治区、直辖市人民政府文物行政部门备案。"
     methods := [.literal]
     conclusion := "文物销售单位购买、销售文物，文物拍卖企业拍卖文物，应当按照国家有关规定作出记录，并于销售、拍卖文物后三十日内报省、自治区、直辖市人民政府文物行政部门备案。"
     scopeNote := "只核第 74 条第 1 款后半句文物销售单位购买、销售文物，文物拍卖企业拍卖文物后按规定记录并于三十日内备案的义务，记录与三十日内备案合并为一个履行要件。"
     externalFacts := [
       "是否属于文物销售单位购买、销售文物或者文物拍卖企业拍卖文物（`relicPurchasedSoldOrAuctionedByLicensedEntity`）",
       "是否按规定作出记录并在销售、拍卖后三十日内报省级文物行政部门备案（`recordedAndFiledWithinThirtyDays`）"
     ] },
   fun relicPurchasedSoldOrAuctionedByLicensedEntity recordedAndFiledWithinThirtyDays =>
     let duty := relicPurchasedSoldOrAuctionedByLicensedEntity
     { dutyApplies := duty
       violated := relicPurchasedSoldOrAuctionedByLicensedEntity.and recordedAndFiledWithinThirtyDays.not }⟩


theorem art74_record_filing_duty_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art74_record_filing_duty_negated_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art74_record_filing_duty_undetermined_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art74_record_filing_violation_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art74_record_filing_violation_negated_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art74_record_filing_violation_undetermined_iff (a b : FactStatus) :
    (art74RecordAndThirtyDayFilingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 拍卖文物时委托人、买受人要求对其身份保密，文物行政部门为其保密的义务 -/
@[legal_model] structure Art74ConfidentialityOutcome where
  /-- 拍卖文物时委托人、买受人要求对其身份保密，文物行政部门为其保密的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art74IdentityConfidentialityDuty :
    LegalModel (FactStatus → FactStatus → Art74ConfidentialityOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_004", "2025-03-01"⟩ 74 "2"
        "拍卖文物时，委托人、买受人要求对其身份保密的，文物行政部门应当为其保密；法律、行政法规另有规定的除外。"
     methods := [.literal]
     conclusion := "拍卖文物时，委托人、买受人要求对其身份保密的，文物行政部门应当为其保密；法律、行政法规另有规定的除外。"
     scopeNote := "只核第 74 条第 2 款拍卖文物时委托人、买受人要求身份保密情形下文物行政部门的保密义务，法律、行政法规另有规定的除外由外部事实判断。"
     externalFacts := [
       "拍卖文物时委托人、买受人是否要求对其身份保密（`consignorOrBuyerRequestedIdentityConfidentiality`）",
       "文物行政部门是否为其保密（`keptIdentityConfidential`）"
     ] },
   fun consignorOrBuyerRequestedIdentityConfidentiality keptIdentityConfidential =>
     let duty := consignorOrBuyerRequestedIdentityConfidentiality
     { dutyApplies := duty
       violated := consignorOrBuyerRequestedIdentityConfidentiality.and keptIdentityConfidential.not }⟩


theorem art74_confidentiality_duty_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art74_confidentiality_duty_negated_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art74_confidentiality_duty_undetermined_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art74_confidentiality_violation_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art74_confidentiality_violation_negated_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art74_confidentiality_violation_undetermined_iff (a b : FactStatus) :
    (art74IdentityConfidentialityDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Administrative.CulturalRelics.CulturalRelicCollectionAndTrade
