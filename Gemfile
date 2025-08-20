source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.3"

gem "rails", "~> 8.0.2"
gem "sassc-rails"
gem "image_processing", "~> 1.2"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "bootsnap", require: false
gem "devise"
gem "cancancan"
gem "tailwindcss-rails"
gem 'tailwindcss-ruby'  # Remove platform specification or use :ruby
gem 'ffi', '1.17.2'               # Remove platform specification or use :ruby
gem 'diff-lcs', '1.6.2'
gem 'mini_magick', '5.3.1'
gem 'rspec-support', '3.13.4'
gem 'tilt', '2.6.1'
gem 'factory_bot', '6.5.4'


group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
  gem "rspec-rails"
  gem "factory_bot_rails"
end

group :development do
  gem "web-console"
end

gem "enum_help", "~> 0.0.19"
