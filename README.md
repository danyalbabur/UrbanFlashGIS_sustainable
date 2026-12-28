# Us_sustainable_project
# UrbanFlashGIS: Geospatial Decision Support System for Urban Flash Flood & Impervious Surface Management

**Course:** GMT 352 – Geographical Information Systems (Final Project)  
**Department:** Department of Geomatics Engineering, Hacettepe University  
**UN SDG Focus:** SDG 13 (Climate Action) & SDG 11 (Sustainable Cities and Communities)  
**Pilot Study Area:** Ankara Metropolitan Area, Türkiye  

---

## 1. Problem Definition

Climate change is increasing the frequency and intensity of short-duration, high-intensity convective rainfall events across urban regions. Simultaneously, rapid urbanization replaces natural permeable soil and vegetation with impervious surfaces (asphalt, concrete, and dense building footprints), drastically reducing rainwater infiltration and accelerating surface runoff. When intense precipitation coincides with aging or obstructed stormwater drainage networks, severe **urban flash floods** occur within minutes—causing property damage, traffic paralysis, infrastructure failure, and life-threatening hazards in low-lying valleys and underpasses.

Existing municipal responses are often reactive rather than proactive because topographic flow accumulation, impervious surface ratios, stormwater drainage capacity, and real-time citizen incident reports are managed in disconnected silos. 

This project designs and prototypes a **complex geospatial engineering and database system (UrbanFlashGIS)** that integrates hydrological terrain properties, imperviousness data, drainage infrastructure, precipitation records, and crowdsourced flood reports into a unified spatial database (PostgreSQL/PostGIS). The system enables municipal engineers and disaster managers to identify high-risk flash flood bottlenecks, prioritize preventive drainage maintenance, and evaluate local climate resilience quantitatively.

---

## 2. UN Sustainable Development Goals (SDG) Linkage

This system primarily addresses **UN SDG 13: Climate Action** (*"Take urgent action to combat climate change and its impacts"*), with direct synergy with **SDG 11: Sustainable Cities and Communities**.

### Relevant Targets
* **Target 13.1:** Strengthen resilience and adaptive capacity to climate-related hazards and natural disasters in all countries.
* **Target 13.2:** Integrate climate change measures into national and local policies, strategies, and planning.
* **Target 11.5 (Synergy):** Significantly reduce the number of deaths, affected people, and direct economic losses caused by water-related disasters.

### Contribution to Measuring SDG Indicators
Rather than merely visualizing flood zones, the system's spatial database is structured to compute quantifiable metrics supporting official UN SDG indicators:

| SDG Indicator | Official Focus | How UrbanFlashGIS Contributes to Measurement |
| :--- | :--- | :--- |
| **Indicator 13.1.1** | Number of deaths, missing persons, and directly affected persons attributed to disasters per 100,000 population. | Cross-referencing recorded `Flood_Incidents` and high-runoff `Catchment_Basins` with residential building footprints and population density to estimate affected populations and track year-over-year reductions. |
| **Indicator 13.1.3** | Proportion of local governments that adopt and implement local disaster risk reduction strategies. | Tracking spatial coverage of `Maintenance_Actions`, drainage capacity upgrades, and impermeable-to-permeable surface interventions at the district/catchment level to audit municipal adaptation performance. |

---

## 3. Mini-World Definition & Stakeholders (Initial Scope)

### Mini-World Overview
The mini-world models the urban stormwater and flash flood lifecycle within a metropolitan area (piloted in Ankara). The urban terrain is partitioned into hydrological micro-catchments (`Catchment_Basins`) characterized by elevation slope, flow accumulation, and impervious surface percentage. Stormwater is handled by a network of `Drainage_Nodes` (manholes, culverts, storm drains) monitored for capacity and blockage status. During heavy precipitation recorded by `Weather_Stations` (`Rainfall_Records`), insufficient drainage or clogged nodes trigger `Flood_Incidents` (reported by citizens or sensors), which are verified and assigned to `Maintenance_Teams` for emergency intervention or preventive clearance.

