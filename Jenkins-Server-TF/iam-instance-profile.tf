resource "aws_iam_instance_profile" "instance-profile" {
  name = "3tier"
  role = aws_iam_role.iam-role.name
}