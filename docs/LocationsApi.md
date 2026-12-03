# LocationsApi

All URIs are relative to *https://api.llmpulse.ai/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreateLocation**](LocationsApi.md#CreateLocation) | **POST** /locations | Create a location
[**DeleteLocation**](LocationsApi.md#DeleteLocation) | **DELETE** /locations/{id} | Delete a location
[**FindLocation**](LocationsApi.md#FindLocation) | **GET** /locations/lookup | Look up candidate locations
[**ListLocations**](LocationsApi.md#ListLocations) | **GET** /dimensions/locations | List locations
[**UpdateLocation**](LocationsApi.md#UpdateLocation) | **PATCH** /locations/{id} | Rename a location


# **CreateLocation**
> LocationResponse CreateLocation(location_create_request)

Create a location

Saves a city as a tracking location in a project from either a city name query or explicit coordinates. kind is optional and only accepts city for now. When a query matches several ambiguous places, returns 422 ERR_LOCATION_AMBIGUOUS with the candidates list in error.meta.candidates. Coordinates, kind and country_code are fixed after creation. Requires a read_write API key. Currently rolling out; accounts outside the rollout receive 403 ERR_INTEGRATION_UNAVAILABLE.

### Example
```R
library(llmpulse)

# Create a location
#
# prepare function argument(s)
var_location_create_request <- LocationCreateRequest$new(123, "query_example", "label_example", "city", 123, 123, "country_code_example", "region_example", "city_example", "district_example", "postal_code_example", "timezone_example") # LocationCreateRequest | 

api_instance <- LocationsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateLocation(var_location_create_requestdata_file = "result.txt")
result <- api_instance$CreateLocation(var_location_create_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **location_create_request** | [**LocationCreateRequest**](LocationCreateRequest.md)|  | 

### Return type

[**LocationResponse**](LocationResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Location saved |  -  |
| **401** | Authentication failed |  -  |
| **403** | API key lacks write permission |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

# **DeleteLocation**
> LocationDeleteResponse DeleteLocation(project_id, id, delete_prompts = FALSE)

Delete a location

Discards a saved tracking location from a project. When tracked prompts still belong to the location, returns 409 ERR_LOCATION_IN_USE with error.meta.prompts_count unless delete_prompts=true is passed to delete those prompts first. Requires a read_write API key. Currently rolling out; accounts outside the rollout receive 403 ERR_INTEGRATION_UNAVAILABLE.

### Example
```R
library(llmpulse)

# Delete a location
#
# prepare function argument(s)
var_project_id <- 56 # integer | Project ID
var_id <- 56 # integer | Saved location ID
var_delete_prompts <- FALSE # character | When true, also deletes tracked prompts attached to this location before discarding it (Optional)

api_instance <- LocationsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$DeleteLocation(var_project_id, var_id, delete_prompts = var_delete_promptsdata_file = "result.txt")
result <- api_instance$DeleteLocation(var_project_id, var_id, delete_prompts = var_delete_prompts)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **integer**| Project ID | 
 **id** | **integer**| Saved location ID | 
 **delete_prompts** | **character**| When true, also deletes tracked prompts attached to this location before discarding it | [optional] [default to FALSE]

### Return type

[**LocationDeleteResponse**](LocationDeleteResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Location deleted |  -  |
| **401** | Authentication failed |  -  |
| **403** | API key lacks write permission |  -  |
| **404** | Resource not found |  -  |
| **409** | Location is still used by tracked prompts (ERR_LOCATION_IN_USE) |  -  |
| **422** | Invalid parameters |  -  |

# **FindLocation**
> LocationLookupResponse FindLocation(project_id, query, country_code = var.country_code)

Look up candidate locations

Searches for candidate cities matching a query string and returns up to six normalized candidates in the canonical location format without saving them. Pass an optional country_code to narrow matches to one supported country. Currently rolling out; accounts outside the rollout receive 403 ERR_INTEGRATION_UNAVAILABLE.

### Example
```R
library(llmpulse)

# Look up candidate locations
#
# prepare function argument(s)
var_project_id <- 56 # integer | Project ID
var_query <- "query_example" # character | City name to search for (at least 2 characters)
var_country_code <- "country_code_example" # character | Optional ISO 3166-1 alpha-2 country code to narrow candidates to one supported country (e.g. US, ES) (Optional)

api_instance <- LocationsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$FindLocation(var_project_id, var_query, country_code = var_country_codedata_file = "result.txt")
result <- api_instance$FindLocation(var_project_id, var_query, country_code = var_country_code)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **integer**| Project ID | 
 **query** | **character**| City name to search for (at least 2 characters) | 
 **country_code** | **character**| Optional ISO 3166-1 alpha-2 country code to narrow candidates to one supported country (e.g. US, ES) | [optional] 

### Return type

[**LocationLookupResponse**](LocationLookupResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Candidate locations |  -  |
| **401** | Authentication failed |  -  |
| **403** | Access forbidden |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

# **ListLocations**
> LocationsListResponse ListLocations(project_id, country_code = var.country_code, output = var.output)

List locations

Lists the saved tracking locations for a project, optionally narrowed by country_code, together with each location's tracked prompt count. Currently rolling out; accounts outside the rollout receive 403 ERR_INTEGRATION_UNAVAILABLE.

### Example
```R
library(llmpulse)

# List locations
#
# prepare function argument(s)
var_project_id <- 56 # integer | Project ID
var_country_code <- "country_code_example" # character | One ISO country code or a comma-separated list (e.g. US,GB,DE) (Optional)
var_output <- "output_example" # character | Rectangular output for BI tools (Tableau, Excel, Sheets, ELT). Omit for the default nested JSON. 'flat' returns the same metadata plus 'columns' and 'rows'; 'csv' returns those rows as text/csv. Errors are always returned as JSON. (Optional)

api_instance <- LocationsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListLocations(var_project_id, country_code = var_country_code, output = var_outputdata_file = "result.txt")
result <- api_instance$ListLocations(var_project_id, country_code = var_country_code, output = var_output)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **integer**| Project ID | 
 **country_code** | **character**| One ISO country code or a comma-separated list (e.g. US,GB,DE) | [optional] 
 **output** | Enum [flat, csv] | Rectangular output for BI tools (Tableau, Excel, Sheets, ELT). Omit for the default nested JSON. &#39;flat&#39; returns the same metadata plus &#39;columns&#39; and &#39;rows&#39;; &#39;csv&#39; returns those rows as text/csv. Errors are always returned as JSON. | [optional] 

### Return type

[**LocationsListResponse**](LocationsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Saved tracking locations |  -  |
| **401** | Authentication failed |  -  |
| **403** | Access forbidden |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

# **UpdateLocation**
> LocationResponse UpdateLocation(id, location_update_request)

Rename a location

Renames a saved tracking location. Only label can be changed; coordinates, kind and country_code remain fixed after creation. Requires a read_write API key. Currently rolling out; accounts outside the rollout receive 403 ERR_INTEGRATION_UNAVAILABLE.

### Example
```R
library(llmpulse)

# Rename a location
#
# prepare function argument(s)
var_id <- 56 # integer | Saved location ID
var_location_update_request <- LocationUpdateRequest$new(123, "label_example") # LocationUpdateRequest | 

api_instance <- LocationsApi$new()
# Configure HTTP bearer authorization: BearerAuth
api_instance$api_client$bearer_token <- Sys.getenv("BEARER_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$UpdateLocation(var_id, var_location_update_requestdata_file = "result.txt")
result <- api_instance$UpdateLocation(var_id, var_location_update_request)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **integer**| Saved location ID | 
 **location_update_request** | [**LocationUpdateRequest**](LocationUpdateRequest.md)|  | 

### Return type

[**LocationResponse**](LocationResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Location renamed |  -  |
| **401** | Authentication failed |  -  |
| **403** | API key lacks write permission |  -  |
| **404** | Resource not found |  -  |
| **422** | Invalid parameters |  -  |

