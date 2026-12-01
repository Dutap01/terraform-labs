# list형태 배열을 변수로 선언하고, count.index를 이용하여 파일명을 생성하는 예제입니다.
variable "names" {
    type = list(string)
    default = ["a","b","c"]
}

resource "local_file" "abc" {
    count = length(var.names)
    content = "abc"
    # 변수 인덱스에 직접 접근
    filename = "${path.module}/abc-${var.names[count.index]}.txt"
}

resource "local_file" "def" {
    count = length(var.names)
    content = local_file.abc[count.index].content
    # element function을 사용하여 변수 인덱스에 접근
    filename = "${path.module}/def-${element(var.names, count.index)}.txt"
}