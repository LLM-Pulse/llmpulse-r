#' Create a new FactCheckFindingsResponseDataInner
#'
#' @description
#' FactCheckFindingsResponseDataInner Class
#'
#' @docType class
#' @title FactCheckFindingsResponseDataInner
#' @description FactCheckFindingsResponseDataInner Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field title What the AI answers say character
#' @field truth What is true, from the brand's facts character [optional]
#' @field topic  character
#' @field severity  character
#' @field status  character
#' @field fixed_at When someone marked the source of the error fixed character [optional]
#' @field answers Answers in the window that repeat it integer
#' @field share Percentage of the answers checked in the window that repeat it, 0 to 100 numeric
#' @field last_seen_at The latest answer in the window that repeats it character [optional]
#' @field own_site A page of the brand's own site states it, so the fix is on that site character [optional]
#' @field fact_id The fact it contradicts (GET /fact_check/facts) integer [optional]
#' @field app_url The finding's page in the app character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingsResponseDataInner <- R6::R6Class(
  "FactCheckFindingsResponseDataInner",
  public = list(
    `id` = NULL,
    `title` = NULL,
    `truth` = NULL,
    `topic` = NULL,
    `severity` = NULL,
    `status` = NULL,
    `fixed_at` = NULL,
    `answers` = NULL,
    `share` = NULL,
    `last_seen_at` = NULL,
    `own_site` = NULL,
    `fact_id` = NULL,
    `app_url` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingsResponseDataInner class.
    #'
    #' @param id id
    #' @param title What the AI answers say
    #' @param topic topic
    #' @param severity severity
    #' @param status status
    #' @param answers Answers in the window that repeat it
    #' @param share Percentage of the answers checked in the window that repeat it, 0 to 100
    #' @param truth What is true, from the brand's facts
    #' @param fixed_at When someone marked the source of the error fixed
    #' @param last_seen_at The latest answer in the window that repeats it
    #' @param own_site A page of the brand's own site states it, so the fix is on that site
    #' @param fact_id The fact it contradicts (GET /fact_check/facts)
    #' @param app_url The finding's page in the app
    #' @param ... Other optional arguments.
    initialize = function(`id`, `title`, `topic`, `severity`, `status`, `answers`, `share`, `truth` = NULL, `fixed_at` = NULL, `last_seen_at` = NULL, `own_site` = NULL, `fact_id` = NULL, `app_url` = NULL, ...) {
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
      if (!missing(`answers`)) {
        if (!(is.numeric(`answers`) && length(`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", `answers`))
        }
        self$`answers` <- `answers`
      }
      if (!missing(`share`)) {
        self$`share` <- `share`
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
      if (!is.null(`fact_id`)) {
        if (!(is.numeric(`fact_id`) && length(`fact_id`) == 1)) {
          stop(paste("Error! Invalid data for `fact_id`. Must be an integer:", `fact_id`))
        }
        self$`fact_id` <- `fact_id`
      }
      if (!is.null(`app_url`)) {
        if (!(is.character(`app_url`) && length(`app_url`) == 1)) {
          stop(paste("Error! Invalid data for `app_url`. Must be a string:", `app_url`))
        }
        self$`app_url` <- `app_url`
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
    #' @return FactCheckFindingsResponseDataInner as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingsResponseDataInner (x) to a data frame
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
    #' Convert FactCheckFindingsResponseDataInner to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingsResponseDataInnerObject <- list()
      if (!is.null(self$`id`)) {
        FactCheckFindingsResponseDataInnerObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`title`)) {
        FactCheckFindingsResponseDataInnerObject[["title"]] <-
          self$`title`
      }
      if (!is.null(self$`truth`)) {
        FactCheckFindingsResponseDataInnerObject[["truth"]] <-
          self$`truth`
      }
      if (!is.null(self$`topic`)) {
        FactCheckFindingsResponseDataInnerObject[["topic"]] <-
          self$`topic`
      }
      if (!is.null(self$`severity`)) {
        FactCheckFindingsResponseDataInnerObject[["severity"]] <-
          self$`severity`
      }
      if (!is.null(self$`status`)) {
        FactCheckFindingsResponseDataInnerObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`fixed_at`)) {
        FactCheckFindingsResponseDataInnerObject[["fixed_at"]] <-
          self$`fixed_at`
      }
      if (!is.null(self$`answers`)) {
        FactCheckFindingsResponseDataInnerObject[["answers"]] <-
          self$`answers`
      }
      if (!is.null(self$`share`)) {
        FactCheckFindingsResponseDataInnerObject[["share"]] <-
          self$`share`
      }
      if (!is.null(self$`last_seen_at`)) {
        FactCheckFindingsResponseDataInnerObject[["last_seen_at"]] <-
          self$`last_seen_at`
      }
      if (!is.null(self$`own_site`)) {
        FactCheckFindingsResponseDataInnerObject[["own_site"]] <-
          self$`own_site`
      }
      if (!is.null(self$`fact_id`)) {
        FactCheckFindingsResponseDataInnerObject[["fact_id"]] <-
          self$`fact_id`
      }
      if (!is.null(self$`app_url`)) {
        FactCheckFindingsResponseDataInnerObject[["app_url"]] <-
          self$`app_url`
      }
      return(FactCheckFindingsResponseDataInnerObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingsResponseDataInner
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingsResponseDataInner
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
      if (!is.null(this_object$`answers`)) {
        self$`answers` <- this_object$`answers`
      }
      if (!is.null(this_object$`share`)) {
        self$`share` <- this_object$`share`
      }
      if (!is.null(this_object$`last_seen_at`)) {
        self$`last_seen_at` <- this_object$`last_seen_at`
      }
      if (!is.null(this_object$`own_site`)) {
        self$`own_site` <- this_object$`own_site`
      }
      if (!is.null(this_object$`fact_id`)) {
        self$`fact_id` <- this_object$`fact_id`
      }
      if (!is.null(this_object$`app_url`)) {
        self$`app_url` <- this_object$`app_url`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingsResponseDataInner in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingsResponseDataInner
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingsResponseDataInner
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
      self$`answers` <- this_object$`answers`
      self$`share` <- this_object$`share`
      self$`last_seen_at` <- this_object$`last_seen_at`
      self$`own_site` <- this_object$`own_site`
      self$`fact_id` <- this_object$`fact_id`
      self$`app_url` <- this_object$`app_url`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingsResponseDataInner and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `id` is missing."))
      }
      # check the required field `title`
      if (!is.null(input_json$`title`)) {
        if (!(is.character(input_json$`title`) && length(input_json$`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", input_json$`title`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `title` is missing."))
      }
      # check the required field `topic`
      if (!is.null(input_json$`topic`)) {
        if (!(is.character(input_json$`topic`) && length(input_json$`topic`) == 1)) {
          stop(paste("Error! Invalid data for `topic`. Must be a string:", input_json$`topic`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `topic` is missing."))
      }
      # check the required field `severity`
      if (!is.null(input_json$`severity`)) {
        if (!(is.character(input_json$`severity`) && length(input_json$`severity`) == 1)) {
          stop(paste("Error! Invalid data for `severity`. Must be a string:", input_json$`severity`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `severity` is missing."))
      }
      # check the required field `status`
      if (!is.null(input_json$`status`)) {
        if (!(is.character(input_json$`status`) && length(input_json$`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", input_json$`status`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `status` is missing."))
      }
      # check the required field `answers`
      if (!is.null(input_json$`answers`)) {
        if (!(is.numeric(input_json$`answers`) && length(input_json$`answers`) == 1)) {
          stop(paste("Error! Invalid data for `answers`. Must be an integer:", input_json$`answers`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `answers` is missing."))
      }
      # check the required field `share`
      if (!is.null(input_json$`share`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingsResponseDataInner: the required field `share` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingsResponseDataInner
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

      # check if the required `answers` is null
      if (is.null(self$`answers`)) {
        return(FALSE)
      }

      # check if the required `share` is null
      if (is.null(self$`share`)) {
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

      # check if the required `answers` is null
      if (is.null(self$`answers`)) {
        invalid_fields["answers"] <- "Non-nullable required field `answers` cannot be null."
      }

      # check if the required `share` is null
      if (is.null(self$`share`)) {
        invalid_fields["share"] <- "Non-nullable required field `share` cannot be null."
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
# FactCheckFindingsResponseDataInner$unlock()
#
## Below is an example to define the print function
# FactCheckFindingsResponseDataInner$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingsResponseDataInner$lock()

