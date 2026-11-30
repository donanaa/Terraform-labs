resource "local_file" "abc" {
  content  = "123!"
  filename = "${path.module}/abc.txt"
}

data "local_file" "abc" {
  filename = local_file.abc.filename
} 
#값을 가지고 오는것 임 local_file.abc.filename을 통해 
#abc.txt의 경로를 가져와서 data.local_file.abc.content를 통해 
#abc.txt의 내용을 가져오는 것임 

resource "local_file" "def" {
    content  = data.local_file.abc.content
    filename = "${path.module}/def.txt"
}