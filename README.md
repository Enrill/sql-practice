# SQL 문제 풀이

LeetCode·HackerRank에서 정답 처리된 SQL(MySQL) 풀이 모음. 문제마다 `.sql` 파일 1개, 파일 맨 위에 문제 링크·난이도·풀이일·사용 개념을 적었다.

## 요약

| 사이트 | 문제 수 | 구성 |
|---|---|---|
| LeetCode | 63 | Easy 41 · Medium 20 · Hard 2 |
| HackerRank | 13 | Advanced Join 1 · Advanced Select 1 · Aggregation 5 · Basic Join 5 · Basic Select 1 |
| **합계 (코드 공개)** | **76** | |
| solvesql (데이터리안 연습문제) | 33 | 코드 비공개 — 아래 [데이터리안 연습문제](#데이터리안-연습문제-solvesql) 참고 |

**자주 쓴 개념** (풀이 코드 기준 자동 집계): GROUP BY·집계 36 · JOIN 30 · 서브쿼리 22 · HAVING 11 · CASE 10 · 윈도우 함수 9 · 날짜 함수 8 · CTE 7 · UNION 5 · 문자열 함수 3

관련 분석 프로젝트: [olist-analysis](https://github.com/Enrill/olist-analysis) — MySQL로 이커머스 낮은 리뷰 원인 분석

## 수강 이력

| 과정 | 기간 | 진도 | 주요 내용 |
|---|---|---|---|
| 데이터리안 SQL 데이터 분석 캠프 \| 실전반 | 2026.05 ~ 2026.06 (4주) | 74강 중 73강 완료 (98%) | 서브쿼리(WHERE·FROM·SELECT절, Correlated), 리텐션 분석(클래식·롤링, 코호트), 퍼널 분석·유입 채널별 전환율, 정규표현식, 윈도우 함수(LEAD/LAG, ROW_NUMBER, Frame), 세션 정의 |

## 데이터리안 연습문제 (solvesql)

데이터리안 SQL 캠프 실전반을 들으며 [solvesql](https://solvesql.com)에서 정답 처리한 문제 기록이다. solvesql은 문제와 정답 코드를 외부에 공유하지 못하게 하고 있어서 **풀이 코드는 올리지 않고 통계만 적었다.**

| 항목 | 내용 |
|---|---|
| 정답 처리 | 33문제 (2026.03 ~ 2026.06) |
| 문제 모음 | 데이터리안 캠프 실전반 23 · Advent of SQL 2024 10 · 입문반 2 · 마스터반 1 (한 문제가 여러 모음에 속하기도 함) |
| 난이도 | Lv.1 5 · Lv.2 7 · Lv.3 4 · Lv.4 10 · Lv.5 7 |
| 분류 | Aggregate 7 · JOIN·UNION 5 · Subquery·CTE 5 · Window Function 5 · Analytics 4 · CASE·IF 4 · String·Date 3 |
| 자주 쓴 개념 | GROUP BY·집계 20 · CTE 17 · 서브쿼리 14 · JOIN 10 · 윈도우 함수 10 · 날짜 함수 10 · CASE 8 · HAVING 5 · 문자열 함수 3 · UNION 1 |
| 다룬 데이터 | GA 이벤트 로그(퍼널·세션), 이커머스 주문(리텐션·카테고리 비율), 대기오염 일별 측정(이동평균·누적합), Olist 주문 등 |

## LeetCode

| # | 문제 | 난이도 | 사용 개념 | 풀이 |
|---|---|---|---|---|
| 175 | [Combine Two Tables](https://leetcode.com/problems/combine-two-tables/) | Easy | JOIN | [SQL](leetcode/easy/0175_combine_two_tables.sql) |
| 176 | [Second Highest Salary](https://leetcode.com/problems/second-highest-salary/) | Medium | 서브쿼리 | [SQL](leetcode/medium/0176_second_highest_salary.sql) |
| 178 | [Rank Scores](https://leetcode.com/problems/rank-scores/) | Medium | 윈도우 함수 | [SQL](leetcode/medium/0178_rank_scores.sql) |
| 180 | [Consecutive Numbers](https://leetcode.com/problems/consecutive-numbers/) | Medium | 서브쿼리, 윈도우 함수 | [SQL](leetcode/medium/0180_consecutive_numbers.sql) |
| 181 | [Employees Earning More Than Their Managers](https://leetcode.com/problems/employees-earning-more-than-their-managers/) | Easy | JOIN | [SQL](leetcode/easy/0181_employees_earning_more_than_their_managers.sql) |
| 183 | [Customers Who Never Order](https://leetcode.com/problems/customers-who-never-order/) | Easy | JOIN | [SQL](leetcode/easy/0183_customers_who_never_order.sql) |
| 184 | [Department Highest Salary](https://leetcode.com/problems/department-highest-salary/) | Medium | JOIN, 서브쿼리, 윈도우 함수, GROUP BY·집계 | [SQL](leetcode/medium/0184_department_highest_salary.sql) |
| 185 | [Department Top Three Salaries](https://leetcode.com/problems/department-top-three-salaries/) | Hard | JOIN, 서브쿼리, CTE, 윈도우 함수 | [SQL](leetcode/hard/0185_department_top_three_salaries.sql) |
| 196 | [Delete Duplicate Emails](https://leetcode.com/problems/delete-duplicate-emails/) | Easy | JOIN | [SQL](leetcode/easy/0196_delete_duplicate_emails.sql) |
| 197 | [Rising Temperature](https://leetcode.com/problems/rising-temperature/) | Easy | 날짜 함수 | [SQL](leetcode/easy/0197_rising_temperature.sql) |
| 262 | [Trips and Users](https://leetcode.com/problems/trips-and-users/) | Hard | JOIN, GROUP BY·집계, CASE | [SQL](leetcode/hard/0262_trips_and_users.sql) |
| 511 | [Game Play Analysis I](https://leetcode.com/problems/game-play-analysis-i/) | Easy | 서브쿼리, CTE, 윈도우 함수 | [SQL](leetcode/easy/0511_game_play_analysis_i.sql) |
| 550 | [Game Play Analysis IV](https://leetcode.com/problems/game-play-analysis-iv/) | Medium | JOIN, 서브쿼리, CTE, GROUP BY·집계, 날짜 함수 | [SQL](leetcode/medium/0550_game_play_analysis_iv.sql) |
| 570 | [Managers with at Least 5 Direct Reports](https://leetcode.com/problems/managers-with-at-least-5-direct-reports/) | Medium | JOIN, GROUP BY·집계, HAVING | [SQL](leetcode/medium/0570_managers_with_at_least_5_direct_reports.sql) |
| 577 | [Employee Bonus](https://leetcode.com/problems/employee-bonus/) | Easy | JOIN | [SQL](leetcode/easy/0577_employee_bonus.sql) |
| 584 | [Find Customer Referee](https://leetcode.com/problems/find-customer-referee/) | Easy |  | [SQL](leetcode/easy/0584_find_customer_referee.sql) |
| 585 | [Investments in 2016](https://leetcode.com/problems/investments-in-2016/) | Medium | 서브쿼리, GROUP BY·집계, HAVING | [SQL](leetcode/medium/0585_investments_in_2016.sql) |
| 586 | [Customer Placing the Largest Number of Orders](https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/) | Easy | GROUP BY·집계 | [SQL](leetcode/easy/0586_customer_placing_the_largest_number_of_orders.sql) |
| 595 | [Big Countries](https://leetcode.com/problems/big-countries/) | Easy |  | [SQL](leetcode/easy/0595_big_countries.sql) |
| 596 | [Classes With at Least 5 Students](https://leetcode.com/problems/classes-with-at-least-5-students/) | Easy | GROUP BY·집계, HAVING | [SQL](leetcode/easy/0596_classes_with_at_least_5_students.sql) |
| 602 | [Friend Requests II: Who Has the Most Friends](https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/) | Medium | 서브쿼리, CTE, GROUP BY·집계, UNION | [SQL](leetcode/medium/0602_friend_requests_ii_who_has_the_most_friends.sql) |
| 607 | [Sales Person](https://leetcode.com/problems/sales-person/) | Easy | 서브쿼리, CTE | [SQL](leetcode/easy/0607_sales_person.sql) |
| 608 | [Tree Node](https://leetcode.com/problems/tree-node/) | Medium | 서브쿼리, CASE | [SQL](leetcode/medium/0608_tree_node.sql) |
| 610 | [Triangle Judgement](https://leetcode.com/problems/triangle-judgement/) | Easy |  | [SQL](leetcode/easy/0610_triangle_judgement.sql) |
| 619 | [Biggest Single Number](https://leetcode.com/problems/biggest-single-number/) | Easy | 서브쿼리, GROUP BY·집계, HAVING | [SQL](leetcode/easy/0619_biggest_single_number.sql) |
| 620 | [Not Boring Movies](https://leetcode.com/problems/not-boring-movies/) | Easy |  | [SQL](leetcode/easy/0620_not_boring_movies.sql) |
| 626 | [Exchange Seats](https://leetcode.com/problems/exchange-seats/) | Medium | 윈도우 함수, CASE | [SQL](leetcode/medium/0626_exchange_seats.sql) |
| 1045 | [Customers Who Bought All Products](https://leetcode.com/problems/customers-who-bought-all-products/) | Medium | 서브쿼리, GROUP BY·집계, HAVING | [SQL](leetcode/medium/1045_customers_who_bought_all_products.sql) |
| 1050 | [Actors and Directors Who Cooperated At Least Three Times](https://leetcode.com/problems/actors-and-directors-who-cooperated-at-least-three-times/) | Easy | GROUP BY·집계, HAVING | [SQL](leetcode/easy/1050_actors_and_directors_who_cooperated_at_least_three_times.sql) |
| 1068 | [Product Sales Analysis I](https://leetcode.com/problems/product-sales-analysis-i/) | Easy | JOIN, 날짜 함수 | [SQL](leetcode/easy/1068_product_sales_analysis_i.sql) |
| 1070 | [Product Sales Analysis III](https://leetcode.com/problems/product-sales-analysis-iii/) | Medium | 서브쿼리, 윈도우 함수, 날짜 함수 | [SQL](leetcode/medium/1070_product_sales_analysis_iii.sql) |
| 1075 | [Project Employees I](https://leetcode.com/problems/project-employees-i/) | Easy | JOIN, GROUP BY·집계 | [SQL](leetcode/easy/1075_project_employees_i.sql) |
| 1084 | [Sales Analysis III](https://leetcode.com/problems/sales-analysis-iii/) | Easy | JOIN, GROUP BY·집계, HAVING | [SQL](leetcode/easy/1084_sales_analysis_iii.sql) |
| 1141 | [User Activity for the Past 30 Days I](https://leetcode.com/problems/user-activity-for-the-past-30-days-i/) | Easy | GROUP BY·집계, 날짜 함수 | [SQL](leetcode/easy/1141_user_activity_for_the_past_30_days_i.sql) |
| 1148 | [Article Views I](https://leetcode.com/problems/article-views-i/) | Easy |  | [SQL](leetcode/easy/1148_article_views_i.sql) |
| 1164 | [Product Price at a Given Date](https://leetcode.com/problems/product-price-at-a-given-date/) | Medium | JOIN, 서브쿼리, CTE, GROUP BY·집계, UNION | [SQL](leetcode/medium/1164_product_price_at_a_given_date.sql) |
| 1174 | [Immediate Food Delivery II](https://leetcode.com/problems/immediate-food-delivery-ii/) | Medium | 서브쿼리, GROUP BY·집계, CASE | [SQL](leetcode/medium/1174_immediate_food_delivery_ii.sql) |
| 1179 | [Reformat Department Table](https://leetcode.com/problems/reformat-department-table/) | Easy | GROUP BY·집계, CASE, 날짜 함수 | [SQL](leetcode/easy/1179_reformat_department_table.sql) |
| 1193 | [Monthly Transactions I](https://leetcode.com/problems/monthly-transactions-i/) | Medium | GROUP BY·집계, CASE, 날짜 함수 | [SQL](leetcode/medium/1193_monthly_transactions_i.sql) |
| 1204 | [Last Person to Fit in the Bus](https://leetcode.com/problems/last-person-to-fit-in-the-bus/) | Medium | 서브쿼리, 윈도우 함수 | [SQL](leetcode/medium/1204_last_person_to_fit_in_the_bus.sql) |
| 1211 | [Queries Quality and Percentage](https://leetcode.com/problems/queries-quality-and-percentage/) | Easy | GROUP BY·집계 | [SQL](leetcode/easy/1211_queries_quality_and_percentage.sql) |
| 1251 | [Average Selling Price](https://leetcode.com/problems/average-selling-price/) | Easy | JOIN, GROUP BY·집계 | [SQL](leetcode/easy/1251_average_selling_price.sql) |
| 1280 | [Students and Examinations](https://leetcode.com/problems/students-and-examinations/) | Easy | JOIN, GROUP BY·집계 | [SQL](leetcode/easy/1280_students_and_examinations.sql) |
| 1321 | [Restaurant Growth](https://leetcode.com/problems/restaurant-growth/) | Medium | 서브쿼리, CTE, 윈도우 함수, GROUP BY·집계 | [SQL](leetcode/medium/1321_restaurant_growth.sql) |
| 1327 | [List the Products Ordered in a Period](https://leetcode.com/problems/list-the-products-ordered-in-a-period/) | Easy | JOIN, GROUP BY·집계, HAVING, 날짜 함수 | [SQL](leetcode/easy/1327_list_the_products_ordered_in_a_period.sql) |
| 1341 | [Movie Rating](https://leetcode.com/problems/movie-rating/) | Medium | JOIN, 서브쿼리, GROUP BY·집계, UNION | [SQL](leetcode/medium/1341_movie_rating.sql) |
| 1378 | [Replace Employee ID With The Unique Identifier](https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/) | Easy | JOIN | [SQL](leetcode/easy/1378_replace_employee_id_with_the_unique_identifier.sql) |
| 1484 | [Group Sold Products By The Date](https://leetcode.com/problems/group-sold-products-by-the-date/) | Easy | GROUP BY·집계, 문자열 함수 | [SQL](leetcode/easy/1484_group_sold_products_by_the_date.sql) |
| 1517 | [Find Users With Valid E-Mails](https://leetcode.com/problems/find-users-with-valid-e-mails/) | Easy |  | [SQL](leetcode/easy/1517_find_users_with_valid_e_mails.sql) |
| 1527 | [Patients With a Condition](https://leetcode.com/problems/patients-with-a-condition/) | Easy |  | [SQL](leetcode/easy/1527_patients_with_a_condition.sql) |
| 1581 | [Customer Who Visited but Did Not Make Any Transactions](https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/) | Easy | JOIN, GROUP BY·집계 | [SQL](leetcode/easy/1581_customer_who_visited_but_did_not_make_any_transactions.sql) |
| 1633 | [Percentage of Users Attended a Contest](https://leetcode.com/problems/percentage-of-users-attended-a-contest/) | Easy | JOIN, 서브쿼리, GROUP BY·집계 | [SQL](leetcode/easy/1633_percentage_of_users_attended_a_contest.sql) |
| 1661 | [Average Time of Process per Machine](https://leetcode.com/problems/average-time-of-process-per-machine/) | Easy | GROUP BY·집계, CASE | [SQL](leetcode/easy/1661_average_time_of_process_per_machine.sql) |
| 1667 | [Fix Names in a Table](https://leetcode.com/problems/fix-names-in-a-table/) | Easy | 문자열 함수 | [SQL](leetcode/easy/1667_fix_names_in_a_table.sql) |
| 1683 | [Invalid Tweets](https://leetcode.com/problems/invalid-tweets/) | Easy | 문자열 함수 | [SQL](leetcode/easy/1683_invalid_tweets.sql) |
| 1729 | [Find Followers Count](https://leetcode.com/problems/find-followers-count/) | Easy | GROUP BY·집계 | [SQL](leetcode/easy/1729_find_followers_count.sql) |
| 1731 | [The Number of Employees Which Report to Each Employee](https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/) | Easy | JOIN, GROUP BY·집계 | [SQL](leetcode/easy/1731_the_number_of_employees_which_report_to_each_employee.sql) |
| 1757 | [Recyclable and Low Fat Products](https://leetcode.com/problems/recyclable-and-low-fat-products/) | Easy |  | [SQL](leetcode/easy/1757_recyclable_and_low_fat_products.sql) |
| 1789 | [Primary Department for Each Employee](https://leetcode.com/problems/primary-department-for-each-employee/) | Easy | 서브쿼리, GROUP BY·집계, HAVING | [SQL](leetcode/easy/1789_primary_department_for_each_employee.sql) |
| 1907 | [Count Salary Categories](https://leetcode.com/problems/count-salary-categories/) | Medium | CASE, UNION | [SQL](leetcode/medium/1907_count_salary_categories.sql) |
| 1934 | [Confirmation Rate](https://leetcode.com/problems/confirmation-rate/) | Medium | JOIN, GROUP BY·집계 | [SQL](leetcode/medium/1934_confirmation_rate.sql) |
| 1978 | [Employees Whose Manager Left the Company](https://leetcode.com/problems/employees-whose-manager-left-the-company/) | Easy | JOIN | [SQL](leetcode/easy/1978_employees_whose_manager_left_the_company.sql) |
| 2356 | [Number of Unique Subjects Taught by Each Teacher](https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/) | Easy | GROUP BY·집계 | [SQL](leetcode/easy/2356_number_of_unique_subjects_taught_by_each_teacher.sql) |

## HackerRank

| 분류 | 문제 | 난이도 | 사용 개념 | 풀이 |
|---|---|---|---|---|
| Advanced Join | [Symmetric Pairs](https://www.hackerrank.com/challenges/symmetric-pairs/problem) | Medium | JOIN, GROUP BY·집계, HAVING, UNION | [SQL](hackerrank/advanced_join/symmetric_pairs.sql) |
| Advanced Select | [Type of Triangle](https://www.hackerrank.com/challenges/what-type-of-triangle/problem) | Easy | CASE | [SQL](hackerrank/advanced_select/what_type_of_triangle.sql) |
| Aggregation | [Top Earners](https://www.hackerrank.com/challenges/earnings-of-employees/problem) | Easy | 서브쿼리 | [SQL](hackerrank/aggregation/earnings_of_employees.sql) |
| Aggregation | [Population Density Difference](https://www.hackerrank.com/challenges/population-density-difference/problem) | Easy |  | [SQL](hackerrank/aggregation/population_density_difference.sql) |
| Aggregation | [Revising Aggregations - The Sum Function](https://www.hackerrank.com/challenges/revising-aggregations-sum/problem) | Easy |  | [SQL](hackerrank/aggregation/revising_aggregations_sum.sql) |
| Aggregation | [Revising Aggregations - Averages](https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem) | Easy |  | [SQL](hackerrank/aggregation/revising_aggregations_the_average_function.sql) |
| Aggregation | [Revising Aggregations - The Count Function](https://www.hackerrank.com/challenges/revising-aggregations-the-count-function/problem) | Easy |  | [SQL](hackerrank/aggregation/revising_aggregations_the_count_function.sql) |
| Basic Join | [African Cities](https://www.hackerrank.com/challenges/african-cities/problem) | Easy | JOIN | [SQL](hackerrank/basic_join/african_cities.sql) |
| Basic Join | [Population Census ](https://www.hackerrank.com/challenges/asian-population/problem) | Easy | JOIN | [SQL](hackerrank/basic_join/asian_population.sql) |
| Basic Join | [Average Population of Each Continent](https://www.hackerrank.com/challenges/average-population-of-each-continent/problem) | Easy | JOIN, GROUP BY·집계 | [SQL](hackerrank/basic_join/average_population_of_each_continent.sql) |
| Basic Join | [Contest Leaderboard](https://www.hackerrank.com/challenges/contest-leaderboard/problem) | Medium | JOIN, 서브쿼리, GROUP BY·집계, HAVING | [SQL](hackerrank/basic_join/contest_leaderboard.sql) |
| Basic Join | [The Report](https://www.hackerrank.com/challenges/the-report/problem) | Medium | JOIN, CASE | [SQL](hackerrank/basic_join/the_report.sql) |
| Basic Select | [Weather Observation Station 4](https://www.hackerrank.com/challenges/weather-observation-station-4/problem) | Easy |  | [SQL](hackerrank/basic_select/weather_observation_station_4.sql) |

## 정리 방식

- 같은 문제를 여러 번 제출한 경우 가장 최근의 정답(Accepted) 풀이만 남겼다.
- 사용 개념은 풀이 코드의 키워드로 자동 분류한 것이라 대략적인 참고용이다.
