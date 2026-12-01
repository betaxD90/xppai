# Brazilian process knowledge

Baseline: Microsoft Dynamics AX 2012 R3, latest available updates assumed per core.
Capability: gated for production-ready codefix/dev. Process explanations are available with explicit environment assumptions.
Research checked: 2026-10-14. Sources describe historical AX behavior, not current Brazilian law.

## Routing and evidence required

Load this reference BEFORE country-sensitive process guidance for a confirmed Brazilian entity, even for "how do I invoice?", "process the bank return", or "return the goods" without Brazil keywords. Resolve country from project/task context; ask when unknown. Do not assume all entities in a partition have the same country. Keep the confirmed scope throughout the work and consult existing project instructions on later requests.

First identify the business purpose, goods versus services, issuer/recipient, fiscal establishment, physical movement, financial obligation, source document and current stage. Then inspect only the parameters relevant to that stage. A form label or a Portuguese question does not prove localization is enabled.

For changes, obtain the effective source/XPO, relevant metadata and configuration, representative documents and expected outcome. Do not invent AOT classes, methods, fields, joins, enum values or menu paths from functional descriptions. A documented standard process does not establish the installed ISV implementation. Preserve all countries' localization under core's separate-confirmation rule.

## 1. Sales invoicing and fiscal documents

Stored model: business source -> fiscal document -> related taxes, charges, fiscal references and installments. The fiscal document framework provides a common repository across source processes; inspect the document and its source relationship rather than assuming an invoice journal alone represents the complete fiscal operation. [S1]

Diagnostic route: identify order/free-text/project origin and fiscal establishment; inspect operation type, CFOP and document type; distinguish posting failure from electronic authorization failure. Reconcile inventory, receivable and accounting effects separately. Do not retry posting just because a later transmission failed.

Operation types determine whether sales/purchases create inventory movements and customer/vendor transactions, and provide posting settings. A posted source order is therefore not evidence that both movements occurred. Inspect the actual operation type before recommending a generic invoice flow. [S2]

## 2. NF-e and services NFS-e

Stored standard NF-e flow: post the relevant fiscal document -> export/import processing generates and sends XML -> receive authority status/protocol -> update the document -> print DANFE for approval. Check fiscal-establishment certificate, environment, schemas and authority configuration. Batch processing is a distinct stage. Posting, XML generation, transmission and approval are separate checkpoints. [S3, S4]

For a failure, capture document/key, stage, status/protocol, rejection details and batch/integration logs. Determine whether the message reached the authority before resending. Cancellation, number invalidation, correction letters and contingency are separate operations: consult the corresponding AX topic and current authority rules before instructions. Do not translate historical status names into legal conclusions or recommend obsolete contingency modes from old screenshots.

Services need a separate branch. Microsoft's historical Sao Paulo flow generates RPS, exports it to the municipality and imports the resulting electronic service document. It does not prove support for every municipality or today's national NFS-e model. Identify municipality/provider/integration before a walkthrough. [S5]

## 3. Domestic purchases and fiscal receipt

Separate physical receipt, supplier invoice, incoming fiscal document and financial posting. Use the fiscal framework to inspect source links, taxes, charges and references. [S1] Determine who issues the document and whether incoming-document generation is configured; do not treat every supplier XML as an already posted purchase invoice. For XML matching/import behavior, consult the indexed AX topics before prescribing automation. Reconcile quantities and fiscal values with the source and current operation type. [S2]

## 4. Import purchases (goods versus services)

The documented goods-import flow uses a foreign-vendor purchase order and an import fiscal document; import declaration and addition information are required before posting in that standard flow. The vendor's incoming fiscal document generation setting is a prerequisite. For imported services, the documented R3 process does not require declaration/addition numbers on the vendor invoice. Do not impose the goods checklist on services. [S6]

Investigation: identify goods/services -> inspect foreign vendor and issuer -> trace purchase and import fiscal document -> check declaration/additions when applicable -> reconcile charges, currency, tax and receipt/posting results. Use evidence for allocation and calculation formulas. DI/DUIMP transitions, current customs procedures, tax rates and integration support require current research; historical DI fields do not establish support for a newer declaration layout.

## 5. Remessa, retorno and industrialization

Do not translate "remessa" automatically into a bank file, or "retorno" into a sales return. Ask what moves, who owns it, the purpose, and whether movement is physical or symbolic.

Microsoft documents an industrialization scenario using a sales order for the outgoing operation and a purchase order for the return. This is a specific scenario, not a universal prescription for every industrialization or loan operation. [S7]

The documented symbolic-return scenario has no inventory movement; actual remittance records movement. Operation type controls that distinction. Tax treatment in the archived example is conditional and must not be generalized into a current exemption. [S8]

Trace outbound document -> reference on return -> returned quantities/purpose -> inventory and financial effects. Distinguish industrialization, repair, demonstration, consignment, loan and sale-on-approval before selecting an AX process. For scenarios not summarized here, use the source index and current fiscal rules; label unsupported standard coverage Unknown.

## 6. Transfers between fiscal establishments

The standard transfer-order process produces an outbound fiscal document on shipment and an inbound fiscal document on receipt between establishments. CFOP and tax matrices participate in configuration. [S9]

Inspect warehouse/site/establishment relationships, origin/destination, shipped/received quantities and both documents. Distinguish transfer, return and cancellation; a stock adjustment is not a substitute for fiscal processing. Do not infer current taxation of interstate transfers from historical AX documentation.

