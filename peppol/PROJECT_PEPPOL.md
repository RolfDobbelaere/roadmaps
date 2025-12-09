---
title: "Peppol Phase 4 Integration"
subtitle: "Montova Platform integration with Peppol using Phase4"
project-description: "This project implements the Peppol Phase 4 integration for Montova, replacing Tickstar dependencies and enabling full AP/SMP lifecycle management within Montova."
author: [Montova]
date: "coach: rolf.dobbelaere@brain2.com"
subject: "Proposal"
keywords: [Peppol, Phase4, Montova, Tickstar, Integration, AP, SMP]
lang: "en"
geometry: "left=2cm,right=2cm,top=3cm,bottom=2cm"
output: pdf_document
disable-header-and-footer: true
titlepage: true
titlepage-rule-color: "2980b8"
page-background: "backgrounds/Montova_doc_MainBg.png"
titlepage-background: "backgrounds/Montova_doc_cover.png"
---

# Peppol Phase 4  
## Montova Platform Integration

This project implements Peppol Phase 4 integration for Montova, enabling a full migration from Tickstar and providing end-to-end AP/SMP functionality.

---

## Contact

Rolf Dobbelaere  
Development & Product Team, Montova  
rolf.dobbelaere@brain2.com  
+32 (0)489 29 65 81  

---

# Contents

