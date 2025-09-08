// Authentication utility functions
class AuthManager {
    constructor() {
        this.tokenKey = 'authToken';
        this.refreshTokenKey = 'refreshToken';
        this.userKey = 'userInfo';
    }

    // Store authentication data
    setAuthData(token, refreshToken, userInfo) {
        localStorage.setItem(this.tokenKey, token);
        localStorage.setItem(this.refreshTokenKey, refreshToken);
        localStorage.setItem(this.userKey, JSON.stringify(userInfo));
    }

    // Get stored token
    getToken() {
        return localStorage.getItem(this.tokenKey);
    }

    // Get stored refresh token
    getRefreshToken() {
        return localStorage.getItem(this.refreshTokenKey);
    }

    // Get stored user info
    getUserInfo() {
        const userInfo = localStorage.getItem(this.userKey);
        return userInfo ? JSON.parse(userInfo) : null;
    }

    // Check if user is authenticated
    isAuthenticated() {
        const token = this.getToken();
        if (!token) return false;

        try {
            // Decode JWT token to check expiration
            const payload = JSON.parse(atob(token.split('.')[1]));
            const currentTime = Math.floor(Date.now() / 1000);
            return payload.exp > currentTime;
        } catch (e) {
            return false;
        }
    }

    // Clear authentication data
    clearAuthData() {
        localStorage.removeItem(this.tokenKey);
        localStorage.removeItem(this.refreshTokenKey);
        localStorage.removeItem(this.userKey);
    }

    // Login user
    async login(username, password) {
        try {
            const response = await fetch('http://localhost:8085/api/auth/signin', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ username, password })
            });

            const data = await response.json();

            if (response.ok) {
                const userInfo = {
                    id: data.id,
                    username: data.username,
                    email: data.email,
                    role: data.role
                };
                this.setAuthData(data.token, data.refreshToken, userInfo);
                return { success: true, data };
            } else {
                return { success: false, error: data.error };
            }
        } catch (error) {
            return { success: false, error: 'Network error: ' + error.message };
        }
    }

    // Logout user
    async logout() {
        try {
            const refreshToken = this.getRefreshToken();
            if (refreshToken) {
                await fetch('http://localhost:8085/api/auth/signout', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({ refreshToken })
                });
            }
        } catch (error) {
            console.error('Logout error:', error);
        } finally {
            this.clearAuthData();
            window.location.href = '/web-ui/login';
        }
    }

    // Refresh token
    async refreshToken() {
        try {
            const refreshToken = this.getRefreshToken();
            if (!refreshToken) {
                throw new Error('No refresh token available');
            }

            const response = await fetch('http://localhost:8085/api/auth/refresh', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ refreshToken })
            });

            const data = await response.json();

            if (response.ok) {
                const userInfo = {
                    id: data.id,
                    username: data.username,
                    email: data.email,
                    role: data.role
                };
                this.setAuthData(data.token, data.refreshToken, userInfo);
                return { success: true, data };
            } else {
                throw new Error(data.error);
            }
        } catch (error) {
            this.clearAuthData();
            window.location.href = '/web-ui/login';
            return { success: false, error: error.message };
        }
    }

    // Get authorization header for API calls
    getAuthHeader() {
        const token = this.getToken();
        return token ? { 'Authorization': `Bearer ${token}` } : {};
    }

    // Check authentication and redirect if needed
    checkAuthAndRedirect() {
        if (!this.isAuthenticated()) {
            window.location.href = '/web-ui/login';
            return false;
        }
        return true;
    }
}

// Global auth manager instance
const authManager = new AuthManager();

// Utility function to make authenticated API calls
async function authenticatedFetch(url, options = {}) {
    const token = authManager.getToken();

    if (!token) {
        window.location.href = '/web-ui/login';
        return;
    }

    const authHeaders = authManager.getAuthHeader();
    const headers = { ...authHeaders, ...options.headers };

    try {
        const response = await fetch(url, { ...options, headers });

        // If token is expired, try to refresh
        if (response.status === 401) {
            const refreshResult = await authManager.refreshToken();
            if (refreshResult.success) {
                // Retry the request with new token
                const newAuthHeaders = authManager.getAuthHeader();
                const newHeaders = { ...newAuthHeaders, ...options.headers };
                return fetch(url, { ...options, headers: newHeaders });
            }
        }

        return response;
    } catch (error) {
        console.error('Authenticated fetch error:', error);
        throw error;
    }
}
