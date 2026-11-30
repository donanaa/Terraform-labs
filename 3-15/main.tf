resource "local_file" "abc" {
  content  = "123!"
  filename = "${path.module}/abc.txt"
}
# local_file.abc.content


resource "local_file" "def" {
  depends_on = [
        local_file.abc #local_file.abc에 대한 종속성을 명시
        ] # <--local_file.abc가 먼저 생성되도록 의존성 설정
  content  = "456!" 
 # content  = local_file.abc.content # <--local_file.abc의 속성 값을 대신 넣어줌
  filename = "${path.module}/def.txt"
}