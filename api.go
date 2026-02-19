package api

import (
	"fmt"
	"net/http"
)
func Github(api any) {
	if api == "" {
		return nil, fmt.Errorf("api is required")
	}
	resp, err := http.Get(api)
	if err != nil {
		return nil, fmt.Errorf("failed to fetch data from GitHub API: %v", err)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("GitHub API returned non-OK status: %s", resp.Status)
	}
}