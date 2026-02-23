#frozen_string_literal: true

reuire 'sinatra'
require_relative 'auth'
require_relative 'git'
class App < Sinatra::Base
  configure do
    set :port, 4567
  end
  cors do
    allow do
      origins '*'
      resource '*', headers: :any, methods: [:get, :post, :options]
    end
  end
  post '/login' do
    content_type :json
    data = JSON.parse(request.body.read)
    Auth.login(data['username'], data['password']).to_json
  end

  post '/register' do
    content_type :json
    data = JSON.parse(request.body.read)
    Auth.register(data['username'], data['password']).to_json
  end

  post '/put_api_key' do
    content_type :json
    data = JSON.parse(request.body.read)
    Auth.put_api_key(data['username'], data['api_key'], data['git']).to_json
  end

  get '/repos/:username' do
    content_type :json
    Git.get_all_repos(params[:username]).to_json
  end
end