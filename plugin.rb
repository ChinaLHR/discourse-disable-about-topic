# frozen_string_literal: true

# name: discourse-disable-about-topic
# about: Disable automatic creation of About topics when creating new categories
# meta_topic_id: None
# version: 0.1.0
# authors: ChinaLHR
# url: https://github.com/ChinaLHR/discourse-disable-about-topic
# required_version: 2.7.0

enabled_site_setting :disable_about_topic_enabled

module ::DiscourseDisableAboutTopic
  PLUGIN_NAME = "discourse-disable-about-topic"
end

require_relative "lib/discourse_disable_about_topic/engine"

after_initialize do
  # Extend Category to disable About topic creation
  require_relative "lib/discourse_disable_about_topic/category_extension"

  # Apply the extension
  reloadable_patch { |plugin| Category.prepend(DiscourseDisableAboutTopic::CategoryExtension) }
end
