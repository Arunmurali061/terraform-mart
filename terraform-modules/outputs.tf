output "application_urls" {
  value = {
    for env, app in module.mart :
    env => app.application_url
  }
}
