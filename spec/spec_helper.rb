require 'simplecov'
SimpleCov.start 'rails' do
  add_filter '/spec/'
end

require File.expand_path('../../config/environment', __FILE__)
require 'rspec/rails'
require 'database_cleaner-active_record'

RSpec.configure do |config|
  config.use_transactional_fixtures = false

  config.before(:suite) do
    DatabaseCleaner.strategy = :transaction
    DatabaseCleaner.clean_with(:truncation)
  end

  config.around(:each) do |example|
    DatabaseCleaner.cleaning do
      example.run
    end
  end

  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!
end
