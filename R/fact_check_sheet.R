#' Create a new FactCheckSheet
#'
#' @description
#' FactCheckSheet Class
#'
#' @docType class
#' @title FactCheckSheet
#' @description FactCheckSheet Class
#' @format An \code{R6Class} generator object
#' @field id Pass it as fact_sheet_id to the other Fact Check endpoints integer
#' @field name  character
#' @field period The period its facts cover, such as 9M 2026; null when its facts are simply true now character [optional]
#' @field status draft: checks nothing yet; active: checks answers; archived: replaced, ended or stopped, keeps its results character
#' @field checks_from It checks answers from this day character
#' @field checks_until The last day it checks answers, or null to check until another fact sheet replaces it character [optional]
#' @field collection  \link{FactCheckSheetCollection} [optional]
#' @field facts Accepted facts it checks answers against integer
#' @field answers_checked Answers it checked to date integer
#' @field errors Its confirmed errors integer
#' @field created_at  character [optional]
#' @field app_url The fact sheet's results in the app character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckSheet <- R6::R6Class(
  "FactCheckSheet",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `period` = NULL,
    `status` = NULL,
    `checks_from` = NULL,
    `checks_until` = NULL,
    `collection` = NULL,
    `facts` = NULL,
    `answers_checked` = NULL,
    `errors` = NULL,
    `created_at` = NULL,
    `app_url` = NULL,

    #' @description
    #' Initialize a new FactCheckSheet class.
    #'
    #' @param id Pass it as fact_sheet_id to the other Fact Check endpoints
    #' @param name name
    #' @param status draft: checks nothing yet; active: checks answers; archived: replaced, ended or stopped, keeps its results
    #' @param checks_from It checks answers from this day
    #' @param facts Accepted facts it checks answers against
    #' @param answers_checked Answers it checked to date
    #' @param errors Its confirmed errors
    #' @param period The period its facts cover, such as 9M 2026; null when its facts are simply true now
    #' @param checks_until The last day it checks answers, or null to check until another fact sheet replaces it
    #' @param collection collection
    #' @param created_at created_at
    #' @param app_url The fact sheet's results in the app
    #' @param ... Other optional arguments.
    initialize = function(`id`, `name`, `status`, `checks_from`, `facts`, `answers_checked`, `errors`, `period` = NULL, `checks_until` = NULL, `collection` = NULL, `created_at` = NULL, `app_url` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!missing(`status`)) {
        if (!(`status` %in% c("draft", "active", "archived"))) {
          stop(paste("Error! \"", `status`, "\" cannot be assigned to `status`. Must be \"draft\", \"active\", \"archived\".", sep = ""))
        }
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!missing(`checks_from`)) {
        if (!(is.character(`checks_from`) && length(`checks_from`) == 1)) {
          stop(paste("Error! Invalid data for `checks_from`. Must be a string:", `checks_from`))
        }
        self$`checks_from` <- `checks_from`
      }
      if (!missing(`facts`)) {
        if (!(is.numeric(`facts`) && length(`facts`) == 1)) {
          stop(paste("Error! Invalid data for `facts`. Must be an integer:", `facts`))
        }
        self$`facts` <- `facts`
      }
      if (!missing(`answers_checked`)) {
        if (!(is.numeric(`answers_checked`) && length(`answers_checked`) == 1)) {
          stop(paste("Error! Invalid data for `answers_checked`. Must be an integer:", `answers_checked`))
        }
        self$`answers_checked` <- `answers_checked`
      }
      if (!missing(`errors`)) {
        if (!(is.numeric(`errors`) && length(`errors`) == 1)) {
          stop(paste("Error! Invalid data for `errors`. Must be an integer:", `errors`))
        }
        self$`errors` <- `errors`
      }
      if (!is.null(`period`)) {
        if (!(is.character(`period`) && length(`period`) == 1)) {
          stop(paste("Error! Invalid data for `period`. Must be a string:", `period`))
        }
        self$`period` <- `period`
      }
      if (!is.null(`checks_until`)) {
        if (!is.character(`checks_until`)) {
          stop(paste("Error! Invalid data for `checks_until`. Must be a string:", `checks_until`))
        }
        self$`checks_until` <- `checks_until`
      }
      if (!is.null(`collection`)) {
        stopifnot(R6::is.R6(`collection`))
        self$`collection` <- `collection`
      }
      if (!is.null(`created_at`)) {
        if (!is.character(`created_at`)) {
          stop(paste("Error! Invalid data for `created_at`. Must be a string:", `created_at`))
        }
        self$`created_at` <- `created_at`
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
    #' @return FactCheckSheet as a base R list.
    #' @examples
    #' # convert array of FactCheckSheet (x) to a data frame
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
    #' Convert FactCheckSheet to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckSheetObject <- list()
      if (!is.null(self$`id`)) {
        FactCheckSheetObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        FactCheckSheetObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`period`)) {
        FactCheckSheetObject[["period"]] <-
          self$`period`
      }
      if (!is.null(self$`status`)) {
        FactCheckSheetObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`checks_from`)) {
        FactCheckSheetObject[["checks_from"]] <-
          self$`checks_from`
      }
      if (!is.null(self$`checks_until`)) {
        FactCheckSheetObject[["checks_until"]] <-
          self$`checks_until`
      }
      if (!is.null(self$`collection`)) {
        FactCheckSheetObject[["collection"]] <-
          self$extractSimpleType(self$`collection`)
      }
      if (!is.null(self$`facts`)) {
        FactCheckSheetObject[["facts"]] <-
          self$`facts`
      }
      if (!is.null(self$`answers_checked`)) {
        FactCheckSheetObject[["answers_checked"]] <-
          self$`answers_checked`
      }
      if (!is.null(self$`errors`)) {
        FactCheckSheetObject[["errors"]] <-
          self$`errors`
      }
      if (!is.null(self$`created_at`)) {
        FactCheckSheetObject[["created_at"]] <-
          self$`created_at`
      }
      if (!is.null(self$`app_url`)) {
        FactCheckSheetObject[["app_url"]] <-
          self$`app_url`
      }
      return(FactCheckSheetObject)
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
    #' Deserialize JSON string into an instance of FactCheckSheet
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSheet
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`period`)) {
        self$`period` <- this_object$`period`
      }
      if (!is.null(this_object$`status`)) {
        if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("draft", "active", "archived"))) {
          stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"draft\", \"active\", \"archived\".", sep = ""))
        }
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`checks_from`)) {
        self$`checks_from` <- this_object$`checks_from`
      }
      if (!is.null(this_object$`checks_until`)) {
        self$`checks_until` <- this_object$`checks_until`
      }
      if (!is.null(this_object$`collection`)) {
        `collection_object` <- FactCheckSheetCollection$new()
        `collection_object`$fromJSON(jsonlite::toJSON(this_object$`collection`, auto_unbox = TRUE, digits = NA))
        self$`collection` <- `collection_object`
      }
      if (!is.null(this_object$`facts`)) {
        self$`facts` <- this_object$`facts`
      }
      if (!is.null(this_object$`answers_checked`)) {
        self$`answers_checked` <- this_object$`answers_checked`
      }
      if (!is.null(this_object$`errors`)) {
        self$`errors` <- this_object$`errors`
      }
      if (!is.null(this_object$`created_at`)) {
        self$`created_at` <- this_object$`created_at`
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
    #' @return FactCheckSheet in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckSheet
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckSheet
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`period` <- this_object$`period`
      if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("draft", "active", "archived"))) {
        stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"draft\", \"active\", \"archived\".", sep = ""))
      }
      self$`status` <- this_object$`status`
      self$`checks_from` <- this_object$`checks_from`
      self$`checks_until` <- this_object$`checks_until`
      self$`collection` <- FactCheckSheetCollection$new()$fromJSON(jsonlite::toJSON(this_object$`collection`, auto_unbox = TRUE, digits = NA))
      self$`facts` <- this_object$`facts`
      self$`answers_checked` <- this_object$`answers_checked`
      self$`errors` <- this_object$`errors`
      self$`created_at` <- this_object$`created_at`
      self$`app_url` <- this_object$`app_url`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckSheet and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `id` is missing."))
      }
      # check the required field `name`
      if (!is.null(input_json$`name`)) {
        if (!(is.character(input_json$`name`) && length(input_json$`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", input_json$`name`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `name` is missing."))
      }
      # check the required field `status`
      if (!is.null(input_json$`status`)) {
        if (!(is.character(input_json$`status`) && length(input_json$`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", input_json$`status`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `status` is missing."))
      }
      # check the required field `checks_from`
      if (!is.null(input_json$`checks_from`)) {
        if (!(is.character(input_json$`checks_from`) && length(input_json$`checks_from`) == 1)) {
          stop(paste("Error! Invalid data for `checks_from`. Must be a string:", input_json$`checks_from`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `checks_from` is missing."))
      }
      # check the required field `facts`
      if (!is.null(input_json$`facts`)) {
        if (!(is.numeric(input_json$`facts`) && length(input_json$`facts`) == 1)) {
          stop(paste("Error! Invalid data for `facts`. Must be an integer:", input_json$`facts`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `facts` is missing."))
      }
      # check the required field `answers_checked`
      if (!is.null(input_json$`answers_checked`)) {
        if (!(is.numeric(input_json$`answers_checked`) && length(input_json$`answers_checked`) == 1)) {
          stop(paste("Error! Invalid data for `answers_checked`. Must be an integer:", input_json$`answers_checked`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `answers_checked` is missing."))
      }
      # check the required field `errors`
      if (!is.null(input_json$`errors`)) {
        if (!(is.numeric(input_json$`errors`) && length(input_json$`errors`) == 1)) {
          stop(paste("Error! Invalid data for `errors`. Must be an integer:", input_json$`errors`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckSheet: the required field `errors` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckSheet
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

      # check if the required `name` is null
      if (is.null(self$`name`)) {
        return(FALSE)
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        return(FALSE)
      }

      # check if the required `checks_from` is null
      if (is.null(self$`checks_from`)) {
        return(FALSE)
      }

      # check if the required `facts` is null
      if (is.null(self$`facts`)) {
        return(FALSE)
      }

      # check if the required `answers_checked` is null
      if (is.null(self$`answers_checked`)) {
        return(FALSE)
      }

      # check if the required `errors` is null
      if (is.null(self$`errors`)) {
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

      # check if the required `name` is null
      if (is.null(self$`name`)) {
        invalid_fields["name"] <- "Non-nullable required field `name` cannot be null."
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        invalid_fields["status"] <- "Non-nullable required field `status` cannot be null."
      }

      # check if the required `checks_from` is null
      if (is.null(self$`checks_from`)) {
        invalid_fields["checks_from"] <- "Non-nullable required field `checks_from` cannot be null."
      }

      # check if the required `facts` is null
      if (is.null(self$`facts`)) {
        invalid_fields["facts"] <- "Non-nullable required field `facts` cannot be null."
      }

      # check if the required `answers_checked` is null
      if (is.null(self$`answers_checked`)) {
        invalid_fields["answers_checked"] <- "Non-nullable required field `answers_checked` cannot be null."
      }

      # check if the required `errors` is null
      if (is.null(self$`errors`)) {
        invalid_fields["errors"] <- "Non-nullable required field `errors` cannot be null."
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
# FactCheckSheet$unlock()
#
## Below is an example to define the print function
# FactCheckSheet$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckSheet$lock()

