output "cloudfront_distribution_ids" {
  value       = module.cloudfront.cloudfront_distribution_ids
  description = "Identifier for the distribution. For example: EDFDVBD632BHDS5."
}

output "cloudfront_distribution_arns" {
  value       = module.cloudfront.cloudfront_distribution_arns
  description = "ARN for the distribution. For example: arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS5, where 123456789012 is your AWS account ID."
}

output "cloudfront_distribution_caller_references" {
  value       = module.cloudfront.cloudfront_distribution_caller_references
  description = "Internal value used by CloudFront to allow future updates to the distribution configuration."
}

output "cloudfront_distribution_statuses" {
  value       = module.cloudfront.cloudfront_distribution_statuses
  description = "Current status of the distribution. Deployed if the distribution's information is fully propagated throughout the Amazon CloudFront system."
}

output "cloudfront_distribution_tags_all" {
  value       = module.cloudfront.cloudfront_distribution_tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "cloudfront_distribution_trusted_key_groups_enabled" {
  value       = module.cloudfront.cloudfront_distribution_trusted_key_groups_enabled
  description = "true if any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies."
}

output "cloudfront_distribution_trusted_key_groups_items_key_group_ids" {
  value       = module.cloudfront.cloudfront_distribution_trusted_key_groups_items_key_group_ids
  description = "ID of the key group that contains the public keys."
}

output "cloudfront_distribution_trusted_key_groups_items_key_pair_ids" {
  value       = module.cloudfront.cloudfront_distribution_trusted_key_groups_items_key_pair_ids
  description = "Set of CloudFront key pair IDs."
}

output "cloudfront_distribution_trusted_signers_enabled" {
  value       = module.cloudfront.cloudfront_distribution_trusted_signers_enabled
  description = "true if any of the AWS accounts listed as trusted signers have active CloudFront key pairs"
}

output "cloudfront_distribution_trusted_signers_items_aws_account_numbers" {
  value       = module.cloudfront.cloudfront_distribution_trusted_signers_items_aws_account_numbers
  description = " AWS account ID or self"
}

output "cloudfront_distribution_trusted_signers_items_key_pair_ids" {
  value       = module.cloudfront.cloudfront_distribution_trusted_signers_items_key_pair_ids
  description = "Set of active CloudFront key pairs associated with the signer account"
}

output "cloudfront_distribution_domain_names" {
  value       = module.cloudfront.cloudfront_distribution_domain_names
  description = "Domain name corresponding to the distribution. For example: d604721fxaaqy9.cloudfront.net."
}

output "cloudfront_distribution_last_modified_times" {
  value       = module.cloudfront.cloudfront_distribution_last_modified_times
  description = "Date and time the distribution was last modified."
}

output "cloudfront_distribution_logging_v1_enabled" {
  value       = module.cloudfront.cloudfront_distribution_logging_v1_enabled
  description = "Whether legacy CloudFront standard logging is enabled."
}

output "cloudfront_distribution_in_progress_validation_batches" {
  value       = module.cloudfront.cloudfront_distribution_in_progress_validation_batches
  description = "Number of invalidation batches currently in progress."
}

output "cloudfront_distribution_etags" {
  value       = module.cloudfront.cloudfront_distribution_etags
  description = "Current version of the distribution's information. For example: E2QWRUHAPOMQZL."
}

output "cloudfront_distribution_hosted_zone_ids" {
  value       = module.cloudfront.cloudfront_distribution_hosted_zone_ids
  description = "CloudFront Route 53 zone ID that can be used to route an Alias Resource Record Set to. This attribute is simply an alias for the zone ID Z2FDTNDATAQYW2."
}

output "cloudfront_origin_access_control_arns" {
  value       = module.cloudfront.cloudfront_origin_access_control_arns
  description = "ARNs of the origin access controls."
}

output "cloudfront_origin_access_control_ids" {
  value       = module.cloudfront.cloudfront_origin_access_control_ids
  description = "Identifiers of the origin access controls."
}

output "cloudfront_origin_access_control_etags" {
  value       = module.cloudfront.cloudfront_origin_access_control_etags
  description = "Current versions of the origin access controls."
}

output "cloudfront_cache_policy_arns" {
  value       = module.cloudfront.cloudfront_cache_policy_arns
  description = "ARNs of the cache policies."
}

output "cloudfront_cache_policy_etags" {
  value       = module.cloudfront.cloudfront_cache_policy_etags
  description = "Current versions of the cache policies."
}

output "cloudfront_cache_policy_ids" {
  value       = module.cloudfront.cloudfront_cache_policy_ids
  description = "Identifiers of the cache policies."
}

output "cloudfront_origin_request_policy_arns" {
  value       = module.cloudfront.cloudfront_origin_request_policy_arns
  description = "ARNs of the origin request policies."
}

output "cloudfront_origin_request_policy_etags" {
  value       = module.cloudfront.cloudfront_origin_request_policy_etags
  description = "Current versions of the origin request policies."
}

output "cloudfront_origin_request_policy_ids" {
  value       = module.cloudfront.cloudfront_origin_request_policy_ids
  description = "Identifiers of the origin request policies."
}

output "cloudfront_response_headers_policy_arns" {
  value       = module.cloudfront.cloudfront_response_headers_policy_arns
  description = "ARNs of the response headers policies."
}

output "cloudfront_response_headers_policy_etags" {
  value       = module.cloudfront.cloudfront_response_headers_policy_etags
  description = "Current versions of the response headers policies."
}

output "cloudfront_response_headers_policy_ids" {
  value       = module.cloudfront.cloudfront_response_headers_policy_ids
  description = "Identifiers of the response headers policies."
}

output "cloudfront_function_arns" {
  value       = module.cloudfront.cloudfront_function_arns
  description = "ARNs of the CloudFront functions."
}

output "cloudfront_function_etags" {
  value       = module.cloudfront.cloudfront_function_etags
  description = "ETag hashes of the DEVELOPMENT stages of the CloudFront functions."
}

output "cloudfront_function_live_stage_etags" {
  value       = module.cloudfront.cloudfront_function_live_stage_etags
  description = "ETag hashes of the LIVE stages of the CloudFront functions."
}

output "cloudfront_function_statuses" {
  value       = module.cloudfront.cloudfront_function_statuses
  description = "Statuses of the CloudFront functions."
}

output "cloudfront_function_tags_all" {
  value       = module.cloudfront.cloudfront_function_tags_all
  description = "Maps of tags assigned to the CloudFront functions, including inherited provider default tags."
}

output "cloudfront_vpc_origin_arns" {
  value       = module.cloudfront.cloudfront_vpc_origin_arns
  description = "ARNs of the VPC origins."
}

output "cloudfront_vpc_origin_etags" {
  value       = module.cloudfront.cloudfront_vpc_origin_etags
  description = "Current versions of the VPC origins."
}

output "cloudfront_vpc_origin_ids" {
  value       = module.cloudfront.cloudfront_vpc_origin_ids
  description = "Identifiers of the VPC origins."
}

output "cloudfront_vpc_origin_tags_all" {
  value       = module.cloudfront.cloudfront_vpc_origin_tags_all
  description = "Maps of tags assigned to the VPC origins, including inherited provider default tags."
}

output "cloudfront_monitoring_subscription_ids" {
  value       = module.cloudfront.cloudfront_monitoring_subscription_ids
  description = "IDs of the CloudFront monitoring subscriptions, which correspond to the distribution IDs."
}

output "acm_certificate_ids" {
  value = { for key, id in module.acm_certificate.acm_certificate_ids :
    key => lookup(merge({}, [
      for validation_key, acm in var.acm_map : {
        "${acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : validation_key}" = module.acm_certificate_validation.acm_certificate_validation_arns[validation_key]
      }
      if try(acm.certificate_validation.wait_for_validation, false) && try(acm.certificate_validation.certificate_arn, null) == null
    ]...), key, id)
  }
  description = "The ID of the certificate"
}

output "acm_certificate_arns" {
  value = { for key, arn in module.acm_certificate.acm_certificate_arns :
    key => lookup(merge({}, [
      for validation_key, acm in var.acm_map : {
        "${acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : validation_key}" = module.acm_certificate_validation.acm_certificate_validation_arns[validation_key]
      }
      if try(acm.certificate_validation.wait_for_validation, false) && try(acm.certificate_validation.certificate_arn, null) == null
    ]...), key, arn)
  }
  description = "The ARN of the certificate"
}

output "acm_certificate_regions" {
  value       = module.acm_certificate.acm_certificate_regions
  description = "Region where the certificate is managed."
}

output "acm_certificate_domain_names" {
  value       = module.acm_certificate.acm_certificate_domain_names
  description = "The domain name for which the certificate is issued"
}

output "acm_certificate_domain_validation_options" {
  value       = module.acm_certificate.acm_certificate_domain_validation_options
  description = "Set of domain validation objects which can be used to complete certificate validation. Can have more than one element, e.g., if SANs are defined. Only set if DNS-validation was used."
}

output "acm_certificate_not_after" {
  value       = module.acm_certificate.acm_certificate_not_after
  description = "Expiration date and time of the certificate."
}

output "acm_certificate_not_before" {
  value       = module.acm_certificate.acm_certificate_not_before
  description = "Start of the validity period of the certificate."
}

output "acm_certificate_pending_renewal" {
  value       = module.acm_certificate.acm_certificate_pending_renewal
  description = "Whether a private certificate eligible for managed renewal is within the early renewal period."
}

output "acm_certificate_renewal_eligibility" {
  value       = module.acm_certificate.acm_certificate_renewal_eligibility
  description = "Whether the certificate is eligible for managed renewal."
}

output "acm_certificate_renewal_summary" {
  value       = module.acm_certificate.acm_certificate_renewal_summary
  description = "Information about the status of ACM's managed renewal for the certificate."
}

output "acm_certificate_statuses" {
  value       = module.acm_certificate.acm_certificate_statuses
  description = "Status of the certificate."
}

output "acm_certificate_tags_all" {
  value       = module.acm_certificate.acm_certificate_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "acm_certificate_types" {
  value       = module.acm_certificate.acm_certificate_types
  description = "Source of the certificate."
}

output "acm_certificate_validation_ids" {
  value       = module.acm_certificate_validation.acm_certificate_validation_ids
  description = "The time at which the certificate was issued"
}

output "acm_certificate_validation_arns" {
  value       = module.acm_certificate_validation.acm_certificate_validation_arns
  description = "The ARN of the validated certificate."
}

output "acm_certificate_validation_emails" {
  value       = module.acm_certificate.acm_certificate_validation_emails
  description = "A list of addresses that received a validation E-Mail. Only set if EMAIL-validation was used."
}

output "acm_existing_certificate_ids" {
  value       = module.acm_certificate.acm_existing_certificate_ids
  description = "The ID of the existing certificate."
}

output "acm_existing_certificate_arns" {
  value       = module.acm_certificate.acm_existing_certificate_arns
  description = "The ARN of the existing certificate."
}

output "acm_existing_certificate_regions" {
  value       = module.acm_certificate.acm_existing_certificate_regions
  description = "Region where the existing certificate is managed."
}

output "acm_existing_certificate_domains" {
  value       = module.acm_certificate.acm_existing_certificate_domains
  description = "The domain of the existing certificate."
}

output "acm_existing_certificates" {
  value       = module.acm_certificate.acm_existing_certificates
  description = "The existing ACM-issued certificate."
}

output "acm_existing_certificate_chains" {
  value       = module.acm_certificate.acm_existing_certificate_chains
  description = "Certificates forming the existing certificate's chain of trust."
}

output "acm_existing_certificate_statuses" {
  value       = module.acm_certificate.acm_existing_certificate_statuses
  description = "Status of the existing certificate."
}

output "acm_existing_certificate_tags" {
  value       = module.acm_certificate.acm_existing_certificate_tags
  description = "Tags assigned to the existing certificate."
}

output "route53_certificate_validation_record_names" {
  value       = module.route53_certificate_validation.route53_record_names
  description = "The name of the record."
}

output "route53_certificate_validation_record_fqdns" {
  value       = module.route53_certificate_validation.route53_record_fqdns
  description = "FQDN built using the zone domain and name."
}

output "route53_record_names" {
  value       = module.route53.route53_record_names
  description = "The name of the record."
}

output "route53_record_fqdns" {
  value       = module.route53.route53_record_fqdns
  description = "FQDN built using the zone domain and name."
}

output "s3_bucket_ids" {
  value       = module.s3.s3_bucket_ids
  description = "The name of the bucket."
}

output "s3_bucket_arns" {
  value       = module.s3.s3_bucket_arns
  description = "The ARN of the bucket. Will be of format arn:aws:s3:::bucketname."
}

output "s3_bucket_domain_names" {
  value       = module.s3.s3_bucket_domain_names
  description = "The bucket domain name. Will be of format bucketname.s3.amazonaws.com."
}

output "s3_bucket_regional_domain_names" {
  value       = module.s3.s3_bucket_regional_domain_names
  description = "The bucket region-specific domain name. The bucket domain name including the region name, please refer here for format. Note: The AWS CloudFront allows specifying S3 region-specific endpoint when creating S3 origin, it will prevent redirect issues from CloudFront to S3 Origin URL."
}

output "s3_bucket_namespaces" {
  value       = module.s3.s3_bucket_namespaces
  description = "The namespace of the bucket."
}

output "s3_bucket_hosted_zone_ids" {
  value       = module.s3.s3_bucket_hosted_zone_ids
  description = "The Route 53 Hosted Zone ID for this bucket's region."
}

output "s3_bucket_regions" {
  value       = module.s3.s3_bucket_regions
  description = "The AWS region this bucket resides in."
}

output "s3_bucket_tags_all" {
  value       = module.s3.s3_bucket_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "s3_cors_configuration_ids" {
  value       = module.s3.s3_cors_configuration_ids
  description = "The bucket or bucket and expected_bucket_owner separated by a comma (,) if the latter is provided."
}

output "s3_lifecycle_configuration_ids" {
  value       = module.s3.s3_lifecycle_configuration_ids
  description = "The bucket or bucket and expected_bucket_owner separated by a comma (,) if the latter is provided."
}

output "s3_ownership_controls_ids" {
  value       = module.s3.s3_ownership_controls_ids
  description = "S3 Bucket name."
}

output "s3_bucket_policies" {
  value       = module.s3_bucket_policy.s3_bucket_policies
  description = "The policy of the bucket."
}

output "s3_public_access_block_ids" {
  value       = module.s3.s3_public_access_block_ids
  description = "Name of the S3 bucket the configuration is attached to"
}

output "s3_server_side_encryption_configuration_ids" {
  value       = module.s3.s3_server_side_encryption_configuration_ids
  description = "The bucket or bucket and expected_bucket_owner separated by a comma (,) if the latter is provided."
}

output "s3_versioning_ids" {
  value       = module.s3.s3_versioning_ids
  description = "The name of the bucket."
}

output "iam_policy_document_ids" {
  value       = module.iam.iam_policy_document_ids
  description = "The iam policy document id."
}

output "iam_policy_document_jsons" {
  value       = module.iam.iam_policy_document_jsons
  description = "Standard JSON policy document rendered based on the arguments above."
}

output "cloudwatch_logs_log_group_arns" {
  value       = module.cloudwatch_logs.cloudwatch_logs_log_group_arns
  description = "The Amazon Resource Name (ARN) specifying the log group. Any :* suffix added by the API, denoting all CloudWatch Log Streams under the CloudWatch Log Group, is removed for greater compatibility with other AWS services that do not accept the suffix."
}

output "cloudwatch_logs_log_group_names" {
  value       = module.cloudwatch_logs.cloudwatch_logs_log_group_names
  description = "The name of the log group."
}

output "cloudwatch_logs_log_group_tags_all" {
  value       = module.cloudwatch_logs.cloudwatch_logs_log_group_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "cloudwatch_logs_delivery_source_arns" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_source_arns
  description = "The Amazon Resource Names (ARNs) of the delivery sources."
}

output "cloudwatch_logs_delivery_source_names" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_source_names
  description = "The names of the delivery sources."
}

output "cloudwatch_logs_delivery_source_services" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_source_services
  description = "The AWS services sending logs."
}

output "cloudwatch_logs_delivery_source_tags_all" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_source_tags_all
  description = "Tags assigned to the delivery sources, including provider default tags."
}