### Stakeholders (Actors)
1. **Municipal Water & Stormwater Engineer (e.g., ASKİ / Infrastructure Dept.):** Analyzes imperviousness hotspots, inspects drainage network load, plans preventive cleaning schedules, and reviews post-event hydraulic bottlenecks.
2. **Disaster & Emergency Coordinator (e.g., AFAD / AKOM):** Monitors incoming flood reports during extreme rainfall, validates critical incidents, issues localized flash flood warnings, and dispatches emergency teams.
3. **Field Maintenance Technician:** Receives work orders for clogged drains or flooded underpasses, updates node status (`Clear`, `Partially_Blocked`, `Blocked`, `Under_Repair`) on-site, and logs completion records.
4. **Citizen (Public User):** Submits geo-tagged flash flood reports (water depth estimate, location, optional photo), views public flood-risk advisories, and checks blocked road segments.

---

## 4. Legal and Ethical Considerations

### Legal Requirements
* **Personal Data Protection (KVKK Law No. 6698 / GDPR Principles):** Crowdsourced flood reports from citizens contain sensitive spatiotemporal metadata (GPS coordinates, timestamps, user identifiers, and photos that may capture faces or vehicle license plates). The system must enforce data minimization, strip EXIF metadata from uploaded photos, separate user identity tables from public incident layers, and aggregate citizen reports to neighborhood or grid levels on public-facing maps.
* **Critical Infrastructure Security:** Detailed underground stormwater and utility network geometries (`Drainage_Nodes`) are subject to municipal security restrictions. Access to exact subsurface specifications and maintenance vulnerabilities must be restricted via Role-Based Access Control (RBAC) to authorized personnel only.
* **Open Data Licensing & Spatial Standards:** All integrated real-life datasets must comply with their respective licenses—including **OpenStreetMap (ODbL)** attribution, **Copernicus Land Monitoring Service** open data terms, and **Turkish National GIS (TUCBS)** coordinate and metadata interoperability guidelines.

### Ethical Principles
* **Spatial & Climate Justice (Preventing Reporting Bias):** Relying solely on citizen-submitted flood reports creates a socioeconomic and demographic bias, as younger or higher-income areas typically generate more digital reports. By combining objective remote sensing/topographic data (Copernicus Imperviousness, DEM flow accumulation) with crowdsourced inputs, the system ensures underserved or low-reporting neighborhoods receive equitable preventive maintenance.
* **Transparency & Liability Disclaimer:** Predictive risk zones and database queries serve strictly as **decision-support outputs** for engineering planning and do not replace official legal warnings issued by the Turkish State Meteorological Service (MGM) or AFAD. Uncertainty levels in rainfall and elevation models must be documented transparently to prevent false confidence.

---

## 5. System Requirements (Requirements – I)
### Functional Requirements (FR)
- **FR-01 (Spatial Data Management):** The system shall store and manage multi-geometry spatial entities (polygons for catchment basins, points for drainage nodes, weather stations, and flood incidents) within a spatially enabled relational database (PostGIS).
- **FR-02 (Imperviousness & Risk Assessment):** The system shall compute and store impervious surface ratios and topographic vulnerability scores per catchment basin using real-life remote sensing and DEM datasets.
- **FR-03 (Rainfall Monitoring):** The system shall log timestamped precipitation measurements (mm/hour) per weather station and flag events exceeding flash-flood intensity thresholds.
- **FR-04 (Crowdsourced Incident Reporting):** The system shall allow citizens to submit location-based flood reports with severity levels, which default to an `Unverified` state until validated by a coordinator.
- **FR-05 (Drainage Maintenance Lifecycle):** The system shall track the operational state of each drainage node and link blocked or damaged nodes to assigned field maintenance tasks.
- **FR-06 (Spatial Analytical Querying):** The system shall support complex spatial queries (e.g., buffer analysis, point-in-polygon aggregation, nearest available maintenance unit, and temporal risk comparison) to answer operational and SDG-related questions.
- **FR-07 (SDG Indicator Reporting):** The system shall generate summary metrics on flood-affected zones, high-risk drainage bottlenecks, and completed mitigation interventions to support SDG 13.1 reporting.

