 you should keep the required_providers block in only one file (usually in your main or primary file, such as ec2.tf), and remove it from the other (github.tf).

#terraform plan -target=github_repository.example
# terraform apply -target=github_repository.example 
 to run specefic resource without running the whole code.

 /*  */ you block the code if you don't want to run 

 
