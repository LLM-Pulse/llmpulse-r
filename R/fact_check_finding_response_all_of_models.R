#' Create a new FactCheckFindingResponseAllOfModels
#'
#' @description
#' FactCheckFindingResponseAllOfModels Class
#'
#' @docType class
#' @title FactCheckFindingResponseAllOfModels
#' @description FactCheckFindingResponseAllOfModels Class
#' @format An \code{R6Class} generator object
#' @field model  character [optional]
#' @field answers  integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponseAllOfModels <- R6::R6Class(
  "FactCheckFindingResponseAllOfModels",
  public = list(
    `model` = NULL,
    `answers` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponseAllOfModels class.
    #'
    #' @param model model
    #' @param answers answers
    #' @param ... Other optional arguments.
    initialize = function(`model` = NULL, `answers` = NULL, ...) {
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`answers`)) {
        if (!(is.numeric(`answers`) && length(`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", `answers`))
        }
        self$`answers` <- `answers`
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
    #' @return FactCheckFindingResponseAllOfModels as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponseAllOfModels (x) to a data frame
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
    #' Convert FactCheckFindingResponseAllOfModels to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseAllOfModelsObject <- list()
      if (!is.null(self$`model`)) {
        FactCheckFindingResponseAllOfModelsObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`answers`)) {
        FactCheckFindingResponseAllOfModelsObject[["answers"]] <-
          self$`answers`
      }
      return(FactCheckFindingResponseAllOfModelsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfModels
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfModels
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`answers`)) {
        self$`answers` <- this_object$`answers`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingResponseAllOfModels in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfModels
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfModels
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`model` <- this_object$`model`
      self$`answers` <- this_object$`answers`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponseAllOfModels and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponseAllOfModels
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
# FactCheckFindingResponseAllOfModels$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponseAllOfModels$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponseAllOfModels$lock()

