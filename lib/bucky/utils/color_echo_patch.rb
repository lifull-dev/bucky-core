# frozen_string_literal: true

require 'color_echo'

# color_echo 3.1.1 (the latest release) finds the overridden method, such as `puts`,
# from Thread::Backtrace::Location#label. Since Ruby 3.4 the label includes the
# class name ("Object#puts"), so every output method raises NameError.
# This is the original closure using #base_label, which is "puts" on all versions.
module CE
  # rubocop:disable Style/ClassVars
  @@task = lambda do |*arg|
    called = caller_locations(1, 1).first.base_label

    if (available? && called == 'get') || @@assgined.include?(called.to_sym)
      task_available(called, arg)
    else
      task_unuse(called, arg)
    end
  end
  # rubocop:enable Style/ClassVars
end
