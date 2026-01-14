locals {
  create_count = var.create ? 1 : 0
  topic_name   = var.fifo_topic ? "${var.name}.fifo" : var.name
}

