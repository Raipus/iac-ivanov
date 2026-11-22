terraform {
  required_version = ">= 1.11" # блокировка в самом хранилище

  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      # ~> 0.220.0 — любая 0.220.x, но не 0.221: мелкие исправления берём,
      # смену поведения — нет
      version = "~> 0.220.0"
    }
  }

  backend "s3" {
    endpoints = { s3 = "https://storage.yandexcloud.net" }
    bucket    = "ivanov-01-tf-state"
    region    = "ru-central1"
    key       = "work-06/terraform.tfstate"

    use_lockfile = true

    # проверки, рассчитанные на облако AWS
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
    skip_metadata_api_check     = true
  }

}

provider "yandex" {}
