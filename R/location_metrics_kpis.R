#' Create a new LocationMetricsKpis
#'
#' @description
#' LocationMetricsKpis Class
#'
#' @docType class
#' @title LocationMetricsKpis
#' @description LocationMetricsKpis Class
#' @format An \code{R6Class} generator object
#' @field locations_tracked  integer [optional]
#' @field country_baseline  numeric [optional]
#' @field strongest  \link{LocationMetricsKpiHighlight} [optional]
#' @field weakest  \link{LocationMetricsKpiHighlight} [optional]
#' @field leading_count  integer [optional]
#' @field leading_total  integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsKpis <- R6::R6Class(
  "LocationMetricsKpis",
  public = list(
    `locations_tracked` = NULL,
    `country_baseline` = NULL,
    `strongest` = NULL,
    `weakest` = NULL,
    `leading_count` = NULL,
    `leading_total` = NULL,

    #' @description
    #' Initialize a new LocationMetricsKpis class.
    #'
    #' @param locations_tracked locations_tracked
    #' @param country_baseline country_baseline
    #' @param strongest strongest
    #' @param weakest weakest
    #' @param leading_count leading_count
    #' @param leading_total leading_total
    #' @param ... Other optional arguments.
    initialize = function(`locations_tracked` = NULL, `country_baseline` = NULL, `strongest` = NULL, `weakest` = NULL, `leading_count` = NULL, `leading_total` = NULL, ...) {
      if (!is.null(`locations_tracked`)) {
        if (!(is.numeric(`locations_tracked`) && length(`locations_tracked`) == 1)) {
          stop(paste("Error! Invalid data for `locations_tracked`. Must be an integer:", `locations_tracked`))
        }
        self$`locations_tracked` <- `locations_tracked`
      }
      if (!is.null(`country_baseline`)) {
        self$`country_baseline` <- `country_baseline`
      }
      if (!is.null(`strongest`)) {
        stopifnot(R6::is.R6(`strongest`))
        self$`strongest` <- `strongest`
      }
      if (!is.null(`weakest`)) {
        stopifnot(R6::is.R6(`weakest`))
        self$`weakest` <- `weakest`
      }
      if (!is.null(`leading_count`)) {
        if (!(is.numeric(`leading_count`) && length(`leading_count`) == 1)) {
          stop(paste("Error! Invalid data for `leading_count`. Must be an integer:", `leading_count`))
        }
        self$`leading_count` <- `leading_count`
      }
      if (!is.null(`leading_total`)) {
        if (!(is.numeric(`leading_total`) && length(`leading_total`) == 1)) {
          stop(paste("Error! Invalid data for `leading_total`. Must be an integer:", `leading_total`))
        }
        self$`leading_total` <- `leading_total`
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
    #' @return LocationMetricsKpis as a base R list.
    #' @examples
    #' # convert array of LocationMetricsKpis (x) to a data frame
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
    #' Convert LocationMetricsKpis to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsKpisObject <- list()
      if (!is.null(self$`locations_tracked`)) {
        LocationMetricsKpisObject[["locations_tracked"]] <-
          self$`locations_tracked`
      }
      if (!is.null(self$`country_baseline`)) {
        LocationMetricsKpisObject[["country_baseline"]] <-
          self$`country_baseline`
      }
      if (!is.null(self$`strongest`)) {
        LocationMetricsKpisObject[["strongest"]] <-
          self$extractSimpleType(self$`strongest`)
      }
      if (!is.null(self$`weakest`)) {
        LocationMetricsKpisObject[["weakest"]] <-
          self$extractSimpleType(self$`weakest`)
      }
      if (!is.null(self$`leading_count`)) {
        LocationMetricsKpisObject[["leading_count"]] <-
          self$`leading_count`
      }
      if (!is.null(self$`leading_total`)) {
        LocationMetricsKpisObject[["leading_total"]] <-
          self$`leading_total`
      }
      return(LocationMetricsKpisObject)
    },

    extractSimpleType = function(x) {
      if (R6::is.R6(x)) {
        return(x$toSimpleType())
      } else if (!self$hasNestedR6(x)) {
        return(x)
      }
      lapply(x, self$extractSimpleType)
    },

    hasNestedR6 = function(x) {
      if (R6::is.R6(x)) {
        return(TRUE)
      }
      if (is.list(x)) {
        for (item in x) {
          if (self$hasNestedR6(item)) {
            return(TRUE)
          }
        }
      }
      FALSE
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsKpis
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsKpis
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`locations_tracked`)) {
        self$`locations_tracked` <- this_object$`locations_tracked`
      }
      if (!is.null(this_object$`country_baseline`)) {
        self$`country_baseline` <- this_object$`country_baseline`
      }
      if (!is.null(this_object$`strongest`)) {
        `strongest_object` <- LocationMetricsKpiHighlight$new()
        `strongest_object`$fromJSON(jsonlite::toJSON(this_object$`strongest`, auto_unbox = TRUE, digits = NA))
        self$`strongest` <- `strongest_object`
      }
      if (!is.null(this_object$`weakest`)) {
        `weakest_object` <- LocationMetricsKpiHighlight$new()
        `weakest_object`$fromJSON(jsonlite::toJSON(this_object$`weakest`, auto_unbox = TRUE, digits = NA))
        self$`weakest` <- `weakest_object`
      }
      if (!is.null(this_object$`leading_count`)) {
        self$`leading_count` <- this_object$`leading_count`
      }
      if (!is.null(this_object$`leading_total`)) {
        self$`leading_total` <- this_object$`leading_total`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationMetricsKpis in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsKpis
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsKpis
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`locations_tracked` <- this_object$`locations_tracked`
      self$`country_baseline` <- this_object$`country_baseline`
      self$`strongest` <- LocationMetricsKpiHighlight$new()$fromJSON(jsonlite::toJSON(this_object$`strongest`, auto_unbox = TRUE, digits = NA))
      self$`weakest` <- LocationMetricsKpiHighlight$new()$fromJSON(jsonlite::toJSON(this_object$`weakest`, auto_unbox = TRUE, digits = NA))
      self$`leading_count` <- this_object$`leading_count`
      self$`leading_total` <- this_object$`leading_total`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsKpis and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsKpis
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
# LocationMetricsKpis$unlock()
#
## Below is an example to define the print function
# LocationMetricsKpis$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsKpis$lock()

