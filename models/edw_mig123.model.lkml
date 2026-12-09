connection: "bigquery"

# include all the views
include: "/views/**/*.view.lkml"


datagroup: edw_mig123_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}
include: "/dashboards/test_demo1.dashboard.lookml"
persist_with: edw_mig123_default_datagroup

explore: orders {}

explore: test {}


explore: hr_employee_attrition {
  access_filter: {
    field: hr_employee_attrition.department
    user_attribute: test_dept
  }
}

# explore: demo_sales_100 {
#   join: demo_customer_100 {
#     type: left_outer
#     sql_on: ${demo_customer_100.customer_id} = ${demo_sales_100.customer_id} ;;
#     relationship: many_to_one
#   }

# }
# explore: demo_customer_100 {}

# explore: sales {
#   join: orders {
#     type: left_outer
#     sql_on: ${sales.order_id} = ${orders.order_id} ;;
#     relationship: many_to_one
#   }
# }
explore: dummy_sales_data {

  # access_filter: {
  #   field: dummy_sales_data.region
  #   user_attribute: test_region
  # }

}
explore: student {}

explore: final {}

explore: teacher {}

explore: test_error_records {
    join: test_error_records__attributes {
      view_label: "Test Error Records: Attributes"
      sql: LEFT JOIN UNNEST(${test_error_records.attributes}) as test_error_records__attributes ;;
      relationship: one_to_many
    }
}
explore: sales_summary {
  label: "Sales_Summary"
  description: "Department wise total sales"

}
explore: netflix_data {
  label: "Netflix_data"
}
explore: retail_analytics {
  label: "Retail_analytics"
}


# explore: demo_bill_table {
#   join: customer_table {
#     type: left_outer
#     relationship: many_to_one
#     sql_on: ${demo_bill_table.customer_id} = ${customer_table.customer_id} ;;
#   }
#   join: demo_sales_100 {
#     type: left_outer
#     relationship: one_to_many
#     sql_on: ${demo_bill_table.customer_id} = ${demo_sales_100.customer_id} ;;
#   }
# }
# explore: customer_table {
#   label: "Customer Table"
# }
