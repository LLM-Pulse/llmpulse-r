# llmpulse::FactCheckFindingResponseAllOfPages


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url** | **character** |  | [optional] 
**domain** | **character** |  | [optional] 
**title** | **character** |  | [optional] 
**ownership** | **character** |  | [optional] [Enum: [owned, competitor, third_party]] 
**verdict** | **character** | states_wrong: the page states the error; both: it states the error and the truth | [optional] [Enum: [states_wrong, both]] 
**cited_in** | **integer** | Answers that cite the page next to the error | [optional] 
**quote** | **character** |  | [optional] 
**action** | **character** |  | [optional] [Enum: [update_page, request_correction, publish_correction]] 


