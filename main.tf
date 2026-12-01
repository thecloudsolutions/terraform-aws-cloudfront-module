module "cloudfront" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-cloudfront-component.git?ref=main"

  cloudfront_map = { for key, cloudfront in var.cloudfront_map :
    key => merge(cloudfront,
      {
        distribution = merge(cloudfront.distribution,
          {
            web_acl_id = cloudfront.distribution.web_acl_id != null ? cloudfront.distribution.web_acl_id : cloudfront.distribution.web_acl_custom_name != null ? module.waf_v2.waf_v2_web_acl_arns[cloudfront.distribution.web_acl_custom_name] : null

            viewer_certificate = merge(cloudfront.distribution.viewer_certificate,
              {
                acm_certificate_arn = cloudfront.distribution.viewer_certificate.acm_certificate_arn != null ? cloudfront.distribution.viewer_certificate.acm_certificate_arn : cloudfront.distribution.viewer_certificate.certificate_custom_name != null ? lookup(merge({}, [
                  for validation_key, acm in var.acm_map : {
                    "${acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : validation_key}" = module.acm_certificate_validation.acm_certificate_validation_arns[validation_key]
                  }
                  if try(acm.certificate_validation.wait_for_validation, false) && try(acm.certificate_validation.certificate_arn, null) == null
                ]...), cloudfront.distribution.viewer_certificate.certificate_custom_name, module.acm_certificate.acm_certificate_arns[cloudfront.distribution.viewer_certificate.certificate_custom_name]) : null
              }
            )

            origin = [for origin in cloudfront.distribution.origin :
              merge(origin,
                { domain_name = origin.domain_name != null ? origin.domain_name : origin.s3_bucket_custom_name != null ? module.s3.s3_bucket_regional_domain_names[origin.s3_bucket_custom_name] : null }
              )
            ]
          }
        )
      }
    )
  }
}

module "acm_certificate" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-acm-component.git?ref=main"

  acm_map = { for key, acm in var.acm_map :
    key => {
      certificate          = acm.certificate
      existing_certificate = acm.existing_certificate
    }
    if acm.certificate != null || acm.existing_certificate != null
  }
}

module "acm_certificate_validation" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-acm-component.git?ref=main"

  acm_map = { for key, acm in var.acm_map :
    key =>
    {
      certificate_validation = merge(
        acm.certificate_validation,
        {
          certificate_arn = acm.certificate_validation.certificate_arn != null ? acm.certificate_validation.certificate_arn : module.acm_certificate.acm_certificate_arns[acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : key]
          region          = acm.certificate_validation.region != null ? acm.certificate_validation.region : (acm.certificate_validation.certificate_arn == null ? module.acm_certificate.acm_certificate_regions[acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : key] : null)

          validation_record_fqdns = length(acm.certificate_validation.validation_record_fqdns) > 0 ? acm.certificate_validation.validation_record_fqdns : (acm.certificate_validation.validation_records_custom_name != null ? [
            for name, fqdn in module.route53_certificate_validation.route53_record_fqdns[acm.certificate_validation.validation_records_custom_name] : fqdn
            ] : [
            for name, fqdn in lookup(module.route53_certificate_validation.route53_record_fqdns, key, {}) : fqdn
          ])
        }
      )
    }
    if try(acm.certificate_validation.wait_for_validation, false)
  }
}

