# llmpulse::TrackingLocation

Canonical tracking location saved on a project (city, neighborhood or exact point). Coordinates, kind and country_code are fixed after creation. Null when a prompt is country-level.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** |  | 
**label** | **character** | Display label unique within the project | 
**kind** | **character** | Location precision: city (~10 km), neighborhood (~1.5 km) or point (~300 m) | [Enum: [city, neighborhood, point]] 
**latitude** | **numeric** | Latitude in decimal degrees (-90 to 90), rounded to 6 decimal places | 
**longitude** | **numeric** | Longitude in decimal degrees (-180 to 180), rounded to 6 decimal places | 
**radius_m** | **integer** | Radius in meters implied by kind (10000 for city, 1500 for neighborhood, 300 for point) | 
**country_code** | **character** | ISO 3166-1 alpha-2 country code | 
**region** | **character** | State, province or region name | 
**city** | **character** | City name | 
**district** | **character** | District or neighborhood name | 
**postal_code** | **character** | Postal code | 
**timezone** | **character** | IANA timezone identifier (e.g. Europe/Madrid) | 


