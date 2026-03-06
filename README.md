# mobilescanner

This flutter application scans QR codes and validates authentication sessions.

The mobile app extracts:
ulid → QR Session ID
API Endpoints
1. Initialize Authentication Journey
Endpoint
POST /api/v1/auth/init
Headers
Content-Type: application/json
X-journey-name: LAS
Response
{
  "data": {
    "accessToken": "JWT_TOKEN"
  }
}

This token is required to authorize further API calls.

2. Validate QR Session
Endpoint
POST /api/v1/auth/qr/validate/{qrId}
Headers
Authorization: Bearer <accessToken>
User-Agent: Flutter-Mobile-App
Content-Type: application/json
Response
{
  "sessionId": "4b13196a-552e-48a4-b08b-299d77c3959c",
  "status": "EXPIRED",
  "valid": false
}
QR Validation States
Status	Description
VALID	QR session is valid and can be approved
EXPIRED	QR session has expired
APPROVED	Login already approved
REJECTED	Login rejected by user


