# frozen_string_literal: true

reuire 'bcrypt'
class Auth
  @path = 'users.txt'
  def self.login(username, password)
    if username.empty? || password.empty?
      {
        code: 400,
        message: 'Username and password cannot be empty.'
      }
    else
      users = File.read(@path).split("\n").map { |line| line.split(',') }
      user = users.find { |u| u[0] == username }
      if user && BCrypt::Password.new(user[1]) == password
        {
          code: 200,
          message: 'Login successful.'
        }
      else
        {
          code: 401,
          message: 'Invalid username or password.'
        }
      end
    end
  end

  def self.register(username, password)
    if username.empty? || password.empty?
      {
        code: 400,
        message: 'Username and password cannot be empty.'
      }
    else
      users = File.read(@path).split("\n").map { |line| line.split(',') }
      if users.any? { |u| u[0] == username }
        {
          code: 409,
          message: 'Username already exists.'
        }
      else
        hashed_password = BCrypt::Password.create(password)
        File.open(@path, 'a') { |file| file.puts("#{username},#{hashed_password}") }
        {
          code: 201,
          message: 'Registration successful.'
        }
      end
    end
  end

  def self.put_api_key(username, api_key, git)
    users = File.read(@path).split("\n").map { |line| line.split(',') }
    user = users.find { |u| u[0] == username }
    if user
      user[2] = api_key
      user[3] = git
      File.open(@path, 'w') do |file|
        users.each { |u| file.puts(u.join(',')) }
      end
      {
        code: 200,
        message: 'API key and GitHub username updated successfully.'
      }
    else
      {
        code: 404,
        message: 'User not found.'
      }
    end
  end
end
