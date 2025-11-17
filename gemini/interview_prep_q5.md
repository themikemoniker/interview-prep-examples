# Interview Question 5

## Question

Explain the difference between XSS and CSRF. Now, consider an application that stores JWTs in `localStorage`. Which of these two attacks is the primary threat to stealing that JWT, and why is an application that uses `HttpOnly` cookies for sessions largely immune to that specific theft vector?

## Your Answer

**Part 1:** xss is where an attacker injects js into an html page either thorugh a comment, url parameter, image source etc. This script is now run on users' browers and can be used to steal credentials and other info displayed on the client.

**Part 2:** csrf is cross site request forgery, there is a vulnerability in another page that allows the attacker to send requests to apis of other sites using the compromised browser. JWTs stored in local storage is primarily targeted by xss attacks. HttpOnly cookies are a defense against xss mostly because the js payload cant access those cookies.

## Feedback

Excellent, you've correctly identified the key relationships. Your answer is solid.

**Critique:**

*   **Correctness:** Your definitions are mostly correct. You rightly state that XSS is the primary threat to `localStorage` and that `HttpOnly` cookies are the defense. Your definition of CSRF is a bit imprecise; the core of CSRF is not a vulnerability on another page, but rather tricking an authenticated user's browser into sending a request to a site where they are logged in, with the browser automatically attaching the session cookies.
*   **Completeness:** You answered all parts of the question.
*   **Interview Suitability:** This is a strong answer. Making the CSRF definition more precise and drawing a sharper contrast between the two attacks would elevate it to a great answer.

## Model Answer

"XSS, or Cross-Site Scripting, is an injection attack where an attacker gets a malicious script to run in a victim's browser. It exploits the user's trust in the website. CSRF, or Cross-Site Request Forgery, is an attack that tricks an authenticated user's browser into sending an unintended, state-changing request to a web application. It exploits the website's trust in the user's browser, which automatically sends credentials like session cookies.

For a JWT stored in `localStorage`, **XSS is the primary threat**. An XSS script can simply read the token with `localStorage.getItem('jwt')` and send it to the attacker.

An application using `HttpOnly` cookies is immune to this specific theft vector because the `HttpOnly` flag makes the cookie inaccessible to any JavaScript running on the page. Even if an XSS vulnerability exists, the attacker's script cannot read the cookie's value, so it cannot be stolen."
