mock_provider "azurerm" {}

variables {
  runner-ip = "192.0.2.1/32"
}

run "home_wellbeing_dns_contract" {
  command = plan

  override_data {
    target = data.terraform_remote_state.home_wellbeing_dev
    values = {
      outputs = {
        front_door_vanity_hostname   = "home-wellbeing.tfttest.matthewjwhite.co.uk"
        front_door_dns_cname_name    = "home-wellbeing"
        front_door_dns_txt_name      = "_dnsauth.home-wellbeing"
        front_door_endpoint_hostname = "example.azurefd.net"
        front_door_validation_token  = "example-token"
      }
    }
  }
}

run "reject_wrong_domain" {
  command = plan

  override_data {
    target = data.terraform_remote_state.home_wellbeing_dev
    values = {
      outputs = {
        front_door_vanity_hostname   = "other.example.com"
        front_door_dns_cname_name    = "home-wellbeing"
        front_door_dns_txt_name      = "_dnsauth.home-wellbeing"
        front_door_endpoint_hostname = "example.azurefd.net"
        front_door_validation_token  = "example-token"
      }
    }
  }

  expect_failures = [data.terraform_remote_state.home_wellbeing_dev]
}

run "reject_missing_token" {
  command = plan

  override_data {
    target = data.terraform_remote_state.home_wellbeing_dev
    values = {
      outputs = {
        front_door_vanity_hostname   = "home-wellbeing.tfttest.matthewjwhite.co.uk"
        front_door_dns_cname_name    = "home-wellbeing"
        front_door_dns_txt_name      = "_dnsauth.home-wellbeing"
        front_door_endpoint_hostname = "example.azurefd.net"
        front_door_validation_token  = null
      }
    }
  }

  expect_failures = [data.terraform_remote_state.home_wellbeing_dev]
}
