# Interview Question 4

## Question

An attacker has stolen a user's valid refresh token. They do not have the corresponding access token. What is the immediate risk, and what is your incident response plan? Describe the steps you would take to contain and remediate this.

## Your Answer

The risk is that they can use the refresh endpoint to get a valid access token and the next refresh token. A good response to this is to close all sessions and to expire all existing tokens and to require the user to authenticate again.

## Feedback

Your answer is correct and addresses the core risk and the necessary remediation.

**Critique:**

*   **Correctness:** You are right on both points. The attacker can mint new access tokens, and the correct response is to invalidate the user's sessions and force re-authentication.
*   **Completeness:** The answer is good but could be more detailed on the "how." An interviewer would be impressed if you described the server-side mechanism that *enables* you to "expire all existing tokens." You could also mention how certain token strategies can help you *detect* the theft.
*   **Interview Suitability:** This is a solid answer. Adding implementation details would make it great, as it shows you're thinking about how to build such a system, not just the abstract principles.

## Model Answer

"The immediate risk is total account takeover. The attacker can use the stolen refresh token at the `/refresh` endpoint to generate a new, valid access token and a new refresh token, giving them persistent access to the user's account.

My incident response plan would be:
1.  **Containment:** Immediately revoke the stolen refresh token family on the server-side. This requires a database of active refresh tokens or a revocation list. We would delete the token's record, so any further attempts to use it will fail.
2.  **Remediation:** We would then forcibly expire all other active sessions for that user to be safe, and force a global logout. The user would be prompted to sign in again, and we would likely trigger a mandatory password reset.
3.  **Detection:** This is also why refresh token rotation is critical. If the legitimate user's client tries to use a refresh token that the attacker has *already used*, our server would see a request with an invalidated token. This is a strong signal of token theft, and we can use that event to automatically trigger the revocation of the entire token family and alert our security team."
