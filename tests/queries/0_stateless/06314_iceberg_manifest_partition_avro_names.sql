-- Tags: no-fasttest, need-query-parameters
-- Tag no-fasttest: Iceberg needs Avro.

SET allow_insert_into_iceberg = 1;

CREATE TABLE t (`order-id` Int64, `1 café` Nullable(Int32), `a-b` Int32, a_x2Db Int32)
ENGINE = IcebergLocal({CLICKHOUSE_DATABASE:String} || '/t/')
PARTITION BY (`order-id`, `1 café`, `a-b`, a_x2Db);

INSERT INTO t VALUES (42, 7, 11, 12);

SELECT tupleNames(data_file.partition), data_file.partition
FROM file({CLICKHOUSE_DATABASE:String} || '/t/metadata/????????-*.avro', Avro);

SELECT * FROM t WHERE `order-id` = 42 AND `a-b` = 11 AND a_x2Db = 12;

DROP TABLE t SETTINGS iceberg_delete_data_on_drop = 1;