### Non-Functional Requirements (NFR)
- **NFR-01 (Spatial Reference & Accuracy):** All spatial layers shall adhere to a standardized Coordinate Reference System (`EPSG:4326` for global interoperability and `EPSG:32636` / UTM Zone 36N for metric distance/area calculations in Ankara).
- **NFR-02 (Performance & Indexing):** Spatial columns shall be indexed using GiST indexes in PostGIS so that analytical queries across tables containing 200+ to 100,000+ records execute in under 2 seconds.
- **NFR-03 (Security & Privacy):** Role-Based Access Control (RBAC) shall isolate citizen privileges from municipal engineering and emergency administration roles; personally identifiable information (PII) shall never be exposed in public query outputs.
- **NFR-04 (Data Integrity):** Primary keys, foreign key constraints, and domain check constraints (e.g., valid severity ratings, non-negative rainfall values, valid geometry checks via `ST_IsValid`) shall enforce database consistency.
- **NFR-05 (Interoperability):** Database tables and query outputs shall be exportable in OGC-compliant formats (GeoJSON, GeoPackage) for direct visualization in QGIS or web GIS platforms.

### Requirements – II: Business Rules & Traceability

**Core Business Rules (BR)**
- **BR-01 (Flash Flood Threshold):** Precipitation events with `intensity_mm_hr >= 30.0` trigger `is_flash_threshold_exceeded = TRUE`, elevating the priority of flood reports in the corresponding catchment.
- **BR-02 (Privacy & KVKK Compliance):** Citizen reports strip EXIF metadata before storage and store only an anonymized `reported_by_user_id`; public map layers expose only basin-aggregated statistics.
- **BR-03 (Verification Lifecycle):** All crowdsourced incidents initialize as `Unverified` and can only transition to `Verified` or `Rejected` by an authorized `DisasterCoordinator`.
- **BR-04 (Automated Maintenance Dispatch):** Any `Drainage_Node` marked `Blocked` or located within 100 m (`ST_DWithin`) of a `Verified` incident triggers a `Maintenance_Action` work order.

**Actor–Requirement–Database Traceability Matrix**

| Actor | Linked Requirements | Primary Tables | Supporting Diagrams |
| :--- | :--- | :--- | :--- |
| **Stormwater Engineer (ASKİ)** | FR-01, FR-02, FR-06, FR-07, NFR-01 | `CATCHMENT_BASINS`, `DRAINAGE_NODES`, `MAINTENANCE_ACTIONS` | ER, Class |
| **Disaster Coordinator (AFAD/AKOM)** | FR-03, FR-04, FR-06, NFR-03 | `FLOOD_INCIDENTS`, `RAINFALL_RECORDS`, `MAINTENANCE_ACTIONS` | Class, State-Machine, Sequence |
| **Field Maintenance Technician** | FR-05, NFR-04 | `DRAINAGE_NODES`, `MAINTENANCE_ACTIONS` | Class, State-Machine |
| **Citizen (Public User)** | FR-04, NFR-03 | `FLOOD_INCIDENTS`, `SYSTEM_USERS` | Class, Sequence |

---

## System Design & UML Diagrams

### 1. Entity-Relationship (ER) Diagram (7 Entities)

