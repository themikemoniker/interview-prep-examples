# Interview Question 3

## Question

A user reports that their transaction history page is loading very slowly. The endpoint for this page, `GET /api/transactions`, returns a list of transactions, and for each transaction, it includes details about the recipient. What is a common performance issue that could cause this, and how would you go about diagnosing and fixing it? Name the tools or commands you would use.

## Your Answer

This could be an N+1 issue, you can diagnose it using the explain sql statement, usually you can fix n+1 issues by doing 2 queries. The first will return a list of all of the transactions, then in the second you use the in keyword to use just one query to get the details about the recipients all in one go.

## Feedback

You've correctly identified the likely problem and a valid solution. This is a good, direct answer.

**Critique:**

*   **Correctness:** Your diagnosis of an N+1 query is spot on, as is the proposed fix using a second query with an `IN` clause. Using `EXPLAIN` is the correct way to analyze the query performance.
*   **Completeness:** Your answer is good, but could be stronger by mentioning two things:
    1.  The alternative and often preferred solution: using a `JOIN` to fetch all the data in a single query.
    2.  The diagnostic step of checking application logs, which would clearly show the repeated N+1 query pattern.
*   **Interview Suitability:** This is a solid answer. You identified the problem and a fix. To make it a "great" answer, you would structure it as a clear process: first how you'd confirm the diagnosis, then the potential solutions with their trade-offs.

## Model Answer

"This sounds like a classic N+1 query problem. The code is likely fetching a list of transactions and then looping through them, making a separate database call for each one to get the recipient's details.

My first step to diagnose this would be to inspect the SQL logs for the API server while hitting the endpoint. The N+1 pattern of one `SELECT` followed by many individual `SELECT`s would be obvious. To analyze the queries themselves, I'd use `EXPLAIN ANALYZE` on the main query to check for things like table scans.

To fix it, I'd refactor the data access logic. The best approach is usually a single query with a `JOIN`, like `SELECT * FROM transactions JOIN users ON transactions.recipient_id = users.id`. Alternatively, if the ORM supports it, I would use eager loading or preloading, which often uses a second query with a `WHERE id IN (...)` clause, just as you described. Both solutions reduce N+1 database calls to just two."
