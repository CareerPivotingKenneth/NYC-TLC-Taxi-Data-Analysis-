# NYC-TLC-Taxi-Data-Analysis-
<img width="2048" height="768" alt="NYC Yellow Taxi Data Analysis Banner" src="https://github.com/user-attachments/assets/aff2aec4-6d41-490c-955a-72fd5879d5f3" />

## OVERVIEW: 
New York City's Yellow Taxi industry operates in a highly dynamic urban transportation environment. Demand fluctuates throughout the day, across weekdays and weekends, and between different neighborhoods. These variations create operational challenges for taxi operators, industry associations, and transportation stakeholders who need to understand where and when taxi services are being utilized.

However, understanding the industry's performance requires more than simply looking at total trip counts. Stakeholders also need to understand trip characteristics, recorded fare patterns, payment behavior, and the reliability of the underlying records.

To provide an evidence-based perspective, an independent data analyst conducts a nine-month analysis of NYC TLC Yellow Taxi trip records, covering January through September 2026.
The objective is to transform millions of individual trip records into meaningful market intelligence that can help stakeholders understand demand patterns, assess recorded transaction activity, and identify operational and data-quality trends.

Here is the NYC TLC Data Page: 
[NYC Taxi & Limousine Commission Trip Record Data Page](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)

#### QUESTIONS:

1.	When and where does the Yellow Taxi demand concentrate? 
2.	What factors are associated with higher recorded trip charges?
3.	How do trip distance, duration, and timing affect taxi operations? 
4.	What unusual payments and fare patterns appear in the dataset? 

## EXECUTIVE SUMMARY 

**1.	When and where does the Yellow Taxi Demand concentrate?**
<img width="1307" height="717" alt="Q1" src="https://github.com/user-attachments/assets/1898bfbd-ce3a-4c25-9a46-5c8c931e2be7" />

  **Evening has the biggest demand of Yellow Taxi throughout the day:** After counting the total transaction counts across the hours of the day, it indicates that 6 PM, 5 PM, and 7 PM have the highest transactions, having 2,394,860; 2,188,903; and 2,173,395 transactions respectively within the entire 9-month database. 
Weekends average more transactions per day than weekdays: After getting the average transaction counts of Saturdays, and Sundays against Mondays to Fridays with their counts throughout the 9-month data, it states that weekends have 119,884.20 average transaction while weekdays have the average transaction of 116,319.87 indicating that taxis have slightly more demands during weekends than weekdays.

  **Top 5 Pick-Up Locations:** After analyzing and getting the transaction counts of the pick-up locations, it is found out that following have the highest transaction volume across the 9-month database: Southern Upper East Side Manhattan (1,473,224), Center Midtown Manhattan (1,358,279), JFK Airport (1,333,117), Northern Upper East Side Manhattan (1,315,230), and Penn Station of Maddison Square Garden (1,019,606).

  **Yellow Taxi’s transaction count month-over-month:** From January to September, transaction volume fluctuated significantly before showing a strong recovery in September. After a sharp 18.91% drop in February (down to roughly 3.02M transactions), activity rebounded strongly in March with a 30.85% surge and peaked in May at 4.09M transactions (+6.78%). This was followed by a steady summer slowdown across June (-6.20%), July (-8.00%), and August (-5.48%), hitting a post-spring low of 3.34M before bouncing back with a 16.16% jump in September to reach 3.88M transactions.

