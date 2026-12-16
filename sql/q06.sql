-- Q6 Margin per night order and per day order.
SELECT round(avg(cm) FILTER (WHERE hour_ist < 4), 1) AS cm_night, round(avg(cm) FILTER (WHERE hour_ist >= 4), 1) AS cm_day FROM margin;
