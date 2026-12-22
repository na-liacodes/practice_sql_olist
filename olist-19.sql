-- Review Sentiment Breakdown: In order_reviews, classify every review into 'Negative' (scores 1–2), 'Neutral' (score 3), or 'Positive' (scores 4–5). 
-- Count how many reviews fall into each bucket, and add a column showing what percentage of total reviews each sentiment represents.
SELECT
	(CASE
		WHEN review_score > 3 THEN 'Positive'
		WHEN review_score < 3 THEN 'Negative'
		ELSE 'Neutral'
	END) as review_type,
	count(*) as reviews,
	ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM order_reviews), 2) AS percentage
FROM order_reviews
GROUP BY review_type
;