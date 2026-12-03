#' Create a new LocationMetricsItem
#'
#' @description
#' LocationMetricsItem Class
#'
#' @docType class
#' @title LocationMetricsItem
#' @description LocationMetricsItem Class
#' @format An \code{R6Class} generator object
#' @field location  \link{LocationMetricsLocation} [optional]
#' @field answers  integer [optional]
#' @field mentions  integer [optional]
#' @field mention_rate  numeric [optional]
#' @field country_baseline_mention_rate  numeric [optional]
#' @field delta_vs_country_pp  numeric [optional]
#' @field ai_visibility_score  numeric [optional]
#' @field avg_position  numeric [optional]
#' @field leader  \link{LocationMetricsLeader} [optional]
#' @field models_asked  list(character) [optional]
#' @field models_enabled_count  integer [optional]
#' @field by_model  list(\link{LocationMetricsByModel}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationMetricsItem <- R6::R6Class(
  "LocationMetricsItem",
  public = list(
    `location` = NULL,
    `answers` = NULL,
    `mentions` = NULL,
    `mention_rate` = NULL,
    `country_baseline_mention_rate` = NULL,
    `delta_vs_country_pp` = NULL,
    `ai_visibility_score` = NULL,
    `avg_position` = NULL,
    `leader` = NULL,
    `models_asked` = NULL,
    `models_enabled_count` = NULL,
    `by_model` = NULL,

    #' @description
    #' Initialize a new LocationMetricsItem class.
    #'
    #' @param location location
    #' @param answers answers
    #' @param mentions mentions
    #' @param mention_rate mention_rate
    #' @param country_baseline_mention_rate country_baseline_mention_rate
    #' @param delta_vs_country_pp delta_vs_country_pp
    #' @param ai_visibility_score ai_visibility_score
    #' @param avg_position avg_position
    #' @param leader leader
    #' @param models_asked models_asked
    #' @param models_enabled_count models_enabled_count
    #' @param by_model by_model
    #' @param ... Other optional arguments.
    initialize = function(`location` = NULL, `answers` = NULL, `mentions` = NULL, `mention_rate` = NULL, `country_baseline_mention_rate` = NULL, `delta_vs_country_pp` = NULL, `ai_visibility_score` = NULL, `avg_position` = NULL, `leader` = NULL, `models_asked` = NULL, `models_enabled_count` = NULL, `by_model` = NULL, ...) {
      if (!is.null(`location`)) {
        stopifnot(R6::is.R6(`location`))
        self$`location` <- `location`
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
      if (!is.null(`country_baseline_mention_rate`)) {
        self$`country_baseline_mention_rate` <- `country_baseline_mention_rate`
      }
      if (!is.null(`delta_vs_country_pp`)) {
        self$`delta_vs_country_pp` <- `delta_vs_country_pp`
      }
      if (!is.null(`ai_visibility_score`)) {
        self$`ai_visibility_score` <- `ai_visibility_score`
      }
      if (!is.null(`avg_position`)) {
        self$`avg_position` <- `avg_position`
      }
      if (!is.null(`leader`)) {
        stopifnot(R6::is.R6(`leader`))
        self$`leader` <- `leader`
      }
      if (!is.null(`models_asked`)) {
        stopifnot(is.vector(`models_asked`), length(`models_asked`) != 0)
        sapply(`models_asked`, function(x) stopifnot(is.character(x)))
        self$`models_asked` <- `models_asked`
      }
      if (!is.null(`models_enabled_count`)) {
        if (!(is.numeric(`models_enabled_count`) && length(`models_enabled_count`) == 1)) {
          stop(paste("Error! Invalid data for `models_enabled_count`. Must be an integer:", `models_enabled_count`))
        }
        self$`models_enabled_count` <- `models_enabled_count`
      }
      if (!is.null(`by_model`)) {
        stopifnot(is.vector(`by_model`), length(`by_model`) != 0)
        sapply(`by_model`, function(x) stopifnot(R6::is.R6(x)))
        self$`by_model` <- `by_model`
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
    #' @return LocationMetricsItem as a base R list.
    #' @examples
    #' # convert array of LocationMetricsItem (x) to a data frame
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
    #' Convert LocationMetricsItem to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationMetricsItemObject <- list()
      if (!is.null(self$`location`)) {
        LocationMetricsItemObject[["location"]] <-
          self$extractSimpleType(self$`location`)
      }
      if (!is.null(self$`answers`)) {
        LocationMetricsItemObject[["answers"]] <-
          self$`answers`
      }
      if (!is.null(self$`mentions`)) {
        LocationMetricsItemObject[["mentions"]] <-
          self$`mentions`
      }
      if (!is.null(self$`mention_rate`)) {
        LocationMetricsItemObject[["mention_rate"]] <-
          self$`mention_rate`
      }
      if (!is.null(self$`country_baseline_mention_rate`)) {
        LocationMetricsItemObject[["country_baseline_mention_rate"]] <-
          self$`country_baseline_mention_rate`
      }
      if (!is.null(self$`delta_vs_country_pp`)) {
        LocationMetricsItemObject[["delta_vs_country_pp"]] <-
          self$`delta_vs_country_pp`
      }
      if (!is.null(self$`ai_visibility_score`)) {
        LocationMetricsItemObject[["ai_visibility_score"]] <-
          self$`ai_visibility_score`
      }
      if (!is.null(self$`avg_position`)) {
        LocationMetricsItemObject[["avg_position"]] <-
          self$`avg_position`
      }
      if (!is.null(self$`leader`)) {
        LocationMetricsItemObject[["leader"]] <-
          self$extractSimpleType(self$`leader`)
      }
      if (!is.null(self$`models_asked`)) {
        LocationMetricsItemObject[["models_asked"]] <-
          self$`models_asked`
      }
      if (!is.null(self$`models_enabled_count`)) {
        LocationMetricsItemObject[["models_enabled_count"]] <-
          self$`models_enabled_count`
      }
      if (!is.null(self$`by_model`)) {
        LocationMetricsItemObject[["by_model"]] <-
          self$extractSimpleType(self$`by_model`)
      }
      return(LocationMetricsItemObject)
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
    #' Deserialize JSON string into an instance of LocationMetricsItem
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsItem
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`location`)) {
        `location_object` <- LocationMetricsLocation$new()
        `location_object`$fromJSON(jsonlite::toJSON(this_object$`location`, auto_unbox = TRUE, digits = NA))
        self$`location` <- `location_object`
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
      if (!is.null(this_object$`country_baseline_mention_rate`)) {
        self$`country_baseline_mention_rate` <- this_object$`country_baseline_mention_rate`
      }
      if (!is.null(this_object$`delta_vs_country_pp`)) {
        self$`delta_vs_country_pp` <- this_object$`delta_vs_country_pp`
      }
      if (!is.null(this_object$`ai_visibility_score`)) {
        self$`ai_visibility_score` <- this_object$`ai_visibility_score`
      }
      if (!is.null(this_object$`avg_position`)) {
        self$`avg_position` <- this_object$`avg_position`
      }
      if (!is.null(this_object$`leader`)) {
        `leader_object` <- LocationMetricsLeader$new()
        `leader_object`$fromJSON(jsonlite::toJSON(this_object$`leader`, auto_unbox = TRUE, digits = NA))
        self$`leader` <- `leader_object`
      }
      if (!is.null(this_object$`models_asked`)) {
        self$`models_asked` <- ApiClient$new()$deserializeObj(this_object$`models_asked`, "array[character]", loadNamespace("llmpulse"))
      }
      if (!is.null(this_object$`models_enabled_count`)) {
        self$`models_enabled_count` <- this_object$`models_enabled_count`
      }
      if (!is.null(this_object$`by_model`)) {
        self$`by_model` <- ApiClient$new()$deserializeObj(this_object$`by_model`, "array[LocationMetricsByModel]", loadNamespace("llmpulse"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LocationMetricsItem in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationMetricsItem
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationMetricsItem
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`location` <- LocationMetricsLocation$new()$fromJSON(jsonlite::toJSON(this_object$`location`, auto_unbox = TRUE, digits = NA))
      self$`answers` <- this_object$`answers`
      self$`mentions` <- this_object$`mentions`
      self$`mention_rate` <- this_object$`mention_rate`
      self$`country_baseline_mention_rate` <- this_object$`country_baseline_mention_rate`
      self$`delta_vs_country_pp` <- this_object$`delta_vs_country_pp`
      self$`ai_visibility_score` <- this_object$`ai_visibility_score`
      self$`avg_position` <- this_object$`avg_position`
      self$`leader` <- LocationMetricsLeader$new()$fromJSON(jsonlite::toJSON(this_object$`leader`, auto_unbox = TRUE, digits = NA))
      self$`models_asked` <- ApiClient$new()$deserializeObj(this_object$`models_asked`, "array[character]", loadNamespace("llmpulse"))
      self$`models_enabled_count` <- this_object$`models_enabled_count`
      self$`by_model` <- ApiClient$new()$deserializeObj(this_object$`by_model`, "array[LocationMetricsByModel]", loadNamespace("llmpulse"))
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationMetricsItem and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationMetricsItem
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
# LocationMetricsItem$unlock()
#
## Below is an example to define the print function
# LocationMetricsItem$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationMetricsItem$lock()

