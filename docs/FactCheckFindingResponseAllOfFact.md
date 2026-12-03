# llmpulse::FactCheckFindingResponseAllOfFact

The fact it contradicts; null when the finding has none

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** |  | 
**statement** | **character** |  | 
**topic** | **character** |  | [Enum: [pricing, plans, product, policies, support, company, coverage, other]] 
**status** | **character** | active (in use), conflict (waiting for the team to pick a side), off (turned off by the team); a finding&#39;s fact may also be superseded or rejected | 
**period** | **character** | The period a fact sheet&#39;s figure covers; null for a fact that is simply true now and for every fact read from the website | [optional] 
**origin** | **character** | site or verification: read from the brand&#39;s website; customer_choice, customer_edit, manual: set by the brand&#39;s team | [Enum: [site, verification, customer_choice, customer_edit, manual]] 
**team** | **character** | Set by the brand&#39;s team rather than read from the site | 
**source_url** | **character** |  | [optional] 
**observed_on** | **character** | When the site was read for it | [optional] 
**original_statement** | **character** | The site&#39;s wording, when the team reworded the fact | [optional] 
**conflict_key** | **character** | Groups a conflict&#39;s options (the team&#39;s fact and what the site says against it) | [optional] 


