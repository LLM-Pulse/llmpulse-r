# llmpulse::LocationCreateRequest

Save a city as a tracking location, either from a city name query or from explicit coordinates.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **integer** |  | 
**query** | **character** | City name to resolve when an unambiguous match exists (alternative to latitude and longitude) | [optional] 
**label** | **character** | Display label unique within the project (required when creating from coordinates; optional override when creating from query) | [optional] [Max. length: 80] 
**kind** | **character** | Location precision. Only city (~10 km) can be created; defaults to city | [optional] [Enum: [city]] 
**latitude** | **numeric** | Latitude in decimal degrees (-90 to 90). Required when query is omitted | [optional] [Max: 90] [Min: -90] 
**longitude** | **numeric** | Longitude in decimal degrees (-180 to 180). Required when query is omitted | [optional] [Max: 180] [Min: -180] 
**country_code** | **character** | ISO 3166-1 alpha-2 country code (defaults to the project country when creating from coordinates; narrows matches when creating from query) | [optional] 
**region** | **character** | Optional state, province or region name | [optional] 
**city** | **character** | Optional city name | [optional] 
**district** | **character** | Optional district or neighborhood name (not stored for a city) | [optional] 
**postal_code** | **character** | Optional postal code (not stored for a city) | [optional] 
**timezone** | **character** | Optional IANA timezone identifier (e.g. America/New_York) | [optional] 


