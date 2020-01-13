view: test_pm {
  derived_table: {
    publish_as_db_view:  yes
    sql: select '"quoted foo" bar' as foobar
      union all
      select 'unquoted foo bar'
      union all
      select '"quoted foo bar"'
       ;;
      sql_trigger_value: SELECT CURDATE() ;;
      indexes: ["foobar"]

  }

  measure: count {
    type: count
    drill_fields: [detail*]
  }

  dimension: foobar {
    type: string
    sql: ${TABLE}.foobar ;;
  }

  set: detail {
    fields: [foobar]
  }
}
