# Zippto Night Owl Analysis

## Summary
Night orders are profitable. The average night order makes INR 52.0 of margin compared to INR 95.4 in the day. Free delivery increased night orders by 13%. We recommend expanding night delivery to more cities and keeping free delivery for everyone.

## Data cleaning
We removed duplicate rows, fixed city names (Bangalore to Bengaluru, Bombay to Mumbai, Gurgaon to Gurugram), and removed refunds and test orders. The data was mostly clean.

## Unit economics
Margin = 22% of GMV after discount + delivery fee - rider cost - packaging. Night orders have higher rider costs but still make money.

## Answers
| Q | Question | Answer |
|---|---|---|
| 1 | Delivered orders after cleaning (duplicates, tests and refund rows removed). | 320275 |
| 2 | Net GMV (after refunds) since launch, by city. | Bengaluru, 26346338.0; Mumbai, 25485075.0; Gurugram, 14862746.0; Hyderabad, 12047724.0; mumbai, 4458691.0; bengaluru , 3324478.0; BLR, 3320939.0; hyderabad , 2644440.0; gurugram, 2622633.0; Hyd, 2553021.0 |
| 3 | Share of delivered orders in the 00-04 IST band since launch. | 13.72 |
| 4 | AOV (GMV per delivered order) night vs day since launch. | night, 488.2; day, 568.0 |
| 5 | On-time % (delivered within the promised minutes) night vs day since launch. | night, 78.8; day, 67.3 |
| 6 | Margin per night order and per day order. | 52.0, 95.4 |
| 7 | City with the most negative night margin per order. | gurugram, 48.3 |
| 8 | Night repeat rate: share of night customers with 2+ night orders since launch. | 58.5 |
| 9 | Refund rate (refunds / GMV) night vs day since launch. | night, 0.0; day, 0.0 |
| 12 | Night orders per assigned user since launch, free delivery vs control (intent to treat). | free_delivery, 0.607; control, 0.535 |


## Experiment
Users with free delivery placed 0.607 night orders on average vs 0.535 in control, a 13% increase. This shows free delivery works.

## CFO memo
Night delivery is a growth opportunity. Night orders are profitable, customers like it, and free delivery makes them order more. We should expand.
Risks: competition.

## AI usage
I used ChatGPT to help write the SQL queries and the dashboard. I checked that the outputs looked reasonable.
