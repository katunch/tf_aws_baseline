# tf_aws_baseline
![Overview](./docs/overview.jpg)
The `tf_aws_baseline` repository provides Terraform scripts to set up a baseline AWS account. It configures essential infrastructure including:

	•	ACM Certificates: For secure connections.
	•	Elastic IP: For NAT Gateway.
	•	Load Balancer: With HTTP to HTTPS redirection.
	•	NAT Gateway: For outbound internet traffic.
	•	Route53 Records: For SSL certificate validation.
	•	Security Groups: For managing access control.
	•	VPC and Subnets: For network segmentation.

Inputs:

	•	Hosted Zone Name: FQDN for the hosted zone
	•	Route53 Hosted Zone ID: The ID of the hosted zone to create the record in.
	•	Load Balancer Logs (optional): Switches, bucket name and prefixes for access and connection logs to S3.
	•	Create us-east-1 Certificate (optional): Switch for the ACM certificate in us-east-1.

Outputs:

	•	Various ARNs, IDs, and DNS names for the configured resources.

## Security considerations
This Terraform was validated using [Trivy](https://aquasecurity.github.io/trivy/v0.52/). You'll find the report in [SECURITY](./SECURITY). 

- It's intended to publicly expose the Application Load Balancer to provide services.
- It's intended that workloads in the VPC are allowed to consume services outside the VPC.

## Load balancer logs
Access logs and connection logs of the Application Load Balancer are off by default. Enable them with `lb_access_logs_enabled` and `lb_connection_logs_enabled` and set `lb_logs_bucket`.

- This module does not create the log bucket. The bucket and its bucket policy must be provided by the caller.
- The bucket must be in the same region as the load balancer, and its policy must allow Elastic Load Balancing to write to `<prefix>/AWSLogs/<account-id>/*` for both prefixes. See the [AWS documentation](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/enable-access-logging.html).
- The policy must exist before logging is enabled. Pass the bucket name through the policy resource (e.g. `lb_logs_bucket = aws_s3_bucket_policy.logs.bucket`) to get that order. Avoid a module-level `depends_on`, it defers the data sources of this module to apply time.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws.default"></a> [aws.default](#provider\_aws.default) | ~> 5 |
| <a name="provider_aws.us-east-1"></a> [aws.us-east-1](#provider\_aws.us-east-1) | ~> 5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_acm_certificate.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate) | resource |
| [aws_acm_certificate.us-east-1](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate) | resource |
| [aws_acm_certificate_validation.dev](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate_validation) | resource |
| [aws_acm_certificate_validation.dev-us-east-1](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate_validation) | resource |
| [aws_eip.nat](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eip) | resource |
| [aws_lb.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb) | resource |
| [aws_lb_listener.http2https](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_listener) | resource |
| [aws_lb_listener.https](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_listener) | resource |
| [aws_nat_gateway.nat](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/nat_gateway) | resource |
| [aws_route53_record.acm_validation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_route53_record.acm_validation-us-east-1](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_route_table.private](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table) | resource |
| [aws_route_table_association.private](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table_association) | resource |
| [aws_security_group.alb](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_security_group.vpc-access](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_subnet.private](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/subnet) | resource |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_route53_zone.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/route53_zone) | data source |
| [aws_subnets.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnets) | data source |
| [aws_vpc.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/vpc) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create_us_east_1_certificate"></a> [create\_us\_east\_1\_certificate](#input\_create\_us\_east\_1\_certificate) | Whether to create and validate the ACM certificate in us-east-1 | `bool` | `true` | no |
| <a name="input_hosted_zone_name"></a> [hosted\_zone\_name](#input\_hosted\_zone\_name) | FQDN for the hosted zone | `string` | n/a | yes |
| <a name="input_lb_access_logs_enabled"></a> [lb\_access\_logs\_enabled](#input\_lb\_access\_logs\_enabled) | Whether the load balancer writes access logs to `lb_logs_bucket` | `bool` | `false` | no |
| <a name="input_lb_access_logs_prefix"></a> [lb\_access\_logs\_prefix](#input\_lb\_access\_logs\_prefix) | S3 key prefix for the load balancer access logs | `string` | `"access"` | no |
| <a name="input_lb_connection_logs_enabled"></a> [lb\_connection\_logs\_enabled](#input\_lb\_connection\_logs\_enabled) | Whether the load balancer writes connection logs to `lb_logs_bucket` | `bool` | `false` | no |
| <a name="input_lb_connection_logs_prefix"></a> [lb\_connection\_logs\_prefix](#input\_lb\_connection\_logs\_prefix) | S3 key prefix for the load balancer connection logs | `string` | `"connection"` | no |
| <a name="input_lb_logs_bucket"></a> [lb\_logs\_bucket](#input\_lb\_logs\_bucket) | Name of an existing S3 bucket that receives the load balancer access and connection logs. Required if one of the log types is enabled | `string` | `null` | no |
| <a name="input_route53_hosted_zone_id"></a> [route53\_hosted\_zone\_id](#input\_route53\_hosted\_zone\_id) | The ID of the hosted zone to create the record in | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_EIP"></a> [EIP](#output\_EIP) | Elastic IP of the Nat Gateway |
| <a name="output_certificate_arn"></a> [certificate\_arn](#output\_certificate\_arn) | Certificate ARN |
| <a name="output_certificate_arn_us_east_1"></a> [certificate\_arn\_us\_east\_1](#output\_certificate\_arn\_us\_east\_1) | Certificate ARN in us-east-1 region. Null if `create_us_east_1_certificate` is false |
| <a name="output_default_security_group_id"></a> [default\_security\_group\_id](#output\_default\_security\_group\_id) | ID of the default security group |
| <a name="output_https_listener_arn"></a> [https\_listener\_arn](#output\_https\_listener\_arn) | ARN of the HTTPS listener |
| <a name="output_lb_arn"></a> [lb\_arn](#output\_lb\_arn) | ARN of the load balancer |
| <a name="output_lb_arn_suffix"></a> [lb\_arn\_suffix](#output\_lb\_arn\_suffix) | ARN suffix of the load balancer, for use with CloudWatch metrics |
| <a name="output_lb_dns_name"></a> [lb\_dns\_name](#output\_lb\_dns\_name) | DNS name of the load balancer |
| <a name="output_lb_zone_id"></a> [lb\_zone\_id](#output\_lb\_zone\_id) | Zone ID of the load balancer |
| <a name="output_name_servers"></a> [name\_servers](#output\_name\_servers) | The name servers for the created hosted zone |
| <a name="output_private_subnet_ids"></a> [private\_subnet\_ids](#output\_private\_subnet\_ids) | IDs of the private subnets |
| <a name="output_route53_zone_id"></a> [route53\_zone\_id](#output\_route53\_zone\_id) | The ID of the created hosted zone |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | ID of the VPC |
