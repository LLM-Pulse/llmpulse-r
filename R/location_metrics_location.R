#' Create a new LocationMetricsLocation
#'
#' @description
#' LocationMetricsLocation Class
#'
#' @docType class
#' @title LocationMetricsLocation
#' @description LocationMetricsLocation Class
#' @format An \code{R6Class} generator object
#' @field id  integer [optional]
#' @field label  character [optional]
#' @field kind  character [optional]
#' @field country_code  character [optional]
#' @field latitude  numeric [optional]
#' @field longitude  numeric [optional]
#' @field radius_m  integer [optional]
#' @field place_line  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsLocation <- R6::R6Class(
  "LocationMetricsLocation",
  public = list(
    `id` = NULL,
    `label` = NULL,
    `kind` = NULL,
    `country_code` = NULL,
    `latitude` = NULL,
    `longitude` = NULL,
    `radius_m` = NULL,
    `place_line` = NULL,

    #' @description
    #' Initialize a new LocationMetricsLocation class.
    #'
    #' @param id id
    #' @param label label
    #' @param kind kind
    #' @param country_code country_code
    #' @param latitude latitude
    #' @param longitude longitude
    #' @param radius_m radius_m
    #' @param place_line place_line
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `label` = NULL, `kind` = NULL, `country_code` = NULL, `latitude` = NULL, `longitude` = NULL, `radius_m` = NULL, `place_line` = NULL, ...) {
      if (!is.null(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!is.null(`kind`)) {
        if (!(`kind` %in% c("city", "neighborhood", "point"))) {
          stop(paste("Error! \"", `kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
        }
        if (!(is.character(`kind`) && length(`kind`) == 1)) {
          stop(paste("Error! Invalid data for `kind`. Must be a string:", `kind`))
        }
        self$`kind` <- `kind`
      }
      if (!is.null(`country_code`)) {
        if (!(is.character(`country_code`) && length(`country_code`) == 1)) {
          stop(paste("Error! Invalid data for `country_code`. Must be a string:", `country_code`))
        }
        self$`country_code` <- `country_code`
      }
      if (!is.null(`latitude`)) {
        self$`latitude` <- `latitude`
      }
      if (!is.null(`longitude`)) {
        self$`longitude` <- `longitude`
      }
      if (!is.null(`radius_m`)) {
        if (!(is.numeric(`radius_m`) && length(`radius_m`) == 1)) {
          stop(paste("Error! Invalid data for `radius_m`. Must be an integer:", `radius_m`))
        }
        self$`radius_m` <- `radius_m`
      }
      if (!is.null(`place_line`)) {
        if (!(is.character(`place_line`) && length(`place_line`) == 1)) {
          stop(paste("Error! Invalid data for `place_line`. Must be a string:", `place_line`))
        }
        self$`place_line` <- `place_line`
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
    #' @return LocationMetricsLocation as a base R list.
    #' @examples
    #' # convert array of LocationMetricsLocation (x) to a data frame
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
    #' Convert LocationMetricsLocation to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsLocationObject <- list()
      if (!is.null(self$`id`)) {
        LocationMetricsLocationObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`label`)) {
        LocationMetricsLocationObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`kind`)) {
        LocationMetricsLocationObject[["kind"]] <-
          self$`kind`
      }
      if (!is.null(self$`country_code`)) {
        LocationMetricsLocationObject[["country_code"]] <-
          self$`country_code`
      }
      if (!is.null(self$`latitude`)) {
        LocationMetricsLocationObject[["latitude"]] <-
          self$`latitude`
      }
      if (!is.null(self$`longitude`)) {
        LocationMetricsLocationObject[["longitude"]] <-
          self$`longitude`
      }
      if (!is.null(self$`radius_m`)) {
        LocationMetricsLocationObject[["radius_m"]] <-
          self$`radius_m`
      }
      if (!is.null(self$`place_line`)) {
        LocationMetricsLocationObject[["place_line"]] <-
          self$`place_line`
      }
      return(LocationMetricsLocationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsLocation
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsLocation
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`kind`)) {
        if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city", "neighborhood", "point"))) {
          stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
        }
        self$`kind` <- this_object$`kind`
      }
      if (!is.null(this_object$`country_code`)) {
        self$`country_code` <- this_object$`country_code`
      }
      if (!is.null(this_object$`latitude`)) {
        self$`latitude` <- this_object$`latitude`
      }
      if (!is.null(this_object$`longitude`)) {
        self$`longitude` <- this_object$`longitude`
      }
      if (!is.null(this_object$`radius_m`)) {
        self$`radius_m` <- this_object$`radius_m`
      }
      if (!is.null(this_object$`place_line`)) {
        self$`place_line` <- this_object$`place_line`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationMetricsLocation in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsLocation
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsLocation
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`label` <- this_object$`label`
      if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city", "neighborhood", "point"))) {
        stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
      }
      self$`kind` <- this_object$`kind`
      self$`country_code` <- this_object$`country_code`
      self$`latitude` <- this_object$`latitude`
      self$`longitude` <- this_object$`longitude`
      self$`radius_m` <- this_object$`radius_m`
      self$`place_line` <- this_object$`place_line`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsLocation and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsLocation
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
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
# LocationMetricsLocation$unlock()
#
## Below is an example to define the print function
# LocationMetricsLocation$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsLocation$lock()