output "cloudwatch_logs_delivery_destination_arns" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_destination_arns
  description = "The Amazon Resource Names (ARNs) of the delivery destinations."
}

output "cloudwatch_logs_delivery_destination_names" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_destination_names
  description = "The names of the delivery destinations."
}

output "cloudwatch_logs_delivery_destination_tags_all" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_destination_tags_all
  description = "Tags assigned to the delivery destinations, including provider default tags."
}

output "cloudwatch_logs_delivery_arns" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_arns
  description = "The Amazon Resource Names (ARNs) of the deliveries."
}

output "cloudwatch_logs_delivery_ids" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_ids
  description = "The unique IDs of the deliveries."
}

output "cloudwatch_logs_delivery_tags_all" {
  value       = module.cloudwatch_logs.cloudwatch_logs_delivery_tags_all
  description = "Tags assigned to the deliveries, including provider default tags."
}

output "kms_key_arns" {
  value       = module.kms.kms_key_arns
  description = "The Amazon Resource Name (ARN) of the key."
}

output "kms_key_ids" {
  value       = module.kms.kms_key_ids
  description = "The globally unique identifier for the key."
}

output "kms_key_tags_all" {
  value       = module.kms.kms_key_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "kms_alias_arns" {
  value       = module.kms.kms_alias_arns
  description = "The Amazon Resource Name (ARN) of the key alias."
}

output "kms_alias_target_key_arns" {
  value       = module.kms.kms_alias_target_key_arns
  description = "The Amazon Resource Name (ARN) of the target key identifier."
}

output "kms_key_regions" {
  value       = module.kms.kms_key_regions
  description = "Regions where the keys are managed."
}

output "kms_key_policies" {
  value       = merge(module.kms.kms_key_policies, module.kms_key_policy.kms_key_policies)
  description = "Map of key policy JSON documents."
}

output "kms_key_specs" {
  value       = module.kms.kms_key_specs
  description = "Types of key material."
}

output "kms_key_usages" {
  value       = module.kms.kms_key_usages
  description = "Permitted cryptographic uses of the keys."
}

output "kms_key_states" {
  value       = module.kms.kms_key_states
  description = "States of imported and existing keys."
}

output "kms_alias_names" {
  value       = module.kms.kms_alias_names
  description = "Names of the key aliases."
}

output "kms_alias_name_prefixes" {
  value       = module.kms.kms_alias_name_prefixes
  description = "Prefixes used to generate the alias names."
}

output "kms_alias_target_key_ids" {
  value       = module.kms.kms_alias_target_key_ids
  description = "Identifiers of the keys associated with the aliases."
}

output "kms_alias_regions" {
  value       = module.kms.kms_alias_regions
  description = "Regions where the aliases are managed."
}

output "kms_existing_key_ids" {
  value       = module.kms.kms_existing_key_ids
  description = "The unique identifier of the resource."
}

output "kms_existing_key_arns" {
  value       = module.kms.kms_existing_key_arns
  description = "The Amazon Resource Name (ARN) of the key."
}

output "kms_existing_key_regions" {
  value       = module.kms.kms_existing_key_regions
  description = "Region where the resource is managed."
}

output "kms_existing_key_aws_account_ids" {
  value       = module.kms.kms_existing_key_aws_account_ids
  description = "AWS account that owns the key."
}

output "kms_existing_key_cloud_hsm_cluster_ids" {
  value       = module.kms.kms_existing_key_cloud_hsm_cluster_ids
  description = "CloudHSM cluster containing the key material."
}

output "kms_existing_key_creation_dates" {
  value       = module.kms.kms_existing_key_creation_dates
  description = "Creation date of the key."
}

output "kms_existing_key_custom_key_store_ids" {
  value       = module.kms.kms_existing_key_custom_key_store_ids
  description = "ID of the custom key store containing the key."
}

output "kms_existing_key_customer_master_key_specs" {
  value       = module.kms.kms_existing_key_customer_master_key_specs
  description = "Type of key material."
}

output "kms_existing_key_deletion_dates" {
  value       = module.kms.kms_existing_key_deletion_dates
  description = "Scheduled deletion date of the key."
}

output "kms_existing_key_descriptions" {
  value       = module.kms.kms_existing_key_descriptions
  description = "Description of the key."
}

output "kms_existing_key_enabled" {
  value       = module.kms.kms_existing_key_enabled
  description = "Whether the key is enabled."
}

output "kms_existing_key_expiration_models" {
  value       = module.kms.kms_existing_key_expiration_models
  description = "Whether the imported key material expires."
}

output "kms_existing_key_managers" {
  value       = module.kms.kms_existing_key_managers
  description = "Manager of the key."
}

output "kms_existing_key_specs" {
  value       = module.kms.kms_existing_key_specs
  description = "Type of key material."
}

output "kms_existing_key_states" {
  value       = module.kms.kms_existing_key_states
  description = "The current state of the key."
}

output "kms_existing_key_usages" {
  value       = module.kms.kms_existing_key_usages
  description = "Permitted cryptographic use of the key."
}

output "kms_existing_key_multi_region" {
  value       = module.kms.kms_existing_key_multi_region
  description = "Whether the key is a multi-Region key."
}

output "kms_existing_key_multi_region_configurations" {
  value       = module.kms.kms_existing_key_multi_region_configurations
  description = "Primary and replica configuration of the multi-Region key."
}

output "kms_existing_key_origins" {
  value       = module.kms.kms_existing_key_origins
  description = "Origin of the key material."
}

output "kms_existing_key_pending_deletion_window_in_days" {
  value       = module.kms.kms_existing_key_pending_deletion_window_in_days
  description = "Waiting period before deleting a multi-Region primary key."
}

output "kms_existing_key_valid_to" {
  value       = module.kms.kms_existing_key_valid_to
  description = "Expiration time of the imported key material."
}

output "kms_existing_key_xks_key_configurations" {
  value       = module.kms.kms_existing_key_xks_key_configurations
  description = "Configuration of the external key store key."
}

output "waf_v2_ip_set_arns" {
  value       = module.waf_v2.waf_v2_ip_set_arns
  description = "ARNs of the WAFv2 IP sets."
}

output "waf_v2_ip_set_ids" {
  value       = module.waf_v2.waf_v2_ip_set_ids
  description = "IDs of the WAFv2 IP sets."
}

output "waf_v2_ip_set_lock_tokens" {
  value       = module.waf_v2.waf_v2_ip_set_lock_tokens
  description = "Optimistic locking tokens of the WAFv2 IP sets."
}

output "waf_v2_ip_set_tags_all" {
  value       = module.waf_v2.waf_v2_ip_set_tags_all
  description = "Maps of tags assigned to the IP sets, including those inherited from the provider default_tags configuration block."
}

output "waf_v2_regex_pattern_set_arns" {
  value       = module.waf_v2.waf_v2_regex_pattern_set_arns
  description = "ARNs of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_ids" {
  value       = module.waf_v2.waf_v2_regex_pattern_set_ids
  description = "IDs of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_lock_tokens" {
  value       = module.waf_v2.waf_v2_regex_pattern_set_lock_tokens
  description = "Optimistic locking tokens of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_tags_all" {
  value       = module.waf_v2.waf_v2_regex_pattern_set_tags_all
  description = "Maps of tags assigned to the regex pattern sets, including those inherited from the provider default_tags configuration block."
}

output "waf_v2_web_acl_application_integration_urls" {
  value       = module.waf_v2.waf_v2_web_acl_application_integration_urls
  description = "The URL to use in SDK integrations with managed rule groups."
}

output "waf_v2_web_acl_arns" {
  value       = module.waf_v2.waf_v2_web_acl_arns
  description = "The ARN of the WAF WebACL."
}

output "waf_v2_web_acl_capacities" {
  value       = module.waf_v2.waf_v2_web_acl_capacities
  description = "Web ACL capacity units (WCUs) currently being used by this web ACL."
}

output "waf_v2_web_acl_ids" {
  value       = module.waf_v2.waf_v2_web_acl_ids
  description = "The ID of the WAF WebACL."
}

output "waf_v2_web_acl_lock_tokens" {
  value       = module.waf_v2.waf_v2_web_acl_lock_tokens
  description = "Optimistic locking tokens of the WAF WebACLs."
}

output "waf_v2_web_acl_names" {
  value       = module.waf_v2.waf_v2_web_acl_names
  description = "Names of the WAF WebACLs."
}

output "waf_v2_web_acl_logging_configuration_ids" {
  value       = module.waf_v2.waf_v2_web_acl_logging_configuration_ids
  description = "ARNs of the Web ACLs with logging configured."
}

output "waf_v2_web_acl_tags_all" {
  value       = module.waf_v2.waf_v2_web_acl_tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "cloudwatch_metric_alarm_arns" {
  value       = module.cloudwatch.cloudwatch_metric_alarm_arns
  description = "The ARN of the CloudWatch Metric Alarm."
}

output "cloudwatch_metric_alarm_ids" {
  value       = module.cloudwatch.cloudwatch_metric_alarm_ids
  description = "The ID of the CloudWatch Metric Alarm."
}

output "cloudwatch_metric_alarm_tags_all" {
  value       = module.cloudwatch.cloudwatch_metric_alarm_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "cloudwatch_composite_alarm_arns" {
  value       = module.cloudwatch.cloudwatch_composite_alarm_arns
  description = "The ARN of the composite alarm."
}

output "cloudwatch_composite_alarm_ids" {
  value       = module.cloudwatch.cloudwatch_composite_alarm_ids
  description = "The ID of the composite alarm resource, which is equivalent to its alarm_name."
}

output "cloudwatch_composite_alarm_tags_all" {
  value       = module.cloudwatch.cloudwatch_composite_alarm_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "sns_topic_ids" {
  value       = module.sns.sns_topic_ids
  description = "The ARN of the SNS topic"
}

output "sns_topic_arns" {
  value       = module.sns.sns_topic_arns
  description = "The ARN of the SNS topic, as a more obvious property (clone of id)"
}

output "sns_topic_names" {
  value       = module.sns.sns_topic_names
  description = "The name of the SNS topic"
}

output "sns_topic_beginning_archive_times" {
  value       = module.sns.sns_topic_beginning_archive_times
  description = "The oldest timestamp at which a FIFO topic subscriber can start a replay."
}

output "sns_topic_owners" {
  value       = module.sns.sns_topic_owners
  description = "The AWS Account ID of the SNS topic owner"
}

output "sns_topic_tags_all" {
  value       = module.sns.sns_topic_tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block"
}

output "sns_policy_owners" {
  value       = module.sns.sns_policy_owners
  description = "The AWS Account ID of the SNS topic owner"
}

output "sns_subscription_arns" {
  value       = module.sns.sns_subscription_arns
  description = "ARN of the subscription"
}

output "sns_subscription_confirmation_was_authenticated" {
  value       = module.sns.sns_subscription_confirmation_was_authenticated
  description = "Whether the subscription confirmation request was authenticated"
}

output "sns_subscription_ids" {
  value       = module.sns.sns_subscription_ids
  description = "ARN of the subscription"
}

output "sns_subscription_owner_ids" {
  value       = module.sns.sns_subscription_owner_ids
  description = "AWS account ID of the subscription's owner"
}

output "sns_subscription_pending_confirmations" {
  value       = module.sns.sns_subscription_pending_confirmations
  description = "Whether the subscription has not been confirmed"
}
