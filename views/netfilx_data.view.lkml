view: netflix_data {

  derived_table: {
    sql:

    WITH titles AS (
      SELECT *
      FROM UNNEST([
        STRUCT('Stranger Things' AS title, 'TV Show' AS type, 'Sci-Fi' AS genre),
        STRUCT('Wednesday', 'TV Show', 'Fantasy'),
        STRUCT('Money Heist', 'TV Show', 'Crime'),
        STRUCT('The Witcher', 'TV Show', 'Fantasy'),
        STRUCT('Bridgerton', 'TV Show', 'Romance'),
        STRUCT('Dark', 'TV Show', 'Sci-Fi'),
        STRUCT('Narcos', 'TV Show', 'Crime'),
        STRUCT('Ozark', 'TV Show', 'Thriller'),
        STRUCT('Extraction', 'Movie', 'Action'),
        STRUCT('Red Notice', 'Movie', 'Action'),
        STRUCT('Bird Box', 'Movie', 'Thriller'),
        STRUCT('The Irishman', 'Movie', 'Drama'),
        STRUCT('Enola Holmes', 'Movie', 'Mystery'),
        STRUCT('Glass Onion', 'Movie', 'Mystery'),
        STRUCT('Army of the Dead', 'Movie', 'Horror'),
        STRUCT('The Gray Man', 'Movie', 'Action'),
        STRUCT('Lift', 'Movie', 'Action'),
        STRUCT('The Mother', 'Movie', 'Action'),
        STRUCT('Heart of Stone', 'Movie', 'Action'),
        STRUCT('Damsel', 'Movie', 'Fantasy')
      ])
    )

      SELECT
      ROW_NUMBER() OVER() AS show_id,

      CONCAT(
      title,
      ' ',
      CAST(MOD(GENERATE_ARRAY_INDEX,5)+1 AS STRING)
      ) AS title,

      type,

      genre,

      CASE MOD(GENERATE_ARRAY_INDEX,8)
      WHEN 0 THEN 'English'
      WHEN 1 THEN 'Spanish'
      WHEN 2 THEN 'French'
      WHEN 3 THEN 'German'
      WHEN 4 THEN 'Hindi'
      WHEN 5 THEN 'Korean'
      WHEN 6 THEN 'Japanese'
      ELSE 'Portuguese'
      END AS language,

      CASE MOD(GENERATE_ARRAY_INDEX,10)
      WHEN 0 THEN 'USA'
      WHEN 1 THEN 'UK'
      WHEN 2 THEN 'Spain'
      WHEN 3 THEN 'India'
      WHEN 4 THEN 'Germany'
      WHEN 5 THEN 'France'
      WHEN 6 THEN 'Canada'
      WHEN 7 THEN 'Brazil'
      WHEN 8 THEN 'South Korea'
      ELSE 'Japan'
      END AS country,

      2015 + MOD(GENERATE_ARRAY_INDEX,11) AS release_year,

      CASE MOD(GENERATE_ARRAY_INDEX,5)
      WHEN 0 THEN 'TV-14'
      WHEN 1 THEN 'TV-MA'
      WHEN 2 THEN 'PG'
      WHEN 3 THEN 'PG-13'
      ELSE 'R'
      END AS rating,

      CASE
      WHEN type='Movie'
      THEN CONCAT(CAST(90 + MOD(GENERATE_ARRAY_INDEX,60) AS STRING),' min')
      ELSE CONCAT(CAST(8 + MOD(GENERATE_ARRAY_INDEX,45) AS STRING),' Episodes')
      END AS duration,

      ROUND(20 + RAND()*250,2) AS views_millions,

      ROUND(500 + RAND()*9500,0) AS likes_thousands,

      ROUND(50 + RAND()*900,2) AS watch_hours_millions,

      ROUND(5 + RAND()*4.5,1) AS imdb_rating

      FROM titles
      CROSS JOIN UNNEST(GENERATE_ARRAY(1,100)) AS GENERATE_ARRAY_INDEX
      LIMIT 100
      ;;
  }

  dimension: show_id {
    primary_key: yes
    type: number
    sql: ${TABLE}.show_id ;;
  }

  dimension: title {
    sql: ${TABLE}.title ;;
  }

  dimension: type {
    sql: ${TABLE}.type ;;
  }

  dimension: genre {
    sql: ${TABLE}.genre ;;
  }

  dimension: language {
    sql: ${TABLE}.language ;;
  }

  dimension: country {
    sql: ${TABLE}.country ;;
  }

  dimension: release_year {
    type: number
    sql: ${TABLE}.release_year ;;
  }

  dimension: rating {
    sql: ${TABLE}.rating ;;
  }

  dimension: duration {
    sql: ${TABLE}.duration ;;
  }

  dimension: imdb_rating {
    type: number
    value_format: "0.0"
    sql: ${TABLE}.imdb_rating ;;
  }

  measure: count {
    type: count
  }

  measure: total_views {
    type: sum
    sql: ${TABLE}.views_millions ;;
    value_format: "#,##0.00"
  }

  measure: average_views {
    type: average
    sql: ${TABLE}.views_millions ;;
    value_format: "#,##0.00"
  }

  measure: total_likes {
    type: sum
    sql: ${TABLE}.likes_thousands ;;
  }

  measure: total_watch_hours {
    type: sum
    sql: ${TABLE}.watch_hours_millions ;;
  }

  measure: average_imdb_rating {
    type: average
    sql: ${TABLE}.imdb_rating ;;
    value_format: "0.00"
  }
}
  # # You can specify the table name if it's different from the view name:
  # sql_table_name: my_schema_name.tester ;;
  #
  # # Define your dimensions and measures here, like this:
  # dimension: user_id {
  #   description: "Unique ID for each user that has ordered"
  #   type: number
  #   sql: ${TABLE}.user_id ;;
  # }
  #
  # dimension: lifetime_orders {
  #   description: "The total number of orders for each user"
  #   type: number
  #   sql: ${TABLE}.lifetime_orders ;;
  # }
  #
  # dimension_group: most_recent_purchase {
  #   description: "The date when each user last ordered"
  #   type: time
  #   timeframes: [date, week, month, year]
  #   sql: ${TABLE}.most_recent_purchase_at ;;
  # }
  #
  # measure: total_lifetime_orders {
  #   description: "Use this for counting lifetime orders across many users"
  #   type: sum
  #   sql: ${lifetime_orders} ;;
  # }


# view: netfilx_data {
#   # Or, you could make this view a derived table, like this:
#   derived_table: {
#     sql: SELECT
#         user_id as user_id
#         , COUNT(*) as lifetime_orders
#         , MAX(orders.created_at) as most_recent_purchase_at
#       FROM orders
#       GROUP BY user_id
#       ;;
#   }
#
#   # Define your dimensions and measures here, like this:
#   dimension: user_id {
#     description: "Unique ID for each user that has ordered"
#     type: number
#     sql: ${TABLE}.user_id ;;
#   }
#
#   dimension: lifetime_orders {
#     description: "The total number of orders for each user"
#     type: number
#     sql: ${TABLE}.lifetime_orders ;;
#   }
#
#   dimension_group: most_recent_purchase {
#     description: "The date when each user last ordered"
#     type: time
#     timeframes: [date, week, month, year]
#     sql: ${TABLE}.most_recent_purchase_at ;;
#   }
#
#   measure: total_lifetime_orders {
#     description: "Use this for counting lifetime orders across many users"
#     type: sum
#     sql: ${lifetime_orders} ;;
#   }
# }
