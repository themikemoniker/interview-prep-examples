# Interview Question 6

## Question

You've mentioned that HTTPS protects passwords in transit. Explain *how* the TLS handshake prevents a network attacker from reading the password, even if they can intercept all the network packets. What specific part of the handshake establishes the shared secret key?

## Your Answer

the tls handshake uses both asymetric and symmetric encrpytion. The server provides a ssl certificate which contains the server's public key and a signature from the certificate authority. after this the client constructs a secrety symemetric key and encrypts it using that public key to then share it with the server. I don't remember the name of this part of the handshake so i described it instead.

## Feedback

Your answer is on the right track and captures the core concept of hybrid encryption, which is excellent.

**Critique:**

*   **Correctness:** You are correct that the handshake uses both asymmetric (public/private key) and symmetric encryption, and that the server's certificate is used to prove its identity. Your description of the key exchange—where the client encrypts a secret with the server's public key—is accurate for an older method called **RSA key exchange**.
*   **Completeness:** The main thing missing is the modern approach. Most modern TLS connections (TLS 1.2 and 1.3) no longer use RSA key exchange. Instead, they use **Diffie-Hellman Ephemeral (DHE)** or **Elliptic Curve Diffie-Hellman Ephemeral (ECDHE)**. This is a critical distinction for a security-focused role.
*   **Interview Suitability:** Your answer is good because it shows you understand the fundamentals. However, describing the outdated RSA key exchange is a red flag. Mentioning Diffie-Hellman and its benefit, "Perfect Forward Secy," would make this a much stronger, more impressive answer.

## Model Answer

"TLS protects data by using a hybrid cryptosystem. The handshake uses slow, expensive **asymmetric cryptography** to authenticate the server and securely establish a shared secret, and then uses that secret to perform fast, cheap **symmetric encryption** on the actual application data, like the password.

Specifically, the handshake prevents interception because the shared symmetric key is never actually sent over the wire. In a modern TLS 1.3 handshake, the client and server both generate a temporary, single-use key pair. This is the **Diffie-Hellman** part of the handshake. They exchange the public parts of these temporary keys and, through a mathematical property, can both independently compute the exact same shared secret.

An attacker intercepting the packets only sees the public components and cannot compute the secret. This method provides **Perfect Forward Secy**, meaning even if an attacker steals the server's long-term private key later, they still can't decrypt our past session."
