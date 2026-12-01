# for_each 값이 있는 반복문 동작 확인을 위한 main.tf 파일 구성

resource "local_file" "abc" {
  for_each = {
    a = "content a"
    b = "content b"
  }
  content  = each.value
  filename = "${path.module}/abc-${each.key}.txt"
}