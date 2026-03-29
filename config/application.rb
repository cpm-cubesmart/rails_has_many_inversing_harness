require_relative 'boot'

require "rails"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
# require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"
# require "action_cable/engine"
# require "sprockets/railtie"
require "rails/test_unit/railtie"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

require_relative '../harness_scenario.rb'

module RailsVersionRepro
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 5.2

    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration can go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded after loading
    # the framework and any gems in your application.

    # Don't generate system test files.
    config.generators.system_tests = nil

    config.active_record.belongs_to_required_by_default = false

    if HarnessScenario.has_many_inversing?
      puts "Application: config.active_record.has_many_inversing set TRUE"
      config.active_record.has_many_inversing = true
    else
      puts "Application: config.active_record.has_many_inversing not set"
    end

    # if config.active_record.respond_to?(:has_many_inversing=)
    #   config.active_record.has_many_inversing = true
    # end
  end
end
