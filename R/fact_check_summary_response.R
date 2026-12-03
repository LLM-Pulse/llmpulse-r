#' Create a new FactCheckSummaryResponse
#'
#' @description
#' FactCheckSummaryResponse Class
#'
#' @docType class
#' @title FactCheckSummaryResponse
#' @description FactCheckSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field project_id  integer
#' @field enabled Fact Check is on for the project. When false every count is zero. character
#' @field fact_sheet  \link{FactCheckSheetRef} [optional]
#' @field from  character
#' @field to  character
#' @field model The AI model the counts are narrowed to, or null for all character [optional]
#' @field facts_status The read of the brand's site: idle before the first read, building while it runs, ready once read, failed when the last read failed; null while Fact Check is off and for a fact sheet character [optional]
#' @field facts_refreshed_at  character [optional]
#' @field first_results_at When the first check against the website finished. Null until then, and for a fact sheet. character [optional]
#' @field first_check  \link{FactCheckSummaryResponseFirstCheck} [optional]
#' @field answers_checked Answers checked in the window integer
#' @field answers_with_error Checked answers holding at least one confirmed error integer [optional]
#' @field accuracy Percentage of checked answers with no confirmed error, 0 to 100. Null until an answer was checked. numeric
#' @field answers_waiting Answers queued for a check, project-wide integer [optional]
#' @field findings_verifying Findings waiting for the second pass against the live site, project-wide integer [optional]
#' @field findings  \link{FactCheckSummaryResponseFindings}
#' @field pages_stating_errors Cited pages that state a confirmed error seen in the window integer [optional]
#' @field granularity The tracking period of accuracy_series: day, week or month, from the account tracking cadence; null while Fact Check is off character [optional]
#' @field accuracy_series Accuracy per tracking period, only for periods with checked answers list(\link{FactCheckSeriesPoint})
#' @field app_url The Fact Check page in the app character [optional]
#' @field request_id  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckSummaryResponse <- R6::R6Class(
  "FactCheckSummaryResponse",
  public = list(
    `project_id` = NULL,
    `enabled` = NULL,
    `fact_sheet` = NULL,
    `from` = NULL,
    `to` = NULL,
    `model` = NULL,
    `facts_status` = NULL,
    `facts_refreshed_at` = NULL,
    `first_results_at` = NULL,
    `first_check` = NULL,
    `answers_checked` = NULL,
    `answers_with_error` = NULL,
    `accuracy` = NULL,
    `answers_waiting` = NULL,
    `findings_verifying` = NULL,
    `findings` = NULL,
    `pages_stating_errors` = NULL,
    `granularity` = NULL,
    `accuracy_series` = NULL,
    `app_url` = NULL,
    `request_id` = NULL,

    #' @description
    #' Initialize a new FactCheckSummaryResponse class.
    #'
    #' @param project_id project_id
    #' @param enabled Fact Check is on for the project. When false every count is zero.
    #' @param from from
    #' @param to to
    #' @param answers_checked Answers checked in the window
    #' @param accuracy Percentage of checked answers with no confirmed error, 0 to 100. Null until an answer was checked.
    #' @param findings findings
    #' @param accuracy_series Accuracy per tracking period, only for periods with checked answers
    #' @param fact_sheet fact_sheet
    #' @param model The AI model the counts are narrowed to, or null for all
    #' @param facts_status The read of the brand's site: idle before the first read, building while it runs, ready once read, failed when the last read failed; null while Fact Check is off and for a fact sheet
    #' @param facts_refreshed_at facts_refreshed_at
    #' @param first_results_at When the first check against the website finished. Null until then, and for a fact sheet.
    #' @param first_check first_check
    #' @param answers_with_error Checked answers holding at least one confirmed error
    #' @param answers_waiting Answers queued for a check, project-wide
    #' @param findings_verifying Findings waiting for the second pass against the live site, project-wide
    #' @param pages_stating_errors Cited pages that state a confirmed error seen in the window
    #' @param granularity The tracking period of accuracy_series: day, week or month, from the account tracking cadence; null while Fact Check is off
    #' @param app_url The Fact Check page in the app
    #' @param request_id request_id
    #' @param ... Other optional arguments.
    initialize = function(`project_id`, `enabled`, `from`, `to`, `answers_checked`, `accuracy`, `findings`, `accuracy_series`, `fact_sheet` = NULL, `model` = NULL, `facts_status` = NULL, `facts_refreshed_at` = NULL, `first_results_at` = NULL, `first_check` = NULL, `answers_with_error` = NULL, `answers_waiting` = NULL, `findings_verifying` = NULL, `pages_stating_errors` = NULL, `granularity` = NULL, `app_url` = NULL, `request_id` = NULL, ...) {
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
      if (!missing(`from`)) {
        if (!(is.character(`from`) && length(`from`) == 1)) {
          stop(paste("Error! Invalid data for `from`. Must be a string:", `from`))
        }
        self$`from` <- `from`
      }
      if (!missing(`to`)) {
        if (!(is.character(`to`) && length(`to`) == 1)) {
          stop(paste("Error! Invalid data for `to`. Must be a string:", `to`))
        }
        self$`to` <- `to`
      }
      if (!missing(`answers_checked`)) {
        if (!(is.numeric(`answers_checked`) && length(`answers_checked`) == 1)) {
          stop(paste("Error! Invalid data for `answers_checked`. Must be an integer:", `answers_checked`))
        }
        self$`answers_checked` <- `answers_checked`
      }
      if (!missing(`accuracy`)) {
        self$`accuracy` <- `accuracy`
      }
      if (!missing(`findings`)) {
        stopifnot(R6::is.R6(`findings`))
        self$`findings` <- `findings`
      }
      if (!missing(`accuracy_series`)) {
        stopifnot(is.vector(`accuracy_series`), length(`accuracy_series`) != 0)
        sapply(`accuracy_series`, function(x) stopifnot(R6::is.R6(x)))
        self$`accuracy_series` <- `accuracy_series`
      }
      if (!is.null(`fact_sheet`)) {
        stopifnot(R6::is.R6(`fact_sheet`))
        self$`fact_sheet` <- `fact_sheet`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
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
      if (!is.null(`first_results_at`)) {
        if (!is.character(`first_results_at`)) {
          stop(paste("Error! Invalid data for `first_results_at`. Must be a string:", `first_results_at`))
        }
        self$`first_results_at` <- `first_results_at`
      }
      if (!is.null(`first_check`)) {
        stopifnot(R6::is.R6(`first_check`))
        self$`first_check` <- `first_check`
      }
      if (!is.null(`answers_with_error`)) {
        if (!(is.numeric(`answers_with_error`) && length(`answers_with_error`) == 1)) {
          stop(paste("Error! Invalid data for `answers_with_error`. Must be an integer:", `answers_with_error`))
        }
        self$`answers_with_error` <- `answers_with_error`
      }
      if (!is.null(`answers_waiting`)) {
        if (!(is.numeric(`answers_waiting`) && length(`answers_waiting`) == 1)) {
          stop(paste("Error! Invalid data for `answers_waiting`. Must be an integer:", `answers_waiting`))
        }
        self$`answers_waiting` <- `answers_waiting`
      }
      if (!is.null(`findings_verifying`)) {
        if (!(is.numeric(`findings_verifying`) && length(`findings_verifying`) == 1)) {
          stop(paste("Error! Invalid data for `findings_verifying`. Must be an integer:", `findings_verifying`))
        }
        self$`findings_verifying` <- `findings_verifying`
      }
      if (!is.null(`pages_stating_errors`)) {
        if (!(is.numeric(`pages_stating_errors`) && length(`pages_stating_errors`) == 1)) {
          stop(paste("Error! Invalid data for `pages_stating_errors`. Must be an integer:", `pages_stating_errors`))
        }
        self$`pages_stating_errors` <- `pages_stating_errors`
      }
      if (!is.null(`granularity`)) {
        if (!(is.character(`granularity`) && length(`granularity`) == 1)) {
          stop(paste("Error! Invalid data for `granularity`. Must be a string:", `granularity`))
        }
        self$`granularity` <- `granularity`
      }
      if (!is.null(`app_url`)) {
        if (!(is.character(`app_url`) && length(`app_url`) == 1)) {
          stop(paste("Error! Invalid data for `app_url`. Must be a string:", `app_url`))
        }
        self$`app_url` <- `app_url`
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
    #' @return FactCheckSummaryResponse as a base R list.
    #' @examples
    #' # convert array of FactCheckSummaryResponse (x) to a data frame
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
    #' Convert FactCheckSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckSummaryResponseObject <- list()
      if (!is.null(self$`project_id`)) {
        FactCheckSummaryResponseObject[["project_id"]] <-
          self$`project_id`
      }
      if (!is.null(self$`enabled`)) {
        FactCheckSummaryResponseObject[["enabled"]] <-
          self$`enabled`
      }
      if (!is.null(self$`fact_sheet`)) {
        FactCheckSummaryResponseObject[["fact_sheet"]] <-
          self$extractSimpleType(self$`fact_sheet`)
      }
      if (!is.null(self$`from`)) {
        FactCheckSummaryResponseObject[["from"]] <-
          self$`from`
      }
      if (!is.null(self$`to`)) {
        FactCheckSummaryResponseObject[["to"]] <-
          self$`to`
      }
      if (!is.null(self$`model`)) {
        FactCheckSummaryResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`facts_status`)) {
        FactCheckSummaryResponseObject[["facts_status"]] <-
          self$`facts_status`
      }
      if (!is.null(self$`facts_refreshed_at`)) {
        FactCheckSummaryResponseObject[["facts_refreshed_at"]] <-
          self$`facts_refreshed_at`
      }
      if (!is.null(self$`first_results_at`)) {
        FactCheckSummaryResponseObject[["first_results_at"]] <-
          self$`first_results_at`
      }
      if (!is.null(self$`first_check`)) {
        FactCheckSummaryResponseObject[["first_check"]] <-
          self$extractSimpleType(self$`first_check`)
      }
      if (!is.null(self$`answers_checked`)) {
        FactCheckSummaryResponseObject[["answers_checked"]] <-
          self$`answers_checked`
      }
      if (!is.null(self$`answers_with_error`)) {
        FactCheckSummaryResponseObject[["answers_with_error"]] <-
          self$`answers_with_error`
      }
      if (!is.null(self$`accuracy`)) {
        FactCheckSummaryResponseObject[["accuracy"]] <-
          self$`accuracy`
      }
      if (!is.null(self$`answers_waiting`)) {
        FactCheckSummaryResponseObject[["answers_waiting"]] <-
          self$`answers_waiting`
      }
      if (!is.null(self$`findings_verifying`)) {
        FactCheckSummaryResponseObject[["findings_verifying"]] <-
          self$`findings_verifying`
      }
      if (!is.null(self$`findings`)) {
        FactCheckSummaryResponseObject[["findings"]] <-
          self$extractSimpleType(self$`findings`)
      }
      if (!is.null(self$`pages_stating_errors`)) {
        FactCheckSummaryResponseObject[["pages_stating_errors"]] <-
          self$`pages_stating_errors`
      }
      if (!is.null(self$`granularity`)) {
        FactCheckSummaryResponseObject[["granularity"]] <-
          self$`granularity`
      }
      if (!is.null(self$`accuracy_series`)) {
        FactCheckSummaryResponseObject[["accuracy_series"]] <-
          self$extractSimpleType(self$`accuracy_series`)
      }
      if (!is.null(self$`app_url`)) {
        FactCheckSummaryResponseObject[["app_url"]] <-
          self$`app_url`
      }
      if (!is.null(self$`request_id`)) {
        FactCheckSummaryResponseObject[["request_id"]] <-
          self$`request_id`
      }
      return(FactCheckSummaryResponseObject)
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
    #' Deserialize JSON string into an instance of FactCheckSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponse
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
      if (!is.null(this_object$`from`)) {
        self$`from` <- this_object$`from`
      }
      if (!is.null(this_object$`to`)) {
        self$`to` <- this_object$`to`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`facts_status`)) {
        self$`facts_status` <- this_object$`facts_status`
      }
      if (!is.null(this_object$`facts_refreshed_at`)) {
        self$`facts_refreshed_at` <- this_object$`facts_refreshed_at`
      }
      if (!is.null(this_object$`first_results_at`)) {
        self$`first_results_at` <- this_object$`first_results_at`
      }
      if (!is.null(this_object$`first_check`)) {
        `first_check_object` <- FactCheckSummaryResponseFirstCheck$new()
        `first_check_object`$fromJSON(jsonlite::toJSON(this_object$`first_check`, auto_unbox = TRUE, digits = NA))
        self$`first_check` <- `first_check_object`
      }
      if (!is.null(this_object$`answers_checked`)) {
        self$`answers_checked` <- this_object$`answers_checked`
      }
      if (!is.null(this_object$`answers_with_error`)) {
        self$`answers_with_error` <- this_object$`answers_with_error`
      }
      if (!is.null(this_object$`accuracy`)) {
        self$`accuracy` <- this_object$`accuracy`
      }
      if (!is.null(this_object$`answers_waiting`)) {
        self$`answers_waiting` <- this_object$`answers_waiting`
      }
      if (!is.null(this_object$`findings_verifying`)) {
        self$`findings_verifying` <- this_object$`findings_verifying`
      }
      if (!is.null(this_object$`findings`)) {
        `findings_object` <- FactCheckSummaryResponseFindings$new()
        `findings_object`$fromJSON(jsonlite::toJSON(this_object$`findings`, auto_unbox = TRUE, digits = NA))
        self$`findings` <- `findings_object`
      }
      if (!is.null(this_object$`pages_stating_errors`)) {
        self$`pages_stating_errors` <- this_object$`pages_stating_errors`
      }
      if (!is.null(this_object$`granularity`)) {
        self$`granularity` <- this_object$`granularity`
      }
      if (!is.null(this_object$`accuracy_series`)) {
        self$`accuracy_series` <- ApiClient$new()$deserializeObj(this_object$`accuracy_series`, "array[FactCheckSeriesPoint]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`app_url`)) {
        self$`app_url` <- this_object$`app_url`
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
    #' @return FactCheckSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`project_id` <- this_object$`project_id`
      self$`enabled` <- this_object$`enabled`
      self$`fact_sheet` <- FactCheckSheetRef$new()$fromJSON(jsonlite::toJSON(this_object$`fact_sheet`, auto_unbox = TRUE, digits = NA))
      self$`from` <- this_object$`from`
      self$`to` <- this_object$`to`
      self$`model` <- this_object$`model`
      self$`facts_status` <- this_object$`facts_status`
      self$`facts_refreshed_at` <- this_object$`facts_refreshed_at`
      self$`first_results_at` <- this_object$`first_results_at`
      self$`first_check` <- FactCheckSummaryResponseFirstCheck$new()$fromJSON(jsonlite::toJSON(this_object$`first_check`, auto_unbox = TRUE, digits = NA))
      self$`answers_checked` <- this_object$`answers_checked`
      self$`answers_with_error` <- this_object$`answers_with_error`
      self$`accuracy` <- this_object$`accuracy`
      self$`answers_waiting` <- this_object$`answers_waiting`
      self$`findings_verifying` <- this_object$`findings_verifying`
      self$`findings` <- FactCheckSummaryResponseFindings$new()$fromJSON(jsonlite::toJSON(this_object$`findings`, auto_unbox = TRUE, digits = NA))
      self$`pages_stating_errors` <- this_object$`pages_stating_errors`
      self$`granularity` <- this_object$`granularity`
      self$`accuracy_series` <- ApiClient$new()$deserializeObj(this_object$`accuracy_series`, "array[FactCheckSeriesPoint]", loadNamespace("llmpulse"))
      self$`app_url` <- this_object$`app_url`
      self$`request_id` <- this_object$`request_id`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `project_id` is missing."))
      }
      # check the required field `enabled`
      if (!is.null(input_json$`enabled`)) {
        if (!(is.logical(input_json$`enabled`) && length(input_json$`enabled`) == 1)) {
          stop(paste("Error! Invalid data for `enabled`. Must be a boolean:", input_json$`enabled`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `enabled` is missing."))
      }
      # check the required field `from`
      if (!is.null(input_json$`from`)) {
        if (!(is.character(input_json$`from`) && length(input_json$`from`) == 1)) {
          stop(paste("Error! Invalid data for `from`. Must be a string:", input_json$`from`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `from` is missing."))
      }
      # check the required field `to`
      if (!is.null(input_json$`to`)) {
        if (!(is.character(input_json$`to`) && length(input_json$`to`) == 1)) {
          stop(paste("Error! Invalid data for `to`. Must be a string:", input_json$`to`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `to` is missing."))
      }
      # check the required field `answers_checked`
      if (!is.null(input_json$`answers_checked`)) {
        if (!(is.numeric(input_json$`answers_checked`) && length(input_json$`answers_checked`) == 1)) {
          stop(paste("Error! Invalid data for `answers_checked`. Must be an integer:", input_json$`answers_checked`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `answers_checked` is missing."))
      }
      # check the required field `accuracy`
      if (!is.null(input_json$`accuracy`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `accuracy` is missing."))
      }
      # check the required field `findings`
      if (!is.null(input_json$`findings`)) {
        stopifnot(R6::is.R6(input_json$`findings`))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `findings` is missing."))
      }
      # check the required field `accuracy_series`
      if (!is.null(input_json$`accuracy_series`)) {
        stopifnot(is.vector(input_json$`accuracy_series`), length(input_json$`accuracy_series`) != 0)
        tmp <- sapply(input_json$`accuracy_series`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSummaryResponse: the required field `accuracy_series` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckSummaryResponse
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

      # check if the required `from` is null
      if (is.null(self$`from`)) {
        return(FALSE)
      }

      # check if the required `to` is null
      if (is.null(self$`to`)) {
        return(FALSE)
      }

      # check if the required `answers_checked` is null
      if (is.null(self$`answers_checked`)) {
        return(FALSE)
      }

      # check if the required `findings` is null
      if (is.null(self$`findings`)) {
        return(FALSE)
      }

      # check if the required `accuracy_series` is null
      if (is.null(self$`accuracy_series`)) {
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

      # check if the required `from` is null
      if (is.null(self$`from`)) {
        invalid_fields["from"] <- "Non-nullable required field `from` cannot be null."
      }

      # check if the required `to` is null
      if (is.null(self$`to`)) {
        invalid_fields["to"] <- "Non-nullable required field `to` cannot be null."
      }

      # check if the required `answers_checked` is null
      if (is.null(self$`answers_checked`)) {
        invalid_fields["answers_checked"] <- "Non-nullable required field `answers_checked` cannot be null."
      }

      # check if the required `findings` is null
      if (is.null(self$`findings`)) {
        invalid_fields["findings"] <- "Non-nullable required field `findings` cannot be null."
      }

      # check if the required `accuracy_series` is null
      if (is.null(self$`accuracy_series`)) {
        invalid_fields["accuracy_series"] <- "Non-nullable required field `accuracy_series` cannot be null."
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
# FactCheckSummaryResponse$unlock()
#
## Below is an example to define the print function
# FactCheckSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckSummaryResponse$lock()

