# The name of this view in Looker is "Products"
view: products {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: thelook_events.PRODUCTS ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Brand" in Explore.

  dimension: brand {
    type: string
    sql: ${TABLE}.BRAND ;;
  }

  dimension: category {
    type: string
    sql: ${TABLE}.CATEGORY ;;
  }

  dimension: cost {
    type: number
    sql: ${TABLE}.COST ;;
  }

  dimension: department {
    type: string
    sql: ${TABLE}.DEPARTMENT ;;
  }

  dimension: distribution_center_id {
    type: number
    sql: ${TABLE}.DISTRIBUTION_CENTER_ID ;;
  }

  dimension: id {
    type: number
    sql: ${TABLE}.ID ;;
    html:
    <span style="
        background-color: cyan; /* Cyan color */
        color: #000000;            /* Black text for contrast */
        padding: 2px 5px;          /* Small padding around the value */
        border-radius: 4px;        /* Slightly rounded corners */
        font-weight: bold;
      ">
        {{ rendered_value }}
      </span>;;
  }

  dimension: name {
    type: string
    sql: ${TABLE}.NAME ;;
    html: <div style="font-family: sans-serif; background-color: cyan; border-radius: 4px;">{{ name._rendered_value }}</div> ;;
  }

  dimension: retail_price {
    type: number
    sql: ${TABLE}.RETAIL_PRICE ;;
  }

  dimension: sku {
    type: string
    sql: ${TABLE}.SKU ;;
  }
  measure: count {
    type: count
    drill_fields: [name]
  }
}
