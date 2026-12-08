# Review of DerivedDeRhamCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `5ae1938`, so this round checked the pull request's title and description against this head and re-resolved the folder's citations of PadicPeriodRings against that roadmap's README as revised since. Every citation still points to the section that states what is cited, and no sentence of the description is contradicted by this folder. No finding; two small corrections (one carried over, one on the description) and one carried format note, none blocking. The human reviewers' decision on the PadicPeriodRings numbering was applied; nothing else is left for a human to decide.

## C01 — Two leftovers of the finite-`K` split remain beside the general-base citations

Carried from the previous review; the text is unchanged. A reader of the supplier table is told in one cell that the cited theory is general and that it is used on a finite-local-field domain. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, the first PadicPeriodRings row of the supplier table (line 5475) opens "For general `K` with perfect residue field" and ends "Sections 5.11, 5.14 and 5.15 use these on their finite-local-field domain", while §§5.11 and 5.15 use them for every `K` of the period setup. Likewise §5.14 (lines 4693–4696) keeps "For finite `K/ℚ_p`, use PadicPeriodRings §§3.1–3.3 … For arbitrary perfect `k`, use PadicPeriodRings §§3.1–3.3, 5.1", although PadicPeriodRings §3.1 states its assertions for every `C_K`.

Nothing cited is absent and no stated result changes. Would drop "on their finite-local-field domain" (or merge that row with the next, which lists the same items), and in §5.14 cite §§3.1–3.3 and 5.1 once, without the case split.

## C02 — The description names no consumer roadmap, so a reader cannot tell from it that this roadmap is revised

The title and description speak of PadicPeriodRings; the consumers appear only as "updates the affected roadmap and Suggested.lean citations" and "Consumer repairs cover the reviewed Needs lists, dependency summaries, supplier tables, bare prose and backtick-qualified citations". The change touches 38 roadmap folders or families. In this one it rewrites 50 lines of the README: besides translating section numbers by the migration table, it replaces the finite-`K` / general-base split of §§5.11, 5.14 and 5.15, the scope bullet and two supplier rows by the general-base Layer 1 with the §2.1 comparison with Mathlib's `ℂ_p`. No heading, layer or Lean declaration of this folder is removed or added.

Nothing the description says is false of this folder. Would add one line listing the consumer roadmaps revised (or their number), saying that each is a citation-only revision of a roadmap on main with no section or declaration removed.

## N01 — "Cp" is written in prose in four places

Carried from the previous review. Lines 4568, 4735, 5352 and 5476 write "the Cp comparison", "the specified Cp presentation" and "Mathlib’s Cp", where §5.11 writes `ℂ_p` and Mathlib's `PadicComplex p`. Would use one of those two.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for.

