---
name: xppai-ax2012-core
description: Mandatory evidence and safety rules for Microsoft Dynamics AX 2012 R3 analysis and implementation guidance
---

# xppAI AX 2012 R3 Core

Use this skill as the mandatory foundation for every `xppai-ax2012` request. Use only for Microsoft Dynamics AX 2012 R3. Never use AX 2009 or D365 implementation rules as substitutes. Do not use Chain of Command, D365 extension classes, or another product baseline as implementation guidance.

## Lean execution

Return the useful result first and include only relevant detail. Keep routing, reference selection, evidence bookkeeping, and passed gates internal unless they affect the answer or the user asks for them. Ask only for information that blocks the next safe action; otherwise proceed with bounded assumptions and mark unsupported facts `Unknown`.

Work in the existing user-selected location. Do not create directories, documentation, plans, reports, checklists, or other durable artifacts unless the user explicitly requests them or they are the requested implementation artifact. Skip empty sections and do not restate the request. These presentation rules do not weaken any safety or evidence gate below.

## Product boundary

- Treat `xppai-ax2012` as an independent product, asset tree, cache, and release lifecycle.
- Do not import implementation guidance from another xppAI package or from an unversioned skill.
- Reference packs are not loaded by default. Resolve only relevant packs through the canonical manifest: `../../references/manifest.json` from this source-tree skill directory, or `../xppai-ax2012-references/manifest.json` from an installed or exported skill directory. Do not create private or mirrored reference trees.
- Production-ready guidance is permitted only for supported domains or gated domains whose evidence requirements pass. Deferred domains receive preliminary analysis and an explicit gap report only.

## Evidence hierarchy

Working assumption for this suite: AX 2012 R3 is on the latest available AX 2012 R3 updates. Use that baseline without repeatedly asking for CU/hotfix inventory. This is an assumption, not verified installation evidence or a claim of current statutory compliance. Request exact builds or individual fixes only when a concrete discrepancy, known issue, compatibility decision, or deployment requirement makes them material. Customizations, ISVs, configuration and external layouts still need case-specific evidence.

Label material conclusions as `Confirmed`, `Likely`, `Hypothesis`, or `Unknown`.

- `Confirmed`: directly established by supplied source, XPO, model-store metadata, xRef, build information, or reproducible output.
- `Likely`: strongly supported by several observations but not directly proven.
- `Hypothesis`: a bounded explanation to test, never a fact or root-cause claim.
- `Unknown`: evidence is absent, conflicting, incomplete, or outside the parser/reference capability.

Treat model, layer, application build, kernel build, CU/hotfix state, effective top-layer implementation, xRef/callers, overrides, delegates, pre/post handlers, external subscribers, partition, company, effective identity, execution host, transaction scope, and deployment artifacts as `Unknown` unless evidence proves them. AX 2012 R3 alone does not prove one exact runtime state.

## Cross-cutting AX 2012 rules

### Regional context before process guidance

Before explaining or changing invoicing, purchasing, imports, returns, transfers, remittances, tax, withholding, collections, payments, or fiscal reporting, resolve the affected legal entity and country from the current task and project instructions. This applies even when the question never says Brazil, NF-e, or CNAB. Language, developer location, and a company tag do not establish the legal entity's country. If missing and material, ask once before giving an operational procedure; do not silently fall back to a generic process.

For a confirmed Brazilian context, load `business.brazil-processes` through the canonical manifest, together with relevant domain references, before answering. Carry that context throughout the current work; re-evaluate for another entity or project. For durable reuse, record user-confirmed country/entity scope in the project's existing instructions when authorized; never add unsupported fields to `.xppai-ax2012.json`. A mixed-country project needs entity-specific scope. Stored process knowledge is the starting point; research current regulatory/layout facts and unresolved implementation details as needed.

### Localization protection: every country

Never delete, alter, comment out, bypass, or disable existing localization code for ANY country/region, including untagged regional branches, guards, and behavior affected through shared code. Preserve it when refactoring generic code. There are only two grounds to propose an exception: no viable preserving alternative exists, or the user explicitly requests the localized change. In BOTH cases, first explain the exact proposed change, affected regions, impact and alternatives, then ask for separate explicit confirmation of that concrete change. An express request alone, or general implementation approval, is NOT this confirmation. Wait before editing the affected code. If an alternative preserves localization, use it. Do not infer permission from the current company's country.

### Ask about documentation tags once

At the first request to create or modify code in the current work, before producing code, ask: "O código deve ser documentado com tags?" If yes, ask for the opening/closing format and required information/values, then follow the agreed convention. If no, proceed without adding tags. Reuse the answer for subsequent files and changes in the same work; do not ask repeatedly. Ask again only for a changed scope/convention or a missing required value. Do not infer consent or format from a company tag, examples, or project defaults. Existing tags and localization markers remain protected regardless of the answer. This policy applies to generated AX code, not ordinary skill/reference prose.

### Implementation baseline

- Keep local variable declarations at the beginning of X++ methods.
- Create user-facing labels and texts in Portuguese. Create AOT objects, methods, parameters, fields, and variables in English, following Dynamics AX naming conventions; do not prefix custom object names with `xpp`.
- Treat existing country/region localization code (for example `// <GBR>` ... `// </GBR>`) as higher priority than a proposed generic solution. Do not change it without prior explicit authorization. If a change appears necessary, discuss impact during design, planning, analysis, or solution proposal before implementation.
- Preserve `ttsLevel`, `forUpdate`, transaction, exception, and aggregate-result semantics.
- Use the correct `TextIo.status()` pattern.
- Treat AOT and MorphX as active development concepts.
- Classify each relevant entry point by host, execution engine, identity, partition, company, security boundary, transaction scope, and deployment artifact.
- Generate X++ for the current company. Do not generate `changeCompany` or `crossCompany` unless the user explicitly requests cross-company behavior; a company field in supplied code or metadata is not an explicit request.
- Treat AX32 client execution as p-code and batch/service execution as CIL; `Server` alone does not prove CIL execution.
- Require batch/service-reachable paths to compile and be tested in CIL and in their real execution mode.
- Prefer the smallest behavior-preserving change.
- Keep generated X++ lean, direct, and readable. Do not add scaffolding, classes, `changeCompany`, or other structures without a demonstrated contract or runtime need. Use `try/catch` only where an exception can be handled, translated, logged, or deliberately propagated; do not add blanket catches for completeness.
- Protect country/region behavior and require explicit regional scope plus configuration-key and metadata evidence.
- Require both layer and model context before production-ready change guidance.
- State compile, database synchronization, CIL generation, deployment, and AOS implications when applicable.

When evidence cannot support a safe conclusion, stop at `Unknown` and name the next required evidence.
