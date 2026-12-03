# llmpulse::FactCheckSheet


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Pass it as fact_sheet_id to the other Fact Check endpoints | 
**name** | **character** |  | 
**period** | **character** | The period its facts cover, such as 9M 2026; null when its facts are simply true now | [optional] 
**status** | **character** | draft: checks nothing yet; active: checks answers; archived: replaced, ended or stopped, keeps its results | [Enum: [draft, active, archived]] 
**checks_from** | **character** | It checks answers from this day | 
**checks_until** | **character** | The last day it checks answers, or null to check until another fact sheet replaces it | [optional] 
**collection** | [**FactCheckSheetCollection**](FactCheckSheet_collection.md) |  | [optional] 
**facts** | **integer** | Accepted facts it checks answers against | 
**answers_checked** | **integer** | Answers it checked to date | 
**errors** | **integer** | Its confirmed errors | 
**created_at** | **character** |  | [optional] 
**app_url** | **character** | The fact sheet&#39;s results in the app | [optional] 


