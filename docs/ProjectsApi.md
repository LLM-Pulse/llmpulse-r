# ProjectsApi

All URIs are relative to *https://api.llmpulse.ai/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreateProject**](ProjectsApi.md#CreateProject) | **POST** /projects | Create a project (fast mode)
[**CreateProjectDraft**](ProjectsApi.md#CreateProjectDraft) | **POST** /project_drafts | Start a project draft (wizard step 1)
[**DeleteProject**](ProjectsApi.md#DeleteProject) | **DELETE** /projects/{id} | Delete a project
[**FinalizeProjectDraft**](ProjectsApi.md#FinalizeProjectDraft) | **POST** /project_drafts/{id}/finalize | Finalize a draft into a real project
[**GetProjectDetails**](ProjectsApi.md#GetProjectDetails) | **GET** /dimensions/projects/{id} | Project details
[**GetProjectDraft**](ProjectsApi.md#GetProjectDraft) | **GET** /project_drafts/{id} | Read a project draft
[**ListLocales**](ProjectsApi.md#ListLocales) | **GET** /dimensions/locales | List locales with data
[**ListModels**](ProjectsApi.md#ListModels) | **GET** /dimensions/models | List models with data
[**ListProjects**](ProjectsApi.md#ListProjects) | **GET** /dimensions/projects | List projects
[**UpdateProject**](ProjectsApi.md#UpdateProject) | **PATCH** /projects/{id} | Update a project profile (Brand Book)
[**UpdateProjectDraft**](ProjectsApi.md#UpdateProjectDraft) | **PATCH** /project_drafts/{id} | Submit a wizard step


# **CreateProject**
> ProjectCreateResponse CreateProject(project_create_request)

Create a project (fast mode)

Create a complete project in one call: project fields, prompts (queued for execution and categorization), collections tagging those prompts, competitors, weekly email subscription. With pitch true it creates a pitch project instead: a one-off snapshot for a prospect that runs once, takes no project slot and is deleted after 90 days unless converted; ERR_PLAN_REQUIRED when the account is below the Scale tier, on a trial or not an agency or platform account (error.meta.access says which), ERR_QUOTA_EXCEEDED when the month's pitch projects are used (error.meta.resets_on), ERR_INVALID_PARAM for more than 100 prompts or a domain the account tracks or pitched in the last 90 days. A prompt over 2,000 bytes returns ERR_INVALID_PARAM with error.meta.reason prompt_too_long before anything is created. Accounts billed per project type under a pricing agreement choose the project's type with project_type (such as core or lean; omitted, the account's default type), which sets its prompt cap and its price. The response lists same_domain_projects so an accidental duplicate is visible; it never blocks the create. Its prompts get their first answers within about 24 hours, as far as the account's allowance of AI answers for the cycle covers them; the rest run when the allowance resets. Idempotent via `external_identifier` (embed-enabled accounts only; replay returns 200 with the existing project). Requires a `read_write` scope API key.

### Example
```R
library(llmpulse)

# Create a project (fast mode)
#
# prepare function argument(s)
var_project_create_request <- ProjectCreateRequest$new("website_url_example", "name_example", "main_country_example", "main_language_example", "brand_name_example", "description_example", c("industry_example"), "business_model_example", "business_model_other_example", "target_audience_example", "brand_voice_example", "goals_example", c("primary_products_example"), c("matching_names_example"), c("prompts_example"), c(ProjectCreateRequest_collections_inner$new("name_example", c("prompts_example"))), c(ProjectCreateRequest_competitors_inner$new("domain_example", "brand_name_example", c("matching_names_example"))), ProjectCreateRequest_owned_media$new("youtube_channel_url_example", "instagram_profile_url_example", "facebook_page_url_example", "tiktok_profile_url_example", "app_store_url_example", "google_play_url_example"), "use_subdomain_example", "weekly_email_subscribed_example", "external_identifier_example", "execute_prompts_immediately_example", "pitch_example", "project_type_example") # ProjectCreateRequest | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateProject(var_project_create_requestdata_file = "result.txt")
result <- api_instance$CreateProject(var_project_create_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_create_request** | [**ProjectCreateRequest**](ProjectCreateRequest.md)|  | 

### Return type

[**ProjectCreateResponse**](ProjectCreateResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created |  -  |
| **200** | Idempotent replay (existing external_identifier) |  -  |
| **403** | Writes with a read-only key answer ERR_INSUFFICIENT_SCOPE, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with the same status: this operation acts on the whole account |  -  |
| **422** | Invalid parameters |  -  |

# **CreateProjectDraft**
> ProjectDraftResponse CreateProjectDraft(create_project_draft_request)

Start a project draft (wizard step 1)

Start the multi-step project-creation wizard. Returns a draft_id plus AI suggestions (name, description, industry, brand aliases) for the URL. Cold URLs can take up to ~2 minutes to analyze; pass suggest=false to skip AI and respond instantly. Drafts expire after 24h. Requires a `read_write` scope API key.

### Example
```R
library(llmpulse)

# Start a project draft (wizard step 1)
#
# prepare function argument(s)
var_create_project_draft_request <- createProjectDraft_request$new("website_url_example", "main_country_example", "main_language_example", "use_subdomain_example", "suggest_example", "execute_prompts_immediately_example") # CreateProjectDraftRequest | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateProjectDraft(var_create_project_draft_requestdata_file = "result.txt")
result <- api_instance$CreateProjectDraft(var_create_project_draft_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **create_project_draft_request** | [**CreateProjectDraftRequest**](CreateProjectDraftRequest.md)|  | 

### Return type

[**ProjectDraftResponse**](ProjectDraftResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Draft created; envelope with draft state, suggestions and limits |  -  |
| **422** | Invalid parameters |  -  |
| **403** | Writes with a read-only key answer ERR_INSUFFICIENT_SCOPE, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with the same status: this operation acts on the whole account |  -  |

# **DeleteProject**
> ProjectDeleteResponse DeleteProject(id)

Delete a project

Deletes a project, like Delete Project in Project Settings. The project disappears at once from the app, GET /dimensions/projects and every other endpoint, and frees a project slot. For 14 days it can be restored in the app (Account Settings > Deleted projects; there is no restore endpoint); after that a background job deletes its prompts, answers, mentions, citations, sentiment, competitors and metrics history for good. API keys limited to it stop reaching it at once and reach it again if it is restored; once it is deleted for good they lose it, and a key left with no project is revoked. A project that is already being deleted, or that the key cannot see, answers ERR_PROJECT_NOT_FOUND. Requires an account-wide `read_write` scope API key: a key limited to some projects answers ERR_KEY_PROJECT_SCOPED. A team member needs permission to delete projects.

### Example
```R
library(llmpulse)

# Delete a project
#
# prepare function argument(s)
var_id <- 56 # integer | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$DeleteProject(var_iddata_file = "result.txt")
result <- api_instance$DeleteProject(var_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **integer**|  | 

### Return type

[**ProjectDeleteResponse**](ProjectDeleteResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Deleted |  -  |
| **403** | A read-only key answers ERR_INSUFFICIENT_SCOPE and a key limited to some projects ERR_KEY_PROJECT_SCOPED: deleting a project acts on the whole account. A team member whose permissions do not grant deleting projects answers ERR_INSUFFICIENT_PERMISSION. All with the same status, and nothing is deleted |  -  |
| **404** | Resource not found |  -  |

# **FinalizeProjectDraft**
> FinalizeProjectDraft(id, finalize_project_draft_request = var.finalize_project_draft_request)

Finalize a draft into a real project

Creates the project with all accumulated draft data (same effects as POST /projects). Idempotent: finalizing an already-finalized draft returns 200 with the existing project. Optional overrides: weekly_email_subscribed, execute_prompts_immediately.

### Example
```R
library(llmpulse)

# Finalize a draft into a real project
#
# prepare function argument(s)
var_id <- "id_example" # character | 
var_finalize_project_draft_request <- finalizeProjectDraft_request$new("weekly_email_subscribed_example", "execute_prompts_immediately_example") # FinalizeProjectDraftRequest |  (Optional)

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
api_instance$FinalizeProjectDraft(var_id, finalize_project_draft_request = var_finalize_project_draft_request)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **character**|  | 
 **finalize_project_draft_request** | [**FinalizeProjectDraftRequest**](FinalizeProjectDraftRequest.md)|  | [optional] 

### Return type

void (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Project created |  -  |
| **200** | Idempotent replay |  -  |
| **403** | Writes with a read-only key answer ERR_INSUFFICIENT_SCOPE, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with the same status: this operation acts on the whole account |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

# **GetProjectDetails**
> ProjectDetails GetProjectDetails(id)

Project details

Detailed info for one project: matching_names, additional_owned_domains, industry, business model, primary products, target audience, brand voice, locale, app store IDs, prompt_limit (the project's own prompt cap, null without one), project_type (the pricing agreement type the project is billed as, such as core or lean, null without one), stats (incl. prompts_by_brand_kind counts and prompts_available, how many prompts can still be added: the lower of the project's free slots and the account's remaining prompts, null when neither caps it), data_coverage (models, countries and languages with data), the status of each data connection (search_console, ai_traffic, agent_traffic) with the connect_url where the user connects it, and for a pitch project its pitch_expires_at and pitch_run (when it ran, the AI models it asked and how many answers arrived).

### Example
```R
library(llmpulse)

# Project details
#
# prepare function argument(s)
var_id <- 56 # integer | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$GetProjectDetails(var_iddata_file = "result.txt")
result <- api_instance$GetProjectDetails(var_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **integer**|  | 

### Return type

[**ProjectDetails**](ProjectDetails.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Project details |  -  |
| **404** | Resource not found |  -  |

# **GetProjectDraft**
> ProjectDraftResponse GetProjectDraft(id, include_suggestions = FALSE)

Read a project draft

### Example
```R
library(llmpulse)

# Read a project draft
#
# prepare function argument(s)
var_id <- "id_example" # character | Draft id (draft_...)
var_include_suggestions <- FALSE # character | Cache-only: returns suggestions for the current step if already generated, never triggers AI (Optional)

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$GetProjectDraft(var_id, include_suggestions = var_include_suggestionsdata_file = "result.txt")
result <- api_instance$GetProjectDraft(var_id, include_suggestions = var_include_suggestions)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **character**| Draft id (draft_...) | 
 **include_suggestions** | **character**| Cache-only: returns suggestions for the current step if already generated, never triggers AI | [optional] [default to FALSE]

### Return type

[**ProjectDraftResponse**](ProjectDraftResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Draft envelope |  -  |
| **403** | Writes with a read-only key answer ERR_INSUFFICIENT_SCOPE, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with the same status: this operation acts on the whole account |  -  |
| **404** | Resource not found |  -  |

# **ListLocales**
> LocalesResponse ListLocales(project_id)

List locales with data

### Example
```R
library(llmpulse)

# List locales with data
#
# prepare function argument(s)
var_project_id <- 56 # integer | Project ID

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListLocales(var_project_iddata_file = "result.txt")
result <- api_instance$ListLocales(var_project_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **integer**| Project ID | 

### Return type

[**LocalesResponse**](LocalesResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Locales |  -  |

# **ListModels**
> ModelsResponse ListModels(project_id)

List models with data

### Example
```R
library(llmpulse)

# List models with data
#
# prepare function argument(s)
var_project_id <- 56 # integer | Project ID

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListModels(var_project_iddata_file = "result.txt")
result <- api_instance$ListModels(var_project_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **integer**| Project ID | 

### Return type

[**ModelsResponse**](ModelsResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Models |  -  |

# **ListProjects**
> ListProjects200Response ListProjects(pitch = "exclude", output = var.output)

List projects

All projects accessible with your API key. Pitch projects, one-off snapshots deleted 90 days after they are created, are left out unless pitch is include or only.

### Example
```R
library(llmpulse)

# List projects
#
# prepare function argument(s)
var_pitch <- "exclude" # character | exclude (default) leaves pitch projects out, include lists them with the tracked projects, only lists pitch projects alone (Optional)
var_output <- "output_example" # character | Rectangular output for BI tools (Tableau, Excel, Sheets, ELT). Omit for the default nested JSON. 'flat' returns the same metadata plus 'columns' and 'rows'; 'csv' returns those rows as text/csv. Errors are always returned as JSON. (Optional)

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListProjects(pitch = var_pitch, output = var_outputdata_file = "result.txt")
result <- api_instance$ListProjects(pitch = var_pitch, output = var_output)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pitch** | Enum [exclude, include, only] | exclude (default) leaves pitch projects out, include lists them with the tracked projects, only lists pitch projects alone | [optional] [default to &quot;exclude&quot;]
 **output** | Enum [flat, csv] | Rectangular output for BI tools (Tableau, Excel, Sheets, ELT). Omit for the default nested JSON. &#39;flat&#39; returns the same metadata plus &#39;columns&#39; and &#39;rows&#39;; &#39;csv&#39; returns those rows as text/csv. Errors are always returned as JSON. | [optional] 

### Return type

[**ListProjects200Response**](listProjects_200_response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Projects |  -  |

# **UpdateProject**
> ProjectUpdateResponse UpdateProject(id, update_project_request)

Update a project profile (Brand Book)

Updates the project name and profile, the same fields as Project Settings: name, brand_name, description, industry, business_model (plus business_model_other when it is OTHER), target_audience, brand_voice, goals, primary_products, matching_names, and the additional owned domains (additional_owned_domains). Send only the fields to change; unknown fields are rejected, and a request is applied whole or not at all. All seven Brand Book fields feed every GEO Writer task and prompt suggestions; only industry, description, and target_audience help Recommendations. A matching_names change re-runs mention/citation matching over the project history in the background, and an additional_owned_domains change reprocesses the past answers that cite an added or removed domain (rematching=true); further edits are rejected while that runs. Only the account owner can send additional_owned_domains: a team member key gets ERR_INSUFFICIENT_PERMISSION and nothing is applied. prompt_limit sets or (null) removes the project's own prompt cap, as in Account Settings > Prompt Limits. Only the account owner or a co-owner whose permissions grant Projects update can send it (Account Settings > Prompt Limits lets any co-owner change it; here a co-owner, like every team member, also needs Projects update): any other team member gets ERR_INSUFFICIENT_PERMISSION, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with nothing applied. A request that sends only prompt_limit is applied even while a rematch runs. project_type, for accounts billed per project type under a pricing agreement and sent on its own, moves the project to another of the account's types (such as core or lean): the new type's prompt cap applies at once and its price from the next renewal; it follows the prompt_limit rules on who may send it. pitch false, sent on its own, converts a pitch project into a tracked project, like Convert in the app: it keeps its answers and metrics, is no longer deleted, takes a project slot, and its prompts count against the prompt quota and run on the account's schedule from the next run. It cannot be undone and does not give back the month's pitch project. Converting needs the Projects update and create permissions (ERR_INSUFFICIENT_PERMISSION) and a key for the whole account (ERR_KEY_PROJECT_SCOPED); ERR_LIMIT_REACHED, with error.meta.limit, when the account has no project slot or prompts left or the project has more prompts or competitors than the plan allows per project, and ERR_INVALID_PARAM when the project is not a live pitch project. A pitch project's website, brand name, matching names, country, language and prompt limit (and name while it has no brand name) are fixed from creation: changing one returns ERR_INVALID_PARAM, so convert it with pitch false first. Requires a `read_write` scope API key.

### Example
```R
library(llmpulse)

# Update a project profile (Brand Book)
#
# prepare function argument(s)
var_id <- 56 # integer | 
var_update_project_request <- updateProject_request$new("name_example", "brand_name_example", "description_example", "industry_example", "business_model_example", "business_model_other_example", "target_audience_example", "brand_voice_example", "goals_example", c("primary_products_example"), c("matching_names_example"), c("additional_owned_domains_example"), 123, "project_type_example", "pitch_example") # UpdateProjectRequest | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$UpdateProject(var_id, var_update_project_requestdata_file = "result.txt")
result <- api_instance$UpdateProject(var_id, var_update_project_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **integer**|  | 
 **update_project_request** | [**UpdateProjectRequest**](UpdateProjectRequest.md)|  | 

### Return type

[**ProjectUpdateResponse**](ProjectUpdateResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Updated |  -  |
| **403** | A write with a read-only key answers ERR_INSUFFICIENT_SCOPE. A team member whose permissions do not grant Projects update (a co-owner included), who sends additional_owned_domains, or who sends prompt_limit or project_type without being a co-owner answers ERR_INSUFFICIENT_PERMISSION. A key limited to some projects that sends prompt_limit or project_type answers ERR_KEY_PROJECT_SCOPED. All with the same status, and nothing in the request is applied |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

# **UpdateProjectDraft**
> ProjectDraftResponse UpdateProjectDraft(id, update_project_draft_request)

Submit a wizard step

Submit one step (details, prompts, competitors, owned_media). Strict forward gating: a step is only accepted when every previous step is complete (`ERR_DRAFT_STATE` otherwise); completed steps can be resubmitted. Responds with the updated draft plus AI suggestions for the next step.

### Example
```R
library(llmpulse)

# Submit a wizard step
#
# prepare function argument(s)
var_id <- "id_example" # character | 
var_update_project_draft_request <- updateProjectDraft_request$new("details", "name_example", "brand_name_example", "description_example", c("industry_example"), c("matching_names_example"), "external_identifier_example", c("prompts_example"), c(123), "youtube_channel_url_example", "instagram_profile_url_example", "facebook_page_url_example", "tiktok_profile_url_example", "app_store_url_example", "google_play_url_example", "suggest_example") # UpdateProjectDraftRequest | 

api_instance <- ProjectsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$UpdateProjectDraft(var_id, var_update_project_draft_requestdata_file = "result.txt")
result <- api_instance$UpdateProjectDraft(var_id, var_update_project_draft_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **character**|  | 
 **update_project_draft_request** | [**UpdateProjectDraftRequest**](UpdateProjectDraftRequest.md)|  | 

### Return type

[**ProjectDraftResponse**](ProjectDraftResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Draft envelope with next-step suggestions |  -  |
| **403** | Writes with a read-only key answer ERR_INSUFFICIENT_SCOPE, and a key limited to some projects ERR_KEY_PROJECT_SCOPED, with the same status: this operation acts on the whole account |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