```mermaid
erDiagram
    CATCHMENT_BASINS {
        int basin_id PK
        varchar basin_name
        varchar district_name
        numeric area_sqkm
        numeric mean_slope_deg
        numeric impervious_pct
        numeric flow_acc_index
        numeric pop_density
        numeric risk_score
        geometry geom "Polygon, EPSG:32636"
    }

    DRAINAGE_NODES {
        int node_id PK
        int basin_id FK
        varchar node_type "Manhole, Culvert, StormDrain"
        numeric capacity_lps
        varchar status "Clear, Partially_Blocked, Blocked, Under_Repair"
        timestamp last_inspected_at
        geometry geom "Point, EPSG:32636"
    }

    WEATHER_GRID_STATIONS {
        int station_id PK
        varchar station_code UK
        varchar source_type "MGM, IoT, ERA5_Grid"
        numeric elevation_m
        boolean is_active
        geometry geom "Point, EPSG:32636"
    }

    RAINFALL_RECORDS {
        bigint record_id PK
        int station_id FK
        timestamp recorded_at
        numeric intensity_mm_hr
        int duration_min
        boolean is_flash_threshold_exceeded
    }

    SYSTEM_USERS {
        int user_id PK
        varchar role "Citizen, Engineer, Coordinator, Technician"
        varchar organization "Public, ASKI, AFAD, AKOM"
        varchar assigned_district
        boolean is_active
        timestamp created_at
    }

    FLOOD_INCIDENTS {
        int incident_id PK
        int basin_id FK
        int nearest_node_id FK
        int reported_by_user_id FK
        timestamp reported_at
        numeric water_depth_cm
        varchar severity "Low, Medium, High, Critical"
        varchar verification_status "Unverified, Verified, Rejected, Resolved"
        geometry geom "Point, EPSG:32636"
    }

    MAINTENANCE_ACTIONS {
        int action_id PK
        int node_id FK
        int incident_id FK
        int assigned_user_id FK
        varchar action_type "Preventive_Cleaning, Emergency_Clearance, Capacity_Upgrade"
        varchar priority "Low, Medium, High, Critical"
        timestamp created_at
        timestamp completed_at
        varchar action_status "Scheduled, In_Progress, Completed, Cancelled"
    }

    CATCHMENT_BASINS ||--o{ DRAINAGE_NODES : "contains"
    CATCHMENT_BASINS ||--o{ FLOOD_INCIDENTS : "experiences"
    DRAINAGE_NODES |o--o{ FLOOD_INCIDENTS : "nearest_to"
    DRAINAGE_NODES ||--o{ MAINTENANCE_ACTIONS : "receives"
    FLOOD_INCIDENTS |o--o{ MAINTENANCE_ACTIONS : "triggers"
    WEATHER_GRID_STATIONS ||--o{ RAINFALL_RECORDS : "logs"
    SYSTEM_USERS ||--o{ FLOOD_INCIDENTS : "reports"
    SYSTEM_USERS ||--o{ MAINTENANCE_ACTIONS : "assigned_to"
```

### 2. Class Diagram

```mermaid
classDiagram
    class CatchmentBasin {
        -int basinId
        -String basinName
        -float imperviousPct
        -float meanSlopeDeg
        -float riskScore
        +calculateRiskScore() float
        +getActiveIncidents() List
    }

    class DrainageNode {
        -int nodeId
        -String nodeType
        -float capacityLps
        -String status
        +updateStatus(newStatus) void
        +isBlocked() bool
    }

    class FloodIncident {
        -int incidentId
        -DateTime reportedAt
        -float waterDepthCm
        -String severity
        -String verificationStatus
        +stripPhotoEXIF() void
        +updateVerification(status) void
    }

    class MaintenanceAction {
        -int actionId
        -String actionType
        -String priority
        -String actionStatus
        +assignTechnician(userId) void
        +markCompleted() void
    }

    class WeatherGridStation {
        -int stationId
        -String sourceType
        -float elevationM
        +logRainfall(intensityMmHr) void
        +checkFlashThreshold() bool
    }

    class SystemUser {
        <<abstract>>
        -int userId
        -String organization
        +authenticate() bool
    }

    class Citizen {
        +submitFloodReport() FloodIncident
        +viewPublicAdvisories() List
    }

    class MunicipalStaff {
        <<abstract>>
        -String assignedDistrict
        +accessRestrictedLayer() void
    }

    class StormwaterEngineer {
        +analyzeRiskHotspots() void
        +generateSDGReport() void
    }

    class DisasterCoordinator {
        +validateIncident(incidentId) void
        +dispatchTeam(actionId) void
    }

    class FieldTechnician {
        +updateNodeStatus(nodeId) void
        +completeWorkOrder(actionId) void
    }

    CatchmentBasin "1" o-- "1..*" DrainageNode : contains
    CatchmentBasin "1" --> "0..*" FloodIncident : experiences
    DrainageNode "0..1" --> "0..*" FloodIncident : nearest to
    DrainageNode "1" --> "0..*" MaintenanceAction : receives
    FloodIncident "0..1" --> "0..*" MaintenanceAction : triggers
    WeatherGridStation "1" --> "0..*" CatchmentBasin : monitors

    SystemUser <|-- Citizen
    SystemUser <|-- MunicipalStaff
    MunicipalStaff <|-- StormwaterEngineer
    MunicipalStaff <|-- DisasterCoordinator
    MunicipalStaff <|-- FieldTechnician

    Citizen "1" --> "0..*" FloodIncident : reports
    FieldTechnician "1" --> "0..*" MaintenanceAction : executes
```

