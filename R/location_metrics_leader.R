#' Create a new LocationMetricsLeader
#'
#' @description
#' LocationMetricsLeader Class
#'
#' @docType class
#' @title LocationMetricsLeader
#' @description LocationMetricsLeader Class
#' @format An \code{R6Class} generator object
#' @field name  character [optional]
#' @field mention_rate  numeric [optional]
#' @field is_brand  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsLeader <- R6::R6Class(
  "LocationMetricsLeader",
  public = list(
    `name` = NULL,
    `mention_rate` = NULL,
    `is_brand` = NULL,

    #' @description
    #' Initialize a new LocationMetricsLeader class.
    #'
    #' @param name name
    #' @param mention_rate mention_rate
    #' @param is_brand is_brand
    #' @param ... Other optional arguments.
    initialize = function(`name` = NULL, `mention_rate` = NULL, `is_brand` = NULL, ...) {
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`mention_rate`)) {
        self$`mention_rate` <- `mention_rate`
      }
      if (!is.null(`is_brand`)) {
        if (!(is.logical(`is_brand`) && length(`is_brand`) == 1)) {
          stop(paste("Error! Invalid data for `is_brand`. Must be a boolean:", `is_brand`))
        }
        self$`is_brand` <- `is_brand`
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
    #' @return LocationMetricsLeader as a base R list.
    #' @examples
    #' # convert array of LocationMetricsLeader (x) to a data frame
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
    #' Convert LocationMetricsLeader to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsLeaderObject <- list()
      if (!is.null(self$`name`)) {
        LocationMetricsLeaderObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`mention_rate`)) {
        LocationMetricsLeaderObject[["mention_rate"]] <-
          self$`mention_rate`
      }
      if (!is.null(self$`is_brand`)) {
        LocationMetricsLeaderObject[["is_brand"]] <-
          self$`is_brand`
      }
      return(LocationMetricsLeaderObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsLeader
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsLeader
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`mention_rate`)) {
        self$`mention_rate` <- this_object$`mention_rate`
      }
      if (!is.null(this_object$`is_brand`)) {
        self$`is_brand` <- this_object$`is_brand`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationMetricsLeader in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsLeader
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsLeader
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`name` <- this_object$`name`
      self$`mention_rate` <- this_object$`mention_rate`
      self$`is_brand` <- this_object$`is_brand`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsLeader and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsLeader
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
# LocationMetricsLeader$unlock()
#
## Below is an example to define the print function
# LocationMetricsLeader$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsLeader$lock()

