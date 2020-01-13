view: pdt_reap_test {
  derived_table: {
    sql: select * from users ;;
    persist_for: "1 second"
    indexes: ["id"]
  }
  dimension: id {}
  }