### 3. State-Machine Diagram (`FloodIncident` Lifecycle)

```mermaid
stateDiagram-v2
    [*] --> Unverified : citizenSubmitsReport()

    Unverified : entry / stripEXIF(), logTimestamp()
    Unverified : exit / recordAuditTrail()

    Unverified --> Rejected : coordinatorReviews [falseAlarm or duplicate]
    Unverified --> Verified : coordinatorReviews [validLocation and rainfall >= 30mm/hr]

    Rejected --> [*]

    Verified : entry / flagRiskBasin(), checkNearestNode()

    Verified --> ActiveResponse : dispatchMaintenanceTeam()

    state ActiveResponse {
        [*] --> Dispatched
        Dispatched --> OnSiteMitigation : technicianArrives()
        OnSiteMitigation --> DrainageRestored : clearBlockage [waterDepth <= 5cm]
        DrainageRestored --> [*]
    }

    ActiveResponse --> Resolved : completeWorkOrder()

    Resolved : entry / updateSDGMetrics(), closeIncident()
    Resolved --> [*]
```

### 4. Sequence Diagram (Incident Reporting & Dispatch Flow)

```mermaid
sequenceDiagram
    actor Citizen
    participant UI as WebGIS_UI
    participant API as PrivacyValidationAPI
    participant DB as PostGIS_DB
    actor Coordinator as DisasterCoordinator

    Citizen->>+UI: 1: submitFloodReport(lat, lon, depth, photo)
    UI->>+API: 1.1: sanitizeAndValidate(reportData)
    API->>API: 1.1.1: stripPhotoEXIF(), maskUserID()
    API->>+DB: 1.2: spatialJoinBasinAndNode(ST_Within, ST_DWithin)
    DB-->>-API: 1.2.1: return(basin_id, nearest_node_id, rainfall)

    alt valid geometry inside Ankara
        API->>+DB: 1.3: insertIncident(status=Unverified)
        DB-->>-API: 1.3.1: incident_id
        API-->>UI: 1.3.2: displayConfirmation(incident_id)
        API->>+Coordinator: 1.4: pushAlert(incident_id, rainfall)
        Coordinator->>+DB: 1.5: verifyAndDispatch(incident_id, team_id)
        DB-->>-Coordinator: 1.5.1: workOrderCreated(action_id)
        deactivate Coordinator
    else outside study area or invalid geometry
        API-->>UI: 1.6: displayValidationError()
    end

    deactivate API
    deactivate UI
```

