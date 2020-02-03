view: pdt_reap_test {
  derived_table: {
    sql: select * from users ;;
    sql_trigger_value: select 1 ;;
    publish_as_db_view: yes
    indexes: ["id"]
  }
  dimension: id {}
  }
