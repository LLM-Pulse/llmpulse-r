#' Create a new FactCheckFindingResponseAllOfPages
#'
#' @description
#' FactCheckFindingResponseAllOfPages Class
#'
#' @docType class
#' @title FactCheckFindingResponseAllOfPages
#' @description FactCheckFindingResponseAllOfPages Class
#' @format An \code{R6Class} generator object
#' @field url  character [optional]
#' @field domain  character [optional]
#' @field title  character [optional]
#' @field ownership  character [optional]
#' @field verdict states_wrong: the page states the error; both: it states the error and the truth character [optional]
#' @field cited_in Answers that cite the page next to the error integer [optional]
#' @field quote  character [optional]
#' @field action  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FactCheckFindingResponseAllOfPages <- R6::R6Class(
  "FactCheckFindingResponseAllOfPages",
  public = list(
    `url` = NULL,
    `domain` = NULL,
    `title` = NULL,
    `ownership` = NULL,
    `verdict` = NULL,
    `cited_in` = NULL,
    `quote` = NULL,
    `action` = NULL,

    #' @description
    #' Initialize a new FactCheckFindingResponseAllOfPages class.
    #'
    #' @param url url
    #' @param domain domain
    #' @param title title
    #' @param ownership ownership
    #' @param verdict states_wrong: the page states the error; both: it states the error and the truth
    #' @param cited_in Answers that cite the page next to the error
    #' @param quote quote
    #' @param action action
    #' @param ... Other optional arguments.
    initialize = function(`url` = NULL, `domain` = NULL, `title` = NULL, `ownership` = NULL, `verdict` = NULL, `cited_in` = NULL, `quote` = NULL, `action` = NULL, ...) {
      if (!is.null(`url`)) {
        if (!(is.character(`url`) && length(`url`) == 1)) {
          stop(paste("Error! Invalid data for `url`. Must be a string:", `url`))
        }
        self$`url` <- `url`
      }
      if (!is.null(`domain`)) {
        if (!(is.character(`domain`) && length(`domain`) == 1)) {
          stop(paste("Error! Invalid data for `domain`. Must be a string:", `domain`))
        }
        self$`domain` <- `domain`
      }
      if (!is.null(`title`)) {
        if (!(is.character(`title`) && length(`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", `title`))
        }
        self$`title` <- `title`
      }
      if (!is.null(`ownership`)) {
        if (!(`ownership` %in% c("owned", "competitor", "third_party"))) {
          stop(paste("Error! \"", `ownership`, "\" cannot be assigned to `ownership`. Must be \"owned\", \"competitor\", \"third_party\".", sep = ""))
        }
        if (!(is.character(`ownership`) && length(`ownership`) == 1)) {
          stop(paste("Error! Invalid data for `ownership`. Must be a string:", `ownership`))
        }
        self$`ownership` <- `ownership`
      }
      if (!is.null(`verdict`)) {
        if (!(`verdict` %in% c("states_wrong", "both"))) {
          stop(paste("Error! \"", `verdict`, "\" cannot be assigned to `verdict`. Must be \"states_wrong\", \"both\".", sep = ""))
        }
        if (!(is.character(`verdict`) && length(`verdict`) == 1)) {
          stop(paste("Error! Invalid data for `verdict`. Must be a string:", `verdict`))
        }
        self$`verdict` <- `verdict`
      }
      if (!is.null(`cited_in`)) {
        if (!(is.numeric(`cited_in`) && length(`cited_in`) == 1)) {
          stop(paste("Error! Invalid data for `cited_in`. Must be an integer:", `cited_in`))
        }
        self$`cited_in` <- `cited_in`
      }
      if (!is.null(`quote`)) {
        if (!(is.character(`quote`) && length(`quote`) == 1)) {
          stop(paste("Error! Invalid data for `quote`. Must be a string:", `quote`))
        }
        self$`quote` <- `quote`
      }
      if (!is.null(`action`)) {
        if (!(`action` %in% c("update_page", "request_correction", "publish_correction"))) {
          stop(paste("Error! \"", `action`, "\" cannot be assigned to `action`. Must be \"update_page\", \"request_correction\", \"publish_correction\".", sep = ""))
        }
        if (!(is.character(`action`) && length(`action`) == 1)) {
          stop(paste("Error! Invalid data for `action`. Must be a string:", `action`))
        }
        self$`action` <- `action`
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
    #' @return FactCheckFindingResponseAllOfPages as a base R list.
    #' @examples
    #' # convert array of FactCheckFindingResponseAllOfPages (x) to a data frame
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
    #' Convert FactCheckFindingResponseAllOfPages to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FactCheckFindingResponseAllOfPagesObject <- list()
      if (!is.null(self$`url`)) {
        FactCheckFindingResponseAllOfPagesObject[["url"]] <-
          self$`url`
      }
      if (!is.null(self$`domain`)) {
        FactCheckFindingResponseAllOfPagesObject[["domain"]] <-
          self$`domain`
      }
      if (!is.null(self$`title`)) {
        FactCheckFindingResponseAllOfPagesObject[["title"]] <-
          self$`title`
      }
      if (!is.null(self$`ownership`)) {
        FactCheckFindingResponseAllOfPagesObject[["ownership"]] <-
          self$`ownership`
      }
      if (!is.null(self$`verdict`)) {
        FactCheckFindingResponseAllOfPagesObject[["verdict"]] <-
          self$`verdict`
      }
      if (!is.null(self$`cited_in`)) {
        FactCheckFindingResponseAllOfPagesObject[["cited_in"]] <-
          self$`cited_in`
      }
      if (!is.null(self$`quote`)) {
        FactCheckFindingResponseAllOfPagesObject[["quote"]] <-
          self$`quote`
      }
      if (!is.null(self$`action`)) {
        FactCheckFindingResponseAllOfPagesObject[["action"]] <-
          self$`action`
      }
      return(FactCheckFindingResponseAllOfPagesObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfPages
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfPages
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`url`)) {
        self$`url` <- this_object$`url`
      }
      if (!is.null(this_object$`domain`)) {
        self$`domain` <- this_object$`domain`
      }
      if (!is.null(this_object$`title`)) {
        self$`title` <- this_object$`title`
      }
      if (!is.null(this_object$`ownership`)) {
        if (!is.null(this_object$`ownership`) && !(this_object$`ownership` %in% c("owned", "competitor", "third_party"))) {
          stop(paste("Error! \"", this_object$`ownership`, "\" cannot be assigned to `ownership`. Must be \"owned\", \"competitor\", \"third_party\".", sep = ""))
        }
        self$`ownership` <- this_object$`ownership`
      }
      if (!is.null(this_object$`verdict`)) {
        if (!is.null(this_object$`verdict`) && !(this_object$`verdict` %in% c("states_wrong", "both"))) {
          stop(paste("Error! \"", this_object$`verdict`, "\" cannot be assigned to `verdict`. Must be \"states_wrong\", \"both\".", sep = ""))
        }
        self$`verdict` <- this_object$`verdict`
      }
      if (!is.null(this_object$`cited_in`)) {
        self$`cited_in` <- this_object$`cited_in`
      }
      if (!is.null(this_object$`quote`)) {
        self$`quote` <- this_object$`quote`
      }
      if (!is.null(this_object$`action`)) {
        if (!is.null(this_object$`action`) && !(this_object$`action` %in% c("update_page", "request_correction", "publish_correction"))) {
          stop(paste("Error! \"", this_object$`action`, "\" cannot be assigned to `action`. Must be \"update_page\", \"request_correction\", \"publish_correction\".", sep = ""))
        }
        self$`action` <- this_object$`action`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FactCheckFindingResponseAllOfPages in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FactCheckFindingResponseAllOfPages
    #'
    #' @param input_json the JSON input
    #' @return the instance of FactCheckFindingResponseAllOfPages
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`url` <- this_object$`url`
      self$`domain` <- this_object$`domain`
      self$`title` <- this_object$`title`
      if (!is.null(this_object$`ownership`) && !(this_object$`ownership` %in% c("owned", "competitor", "third_party"))) {
        stop(paste("Error! \"", this_object$`ownership`, "\" cannot be assigned to `ownership`. Must be \"owned\", \"competitor\", \"third_party\".", sep = ""))
      }
      self$`ownership` <- this_object$`ownership`
      if (!is.null(this_object$`verdict`) && !(this_object$`verdict` %in% c("states_wrong", "both"))) {
        stop(paste("Error! \"", this_object$`verdict`, "\" cannot be assigned to `verdict`. Must be \"states_wrong\", \"both\".", sep = ""))
      }
      self$`verdict` <- this_object$`verdict`
      self$`cited_in` <- this_object$`cited_in`
      self$`quote` <- this_object$`quote`
      if (!is.null(this_object$`action`) && !(this_object$`action` %in% c("update_page", "request_correction", "publish_correction"))) {
        stop(paste("Error! \"", this_object$`action`, "\" cannot be assigned to `action`. Must be \"update_page\", \"request_correction\", \"publish_correction\".", sep = ""))
      }
      self$`action` <- this_object$`action`
      self
    },

    #' @description
    #' Validate JSON input with respect to FactCheckFindingResponseAllOfPages and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FactCheckFindingResponseAllOfPages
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
# FactCheckFindingResponseAllOfPages$unlock()
#
## Below is an example to define the print function
# FactCheckFindingResponseAllOfPages$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FactCheckFindingResponseAllOfPages$lock()

