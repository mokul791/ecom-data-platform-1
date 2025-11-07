variable "topic_name"   { type = string }
variable "common_labels"{ type = map(string), default = {} }

resource "google_pubsub_topic" "topic" {
  name   = var.topic_name
  labels = var.common_labels
}

output "topic" { value = google_pubsub_topic.topic.name }
