module HarnessScenario
  module_function

  def env_true?(key)
    ENV[key] == "1"
  end

  def inverse_of_on_sms_event?
    env_true?("HARNESS_SMS_EVENT_INVERSE")
  end

  def validate_sms_event_presence?
    env_true?("HARNESS_SMS_EVENT_PRESENCE")
  end

  def has_many_inversing?
    env_true?("HARNESS_HAS_MANY_INVERSING")
  end
end
