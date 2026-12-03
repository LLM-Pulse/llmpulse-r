#' Create a new FactCheckFindingResponseAllOfFixImpact
#'
#' @description
#' Once marked fixed, how often answers repeated it in the 30 days before the fix and since
#'
#' @docType class
#' @title FactCheckFindingResponseAllOfFixImpact
#' @description FactCheckFindingResponseAllOfFixImpact Class
#' @format An \code{R6Class} generator object
#' @field before  \link{FactCheckFixWindow} [optional]
#' @field after  \link{FactCheckFixWindow} [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponseAllOfFixImpact <- R6::R6Class(
  "FactCheckFindingResponseAllOfFixImpact",
  public = list(
    `before` = NULL,
    `after` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponseAllOfFixImpact class.
    #'
    #' @param before before
    #' @param after after
    #' @param ... Other optional arguments.
    initialize = function(`before` = NULL, `after` = NULL, ...) {
      if (!is.null(`before`)) {
        stopifnot(R6::is.R6(`before`))
        self$`before` <- `before`
      }
      if (!is.null(`after`)) {
        stopifnot(R6::is.R6(`after`))
        self$`after` <- `after`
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
    #' @return FactCheckFindingResponseAllOfFixImpact as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponseAllOfFixImpact (x) to a data frame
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
    #' Convert FactCheckFindingResponseAllOfFixImpact to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseAllOfFixImpactObject <- list()
      if (!is.null(self$`before`)) {
        FactCheckFindingResponseAllOfFixImpactObject[["before"]] <-
          self$extractSimpleType(self$`before`)
      }
      if (!is.null(self$`after`)) {
        FactCheckFindingResponseAllOfFixImpactObject[["after"]] <-
          self$extractSimpleType(self$`after`)
      }
      return(FactCheckFindingResponseAllOfFixImpactObject)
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
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfFixImpact
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfFixImpact
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`before`)) {
        `before_object` <- FactCheckFixWindow$new()
        `before_object`$fromJSON(jsonlite::toJSON(this_object$`before`, auto_unbox = TRUE, digits = NA))
        self$`before` <- `before_object`
      }
      if (!is.null(this_object$`after`)) {
        `after_object` <- FactCheckFixWindow$new()
        `after_object`$fromJSON(jsonlite::toJSON(this_object$`after`, auto_unbox = TRUE, digits = NA))
        self$`after` <- `after_object`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingResponseAllOfFixImpact in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfFixImpact
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfFixImpact
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`before` <- FactCheckFixWindow$new()$fromJSON(jsonlite::toJSON(this_object$`before`, auto_unbox = TRUE, digits = NA))
      self$`after` <- FactCheckFixWindow$new()$fromJSON(jsonlite::toJSON(this_object$`after`, auto_unbox = TRUE, digits = NA))
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponseAllOfFixImpact and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponseAllOfFixImpact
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
# FactCheckFindingResponseAllOfFixImpact$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponseAllOfFixImpact$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponseAllOfFixImpact$lock()

