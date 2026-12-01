variable "cloudfront_map" {
  type = map(object({
    distribution = object({
      aliases            = optional(set(string))
      anycast_ip_list_id = optional(string)
      cache_tag_config = optional(object({
        header_name = string
      }))
      comment                         = optional(string)
      continuous_deployment_policy_id = optional(string)
      connection_function_association = optional(object({
        id = string
      }))

      custom_error_response = optional(set(object({
        error_code            = number
        error_caching_min_ttl = optional(number)
        response_code         = optional(number)
        response_page_path    = optional(string)
      })), [])

      default_cache_behavior = object({
        allowed_methods          = set(string)
        cached_methods           = set(string)
        cache_policy_id          = optional(string)
        cache_policy_custom_name = optional(string)
        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.
        compress                  = optional(bool)
        default_ttl               = optional(number)
        field_level_encryption_id = optional(string)

        forwarded_values = optional(object({
          cookies = object({
            forward           = string
            whitelisted_names = optional(set(string))
          })

          headers                 = optional(set(string))
          query_string            = bool
          query_string_cache_keys = optional(list(string))
        }))

        lambda_function_association = optional(set(object({
          event_type   = string
          lambda_arn   = string
          include_body = optional(bool)
        })), [])

        function_association = optional(set(object({
          event_type           = string
          function_arn         = optional(string)
          function_custom_name = optional(string)
          # (Optional) Key in functions. Used when function_arn is omitted.
        })), [])

        max_ttl                           = optional(number)
        min_ttl                           = optional(number)
        origin_request_policy_id          = optional(string)
        origin_request_policy_custom_name = optional(string)
        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.
        realtime_log_config_arn             = optional(string)
        response_headers_policy_id          = optional(string)
        response_headers_policy_custom_name = optional(string)
        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.
        smooth_streaming       = optional(bool)
        target_origin_id       = string
        trusted_key_groups     = optional(set(string))
        trusted_signers        = optional(set(string))
        viewer_protocol_policy = string

        grpc_config = optional(object({
          enabled = bool
        }))
      })

      default_root_object = optional(string)
      enabled             = bool
      http_version        = optional(string)
      is_ipv6_enabled     = optional(bool)

      logging_config = optional(object({
        bucket          = optional(string)
        include_cookies = optional(bool)
        prefix          = optional(string)
      }))

      ordered_cache_behavior = optional(list(object({
        allowed_methods          = set(string)
        cached_methods           = set(string)
        cache_policy_id          = optional(string)
        cache_policy_custom_name = optional(string)
        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.
        compress                  = optional(bool)
        default_ttl               = optional(number)
        field_level_encryption_id = optional(string)

        forwarded_values = optional(object({
          cookies = object({
            forward           = string
            whitelisted_names = optional(set(string))
          })

          headers                 = optional(set(string))
          query_string            = bool
          query_string_cache_keys = optional(list(string))
        }))

        lambda_function_association = optional(set(object({
          event_type   = string
          lambda_arn   = string
          include_body = optional(bool)
        })), [])

        function_association = optional(set(object({
          event_type           = string
          function_arn         = optional(string)
          function_custom_name = optional(string)
          # (Optional) Key in functions. Used when function_arn is omitted.
        })), [])

        max_ttl                           = optional(number)
        min_ttl                           = optional(number)
        origin_request_policy_id          = optional(string)
        origin_request_policy_custom_name = optional(string)
        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.
        path_pattern                        = string
        realtime_log_config_arn             = optional(string)
        response_headers_policy_id          = optional(string)
        response_headers_policy_custom_name = optional(string)
        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.
        smooth_streaming       = optional(bool)
        target_origin_id       = string
        trusted_key_groups     = optional(set(string))
        trusted_signers        = optional(set(string))
        viewer_protocol_policy = string

        grpc_config = optional(object({
          enabled = bool
        }))
      })), [])

      origin = set(object({
        connection_attempts = optional(number)
        connection_timeout  = optional(number)

        custom_origin_config = optional(object({
          http_port                = number
          https_port               = number
          ip_address_type          = optional(string)
          origin_protocol_policy   = string
          origin_ssl_protocols     = set(string)
          origin_keepalive_timeout = optional(number)
          origin_read_timeout      = optional(number)
          origin_mtls_config = optional(object({
            client_certificate_arn = string
          }))
        }))

        domain_name           = optional(string)
        s3_bucket_custom_name = optional(string)
        # (Optional) Key in s3_map. Uses the bucket regional domain name when domain_name is omitted.

        custom_header = optional(set(object({
          name  = string
          value = string
        })), [])

        origin_access_control_id          = optional(string)
        origin_access_control_custom_name = optional(string)
        # (Optional) Key in origin_access_controls. Used when origin_access_control_id is omitted.
        origin_id                   = string
        origin_path                 = optional(string)
        response_completion_timeout = optional(number)

        origin_shield = optional(object({
          enabled              = bool
          origin_shield_region = optional(string)
        }))

        s3_origin_config = optional(object({
          origin_access_identity = string
        }))

        vpc_origin_config = optional(object({
          origin_keepalive_timeout = optional(number)
          origin_read_timeout      = optional(number)
          owner_account_id         = optional(string)
          vpc_origin_id            = optional(string)
          vpc_origin_custom_name   = optional(string)
          # (Optional) Key in vpc_origins. Used when vpc_origin_id is omitted.
        }))
      }))

      origin_group = optional(set(object({
        origin_id = string

        failover_criteria = object({
          status_codes = set(number)
        })

        member = list(object({
          origin_id = string
        }))
      })), [])

      price_class = optional(string)

      restrictions = object({
        geo_restriction = object({
          locations        = set(string)
          restriction_type = string
        })
      })

      staging = optional(bool)
      tags    = optional(map(string))

      viewer_certificate = object({
        acm_certificate_arn     = optional(string)
        certificate_custom_name = optional(string)
        # (Optional) Key in acm_map. Used when acm_certificate_arn is omitted.
        cloudfront_default_certificate = optional(bool)
        iam_certificate_id             = optional(string)
        minimum_protocol_version       = optional(string)
        ssl_support_method             = optional(string)
      })

      viewer_mtls_config = optional(object({
        mode = optional(string)
        trust_store_config = optional(object({
          advertise_trust_store_ca_names = optional(bool)
          ignore_certificate_expiry      = optional(bool)
          trust_store_id                 = string
        }))
      }))

      web_acl_id          = optional(string)
      web_acl_custom_name = optional(string)
      # (Optional) Key in waf_v2_map. Used when web_acl_id is omitted.
      retain_on_delete    = optional(bool)
      wait_for_deployment = optional(bool)
    })

    origin_access_controls = optional(map(object({
      name                              = string
      description                       = optional(string)
      origin_access_control_origin_type = string
      signing_behavior                  = string
      signing_protocol                  = string
    })), {})

    cache_policies = optional(map(object({
      name        = string
      min_ttl     = optional(number)
      max_ttl     = optional(number)
      default_ttl = optional(number)
      comment     = optional(string)

      parameters_in_cache_key_and_forwarded_to_origin = object({
        enable_accept_encoding_brotli = optional(bool)
        enable_accept_encoding_gzip   = optional(bool)

        cookies_config = object({
          cookie_behavior = string
          cookies = optional(list(object({
            items = list(string)
          })), [])
        })

        headers_config = object({
          header_behavior = string
          headers = optional(list(object({
            items = list(string)
          })), [])
        })

        query_strings_config = object({
          query_string_behavior = string
          query_strings = optional(list(object({
            items = list(string)
          })), [])
        })
      })
    })), {})

    origin_request_policies = optional(map(object({
      name    = string
      comment = optional(string)

      cookies_config = object({
        cookie_behavior = string
        cookies = optional(object({
          items = list(string)
        }))
      })

      headers_config = object({
        header_behavior = string
        headers = optional(object({
          items = list(string)
        }))
      })

      query_strings_config = object({
        query_string_behavior = string
        query_strings = optional(object({
          items = list(string)
        }))
      })
    })), {})

    response_headers_policies = optional(map(object({
      name    = string
      comment = optional(string)

      cors_config = optional(list(object({
        access_control_allow_credentials = bool
        access_control_allow_headers = object({
          items = list(string)
        })
        access_control_allow_methods = object({
          items = list(string)
        })
        access_control_allow_origins = object({
          items = list(string)
        })
        access_control_expose_headers = optional(object({
          items = list(string)
        }))
        access_control_max_age_sec = optional(number)
        origin_override            = bool
      })))

      custom_headers_config = optional(object({
        items = list(object({
          header   = string
          override = bool
          value    = string
        }))
      }))

      remove_headers_config = optional(object({
        items = list(object({
          header = string
        }))
      }))

      security_headers_config = optional(object({
        content_security_policy = optional(object({
          content_security_policy = string
          override                = bool
        }))
        content_type_options = optional(object({
          override = bool
        }))
        frame_options = optional(object({
          frame_option = string
          override     = bool
        }))
        referrer_policy = optional(object({
          referrer_policy = string
          override        = bool
        }))
        strict_transport_security = optional(object({
          access_control_max_age_sec = number
          include_subdomains         = optional(bool)
          override                   = bool
          preload                    = optional(bool)
        }))
        xss_protection = optional(object({
          mode_block = optional(bool)
          override   = bool
          protection = bool
          report_uri = optional(string)
        }))
      }))

      server_timing_headers_config = optional(object({
        enabled       = bool
        sampling_rate = number
      }))
    })), {})

    functions = optional(map(object({
      name                         = string
      code                         = string
      runtime                      = string
      comment                      = optional(string)
      publish                      = optional(bool)
      key_value_store_associations = optional(set(string))
      tags                         = optional(map(string))
    })), {})

    vpc_origins = optional(map(object({
      vpc_origin_endpoint_config = object({
        arn                    = string
        http_port              = number
        https_port             = number
        name                   = string
        origin_protocol_policy = string
        origin_ssl_protocols = list(object({
          items    = set(string)
          quantity = number
        }))
      })
      tags = optional(map(string))
      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
        delete = optional(string)
      }))
    })), {})

    monitoring_subscription = optional(object({
      distribution_id = optional(string)
      # (Optional) Defaults to the distribution in this entry.
      monitoring_subscription = object({
        realtime_metrics_subscription_config = object({
          realtime_metrics_subscription_status = string
        })
      })
    }))
  }))

  description = "Keyed collection of cloudfront definitions"
}

