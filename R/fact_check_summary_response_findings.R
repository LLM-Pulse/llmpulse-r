#' Create a new FactCheckSummaryResponseFindings
#'
#' @description
#' Findings with answers in the window, by status
#'
#' @docType class
#' @title FactCheckSummaryResponseFindings
#' @description FactCheckSummaryResponseFindings Class
#' @format An \code{R6Class} generator object
#' @field confirmed  integer [optional]
#' @field partly_true  integer [optional]
#' @field not_error  integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckSummaryResponseFindings <- R6::R6Class(
  "FactCheckSummaryResponseFindings",
  public = list(
    `confirmed` = NULL,
    `partly_true` = NULL,
    `not_error` = NULL,

    #' @description
    #' Initialize a new FactCheckSummaryResponseFindings class.
    #'
    #' @param confirmed confirmed
    #' @param partly_true partly_true
    #' @param not_error not_error
    #' @param ... Other optional arguments.
    initialize = function(`confirmed` = NULL, `partly_true` = NULL, `not_error` = NULL, ...) {
      if (!is.null(`confirmed`)) {
        if (!(is.numeric(`confirmed`) && length(`confirmed`) == 1)) {
          stop(paste("Error! Invalid data for `confirmed`. Must be an integer:", `confirmed`))
        }
        self$`confirmed` <- `confirmed`
      }
      if (!is.null(`partly_true`)) {
        if (!(is.numeric(`partly_true`) && length(`partly_true`) == 1)) {
          stop(paste("Error! Invalid data for `partly_true`. Must be an integer:", `partly_true`))
        }
        self$`partly_true` <- `partly_true`
      }
      if (!is.null(`not_error`)) {
        if (!(is.numeric(`not_error`) && length(`not_error`) == 1)) {
          stop(paste("Error! Invalid data for `not_error`. Must be an integer:", `not_error`))
        }
        self$`not_error` <- `not_error`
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
    #' @return FactCheckSummaryResponseFindings as a base R list.
    #' @examples
    #' # convert array of FactCheckSummaryResponseFindings (x) to a data frame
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
    #' Convert FactCheckSummaryResponseFindings to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckSummaryResponseFindingsObject <- list()
      if (!is.null(self$`confirmed`)) {
        FactCheckSummaryResponseFindingsObject[["confirmed"]] <-
          self$`confirmed`
      }
      if (!is.null(self$`partly_true`)) {
        FactCheckSummaryResponseFindingsObject[["partly_true"]] <-
          self$`partly_true`
      }
      if (!is.null(self$`not_error`)) {
        FactCheckSummaryResponseFindingsObject[["not_error"]] <-
          self$`not_error`
      }
      return(FactCheckSummaryResponseFindingsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSummaryResponseFindings
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponseFindings
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`confirmed`)) {
        self$`confirmed` <- this_object$`confirmed`
      }
      if (!is.null(this_object$`partly_true`)) {
        self$`partly_true` <- this_object$`partly_true`
      }
      if (!is.null(this_object$`not_error`)) {
        self$`not_error` <- this_object$`not_error`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckSummaryResponseFindings in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSummaryResponseFindings
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponseFindings
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`confirmed` <- this_object$`confirmed`
      self$`partly_true` <- this_object$`partly_true`
      self$`not_error` <- this_object$`not_error`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckSummaryResponseFindings and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckSummaryResponseFindings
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
# FactCheckSummaryResponseFindings$unlock()
#
## Below is an example to define the print function
# FactCheckSummaryResponseFindings$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckSummaryResponseFindings$lock()

