view: order_items {
  sql_table_name: demo_db.order_items ;;

  parameter: date_granularity {
    allowed_value: {
      label: "Day"
      value: "date"
    }
    allowed_value: {
      label: "Quarter"
      value: "quarter"
    }
    allowed_value: {
      label: "Month"
      value: "month"
    }
    allowed_value: {
      label: "Year"
      value: "year"
    }
  }
  parameter: top_h {
    type: unquoted
    default_value: "state"
    allowed_value: {
      value: "state"
      label: "State"
    }
    allowed_value: {
      value: "signup_year"
      label: "Sign-up Year"
    }
  }
  dimension: top_hierarchy {
    label_from_parameter: top_h
    type: string
    # options:
    #  - state -> city -> zip
    #  - year -> month -> week
    sql:
      {% if top_h._parameter_value == "state" %}
        ${users.state}
      {% elsif top_h._parameter_value == "signup_year" %}
        ${orders.created_year}
      {% else %}
        ${users.state}
      {% endif %}
    ;;
  }
  dimension: hierarchy_2 {
    hidden: yes
    type: string
    label:"
    {% if top_h._parameter_value == 'state' %}
        City
      {% elsif top_h._parameter_value == 'signup_year' %}
        Sign-up Month
      {% else %}
        City
      {% endif %}"
    sql:
    {% if top_h._parameter_value == 'state' %}
    ${users.city}
    {% elsif top_h._parameter_value == 'signup_year' %}
    ${orders.created_month}
    {% else %}
    ${users.city}
    {% endif %}

    ;;
  }

  dimension: id {
    primary_key: yes
    type: number
    sql: ${TABLE}.id ;;
  }

  dimension: inventory_item_id {
    type: number
    # hidden: yes
    sql: ${TABLE}.inventory_item_id ;;
  }

  dimension: order_id {
    type: number
    # hidden: yes
    sql: ${TABLE}.order_id ;;
  }

  dimension_group: returned {
    type: time
    timeframes: [
      raw,
      time,
      date,
      week,
      month,
      quarter,
      year
    ]
    sql: ${TABLE}.returned_at ;;
  }

  dimension: timeframe {
    type: string
    sql:
      CASE
        WHEN {% parameter date_granularity %} = 'Date' THEN ${returned_date}
        WHEN {% parameter date_granularity %} = 'Month' THEN ${returned_month}
        WHEN {% parameter date_granularity %} = 'Quarter' THEN ${returned_quarter}
        WHEN {% parameter date_granularity %} = 'Year' THEN ${returned_year}
      END
        ;;
  }

  dimension: sale_price {
    type: number
    sql: ${TABLE}.sale_price ;;
  }

  measure: total_price {
    type: sum
    sql: ${sale_price} ;;
    value_format_name: usd_0
  }

  measure: count {
    type: count
    drill_fields: [id, inventory_items.id, orders.id]
  }
}
