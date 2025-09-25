# frozen_string_literal: true

module DiscourseDisableAboutTopic
  module CategoryExtension
    extend ActiveSupport::Concern

    def create_category_definition
      # Check if the plugin is enabled and should disable About topic creation
      return if SiteSetting.disable_about_topic_enabled

      # Call the original method to create the About topic
      super
    end
  end
end
