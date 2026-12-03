# llmpulse::FactCheckSheetsResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **integer** |  | 
**enabled** | **character** | Fact Check is on for the project. When false data is empty. | 
**filters** | [**FactCheckFactsResponseFilters**](FactCheckFactsResponse_filters.md) |  | [optional] 
**page** | **integer** |  | [optional] 
**per_page** | **integer** |  | [optional] 
**total** | **integer** |  | 
**data** | [**array[FactCheckSheet]**](FactCheckSheet.md) |  | 
**request_id** | **character** |  | [optional] 


