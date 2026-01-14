locals {
  create_count = var.create ? 1 : 0
  queue_name   = var.fifo_queue ? "${var.name}.fifo" : var.name
  dlq_name     = var.create_dlq ? (var.dlq_name != null ? (var.fifo_queue ? "${var.dlq_name}.fifo" : var.dlq_name) : "${var.name}-dlq${var.fifo_queue ? ".fifo" : ""}") : null
}
