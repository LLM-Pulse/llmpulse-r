# llmpulse::FactCheckFindingsResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **integer** |  | 
**enabled** | **character** | Fact Check is on for the project. When false data is empty. | 
**from** | **character** |  | [optional] 
**to** | **character** |  | [optional] 
**filters** | [**FactCheckFindingsResponseFilters**](FactCheckFindingsResponse_filters.md) |  | [optional] 
**page** | **integer** |  | [optional] 
**per_page** | **integer** |  | [optional] 
**total** | **integer** |  | 
**data** | [**array[FactCheckFindingsResponseDataInner]**](FactCheckFindingsResponse_data_inner.md) |  | 
**request_id** | **character** |  | [optional] 


