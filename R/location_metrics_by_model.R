#' Create a new LocationMetricsByModel
#'
#' @description
#' LocationMetricsByModel Class
#'
#' @docType class
#' @title LocationMetricsByModel
#' @description LocationMetricsByModel Class
#' @format An \code{R6Class} generator object
#' @field model  character [optional]
#' @field supported  character [optional]
#' @field answers  integer [optional]
#' @field mentions  integer [optional]
#' @field mention_rate  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsByModel <- R6::R6Class(
  "LocationMetricsByModel",
  public = list(
    `model` = NULL,
    `supported` = NULL,
    `answers` = NULL,
    `mentions` = NULL,
    `mention_rate` = NULL,

    #' @description
    #' Initialize a new LocationMetricsByModel class.
    #'
    #' @param model model
    #' @param supported supported
    #' @param answers answers
    #' @param mentions mentions
    #' @param mention_rate mention_rate
    #' @param ... Other optional arguments.
    initialize = function(`model` = NULL, `supported` = NULL, `answers` = NULL, `mentions` = NULL, `mention_rate` = NULL, ...) {
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`supported`)) {
        if (!(is.logical(`supported`) && length(`supported`) == 1)) {
          stop(paste("Error! Invalid data for `supported`. Must be a boolean:", `supported`))
        }
        self$`supported` <- `supported`
      }
      if (!is.null(`answers`)) {
        if (!(is.numeric(`answers`) && length(`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", `answers`))
        }
        self$`answers` <- `answers`
      }
      if (!is.null(`mentions`)) {
        if (!(is.numeric(`mentions`) && length(`mentions`) == 1)) {
          stop(paste("Error! Invalid data for `mentions`. Must be an integer:", `mentions`))
        }
        self$`mentions` <- `mentions`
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
    #' @return LocationMetricsByModel as a base R list.
    #' @examples
    #' # convert array of LocationMetricsByModel (x) to a data frame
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
    #' Convert LocationMetricsByModel to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsByModelObject <- list()
      if (!is.null(self$`model`)) {
        LocationMetricsByModelObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`supported`)) {
        LocationMetricsByModelObject[["supported"]] <-
          self$`supported`
      }
      if (!is.null(self$`answers`)) {
        LocationMetricsByModelObject[["answers"]] <-
          self$`answers`
      }
      if (!is.null(self$`mentions`)) {
        LocationMetricsByModelObject[["mentions"]] <-
          self$`mentions`
      }
      if (!is.null(self$`mention_rate`)) {
        LocationMetricsByModelObject[["mention_rate"]] <-
          self$`mention_rate`
      }
      return(LocationMetricsByModelObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsByModel
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsByModel
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`supported`)) {
        self$`supported` <- this_object$`supported`
      }
      if (!is.null(this_object$`answers`)) {
        self$`answers` <- this_object$`answers`
      }
      if (!is.null(this_object$`mentions`)) {
        self$`mentions` <- this_object$`mentions`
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
    #' @return LocationMetricsByModel in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsByModel
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsByModel
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`model` <- this_object$`model`
      self$`supported` <- this_object$`supported`
      self$`answers` <- this_object$`answers`
      self$`mentions` <- this_object$`mentions`
      self$`mention_rate` <- this_object$`mention_rate`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsByModel and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsByModel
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
# LocationMetricsByModel$unlock()
#
## Below is an example to define the print function
# LocationMetricsByModel$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsByModel$lock()

