module "msk_connector" {
  source = "../../"

  name               = "high-throughput-connector"
  kafka_cluster_name = "my-kafka-cluster"

  connector_configuration = {
    "connector.class" = "io.confluent.connect.s3.S3SinkConnector"
    "s3.region"       = "us-east-1"
    "s3.bucket.name"  = "my-kafka-sink-bucket"
    "topics"          = "high-volume-topic"
    "tasks.max"       = "4"
  }

  properties_file_content = <<-EOF
    key.converter=org.apache.kafka.connect.storage.StringConverter
    value.converter=org.apache.kafka.connect.storage.StringConverter
  EOF

  connector_plugin_bucket_arn = "arn:aws:s3:::my-connector-plugins"
  connector_plugin_key        = "plugins/confluentinc-kafka-connect-s3-10.5.3.zip"

  subnets          = ["subnet-12345678", "subnet-87654321", "subnet-11223344"]
  security_group_id = "sg-12345678"

  capacity = {
    mcu_count    = 4
    worker_count = 2
  }

  kafka_topics = ["high-volume-topic"]
  kafka_groups = ["high-throughput-group"]

  cloudwatch_log_retention_in_days = 30

  tags = {
    Environment = "production"
    Service     = "data-pipeline"
  }
}