- C01 (small correction) — not repaired: the folder is unchanged; the table row still ends "use these on their finite-local-field domain" and §5.14 keeps its case split (C01 above).
- N01 (format note) — not repaired: "Cp" stands at lines 4568, 4735, 5352 and 5476 (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §§PD.7, 5.11 and supplier table: PadicPeriodRings §§4.1–4.3 supply the principal envelope, "its presentation in `A_inf[1/p]`", completion, `θ_cris`, logarithm | §4.1 as revised at this head; degenerate `A=ℤ_p`, `I=(p)`, p = 2, 3 | §4.1 now proves the quotient presentation embeds in `A[1/p]` with image `D(I)`. `v_p(pⁿ/n!) ≥ 1` (p=2, n=2: value 2), so `D=ℤ_p`, `D/J₀=𝔽_p=A/I`. | Agree; the revision adds the cited embedding | None |
| §5.15: `H⁰(G_K, C(k))=0` for k ≠ 0, `=K` for k = 0, cited to PadicPeriodRings §1.2 and §1.9 `tateSen_H0` | i = 0, 1; pieces j = 2, 3 of `Fil² B_dR⁺(−1)` | §1.9 at this head: `K` for i = 0, 0 for i ≠ 0, `K` of the Conventions; its Check i = 1 excludes `t ∈ C_K`. Pieces `C(j−1)`: twists 1, 2, …, all 0. | Holds; locators carry it | None |
| §5.11: §2.1 comparison with `PadicComplex p` "when a valued embedding is specified" | finite `K/ℚ_p`; `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | §2.1 Checks: first two embed; third has residue field transcendental over `𝔽_p` against `F̄_p` for `ℂ_p`, so none. README's claim is conditional. | Agree | None |
| §5.14: `generalBasePeriodRings` cited to §§3.1–3.3, 5.1 | where the name stands at this head | §5.1 opens with it: `A_inf(C_K)`, `A_cris` as §4.3's completed envelope, `B_cris⁺=A_cris[1/p]`, `B_cris=B_cris⁺[1/t]`, for general `K`, perfect `k`. | Agree | None |
| Supplier table, first PadicPeriodRings row | opening against closing clause | Opens "For general `K`"; closes "on their finite-local-field domain"; §§5.11, 5.15 are general. | Clause out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `5ae1938`.

- Source locators checked against the text: none this round; the folder is unchanged and no seeded target falls in a changed passage.
- Cross-roadmap citations resolved: the 9 distinct PadicPeriodRings section ranges the README cites (§§1.1–1.2, 1.9, 2.1, 3.1–3.3, 4.1–4.3, 5.1, and the ranges 1.1–1.9, 2.1–2.8, 5.1–5.6) against that README at this head, including the 18 hunks it changed since `5ae1938`; `PadicFieldCompletion`, `completedGaloisAction`, `tateSen_H0`, `generalBasePeriodRings`, `periodPDEnvelope`, `θ_cris`, `padicComplex_fixed_eq` all found; 0 unresolved.
- Library declarations opened: `padicComplex_fixed_eq` and `tateSen_H0` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`. No Lean statement of this folder changed.
- Record: against the merge base `e13c39f`, 0 headings removed or added, 8 layers kept with their titles, 0 Lean declarations removed, added or restated.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else. Automatic checks: all passed.
- Dependency output: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Files outside the folder: every changed file lies in one of the pull request's own roadmap folders or family indexes; the two changed since `5ae1938` are the READMEs of PadicHodgeTheory and PadicPeriodRings, each with its own review.
- Pull request text: the eight layer titles and "42 numbered sections" (6+9+8+3+3+6+3+4) agree with the PadicPeriodRings README; the migration table's rows (old §3 → §§4.1–4.3, §1.4 → §1.9, §1.5 → §§3.1–3.3, §4.1 → §§3, 5) agree with this folder's diff; "This repair changes two READMEs" agrees with the change since `5ae1938`; base `e13c39f` is the merge base.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology (as in the previous review) and PadicPeriodRings §§1.1–1.2, 1.9, 2.1, 4.1–4.3, 5.1 at this head; the completed field, its action, fixed points, Tate invariants and the `O_C` envelope and period maps: PadicPeriodRings; the envelope for general rings and its identification at `O_C`: DerivedDeRhamCohomology §PD.7; nothing else shared. Seven other open pull requests conflict with this head in this README; the description states the order (the queued ones first, the others rebased on this one and keeping the migrated citations).

Source independence: changed passages only; 0 passages changed in the folder since `5ae1938`, so none compared; no layer added, removed or reordered, so the arrangement was not compared (largest share and contents as in the earlier full review, Bhatt12).

Research link: Layers 2–5 are the derived de Rham theory of Illusie and of Bhatt (2012), whose identification of `A_cris` with p-completed derived de Rham cohomology of `O_C` (§5.12) recovers Fontaine's period rings (Fontaine 1994) used in the crystalline comparison theorems; from the README's summary and its citations of [Bhatt12] and [Fon94].

## Not verifiable

- [Fon94], §§4.1.1–4.1.3, p.83 (§5.14): no legal copy found by the earlier reviews; the locator is untouched and was not checked against the text.
- [Tat67], §3.3, Theorems 1–2, p.176 (§5.15): not among the cached texts; the locator is untouched and was not checked against the text.
- The description's counts for the whole pull request (2,326 citations resolved, 977 roadmaps validated, the open-pull-request audit table) were not recomputed; they are outside this folder.

## Source issues

- **Misprint** in Bhatt12 at Remark 9.17, printed page 38: the source says the graded pieces of the plus ring are the twists for every integer k; it should be the graded pieces of `B_dR` (or k ≥ 0 for the plus ring); affects nothing.

## For the human reviewers

- The decision of 2026-12-08 on the PadicPeriodRings numbering was applied: this folder's citations were checked by subject against the new sections, and the changed numbers were not raised.
