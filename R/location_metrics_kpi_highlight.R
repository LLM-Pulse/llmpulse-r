#' Create a new LocationMetricsKpiHighlight
#'
#' @description
#' LocationMetricsKpiHighlight Class
#'
#' @docType class
#' @title LocationMetricsKpiHighlight
#' @description LocationMetricsKpiHighlight Class
#' @format An \code{R6Class} generator object
#' @field id  integer [optional]
#' @field label  character [optional]
#' @field mention_rate  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsKpiHighlight <- R6::R6Class(
  "LocationMetricsKpiHighlight",
  public = list(
    `id` = NULL,
    `label` = NULL,
    `mention_rate` = NULL,

    #' @description
    #' Initialize a new LocationMetricsKpiHighlight class.
    #'
    #' @param id id
    #' @param label label
    #' @param mention_rate mention_rate
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `label` = NULL, `mention_rate` = NULL, ...) {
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
      if (!is.null(`mention_rate`)) {
        self$`mention_rate` <- `mention_rate`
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
    #' @return LocationMetricsKpiHighlight as a base R list.
    #' @examples
    #' # convert array of LocationMetricsKpiHighlight (x) to a data frame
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
    #' Convert LocationMetricsKpiHighlight to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsKpiHighlightObject <- list()
      if (!is.null(self$`id`)) {
        LocationMetricsKpiHighlightObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`label`)) {
        LocationMetricsKpiHighlightObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`mention_rate`)) {
        LocationMetricsKpiHighlightObject[["mention_rate"]] <-
          self$`mention_rate`
      }
      return(LocationMetricsKpiHighlightObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsKpiHighlight
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsKpiHighlight
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`mention_rate`)) {
        self$`mention_rate` <- this_object$`mention_rate`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationMetricsKpiHighlight in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsKpiHighlight
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsKpiHighlight
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`label` <- this_object$`label`
      self$`mention_rate` <- this_object$`mention_rate`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsKpiHighlight and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsKpiHighlight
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
# LocationMetricsKpiHighlight$unlock()
#
## Below is an example to define the print function
# LocationMetricsKpiHighlight$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsKpiHighlight$lock()