**2.	What factors are associated with higher recorded trip charge?**
<img width="1338" height="737" alt="Q2 Dashboard" src="https://github.com/user-attachments/assets/ffef8fd4-c4d1-4e87-b50f-824e9a30a056" />

  **Fare Composition:** On average, a taxi ride costs $30.60, with the base fare making up the vast majority of the bill at $21.65 (70.77%). The remaining 29.23% comes from variable additions, led by passenger tips at $2.87 (9.38%) and congestion surcharges at $1.67 (5.47%). Smaller fees, including extra charges ($1.14), improvement surcharges ($0.98), tolls ($0.55), the CBD congestion fee ($0.54), MTA tax ($0.49), and airport fees ($0.13), each account for less than 4% of the total cost.  

  **Distance and Duration:** According to the official website of New York TLC the taxi fare is being measured by the built-in program with the rate of $3.50 per mile ($0.70 per 1/5 mile) when moving faster than 12 mph. But as soon as the speed of the taxi dropped below 12 mph, the duration or time billing will be activated having $0.70 per second. 

  **Rate Codes:** After getting the average total fare rates along with the fare compositions amounts across different rate codes, and it stated that out-of-town Nassau/Westchester is the most expensive among the rate codes. It might be due to the fact that the rate meter doubled, the moment the yellow taxi crossed the line of NYC into Nassau or Westchester County (NYC TLC fare page, 2025). The second most expensive trips are the airport rate codes, Newark and JFK airport respectively. Newark trips are more expensive than JFK airport trips per average, for it is also found out that Newark has the most expensive toll amount, airport fee and one of the most expensive congestion fees among the code rates.  

  **Payment Type:** After getting the average total fare amounts along with its composition, it found out that the flex fare payment types are the most expensive among the payment types. It might be due upfront e-hail pricing which incorporates dynamic demand multipliers and traffic buffers, followed by credit card paid trips and cash paid trips. 

  **Tipping Pattern:** The tipping pattern is limited on credit card and flex fare trips because they are the only payment types that has records of tip amounts among the others. After correlating the tipping pattern to multiple columns of the database, it is found out that the farther the trip the bigger the average tip amount would be, and the chance to get a tip in general as well. In terms of duration, 55 to 75-minute rides have the peak average tip amount within 0 to 240 Minutes range, having $8.13 to $8.63. In terms of rate code, Nassau and Westchester out-of-city rides has the biggest average tip amount having $17.75. Meanwhile, in terms of passenger counts, tip amount barely varies in the counts of passengers in the ride. 

**3.	How do trip distance, duration, and timing affect taxi operations?**
<img width="1342" height="742" alt="Q3 Dashboard" src="https://github.com/user-attachments/assets/0f0bd82b-21cf-4fe2-a70e-2812d083a78d" />

  **Trip Distribution According to Trip Distance:** After grouping the trip distances by 0.2 miles and getting the total distribution of the entire 9-month taxi trip database according to trip distance from 0 to 100 miles, it is found out that the trip count per distance forms a right-skewed distribution. The bulk of the distribution, roughly 75% of all trips, clusters tightly between 0 and 4 miles, peaking at 0.8 to 1 mile (7.40%) and 1 to 1.2 miles (7.14%). Beyond 4 miles, the data flattens out into a long right tail stretching all the way to 100 miles. While individual distance groups in this tail make up less than 1% of trips each, they represent infrequent, long-distance journeys like JFK Airport transfers (15.1 to 20.0 miles). It indicates that most of the trips are under 4 miles concentrating in 0.8- to 1-mile-short trips.

  **Trip Distribution According to Trip Duration:** After grouping the trip duration by 5 minutes and getting the total distribution of the entire database according to trip duration from 0 to 240 minutes, it is found out that the trip count per duration is a right-skewed distribution. The bulk of the distribution, nearly 87% of all trips, clusters within the first 0 to 30-minute duration, peaking sharply between 6 and 10 minutes (22.56%). After 30 minutes, the data drops off into a long, flat right tail stretching out to 240 minutes. While trips over an hour make up less than 3% of the total, heavy traffic and long-distance rides pull the overall average duration up to 18.2 minutes.

  **Average Speed Per Trip Distance:** Taxi trip speed shows a strong positive correlation with trip distance: as trips get longer, average speeds steadily increase. Within the bulk of the distribution (0 to 4 miles), rides are heavily slowed down by city traffic, traffic lights, and pickup/drop-off delays, keeping weighted average speeds low between 3.36 mph and 10.54 mph (and just 6.44 mph at the 0.8 to 1 mile peak). However, once trips extend into the long right tail beyond 4 miles, moving onto highways, bridges, and outer-borough routes, the speeds climb consistently, reaching 20.14 mph for JFK Airport trips (15.1–20 miles) and peaking at 34.07 mph for long-haul rides over 30 miles.

  **Average trip duration throughout the Hours of the day:** Average taxi trip duration fluctuates significantly across the 24 hours, driven by traffic congestion and changing travel patterns. Rides are shortest during the late-night hours when roads are clear, bottoming out at 14.11 minutes at 2:00 AM. Durations then jump sharply between 4:00 AM and 06:00 AM, rising from 15.57 to 17.92 minutes, as early-morning long-distance airport commutes begin, and remain steady around 18 minutes through the morning. As midday gridlock builds, average trip duration climbs steadily to its daily peak of 20.50 minutes at 03:00 PM, before easing back down into the 16-minute range throughout the evening. 

  **Average trip volume and duration in every day of the week:** Taxi activity follows a distinct weekly rhythm, building steadily from a slow start on Monday to a mid-to-late-week peak. Average daily trip volume starts at its lowest point on Monday (98,045 trips/day) and climbs each day until peaking on Thursday (126,302 trips per day), with Saturday ranking a close second (125,986 trips/day) due to weekend leisure and nightlife demand. Average trip duration follows a similar weekday pattern, rising from 17.48 minutes on Monday to a congestion peak of 18.64 minutes on Thursday, before dropping sharply over the weekend to 16.67 minutes on Saturday and 16.31 minutes on Sunday, when lighter commuter traffic allows rides to move faster despite high Saturday volume.