variable "acm_map" {
  type = map(object({
    certificate = optional(object({
      certificate_authority_arn = optional(string)
      certificate_body          = optional(string)
      certificate_chain         = optional(string)
      domain_name               = optional(string)
      early_renewal_duration    = optional(string)
      key_algorithm             = optional(string)
      private_key               = optional(string)
      private_key_wo            = optional(string)
      private_key_wo_version    = optional(number)
      region                    = optional(string)
      subject_alternative_names = optional(set(string))
      validation_method         = optional(string)

      options = optional(object({
        certificate_transparency_logging_preference = optional(string)
        export                                      = optional(string)
      }))

      validation_option = optional(set(object({
        domain_name       = string
        validation_domain = string
      })))

      tags = optional(map(string))
    }))

    existing_certificate = optional(object({
      domain      = optional(string)
      key_types   = optional(set(string))
      most_recent = optional(bool)
      region      = optional(string)
      statuses    = optional(list(string))
      types       = optional(list(string))

      tags = optional(map(string))
    }))

    certificate_validation = optional(object({
      allow_overwrite                = optional(bool, true)
      certificate_arn                = optional(string)
      certificate_custom_name        = optional(string)
      create_route53_records         = optional(bool)
      custom_zone_id                 = optional(string)
      custom_zone_ids                = optional(map(string), {})
      record_ttl                     = optional(number, 60)
      region                         = optional(string)
      validation_record_fqdns        = optional(set(string), [])
      validation_records_custom_name = optional(string)
      wait_for_validation            = optional(bool, true)

      domain_validation_options = optional(set(object({
        domain_name           = string
        resource_record_name  = string
        resource_record_type  = string
        resource_record_value = string
      })))

      timeouts = optional(object({
        create = string
      }))
    }))
  }))

  default     = {}
  description = "Keyed collection of acm definitions. CloudFront viewer certificates must be in us-east-1."
}