module "route53_certificate_validation" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-route53-component.git?ref=main"

  route53_map = {
    for key, acm in {
      for key, acm in var.acm_map : key => merge(
        acm.certificate_validation,
        {
          domain_validation_options = acm.certificate_validation.domain_validation_options != null ? acm.certificate_validation.domain_validation_options : ((acm.certificate_validation.certificate_arn == null || acm.certificate_validation.certificate_custom_name != null) && (var.acm_map[acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : key].certificate != null ? var.acm_map[acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : key].certificate.validation_method == "DNS" : false) ? module.acm_certificate.acm_certificate_domain_validation_options[acm.certificate_validation.certificate_custom_name != null ? acm.certificate_validation.certificate_custom_name : key] : [])
        }
      )
      if try(acm.certificate_validation.validation_records_custom_name, null) == null && (try(acm.certificate_validation.create_route53_records, null) != null ? acm.certificate_validation.create_route53_records : (try(acm.certificate_validation.custom_zone_id, null) != null || length(try(acm.certificate_validation.custom_zone_ids, {})) > 0))
    } :
    key => {
      records = {
        for dvo in acm.domain_validation_options :
        "${key}-${regex("^(?:\\*\\.)?(.+)$", dvo.domain_name)[0]}" => {
          name    = dvo.resource_record_name
          records = [dvo.resource_record_value]
          type    = dvo.resource_record_type
          zone_id = lookup(merge(
            { for domain, zone_id in acm.custom_zone_ids : "*.${domain}" => zone_id },
            acm.custom_zone_ids
          ), dvo.domain_name, lookup(acm.custom_zone_ids, "*.${dvo.domain_name}", acm.custom_zone_id))
          ttl             = acm.record_ttl
          allow_overwrite = acm.allow_overwrite
        }

        if !contains([for option in acm.domain_validation_options : "*.${option.domain_name}"], dvo.domain_name)
      }
    }
  }
}

module "route53" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-route53-component.git?ref=main"

  route53_map = { for key, route53 in var.route53_map :
    key => merge(route53,
      {
        records = { for record_key, record in route53.records :
          record_key => merge(record,
            {
              alias = record.alias != null ? merge(record.alias,
                {
                  name    = record.alias.name != null ? record.alias.name : record.alias.cloudfront_custom_name != null ? module.cloudfront.cloudfront_distribution_domain_names[record.alias.cloudfront_custom_name] : null
                  zone_id = record.alias.zone_id != null ? record.alias.zone_id : record.alias.cloudfront_custom_name != null ? module.cloudfront.cloudfront_distribution_hosted_zone_ids[record.alias.cloudfront_custom_name] : null
                }
              ) : null
            }
          )
        }
      }
    )
  }
}

module "s3" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-s3-component.git?ref=main"

  s3_map = { for key, s3 in var.s3_map :
    key => merge(s3,
      {
        bucket_policy = null

        bucket_server_side_encryption_configuration = s3.bucket_server_side_encryption_configuration != null ? merge(s3.bucket_server_side_encryption_configuration,
          {
            rule = merge(s3.bucket_server_side_encryption_configuration.rule,
              {
                apply_server_side_encryption_by_default = s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default != null ? merge(s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default,
                  { kms_master_key_id = s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_id != null ? s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_id : s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_custom_name != null ? module.kms.kms_key_arns[s3.bucket_server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_custom_name] : null }
                ) : null
              }
            )
          }
        ) : null
      }
    )
  }
}

module "iam" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-iam-component.git?ref=main"

  iam_map = { for key, iam in var.iam_map :
    key => merge(iam,
      {
        policy_documents = { for document_key, policy_document in iam.policy_documents :
          document_key => merge(policy_document,
            {
              statement = [for statement in policy_document.statement :
                merge(statement,
                  {
                    resources = statement.resources != null ? statement.resources : length(statement.s3_bucket_custom_names) + length(statement.s3_object_custom_names) > 0 ? setunion(
                      [for bucket in statement.s3_bucket_custom_names : module.s3.s3_bucket_arns[bucket]],
                      [for bucket in statement.s3_object_custom_names : "${module.s3.s3_bucket_arns[bucket]}/*"]
                    ) : null

                    condition = [for condition in statement.condition :
                      merge(condition,
                        { values = condition.values != null ? condition.values : [for cloudfront in condition.cloudfront_custom_names : module.cloudfront.cloudfront_distribution_arns[cloudfront]] }
                      )
                    ]
                  }
                )
              ]
            }
          )
        }
      }
    )
  }
}

module "s3_bucket_policy" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-s3-component.git?ref=main"

  s3_map = { for key, s3 in var.s3_map :
    key => {
      bucket_policy = merge(s3.bucket_policy,
        {
          bucket = s3.bucket_policy.bucket != null ? s3.bucket_policy.bucket : module.s3.s3_bucket_ids[key]
          region = s3.bucket_policy.region != null ? s3.bucket_policy.region : s3.bucket_policy.bucket == null ? module.s3.s3_bucket_regions[key] : null
          policy = s3.bucket_policy.policy != null ? s3.bucket_policy.policy : module.iam.iam_policy_document_jsons[s3.bucket_policy.iam_custom_name][s3.bucket_policy.policy_custom_name]
        }
      )
    }
    if s3.bucket_policy != null
  }

  depends_on = [module.s3]
}

