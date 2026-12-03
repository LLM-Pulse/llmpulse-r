#' Create a new FactCheckFindingResponseAllOfFact
#'
#' @description
#' The fact it contradicts; null when the finding has none
#'
#' @docType class
#' @title FactCheckFindingResponseAllOfFact
#' @description FactCheckFindingResponseAllOfFact Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field statement  character
#' @field topic  character
#' @field status active (in use), conflict (waiting for the team to pick a side), off (turned off by the team); a finding's fact may also be superseded or rejected character
#' @field period The period a fact sheet's figure covers; null for a fact that is simply true now and for every fact read from the website character [optional]
#' @field origin site or verification: read from the brand's website; customer_choice, customer_edit, manual: set by the brand's team character
#' @field team Set by the brand's team rather than read from the site character
#' @field source_url  character [optional]
#' @field observed_on When the site was read for it character [optional]
#' @field original_statement The site's wording, when the team reworded the fact character [optional]
#' @field conflict_key Groups a conflict's options (the team's fact and what the site says against it) character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponseAllOfFact <- R6::R6Class(
  "FactCheckFindingResponseAllOfFact",
  public = list(
    `id` = NULL,
    `statement` = NULL,
    `topic` = NULL,
    `status` = NULL,
    `period` = NULL,
    `origin` = NULL,
    `team` = NULL,
    `source_url` = NULL,
    `observed_on` = NULL,
    `original_statement` = NULL,
    `conflict_key` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponseAllOfFact class.
    #'
    #' @param id id
    #' @param statement statement
    #' @param topic topic
    #' @param status active (in use), conflict (waiting for the team to pick a side), off (turned off by the team); a finding's fact may also be superseded or rejected
    #' @param origin site or verification: read from the brand's website; customer_choice, customer_edit, manual: set by the brand's team
    #' @param team Set by the brand's team rather than read from the site
    #' @param period The period a fact sheet's figure covers; null for a fact that is simply true now and for every fact read from the website
    #' @param source_url source_url
    #' @param observed_on When the site was read for it
    #' @param original_statement The site's wording, when the team reworded the fact
    #' @param conflict_key Groups a conflict's options (the team's fact and what the site says against it)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `statement`, `topic`, `status`, `origin`, `team`, `period` = NULL, `source_url` = NULL, `observed_on` = NULL, `original_statement` = NULL, `conflict_key` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`statement`)) {
        if (!(is.character(`statement`) && length(`statement`) == 1)) {
          stop(paste("Error! Invalid data for `statement`. Must be a string:", `statement`))
        }
        self$`statement` <- `statement`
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
      if (!missing(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!missing(`origin`)) {
        if (!(`origin` %in% c("site", "verification", "customer_choice", "customer_edit", "manual"))) {
          stop(paste("Error! \"", `origin`, "\" cannot be assigned to `origin`. Must be \"site\", \"verification\", \"customer_choice\", \"customer_edit\", \"manual\".", sep = ""))
        }
        if (!(is.character(`origin`) && length(`origin`) == 1)) {
          stop(paste("Error! Invalid data for `origin`. Must be a string:", `origin`))
        }
        self$`origin` <- `origin`
      }
      if (!missing(`team`)) {
        if (!(is.logical(`team`) && length(`team`) == 1)) {
          stop(paste("Error! Invalid data for `team`. Must be a boolean:", `team`))
        }
        self$`team` <- `team`
      }
      if (!is.null(`period`)) {
        if (!(is.character(`period`) && length(`period`) == 1)) {
          stop(paste("Error! Invalid data for `period`. Must be a string:", `period`))
        }
        self$`period` <- `period`
      }
      if (!is.null(`source_url`)) {
        if (!(is.character(`source_url`) && length(`source_url`) == 1)) {
          stop(paste("Error! Invalid data for `source_url`. Must be a string:", `source_url`))
        }
        self$`source_url` <- `source_url`
      }
      if (!is.null(`observed_on`)) {
        if (!is.character(`observed_on`)) {
          stop(paste("Error! Invalid data for `observed_on`. Must be a string:", `observed_on`))
        }
        self$`observed_on` <- `observed_on`
      }
      if (!is.null(`original_statement`)) {
        if (!(is.character(`original_statement`) && length(`original_statement`) == 1)) {
          stop(paste("Error! Invalid data for `original_statement`. Must be a string:", `original_statement`))
        }
        self$`original_statement` <- `original_statement`
      }
      if (!is.null(`conflict_key`)) {
        if (!(is.character(`conflict_key`) && length(`conflict_key`) == 1)) {
          stop(paste("Error! Invalid data for `conflict_key`. Must be a string:", `conflict_key`))
        }
        self$`conflict_key` <- `conflict_key`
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
    #' @return FactCheckFindingResponseAllOfFact as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponseAllOfFact (x) to a data frame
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
    #' Convert FactCheckFindingResponseAllOfFact to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseAllOfFactObject <- list()
      if (!is.null(self$`id`)) {
        FactCheckFindingResponseAllOfFactObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`statement`)) {
        FactCheckFindingResponseAllOfFactObject[["statement"]] <-
          self$`statement`
      }
      if (!is.null(self$`topic`)) {
        FactCheckFindingResponseAllOfFactObject[["topic"]] <-
          self$`topic`
      }
      if (!is.null(self$`status`)) {
        FactCheckFindingResponseAllOfFactObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`period`)) {
        FactCheckFindingResponseAllOfFactObject[["period"]] <-
          self$`period`
      }
      if (!is.null(self$`origin`)) {
        FactCheckFindingResponseAllOfFactObject[["origin"]] <-
          self$`origin`
      }
      if (!is.null(self$`team`)) {
        FactCheckFindingResponseAllOfFactObject[["team"]] <-
          self$`team`
      }
      if (!is.null(self$`source_url`)) {
        FactCheckFindingResponseAllOfFactObject[["source_url"]] <-
          self$`source_url`
      }
      if (!is.null(self$`observed_on`)) {
        FactCheckFindingResponseAllOfFactObject[["observed_on"]] <-
          self$`observed_on`
      }
      if (!is.null(self$`original_statement`)) {
        FactCheckFindingResponseAllOfFactObject[["original_statement"]] <-
          self$`original_statement`
      }
      if (!is.null(self$`conflict_key`)) {
        FactCheckFindingResponseAllOfFactObject[["conflict_key"]] <-
          self$`conflict_key`
      }
      return(FactCheckFindingResponseAllOfFactObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfFact
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfFact
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`statement`)) {
        self$`statement` <- this_object$`statement`
      }
      if (!is.null(this_object$`topic`)) {
        if (!is.null(this_object$`topic`) && !(this_object$`topic` %in% c("pricing", "plans", "product", "policies", "support", "company", "coverage", "other"))) {
          stop(paste("Error! \"", this_object$`topic`, "\" cannot be assigned to `topic`. Must be \"pricing\", \"plans\", \"product\", \"policies\", \"support\", \"company\", \"coverage\", \"other\".", sep = ""))
        }
        self$`topic` <- this_object$`topic`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`period`)) {
        self$`period` <- this_object$`period`
      }
      if (!is.null(this_object$`origin`)) {
        if (!is.null(this_object$`origin`) && !(this_object$`origin` %in% c("site", "verification", "customer_choice", "customer_edit", "manual"))) {
          stop(paste("Error! \"", this_object$`origin`, "\" cannot be assigned to `origin`. Must be \"site\", \"verification\", \"customer_choice\", \"customer_edit\", \"manual\".", sep = ""))
        }
        self$`origin` <- this_object$`origin`
      }
      if (!is.null(this_object$`team`)) {
        self$`team` <- this_object$`team`
      }
      if (!is.null(this_object$`source_url`)) {
        self$`source_url` <- this_object$`source_url`
      }
      if (!is.null(this_object$`observed_on`)) {
        self$`observed_on` <- this_object$`observed_on`
      }
      if (!is.null(this_object$`original_statement`)) {
        self$`original_statement` <- this_object$`original_statement`
      }
      if (!is.null(this_object$`conflict_key`)) {
        self$`conflict_key` <- this_object$`conflict_key`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingResponseAllOfFact in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfFact
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfFact
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`statement` <- this_object$`statement`
      if (!is.null(this_object$`topic`) && !(this_object$`topic` %in% c("pricing", "plans", "product", "policies", "support", "company", "coverage", "other"))) {
        stop(paste("Error! \"", this_object$`topic`, "\" cannot be assigned to `topic`. Must be \"pricing\", \"plans\", \"product\", \"policies\", \"support\", \"company\", \"coverage\", \"other\".", sep = ""))
      }
      self$`topic` <- this_object$`topic`
      self$`status` <- this_object$`status`
      self$`period` <- this_object$`period`
      if (!is.null(this_object$`origin`) && !(this_object$`origin` %in% c("site", "verification", "customer_choice", "customer_edit", "manual"))) {
        stop(paste("Error! \"", this_object$`origin`, "\" cannot be assigned to `origin`. Must be \"site\", \"verification\", \"customer_choice\", \"customer_edit\", \"manual\".", sep = ""))
      }
      self$`origin` <- this_object$`origin`
      self$`team` <- this_object$`team`
      self$`source_url` <- this_object$`source_url`
      self$`observed_on` <- this_object$`observed_on`
      self$`original_statement` <- this_object$`original_statement`
      self$`conflict_key` <- this_object$`conflict_key`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponseAllOfFact and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `id` is missing."))
      }
      # check the required field `statement`
      if (!is.null(input_json$`statement`)) {
        if (!(is.character(input_json$`statement`) && length(input_json$`statement`) == 1)) {
          stop(paste("Error! Invalid data for `statement`. Must be a string:", input_json$`statement`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `statement` is missing."))
      }
      # check the required field `topic`
      if (!is.null(input_json$`topic`)) {
        if (!(is.character(input_json$`topic`) && length(input_json$`topic`) == 1)) {
          stop(paste("Error! Invalid data for `topic`. Must be a string:", input_json$`topic`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `topic` is missing."))
      }
      # check the required field `status`
      if (!is.null(input_json$`status`)) {
        if (!(is.character(input_json$`status`) && length(input_json$`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", input_json$`status`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `status` is missing."))
      }
      # check the required field `origin`
      if (!is.null(input_json$`origin`)) {
        if (!(is.character(input_json$`origin`) && length(input_json$`origin`) == 1)) {
          stop(paste("Error! Invalid data for `origin`. Must be a string:", input_json$`origin`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `origin` is missing."))
      }
      # check the required field `team`
      if (!is.null(input_json$`team`)) {
        if (!(is.logical(input_json$`team`) && length(input_json$`team`) == 1)) {
          stop(paste("Error! Invalid data for `team`. Must be a boolean:", input_json$`team`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FactCheckFindingResponseAllOfFact: the required field `team` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponseAllOfFact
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

      # check if the required `statement` is null
      if (is.null(self$`statement`)) {
        return(FALSE)
      }

      # check if the required `topic` is null
      if (is.null(self$`topic`)) {
        return(FALSE)
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        return(FALSE)
      }

      # check if the required `origin` is null
      if (is.null(self$`origin`)) {
        return(FALSE)
      }

      # check if the required `team` is null
      if (is.null(self$`team`)) {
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

      # check if the required `statement` is null
      if (is.null(self$`statement`)) {
        invalid_fields["statement"] <- "Non-nullable required field `statement` cannot be null."
      }

      # check if the required `topic` is null
      if (is.null(self$`topic`)) {
        invalid_fields["topic"] <- "Non-nullable required field `topic` cannot be null."
      }

      # check if the required `status` is null
      if (is.null(self$`status`)) {
        invalid_fields["status"] <- "Non-nullable required field `status` cannot be null."
      }

      # check if the required `origin` is null
      if (is.null(self$`origin`)) {
        invalid_fields["origin"] <- "Non-nullable required field `origin` cannot be null."
      }

      # check if the required `team` is null
      if (is.null(self$`team`)) {
        invalid_fields["team"] <- "Non-nullable required field `team` cannot be null."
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
# FactCheckFindingResponseAllOfFact$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponseAllOfFact$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponseAllOfFact$lock()