variable "route53_map" {
  type = map(object({
    records = optional(map(object({
      name            = string
      type            = string
      zone_id         = string
      ttl             = optional(number)
      records         = optional(list(string))
      set_identifier  = optional(string)
      health_check_id = optional(string)

      alias = optional(object({
        name                   = optional(string)
        zone_id                = optional(string)
        evaluate_target_health = bool
        cloudfront_custom_name = optional(string)
        # (Optional) Key in cloudfront_map. Used when alias name or zone_id is omitted.
      }))

      cidr_routing_policy = optional(object({
        collection_id = optional(string)
        location_name = optional(string)
      }))

      failover_routing_policy = optional(object({
        type = string
      }))

      geolocation_routing_policy = optional(object({
        continent   = optional(string)
        country     = optional(string)
        subdivision = optional(string)
      }))

      geoproximity_routing_policy = optional(object({
        aws_region       = optional(string)
        bias             = optional(number)
        local_zone_group = optional(string)
        coordinates = optional(object({
          latitude  = string
          longitude = string
        }))
      }))

      latency_routing_policy = optional(object({
        region = string
      }))

      weighted_routing_policy = optional(object({
        weight = number
      }))

      multivalue_answer_routing_policy = optional(bool)
      allow_overwrite                  = optional(bool)
      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
        delete = optional(string)
      }))
    })), {})
  }))

  default     = {}
  description = "Keyed collection of route53 record definitions for existing hosted zones"
}

