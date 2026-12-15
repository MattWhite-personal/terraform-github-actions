data "terraform_remote_state" "home_wellbeing_dev" {
  backend = "azurerm"

  config = {
    resource_group_name  = "terraformrg"
    storage_account_name = "terraformstoragefe832e63"
    container_name       = "terraform"
    key                  = "home-wellbeing-dev.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }

  lifecycle {
    postcondition {
      condition = try(
        self.outputs.front_door_vanity_hostname == "home-wellbeing.tfttest.matthewjwhite.co.uk" &&
        self.outputs.front_door_dns_cname_name == "home-wellbeing" &&
        self.outputs.front_door_dns_txt_name == "_dnsauth.home-wellbeing" &&
        length(trimspace(self.outputs.front_door_endpoint_hostname)) > 0 &&
        length(trimspace(self.outputs.front_door_validation_token)) > 0,
        false
      )
      error_message = "Home-wellbeing development state must contain the expected vanity domain and non-empty Front Door DNS outputs."
    }
  }
}
