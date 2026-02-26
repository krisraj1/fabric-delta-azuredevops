# upload_parquet_to_adls.sh

!/bin/bash

az storage blob upload \
  --account-name "$STORAGE_ACCOUNT" \
  --container-name "$CONTAINER_NAME" \
  --name "$BLOB_NAME" \
  --file "$LOCAL_PARQUET_FILE" \
  --auth-mode login