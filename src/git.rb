# frozen_string_literal: true

require 'octokit'
require_relative 'auth'
class Git
  def self.get_all_repos(username)
    users = File.read(Auth.instance_variable_get(:@path)).split("\n").map { |line| line.split(',') }
    user = users.find { |u| u[0] == username }
    api_key = user[2]
    git = user[3]
    search = search_repos(api_key, git)
    if search[:code] == 200
      {
        code: 200,
        message: 'Repositories retrieved successfully.',
        data: search[:data]
      }
    else
      {
        code: search[:code],
        message: search[:message]
      }
    end
  end

  private

  def search_repos(api_key, git)
    Octokit.configure do |c|
      c.access_token = api_key
    end
    repos = Octokit.repos(git)
    {
      code: 200,
      data: repos
    }
   rescue StandardError => e
    {
      code: 500,
      message: "Error retrieving repositories: #{e.message}"
    }
  end
end
