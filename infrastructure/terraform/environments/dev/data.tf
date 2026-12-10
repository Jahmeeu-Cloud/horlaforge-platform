# ---------------------------------------------------------
# HorlaForge Development - Shared Infrastructure
# ---------------------------------------------------------

data "terraform_remote_state" "shared" {
  backend = "s3"

  config = {
    bucket  = "horlaforge-tfstate-911167903075-us-east-1"
    key     = "horlaforge/shared/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
