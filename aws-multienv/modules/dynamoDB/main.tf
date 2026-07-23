/*resource "aws_dynamodb_table" "this" {
  count        = var.table_count
  name         = "${var.env}-terra-workspace-table-${count.index + 1}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
      Name = "${var.env}-terra-workspace-table-${count.index + 1}"
      Environment = var.env
    }
}*/

resource "aws_dynamodb_table" "this" {
  count        = var.dynamodb_table_count
  name         = "${var.table_name}-${var.env}-${count.index + 1}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Environment = var.env
    }
}
