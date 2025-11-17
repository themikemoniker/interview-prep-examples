# Interview Question 1

## Question

Walk me through how you would design a secure authentication system using JWTs for a web application. Describe where you would store the tokens on the client, what security measures you'd implement for the cookies, and the purpose of using both access and refresh tokens.

## Your Answer

1. There should be a signup route that takes in a username and password, since it uses https the transport layer secure tunnel means no encytption is needed, once we hit the signup route, the server needs to do slow encryption with a salt to generate a hashed password and store that, the encryption algo (perhaps bcrpyt in this case) and the salt in the db for later reconstruction. We can now give the user a JWT with a refresh and access tokens in the payload, the refresh token is long lived and the access token is short lived. When we send this JWT to the user it will be a secure httpOnly samesite token to prevent js from being able to access it and to prevent it being used in xss or csrf attacks. The user can use the /refresh route with a valid refresh token to be able to get a new access token and a new refresh token, we can then expire the old tokens.

## Feedback

Your answer demonstrates a good grasp of the overall flow but has some critical inaccuracies in terminology that would be flagged in an interview.

**Critique:**

*   **Correctness:** You correctly identified the need for HTTPS, slow password hashing with a salt (like bcrypt), storing tokens in `HttpOnly` cookies with `SameSite` flags, and using a refresh token rotation strategy. However, you used the term "encryption" when you should have used "hashing" for passwords, which is a significant distinction. Also, the access and refresh tokens are two separate tokens, not two items within the payload of a single JWT.
*   **Completeness:** You covered the most important parts of the lifecycle: registration, password storage, token issuance, secure client-side storage, and token renewal.
*   **Interview Suitability:** The core ideas are there, but the imprecise language ("encryption" for "hashing", the description of the JWT payload) would weaken the answer. An interviewer at a fintech company will expect precision on these security fundamentals.

## Model Answer

"For authentication, on user registration, I'd hash the password using a slow, salted algorithm like bcrypt or Argon2 and store only the hash.

Upon successful login, the server would generate two tokens: a short-lived JWT access token (e.g., 15 minutes) and a long-lived, opaque refresh token (e.g., 7 days). Both would be sent to the client in separate `HttpOnly`, `Secure`, and `SameSite=Strict` cookies. This prevents XSS from stealing tokens and CSRF from making unauthorized requests.

The access token is sent with every API call in the `Authorization` header, which the client-side code reads from memory, not the cookie. When it expires, the client calls a `/refresh_token` endpoint. This endpoint expects the refresh token cookie, validates it, and if valid, issues a new access token and a new rotated refresh token."
