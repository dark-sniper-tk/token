package go 

import (
	"fmt"
	"os"
	"strings"
	"golang.org/x/crypto/bcrypt"
)
func Signup(username, password, email string) (map[string]any, error) {
	if username == "" || password == "" || email == "" {
		return nil, fmt.Errorf("username, password and email are required")
	}
	hashedPassword, err := bcrypt.GenerateFromPassword([]byte(password), bcrypt.DefaultCost)
	if err != nil {
		return nil, fmt.Errorf("failed to hash password: %v", err)
	}
	filename := username + ".txt"
	file, err := os.Create(filename)
	if err != nil {
		return nil, fmt.Errorf("failed to create user file: %v", err)
	}
	defer file.Close()
	_, err = file.WriteString(string(hashedPassword) + "\n" + email)
	if err != nil {
		return nil, fmt.Errorf("failed to write user data: %v", err)
	}
	user := map[string]any{
		"username": username,
		"password": string(hashedPassword),
		"email":    email,
	}
	return user, nil
}

func Login(username, password string) (map[string]any, error) {
	if username == "" || password == "" {
		return nil, fmt.Errorf("username and password are required")
	}
	filename := username + ".txt"
	data, err := os.ReadFile(filename)
	if err != nil {
		return nil, fmt.Errorf("failed to read user file: %v", err)
	}
	lines := strings.Split(string(data), "\n")
	if len(lines) < 2 {
		return nil, fmt.Errorf("invalid user data format")
	}
	hashedPassword := lines[0]
	email := lines[1]
	err = bcrypt.CompareHashAndPassword([]byte(hashedPassword), []byte(password))
	if err != nil {
		return nil, fmt.Errorf("invalid username or password")
	}
	user := map[string]any{
		"username": username,
		"email":    email,
	}
	return user, nil
}

func User(username, api, git any) {
	if username == "" || api == "" || git == "" {
		return nil, fmt.Errorf("username, api and git are required")
	}
	filename := username + ".txt"
	data, err := os.AppendFile(filename, []byte(api + "\n" + git), 0644)
	if err != nil {
		return nil, fmt.Errorf("failed to append user data: %v", err)
	}
	user := map[string]any{
		"username": username,
		"git":      git,
	}
	return user, nil
}