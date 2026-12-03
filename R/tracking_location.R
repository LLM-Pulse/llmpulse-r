#' Create a new TrackingLocation
#'
#' @description
#' Canonical tracking location saved on a project (city, neighborhood or exact point). Coordinates, kind and country_code are fixed after creation. Null when a prompt is country-level.
#'
#' @docType class
#' @title TrackingLocation
#' @description TrackingLocation Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field label Display label unique within the project character
#' @field kind Location precision: city (~10 km), neighborhood (~1.5 km) or point (~300 m) character
#' @field latitude Latitude in decimal degrees (-90 to 90), rounded to 6 decimal places numeric
#' @field longitude Longitude in decimal degrees (-180 to 180), rounded to 6 decimal places numeric
#' @field radius_m Radius in meters implied by kind (10000 for city, 1500 for neighborhood, 300 for point) integer
#' @field country_code ISO 3166-1 alpha-2 country code character
#' @field region State, province or region name character
#' @field city City name character
#' @field district District or neighborhood name character
#' @field postal_code Postal code character
#' @field timezone IANA timezone identifier (e.g. Europe/Madrid) character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
TrackingLocation <- R6::R6Class(
  "TrackingLocation",
  public = list(
    `id` = NULL,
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
    #' Initialize a new TrackingLocation class.
    #'
    #' @param id id
    #' @param label Display label unique within the project
    #' @param kind Location precision: city (~10 km), neighborhood (~1.5 km) or point (~300 m)
    #' @param latitude Latitude in decimal degrees (-90 to 90), rounded to 6 decimal places
    #' @param longitude Longitude in decimal degrees (-180 to 180), rounded to 6 decimal places
    #' @param radius_m Radius in meters implied by kind (10000 for city, 1500 for neighborhood, 300 for point)
    #' @param country_code ISO 3166-1 alpha-2 country code
    #' @param region State, province or region name
    #' @param city City name
    #' @param district District or neighborhood name
    #' @param postal_code Postal code
    #' @param timezone IANA timezone identifier (e.g. Europe/Madrid)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `label`, `kind`, `latitude`, `longitude`, `radius_m`, `country_code`, `region`, `city`, `district`, `postal_code`, `timezone`, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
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
    #' @return TrackingLocation as a base R list.
    #' @examples
    #' # convert array of TrackingLocation (x) to a data frame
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
    #' Convert TrackingLocation to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      TrackingLocationObject <- list()
      if (!is.null(self$`id`)) {
        TrackingLocationObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`label`)) {
        TrackingLocationObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`kind`)) {
        TrackingLocationObject[["kind"]] <-
          self$`kind`
      }
      if (!is.null(self$`latitude`)) {
        TrackingLocationObject[["latitude"]] <-
          self$`latitude`
      }
      if (!is.null(self$`longitude`)) {
        TrackingLocationObject[["longitude"]] <-
          self$`longitude`
      }
      if (!is.null(self$`radius_m`)) {
        TrackingLocationObject[["radius_m"]] <-
          self$`radius_m`
      }
      if (!is.null(self$`country_code`)) {
        TrackingLocationObject[["country_code"]] <-
          self$`country_code`
      }
      if (!is.null(self$`region`)) {
        TrackingLocationObject[["region"]] <-
          self$`region`
      }
      if (!is.null(self$`city`)) {
        TrackingLocationObject[["city"]] <-
          self$`city`
      }
      if (!is.null(self$`district`)) {
        TrackingLocationObject[["district"]] <-
          self$`district`
      }
      if (!is.null(self$`postal_code`)) {
        TrackingLocationObject[["postal_code"]] <-
          self$`postal_code`
      }
      if (!is.null(self$`timezone`)) {
        TrackingLocationObject[["timezone"]] <-
          self$`timezone`
      }
      return(TrackingLocationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of TrackingLocation
    #'
    #' @param input_json the JSON input
    #' @return the instance of TrackingLocation
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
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
    #' @return TrackingLocation in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of TrackingLocation
    #'
    #' @param input_json the JSON input
    #' @return the instance of TrackingLocation
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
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
    #' Validate JSON input with respect to TrackingLocation and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `id` is missing."))
      }
      # check the required field `label`
      if (!is.null(input_json$`label`)) {
        if (!(is.character(input_json$`label`) && length(input_json$`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", input_json$`label`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `label` is missing."))
      }
      # check the required field `kind`
      if (!is.null(input_json$`kind`)) {
        if (!(is.character(input_json$`kind`) && length(input_json$`kind`) == 1)) {
          stop(paste("Error! Invalid data for `kind`. Must be a string:", input_json$`kind`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `kind` is missing."))
      }
      # check the required field `latitude`
      if (!is.null(input_json$`latitude`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `latitude` is missing."))
      }
      # check the required field `longitude`
      if (!is.null(input_json$`longitude`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `longitude` is missing."))
      }
      # check the required field `radius_m`
      if (!is.null(input_json$`radius_m`)) {
        if (!(is.numeric(input_json$`radius_m`) && length(input_json$`radius_m`) == 1)) {
          stop(paste("Error! Invalid data for `radius_m`. Must be an integer:", input_json$`radius_m`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `radius_m` is missing."))
      }
      # check the required field `country_code`
      if (!is.null(input_json$`country_code`)) {
        if (!(is.character(input_json$`country_code`) && length(input_json$`country_code`) == 1)) {
          stop(paste("Error! Invalid data for `country_code`. Must be a string:", input_json$`country_code`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `country_code` is missing."))
      }
      # check the required field `region`
      if (!is.null(input_json$`region`)) {
        if (!(is.character(input_json$`region`) && length(input_json$`region`) == 1)) {
          stop(paste("Error! Invalid data for `region`. Must be a string:", input_json$`region`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `region` is missing."))
      }
      # check the required field `city`
      if (!is.null(input_json$`city`)) {
        if (!(is.character(input_json$`city`) && length(input_json$`city`) == 1)) {
          stop(paste("Error! Invalid data for `city`. Must be a string:", input_json$`city`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `city` is missing."))
      }
      # check the required field `district`
      if (!is.null(input_json$`district`)) {
        if (!(is.character(input_json$`district`) && length(input_json$`district`) == 1)) {
          stop(paste("Error! Invalid data for `district`. Must be a string:", input_json$`district`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `district` is missing."))
      }
      # check the required field `postal_code`
      if (!is.null(input_json$`postal_code`)) {
        if (!(is.character(input_json$`postal_code`) && length(input_json$`postal_code`) == 1)) {
          stop(paste("Error! Invalid data for `postal_code`. Must be a string:", input_json$`postal_code`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `postal_code` is missing."))
      }
      # check the required field `timezone`
      if (!is.null(input_json$`timezone`)) {
        if (!(is.character(input_json$`timezone`) && length(input_json$`timezone`) == 1)) {
          stop(paste("Error! Invalid data for `timezone`. Must be a string:", input_json$`timezone`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TrackingLocation: the required field `timezone` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of TrackingLocation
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
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
      }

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
# TrackingLocation$unlock()
#
## Below is an example to define the print function
# TrackingLocation$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# TrackingLocation$lock()

