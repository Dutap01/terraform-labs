# list 대신 set을 활용해 for_each를 적용한 main.tf

resource "local_file" "abc" {
  for_each = toset(["a", "b", "c"])
  content  = "abc"
  filename = "${path.module}/abc-${each.key}.txt"
}