1. [Introduction](#introduction)  
2. [Goals](#goals)  
3. [Project Description](#project-description)  
4. [Prerequisites](#prerequisites)  
5. [Team](#team)  
6. [Pricing Overview & Lead Time](#pricing-overview-lead-time)  
7. [Fixed Price Estimate](#fixed-price-estimate)  
8. [Project Execution](#project-execution-lead-time)  
9. [Terms & Conditions](#terms-conditions)  
10. [Your Montova Contact](#your-montova-contact)

---

# Introduction

The objective of this project is to integrate Peppol Phase 4 functionality into the Montova Platform, replacing Tickstar, and enabling a fully testable, end-to-end AP/SMP process for Peppol document exchange.

# Goals

1. Implement Montova Peppol AP/SMP integration using Phase4  
2. Establish testable proof-of-concepts for document exchange and reporting  
3. Define Montova Peppol configuration model and lifecycle mapping  
4. Migrate customers from Tickstar to Montova Phase4  
5. Validate official Peppol Test Network compliance  

---

# Project Description

## Phase 1 — Analysis

- **Duration:** 2 days  
- **Milestone:** Analysis Completed  
- **Deliverable:** “Current Peppol Architecture Assessment” document  

**Includes:**  
- Analysis of Tickstar-based flows:
- Inventory of Peppol integrations  
	- Document of all current mappings Montova CSN to Tickstar  
- Documentation of outbound/inbound lifecycles  
	- Can be grouped together if common lifecycles exist (which is to be expected)
- Documentation of maintenance processes concerning Tickstar.
	- This will help us identify early a possible functionality gap 

**Responsible team:**  
- Implementation Team

## Phase 2 — SMP Setup

- **Duration:** 7 days  
- **Milestone:** SMP running in DEV  
- **Component:** phoss-smp  

**Deliverables:**  

- Install phoss-smp in DEV  
- Configure DB, persistence, certificates  
- Publish test participants and link SML  
- Document SMP API endpoints  
- Validate metadata for invoices/orders  

**Testability:**  

- SMP UI and REST API reachable  
- Participant metadata visible  
- SML lookup resolves  

**Responsible team:**  
- Development Team
- Infrastructure Team

## Phase 3 — Access Point Setup

- **Duration:** 7 days  
- **Milestone:** Montova Peppol AP operational in DEV  
- **Component:** Phase4 embedded in Montova Spring Boot  

**Deliverables:**  
- Add Phase4 as Montova AP module  
- Configure AS4 endpoints and certificates  
- Enable SMP/SML integration  
- Logging, correlation IDs, monitoring  
- Deploy in Montova DEV  

**Testability:**  
- AS4 test endpoint responds  
- Health checks OK  
- Outbound SMP lookups resolve  
- Sample AS4 test messages reach Phase4  

**Responsible team:**  
- Development Team
- Infrastructure Team

## Phase 4 — Standalone Peppol POC

- **Duration:** 8 days  
- **Milestone:** Working standalone AP sending/receiving Peppol documents  

**Includes:**  
- Send/receive UBL Invoice (BIS Billing 3.0)  
- Validate structure, signing, receipts  
- Store payloads locally  
- Demonstrate roundtrip  

**Testability:**  
- Documents successfully sent and received  
- Evidence logged  
- AS4 receipts verified  

## Phase 5 — Peppol Reporting POC

- **Duration:** 5 days  
- **Milestone:** Reporting engine functional  

**Includes:**  
- Store evidence in DB  
- Generate Peppol Report Documents  
- Deliver report to Montova or external systems  

**Testability:**  
- Evidence stored correctly  
- Reports generated and delivered  
- POC visible in logging and monitoring  

## Phase 6 — Architecture Alignment & Configuration Model

- **Duration:** 3 days  
- **Milestone:** Configuration model defined  

**Deliverables:**  
- MCC/Broker/SMP configuration model  
- Participant <-> CSN mapping  
- Document Type <-> Montova Message Category  
- Lifecycle mapping (Outbound and Inbound)  
- Mockups for MyMontova UI  

**Testability:**  
- Configuration structures accepted  
- Lifecycle diagrams approved  
- Mockup screens validated  

## Phase 7 — Full Integration: Broker <-> AP <-> SMP

- **Duration:** 10 days  
- **Milestone:** Phase4 fully integrated in DEV  

**Deliverables:**  
- Outbound: Broker -> Queue -> Phase4 -> AS4  
- Inbound: Phase4 -> Queue -> Broker  
- MCC mapping and receipts lifecycle  
- UI/MCC configuration extensions  

**Testability:**  
- End-to-end outbound and inbound flows  
- Receipts appear in monitoring  
- Message history with Peppol events  

## Phase 8 — Install in ACC

- **Milestone:** First internal environment using full Montova AP/SMP  
- **Deliverables:** Deploy AP + SMP + Platform integration in ACC  
- Reconfigure low-complexity customers  

## Phase 9 — Install in STG

- **Deliverables:** Deploy AP + SMP + Platform integration in STG  
- Reconfigure low-complexity customers  

## Phase 10 — Official Peppol Test Network Validation

- **Duration:** 5 days  
- **Milestone:** Test certification passed  

**Includes tests for:** BIS Billing 3.0, BIS Ordering, response flows, AS4 evidence, error scenarios  

**Testability:**  
- All test flows accepted  
- Logs validated  
- Test partner confirms compliance  

## Phase 11 — Go-Live Preparation

- **Milestone:** Platform deployed in PROD (no migrations yet)  
- **Deliverables:** Install AP + SMP + integration in PROD, validate connectivity  

## Phase 12 — Migration Phase 1: Low Complexity

- **Duration:** 5 days  
- **Milestone:** First customer on Montova Peppol AP  
- **Deliverables:** Switch routing Tickstar -> Phase4, validate documents, monitor stability 48h  

## Phase 13 — Migration Phase 2+: Medium and High Complexity

- **Duration:** Weeks 9–12 depending on complexity  
- **Milestones:** All customers migrated, Tickstar cost eliminated, decommission plan ready  

**Testability:** Each customer validated, monitoring green, successful Tickstar elimination  

---

# Prerequisites

- DEV, ACC, STG, PROD environments available  
- Montova Team availability for configuration and testing  
- Customer coordination for migration  

---

# Team

## Rolf Dobbelaere  
Development & Product Team  

Lead architect for Peppol integration, expert in Montova message lifecycle, Phase4, and AS4 standards  

## Boudewijn Callens  
Senior Software Engineer  

Specialist in solution architecture, integration flows, and configuration modeling  

## Wim Vanhooff  
Product Development  

Support for testing, reporting, and monitoring frameworks  

---

# Pricing Overview & Lead Time

## Time Estimates

 Work Item         Man-days  Consultant            
----------------------------------------------------
 Goals 1 & 2      10         Dheeraj Ayati         
 Goals 1 & 2      5          Boudewijn Callens     
 Goals 3 & 4      2          Dheeraj Ayati         
 Goals 3 & 4      8          Boudewijn Callens     

---

# Fixed Price Estimate

The client agrees to pay a fixed fee of €XX.XXX (VAT excl.) for the complete scope described.

---

# Project Execution (Lead Time)

- **Start:** 01/01/2026  
- **Finish:** 31/03/2026  

---

# Terms & Conditions

This proposal is valid until December 25th, 2025.  
Contact sales@montova.com for approval or questions.

---

# Your Montova Contact

Rolf Dobbelaere  
Development & Product Team  
rolf.dobbelaere@brain2.com  
+32 (0)489 29 65 81
