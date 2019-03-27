view: test_pm {
  derived_table: {
    sql: select '"quoted foo" bar' as foobar
      union all
      select 'unquoted foo bar'
      union all
      select '"quoted foo bar"'
       ;;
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
