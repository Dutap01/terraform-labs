# for 구문으로 동적으로 변경한 입력변수 값

variable "names" {
  default = ["a", "b", "c"]
}

resource "local_file" "abc" {
  content  = jsonencode([for s in var.names : upper(s)])
  filename = "${path.module}/abc.txt"
}