variable "s3_map" {
  type = map(object({
    bucket = optional(object({
      region              = optional(string)
      bucket              = optional(string)
      bucket_namespace    = optional(string)
      bucket_prefix       = optional(string)
      force_destroy       = optional(bool)
      object_lock_enabled = optional(bool)

      tags = optional(map(string))
    }))

    bucket_cors_configuration = optional(object({
      region                = optional(string)
      bucket                = optional(string)
      expected_bucket_owner = optional(string)

      cors_rule = set(object({
        allowed_headers = optional(set(string))
        allowed_methods = set(string)
        allowed_origins = set(string)
        expose_headers  = optional(set(string))
        id              = optional(string)
        max_age_seconds = optional(number)
      }))
    }))

    bucket_lifecycle_configuration = optional(object({
      region                                 = optional(string)
      bucket                                 = optional(string)
      expected_bucket_owner                  = optional(string)
      transition_default_minimum_object_size = optional(string)

      rule = list(object({
        abort_incomplete_multipart_upload = optional(object({
          days_after_initiation = optional(number)
        }))

        expiration = optional(object({
          date                         = optional(string)
          days                         = optional(number)
          expired_object_delete_marker = optional(bool)
        }))

        filter = optional(object({
          and = optional(object({
            object_size_greater_than = optional(number)
            object_size_less_than    = optional(number)
            prefix                   = optional(string)
            tags                     = optional(map(string))
          }))

          object_size_greater_than = optional(number)
          object_size_less_than    = optional(number)
          prefix                   = optional(string)

          tag = optional(list(object({
            key   = string
            value = string
          })))
        }))

        id     = string
        prefix = optional(string)

        noncurrent_version_expiration = optional(object({
          newer_noncurrent_versions = optional(number)
          noncurrent_days           = number
        }))

        noncurrent_version_transition = optional(list(object({
          newer_noncurrent_versions = optional(number)
          noncurrent_days           = number
          storage_class             = string
        })))

        status = string

        transition = optional(list(object({
          date          = optional(string)
          days          = optional(number)
          storage_class = string
        })))
      }))

      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
      }))
    }))

    bucket_ownership_controls = optional(object({
      region = optional(string)
      rule = object({
        object_ownership = string
      })
      bucket = optional(string)
    }))

    bucket_policy = optional(object({
      region          = optional(string)
      policy          = optional(string)
      bucket          = optional(string)
      iam_custom_name = optional(string)
      # (Optional) Key in iam_map. Used when policy is omitted.
      policy_custom_name = optional(string)
      # (Optional) Key in the selected IAM entry's policy_documents.
    }))

    bucket_public_access_block = optional(object({
      region                  = optional(string)
      bucket                  = optional(string)
      block_public_acls       = optional(bool)
      block_public_policy     = optional(bool)
      ignore_public_acls      = optional(bool)
      restrict_public_buckets = optional(bool)
      skip_destroy            = optional(bool)
    }))

    bucket_server_side_encryption_configuration = optional(object({
      region                = optional(string)
      bucket                = optional(string)
      expected_bucket_owner = optional(string)

      rule = object({
        apply_server_side_encryption_by_default = optional(object({
          sse_algorithm              = string
          kms_master_key_id          = optional(string)
          kms_master_key_custom_name = optional(string)
          # (Optional) Key in kms_map. Used when kms_master_key_id is omitted.
        }))

        blocked_encryption_types = optional(list(string))
        bucket_key_enabled       = optional(bool)
      })
    }))

    bucket_versioning = optional(object({
      region = optional(string)
      versioning_configuration = object({
        status     = string
        mfa_delete = optional(string)
      })

      bucket                = optional(string)
      expected_bucket_owner = optional(string)
      mfa                   = optional(string)
    }))
  }))

  default     = {}
  description = "Keyed collection of s3 origin and log bucket definitions"
}

variable "iam_map" {
  type = map(object({
    policy_documents = optional(map(object({
      override_policy_documents = optional(list(string))
      policy_id                 = optional(string)
      source_policy_documents   = optional(list(string))
      policy_version            = optional(string)

      statement = optional(list(object({
        actions                = optional(set(string))
        effect                 = optional(string)
        not_actions            = optional(set(string))
        not_resources          = optional(set(string))
        resources              = optional(set(string))
        sid                    = optional(string)
        s3_bucket_custom_names = optional(set(string), [])
        # (Optional) Keys in s3_map for bucket ARNs. Used when resources is omitted.
        s3_object_custom_names = optional(set(string), [])
        # (Optional) Keys in s3_map for bucket ARNs ending in /*. Used when resources is omitted.

        condition = optional(set(object({
          test                    = string
          variable                = string
          values                  = optional(list(any))
          cloudfront_custom_names = optional(set(string), [])
          # (Optional) Keys in cloudfront_map for distribution ARNs. Used when values is omitted.
        })), [])

        principals = optional(set(object({
          identifiers = set(string)
          type        = string
        })), [])

        not_principals = optional(set(object({
          identifiers = set(string)
          type        = string
        })), [])
      })), [])
    })), {})
  }))

  default     = {}
  description = "Keyed collection of iam policy document definitions"
}

