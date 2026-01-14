module "msk_connector" {
  source = "../../"

  name               = "s3-sink-connector"
  kafka_cluster_name = "my-kafka-cluster"

  connector_configuration = {
    "connector.class"                = "io.confluent.connect.s3.S3SinkConnector"
    "s3.region"                      = "us-east-1"
    "s3.bucket.name"                 = "my-kafka-sink-bucket"
    "s3.part.size"                   = "5242880"
    "flush.size"                     = "100"
    "topics"                         = "my-topic"
    "key.converter"                  = "org.apache.kafka.connect.storage.StringConverter"
    "value.converter"                = "org.apache.kafka.connect.storage.StringConverter"
    "format.class"                   = "io.confluent.connect.s3.format.json.JsonFormat"
    "partitioner.class"              = "io.confluent.connect.storage.partitioner.TimeBasedPartitioner"
    "partition.duration.ms"          = "3600000"
    "path.format"                    = "YYYY/MM/dd/HH"
    "locale"                         = "US"
    "timezone"                       = "UTC"
    "tasks.max"                      = "1"
  }

  properties_file_content = <<-EOF
    key.converter=org.apache.kafka.connect.storage.StringConverter
    value.converter=org.apache.kafka.connect.storage.StringConverter
    errors.tolerance=all
    errors.log.enable=true
    errors.log.include.messages=true
  EOF

  connector_plugin_bucket_arn = "arn:aws:s3:::my-connector-plugins"
  connector_plugin_key        = "plugins/confluentinc-kafka-connect-s3-10.5.3.zip"

  subnets          = ["subnet-12345678", "subnet-87654321"]
  security_group_id = "sg-12345678"

  kafka_topics = ["my-topic"]
  kafka_groups = ["s3-sink-connector-group"]

  tags = {
    Environment = "production"
    Service     = "data-pipeline"
  }
}
