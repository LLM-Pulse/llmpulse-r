# llmpulse::PromptRecord


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** |  | 
**prompt_text** | **character** |  | 
**collection_id** | **integer** | Primary tag, when the prompt has one | 
**collection_ids** | **array[integer]** | Every tag the prompt belongs to | 
**tags** | [**array[TagRef]**](TagRef.md) |  | 
**country_code** | **character** |  | 
**language_code** | **character** |  | 
**location** | [**TrackingLocation**](TrackingLocation.md) |  | [optional] 
**location_id** | **integer** | Saved tracking location ID, or null for country-level prompts | [optional] 
**location_label** | **character** | Saved tracking location label, or null for country-level prompts | [optional] 
**location_kind** | **character** | Saved tracking location kind (city, neighborhood or point), or null for country-level prompts | [optional] 
**prompt_type** | **character** | Search intent: informational, navigational, commercial or transactional. Null until the prompt is classified | 
**brand_kind** | **character** | Brand focus: brand, brand_other or non_brand. Null until the prompt is classified | 
**last_executed_at** | **character** | Null until the prompt has run | 
**tracked** | **character** | Whether scheduled runs include this prompt. False when its project is paused or beyond the plan&#39;s project limit, when the prompt is beyond the plan&#39;s prompt limit (the oldest prompts up to the limit run), or while a located prompt is waiting for location tracking rollout | 
**untracked_reason** | **character** | Why tracked is false: pitch_project, paused, project_limit, prompt_limit or location_pending. Null when tracked | 
**app_url** | **character** | Opens this prompt in the app. The link names its project, so it opens there for any user with access to that project | 