variable "cloudwatch_logs_map" {
  type = map(object({
    log_group = optional(object({
      name                = optional(string)
      name_prefix         = optional(string)
      skip_destroy        = optional(bool)
      log_group_class     = optional(string)
      retention_in_days   = optional(number)
      kms_key_id          = optional(string)
      kms_key_custom_name = optional(string)
      # (Optional) Key in kms_map. Used when kms_key_id is omitted.
      deletion_protection_enabled = optional(bool)
      region                      = optional(string)
      tags                        = optional(map(string))
    }))

    delivery_sources = optional(map(object({
      region                 = optional(string)
      name                   = string
      log_type               = string
      resource_arn           = optional(string)
      cloudfront_custom_name = optional(string)
      # (Optional) Key in cloudfront_map. Used when resource_arn is omitted.
      tags = optional(map(string))
    })), {})

    delivery_destinations = optional(map(object({
      region                    = optional(string)
      name                      = string
      delivery_destination_type = optional(string)
      output_format             = optional(string)
      delivery_destination_configuration = optional(object({
        destination_resource_arn = optional(string)
        # (Optional) Defaults to the selected S3 bucket, or the log group in this entry.
        s3_bucket_custom_name = optional(string)
        # (Optional) Key in s3_map. Used when destination_resource_arn is omitted.
      }))
      tags = optional(map(string))
    })), {})

    deliveries = optional(map(object({
      region                      = optional(string)
      delivery_source_name        = optional(string)
      delivery_source_custom_name = optional(string)
      # (Optional) Key in delivery_sources. Used when delivery_source_name is omitted.
      delivery_destination_arn         = optional(string)
      delivery_destination_custom_name = optional(string)
      # (Optional) Key in delivery_destinations. Used when delivery_destination_arn is omitted.
      field_delimiter = optional(string)
      record_fields   = optional(list(string))
      s3_delivery_configuration = optional(list(object({
        enable_hive_compatible_path = optional(bool)
        suffix_path                 = optional(string)
      })))
      tags = optional(map(string))
    })), {})
  }))

  default     = {}
  description = "Keyed collection of cloudwatch logs delivery definitions. CloudFront delivery sources, destinations and deliveries must use us-east-1."
}

variable "kms_map" {
  type = map(object({
    key = optional(object({
      region                             = optional(string)
      description                        = optional(string)
      key_usage                          = optional(string)
      custom_key_store_id                = optional(string)
      customer_master_key_spec           = optional(string)
      policy                             = optional(string)
      bypass_policy_lockout_safety_check = optional(bool)
      deletion_window_in_days            = optional(number)
      is_enabled                         = optional(bool)
      enable_key_rotation                = optional(bool)
      rotation_period_in_days            = optional(number)
      multi_region                       = optional(bool)
      xks_key_id                         = optional(string)
      tags                               = optional(map(string))
      timeouts = optional(object({
        create = optional(string)
      }))
    }))

    existing_key = optional(object({
      region       = optional(string)
      key_id       = string
      grant_tokens = optional(list(string))
    }))

    aliases = optional(map(object({
      region        = optional(string)
      name          = optional(string)
      name_prefix   = optional(string)
      target_key_id = optional(string)
    })), {})

    key_policy = optional(object({
      # When key_id is omitted, this manages the created key instead of key.policy.
      region          = optional(string)
      key_id          = optional(string)
      policy          = optional(string)
      iam_custom_name = optional(string)
      # (Optional) Key in iam_map. Used when policy is omitted.
      policy_custom_name = optional(string)
      # (Optional) Key in the selected IAM entry's policy_documents.
      bypass_policy_lockout_safety_check = optional(bool)
    }))
  }))

  default     = {}
  description = "Keyed collection of kms key definitions. Key policies can use IAM documents with distribution ARN conditions."
}

