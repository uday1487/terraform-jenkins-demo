terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }
  }
}

resource "local_file" "testfile" {
  filename = "${path.module}/jenkins-output.txt"
  content  = var.message
}

output "file_path" {
  value = local_file.testfile.filename
}
output "file_content" {
  value = local_file.testfile.content
}
