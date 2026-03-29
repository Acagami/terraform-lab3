terraform {
  backend "gcs" {
    bucket = "tf-state-lab3-hedz-mykola-05"
    prefix = "env/dev/var-05"
  }
}