#' Create a new FactCheckFactsResponse
#'
#' @description
#' FactCheckFactsResponse Class
#'
#' @docType class
#' @title FactCheckFactsResponse
#' @description FactCheckFactsResponse Class
#' @format An \code{R6Class} generator object
#' @field project_id  integer
#' @field enabled Fact Check is on for the project. When false data is empty. character
#' @field fact_sheet  \link{FactCheckSheetRef} [optional]
#' @field filters  \link{FactCheckFactsResponseFilters} [optional]
#' @field max_facts The most facts that can be active at once integer [optional]
#' @field facts_status idle, building, ready or failed, as in GET /fact_check/summary; null while Fact Check is off and for a fact sheet character [optional]
#' @field facts_refreshed_at  character [optional]
#' @field total  integer
#' @field data  list(\link{FactCheckFact})
#' @field request_id  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFactsResponse <- R6::R6Class(
  "FactCheckFactsResponse",
  public = list(
    `project_id` = NULL,
    `enabled` = NULL,
    `fact_sheet` = NULL,
    `filters` = NULL,
    `max_facts` = NULL,
    `facts_status` = NULL,
    `facts_refreshed_at` = NULL,
    `total` = NULL,
    `data` = NULL,
    `request_id` = NULL,

    #' @description
    #' Initialize a new FactCheckFactsResponse class.
    #'
    #' @param project_id project_id
    #' @param enabled Fact Check is on for the project. When false data is empty.
    #' @param total total
    #' @param data data
    #' @param fact_sheet fact_sheet
    #' @param filters filters
    #' @param max_facts The most facts that can be active at once
    #' @param facts_status idle, building, ready or failed, as in GET /fact_check/summary; null while Fact Check is off and for a fact sheet
    #' @param facts_refreshed_at facts_refreshed_at
    #' @param request_id request_id
    #' @param ... Other optional arguments.
    initialize = function(`project_id`, `enabled`, `total`, `data`, `fact_sheet` = NULL, `filters` = NULL, `max_facts` = NULL, `facts_status` = NULL, `facts_refreshed_at` = NULL, `request_id` = NULL, ...) {
      if (!missing(`project_id`)) {
        if (!(is.numeric(`project_id`) && length(`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", `project_id`))
        }
        self$`project_id` <- `project_id`
      }
      if (!missing(`enabled`)) {
        if (!(is.logical(`enabled`) && length(`enabled`) == 1)) {
          stop(paste("Error! Invalid data for `enabled`. Must be a boolean:", `enabled`))
        }
        self$`enabled` <- `enabled`
      }
      if (!missing(`total`)) {
        if (!(is.numeric(`total`) && length(`total`) == 1)) {
          stop(paste("Error! Invalid data for `total`. Must be an integer:", `total`))
        }
        self$`total` <- `total`
      }
      if (!missing(`data`)) {
        stopifnot(is.vector(`data`), length(`data`) != 0)
        sapply(`data`, function(x) stopifnot(R6::is.R6(x)))
        self$`data` <- `data`
      }
      if (!is.null(`fact_sheet`)) {
        stopifnot(R6::is.R6(`fact_sheet`))
        self$`fact_sheet` <- `fact_sheet`
      }
      if (!is.null(`filters`)) {
        stopifnot(R6::is.R6(`filters`))
        self$`filters` <- `filters`
      }
      if (!is.null(`max_facts`)) {
        if (!(is.numeric(`max_facts`) && length(`max_facts`) == 1)) {
          stop(paste("Error! Invalid data for `max_facts`. Must be an integer:", `max_facts`))
        }
        self$`max_facts` <- `max_facts`
      }
      if (!is.null(`facts_status`)) {
        if (!(is.character(`facts_status`) && length(`facts_status`) == 1)) {
          stop(paste("Error! Invalid data for `facts_status`. Must be a string:", `facts_status`))
        }
        self$`facts_status` <- `facts_status`
      }
      if (!is.null(`facts_refreshed_at`)) {
        if (!is.character(`facts_refreshed_at`)) {
          stop(paste("Error! Invalid data for `facts_refreshed_at`. Must be a string:", `facts_refreshed_at`))
        }
        self$`facts_refreshed_at` <- `facts_refreshed_at`
      }
      if (!is.null(`request_id`)) {
        if (!(is.character(`request_id`) && length(`request_id`) == 1)) {
          stop(paste("Error! Invalid data for `request_id`. Must be a string:", `request_id`))
        }
        self$`request_id` <- `request_id`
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
    #' @return FactCheckFactsResponse as a base R list.
    #' @examples
    #' # convert array of FactCheckFactsResponse (x) to a data frame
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
    #' Convert FactCheckFactsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFactsResponseObject <- list()
      if (!is.null(self$`project_id`)) {
        FactCheckFactsResponseObject[["project_id"]] <-
          self$`project_id`
      }
      if (!is.null(self$`enabled`)) {
        FactCheckFactsResponseObject[["enabled"]] <-
          self$`enabled`
      }
      if (!is.null(self$`fact_sheet`)) {
        FactCheckFactsResponseObject[["fact_sheet"]] <-
          self$extractSimpleType(self$`fact_sheet`)
      }
      if (!is.null(self$`filters`)) {
        FactCheckFactsResponseObject[["filters"]] <-
          self$extractSimpleType(self$`filters`)
      }
      if (!is.null(self$`max_facts`)) {
        FactCheckFactsResponseObject[["max_facts"]] <-
          self$`max_facts`
      }
      if (!is.null(self$`facts_status`)) {
        FactCheckFactsResponseObject[["facts_status"]] <-
          self$`facts_status`
      }
      if (!is.null(self$`facts_refreshed_at`)) {
        FactCheckFactsResponseObject[["facts_refreshed_at"]] <-
          self$`facts_refreshed_at`
      }
      if (!is.null(self$`total`)) {
        FactCheckFactsResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`data`)) {
        FactCheckFactsResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`request_id`)) {
        FactCheckFactsResponseObject[["request_id"]] <-
          self$`request_id`
      }
      return(FactCheckFactsResponseObject)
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
    #' Deserialize JSON string into an instance of FactCheckFactsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFactsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`project_id`)) {
        self$`project_id` <- this_object$`project_id`
      }
      if (!is.null(this_object$`enabled`)) {
        self$`enabled` <- this_object$`enabled`
      }
      if (!is.null(this_object$`fact_sheet`)) {
        `fact_sheet_object` <- FactCheckSheetRef$new()
        `fact_sheet_object`$fromJSON(jsonlite::toJSON(this_object$`fact_sheet`, auto_unbox = TRUE, digits = NA))
        self$`fact_sheet` <- `fact_sheet_object`
      }
      if (!is.null(this_object$`filters`)) {
        `filters_object` <- FactCheckFactsResponseFilters$new()
        `filters_object`$fromJSON(jsonlite::toJSON(this_object$`filters`, auto_unbox = TRUE, digits = NA))
        self$`filters` <- `filters_object`
      }
      if (!is.null(this_object$`max_facts`)) {
        self$`max_facts` <- this_object$`max_facts`
      }
      if (!is.null(this_object$`facts_status`)) {
        self$`facts_status` <- this_object$`facts_status`
      }
      if (!is.null(this_object$`facts_refreshed_at`)) {
        self$`facts_refreshed_at` <- this_object$`facts_refreshed_at`
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[FactCheckFact]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`request_id`)) {
        self$`request_id` <- this_object$`request_id`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFactsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFactsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFactsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`project_id` <- this_object$`project_id`
      self$`enabled` <- this_object$`enabled`
      self$`fact_sheet` <- FactCheckSheetRef$new()$fromJSON(jsonlite::toJSON(this_object$`fact_sheet`, auto_unbox = TRUE, digits = NA))
      self$`filters` <- FactCheckFactsResponseFilters$new()$fromJSON(jsonlite::toJSON(this_object$`filters`, auto_unbox = TRUE, digits = NA))
      self$`max_facts` <- this_object$`max_facts`
      self$`facts_status` <- this_object$`facts_status`
      self$`facts_refreshed_at` <- this_object$`facts_refreshed_at`
      self$`total` <- this_object$`total`
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[FactCheckFact]", loadNamespace("llmpulse"))
      self$`request_id` <- this_object$`request_id`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFactsResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `project_id`
      if (!is.null(input_json$`project_id`)) {
        if (!(is.numeric(input_json$`project_id`) && length(input_json$`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", input_json$`project_id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFactsResponse: the required field `project_id` is missing."))
      }
      # check the required field `enabled`
      if (!is.null(input_json$`enabled`)) {
        if (!(is.logical(input_json$`enabled`) && length(input_json$`enabled`) == 1)) {
          stop(paste("Error! Invalid data for `enabled`. Must be a boolean:", input_json$`enabled`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFactsResponse: the required field `enabled` is missing."))
      }
      # check the required field `total`
      if (!is.null(input_json$`total`)) {
        if (!(is.numeric(input_json$`total`) && length(input_json$`total`) == 1)) {
          stop(paste("Error! Invalid data for `total`. Must be an integer:", input_json$`total`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFactsResponse: the required field `total` is missing."))
      }
      # check the required field `data`
      if (!is.null(input_json$`data`)) {
        stopifnot(is.vector(input_json$`data`), length(input_json$`data`) != 0)
        tmp <- sapply(input_json$`data`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFactsResponse: the required field `data` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFactsResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        return(FALSE)
      }

      # check if the required `enabled` is null
      if (is.null(self$`enabled`)) {
        return(FALSE)
      }

      # check if the required `total` is null
      if (is.null(self$`total`)) {
        return(FALSE)
      }

      # check if the required `data` is null
      if (is.null(self$`data`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        invalid_fields["project_id"] <- "Non-nullable required field `project_id` cannot be null."
      }

      # check if the required `enabled` is null
      if (is.null(self$`enabled`)) {
        invalid_fields["enabled"] <- "Non-nullable required field `enabled` cannot be null."
      }

      # check if the required `total` is null
      if (is.null(self$`total`)) {
        invalid_fields["total"] <- "Non-nullable required field `total` cannot be null."
      }

      # check if the required `data` is null
      if (is.null(self$`data`)) {
        invalid_fields["data"] <- "Non-nullable required field `data` cannot be null."
      }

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
# FactCheckFactsResponse$unlock()
#
## Below is an example to define the print function
# FactCheckFactsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFactsResponse$lock()

