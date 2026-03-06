# SDLC Process --- Simple Store

Dokumentasi ini menjelaskan proses SDLC (Software Development Life Cycle) untuk pengembangan aplikasi Simple Store.

## Tahapan SDLC

```plantuml
@startuml
skinparam state {
  StartColor #green
  EndColor #red
  BackgroundColor #violet
  FontName Courier
  ArrowColor #black
  BackgroundColor<<Mid>> #AAFFAA
}

[*] --> Planning: Permintaan\nPengembangan

state Planning {
  [*] --> Requirements
  Requirements --> Analysis: Kebutuhan\nJelas
  Analysis --> Design: Specifikasi\nSelesai
  Design --> [*]
}

state Implementation {
  [*] --> Coding
  Coding --> Testing: Kode\nSelesai
  Testing --> [*]
}

state Deployment {
  [*] --> Staging
  Staging --> Production: UAT\nLulus
  Production --> Maintenance: Sistem\nAktif
  Maintenance --> [*]
}

Planning --> Implementation
Implementation --> Deployment
Deployment --> Planning: Update/\nEnhancement

@enduml
```

## Detail Tahapan

### 1. Planning (Perencanaan)

```plantuml
@startuml
left to right direction
rectangle "Planning" {
  (Requirements Gathering) as RG
  (Feasibility Study) as FS
  (Project Plan) as PP
}

RG --> FS
FS --> PP
@enduml
```

**Aktivitas:**
- Mengumpulkan kebutuhan bisnis
- Analisis kelayakan proyek
- Membuat rencana proyek dan timeline

### 2. Analysis (Analisis)

```plantuml
@startuml
rectangle "Analysis" {
  (Use Case Analysis) as UCA
  (System Modeling) as SM
  (Requirements\nSpecification) as RS
}

UCA --> SM
SM --> RS
@enduml
```

**Aktivitas:**
- Analisis kebutuhan fungsional dan non-fungsional
- Membuat use case diagram
- Membuat spesifikasi sistem

### 3. Design (Desain)

```plantuml
@startuml
rectangle "Design" {
  (Database Design) as DD
  (Architecture Design) as AD
  (Interface Design) as ID
}

DD --> AD
AD --> ID
@enduml
```

**Aktivitas:**
- Desain database (Entity Relationship Diagram)
- Desain arsitektur aplikasi
- Desain antarmuka pengguna

### 4. Implementation (Implementasi)

```plantuml
@startuml
rectangle "Implementation" {
  (Database Setup) as DS
  (Backend Development) as BD
  (Frontend Development) as FD
  (Integration) as INT
}

DS --> BD
BD --> FD
FD --> INT
@enduml
```

**Aktivitas:**
- Setup database MySQL
- Pengembangan backend API
- Pengembangan frontend
- Integrasi sistem

### 5. Testing (Pengujian)

```plantuml
@startuml
rectangle "Testing" {
  (Unit Testing) as UT
  (Integration Testing) as IT
  (System Testing) as ST
  (User Acceptance\nTesting) as UAT
}

UT --> IT
IT --> ST
ST --> UAT
@enduml
```

**Aktivitas:**
- Unit testing setiap komponen
- Integration testing antar modul
- System testing keseluruhan sistem
- User Acceptance Testing (UAT)

### 6. Deployment (Penempatan)

```plantuml
@startuml
rectangle "Deployment" {
  (Staging\nDeployment) as SD
  (Production\nDeployment) as PD
  (Configuration) as CFG
}

SD --> PD
PD --> CFG
@enduml
```

**Aktivitas:**
- Deploy ke environment staging
- Konfigurasi production
- Deploy ke production server

### 7. Maintenance (Pemeliharaan)

```plantuml
@startuml
rectangle "Maintenance" {
  (Bug Fixing) as BF
  (Performance\nMonitoring) as PM
  (System Update) as SU
  (Backup & Recovery) as BR
}

BF --> PM
PM --> SU
SU --> BR
@enduml
```

**Aktivitas:**
- Perbaikan bug
- Monitoring performa sistem
- Update sistem
- Backup dan recovery data

## Tim Pengembangan

```plantuml
@startuml
skinparam linetype ortho

class "Project Manager" as PM {
  - Coordinating
  - Planning
}

class "System Analyst" as SA {
  - Requirements
  - Analysis
}

class "Database Admin" as DBA {
  - Database Design
  - Data Management
}

class "Backend Developer" as BD {
  - API Development
  - Business Logic
}

class "Frontend Developer" as FD {
  - UI Development
  - User Experience
}

class "QA Engineer" as QA {
  - Testing
  - Quality Assurance
}

PM -> SA
SA -> DBA
SA -> BD
SA -> FD
BD -> QA
FD -> QA
@enduml
```

## Timeline Pengembangan

```plantuml
@startgantt
project starts on 2024-01-01

section Planning
Requirements Gathering : 7 days
Feasibility Study : 3 days
Project Plan : 2 days

section Analysis
Use Case Analysis : 5 days
System Modeling : 5 days

section Design
Database Design : 5 days
Architecture Design : 5 days
Interface Design : 5 days

section Implementation
Database Setup : 3 days
Backend Development : 15 days
Frontend Development : 15 days
Integration : 5 days

section Testing
Unit Testing : 5 days
Integration Testing : 5 days
System Testing : 5 days
UAT : 5 days

section Deployment
Staging Deployment : 3 days
Production Deployment : 2 days
@endgantt
```

## Deliverables

| Tahapan | Deliverables |
|---------|--------------|
| Planning | Project Charter, Requirements Document |
| Analysis | Use Case Diagram, SRS (Software Requirements Specification) |
| Design | ERD, Class Diagram, Architecture Document |
| Implementation | Source Code, Database Schema, API Documentation |
| Testing | Test Cases, Test Reports, Bug Reports |
| Deployment | Deployment Guide, Configuration Guide |
| Maintenance | System Documentation, User Manual |

