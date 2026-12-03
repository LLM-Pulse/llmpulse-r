# llmpulse::FactCheckSummaryResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **integer** |  | 
**enabled** | **character** | Fact Check is on for the project. When false every count is zero. | 
**fact_sheet** | [**FactCheckSheetRef**](FactCheckSheetRef.md) |  | [optional] 
**from** | **character** |  | 
**to** | **character** |  | 
**model** | **character** | The AI model the counts are narrowed to, or null for all | [optional] 
**facts_status** | **character** | The read of the brand&#39;s site: idle before the first read, building while it runs, ready once read, failed when the last read failed; null while Fact Check is off and for a fact sheet | [optional] 
**facts_refreshed_at** | **character** |  | [optional] 
**first_results_at** | **character** | When the first check against the website finished. Null until then, and for a fact sheet. | [optional] 
**first_check** | [**FactCheckSummaryResponseFirstCheck**](FactCheckSummaryResponse_first_check.md) |  | [optional] 
**answers_checked** | **integer** | Answers checked in the window | 
**answers_with_error** | **integer** | Checked answers holding at least one confirmed error | [optional] 
**accuracy** | **numeric** | Percentage of checked answers with no confirmed error, 0 to 100. Null until an answer was checked. | 
**answers_waiting** | **integer** | Answers queued for a check, project-wide | [optional] 
**findings_verifying** | **integer** | Findings waiting for the second pass against the live site, project-wide | [optional] 
**findings** | [**FactCheckSummaryResponseFindings**](FactCheckSummaryResponse_findings.md) |  | 
**pages_stating_errors** | **integer** | Cited pages that state a confirmed error seen in the window | [optional] 
**granularity** | **character** | The tracking period of accuracy_series: day, week or month, from the account tracking cadence; null while Fact Check is off | [optional] 
**accuracy_series** | [**array[FactCheckSeriesPoint]**](FactCheckSeriesPoint.md) | Accuracy per tracking period, only for periods with checked answers | 
**app_url** | **character** | The Fact Check page in the app | [optional] 
**request_id** | **character** |  | [optional] 


