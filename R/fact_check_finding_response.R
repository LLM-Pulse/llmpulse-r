#' Create a new FactCheckFindingResponse
#'
#' @description
#' FactCheckFindingResponse Class
#'
#' @docType class
#' @title FactCheckFindingResponse
#' @description FactCheckFindingResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field title What the AI answers say character
#' @field truth What is true, from the brand's facts character [optional]
#' @field topic  character
#' @field severity  character
#' @field status  character
#' @field fixed_at When someone marked the source of the error fixed character [optional]
#' @field project_id  integer
#' @field fact_sheet  \link{FactCheckSheetRef} [optional]
#' @field from  character [optional]
#' @field to  character [optional]
#' @field explanation Why the claim is wrong character [optional]
#' @field evidence_quote What the brand's site says character [optional]
#' @field evidence_url  character [optional]
#' @field outdated The claim was true once; the site has since changed character [optional]
#' @field first_seen_at  character [optional]
#' @field last_seen_at  character [optional]
#' @field own_site A page of the brand's own site states it character [optional]
#' @field fact  \link{FactCheckFindingResponseAllOfFact} [optional]
#' @field answers Answers in the window that repeat it integer
#' @field share Percentage of the answers checked in the window that repeat it, 0 to 100 numeric
#' @field models Answers that repeat it per AI model, all time list(\link{FactCheckFindingResponseAllOfModels})
#' @field examples The latest answers that repeat it, all time (at most 5) list(\link{FactCheckFindingResponseAllOfExamples})
#' @field pages_checked False while the cited pages are still being read character [optional]
#' @field pages Cited pages that state the error list(\link{FactCheckFindingResponseAllOfPages})
#' @field granularity The tracking period of series: day, week or month; null for a not_error finding character [optional]
#' @field series Share of the answers checked that repeat it, per tracking period list(\link{FactCheckSeriesPoint})
#' @field fix_impact  \link{FactCheckFindingResponseAllOfFixImpact} [optional]
#' @field app_url  character [optional]
#' @field request_id  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponse <- R6::R6Class(
  "FactCheckFindingResponse",
  public = list(
    `id` = NULL,
    `title` = NULL,
    `truth` = NULL,
    `topic` = NULL,
    `severity` = NULL,
    `status` = NULL,
    `fixed_at` = NULL,
    `project_id` = NULL,
    `fact_sheet` = NULL,
    `from` = NULL,
    `to` = NULL,
    `explanation` = NULL,
    `evidence_quote` = NULL,
    `evidence_url` = NULL,
    `outdated` = NULL,
    `first_seen_at` = NULL,
    `last_seen_at` = NULL,
    `own_site` = NULL,
    `fact` = NULL,
    `answers` = NULL,
    `share` = NULL,
    `models` = NULL,
    `examples` = NULL,
    `pages_checked` = NULL,
    `pages` = NULL,
    `granularity` = NULL,
    `series` = NULL,
    `fix_impact` = NULL,
    `app_url` = NULL,
    `request_id` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponse class.
    #'
    #' @param id id
    #' @param title What the AI answers say
    #' @param topic topic
    #' @param severity severity
    #' @param status status
    #' @param project_id project_id
    #' @param answers Answers in the window that repeat it
    #' @param share Percentage of the answers checked in the window that repeat it, 0 to 100
    #' @param models Answers that repeat it per AI model, all time
    #' @param examples The latest answers that repeat it, all time (at most 5)
    #' @param pages Cited pages that state the error
    #' @param series Share of the answers checked that repeat it, per tracking period
    #' @param truth What is true, from the brand's facts
    #' @param fixed_at When someone marked the source of the error fixed
    #' @param fact_sheet fact_sheet
    #' @param from from
    #' @param to to
    #' @param explanation Why the claim is wrong
    #' @param evidence_quote What the brand's site says
    #' @param evidence_url evidence_url
    #' @param outdated The claim was true once; the site has since changed
    #' @param first_seen_at first_seen_at
    #' @param last_seen_at last_seen_at
    #' @param own_site A page of the brand's own site states it
    #' @param fact fact
    #' @param pages_checked False while the cited pages are still being read
    #' @param granularity The tracking period of series: day, week or month; null for a not_error finding
    #' @param fix_impact fix_impact
    #' @param app_url app_url
    #' @param request_id request_id
    #' @param ... Other optional arguments.
    initialize = function(`id`, `title`, `topic`, `severity`, `status`, `project_id`, `answers`, `share`, `models`, `examples`, `pages`, `series`, `truth` = NULL, `fixed_at` = NULL, `fact_sheet` = NULL, `from` = NULL, `to` = NULL, `explanation` = NULL, `evidence_quote` = NULL, `evidence_url` = NULL, `outdated` = NULL, `first_seen_at` = NULL, `last_seen_at` = NULL, `own_site` = NULL, `fact` = NULL, `pages_checked` = NULL, `granularity` = NULL, `fix_impact` = NULL, `app_url` = NULL, `request_id` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`title`)) {
        if (!(is.character(`title`) && length(`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", `title`))
        }
        self$`title` <- `title`
      }
      if (!missing(`topic`)) {
        if (!(`topic` %in% c("pricing", "plans", "product", "policies", "support", "company", "coverage", "other"))) {
          stop(paste("Error! \"", `topic`, "\" cannot be assigned to `topic`. Must be \"pricing\", \"plans\", \"product\", \"policies\", \"support\", \"company\", \"coverage\", \"other\".", sep = ""))
        }
        if (!(is.character(`topic`) && length(`topic`) == 1)) {
          stop(paste("Error! Invalid data for `topic`. Must be a string:", `topic`))
        }
        self$`topic` <- `topic`
      }
      if (!missing(`severity`)) {
        if (!(`severity` %in% c("high", "medium", "low"))) {
          stop(paste("Error! \"", `severity`, "\" cannot be assigned to `severity`. Must be \"high\", \"medium\", \"low\".", sep = ""))
        }
        if (!(is.character(`severity`) && length(`severity`) == 1)) {
          stop(paste("Error! Invalid data for `severity`. Must be a string:", `severity`))
        }
        self$`severity` <- `severity`
      }
      if (!missing(`status`)) {
        if (!(`status` %in% c("confirmed", "partly_true", "not_error"))) {
          stop(paste("Error! \"", `status`, "\" cannot be assigned to `status`. Must be \"confirmed\", \"partly_true\", \"not_error\".", sep = ""))
        }
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!missing(`project_id`)) {
        if (!(is.numeric(`project_id`) && length(`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", `project_id`))
        }
        self$`project_id` <- `project_id`
      }
      if (!missing(`answers`)) {
        if (!(is.numeric(`answers`) && length(`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", `answers`))
        }
        self$`answers` <- `answers`
      }
      if (!missing(`share`)) {
        self$`share` <- `share`
      }
      if (!missing(`models`)) {
        stopifnot(is.vector(`models`), length(`models`) != 0)
        sapply(`models`, function(x) stopifnot(R6::is.R6(x)))
        self$`models` <- `models`
      }
      if (!missing(`examples`)) {
        stopifnot(is.vector(`examples`), length(`examples`) != 0)
        sapply(`examples`, function(x) stopifnot(R6::is.R6(x)))
        self$`examples` <- `examples`
      }
      if (!missing(`pages`)) {
        stopifnot(is.vector(`pages`), length(`pages`) != 0)
        sapply(`pages`, function(x) stopifnot(R6::is.R6(x)))
        self$`pages` <- `pages`
      }
      if (!missing(`series`)) {
        stopifnot(is.vector(`series`), length(`series`) != 0)
        sapply(`series`, function(x) stopifnot(R6::is.R6(x)))
        self$`series` <- `series`
      }
      if (!is.null(`truth`)) {
        if (!(is.character(`truth`) && length(`truth`) == 1)) {
          stop(paste("Error! Invalid data for `truth`. Must be a string:", `truth`))
        }
        self$`truth` <- `truth`
      }
      if (!is.null(`fixed_at`)) {
        if (!is.character(`fixed_at`)) {
          stop(paste("Error! Invalid data for `fixed_at`. Must be a string:", `fixed_at`))
        }
        self$`fixed_at` <- `fixed_at`
      }
      if (!is.null(`fact_sheet`)) {
        stopifnot(R6::is.R6(`fact_sheet`))
        self$`fact_sheet` <- `fact_sheet`
      }
      if (!is.null(`from`)) {
        if (!is.character(`from`)) {
          stop(paste("Error! Invalid data for `from`. Must be a string:", `from`))
        }
        self$`from` <- `from`
      }
      if (!is.null(`to`)) {
        if (!is.character(`to`)) {
          stop(paste("Error! Invalid data for `to`. Must be a string:", `to`))
        }
        self$`to` <- `to`
      }
      if (!is.null(`explanation`)) {
        if (!(is.character(`explanation`) && length(`explanation`) == 1)) {
          stop(paste("Error! Invalid data for `explanation`. Must be a string:", `explanation`))
        }
        self$`explanation` <- `explanation`
      }
      if (!is.null(`evidence_quote`)) {
        if (!(is.character(`evidence_quote`) && length(`evidence_quote`) == 1)) {
          stop(paste("Error! Invalid data for `evidence_quote`. Must be a string:", `evidence_quote`))
        }
        self$`evidence_quote` <- `evidence_quote`
      }
      if (!is.null(`evidence_url`)) {
        if (!(is.character(`evidence_url`) && length(`evidence_url`) == 1)) {
          stop(paste("Error! Invalid data for `evidence_url`. Must be a string:", `evidence_url`))
        }
        self$`evidence_url` <- `evidence_url`
      }
      if (!is.null(`outdated`)) {
        if (!(is.logical(`outdated`) && length(`outdated`) == 1)) {
          stop(paste("Error! Invalid data for `outdated`. Must be a boolean:", `outdated`))
        }
        self$`outdated` <- `outdated`
      }
      if (!is.null(`first_seen_at`)) {
        if (!is.character(`first_seen_at`)) {
          stop(paste("Error! Invalid data for `first_seen_at`. Must be a string:", `first_seen_at`))
        }
        self$`first_seen_at` <- `first_seen_at`
      }
      if (!is.null(`last_seen_at`)) {
        if (!is.character(`last_seen_at`)) {
          stop(paste("Error! Invalid data for `last_seen_at`. Must be a string:", `last_seen_at`))
        }
        self$`last_seen_at` <- `last_seen_at`
      }
      if (!is.null(`own_site`)) {
        if (!(is.logical(`own_site`) && length(`own_site`) == 1)) {
          stop(paste("Error! Invalid data for `own_site`. Must be a boolean:", `own_site`))
        }
        self$`own_site` <- `own_site`
      }
      if (!is.null(`fact`)) {
        stopifnot(R6::is.R6(`fact`))
        self$`fact` <- `fact`
      }
      if (!is.null(`pages_checked`)) {
        if (!(is.logical(`pages_checked`) && length(`pages_checked`) == 1)) {
          stop(paste("Error! Invalid data for `pages_checked`. Must be a boolean:", `pages_checked`))
        }
        self$`pages_checked` <- `pages_checked`
      }
      if (!is.null(`granularity`)) {
        if (!(is.character(`granularity`) && length(`granularity`) == 1)) {
          stop(paste("Error! Invalid data for `granularity`. Must be a string:", `granularity`))
        }
        self$`granularity` <- `granularity`
      }
      if (!is.null(`fix_impact`)) {
        stopifnot(R6::is.R6(`fix_impact`))
        self$`fix_impact` <- `fix_impact`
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
    #' @return FactCheckFindingResponse as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponse (x) to a data frame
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
    #' Convert FactCheckFindingResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseObject <- list()
      if (!is.null(self$`id`)) {
        FactCheckFindingResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`title`)) {
        FactCheckFindingResponseObject[["title"]] <-
          self$`title`
      }
      if (!is.null(self$`truth`)) {
        FactCheckFindingResponseObject[["truth"]] <-
          self$`truth`
      }
      if (!is.null(self$`topic`)) {
        FactCheckFindingResponseObject[["topic"]] <-
          self$`topic`
      }
      if (!is.null(self$`severity`)) {
        FactCheckFindingResponseObject[["severity"]] <-
          self$`severity`
      }
      if (!is.null(self$`status`)) {
        FactCheckFindingResponseObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`fixed_at`)) {
        FactCheckFindingResponseObject[["fixed_at"]] <-
          self$`fixed_at`
      }
      if (!is.null(self$`project_id`)) {
        FactCheckFindingResponseObject[["project_id"]] <-
          self$`project_id`
      }
      if (!is.null(self$`fact_sheet`)) {
        FactCheckFindingResponseObject[["fact_sheet"]] <-
          self$extractSimpleType(self$`fact_sheet`)
      }
      if (!is.null(self$`from`)) {
        FactCheckFindingResponseObject[["from"]] <-
          self$`from`
      }
      if (!is.null(self$`to`)) {
        FactCheckFindingResponseObject[["to"]] <-
          self$`to`
      }
      if (!is.null(self$`explanation`)) {
        FactCheckFindingResponseObject[["explanation"]] <-
          self$`explanation`
      }
      if (!is.null(self$`evidence_quote`)) {
        FactCheckFindingResponseObject[["evidence_quote"]] <-
          self$`evidence_quote`
      }
      if (!is.null(self$`evidence_url`)) {
        FactCheckFindingResponseObject[["evidence_url"]] <-
          self$`evidence_url`
      }
      if (!is.null(self$`outdated`)) {
        FactCheckFindingResponseObject[["outdated"]] <-
          self$`outdated`
      }
      if (!is.null(self$`first_seen_at`)) {
        FactCheckFindingResponseObject[["first_seen_at"]] <-
          self$`first_seen_at`
      }
      if (!is.null(self$`last_seen_at`)) {
        FactCheckFindingResponseObject[["last_seen_at"]] <-
          self$`last_seen_at`
      }
      if (!is.null(self$`own_site`)) {
        FactCheckFindingResponseObject[["own_site"]] <-
          self$`own_site`
      }
      if (!is.null(self$`fact`)) {
        FactCheckFindingResponseObject[["fact"]] <-
          self$extractSimpleType(self$`fact`)
      }
      if (!is.null(self$`answers`)) {
        FactCheckFindingResponseObject[["answers"]] <-
          self$`answers`
      }
      if (!is.null(self$`share`)) {
        FactCheckFindingResponseObject[["share"]] <-
          self$`share`
      }
      if (!is.null(self$`models`)) {
        FactCheckFindingResponseObject[["models"]] <-
          self$extractSimpleType(self$`models`)
      }
      if (!is.null(self$`examples`)) {
        FactCheckFindingResponseObject[["examples"]] <-
          self$extractSimpleType(self$`examples`)
      }
      if (!is.null(self$`pages_checked`)) {
        FactCheckFindingResponseObject[["pages_checked"]] <-
          self$`pages_checked`
      }
      if (!is.null(self$`pages`)) {
        FactCheckFindingResponseObject[["pages"]] <-
          self$extractSimpleType(self$`pages`)
      }
      if (!is.null(self$`granularity`)) {
        FactCheckFindingResponseObject[["granularity"]] <-
          self$`granularity`
      }
      if (!is.null(self$`series`)) {
        FactCheckFindingResponseObject[["series"]] <-
          self$extractSimpleType(self$`series`)
      }
      if (!is.null(self$`fix_impact`)) {
        FactCheckFindingResponseObject[["fix_impact"]] <-
          self$extractSimpleType(self$`fix_impact`)
      }
      if (!is.null(self$`app_url`)) {
        FactCheckFindingResponseObject[["app_url"]] <-
          self$`app_url`
      }
      if (!is.null(self$`request_id`)) {
        FactCheckFindingResponseObject[["request_id"]] <-
          self$`request_id`
      }
      return(FactCheckFindingResponseObject)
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
    #' Deserialize JSON string into an instance of FactCheckFindingResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`title`)) {
        self$`title` <- this_object$`title`
      }
      if (!is.null(this_object$`truth`)) {
        self$`truth` <- this_object$`truth`
      }
      if (!is.null(this_object$`topic`)) {
        if (!is.null(this_object$`topic`) && !(this_object$`topic` %in% c("pricing", "plans", "product", "policies", "support", "company", "coverage", "other"))) {
          stop(paste("Error! \"", this_object$`topic`, "\" cannot be assigned to `topic`. Must be \"pricing\", \"plans\", \"product\", \"policies\", \"support\", \"company\", \"coverage\", \"other\".", sep = ""))
        }
        self$`topic` <- this_object$`topic`
      }
      if (!is.null(this_object$`severity`)) {
        if (!is.null(this_object$`severity`) && !(this_object$`severity` %in% c("high", "medium", "low"))) {
          stop(paste("Error! \"", this_object$`severity`, "\" cannot be assigned to `severity`. Must be \"high\", \"medium\", \"low\".", sep = ""))
        }
        self$`severity` <- this_object$`severity`
      }
      if (!is.null(this_object$`status`)) {
        if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("confirmed", "partly_true", "not_error"))) {
          stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"confirmed\", \"partly_true\", \"not_error\".", sep = ""))
        }
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`fixed_at`)) {
        self$`fixed_at` <- this_object$`fixed_at`
      }
      if (!is.null(this_object$`project_id`)) {
        self$`project_id` <- this_object$`project_id`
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
      if (!is.null(this_object$`explanation`)) {
        self$`explanation` <- this_object$`explanation`
      }
      if (!is.null(this_object$`evidence_quote`)) {
        self$`evidence_quote` <- this_object$`evidence_quote`
      }
      if (!is.null(this_object$`evidence_url`)) {
        self$`evidence_url` <- this_object$`evidence_url`
      }
      if (!is.null(this_object$`outdated`)) {
        self$`outdated` <- this_object$`outdated`
      }
      if (!is.null(this_object$`first_seen_at`)) {
        self$`first_seen_at` <- this_object$`first_seen_at`
      }
      if (!is.null(this_object$`last_seen_at`)) {
        self$`last_seen_at` <- this_object$`last_seen_at`
      }
      if (!is.null(this_object$`own_site`)) {
        self$`own_site` <- this_object$`own_site`
      }
      if (!is.null(this_object$`fact`)) {
        `fact_object` <- FactCheckFindingResponseAllOfFact$new()
        `fact_object`$fromJSON(jsonlite::toJSON(this_object$`fact`, auto_unbox = TRUE, digits = NA))
        self$`fact` <- `fact_object`
      }
      if (!is.null(this_object$`answers`)) {
        self$`answers` <- this_object$`answers`
      }
      if (!is.null(this_object$`share`)) {
        self$`share` <- this_object$`share`
      }
      if (!is.null(this_object$`models`)) {
        self$`models` <- ApiClient$new()$deserializeObj(this_object$`models`, "array[FactCheckFindingResponseAllOfModels]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`examples`)) {
        self$`examples` <- ApiClient$new()$deserializeObj(this_object$`examples`, "array[FactCheckFindingResponseAllOfExamples]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`pages_checked`)) {
        self$`pages_checked` <- this_object$`pages_checked`
      }
      if (!is.null(this_object$`pages`)) {
        self$`pages` <- ApiClient$new()$deserializeObj(this_object$`pages`, "array[FactCheckFindingResponseAllOfPages]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`granularity`)) {
        self$`granularity` <- this_object$`granularity`
      }
      if (!is.null(this_object$`series`)) {
        self$`series` <- ApiClient$new()$deserializeObj(this_object$`series`, "array[FactCheckSeriesPoint]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`fix_impact`)) {
        `fix_impact_object` <- FactCheckFindingResponseAllOfFixImpact$new()
        `fix_impact_object`$fromJSON(jsonlite::toJSON(this_object$`fix_impact`, auto_unbox = TRUE, digits = NA))
        self$`fix_impact` <- `fix_impact_object`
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
    #' @return FactCheckFindingResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`title` <- this_object$`title`
      self$`truth` <- this_object$`truth`
      if (!is.null(this_object$`topic`) && !(this_object$`topic` %in% c("pricing", "plans", "product", "policies", "support", "company", "coverage", "other"))) {
        stop(paste("Error! \"", this_object$`topic`, "\" cannot be assigned to `topic`. Must be \"pricing\", \"plans\", \"product\", \"policies\", \"support\", \"company\", \"coverage\", \"other\".", sep = ""))
      }
      self$`topic` <- this_object$`topic`
      if (!is.null(this_object$`severity`) && !(this_object$`severity` %in% c("high", "medium", "low"))) {
        stop(paste("Error! \"", this_object$`severity`, "\" cannot be assigned to `severity`. Must be \"high\", \"medium\", \"low\".", sep = ""))
      }
      self$`severity` <- this_object$`severity`
      if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("confirmed", "partly_true", "not_error"))) {
        stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"confirmed\", \"partly_true\", \"not_error\".", sep = ""))
      }
      self$`status` <- this_object$`status`
      self$`fixed_at` <- this_object$`fixed_at`
      self$`project_id` <- this_object$`project_id`
      self$`fact_sheet` <- FactCheckSheetRef$new()$fromJSON(jsonlite::toJSON(this_object$`fact_sheet`, auto_unbox = TRUE, digits = NA))
      self$`from` <- this_object$`from`
      self$`to` <- this_object$`to`
      self$`explanation` <- this_object$`explanation`
      self$`evidence_quote` <- this_object$`evidence_quote`
      self$`evidence_url` <- this_object$`evidence_url`
      self$`outdated` <- this_object$`outdated`
      self$`first_seen_at` <- this_object$`first_seen_at`
      self$`last_seen_at` <- this_object$`last_seen_at`
      self$`own_site` <- this_object$`own_site`
      self$`fact` <- FactCheckFindingResponseAllOfFact$new()$fromJSON(jsonlite::toJSON(this_object$`fact`, auto_unbox = TRUE, digits = NA))
      self$`answers` <- this_object$`answers`
      self$`share` <- this_object$`share`
      self$`models` <- ApiClient$new()$deserializeObj(this_object$`models`, "array[FactCheckFindingResponseAllOfModels]", loadNamespace("llmpulse"))
      self$`examples` <- ApiClient$new()$deserializeObj(this_object$`examples`, "array[FactCheckFindingResponseAllOfExamples]", loadNamespace("llmpulse"))
      self$`pages_checked` <- this_object$`pages_checked`
      self$`pages` <- ApiClient$new()$deserializeObj(this_object$`pages`, "array[FactCheckFindingResponseAllOfPages]", loadNamespace("llmpulse"))
      self$`granularity` <- this_object$`granularity`
      self$`series` <- ApiClient$new()$deserializeObj(this_object$`series`, "array[FactCheckSeriesPoint]", loadNamespace("llmpulse"))
      self$`fix_impact` <- FactCheckFindingResponseAllOfFixImpact$new()$fromJSON(jsonlite::toJSON(this_object$`fix_impact`, auto_unbox = TRUE, digits = NA))
      self$`app_url` <- this_object$`app_url`
      self$`request_id` <- this_object$`request_id`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `id`
      if (!is.null(input_json$`id`)) {
        if (!(is.numeric(input_json$`id`) && length(input_json$`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", input_json$`id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `id` is missing."))
      }
      # check the required field `title`
      if (!is.null(input_json$`title`)) {
        if (!(is.character(input_json$`title`) && length(input_json$`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", input_json$`title`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `title` is missing."))
      }
      # check the required field `topic`
      if (!is.null(input_json$`topic`)) {
        if (!(is.character(input_json$`topic`) && length(input_json$`topic`) == 1)) {
          stop(paste("Error! Invalid data for `topic`. Must be a string:", input_json$`topic`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `topic` is missing."))
      }
      # check the required field `severity`
      if (!is.null(input_json$`severity`)) {
        if (!(is.character(input_json$`severity`) && length(input_json$`severity`) == 1)) {
          stop(paste("Error! Invalid data for `severity`. Must be a string:", input_json$`severity`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `severity` is missing."))
      }
      # check the required field `status`
      if (!is.null(input_json$`status`)) {
        if (!(is.character(input_json$`status`) && length(input_json$`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", input_json$`status`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `status` is missing."))
      }
      # check the required field `project_id`
      if (!is.null(input_json$`project_id`)) {
        if (!(is.numeric(input_json$`project_id`) && length(input_json$`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", input_json$`project_id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `project_id` is missing."))
      }
      # check the required field `answers`
      if (!is.null(input_json$`answers`)) {
        if (!(is.numeric(input_json$`answers`) && length(input_json$`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", input_json$`answers`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `answers` is missing."))
      }
      # check the required field `share`
      if (!is.null(input_json$`share`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `share` is missing."))
      }
      # check the required field `models`
      if (!is.null(input_json$`models`)) {
        stopifnot(is.vector(input_json$`models`), length(input_json$`models`) != 0)
        tmp <- sapply(input_json$`models`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `models` is missing."))
      }
      # check the required field `examples`
      if (!is.null(input_json$`examples`)) {
        stopifnot(is.vector(input_json$`examples`), length(input_json$`examples`) != 0)
        tmp <- sapply(input_json$`examples`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `examples` is missing."))
      }
      # check the required field `pages`
      if (!is.null(input_json$`pages`)) {
        stopifnot(is.vector(input_json$`pages`), length(input_json$`pages`) != 0)
        tmp <- sapply(input_json$`pages`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `pages` is missing."))
      }
      # check the required field `series`
      if (!is.null(input_json$`series`)) {
        stopifnot(is.vector(input_json$`series`), length(input_json$`series`) != 0)
        tmp <- sapply(input_json$`series`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponse: the required field `series` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        return(FALSE)
      }

      # check if the required `title` is null
      if (is.null(self$`title`)) {
        return(FALSE)
      }

      # check if the required `topic` is null
      if (is.null(self$`topic`)) {
        return(FALSE)
      }

      # check if the required `severity` is null
      if (is.null(self$`severity`)) {
        return(FALSE)
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        return(FALSE)
      }

      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        return(FALSE)
      }

      # check if the required `answers` is null
      if (is.null(self$`answers`)) {
        return(FALSE)
      }

      # check if the required `share` is null
      if (is.null(self$`share`)) {
        return(FALSE)
      }

      # check if the required `models` is null
      if (is.null(self$`models`)) {
        return(FALSE)
      }

      # check if the required `examples` is null
      if (is.null(self$`examples`)) {
        return(FALSE)
      }

      # check if the required `pages` is null
      if (is.null(self$`pages`)) {
        return(FALSE)
      }

      # check if the required `series` is null
      if (is.null(self$`series`)) {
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
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
      }

      # check if the required `title` is null
      if (is.null(self$`title`)) {
        invalid_fields["title"] <- "Non-nullable required field `title` cannot be null."
      }

      # check if the required `topic` is null
      if (is.null(self$`topic`)) {
        invalid_fields["topic"] <- "Non-nullable required field `topic` cannot be null."
      }

      # check if the required `severity` is null
      if (is.null(self$`severity`)) {
        invalid_fields["severity"] <- "Non-nullable required field `severity` cannot be null."
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        invalid_fields["status"] <- "Non-nullable required field `status` cannot be null."
      }

      # check if the required `project_id` is null
      if (is.null(self$`project_id`)) {
        invalid_fields["project_id"] <- "Non-nullable required field `project_id` cannot be null."
      }

      # check if the required `answers` is null
      if (is.null(self$`answers`)) {
        invalid_fields["answers"] <- "Non-nullable required field `answers` cannot be null."
      }

      # check if the required `share` is null
      if (is.null(self$`share`)) {
        invalid_fields["share"] <- "Non-nullable required field `share` cannot be null."
      }

      # check if the required `models` is null
      if (is.null(self$`models`)) {
        invalid_fields["models"] <- "Non-nullable required field `models` cannot be null."
      }

      # check if the required `examples` is null
      if (is.null(self$`examples`)) {
        invalid_fields["examples"] <- "Non-nullable required field `examples` cannot be null."
      }

      # check if the required `pages` is null
      if (is.null(self$`pages`)) {
        invalid_fields["pages"] <- "Non-nullable required field `pages` cannot be null."
      }

      # check if the required `series` is null
      if (is.null(self$`series`)) {
        invalid_fields["series"] <- "Non-nullable required field `series` cannot be null."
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
# FactCheckFindingResponse$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponse$lock()

