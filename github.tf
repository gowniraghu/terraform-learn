
provider "github" {
}

resource "github_repository" "example" {
  name        = "example"
  description = "My awesome codebase"

  visibility = "public"
}



#terraform plan -target=github_repository.example
# terraform apply -target=github_repository.example 
# to run specefic resource without running the whole code.