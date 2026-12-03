#' Create a new FactCheckSummaryResponseFirstCheck
#'
#' @description
#' Answers checked so far out of every answer queued, project-wide (the fact sheet's alone with fact_sheet_id)
#'
#' @docType class
#' @title FactCheckSummaryResponseFirstCheck
#' @description FactCheckSummaryResponseFirstCheck Class
#' @format An \code{R6Class} generator object
#' @field checked  integer [optional]
#' @field total  integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckSummaryResponseFirstCheck <- R6::R6Class(
  "FactCheckSummaryResponseFirstCheck",
  public = list(
    `checked` = NULL,
    `total` = NULL,

    #' @description
    #' Initialize a new FactCheckSummaryResponseFirstCheck class.
    #'
    #' @param checked checked
    #' @param total total
    #' @param ... Other optional arguments.
    initialize = function(`checked` = NULL, `total` = NULL, ...) {
      if (!is.null(`checked`)) {
        if (!(is.numeric(`checked`) && length(`checked`) == 1)) {
          stop(paste("Error! Invalid data for `checked`. Must be an integer:", `checked`))
        }
        self$`checked` <- `checked`
      }
      if (!is.null(`total`)) {
        if (!(is.numeric(`total`) && length(`total`) == 1)) {
          stop(paste("Error! Invalid data for `total`. Must be an integer:", `total`))
        }
        self$`total` <- `total`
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
    #' @return FactCheckSummaryResponseFirstCheck as a base R list.
    #' @examples
    #' # convert array of FactCheckSummaryResponseFirstCheck (x) to a data frame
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
    #' Convert FactCheckSummaryResponseFirstCheck to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckSummaryResponseFirstCheckObject <- list()
      if (!is.null(self$`checked`)) {
        FactCheckSummaryResponseFirstCheckObject[["checked"]] <-
          self$`checked`
      }
      if (!is.null(self$`total`)) {
        FactCheckSummaryResponseFirstCheckObject[["total"]] <-
          self$`total`
      }
      return(FactCheckSummaryResponseFirstCheckObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSummaryResponseFirstCheck
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponseFirstCheck
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`checked`)) {
        self$`checked` <- this_object$`checked`
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckSummaryResponseFirstCheck in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSummaryResponseFirstCheck
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponseFirstCheck
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`checked` <- this_object$`checked`
      self$`total` <- this_object$`total`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckSummaryResponseFirstCheck and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckSummaryResponseFirstCheck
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
# FactCheckSummaryResponseFirstCheck$unlock()
#
## Below is an example to define the print function
# FactCheckSummaryResponseFirstCheck$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckSummaryResponseFirstCheck$lock()

