# llmpulse::FactCheckFactsResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **integer** |  | 
**enabled** | **character** | Fact Check is on for the project. When false data is empty. | 
**fact_sheet** | [**FactCheckSheetRef**](FactCheckSheetRef.md) |  | [optional] 
**filters** | [**FactCheckFactsResponseFilters**](FactCheckFactsResponse_filters.md) |  | [optional] 
**max_facts** | **integer** | The most facts that can be active at once | [optional] 
**facts_status** | **character** | idle, building, ready or failed, as in GET /fact_check/summary; null while Fact Check is off and for a fact sheet | [optional] 
**facts_refreshed_at** | **character** |  | [optional] 
**total** | **integer** |  | 
**data** | [**array[FactCheckFact]**](FactCheckFact.md) |  | 
**request_id** | **character** |  | [optional] 


