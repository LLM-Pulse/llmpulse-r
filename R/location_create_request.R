#' Create a new LocationCreateRequest
#'
#' @description
#' Save a city as a tracking location, either from a city name query or from explicit coordinates.
#'
#' @docType class
#' @title LocationCreateRequest
#' @description LocationCreateRequest Class
#' @format An \code{R6Class} generator object
#' @field project_id  integer
#' @field query City name to resolve when an unambiguous match exists (alternative to latitude and longitude) character [optional]
#' @field label Display label unique within the project (required when creating from coordinates; optional override when creating from query) character [optional]
#' @field kind Location precision. Only city (~10 km) can be created; defaults to city character [optional]
#' @field latitude Latitude in decimal degrees (-90 to 90). Required when query is omitted numeric [optional]
#' @field longitude Longitude in decimal degrees (-180 to 180). Required when query is omitted numeric [optional]
#' @field country_code ISO 3166-1 alpha-2 country code (defaults to the project country when creating from coordinates; narrows matches when creating from query) character [optional]
#' @field region Optional state, province or region name character [optional]
#' @field city Optional city name character [optional]
#' @field district Optional district or neighborhood name (not stored for a city) character [optional]
#' @field postal_code Optional postal code (not stored for a city) character [optional]
#' @field timezone Optional IANA timezone identifier (e.g. America/New_York) character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationCreateRequest <- R6::R6Class(
  "LocationCreateRequest",
  public = list(
    `project_id` = NULL,
    `query` = NULL,
    `label` = NULL,
    `kind` = NULL,
    `latitude` = NULL,
    `longitude` = NULL,
    `country_code` = NULL,
    `region` = NULL,
    `city` = NULL,
    `district` = NULL,
    `postal_code` = NULL,
    `timezone` = NULL,

    #' @description
    #' Initialize a new LocationCreateRequest class.
    #'
    #' @param project_id project_id
    #' @param query City name to resolve when an unambiguous match exists (alternative to latitude and longitude)
    #' @param label Display label unique within the project (required when creating from coordinates; optional override when creating from query)
    #' @param kind Location precision. Only city (~10 km) can be created; defaults to city
    #' @param latitude Latitude in decimal degrees (-90 to 90). Required when query is omitted
    #' @param longitude Longitude in decimal degrees (-180 to 180). Required when query is omitted
    #' @param country_code ISO 3166-1 alpha-2 country code (defaults to the project country when creating from coordinates; narrows matches when creating from query)
    #' @param region Optional state, province or region name
    #' @param city Optional city name
    #' @param district Optional district or neighborhood name (not stored for a city)
    #' @param postal_code Optional postal code (not stored for a city)
    #' @param timezone Optional IANA timezone identifier (e.g. America/New_York)
    #' @param ... Other optional arguments.
    initialize = function(`project_id`, `query` = NULL, `label` = NULL, `kind` = NULL, `latitude` = NULL, `longitude` = NULL, `country_code` = NULL, `region` = NULL, `city` = NULL, `district` = NULL, `postal_code` = NULL, `timezone` = NULL, ...) {
      if (!missing(`project_id`)) {
        if (!(is.numeric(`project_id`) && length(`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", `project_id`))
        }
        self$`project_id` <- `project_id`
      }
      if (!is.null(`query`)) {
        if (!(is.character(`query`) && length(`query`) == 1)) {
          stop(paste("Error! Invalid data for `query`. Must be a string:", `query`))
        }
        self$`query` <- `query`
      }
      if (!is.null(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!is.null(`kind`)) {
        if (!(`kind` %in% c("city"))) {
          stop(paste("Error! \"", `kind`, "\" cannot be assigned to `kind`. Must be \"city\".", sep = ""))
        }
        if (!(is.character(`kind`) && length(`kind`) == 1)) {
          stop(paste("Error! Invalid data for `kind`. Must be a string:", `kind`))
        }
        self$`kind` <- `kind`
      }
      if (!is.null(`latitude`)) {
        self$`latitude` <- `latitude`
      }
      if (!is.null(`longitude`)) {
        self$`longitude` <- `longitude`
      }
      if (!is.null(`country_code`)) {
        if (!(is.character(`country_code`) && length(`country_code`) == 1)) {
          stop(paste("Error! Invalid data for `country_code`. Must be a string:", `country_code`))
        }
        self$`country_code` <- `country_code`
      }
      if (!is.null(`region`)) {
        if (!(is.character(`region`) && length(`region`) == 1)) {
          stop(paste("Error! Invalid data for `region`. Must be a string:", `region`))
        }
        self$`region` <- `region`
      }
      if (!is.null(`city`)) {
        if (!(is.character(`city`) && length(`city`) == 1)) {
          stop(paste("Error! Invalid data for `city`. Must be a string:", `city`))
        }
        self$`city` <- `city`
      }
      if (!is.null(`district`)) {
        if (!(is.character(`district`) && length(`district`) == 1)) {
          stop(paste("Error! Invalid data for `district`. Must be a string:", `district`))
        }
        self$`district` <- `district`
      }
      if (!is.null(`postal_code`)) {
        if (!(is.character(`postal_code`) && length(`postal_code`) == 1)) {
          stop(paste("Error! Invalid data for `postal_code`. Must be a string:", `postal_code`))
        }
        self$`postal_code` <- `postal_code`
      }
      if (!is.null(`timezone`)) {
        if (!(is.character(`timezone`) && length(`timezone`) == 1)) {
          stop(paste("Error! Invalid data for `timezone`. Must be a string:", `timezone`))
        }
        self$`timezone` <- `timezone`
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert to a List
    #'
    #' Convert the R6 object to a list to work more easily with other tooling.
    #'
    #' @return LocationCreateRequest as a base R list.
    #' @examples
    #' # convert array of LocationCreateRequest (x) to a data frame
    #' \dontrun{
    #' library(purrr)
    #' library(tibble)
    #' df <- x |> map(\(y)y$toList()) |> map(as_tibble) |> list_rbind()
    #' df
    #' }
    toList = function() {
      return(self$toSimpleType())
    },

    #' @description
    #' Convert LocationCreateRequest to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationCreateRequestObject <- list()
      if (!is.null(self$`project_id`)) {
        LocationCreateRequestObject[["project_id"]] <-
          self$`project_id`
      }
      if (!is.null(self$`query`)) {
        LocationCreateRequestObject[["query"]] <-
          self$`query`
      }
      if (!is.null(self$`label`)) {
        LocationCreateRequestObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`kind`)) {
        LocationCreateRequestObject[["kind"]] <-
          self$`kind`
      }
      if (!is.null(self$`latitude`)) {
        LocationCreateRequestObject[["latitude"]] <-
          self$`latitude`
      }
      if (!is.null(self$`longitude`)) {
        LocationCreateRequestObject[["longitude"]] <-
          self$`longitude`
      }
      if (!is.null(self$`country_code`)) {
        LocationCreateRequestObject[["country_code"]] <-
          self$`country_code`
      }
      if (!is.null(self$`region`)) {
        LocationCreateRequestObject[["region"]] <-
          self$`region`
      }
      if (!is.null(self$`city`)) {
        LocationCreateRequestObject[["city"]] <-
          self$`city`
      }
      if (!is.null(self$`district`)) {
        LocationCreateRequestObject[["district"]] <-
          self$`district`
      }
      if (!is.null(self$`postal_code`)) {
        LocationCreateRequestObject[["postal_code"]] <-
          self$`postal_code`
      }
      if (!is.null(self$`timezone`)) {
        LocationCreateRequestObject[["timezone"]] <-
          self$`timezone`
      }
      return(LocationCreateRequestObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationCreateRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationCreateRequest
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`project_id`)) {
        self$`project_id` <- this_object$`project_id`
      }
      if (!is.null(this_object$`query`)) {
        self$`query` <- this_object$`query`
      }
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`kind`)) {
        if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city"))) {
          stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\".", sep = ""))
        }
        self$`kind` <- this_object$`kind`
      }
      if (!is.null(this_object$`latitude`)) {
        self$`latitude` <- this_object$`latitude`
      }
      if (!is.null(this_object$`longitude`)) {
        self$`longitude` <- this_object$`longitude`
      }
      if (!is.null(this_object$`country_code`)) {
        self$`country_code` <- this_object$`country_code`
      }
      if (!is.null(this_object$`region`)) {
        self$`region` <- this_object$`region`
      }
      if (!is.null(this_object$`city`)) {
        self$`city` <- this_object$`city`
      }
      if (!is.null(this_object$`district`)) {
        self$`district` <- this_object$`district`
      }
      if (!is.null(this_object$`postal_code`)) {
        self$`postal_code` <- this_object$`postal_code`
      }
      if (!is.null(this_object$`timezone`)) {
        self$`timezone` <- this_object$`timezone`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationCreateRequest in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationCreateRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationCreateRequest
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`project_id` <- this_object$`project_id`
      self$`query` <- this_object$`query`
      self$`label` <- this_object$`label`
      if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city"))) {
        stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\".", sep = ""))
      }
      self$`kind` <- this_object$`kind`
      self$`latitude` <- this_object$`latitude`
      self$`longitude` <- this_object$`longitude`
      self$`country_code` <- this_object$`country_code`
      self$`region` <- this_object$`region`
      self$`city` <- this_object$`city`
      self$`district` <- this_object$`district`
      self$`postal_code` <- this_object$`postal_code`
      self$`timezone` <- this_object$`timezone`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationCreateRequest and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `project_id`
      if (!is.null(input_json$`project_id`)) {
        if (!(is.numeric(input_json$`project_id`) && length(input_json$`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", input_json$`project_id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for LocationCreateRequest: the required field `project_id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationCreateRequest
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        return(FALSE)
      }

      if (nchar(self$`label`) > 80) {
        return(FALSE)
      }

      if (self$`latitude` > 90) {
        return(FALSE)
      }
      if (self$`latitude` < -90) {
        return(FALSE)
      }

      if (self$`longitude` > 180) {
        return(FALSE)
      }
      if (self$`longitude` < -180) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        invalid_fields["project_id"] <- "Non-nullable required field `project_id` cannot be null."
      }

      if (nchar(self$`label`) > 80) {
        invalid_fields["label"] <- "Invalid length for `label`, must be smaller than or equal to 80."
      }

      if (self$`latitude` > 90) {
        invalid_fields["latitude"] <- "Invalid value for `latitude`, must be smaller than or equal to 90."
      }
      if (self$`latitude` < -90) {
        invalid_fields["latitude"] <- "Invalid value for `latitude`, must be bigger than or equal to -90."
      }

      if (self$`longitude` > 180) {
        invalid_fields["longitude"] <- "Invalid value for `longitude`, must be smaller than or equal to 180."
      }
      if (self$`longitude` < -180) {
        invalid_fields["longitude"] <- "Invalid value for `longitude`, must be bigger than or equal to -180."
      }

      invalid_fields
    },

    #' @description
    #' Print the object
    print = function() {
      print(jsonlite::prettify(self$toJSONString()))
      invisible(self)
    }
  ),
  # Lock the class to prevent modifications to the method or field
  lock_class = TRUE
)
## Uncomment below to unlock the class to allow modifications of the method or field
# LocationCreateRequest$unlock()
#
## Below is an example to define the print function
# LocationCreateRequest$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationCreateRequest$lock()

