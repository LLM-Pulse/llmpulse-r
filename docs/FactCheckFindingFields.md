# llmpulse::FactCheckFindingFields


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


