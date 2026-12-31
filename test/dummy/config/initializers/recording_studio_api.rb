# frozen_string_literal: true

return unless defined?(RecordingStudioApi)

RecordingStudioApi.configure do |config|
  # This dummy has no AdminRoot. AdminApi declares only when a host names one.
  config.admin_root_recordable_type_names = []
  # API 1.26+ requires every API, including public, to declare the root type its keys belong to.
  config.root_type = "Workspace"
  config.rate_limit_oauth_enabled = false
  config.rate_limit_api_pre_auth_enabled = false
  config.rate_limit_api_enabled = false
  config.rate_limit_fail_closed = false
end
