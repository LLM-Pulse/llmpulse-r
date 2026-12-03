#' Create a new TrackingLocationCandidate
#'
#' @description
#' Unsaved candidate location returned by GET /locations/lookup or ERR_LOCATION_AMBIGUOUS
#'
#' @docType class
#' @title TrackingLocationCandidate
#' @description TrackingLocationCandidate Class
#' @format An \code{R6Class} generator object
#' @field label  character
#' @field kind  character
#' @field latitude  numeric
#' @field longitude  numeric
#' @field radius_m  integer
#' @field country_code  character
#' @field region  character
#' @field city  character
#' @field district  character
#' @field postal_code  character
#' @field timezone  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
TrackingLocationCandidate <- R6::R6Class(
  "TrackingLocationCandidate",
  public = list(
    `label` = NULL,
    `kind` = NULL,
    `latitude` = NULL,
    `longitude` = NULL,
    `radius_m` = NULL,
    `country_code` = NULL,
    `region` = NULL,
    `city` = NULL,
    `district` = NULL,
    `postal_code` = NULL,
    `timezone` = NULL,

    #' @description
    #' Initialize a new TrackingLocationCandidate class.
    #'
    #' @param label label
    #' @param kind kind
    #' @param latitude latitude
    #' @param longitude longitude
    #' @param radius_m radius_m
    #' @param country_code country_code
    #' @param region region
    #' @param city city
    #' @param district district
    #' @param postal_code postal_code
    #' @param timezone timezone
    #' @param ... Other optional arguments.
    initialize = function(`label`, `kind`, `latitude`, `longitude`, `radius_m`, `country_code`, `region`, `city`, `district`, `postal_code`, `timezone`, ...) {
      if (!missing(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!missing(`kind`)) {
        if (!(`kind` %in% c("city", "neighborhood", "point"))) {
          stop(paste("Error! \"", `kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
        }
        if (!(is.character(`kind`) && length(`kind`) == 1)) {
          stop(paste("Error! Invalid data for `kind`. Must be a string:", `kind`))
        }
        self$`kind` <- `kind`
      }
      if (!missing(`latitude`)) {
        self$`latitude` <- `latitude`
      }
      if (!missing(`longitude`)) {
        self$`longitude` <- `longitude`
      }
      if (!missing(`radius_m`)) {
        if (!(is.numeric(`radius_m`) && length(`radius_m`) == 1)) {
          stop(paste("Error! Invalid data for `radius_m`. Must be an integer:", `radius_m`))
        }
        self$`radius_m` <- `radius_m`
      }
      if (!missing(`country_code`)) {
        if (!(is.character(`country_code`) && length(`country_code`) == 1)) {
          stop(paste("Error! Invalid data for `country_code`. Must be a string:", `country_code`))
        }
        self$`country_code` <- `country_code`
      }
      if (!missing(`region`)) {
        if (!(is.character(`region`) && length(`region`) == 1)) {
          stop(paste("Error! Invalid data for `region`. Must be a string:", `region`))
        }
        self$`region` <- `region`
      }
      if (!missing(`city`)) {
        if (!(is.character(`city`) && length(`city`) == 1)) {
          stop(paste("Error! Invalid data for `city`. Must be a string:", `city`))
        }
        self$`city` <- `city`
      }
      if (!missing(`district`)) {
        if (!(is.character(`district`) && length(`district`) == 1)) {
          stop(paste("Error! Invalid data for `district`. Must be a string:", `district`))
        }
        self$`district` <- `district`
      }
      if (!missing(`postal_code`)) {
        if (!(is.character(`postal_code`) && length(`postal_code`) == 1)) {
          stop(paste("Error! Invalid data for `postal_code`. Must be a string:", `postal_code`))
        }
        self$`postal_code` <- `postal_code`
      }
      if (!missing(`timezone`)) {
        if (!(is.character(`timezone`) && length(`timezone`) == 1)) {
          stop(paste("Error! Invalid data for `timezone`. Must be a string:", `timezone`))
        }
        self$`timezone` <- `timezone`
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
    #' @return TrackingLocationCandidate as a base R list.
    #' @examples
    #' # convert array of TrackingLocationCandidate (x) to a data frame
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
    #' Convert TrackingLocationCandidate to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      TrackingLocationCandidateObject <- list()
      if (!is.null(self$`label`)) {
        TrackingLocationCandidateObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`kind`)) {
        TrackingLocationCandidateObject[["kind"]] <-
          self$`kind`
      }
      if (!is.null(self$`latitude`)) {
        TrackingLocationCandidateObject[["latitude"]] <-
          self$`latitude`
      }
      if (!is.null(self$`longitude`)) {
        TrackingLocationCandidateObject[["longitude"]] <-
          self$`longitude`
      }
      if (!is.null(self$`radius_m`)) {
        TrackingLocationCandidateObject[["radius_m"]] <-
          self$`radius_m`
      }
      if (!is.null(self$`country_code`)) {
        TrackingLocationCandidateObject[["country_code"]] <-
          self$`country_code`
      }
      if (!is.null(self$`region`)) {
        TrackingLocationCandidateObject[["region"]] <-
          self$`region`
      }
      if (!is.null(self$`city`)) {
        TrackingLocationCandidateObject[["city"]] <-
          self$`city`
      }
      if (!is.null(self$`district`)) {
        TrackingLocationCandidateObject[["district"]] <-
          self$`district`
      }
      if (!is.null(self$`postal_code`)) {
        TrackingLocationCandidateObject[["postal_code"]] <-
          self$`postal_code`
      }
      if (!is.null(self$`timezone`)) {
        TrackingLocationCandidateObject[["timezone"]] <-
          self$`timezone`
      }
      return(TrackingLocationCandidateObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of TrackingLocationCandidate
    #'
    #' @param input_json the JSON input
    #' @return the instance of TrackingLocationCandidate
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`kind`)) {
        if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city", "neighborhood", "point"))) {
          stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
        }
        self$`kind` <- this_object$`kind`
      }
      if (!is.null(this_object$`latitude`)) {
        self$`latitude` <- this_object$`latitude`
      }
      if (!is.null(this_object$`longitude`)) {
        self$`longitude` <- this_object$`longitude`
      }
      if (!is.null(this_object$`radius_m`)) {
        self$`radius_m` <- this_object$`radius_m`
      }
      if (!is.null(this_object$`country_code`)) {
        self$`country_code` <- this_object$`country_code`
      }
      if (!is.null(this_object$`region`)) {
        self$`region` <- this_object$`region`
      }
      if (!is.null(this_object$`city`)) {
        self$`city` <- this_object$`city`
      }
      if (!is.null(this_object$`district`)) {
        self$`district` <- this_object$`district`
      }
      if (!is.null(this_object$`postal_code`)) {
        self$`postal_code` <- this_object$`postal_code`
      }
      if (!is.null(this_object$`timezone`)) {
        self$`timezone` <- this_object$`timezone`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return TrackingLocationCandidate in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of TrackingLocationCandidate
    #'
    #' @param input_json the JSON input
    #' @return the instance of TrackingLocationCandidate
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`label` <- this_object$`label`
      if (!is.null(this_object$`kind`) && !(this_object$`kind` %in% c("city", "neighborhood", "point"))) {
        stop(paste("Error! \"", this_object$`kind`, "\" cannot be assigned to `kind`. Must be \"city\", \"neighborhood\", \"point\".", sep = ""))
      }
      self$`kind` <- this_object$`kind`
      self$`latitude` <- this_object$`latitude`
      self$`longitude` <- this_object$`longitude`
      self$`radius_m` <- this_object$`radius_m`
      self$`country_code` <- this_object$`country_code`
      self$`region` <- this_object$`region`
      self$`city` <- this_object$`city`
      self$`district` <- this_object$`district`
      self$`postal_code` <- this_object$`postal_code`
      self$`timezone` <- this_object$`timezone`
      self
    },

    #' @description
    #' Validate JSON input with respect to TrackingLocationCandidate and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `label`
      if (!is.null(input_json$`label`)) {
        if (!(is.character(input_json$`label`) && length(input_json$`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", input_json$`label`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `label` is missing."))
      }
      # check the required field `kind`
      if (!is.null(input_json$`kind`)) {
        if (!(is.character(input_json$`kind`) && length(input_json$`kind`) == 1)) {
          stop(paste("Error! Invalid data for `kind`. Must be a string:", input_json$`kind`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `kind` is missing."))
      }
      # check the required field `latitude`
      if (!is.null(input_json$`latitude`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `latitude` is missing."))
      }
      # check the required field `longitude`
      if (!is.null(input_json$`longitude`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `longitude` is missing."))
      }
      # check the required field `radius_m`
      if (!is.null(input_json$`radius_m`)) {
        if (!(is.numeric(input_json$`radius_m`) && length(input_json$`radius_m`) == 1)) {
          stop(paste("Error! Invalid data for `radius_m`. Must be an integer:", input_json$`radius_m`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `radius_m` is missing."))
      }
      # check the required field `country_code`
      if (!is.null(input_json$`country_code`)) {
        if (!(is.character(input_json$`country_code`) && length(input_json$`country_code`) == 1)) {
          stop(paste("Error! Invalid data for `country_code`. Must be a string:", input_json$`country_code`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `country_code` is missing."))
      }
      # check the required field `region`
      if (!is.null(input_json$`region`)) {
        if (!(is.character(input_json$`region`) && length(input_json$`region`) == 1)) {
          stop(paste("Error! Invalid data for `region`. Must be a string:", input_json$`region`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `region` is missing."))
      }
      # check the required field `city`
      if (!is.null(input_json$`city`)) {
        if (!(is.character(input_json$`city`) && length(input_json$`city`) == 1)) {
          stop(paste("Error! Invalid data for `city`. Must be a string:", input_json$`city`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `city` is missing."))
      }
      # check the required field `district`
      if (!is.null(input_json$`district`)) {
        if (!(is.character(input_json$`district`) && length(input_json$`district`) == 1)) {
          stop(paste("Error! Invalid data for `district`. Must be a string:", input_json$`district`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `district` is missing."))
      }
      # check the required field `postal_code`
      if (!is.null(input_json$`postal_code`)) {
        if (!(is.character(input_json$`postal_code`) && length(input_json$`postal_code`) == 1)) {
          stop(paste("Error! Invalid data for `postal_code`. Must be a string:", input_json$`postal_code`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `postal_code` is missing."))
      }
      # check the required field `timezone`
      if (!is.null(input_json$`timezone`)) {
        if (!(is.character(input_json$`timezone`) && length(input_json$`timezone`) == 1)) {
          stop(paste("Error! Invalid data for `timezone`. Must be a string:", input_json$`timezone`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocationCandidate: the required field `timezone` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of TrackingLocationCandidate
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `label` is null
      if (is.null(self$`label`)) {
        return(FALSE)
      }

      # check if the required `kind` is null
      if (is.null(self$`kind`)) {
        return(FALSE)
      }

      # check if the required `latitude` is null
      if (is.null(self$`latitude`)) {
        return(FALSE)
      }

      # check if the required `longitude` is null
      if (is.null(self$`longitude`)) {
        return(FALSE)
      }

      # check if the required `radius_m` is null
      if (is.null(self$`radius_m`)) {
        return(FALSE)
      }

      # check if the required `country_code` is null
      if (is.null(self$`country_code`)) {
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
      # check if the required `label` is null
      if (is.null(self$`label`)) {
        invalid_fields["label"] <- "Non-nullable required field `label` cannot be null."
      }

      # check if the required `kind` is null
      if (is.null(self$`kind`)) {
        invalid_fields["kind"] <- "Non-nullable required field `kind` cannot be null."
      }

      # check if the required `latitude` is null
      if (is.null(self$`latitude`)) {
        invalid_fields["latitude"] <- "Non-nullable required field `latitude` cannot be null."
      }

      # check if the required `longitude` is null
      if (is.null(self$`longitude`)) {
        invalid_fields["longitude"] <- "Non-nullable required field `longitude` cannot be null."
      }

      # check if the required `radius_m` is null
      if (is.null(self$`radius_m`)) {
        invalid_fields["radius_m"] <- "Non-nullable required field `radius_m` cannot be null."
      }

      # check if the required `country_code` is null
      if (is.null(self$`country_code`)) {
        invalid_fields["country_code"] <- "Non-nullable required field `country_code` cannot be null."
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
# TrackingLocationCandidate$unlock()
#
## Below is an example to define the print function
# TrackingLocationCandidate$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# TrackingLocationCandidate$lock()