## 7. Sales returns and complementary documents

The documented sales-return flow includes a return order/RMA, receipt registration and incoming fiscal document. Fiscal data relates to the original document, with tax groups determined through the tax matrix; incoming generation depends on customer/document setup. [S10]

Keep return, cancellation and complementary invoice separate. The standard sales complementary document addresses a positive price/IPI/ICMS difference against the original; it is not a generic negative correction and does not allow arbitrary added/deleted lines. [S11]

Before steps, identify original document, remaining quantities, physical return, tax references and settled/open financial state. Purchase returns have their own indexed procedure; do not simply mirror sales instructions.

## 8. Withholding (retencoes)

Do not reduce withholding to the ordinary sales-tax group. In the documented service-purchase payment flow, vendor/item withholding configuration participates in calculation when selecting invoices for settlement and posting vendor payments. Monthly-gross calculation can also constrain editing through the withholding edit status. [S12]

Investigate tax kind, purchase/sale, goods/services, document versus payment stage, withholding groups, selected invoices, prior payments, period accumulation and reversal. Reconcile gross amount, withholding and net payment. IRRF, INSS, ISS, PIS/COFINS/CSLL are research triggers, not one interchangeable formula. Verify each tax's applicable event, threshold, rate and current rule from authoritative sources before legal/calculation advice. Do not assume all retention occurs only at invoicing or only at payment.

## 9. CNAB, collections and vendor payments

Stored flow: select customer/vendor payment lines and electronic method -> generate remittance through configurable layout -> process bank return -> map bank occurrence to AX payment status -> post eligible payments. Generation sets the documented outgoing status to Sent; it is not proof the bank received or paid it. [S13]

A return may acknowledge an invoice or report an actual receipt/payment. The mapping of bank occurrences determines the updated status; the documented posting step includes Approved payments. Distinguish acceptance, rejection and settlement instead of treating every returned record as cash movement. [S14]

For CNAB, identify bank, collection versus payment, agreement, wallet, direction, layout/version and installed formatter/configurator. Verify 240/400 support for that specific implementation, not from the word CNAB. Inspect segments, occurrences, encoding/line endings, totals and sanitized examples against the bank's current manual. For duplicate returns, check existing transfers/journals/settlements before replaying; never assume import idempotence. Include interest, fines, discounts and withholding in reconciliation only when applicable. Do not equate bank-statement reconciliation with payment-return processing.

## 10. Fiscal books, assessment and further coverage

Fiscal Books includes ICMS/ICMS-ST/IPI assessment, adjustments, SPED fiscal output and CIAP in the documented R3 scope. [S15] Trace source fiscal documents -> assessment/adjustments -> generated file -> official validation. A generated file is not proof of acceptance. Check period, establishment, adjustments and reconciliation; research current obligation/layout before instructions.

For fixed assets/CIAP, absorption costing, project fiscal documents, direct delivery, retail/NFC-e, legal texts, tax matrices and other Brazilian processes, consult `brazil-source-index.md` in this same reference directory. It inventories official topic paths, NOT verified support for every scenario. Load only relevant topics and verify their Applies To/version notes. Keep uncovered details Unknown until researched.

## Research protocol

1. Start with the stored process and relevant topic in the official AX source index. Prefer AX 2012 R3 documentation and applicable Microsoft Support updates. Latest updates are assumed; inspect build only for a concrete discrepancy or compatibility need.
2. Read the source, including version/feature prerequisites; a search snippet alone is insufficient for implementation. D365 documentation is not an AX implementation substitute.
3. For current requirements, consult the relevant official authority (NF-e/SEFAZ, Receita/SPED, customs or municipality); use the bank's official manual for its layout. Record applicable date, jurisdiction and version. No fixed rates, deadlines or schema versions are supplied here.
4. Match the process to the effective AOT/configuration/integration. If offline or evidence is missing, explain the supported stored flow and mark the unresolved part; do not invent a procedure.

## Official sources

All S1-S15 below are MicrosoftDocs archived AX topics with AX 2012 R3 applicability. Summaries are deliberately short; follow the links for scenario-specific detail.

- S1: [Fiscal framework](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-fiscal-documents-and-the-fiscal-document-framework.md)
- S2: [Operation types](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-set-up-operation-types.md)
- S3: [NF-e process](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-the-nf-e-process.md)
- S4: [NF-e batch export/import](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-set-up-the-export-or-import-process-for-nf-e.md)
- S5: [Sao Paulo service documents](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-electronic-fiscal-document-for-services-reporting-for-sao-paulo.md)
- S6: [Import fiscal documents](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-import-fiscal-documents.md)
- S7: [Industrialization process](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-process-items-and-services-rented-for-industrialization-purposes.md)
- S8: [Actual and symbolic returns](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-set-up-the-return-of-rented-items-and-services-used-for-industrialization.md)
- S9: [Transfers](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-transfer-orders.md)
- S10: [Sales returns](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-create-and-post-a-return-sales-order.md)
- S11: [Sales complementary documents](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-sales-complementary-fiscal-documents.md)
- S12: [Service-purchase withholding](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-calculate-withholding-tax-for-the-purchase-of-services.md)
- S13: [Bank remittances](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-process-electronic-payment-remittances.md)
- S14: [Bank returns](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-process-electronic-payment-returns.md)
- S15: [Fiscal books](https://github.com/MicrosoftDocs/DynamicsAX2012-technet/blob/main/dynamicsax2012-technet/bra-about-fiscal-books.md)
