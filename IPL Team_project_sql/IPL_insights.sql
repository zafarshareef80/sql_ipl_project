select * from IPLPlayers;

-- ------------------------------------Project Insights----------------------------------------
-- ---------------------------------------------------------------------------------------------

-- Q1 find the total spending on players for each team?

	select 	
		Team,
        sum(Price_in_cr) as 'Total_spending_in_cr'
        from IPLPlayers
        group by Team
        order by sum(Price_in_cr) desc;
        
-- Q2 FIND THE TOP 3 HIGHEST PAID ALL ROUNDERS ACROSS ALL TEAMS

		SELECT * FROM IPLPLAYERS; 

		SELECT 
			PLAYER,
            PRICE_IN_CR,
            ROLE,
            TEAM
            FROM IPLPLAYERS
            WHERE ROLE='ALL-ROUNDER'
            ORDER BY PRICE_IN_CR DESC
            LIMIT 3;
            
      
      
      -- Q3-- FIND THE HIGHEST-PRICE PLAYER IN EACH TEAM
		
        SELECT * FROM 
        (
		SELECT 
				TEAM,
				PLAYER,
                PRICE_IN_CR,
                MAX(PRICE_IN_CR) OVER(PARTITION BY TEAM) AS MAX_PRICE
				FROM IPLPLAYERS) AS T WHERE T.PRICE_IN_CR=T.MAX_PRICE
                ORDER BY PRICE_IN_CR DESC;
                
                
                
		-- Q4 RANK THE PLAYERS BY THIER PRICE WITHIN EACH TEAM AND LIST THE TOP 2 FOR EVERY TEAM
        SELECT * FROM 
        (
        SELECT 
				TEAM,
				PLAYER,
                PRICE_IN_CR,
                DENSE_RANK() OVER(PARTITION BY TEAM ORDER BY PRICE_IN_CR DESC) AS 'RNK'
                FROM IPLPLAYERS) AS T WHERE T.RNK IN (1,2);
                
	
    -- Q5 FIND THE MOST EXPENSIVE PLAYERS FROM EACH TEAM ALONG WITH THE SECOND MOST EXPENSIVE PLAYER NAME AND PRICE
	
	
            WITH RANKING_CRICKETS AS 
            (
            SELECT * FROM (
        SELECT 
				TEAM,
				PLAYER,
                PRICE_IN_CR,
                DENSE_RANK() OVER(PARTITION BY TEAM ORDER BY PRICE_IN_CR DESC) AS 'RNK'
                FROM IPLPLAYERS)
                AS T WHERE T.RNK IN (1,2)
                )
               SELECT 
						TEAM,

						MAX(CASE WHEN RNK = 1 THEN PLAYER END) AS TOP_PLAYER,
						MAX(CASE WHEN RNK = 1 THEN PRICE_IN_CR END) AS TOP_PRICE,

						MAX(CASE WHEN RNK = 2 THEN PLAYER END) AS SECOND_PLAYER,
						MAX(CASE WHEN RNK = 2 THEN PRICE_IN_CR END) AS SECOND_PRICE

						FROM RANKING_CRICKETS
						GROUP BY TEAM;
                        
                -- Q6 CALCULATE THE PERCENTAGE CONTRIBUTION OF EACH PLAYER PRICE TO THIER TOTAL SPENDING 
				
                 SELECT 
				TEAM,
				PLAYER,
                PRICE_IN_CR , 
                SUM(PRICE_IN_CR) OVER(PARTITION BY TEAM) AS 'TOTAL _SPENDING',
                ROUND((PRICE_IN_CR *100)/ SUM(PRICE_IN_CR) OVER(PARTITION BY TEAM),2) AS 'PERCENTAGE_CONTRIBUTION'
                 FROM IPLPLAYERS;
		
        
				-- Q7-- CLASSIFY PLAYERS BASED ON HIGH MEDIUM LOW PRICE AND FIND THE COUNT OF PLAYER IN EACH BRACKET
					WITH PRICE_BRAND_STATUS AS 
                    (
					SELECT 
							TEAM,
							PLAYER,
							PRICE_IN_CR,
										CASE 
										WHEN PRICE_IN_CR>15 THEN 'HIGH'
                                        WHEN PRICE_IN_CR>=5 AND PRICE_IN_CR<=15 THEN 'MEDIUM'
                                        WHEN PRICE_IN_CR<5 THEN 'LOW'
                                        END AS 'PRICE_BRAND'
                            FROM IPLPLAYERS
                            )
                            SELECT 
									TEAM,
									PRICE_BRAND,
                                    COUNT(*) AS 'COUNT_OF_PLAYER_IN_PRICE_BAND'
							FROM PRICE_BRAND_STATUS
                            GROUP BY TEAM, PRICE_BRAND
                            ORDER BY TEAM, PRICE_BRAND;
                            
                            
                            
                            
                            -- Q8-- FIND THE AVERAGE SALARY OF INDIAN PLAYERS AND COMPARE IT WITH OVERSEAS PLAYER USING SUBQUERY
                           SELECT 'INDIAN'  AS PLAYERTYPE,
                           (SELECT ROUND(AVG(PRICE_IN_CR),2)AS 'INDIAN_PLAYER_AVG_SAL_IN_CR' FROM IPLPLAYERS  WHERE TYPE LIKE 'INDIAN%') AS 'AVG_PRICE'
                            UNION
                            SELECT 'OVERSEAS'  AS PLAYERTYPE,
                            (SELECT ROUND(AVG(PRICE_IN_CR),2)AS 'OVERSEAS_PLAYER_AVG_SAL_IN_CR' FROM IPLPLAYERS  WHERE TYPE LIKE 'OVERSEAS%') AS 'AVG_PRICE';
                                
                         
                         
				  -- Q9-- IDENTIFY PLAYERS WHO EARN MORE THAN THE AVERAGE PRICE IN THERE TEAM 
                  
                  SELECT 
						T1.TEAM,
						T1.PLAYER,
                        T1.PRICE_IN_CR,
                        T2.AVG_PRICE_IN_CR
                        FROM  IPLPLAYERS  AS T1
                        LEFT JOIN 
                        (   SELECT 
							TEAM,
							AVG(PRICE_IN_CR) AS 'AVG_PRICE_IN_CR'
                            FROM IPLPLAYERS
                            GROUP BY TEAM
						) AS T2
                        ON T1.TEAM=T2.TEAM
                        WHERE T1.PRICE_IN_CR>T2.AVG_PRICE_IN_CR;
                        
                        
                        
                        SELECT * FROM
                        (
                        SELECT 
							TEAM,
							PLAYER,
							PRICE_IN_CR,
							AVG(PRICE_IN_CR) OVER(PARTITION BY TEAM ) AS 'AVG_PRICE_IN_CR' FROM IPLPLAYERS
                            ) AS T WHERE T.PRICE_IN_CR>T.AVG_PRICE_IN_CR;
	
                                
                         -- 10 -- FOR EACH ROLE FIND THE MOST EXPENSIVE PLAYER AND IT PRICE
                         
							SELECT * FROM IPLPLAYERS;
                            
                            
                            SELECT * FROM (
								SELECT 
										TEAM,
										ROLE,
                                        PLAYER,
                                        PRICE_IN_CR,
                                        DENSE_RANK() OVER(PARTITION BY ROLE ORDER BY PRICE_IN_CR DESC) AS 'RNK' FROM IPLPLAYERS 
                                        ) AS T WHERE T.RNK=1;
                            
                           
							
                            
				