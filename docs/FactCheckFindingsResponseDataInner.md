# llmpulse::FactCheckFindingsResponseDataInner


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
**answers** | **integer** | Answers in the window that repeat it | 
**share** | **numeric** | Percentage of the answers checked in the window that repeat it, 0 to 100 | 
**last_seen_at** | **character** | The latest answer in the window that repeats it | [optional] 
**own_site** | **character** | A page of the brand&#39;s own site states it, so the fix is on that site | [optional] 
**fact_id** | **integer** | The fact it contradicts (GET /fact_check/facts) | [optional] 
**app_url** | **character** | The finding&#39;s page in the app | [optional] 


