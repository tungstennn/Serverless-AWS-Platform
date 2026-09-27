module "event_processing" {
  source = "../../modules/event-processing"

  project_name = var.project_name
  environment  = var.environment
}