### Functional Requirements (FR)
* **FR-01 (Spatial Data Management):** The system shall store and manage multi-geometry spatial entities (polygons for catchment basins, points for drainage nodes, weather stations, and flood incidents) within a spatially enabled relational database (PostGIS).
* **FR-02 (Imperviousness & Risk Assessment):** The system shall compute and store impervious surface ratios and topographic vulnerability scores per catchment basin using real-life remote sensing and DEM datasets.
* **FR-03 (Rainfall Monitoring):** The system shall log timestamped precipitation measurements (mm/hour) per weather station and flag events exceeding flash-flood intensity thresholds.
* **FR-04 (Crowdsourced Incident Reporting):** The system shall allow citizens to submit location-based flood reports with severity levels, which default to an `Unverified` state until validated by a coordinator.
* **FR-05 (Drainage Maintenance Lifecycle):** The system shall track the operational state of each drainage node and link blocked or damaged nodes to assigned field maintenance tasks.
* **FR-06 (Spatial Analytical Querying):** The system shall support complex spatial queries (e.g., buffer analysis, point-in-polygon aggregation, nearest available maintenance unit, and temporal risk comparison) to answer operational and SDG-related questions.
* **FR-07 (SDG Indicator Reporting):** The system shall generate summary metrics on flood-affected zones, high-risk drainage bottlenecks, and completed mitigation interventions to support SDG 13.1 reporting.

### Non-Functional Requirements (NFR)
* **NFR-01 (Spatial Reference & Accuracy):** All spatial layers shall adhere to a standardized Coordinate Reference System (**EPSG:4326** for global interoperability and **EPSG:32636 / UTM Zone 36N** for metric distance/area calculations in Ankara).
* **NFR-02 (Performance & Indexing):** Spatial columns shall be indexed using GiST indexes in PostGIS so that analytical queries across tables containing 200+ to 100,000+ records execute in under 2 seconds.
* **NFR-03 (Security & Privacy):** Role-Based Access Control (RBAC) shall isolate citizen privileges from municipal engineering and emergency administration roles; personally identifiable information (PII) shall never be exposed in public query outputs.
* **NFR-04 (Data Integrity):** Primary keys, foreign key constraints, and domain check constraints (e.g., valid severity ratings, non-negative rainfall values, valid geometry checks via `ST_IsValid`) shall enforce database consistency.
* **NFR-05 (Interoperability):** Database tables and query outputs shall be exportable in OGC-compliant formats (GeoJSON, GeoPackage) for direct visualization in QGIS or web GIS platforms.

---
## 6. Integrated Real-Life Datasets & Technology Stack

Rather than relying solely on synthetic data, the core hydrological, infrastructure, and meteorological layers were integrated from real-life open geospatial datasets covering the **Ankara Metropolitan Area** (Çankaya, Yenimahalle, Altındağ, Keçiören, Etimesgut, Mamak, Gölbaşı, and Pursaklar):

- **Topography & Hydrology (`catchment_basins`):** **Copernicus DEM** (via Open-Meteo Elevation API) — used to calculate actual elevation, terrain slope (`mean_slope_deg`), and **D8 hydrological flow accumulation** (`flow_acc_index`) across **225 micro-catchments**.
- **Urban Drainage Infrastructure (`drainage_nodes`):** **OpenStreetMap (OSM)** via Overpass API — **599 real stormwater infrastructure nodes** (manholes, culverts, drains, and urban stream corridors) spatially matched (`ST_Within`) to Ankara micro-catchments.
- **Meteorological Time-Series (`weather_grid_stations`, `rainfall_records`):** **Open-Meteo Historical Weather API (ERA5 Reanalysis)** — **225 spatial grid stations** with Copernicus DEM elevations and **2,427 real hourly precipitation records** from the **June 3–13, 2023** Ankara severe rainfall period (peak ERA5 grid-averaged intensity: **8.80 mm/hr**).
- **Operational & Crowdsourced Layers (`system_users`, `flood_incidents`, `maintenance_actions`):** Because citizen incident reports and municipal work orders are restricted under **KVKK (Law No. 6698)** and municipal security policies, these tables were synthetically populated (**250–300 rows per table**) anchored to the real catchment geometries, OSM drainage nodes, and peak ERA5 rainfall timestamps.
- **Core Tech Stack:** PostgreSQL 18 + PostGIS (`EPSG:32636` / UTM Zone 36N & `EPSG:4326`), pgAdmin 4, Python (`geopandas`, `shapely`, `pandas`, `numpy`, `requests`), Mermaid UML/ER, GitHub.

