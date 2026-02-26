# NYCTaxi Fabric AzureDevOps Pipeline

---

## Repository Structure

```
.
├── notebooks/                  # Spark notebooks to create Delta tables
│   └── generate_tripdata.ipynb
├── scripts/                    # Python/bash scripts for automation
│   └── run_fabric_notebook.py
│   └── upload_parquet_to_adls.sh
├── .gitignore                  # Ignore unnecessary files
├── azure-pipelines.yml         # Azure DevOps pipeline definition
└── README.md
```

---

## Lab Objectives

1. Create Spark notebooks in Microsoft Fabric to process data.
2. Deploy notebooks and create Delta tables via Azure DevOps Pipelines.
3. Upload Parquet files to Azure Data Lake Storage (ADLS) Gen2.
4. Register Parquet files as Delta tables in Fabric Lakehouse.
5. Validate the resulting Delta tables directly in Fabric.

---

## Getting Started

### 1. Clone Repository Locally

```bash
git clone <your-github-repo-url>
cd <repo-folder>
```

### 2. Install Dependencies

Python 3.10+ is required:

```bash
pip install -r requirements.txt   # if you have a requirements.txt
```

> Note: You can also use the Fabric REST API or notebooks directly without local dependencies.

### 3. Configure Environment Variables / Variable Groups in Azure DevOps

Create a Variable Group in Azure DevOps with the following secrets:

- `TENANT_ID`
- `CLIENT_ID`
- `CLIENT_SECRET`
- `WORKSPACE_ID`
- `NOTEBOOK_NAME`

### 4. Push Changes to GitHub to Trigger Pipeline

```bash
git add .
git commit -m "Initial commit: Add notebook and pipeline"
git push origin main
```

This will trigger the **Azure DevOps pipeline**, which will run the notebook to create Delta tables.

---

## Creating Delta Tables in Fabric

1. Use the provided notebook in `notebooks/generate_tripdata.ipynb` to create a Delta table.
2. Alternatively, upload a Parquet file using `scripts/upload_parquet_to_adls.sh` and create the Delta table via Fabric SQL in a notebook:

```sql
CREATE TABLE yellow_taxi_tripdata_2025_01
USING DELTA
LOCATION '<SAS_URL_FROM_ADLS>';
```

> This gives hands-on practice creating Spark notebooks directly in Fabric and using ADLS data.

---

## Cost Management

- This lab **does not destroy Module 7.5 infrastructure**, so it is safe to run multiple times.
- Avoid large datasets; the provided sample Parquet file is sufficient.
- Only provision additional resources if necessary.

---

## Success Criteria

- Notebook runs successfully via Azure DevOps pipeline.
- Delta tables appear in Fabric Lakehouse.
- Parquet files are accessible via ADLS and registered as Delta tables.
- Students can validate data directly in Fabric using Spark notebooks.

---

## References

- [Microsoft Fabric Documentation](https://learn.microsoft.com/en-us/fabric/)
- [Azure DevOps Pipelines](https://learn.microsoft.com/en-us/azure/devops/pipelines/)
- [PySpark Delta Tables](https://delta.io/)



