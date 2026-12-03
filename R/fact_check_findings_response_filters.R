#' Create a new FactCheckFindingsResponseFilters
#'
#' @description
#' FactCheckFindingsResponseFilters Class
#'
#' @docType class
#' @title FactCheckFindingsResponseFilters
#' @description FactCheckFindingsResponseFilters Class
#' @format An \code{R6Class} generator object
#' @field fact_sheet_id  integer [optional]
#' @field status  character [optional]
#' @field model  character [optional]
#' @field fixed  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingsResponseFilters <- R6::R6Class(
  "FactCheckFindingsResponseFilters",
  public = list(
    `fact_sheet_id` = NULL,
    `status` = NULL,
    `model` = NULL,
    `fixed` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingsResponseFilters class.
    #'
    #' @param fact_sheet_id fact_sheet_id
    #' @param status status
    #' @param model model
    #' @param fixed fixed
    #' @param ... Other optional arguments.
    initialize = function(`fact_sheet_id` = NULL, `status` = NULL, `model` = NULL, `fixed` = NULL, ...) {
      if (!is.null(`fact_sheet_id`)) {
        if (!(is.numeric(`fact_sheet_id`) && length(`fact_sheet_id`) == 1)) {
          stop(paste("Error! Invalid data for `fact_sheet_id`. Must be an integer:", `fact_sheet_id`))
        }
        self$`fact_sheet_id` <- `fact_sheet_id`
      }
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`fixed`)) {
        if (!(is.logical(`fixed`) && length(`fixed`) == 1)) {
          stop(paste("Error! Invalid data for `fixed`. Must be a boolean:", `fixed`))
        }
        self$`fixed` <- `fixed`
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
    #' @return FactCheckFindingsResponseFilters as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingsResponseFilters (x) to a data frame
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
    #' Convert FactCheckFindingsResponseFilters to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingsResponseFiltersObject <- list()
      if (!is.null(self$`fact_sheet_id`)) {
        FactCheckFindingsResponseFiltersObject[["fact_sheet_id"]] <-
          self$`fact_sheet_id`
      }
      if (!is.null(self$`status`)) {
        FactCheckFindingsResponseFiltersObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`model`)) {
        FactCheckFindingsResponseFiltersObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`fixed`)) {
        FactCheckFindingsResponseFiltersObject[["fixed"]] <-
          self$`fixed`
      }
      return(FactCheckFindingsResponseFiltersObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingsResponseFilters
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingsResponseFilters
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`fact_sheet_id`)) {
        self$`fact_sheet_id` <- this_object$`fact_sheet_id`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`fixed`)) {
        self$`fixed` <- this_object$`fixed`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingsResponseFilters in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingsResponseFilters
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingsResponseFilters
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`fact_sheet_id` <- this_object$`fact_sheet_id`
      self$`status` <- this_object$`status`
      self$`model` <- this_object$`model`
      self$`fixed` <- this_object$`fixed`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingsResponseFilters and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingsResponseFilters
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
# FactCheckFindingsResponseFilters$unlock()
#
## Below is an example to define the print function
# FactCheckFindingsResponseFilters$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingsResponseFilters$lock()

