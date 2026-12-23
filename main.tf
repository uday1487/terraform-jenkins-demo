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
  content  = "Terraform executed through Jenkins"
}

output "file_path" {
  value = local_file.testfile.filename
}
