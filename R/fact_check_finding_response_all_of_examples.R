#' Create a new FactCheckFindingResponseAllOfExamples
#'
#' @description
#' FactCheckFindingResponseAllOfExamples Class
#'
#' @docType class
#' @title FactCheckFindingResponseAllOfExamples
#' @description FactCheckFindingResponseAllOfExamples Class
#' @format An \code{R6Class} generator object
#' @field answer_id  integer [optional]
#' @field prompt_id  integer [optional]
#' @field prompt  character [optional]
#' @field model  character [optional]
#' @field executed_at  character [optional]
#' @field claim  character [optional]
#' @field quote The words of the answer character [optional]
#' @field app_url The answer in the app character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponseAllOfExamples <- R6::R6Class(
  "FactCheckFindingResponseAllOfExamples",
  public = list(
    `answer_id` = NULL,
    `prompt_id` = NULL,
    `prompt` = NULL,
    `model` = NULL,
    `executed_at` = NULL,
    `claim` = NULL,
    `quote` = NULL,
    `app_url` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponseAllOfExamples class.
    #'
    #' @param answer_id answer_id
    #' @param prompt_id prompt_id
    #' @param prompt prompt
    #' @param model model
    #' @param executed_at executed_at
    #' @param claim claim
    #' @param quote The words of the answer
    #' @param app_url The answer in the app
    #' @param ... Other optional arguments.
    initialize = function(`answer_id` = NULL, `prompt_id` = NULL, `prompt` = NULL, `model` = NULL, `executed_at` = NULL, `claim` = NULL, `quote` = NULL, `app_url` = NULL, ...) {
      if (!is.null(`answer_id`)) {
        if (!(is.numeric(`answer_id`) && length(`answer_id`) == 1)) {
          stop(paste("Error! Invalid data for `answer_id`. Must be an integer:", `answer_id`))
        }
        self$`answer_id` <- `answer_id`
      }
      if (!is.null(`prompt_id`)) {
        if (!(is.numeric(`prompt_id`) && length(`prompt_id`) == 1)) {
          stop(paste("Error! Invalid data for `prompt_id`. Must be an integer:", `prompt_id`))
        }
        self$`prompt_id` <- `prompt_id`
      }
      if (!is.null(`prompt`)) {
        if (!(is.character(`prompt`) && length(`prompt`) == 1)) {
          stop(paste("Error! Invalid data for `prompt`. Must be a string:", `prompt`))
        }
        self$`prompt` <- `prompt`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`executed_at`)) {
        if (!is.character(`executed_at`)) {
          stop(paste("Error! Invalid data for `executed_at`. Must be a string:", `executed_at`))
        }
        self$`executed_at` <- `executed_at`
      }
      if (!is.null(`claim`)) {
        if (!(is.character(`claim`) && length(`claim`) == 1)) {
          stop(paste("Error! Invalid data for `claim`. Must be a string:", `claim`))
        }
        self$`claim` <- `claim`
      }
      if (!is.null(`quote`)) {
        if (!(is.character(`quote`) && length(`quote`) == 1)) {
          stop(paste("Error! Invalid data for `quote`. Must be a string:", `quote`))
        }
        self$`quote` <- `quote`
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
    #' @return FactCheckFindingResponseAllOfExamples as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponseAllOfExamples (x) to a data frame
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
    #' Convert FactCheckFindingResponseAllOfExamples to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseAllOfExamplesObject <- list()
      if (!is.null(self$`answer_id`)) {
        FactCheckFindingResponseAllOfExamplesObject[["answer_id"]] <-
          self$`answer_id`
      }
      if (!is.null(self$`prompt_id`)) {
        FactCheckFindingResponseAllOfExamplesObject[["prompt_id"]] <-
          self$`prompt_id`
      }
      if (!is.null(self$`prompt`)) {
        FactCheckFindingResponseAllOfExamplesObject[["prompt"]] <-
          self$`prompt`
      }
      if (!is.null(self$`model`)) {
        FactCheckFindingResponseAllOfExamplesObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`executed_at`)) {
        FactCheckFindingResponseAllOfExamplesObject[["executed_at"]] <-
          self$`executed_at`
      }
      if (!is.null(self$`claim`)) {
        FactCheckFindingResponseAllOfExamplesObject[["claim"]] <-
          self$`claim`
      }
      if (!is.null(self$`quote`)) {
        FactCheckFindingResponseAllOfExamplesObject[["quote"]] <-
          self$`quote`
      }
      if (!is.null(self$`app_url`)) {
        FactCheckFindingResponseAllOfExamplesObject[["app_url"]] <-
          self$`app_url`
      }
      return(FactCheckFindingResponseAllOfExamplesObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfExamples
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfExamples
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`answer_id`)) {
        self$`answer_id` <- this_object$`answer_id`
      }
      if (!is.null(this_object$`prompt_id`)) {
        self$`prompt_id` <- this_object$`prompt_id`
      }
      if (!is.null(this_object$`prompt`)) {
        self$`prompt` <- this_object$`prompt`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`executed_at`)) {
        self$`executed_at` <- this_object$`executed_at`
      }
      if (!is.null(this_object$`claim`)) {
        self$`claim` <- this_object$`claim`
      }
      if (!is.null(this_object$`quote`)) {
        self$`quote` <- this_object$`quote`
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
    #' @return FactCheckFindingResponseAllOfExamples in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfExamples
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfExamples
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`answer_id` <- this_object$`answer_id`
      self$`prompt_id` <- this_object$`prompt_id`
      self$`prompt` <- this_object$`prompt`
      self$`model` <- this_object$`model`
      self$`executed_at` <- this_object$`executed_at`
      self$`claim` <- this_object$`claim`
      self$`quote` <- this_object$`quote`
      self$`app_url` <- this_object$`app_url`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponseAllOfExamples and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponseAllOfExamples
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
# FactCheckFindingResponseAllOfExamples$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponseAllOfExamples$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponseAllOfExamples$lock()

