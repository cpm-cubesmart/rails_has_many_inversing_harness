# frozen_string_literal: true

require "pp"

def safe_call(label)
  value = yield
  puts "#{label}: #{value.inspect}"
rescue => e
  puts "#{label}: <#{e.class}: #{e.message}>"
end

def dump_config_object(prefix, obj)
  methods =
    obj.public_methods(false).
      grep(/\A[a-z_]+\z/).
      reject { |m| m.to_s.end_with?("=") }.
      sort

  methods.each do |method_name|
    begin
      value = obj.public_send(method_name)
      next if value.is_a?(Proc)
      puts "#{prefix}.#{method_name}: #{value.inspect}"
    rescue => e
      puts "#{prefix}.#{method_name}: <#{e.class}: #{e.message}>"
    end
  end
end

puts "=== VERSION INFO ==="
safe_call("Rails.version") { Rails.version }
safe_call("RUBY_VERSION") { RUBY_VERSION }
safe_call("RAILS_ENV") { Rails.env }
puts

puts "=== LOAD DEFAULTS / APP CONFIG ==="
safe_call("app class") { Rails.application.class.name }
safe_call("config.cache_classes") { Rails.application.config.cache_classes }
safe_call("config.eager_load") { Rails.application.config.eager_load }
safe_call("config.add_autoload_paths_to_load_path") do
  Rails.application.config.add_autoload_paths_to_load_path
end
puts

puts "=== ACTIVE RECORD KEY SETTINGS ==="
ar = Rails.application.config.active_record

safe_call("config.active_record.belongs_to_required_by_default") { ar.belongs_to_required_by_default }
safe_call("config.active_record.has_many_inversing") { ar.has_many_inversing }
safe_call("config.active_record.automatic_scope_inversing") { ar.automatic_scope_inversing }
safe_call("config.active_record.partial_inserts") { ar.partial_inserts }
safe_call("config.active_record.partial_updates") { ar.partial_updates }
safe_call("config.active_record.cache_versioning") { ar.cache_versioning }
safe_call("config.active_record.collection_cache_versioning") { ar.collection_cache_versioning }
safe_call("config.active_record.time_zone_aware_attributes") { ar.time_zone_aware_attributes }
safe_call("config.active_record.default_timezone") { ar.default_timezone }
safe_call("config.active_record.yaml_column_permitted_classes") { ar.yaml_column_permitted_classes }
safe_call("config.active_record.verify_foreign_keys_for_fixtures") { ar.verify_foreign_keys_for_fixtures }
safe_call("config.active_record.sqlite3.represent_boolean_as_integer") { ar.sqlite3.represent_boolean_as_integer }
puts

puts "=== ACTIVE SUPPORT KEY SETTINGS ==="
as = Rails.application.config.active_support

safe_call("config.active_support.cache_format_version") { as.cache_format_version }
safe_call("config.active_support.deprecation") { as.deprecation }
safe_call("config.active_support.use_authenticated_message_encryption") do
  as.use_authenticated_message_encryption
end
safe_call("config.active_support.hash_digest_class") { as.hash_digest_class }
safe_call("config.active_support.key_generator_hash_digest_class") do
  as.key_generator_hash_digest_class
end
puts

puts "=== ACTION CONTROLLER KEY SETTINGS ==="
ac = Rails.application.config.action_controller

safe_call("config.action_controller.perform_caching") { ac.perform_caching }
safe_call("config.action_controller.default_protect_from_forgery") { ac.default_protect_from_forgery }
safe_call("config.action_controller.forgery_protection_origin_check") { ac.forgery_protection_origin_check }
safe_call("config.action_controller.allow_forgery_protection") { ac.allow_forgery_protection }
puts

puts "=== ACTIVE JOB KEY SETTINGS ==="
aj = Rails.application.config.active_job
safe_call("config.active_job.queue_adapter") { aj.queue_adapter }
safe_call("config.active_job.return_false_on_aborted_enqueue") { aj.return_false_on_aborted_enqueue }
puts

puts "=== FULL config.active_record DUMP ==="
dump_config_object("config.active_record", ar)
puts

puts "=== FULL config.active_support DUMP ==="
dump_config_object("config.active_support", as)
puts

puts "=== FULL config.action_controller DUMP ==="
dump_config_object("config.action_controller", ac)
puts

puts "=== MODEL-LEVEL DEFAULTS / REFLECTION CHECKS ==="
[
  ApplicationRecord,
  (defined?(Event) ? Event : nil),
  (defined?(SMS) ? SMS : nil),
  (defined?(SMSEvent) ? SMSEvent : nil),
  (defined?(SMSSentEvent) ? SMSSentEvent : nil)
].compact.each do |klass|
  puts "--- #{klass.name} ---"
  safe_call("#{klass.name}.belongs_to_required_by_default") { klass.belongs_to_required_by_default }
  safe_call("#{klass.name}.validators") do
    klass.validators.map { |v| [v.class.name, v.attributes, v.options] }
  end

  klass.reflect_on_all_associations.each do |reflection|
    safe_call("#{klass.name} association #{reflection.name}") do
      {
        macro: reflection.macro,
        class_name: reflection.class_name,
        options: reflection.options,
        polymorphic: reflection.polymorphic?,
        foreign_key: (reflection.foreign_key if reflection.respond_to?(:foreign_key)),
        inverse_of: reflection.inverse_of&.name,
        validate: (reflection.validate? if reflection.respond_to?(:validate?))
      }
    end
  end

  puts
end