---

## 7. Database Realization & Spatial Analytical Queries (W3)

### Database Realization (`sql/urbanflashgis_w3_full.sql`)
The full relational and spatial schema—including `PRIMARY KEY`, `FOREIGN KEY`, domain `CHECK`, `ST_IsValid(geom)` constraints, and **GiST / B-Tree indexes**—was deployed on **PostgreSQL 18 with PostGIS** (`498 ms` full load time). Every table meets or exceeds the **200+ row** requirement with **100% valid PostGIS geometries**:

| Table Name | Geometry Type (SRID) | Data Origin | Row Count | Verified Integrity / Key Metric |
| :--- | :--- | :--- | ---: | :--- |
| `catchment_basins` | `Polygon (EPSG:32636)` | Real (Copernicus DEM + D8 Flow Acc.) | 225 | 225 / 225 valid geometries |
| `drainage_nodes` | `Point (EPSG:32636)` | Real (OpenStreetMap) | 599 | 263 blocked or partially blocked |
| `weather_grid_stations` | `Point (EPSG:32636)` | Real (ERA5 Grid + Copernicus DEM) | 225 | 225 / 225 valid geometries |
| `rainfall_records` | Tabular (Time-Series) | Real (Open-Meteo ERA5, Jun 2023) | 2,427 | Max `8.80 mm/hr`; 570 threshold alerts |
| `system_users` | Tabular (RBAC Roles) | Synthetic (KVKK-Compliant) | 250 | 180 citizens, 70 municipal staff |
| `flood_incidents` | `Point (EPSG:32636)` | Synthetic on Real Risk Coordinates | 300 | 216 verified or resolved incidents |
| `maintenance_actions` | Tabular (Work Orders) | Synthetic Operational Lifecycle | 260 | 108 completed (`41.5%` overall rate) |

### Spatial & Operational Queries (`sql/queries.sql`)
Six SQL/PostGIS analytical queries were executed and validated in pgAdmin 4 to serve all system actors and quantify UN SDG 13.1 indicators:

| Query | Target Actor / SDG | PostGIS & SQL Techniques | Key Output from Ankara Database |
| :--- | :--- | :--- | :--- |
| **Q1** | System Audit (`NFR-04`) | `COUNT(*)`, `ST_IsValid(geom)` | Confirmed all 7 tables exceed 200 rows (225 to 2,427 rows) with zero invalid geometries. |
| **Q2** | Stormwater Engineer (`FR-02`, `FR-06`) | Point-in-Polygon (`ST_Within`), `FILTER` | Identified the highest-incident micro-basin hotspot in **Çankaya** (`risk_score = 63.06`, **19** verified/resolved floods). |
| **Q3** | Operations / BR-04 (`FR-05`, `FR-06`) | 100 m Metric Buffer (`ST_DWithin`), `ST_Distance`, `NOT EXISTS` | Flagged **117 urgent high/critical flood–drain pairs** within 100 m of compromised OSM drains lacking completed clearance (closest distance: **1.9 m**). |
| **Q4** | Disaster Coordinator (`FR-03`, `FR-06`) | Spatiotemporal KNN (`<->` + `LATERAL`), `INTERVAL` | Matched verified critical incidents (`>74 cm` water depth) to nearest ERA5 station **`ANK-ERA5-080`** (**179.7 m** away) recording **8.60 mm/hr** within ±3 hours. |
| **Q5** | **UN SDG 13.1.1** (`FR-07`) | CTEs, Metric Polygon Area (`ST_Area` in `EPSG:32636`) | Estimated **138,550 directly affected residents** across **70 flood-hit basins** (**148.70 km²**); highest exposure in **Çankaya** (**38,064** people across **38.26 km²**). |
| **Q6** | **UN SDG 13.1.3** (`FR-05`, `FR-07`) | Multi-table `JOIN`, `EXTRACT(EPOCH)`, `NULLIF` | Audited maintenance completion rates and resolution latency across all 8 Ankara districts in **99 ms**. |

