#' Create a new LocationLookupResponse
#'
#' @description
#' LocationLookupResponse Class
#'
#' @docType class
#' @title LocationLookupResponse
#' @description LocationLookupResponse Class
#' @format An \code{R6Class} generator object
#' @field project_id  integer
#' @field query  character
#' @field candidates  list(\link{TrackingLocationCandidate})
#' @field request_id  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LocationLookupResponse <- R6::R6Class(
  "LocationLookupResponse",
  public = list(
    `project_id` = NULL,
    `query` = NULL,
    `candidates` = NULL,
    `request_id` = NULL,

    #' @description
    #' Initialize a new LocationLookupResponse class.
    #'
    #' @param project_id project_id
    #' @param query query
    #' @param candidates candidates
    #' @param request_id request_id
    #' @param ... Other optional arguments.
    initialize = function(`project_id`, `query`, `candidates`, `request_id`, ...) {
      if (!missing(`project_id`)) {
        if (!(is.numeric(`project_id`) && length(`project_id`) == 1)) {
          stop(paste("Error! Invalid data for `project_id`. Must be an integer:", `project_id`))
        }
        self$`project_id` <- `project_id`
      }
      if (!missing(`query`)) {
        if (!(is.character(`query`) && length(`query`) == 1)) {
          stop(paste("Error! Invalid data for `query`. Must be a string:", `query`))
        }
        self$`query` <- `query`
      }
      if (!missing(`candidates`)) {
        stopifnot(is.vector(`candidates`), length(`candidates`) != 0)
        sapply(`candidates`, function(x) stopifnot(R6::is.R6(x)))
        self$`candidates` <- `candidates`
      }
      if (!missing(`request_id`)) {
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
    #' @return LocationLookupResponse as a base R list.
    #' @examples
    #' # convert array of LocationLookupResponse (x) to a data frame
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
    #' Convert LocationLookupResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LocationLookupResponseObject <- list()
      if (!is.null(self$`project_id`)) {
        LocationLookupResponseObject[["project_id"]] <-
          self$`project_id`
      }
      if (!is.null(self$`query`)) {
        LocationLookupResponseObject[["query"]] <-
          self$`query`
      }
      if (!is.null(self$`candidates`)) {
        LocationLookupResponseObject[["candidates"]] <-
          self$extractSimpleType(self$`candidates`)
      }
      if (!is.null(self$`request_id`)) {
        LocationLookupResponseObject[["request_id"]] <-
          self$`request_id`
      }
      return(LocationLookupResponseObject)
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
    #' Deserialize JSON string into an instance of LocationLookupResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationLookupResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`project_id`)) {
        self$`project_id` <- this_object$`project_id`
      }
      if (!is.null(this_object$`query`)) {
        self$`query` <- this_object$`query`
      }
      if (!is.null(this_object$`candidates`)) {
        self$`candidates` <- ApiClient$new()$deserializeObj(this_object$`candidates`, "array[TrackingLocationCandidate]", loadNamespace("llmpulse"))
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
    #' @return LocationLookupResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LocationLookupResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of LocationLookupResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`project_id` <- this_object$`project_id`
      self$`query` <- this_object$`query`
      self$`candidates` <- ApiClient$new()$deserializeObj(this_object$`candidates`, "array[TrackingLocationCandidate]", loadNamespace("llmpulse"))
      self$`request_id` <- this_object$`request_id`
      self
    },

    #' @description
    #' Validate JSON input with respect to LocationLookupResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for LocationLookupResponse: the required field `project_id` is missing."))
      }
      # check the required field `query`
      if (!is.null(input_json$`query`)) {
        if (!(is.character(input_json$`query`) && length(input_json$`query`) == 1)) {
          stop(paste("Error! Invalid data for `query`. Must be a string:", input_json$`query`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for LocationLookupResponse: the required field `query` is missing."))
      }
      # check the required field `candidates`
      if (!is.null(input_json$`candidates`)) {
        stopifnot(is.vector(input_json$`candidates`), length(input_json$`candidates`) != 0)
        tmp <- sapply(input_json$`candidates`, function(x) stopifnot(R6::is.R6(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for LocationLookupResponse: the required field `candidates` is missing."))
      }
      # check the required field `request_id`
      if (!is.null(input_json$`request_id`)) {
        if (!(is.character(input_json$`request_id`) && length(input_json$`request_id`) == 1)) {
          stop(paste("Error! Invalid data for `request_id`. Must be a string:", input_json$`request_id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for LocationLookupResponse: the required field `request_id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LocationLookupResponse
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

      # check if the required `query` is null
      if (is.null(self$`query`)) {
        return(FALSE)
      }

      # check if the required `candidates` is null
      if (is.null(self$`candidates`)) {
        return(FALSE)
      }

      # check if the required `request_id` is null
      if (is.null(self$`request_id`)) {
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

      # check if the required `query` is null
      if (is.null(self$`query`)) {
        invalid_fields["query"] <- "Non-nullable required field `query` cannot be null."
      }

      # check if the required `candidates` is null
      if (is.null(self$`candidates`)) {
        invalid_fields["candidates"] <- "Non-nullable required field `candidates` cannot be null."
      }

      # check if the required `request_id` is null
      if (is.null(self$`request_id`)) {
        invalid_fields["request_id"] <- "Non-nullable required field `request_id` cannot be null."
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
# LocationLookupResponse$unlock()
#
## Below is an example to define the print function
# LocationLookupResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LocationLookupResponse$lock()

