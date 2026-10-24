module "ecr_account_service" {
  source = "../../modules/ecr"

  name = "banking/account-service"
  max_image_count = 20
}