#!/bin/bash

curl -X POST http://localhost:8083/connectors \
  -H "Content-Type: application/json" \
  -d '{
    "name": "sqlserver22-connector",
    "config": {
      "connector.class": "io.debezium.connector.sqlserver.SqlServerConnector",
      "database.hostname": "sqlserver22",
      "database.port": "1433",
      "database.user": "sa",
      "database.password": "Allezmagne@2023",
      "database.dbname": "SOFECOM",
      "database.names": "SOFECOM",
      "topic.prefix": "sqlserver22", 
      "database.server.name": "sqlserver22",
      "table.include.list": "dbo.ART_FAMILE,dbo.ARTICLES, dbo.ART_STOCK",
      "column.include.list": "dbo.ART_FAMILE.FAM_CODE,dbo.ART_FAMILE.FAR_LIB,dbo.ART_FAMILE.FAR_DORT,dbo.ARTICLES.ART_CODE,dbo.ARTICLES.ART_LIB,dbo.ARTICLES.FAR_CODE,dbo.ARTICLES.ART_P_VTEB,dbo.ARTICLES.FAR_MEMO,dbo.ARTICLES.ART_IMAGE,dbo.ART_STOCK.ART_CODE,dbo.ART_STOCK.STK_REELK",
      "encrypt": "false",
      "database.history.kafka.bootstrap.servers": "kafka:9092",
      "database.history.kafka.topic": "schema-changes.sqlserver"
    }
  }'