**4.	What unusual payments and fare patterns appeared in the dataset?**
<img width="1338" height="750" alt="Q4 Dashboard" src="https://github.com/user-attachments/assets/3d5f965c-4e22-4d76-8a00-275e5d0bdce8" />

  **Payment Reversals:** Throughout the 9-month-database it is found out that 176,516 out of 33 million transactions have negative fares, and 89.39% of these negative-fare transactions have exact duplicates with positive fares, having the same payment type, rate code ID, vendor ID, pick-up and drop off location and time, it only reversing the value of their fees and surcharges. It indicates that these might be an intentional reversal of the drivers or operators to nullify an existing transaction record as most of these duplicated records are present in payment types: 4 and 3 which corresponds to disputed fares and fares with no charges. Additionally, throughout the entire database, there is no transaction having payment type number 6 which corresponds to “nullified transactions”.

  **3.94% of the total trips have improper MTA tax or improvement surcharge value:** Throughout the whole 9-month database it is found out that there is 1,307,408 out of 33 million transactions have incorrect MTA and improvement surcharge value; 886,112 of them incorrect improvement surcharges; 608,847 of them have incorrect MTA Tax value; and 187,551 transactions having both of them wrong. 

  **Payment Mismatches with Trip Duration and Distance:** After filtering the standard trips, it is found out that there are 5,738 rides with absurd fare amounts related to their trip duration or trip distance: There are 725 trips below 5 minutes and below 1 mile, yet having fare amounts of above $25.00; 237 trips with the distance of above 10 miles, yet having fares below $15.00; 1,813 trips with duration range of 45 minutes – 4 hours, yet having fares below $15.00; there are also 3,487 trips with 0 distance, yet having more than $10.00 fares; and 63 trips having fare amounts of more than $300.00.

## RECOMMENDATION:
1.	Taxi operators and transportation stakeholders may use historical trip activity patterns to support operational planning and resource allocation. The concentration of recorded transactions during evening hours, particularly between 5 PM and 7 PM, and the high pickup activity observed in major Manhattan locations and JFK Airport, can serve as reference points when evaluating driver scheduling and service coverage. However, these patterns should be considered alongside additional information on taxi availability, passenger waiting times, and unmet service requests before making decisions about increasing or reallocating taxi supply.
2.	Transportation stakeholders could monitor fare composition across rate codes and trip characteristics to better understand how base fares, surcharges, tolls, and tips contribute to recorded transaction amounts. For operators, this could also support more transparent communication of fare components to passengers.
3.	Taxi operators could consider trip-duration and demand patterns when planning driver shifts and operational coverage. The concentration of short-duration trips suggests that a substantial portion of recorded taxi activity involves relatively short urban journeys, while longer trips represent a smaller but distinct segment of operations.
4.	Data administrators, operators, and relevant transportation stakeholders could strengthen transaction validation and reconciliation procedures by:
-	**Reviewing negative-positive transaction pairs:** Investigate matching records to determine whether they represent intentional reversals, adjustments, or other transaction activity.
-	**Validating surcharge calculations:** Review MTA tax and improvement surcharge values against the applicable fare rules, rate codes, and effective dates.
-	**Flagging unusual fare records:** Establish automated review criteria for trips with unusually high or low fares relative to their recorded distance and duration.
-	**Improving transaction documentation:** Maintain clearer records of adjustments, disputes, and voided transactions to make subsequent auditing easier.



