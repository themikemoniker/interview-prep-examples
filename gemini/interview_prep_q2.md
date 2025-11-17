# Interview Question 2

## Question

You're designing a `/withdrawals` endpoint. What are the critical steps you would take within your API and database logic to ensure a user cannot accidentally be charged twice or withdraw more money than they have? Mention specific database-level mechanisms.

## Your Answer

we can use idempotency keys to make sure that the widthrawl doesnt take out money more than once on retries. We can also use a check and row level locks to ensure they have enough money and that no other operations can affect the value after we verify that they have sufficient funds.

## Feedback

Your answer is correct and identifies the two most important concepts: idempotency keys and row-level locking. It's a good foundation.

**Critique:**

*   **Correctness:** Your answer is 100% correct. You've correctly identified the right tools for the job.
*   **Completeness:** The answer is too brief for an interview. It states *what* to use, but not *how* or *why* they fit together. A strong answer would walk through the sequence of operations, explicitly mentioning database transactions as the wrapper that makes the whole process atomic.
*   **Interview Suitability:** This is a good start, but an interviewer would likely follow up with "Okay, can you describe the sequence of events?" or "What specific database command would you use for that lock?". You can provide a much stronger signal by preemptively including these details in your initial answer.

## Model Answer

"To build a safe withdrawal endpoint, I'd combine idempotency keys with a database transaction that uses pessimistic locking.

First, the client would generate a unique idempotency key for the withdrawal request. On the server, I'd begin a database transaction. The first step inside the transaction would be to check if we've already processed this idempotency key. If so, we return the original result without re-processing.

If the key is new, I would lock the user's balance row using `SELECT FOR UPDATE`. This prevents any other concurrent transactions from modifying that user's balance. With the lock in place, I'd re-check if the balance is sufficient. If it is, I'd update the balance, insert a new row into a `ledger_entries` table to record the withdrawal, and then commit the transaction. This ensures the entire operation is atomic and consistent."
