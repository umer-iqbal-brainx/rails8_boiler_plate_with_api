class Session < ApplicationRecord
  belongs_to :user

  enum app_platform: [:web, :android, :ios]
end
