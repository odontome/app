# frozen_string_literal: true

source 'https://rubygems.org'
ruby '3.4.11'

gem 'aws-sdk-s3', '~> 1.145'
gem 'bcrypt', '~> 3.1', '>= 3.1.20'
gem 'bugsnag', '~> 6.28'
gem 'csv', '~> 3.3'
gem 'gibberish', '~> 2.1.0'
gem 'icalendar', '~> 2.12.0'
gem 'image_processing', '~> 2.0'
gem 'mini_magick', '~> 5.3', require: false # test environment's variant processor; loaded when an image is processed
gem 'ruby-vips', '~> 2.3', require: false # variant processor everywhere else; loaded when an image is processed
gem 'jquery-rails', '~> 4.6'
gem 'paper_trail', '~> 17.0'
gem 'pg', '~> 1.6.2'
gem 'premailer-rails', '~> 1.11.1'
gem 'puma', '~> 7.0'
gem 'rack-attack', '~> 6.8'
gem 'rails', '~> 8.1.0'
gem 'rails-i18n', '~> 8.0'
gem 'sprockets-rails', '~> 3.5.2'
gem 'stripe', '~> 5.53.0'
gem 'uglifier', '~> 4.2'

group :development do
  gem 'rubocop'
  gem 'ruby-lsp'
end

group :test do
  gem 'minitest-mock'
  gem 'simplecov', require: false
end

group :development, :test do
  gem 'rails-controller-testing', '~> 1.0.5'
end