variable "waf_v2_map" {
  type = map(object({
    web_acl = optional(object({
      region        = optional(string)
      scope         = string
      description   = optional(string)
      name          = optional(string)
      name_prefix   = optional(string)
      rule_json     = optional(string)
      token_domains = optional(set(string))

      association_config = optional(object({
        request_body = optional(object({
          api_gateway = optional(object({
            default_size_inspection_limit = string
          }))

          app_runner_service = optional(object({
            default_size_inspection_limit = string
          }))

          cloudfront = optional(object({
            default_size_inspection_limit = string
          }))

          cognito_user_pool = optional(object({
            default_size_inspection_limit = string
          }))

          verified_access_instance = optional(object({
            default_size_inspection_limit = string
          }))
        }))
      }))

      captcha_config = optional(object({
        immunity_time_property = optional(object({
          immunity_time = optional(number)
        }))
      }))

      challenge_config = optional(object({
        immunity_time_property = optional(object({
          immunity_time = optional(number)
        }))
      }))

      custom_response_body = optional(set(object({
        key          = string
        content      = string
        content_type = string
      })))

      data_protection_config = optional(object({
        data_protection = optional(list(object({
          action                     = string
          exclude_rate_based_details = optional(bool)
          exclude_rule_match_details = optional(bool)
          field = object({
            field_keys = optional(list(string))
            field_type = string
          })
        })))
      }))

      default_action = object({
        allow = optional(object({
          custom_request_handling = optional(object({
            insert_header = list(object({
              name  = optional(string)
              value = optional(string)
            }))
          }))
        }))

        block = optional(object({
          custom_response = optional(object({
            response_code            = number
            custom_response_body_key = optional(string)

            response_header = optional(list(object({
              name  = optional(string)
              value = optional(string)
            })))
          }))
        }))
      })

      rule = optional(list(object({
        name     = string
        priority = number

        action = optional(object({
          allow = optional(object({
            custom_request_handling = optional(object({
              insert_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          block = optional(object({
            custom_response = optional(object({
              response_code            = number
              custom_response_body_key = optional(string)

              response_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          captcha = optional(object({
            custom_request_handling = optional(object({
              insert_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          challenge = optional(object({
            custom_request_handling = optional(object({
              insert_header = list(object({
                name  = optional(string)
                value = optional(string)
              }))
            }))
          }))

          count = optional(object({
            custom_request_handling = optional(object({
              insert_header = list(object({
                name  = optional(string)
                value = optional(string)
              }))
            }))
          }))
        }))

        captcha_config = optional(object({
          immunity_time_property = optional(object({
            immunity_time = optional(number)
          }))
        }))

        challenge_config = optional(object({
          immunity_time_property = optional(object({
            immunity_time = optional(number)
          }))
        }))

        override_action = optional(object({
          count = optional(object({}))
          none  = optional(object({}))
        }))

        rule_label = optional(set(object({
          name = optional(string)
        })))

        statement = object({
          and_statement = optional(object({
            statement = any
          }))

          asn_match_statement = optional(object({
            asn_list = list(number)
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
          }))

          byte_match_statement = optional(object({
            positional_constraint = string
            search_string         = string

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          geo_match_statement = optional(object({
            country_codes = optional(list(string))
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
          }))

          ip_set_reference_statement = optional(object({
            arn                = optional(string)
            ip_set_custom_name = optional(string)

            ip_set_forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
              position          = string
            }))
          }))

          label_match_statement = optional(object({
            key   = string
            scope = string
          }))

          managed_rule_group_statement = optional(object({
            name        = string
            vendor_name = string
            version     = optional(string)

            rule_action_override = optional(list(object({
              name = string

              action_to_use = object({
                allow = optional(object({

                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = string
                      value = string
                    }))
                  }))
                }))

                block = optional(object({
                  custom_response = optional(object({
                    response_code            = number
                    custom_response_body_key = optional(string)

                    response_header = optional(list(object({
                      name  = optional(string)
                      value = optional(string)
                    })))
                  }))
                }))

                captcha = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                challenge = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                count = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))
              })
            })))

            managed_rule_group_configs = optional(object({
              aws_managed_rules_bot_control_rule_set = optional(object({
                enable_machine_learning = optional(bool)
                inspection_level        = optional(string)
              }))

              aws_managed_rules_acfp_rule_set = optional(object({
                creation_path          = string
                registration_page_path = string
                enable_regex_in_path   = optional(bool)

                request_inspection = optional(object({
                  payload_type = string

                  address_fields = optional(list(object({
                    identifiers = list(string)
                  })), [])

                  email_field = optional(object({
                    identifier = string
                  }))

                  password_field = optional(object({
                    identifier = string
                  }))

                  phone_number_fields = optional(list(object({
                    identifiers = list(string)
                  })), [])

                  username_field = optional(object({
                    identifier = string
                  }))
                }))

                response_inspection = optional(object({
                  body_contains = optional(object({
                    success_strings = list(string)
                    failure_strings = list(string)
                  }))

                  header = optional(object({
                    name           = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  json = optional(object({
                    identifier     = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  status_code = optional(object({
                    success_codes = set(number)
                    failure_codes = set(number)
                  }))
                }))
              }))

              aws_managed_rules_anti_ddos_rule_set = optional(object({
                client_side_action_config = object({
                  challenge = object({
                    exempt_uri_regular_expression = optional(list(object({
                      regex_string = optional(string)
                    })))
                    sensitivity     = optional(string)
                    usage_of_action = string
                  })
                })
                sensitivity_to_block = optional(string)
              }))

              aws_managed_rules_atp_rule_set = optional(object({
                login_path           = string
                enable_regex_in_path = optional(bool)

                request_inspection = optional(object({
                  payload_type = string

                  password_field = optional(object({
                    identifier = string
                  }))

                  username_field = optional(object({
                    identifier = string
                  }))
                }))

                response_inspection = optional(object({
                  body_contains = optional(object({
                    success_strings = list(string)
                    failure_strings = list(string)
                  }))

                  header = optional(object({
                    name           = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  json = optional(object({
                    identifier     = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  status_code = optional(object({
                    success_codes = set(number)
                    failure_codes = set(number)
                  }))
                }))
              }))

              login_path = optional(string)
              # (Optional, Deprecated) Login endpoint path. Use aws_managed_rules_atp_rule_set.login_path instead.
              payload_type = optional(string)
              # (Optional, Deprecated) Login request payload type. Use aws_managed_rules_atp_rule_set.request_inspection.payload_type instead.

              password_field = optional(object({
                # (Optional, Deprecated) Login password field. Use aws_managed_rules_atp_rule_set.request_inspection.password_field instead.
                identifier = string
              }))

              username_field = optional(object({
                # (Optional, Deprecated) Login username field. Use aws_managed_rules_atp_rule_set.request_inspection.username_field instead.
                identifier = string
              }))
            }))

            scope_down_statement = optional(any)
          }))

          not_statement = optional(object({
            statement = any
          }))

          or_statement = optional(object({
            statement = any
          }))

          rate_based_statement = optional(object({
            limit                 = number
            aggregate_key_type    = optional(string)
            evaluation_window_sec = optional(number)
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
            scope_down_statement = optional(any)

            custom_key = optional(list(object({
              asn          = optional(object({}))
              forwarded_ip = optional(object({}))
              http_method  = optional(object({}))
              ip           = optional(object({}))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              cookie = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              header = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              label_namespace = optional(object({
                namespace = optional(string)
              }))

              query_argument = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              query_string = optional(object({
                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              uri_path = optional(object({
                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))
            })))
          }))

          regex_match_statement = optional(object({
            regex_string = string

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          regex_pattern_set_reference_statement = optional(object({
            arn                           = optional(string)
            regex_pattern_set_custom_name = optional(string)
            # (Optional) Key in regex_pattern_sets. Used when arn is omitted.

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          rule_group_reference_statement = optional(object({
            arn = string

            rule_action_override = optional(list(object({
              name = string

              action_to_use = object({
                allow = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = string
                      value = string
                    }))
                  }))
                }))

                block = optional(object({
                  custom_response = optional(object({
                    response_code            = number
                    custom_response_body_key = optional(string)

                    response_header = optional(list(object({
                      name  = optional(string)
                      value = optional(string)
                    })))
                  }))
                }))

                captcha = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                challenge = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                count = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))
              })
            })))
          }))

          size_constraint_statement = optional(object({
            comparison_operator = string
            size                = number

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          sqli_match_statement = optional(object({
            sensitivity_level = optional(string)

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string
                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          xss_match_statement = optional(object({
            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))
        })

        visibility_config = object({
          cloudwatch_metrics_enabled = bool
          metric_name                = string
          sampled_requests_enabled   = bool
        })
      })), [])

      visibility_config = object({
        cloudwatch_metrics_enabled = bool
        metric_name                = string
        sampled_requests_enabled   = bool
      })

      tags = optional(map(string))
    }))

    web_acl_logging_configuration = optional(object({
      region                  = optional(string)
      resource_arn            = optional(string)
      log_destination_configs = set(string)

      logging_filter = optional(object({
        default_behavior = string
        filter = set(object({
          behavior    = string
          requirement = string
          condition = set(object({
            action_condition = optional(object({
              action = string
            }))
            label_name_condition = optional(object({
              label_name = string
            }))
          }))
        }))
      }))

      redacted_fields = optional(list(object({
        method       = optional(object({}))
        query_string = optional(object({}))
        single_header = optional(object({
          name = string
        }))
        uri_path = optional(object({}))
      })))
    }))

    ip_sets = optional(map(object({
      region             = optional(string)
      addresses          = optional(set(string))
      description        = optional(string)
      ip_address_version = string
      name               = optional(string)
      name_prefix        = optional(string)
      scope              = string
      tags               = optional(map(string))
    })), {})

    regex_pattern_sets = optional(map(object({
      region      = optional(string)
      description = optional(string)
      name        = optional(string)
      name_prefix = optional(string)
      regular_expression = optional(set(object({
        regex_string = string
      })))
      scope = string
      tags  = optional(map(string))
    })), {})
  }))

  default     = {}
  description = "Keyed collection of waf_v2 definitions. CloudFront web ACLs and their IP sets must use CLOUDFRONT scope in us-east-1."
}

variable "cloudwatch_map" {
  type = map(object({
    metric_alarms = optional(map(object({
      alarm_name             = string
      comparison_operator    = optional(string)
      evaluation_periods     = optional(number)
      evaluation_interval    = optional(number)
      metric_name            = optional(string)
      namespace              = optional(string)
      period                 = optional(number)
      statistic              = optional(string)
      threshold              = optional(number)
      threshold_metric_id    = optional(string)
      actions_enabled        = optional(bool)
      alarm_actions          = optional(list(string), [])
      alarm_description      = optional(string)
      datapoints_to_alarm    = optional(number)
      dimensions             = optional(map(string))
      cloudfront_custom_name = optional(string)
      # (Optional) Key in cloudfront_map. Used when dimensions.DistributionId is omitted.
      insufficient_data_actions             = optional(list(string), [])
      ok_actions                            = optional(list(string), [])
      unit                                  = optional(string)
      extended_statistic                    = optional(string)
      treat_missing_data                    = optional(string)
      evaluate_low_sample_count_percentiles = optional(string)

      evaluation_criteria = optional(object({
        promql_criteria = object({
          query           = string
          pending_period  = optional(number)
          recovery_period = optional(number)
        })
      }))

      # Topic keys in sns_map, added to the corresponding explicit action ARNs.
      topic_custom_names = optional(object({
        ok_actions                = optional(list(string), [])
        alarm_actions             = optional(list(string), [])
        insufficient_data_actions = optional(list(string), [])
      }))

      metric_query = optional(list(object({
        id          = string
        account_id  = optional(string)
        expression  = optional(string)
        label       = optional(string)
        period      = optional(number)
        return_data = optional(bool)

        metric = optional(object({
          dimensions             = optional(map(string))
          cloudfront_custom_name = optional(string)
          # (Optional) Key in cloudfront_map. Used when dimensions.DistributionId is omitted.
          metric_name = string
          namespace   = optional(string)
          period      = number
          stat        = string
          unit        = optional(string)
        }))
      })), [])

      tags   = optional(map(string))
      region = optional(string)
    })), {})

    composite_alarms = optional(map(object({
      actions_enabled = optional(bool)

      actions_suppressor = optional(object({
        alarm            = string
        extension_period = number
        wait_period      = number
      }))

      # Topic keys in sns_map, added to the corresponding explicit action ARNs.
      topic_custom_names = optional(object({
        ok_actions                = optional(list(string), [])
        alarm_actions             = optional(list(string), [])
        insufficient_data_actions = optional(list(string), [])
      }))

      alarm_name                = string
      alarm_rule                = string
      alarm_actions             = optional(list(string))
      alarm_description         = optional(string)
      insufficient_data_actions = optional(list(string))
      ok_actions                = optional(list(string))
      tags                      = optional(map(string))
      region                    = optional(string)
    })), {})
  }))

  default     = {}
  description = "Keyed collection of cloudwatch alarm definitions. CloudFront distribution metrics use us-east-1, namespace AWS/CloudFront and the Region = Global dimension."
}

variable "sns_map" {
  type = map(object({
    topic = optional(object({
      region          = optional(string)
      name            = optional(string)
      name_prefix     = optional(string)
      display_name    = optional(string)
      policy          = optional(string)
      iam_custom_name = optional(string)
      # (Optional) Key in iam_map. Used when policy is omitted.
      policy_custom_name = optional(string)
      # (Optional) Key in the selected IAM entry's policy_documents.
      delivery_policy                          = optional(string)
      application_success_feedback_role_arn    = optional(string)
      application_success_feedback_sample_rate = optional(number)
      application_failure_feedback_role_arn    = optional(string)
      http_success_feedback_role_arn           = optional(string)
      http_success_feedback_sample_rate        = optional(number)
      http_failure_feedback_role_arn           = optional(string)
      kms_master_key_id                        = optional(string)
      kms_master_key_custom_name               = optional(string)
      # (Optional) Key in kms_map. Used when kms_master_key_id is omitted.
      signature_version                     = optional(number)
      tracing_config                        = optional(string)
      fifo_topic                            = optional(bool)
      fifo_throughput_scope                 = optional(string)
      archive_policy                        = optional(string)
      content_based_deduplication           = optional(bool)
      lambda_success_feedback_role_arn      = optional(string)
      lambda_success_feedback_sample_rate   = optional(number)
      lambda_failure_feedback_role_arn      = optional(string)
      sqs_success_feedback_role_arn         = optional(string)
      sqs_success_feedback_sample_rate      = optional(number)
      sqs_failure_feedback_role_arn         = optional(string)
      firehose_success_feedback_role_arn    = optional(string)
      firehose_success_feedback_sample_rate = optional(number)
      firehose_failure_feedback_role_arn    = optional(string)
      tags                                  = optional(map(string))
    }))

    policy = optional(object({
      # When arn is omitted, this manages the created topic instead of topic.policy.
      region          = optional(string)
      arn             = optional(string)
      policy          = optional(string)
      iam_custom_name = optional(string)
      # (Optional) Key in iam_map. Used when policy is omitted.
      policy_custom_name = optional(string)
      # (Optional) Key in the selected IAM entry's policy_documents.
    }))

    subscriptions = optional(map(object({
      region                          = optional(string)
      topic_arn                       = optional(string)
      endpoint                        = string
      protocol                        = string
      subscription_role_arn           = optional(string)
      confirmation_timeout_in_minutes = optional(number)
      delivery_policy                 = optional(string)
      endpoint_auto_confirms          = optional(bool)
      filter_policy                   = optional(string)
      filter_policy_scope             = optional(string)
      raw_message_delivery            = optional(bool)
      redrive_policy                  = optional(string)
      replay_policy                   = optional(string)
    })), {})
  }))

  default     = {}
  description = "Keyed collection of sns notification definitions. Encrypted alarm topics require a customer managed key policy permitting CloudWatch."
}