### Sample Analytical Output — Q6 (SDG 13.1.3 Municipal Adaptation Audit)

| District | Total Actions | Completed | Preventive Cleanings | Capacity Upgrades | Completion Rate (%) | Avg. Resolution (hrs) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Pursaklar** | 3 | 2 | 0 | 0 | 66.7 | 4.00 |
| **Yenimahalle** | 60 | 30 | 17 | 6 | 50.0 | 9.07 |
| **Altındağ** | 32 | 14 | 7 | 5 | 43.8 | 6.93 |
| **Keçiören** | 24 | 10 | 5 | 1 | 41.7 | 5.60 |
| **Çankaya** | 94 | 37 | 23 | 8 | 39.4 | 8.95 |
| **Etimesgut** | 31 | 11 | 12 | 1 | 35.5 | 11.00 |
| **Mamak** | 6 | 2 | 1 | 0 | 33.3 | 13.50 |
| **Gölbaşı** | 10 | 2 | 4 | 0 | 20.0 | 13.00 |

### Initial Insights & Applicability
- **Sub-Second Spatial Performance (`NFR-02`):** With GiST spatial indexes on `EPSG:32636` geometries, complex multi-table analytical queries executed in **99–151 ms**, well under the 2-second requirement.
- **Resource Allocation Imbalances (Q5 & Q6):** **Çankaya** carries both the highest estimated population exposure (**38,064 residents** over **38.26 km²**) and the heaviest operational workload (**94 actions**), yet its completion rate sits at **39.4%**. Conversely, **Pursaklar** shows the highest percentage (**66.7%**) solely due to a low sample size (3 actions, zero preventive cleanings), while **Mamak** (**13.50 hrs**) and **Gölbaşı** (**20.0% completion, 13.00 hrs**) exhibit the longest response latencies—demonstrating why municipal dispatch must balance percentage KPIs against absolute demand and latency.
- **Hydrological Scale Awareness (Q4):** ERA5 grid-averaged hourly maxima (**8.80 mm/hr**) smooth out localized convective cloudburst spikes compared to point rain gauges; therefore, the database applies an adaptive quantile threshold (`570` flagged high-intensity records) alongside spatial KNN matching (`<->`), reinforcing the project's transparency principle regarding meteorological model resolution.

---

## 8. Literature Integration (Scopus Reference)
- **Reference:** Feng, B., Wang, J., Zhang, Y., Hall, B., & Zeng, C. (2020). *Urban flood hazard mapping using a hydraulic–GIS combined model.* **Natural Hazards**, 100(3), 1089–1104. Springer (Scopus-indexed).
- **Utilization in UrbanFlashGIS:** Feng et al. (2020) demonstrated that a simplified GIS multi-criteria model calibrated with hydrological parameters can reproduce hydraulic flood hazard patterns efficiently, and that **spatially variable impervious surface percentages** yield significantly better agreement with hydraulic modeling than uniform city-wide imperviousness values. This directly justified storing micro-catchment-level `impervious_pct` alongside Copernicus DEM slope and D8 flow accumulation in `catchment_basins` to compute a fast, database-resident `risk_score`.

## 9. Project Schedule & Milestones
- [x] **W1 (8 Dec):** GitHub repository initialized, UN SDG 13 linkage, problem definition, legal/ethical analysis, and Requirements – I.
- [x] **W2 (15 Dec):** Requirements – II, ER Diagram (7 entities), and 3 UML Diagrams (Class, State-Machine, Sequence).
- [x] **W3 (22 Dec):** PostGIS database realization (225–2,427 rows per table), real-life Ankara datasets (Copernicus DEM, 599 OSM drainage nodes, ERA5 hourly rainfall), and 6 validated spatial/SDG SQL queries.
- [x] **Final (27 Dec):** Scopus literature integration (Feng et al., 2020) and Final Report submission to HADI.