module "cloudwatch_logs" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-cloudwatch-logs-component.git?ref=main"

  cloudwatch_logs_map = { for key, cloudwatch_logs in var.cloudwatch_logs_map :
    key => merge(cloudwatch_logs,
      {
        log_group = cloudwatch_logs.log_group != null ? merge(cloudwatch_logs.log_group,
          { kms_key_id = cloudwatch_logs.log_group.kms_key_id != null ? cloudwatch_logs.log_group.kms_key_id : cloudwatch_logs.log_group.kms_key_custom_name != null ? module.kms.kms_key_arns[cloudwatch_logs.log_group.kms_key_custom_name] : null }
        ) : null

        delivery_sources = { for source_key, delivery_source in cloudwatch_logs.delivery_sources :
          source_key => merge(delivery_source,
            { resource_arn = delivery_source.resource_arn != null ? delivery_source.resource_arn : module.cloudfront.cloudfront_distribution_arns[delivery_source.cloudfront_custom_name] }
          )
        }

        delivery_destinations = { for destination_key, delivery_destination in cloudwatch_logs.delivery_destinations :
          destination_key => merge(delivery_destination,
            {
              delivery_destination_configuration = delivery_destination.delivery_destination_configuration != null ? merge(delivery_destination.delivery_destination_configuration,
                { destination_resource_arn = delivery_destination.delivery_destination_configuration.destination_resource_arn != null ? delivery_destination.delivery_destination_configuration.destination_resource_arn : delivery_destination.delivery_destination_configuration.s3_bucket_custom_name != null ? module.s3.s3_bucket_arns[delivery_destination.delivery_destination_configuration.s3_bucket_custom_name] : null }
              ) : null
            }
          )
        }
      }
    )
  }

  depends_on = [module.s3_bucket_policy, module.kms_key_policy]
}

module "kms" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-kms-component.git?ref=main"

  kms_map = { for key, kms in var.kms_map :
    key => merge(kms,
      {
        key = kms.key != null ? merge(kms.key,
          { policy = kms.key_policy == null ? kms.key.policy : kms.key_policy.key_id == null ? null : kms.key.policy }
        ) : null

        key_policy = null
      }
    )
  }
}

module "kms_key_policy" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-kms-component.git?ref=main"

  kms_map = { for key, kms in var.kms_map :
    key => {
      key_policy = merge(kms.key_policy,
        {
          key_id = kms.key_policy.key_id != null ? kms.key_policy.key_id : module.kms.kms_key_ids[key]
          region = kms.key_policy.region != null ? kms.key_policy.region : kms.key_policy.key_id == null ? module.kms.kms_key_regions[key] : null
          policy = kms.key_policy.policy != null ? kms.key_policy.policy : module.iam.iam_policy_document_jsons[kms.key_policy.iam_custom_name][kms.key_policy.policy_custom_name]
        }
      )
    }
    if kms.key_policy != null
  }
}

module "waf_v2" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-waf-v2-component.git?ref=main"

  waf_v2_map = var.waf_v2_map
}

