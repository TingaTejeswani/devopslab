# output "file" {
#     value = local_file.example.filename

# }
# output "hello"{
#     value = local_file.hello.content
# }
# output "text"{
#     value = local_file.text.content
# }

resource "local_file" "abc" {
  content  = local_file.example.content
  filename = "${path.module}/abc.txt"
}