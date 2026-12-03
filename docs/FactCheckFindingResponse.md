# llmpulse::FactCheckFindingResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** |  | 
**title** | **character** | What the AI answers say | 
**truth** | **character** | What is true, from the brand&#39;s facts | [optional] 
**topic** | **character** |  | [Enum: [pricing, plans, product, policies, support, company, coverage, other]] 
**severity** | **character** |  | [Enum: [high, medium, low]] 
**status** | **character** |  | [Enum: [confirmed, partly_true, not_error]] 
**fixed_at** | **character** | When someone marked the source of the error fixed | [optional] 
**project_id** | **integer** |  | 
**fact_sheet** | [**FactCheckSheetRef**](FactCheckSheetRef.md) |  | [optional] 
**from** | **character** |  | [optional] 
**to** | **character** |  | [optional] 
**explanation** | **character** | Why the claim is wrong | [optional] 
**evidence_quote** | **character** | What the brand&#39;s site says | [optional] 
**evidence_url** | **character** |  | [optional] 
**outdated** | **character** | The claim was true once; the site has since changed | [optional] 
**first_seen_at** | **character** |  | [optional] 
**last_seen_at** | **character** |  | [optional] 
**own_site** | **character** | A page of the brand&#39;s own site states it | [optional] 
**fact** | [**FactCheckFindingResponseAllOfFact**](FactCheckFindingResponse_allOf_fact.md) |  | [optional] 
**answers** | **integer** | Answers in the window that repeat it | 
**share** | **numeric** | Percentage of the answers checked in the window that repeat it, 0 to 100 | 
**models** | [**array[FactCheckFindingResponseAllOfModels]**](FactCheckFindingResponse_allOf_models.md) | Answers that repeat it per AI model, all time | 
**examples** | [**array[FactCheckFindingResponseAllOfExamples]**](FactCheckFindingResponse_allOf_examples.md) | The latest answers that repeat it, all time (at most 5) | 
**pages_checked** | **character** | False while the cited pages are still being read | [optional] 
**pages** | [**array[FactCheckFindingResponseAllOfPages]**](FactCheckFindingResponse_allOf_pages.md) | Cited pages that state the error | 
**granularity** | **character** | The tracking period of series: day, week or month; null for a not_error finding | [optional] 
**series** | [**array[FactCheckSeriesPoint]**](FactCheckSeriesPoint.md) | Share of the answers checked that repeat it, per tracking period | 
**fix_impact** | [**FactCheckFindingResponseAllOfFixImpact**](FactCheckFindingResponse_allOf_fix_impact.md) |  | [optional] 
**app_url** | **character** |  | [optional] 
**request_id** | **character** |  | [optional] 