module "cloudwatch" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-cloudwatch-component.git?ref=main"

  cloudwatch_map = { for key, cloudwatch in var.cloudwatch_map :
    key => merge(cloudwatch,
      {
        metric_alarms = { for alarm_key, metric_alarm in cloudwatch.metric_alarms :
          alarm_key => merge(metric_alarm,
            {
              dimensions = try(metric_alarm.dimensions["DistributionId"], null) != null ? metric_alarm.dimensions : metric_alarm.cloudfront_custom_name != null ? merge(metric_alarm.dimensions != null ? metric_alarm.dimensions : {},
                { DistributionId = module.cloudfront.cloudfront_distribution_ids[metric_alarm.cloudfront_custom_name] }
              ) : metric_alarm.dimensions

              metric_query = [for metric_query in metric_alarm.metric_query :
                merge(metric_query,
                  {
                    metric = metric_query.metric != null ? merge(metric_query.metric,
                      {
                        dimensions = try(metric_query.metric.dimensions["DistributionId"], null) != null ? metric_query.metric.dimensions : metric_query.metric.cloudfront_custom_name != null ? merge(metric_query.metric.dimensions != null ? metric_query.metric.dimensions : {},
                          { DistributionId = module.cloudfront.cloudfront_distribution_ids[metric_query.metric.cloudfront_custom_name] }
                        ) : metric_query.metric.dimensions
                      }
                    ) : null
                  }
                )
              ]

              ok_actions                = try(metric_alarm.topic_custom_names.ok_actions, null) != null ? concat([for topic in metric_alarm.topic_custom_names.ok_actions : module.sns.sns_topic_arns[topic]], metric_alarm.ok_actions != null ? metric_alarm.ok_actions : []) : metric_alarm.ok_actions
              alarm_actions             = try(metric_alarm.topic_custom_names.alarm_actions, null) != null ? concat([for topic in metric_alarm.topic_custom_names.alarm_actions : module.sns.sns_topic_arns[topic]], metric_alarm.alarm_actions != null ? metric_alarm.alarm_actions : []) : metric_alarm.alarm_actions
              insufficient_data_actions = try(metric_alarm.topic_custom_names.insufficient_data_actions, null) != null ? concat([for topic in metric_alarm.topic_custom_names.insufficient_data_actions : module.sns.sns_topic_arns[topic]], metric_alarm.insufficient_data_actions != null ? metric_alarm.insufficient_data_actions : []) : metric_alarm.insufficient_data_actions
            }
          )
        }

        composite_alarms = { for alarm_key, composite_alarm in cloudwatch.composite_alarms :
          alarm_key => merge(composite_alarm,
            {
              ok_actions                = try(composite_alarm.topic_custom_names.ok_actions, null) != null ? concat([for topic in composite_alarm.topic_custom_names.ok_actions : module.sns.sns_topic_arns[topic]], composite_alarm.ok_actions != null ? composite_alarm.ok_actions : []) : composite_alarm.ok_actions
              alarm_actions             = try(composite_alarm.topic_custom_names.alarm_actions, null) != null ? concat([for topic in composite_alarm.topic_custom_names.alarm_actions : module.sns.sns_topic_arns[topic]], composite_alarm.alarm_actions != null ? composite_alarm.alarm_actions : []) : composite_alarm.alarm_actions
              insufficient_data_actions = try(composite_alarm.topic_custom_names.insufficient_data_actions, null) != null ? concat([for topic in composite_alarm.topic_custom_names.insufficient_data_actions : module.sns.sns_topic_arns[topic]], composite_alarm.insufficient_data_actions != null ? composite_alarm.insufficient_data_actions : []) : composite_alarm.insufficient_data_actions
            }
          )
        }
      }
    )
  }

  depends_on = [module.sns]
}

module "sns" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-sns-component.git?ref=main"

  sns_map = { for key, sns in var.sns_map :
    key => merge(sns,
      {
        topic = sns.topic != null ? merge(sns.topic,
          {
            kms_master_key_id = sns.topic.kms_master_key_id != null ? sns.topic.kms_master_key_id : sns.topic.kms_master_key_custom_name != null ? module.kms.kms_key_arns[sns.topic.kms_master_key_custom_name] : null
            policy            = (sns.policy != null ? sns.policy.arn == null : false) ? null : sns.topic.policy != null ? sns.topic.policy : sns.topic.policy_custom_name != null ? module.iam.iam_policy_document_jsons[sns.topic.iam_custom_name][sns.topic.policy_custom_name] : null
          }
        ) : null

        policy = sns.policy != null ? merge(sns.policy,
          { policy = sns.policy.policy != null ? sns.policy.policy : module.iam.iam_policy_document_jsons[sns.policy.iam_custom_name][sns.policy.policy_custom_name] }
        ) : null
      }
    )
  }

  depends_on = [module.kms_key_policy]
}
