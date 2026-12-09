view: retail_analytics {

  derived_table: {
    sql:

    SELECT 1001 AS order_id,'2025-01-05' AS order_date,'Alice Johnson' AS customer_name,'Consumer' AS customer_segment,'Laptop' AS product_name,'Electronics' AS category,'Delhi' AS city,'India' AS country,50000 AS sales,10000 AS profit,40000 AS cost,5 AS discount_pct,5 AS rating,'Card' AS payment_mode,'Express' AS shipping_mode,'Completed' AS order_status
    UNION ALL
    SELECT 1002,'2025-01-08','Bob Smith','Corporate','Monitor','Electronics','Mumbai','India',18000,4000,14000,10,4,'UPI','Standard','Completed'
    UNION ALL
SELECT 1026,'2025-07-01','Arjun Sharma','Corporate','Docking Station','Electronics','Delhi','India',8500,1800,6700,5,4,'Card','Express','Completed'

UNION ALL
SELECT 1027,'2025-07-03','Priya Reddy','Consumer','Coffee Table','Furniture','Mumbai','India',14000,2800,11200,10,5,'UPI','Standard','Completed'

UNION ALL
SELECT 1028,'2025-07-05','Rahul Kumar','Home Office','Stapler','Office Supplies','Bangalore','India',1200,250,950,2,4,'Cash','Standard','Completed'

UNION ALL
SELECT 1029,'2025-07-07','Sneha Patel','Corporate','Server','Electronics','Chennai','India',65000,15000,50000,12,5,'Bank Transfer','Express','Completed'

UNION ALL
SELECT 1030,'2025-07-10','Vikram Singh','Consumer','Microwave','Electronics','Hyderabad','India',18000,4000,14000,8,4,'Card','Standard','Completed'

UNION ALL
SELECT 1031,'2025-07-12','Neha Verma','Consumer','Bed','Furniture','Pune','India',35000,7000,28000,10,4,'UPI','Express','Completed'

UNION ALL
SELECT 1032,'2025-07-15','Ankit Jain','Corporate','Scanner','Office Supplies','Delhi','India',9500,2100,7400,5,4,'Card','Standard','Returned'

UNION ALL
SELECT 1033,'2025-07-18','Karan Gupta','Consumer','Smart Speaker','Electronics','Mumbai','India',7000,1600,5400,6,5,'UPI','Express','Completed'

UNION ALL
SELECT 1034,'2025-07-20','Pooja Shah','Home Office','Study Chair','Furniture','Bangalore','India',9000,1900,7100,8,4,'Card','Standard','Completed'

UNION ALL
SELECT 1035,'2025-07-22','Rohit Mehta','Corporate','Printer','Office Supplies','Hyderabad','India',15000,3300,11700,9,4,'Net Banking','Express','Completed'

UNION ALL
SELECT 1036,'2025-08-01','Aditi Rao','Consumer','Phone','Electronics','Delhi','India',42000,9000,33000,5,5,'UPI','Express','Completed'

UNION ALL
SELECT 1037,'2025-08-03','Gaurav Arora','Corporate','Conference Chair','Furniture','Mumbai','India',28000,5500,22500,7,4,'Card','Standard','Completed'

UNION ALL
SELECT 1038,'2025-08-05','Sonia Kapoor','Home Office','Monitor','Electronics','Bangalore','India',16000,3500,12500,10,5,'Card','Express','Completed'

UNION ALL
SELECT 1039,'2025-08-08','Abhishek Das','Consumer','Bookshelf','Furniture','Chennai','India',13500,2700,10800,8,4,'UPI','Standard','Completed'

UNION ALL
SELECT 1040,'2025-08-10','Nikita Joshi','Corporate','Router','Electronics','Pune','India',9500,2200,7300,6,4,'Card','Express','Returned'

UNION ALL
SELECT 1041,'2025-08-12','Deepak Nair','Consumer','Tablet','Electronics','Delhi','India',27000,6000,21000,10,5,'Net Banking','Express','Completed'

UNION ALL
SELECT 1042,'2025-08-15','Shreya Kulkarni','Corporate','Whiteboard','Office Supplies','Mumbai','India',5500,1200,4300,4,4,'Card','Standard','Completed'

UNION ALL
SELECT 1043,'2025-08-18','Tanya Batra','Consumer','Wardrobe','Furniture','Hyderabad','India',30000,6500,23500,10,5,'UPI','Express','Completed'

UNION ALL
SELECT 1044,'2025-08-20','Mohit Yadav','Home Office','Keyboard','Electronics','Bangalore','India',4500,1000,3500,5,4,'Cash','Standard','Completed'

UNION ALL
SELECT 1045,'2025-08-22','Ritika Sen','Corporate','Server Rack','Electronics','Chennai','India',48000,11000,37000,12,4,'Bank Transfer','Express','Completed'

UNION ALL
SELECT 1046,'2025-09-01','Akash Malhotra','Consumer','TV','Electronics','Delhi','India',58000,13000,45000,9,5,'UPI','Express','Completed'

UNION ALL
SELECT 1047,'2025-09-03','Meera Iyer','Consumer','Dining Table','Furniture','Mumbai','India',26000,5200,20800,8,4,'Card','Standard','Completed'

UNION ALL
SELECT 1048,'2025-09-05','Rakesh Sahu','Corporate','Projector','Electronics','Bangalore','India',37000,8000,29000,12,4,'Card','Express','Completed'

UNION ALL
SELECT 1049,'2025-09-07','Divya Menon','Home Office','Pen Set','Office Supplies','Hyderabad','India',2000,400,1600,2,5,'Cash','Standard','Completed'

UNION ALL
SELECT 1050,'2025-09-10','Harsh Vardhan','Consumer','Washing Machine','Electronics','Pune','India',32000,7000,25000,10,5,'UPI','Express','Completed'

UNION ALL
SELECT 1051,'2025-09-15','Ishita Roy','Corporate','Desk','Furniture','Delhi','India',18000,3800,14200,7,4,'Card','Standard','Returned'

UNION ALL
SELECT 1052,'2025-09-18','Naveen Krishna','Consumer','Headphones','Electronics','Mumbai','India',6500,1500,5000,5,5,'UPI','Express','Completed'

UNION ALL
SELECT 1053,'2025-09-20','Payal Sharma','Corporate','Laptop','Electronics','Bangalore','India',75000,18000,57000,10,5,'Card','Express','Completed'

UNION ALL
SELECT 1054,'2025-09-22','Tarun Bansal','Home Office','Office Chair','Furniture','Chennai','India',11000,2400,8600,6,4,'Cash','Standard','Completed'

UNION ALL
SELECT 1055,'2025-09-25','Vaishali Gupta','Consumer','Smart Watch','Electronics','Hyderabad','India',13000,3000,10000,8,5,'UPI','Express','Completed'

UNION ALL
SELECT 1056,'2025-10-01','Ajay Tiwari','Corporate','Storage Unit','Furniture','Pune','India',22000,4800,17200,10,4,'Card','Standard','Completed'

UNION ALL
SELECT 1057,'2025-10-05','Bhavna Desai','Consumer','Printer','Office Supplies','Delhi','India',14500,3200,11300,7,4,'Card','Express','Completed'

UNION ALL
SELECT 1058,'2025-10-08','Chirag Shah','Corporate','Firewall Device','Electronics','Mumbai','India',55000,12500,42500,10,5,'Bank Transfer','Express','Completed'

UNION ALL
SELECT 1059,'2025-10-10','Deepti Agarwal','Consumer','Bookshelf','Furniture','Bangalore','India',12500,2600,9900,8,4,'UPI','Standard','Completed'

UNION ALL
SELECT 1060,'2025-10-12','Eshan Kapoor','Home Office','Mouse','Electronics','Chennai','India',2500,600,1900,3,4,'Card','Standard','Completed'

UNION ALL
SELECT 1061,'2025-10-15','Farhan Ali','Corporate','Monitor','Electronics','Hyderabad','India',21000,4700,16300,9,5,'Card','Express','Completed'

UNION ALL
SELECT 1062,'2025-10-18','Gitanjali Rao','Consumer','Cupboard','Furniture','Delhi','India',33000,7200,25800,10,4,'UPI','Express','Completed'

UNION ALL
SELECT 1063,'2025-10-20','Hitesh Jain','Corporate','Network Switch','Electronics','Mumbai','India',29000,6500,22500,8,5,'Bank Transfer','Express','Completed'

UNION ALL
SELECT 1064,'2025-10-22','Jaya Verma','Consumer','Coffee Table','Furniture','Bangalore','India',8500,1800,6700,5,4,'Card','Standard','Returned'

UNION ALL
SELECT 1065,'2025-10-24','Kishore Rao','Corporate','Scanner','Office Supplies','Pune','India',9800,2100,7700,4,4,'Card','Express','Completed'

UNION ALL
SELECT 1066,'2025-11-01','Lavanya Reddy','Consumer','Tablet','Electronics','Delhi','India',24000,5200,18800,7,5,'UPI','Express','Completed'

UNION ALL
SELECT 1067,'2025-11-03','Manoj Patel','Corporate','Server','Electronics','Mumbai','India',82000,19000,63000,10,5,'Bank Transfer','Express','Completed'

UNION ALL
SELECT 1068,'2025-11-05','Nisha Gupta','Consumer','Sofa','Furniture','Hyderabad','India',29000,6200,22800,10,4,'Card','Standard','Completed'

UNION ALL
SELECT 1069,'2025-11-08','Om Prakash','Home Office','Notebook','Office Supplies','Chennai','India',1800,350,1450,2,4,'Cash','Standard','Completed'

UNION ALL
SELECT 1070,'2025-11-10','Pallavi Sen','Corporate','Projector','Electronics','Bangalore','India',34000,7500,26500,10,5,'Card','Express','Completed'

UNION ALL
SELECT 1071,'2025-11-15','Rahul Jain','Consumer','TV','Electronics','Pune','India',62000,14500,47500,12,5,'UPI','Express','Completed'

UNION ALL
SELECT 1072,'2025-11-20','Sakshi Malhotra','Corporate','Reception Desk','Furniture','Delhi','India',25500,5400,20100,8,4,'Card','Standard','Completed'

UNION ALL
SELECT 1073,'2025-11-22','Tejas Kulkarni','Consumer','Smart Speaker','Electronics','Mumbai','India',8500,1900,6600,5,5,'UPI','Express','Completed'

UNION ALL
SELECT 1074,'2025-11-25','Usha Nair','Corporate','Router','Electronics','Hyderabad','India',10500,2400,8100,6,4,'Card','Express','Returned'

UNION ALL
SELECT 1075,'2025-11-28','Varun Saxena','Consumer','Dining Chair','Furniture','Bangalore','India',7500,1700,5800,4,4,'Cash','Standard','Completed'
    UNION ALL
    SELECT 1003,'2025-01-15','Charlie Brown','Home Office','Chair','Furniture','Bangalore','India',7000,1200,5800,15,3,'Card','Standard','Returned'
    UNION ALL
    SELECT 1004,'2025-01-20','David Wilson','Consumer','Desk','Furniture','Hyderabad','India',15000,2500,12500,12,4,'Cash','Express','Completed'
    UNION ALL
    SELECT 1005,'2025-02-02','Emma Davis','Corporate','Printer','Office Supplies','Chennai','India',12000,3000,9000,8,5,'Card','Standard','Completed'
    UNION ALL
    SELECT 1006,'2025-02-10','Frank Miller','Home Office','Notebook','Office Supplies','Pune','India',2500,600,1900,3,4,'UPI','Standard','Completed'
    UNION ALL
    SELECT 1007,'2025-02-15','Grace Taylor','Consumer','Phone','Electronics','Kolkata','India',35000,8000,27000,5,5,'Card','Express','Completed'
    UNION ALL
    SELECT 1008,'2025-02-18','Henry Clark','Corporate','Tablet','Electronics','Delhi','India',22000,4500,17500,7,4,'Net Banking','Express','Completed'
    UNION ALL
    SELECT 1009,'2025-03-01','Isabella Moore','Consumer','Book Shelf','Furniture','Mumbai','India',10000,2200,7800,10,4,'Cash','Standard','Returned'
    UNION ALL
    SELECT 1010,'2025-03-05','Jack Lee','Home Office','Keyboard','Electronics','Bangalore','India',3500,900,2600,5,5,'Card','Express','Completed'
    UNION ALL
    SELECT 1011,'2025-03-10','Kevin White','Corporate','Mouse','Electronics','Hyderabad','India',1800,500,1300,2,4,'UPI','Standard','Completed'
    UNION ALL
    SELECT 1012,'2025-03-15','Liam Harris','Consumer','Headphones','Electronics','Chennai','India',4500,1100,3400,6,5,'Card','Express','Completed'
    UNION ALL
    SELECT 1013,'2025-03-20','Mia Martin','Corporate','Conference Table','Furniture','Pune','India',40000,9000,31000,8,4,'Bank Transfer','Express','Completed'
    UNION ALL
    SELECT 1014,'2025-04-02','Noah Thompson','Home Office','Whiteboard','Office Supplies','Delhi','India',6000,1400,4600,5,4,'Card','Standard','Completed'
    UNION ALL
    SELECT 1015,'2025-04-08','Olivia Garcia','Consumer','Smart Watch','Electronics','Mumbai','India',12000,3000,9000,10,5,'UPI','Express','Completed'
    UNION ALL
    SELECT 1016,'2025-04-12','Paul Anderson','Corporate','Projector','Electronics','Bangalore','India',30000,7000,23000,12,4,'Card','Express','Completed'
    UNION ALL
    SELECT 1017,'2025-04-20','Queen Thomas','Consumer','Sofa','Furniture','Hyderabad','India',25000,4500,20500,15,4,'Net Banking','Standard','Returned'

    UNION ALL
    SELECT 1018,'2025-05-01','Ryan Jackson','Home Office','Lamp','Furniture','Chennai','India',2000,400,1600,2,3,'Cash','Standard','Completed'
    UNION ALL
    SELECT 1019,'2025-05-08','Sophia Martin','Corporate','Scanner','Office Supplies','Pune','India',9000,2000,7000,5,4,'Card','Express','Completed'
    UNION ALL
    SELECT 1020,'2025-05-15','William Young','Consumer','TV','Electronics','Delhi','India',55000,12000,43000,8,5,'UPI','Express','Completed'
    UNION ALL
    SELECT 1021,'2025-06-01','Ava King','Corporate','Router','Electronics','Mumbai','India',8000,1800,6200,5,4,'Card','Standard','Completed'
    UNION ALL
    SELECT 1022,'2025-06-06','Benjamin Hall','Consumer','Dining Table','Furniture','Bangalore','India',22000,4500,17500,10,4,'Net Banking','Express','Completed'
    UNION ALL
    SELECT 1023,'2025-06-10','Charlotte Allen','Home Office','Pen Set','Office Supplies','Hyderabad','India',1500,300,1200,2,5,'Cash','Standard','Completed'
    UNION ALL
    SELECT 1024,'2025-06-15','Daniel Scott','Corporate','Server Rack','Electronics','Chennai','India',45000,11000,34000,12,4,'Bank Transfer','Express','Completed'
    UNION ALL
    SELECT 1025,'2025-06-20','Ella Green','Consumer','Wardrobe','Furniture','Pune','India',28000,6000,22000,8,4,'Card','Express','Returned'
    ;;
  }

  dimension: order_id {
    primary_key: yes
    type: number
    sql: ${TABLE}.order_id ;;
  }

  dimension_group: order_date {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    sql: ${TABLE}.order_date ;;
  }

  dimension: customer_name {
    sql: ${TABLE}.customer_name ;;
  }

  dimension: customer_segment {
    sql: ${TABLE}.customer_segment ;;
  }

  dimension: product_name {
    sql: ${TABLE}.product_name ;;
  }

  dimension: category {

    sql: ${TABLE}.category ;;

    link: {
      label: "Advanced Analysis"
      url: "https://capgeminiapac.cloud.looker.com/dashboards/219?Category={{ rendered_value }}"
    }
  }

  dimension: city {
    sql: ${TABLE}.city ;;
  }

  dimension: country {
    sql: ${TABLE}.country ;;
  }

  dimension: payment_mode {
    sql: ${TABLE}.payment_mode ;;
  }

  dimension: shipping_mode {
    sql: ${TABLE}.shipping_mode ;;
  }

  dimension: order_status {
    sql: ${TABLE}.order_status ;;
  }
  dimension: sales {
    type: number
    sql: ${TABLE}.sales ;;
  }
  dimension: profit {
    type: number
    sql: ${TABLE}.profit ;;
  }

  dimension: cost {
    type: number
    sql: ${TABLE}.cost ;;
  }

  measure: total_orders {
    type: count
  }

  measure: total_sales {
    drill_fields: [
      order_id,
      customer_name,
      product_name,
      city
    ]
    type: sum
    sql: ${TABLE}.sales ;;
  }

  measure: total_profit {
    type: sum
    sql: ${TABLE}.profit ;;
  }

  measure: total_cost {
    type: sum
    sql: ${TABLE}.cost ;;
  }

  measure: avg_discount_pct {
    type: average
    sql: ${TABLE}.discount_pct ;;
  }

  measure: avg_rating {
    type: average
    sql: ${TABLE}.rating ;;
  }
  parameter: metric_selector {
    type: unquoted

    allowed_value: {
      label: "Sales"
      value: "sales"
    }

    allowed_value: {
      label: "Profit"
      value: "profit"
    }

    allowed_value: {
      label: "Cost"
      value: "cost"
    }

    default_value: "sales"
  }
  measure: selected_metric {
    type: number

    sql:
      {% if metric_selector._parameter_value == "'sales'" %}
          ${total_sales}

      {% elsif metric_selector._parameter_value == "'profit'" %}
      ${total_profit}

      {% elsif metric_selector._parameter_value == "'cost'" %}
      ${total_cost}

      {% else %}
      ${total_sales}

      {% endif %}
      ;;
  }




}
