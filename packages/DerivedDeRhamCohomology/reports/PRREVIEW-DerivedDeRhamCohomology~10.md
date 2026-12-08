# Review of DerivedDeRhamCohomology (pull request #4656 at 5ae1938)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `30a5c54`. The citations of PadicPeriodRings in §§5.11 and 5.15, the scope bullet and the supplier table now follow that roadmap's general-base Layer 1 and its §2.1 comparison with Mathlib's `ℂ_p`, and each was resolved against the PadicPeriodRings README at this head; the description's layer titles now agree with the head. No finding remains; one small correction (two leftovers of the finite-`K` split) and one format note do not block, and nothing is left for a human to decide.

## C01 — Two leftovers of the finite-`K` split remain beside the repaired citations

A reader of the supplier table is told in one cell that the cited theory is general and that it is used on a finite-local-field domain. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, the first PadicPeriodRings row of the supplier table (line 5475) now opens "For general `K` with perfect residue field" and still ends "Sections 5.11, 5.14 and 5.15 use these on their finite-local-field domain"; §§5.11 and 5.15 at this head use them for every `K` of the period setup (a finite extension of `W(k)[1/p]`, `k` perfect). That row (§§1.1–1.9, 3.1–3.3) and the next (§§1.1–1.2, 1.9, 2.1, 3.1–3.3, 5.1) now also describe the same supplied items. Likewise §5.14 (lines 4693–4696) keeps "For finite `K/ℚ_p`, use PadicPeriodRings §§3.1–3.3 … For arbitrary perfect `k`, use PadicPeriodRings §§3.1–3.3, 5.1", although PadicPeriodRings §3.1 at this head states the ring assertions for every complete algebraically closed `C` and the Galois assertions for every `C_K`. Nothing cited is absent and no stated result changes. Would drop "on their finite-local-field domain" (or merge the two rows), and in §5.14 cite §§3.1–3.3 and 5.1 once, without the case split.

## N01 — "Cp" is written in prose in four of the changed places

Lines 4568, 4735, 5352 and 5476 write "the Cp comparison", "the specified Cp presentation" and "Mathlib’s Cp" (the last with a typographic apostrophe), where §5.11 itself writes `ℂ_p` and Mathlib's `PadicComplex p`. Would use one of those two.

## Previous findings

The previous report had no finding (R); its two small corrections are accounted for.

- C01 (small correction) — partly repaired: §5.11 reads "use PadicPeriodRings §§1.1–1.2 for `PadicFieldCompletion`, its continuous Galois action and fixed points"; §5.15 "§1.9's general `tateSen_H0`"; one table clause and §5.14's case split remain (C01 above).
- C02 (small correction) — repaired: the description lists "4. The principal Fontaine divided-power envelope." and "7. Fixed fields, regularity and the fundamental exact sequence.", the headings of the PadicPeriodRings README at this head.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §5.11: `PadicFieldCompletion`, continuous action, fixed points for every complete discretely valued mixed-characteristic `K`, perfect `k`, cited to PadicPeriodRings §§1.1–1.2 | where each is stated at this head | §1.1 constructs `PadicFieldCompletion`, `completedGaloisAction`, joint continuity, "no finite-residue-field assumption"; §1.2 proves `C_K^{G_K}=K` for every `K` of its Conventions. Same class as README's finite extension of `W(k)[1/p]`. | Agree | None |
| §5.11: §2.1 identifies `C_K` with `PadicComplex p` given a valued embedding, "including finite extensions of `ℚ_p` and `Frac W(F̄_p)`" | finite `K/ℚ_p`; `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | §2.1 Checks: first two are specializations; third has residue field transcendental over `𝔽_p`, residue field of `ℂ_p` is `F̄_p`, so no embedding. README claims the comparison only when an embedding is specified. | Agree; conditional is needed and present | None |
| §5.11: `log([ε]) = Σ (−1)^(n−1)(n−1)! γ_n([ε]−1)` | n = 1, 2, 3 with `γ_n(x)=xⁿ/n!` | terms `x`, `−x²/2`, `2x³/6 = x³/3`; `log(1+x)`: `x − x²/2 + x³/3`. | Equal | None |
| §5.15: `H⁰(G_K, C(k))=0`, k ≠ 0, `=K` for k = 0; hence `H⁰(G_K, Fil² B_dR⁺(−1))=0`; cited to §1.2, §1.9 `tateSen_H0` | i = 0, 1; graded pieces j = 2, 3 of `Fil²(−1)` | §1.9: `H⁰(G_K,C_K(i)) = K` (i = 0), 0 (i ≠ 0), for `K` of the Conventions. Pieces `C(j−1)`: twists 1, 2, … all nonzero; limit of zeros is 0. `K̂ = K` as `K` is complete. | Holds; both locators carry it | None |
| §5.15: `padicComplex_fixed_eq` "the supplied finite-intermediate-field specialization" | its signature in PadicPeriodRings `Suggested.lean` | Binder `K : IntermediateField ℚ_[p] (PadicAlgCl p)`; §1.2 calls it the "finite-intermediate-field … presentation over `ℚ_p`". | Agree | None |
| Supplier table, first PadicPeriodRings row | opening against closing clause | Opens "For general `K`"; closes "on their finite-local-field domain"; §§5.11, 5.15 at this head are general. | Clause out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `30a5c54`.

- Source locators checked against the text: none of the fifteen seeded targets falls in a changed passage; for the two changed sections, 4 locators of [Bhatt12] found where cited (Notation 9.1, Bhatt12 line 1620; Proposition 9.3, line 1635; Proposition 9.16, line 1818; Remark 9.17, line 1856). The change alters no source locator.
- Cross-roadmap citations resolved: all 9 changed citations of PadicPeriodRings (§§1.1, 1.2, 1.9, 2.1, 3.1–3.3, 5.1 read in full at this head; `tateSen_H0` also still in its §2.8 API); 0 unresolved.
- Library declarations opened: `BDeRhamPlus` (Mathlib `Mathlib/RingTheory/Perfectoid/BDeRham.lean`), `padicComplex_fixed_eq` and `tateSen_H0` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`. No Lean statement of this folder changed.
- Record: 0 headings removed or added, 8 layers kept with their titles; `Suggested.lean` unchanged since `30a5c54`.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else. Automatic checks: all passed.
- Dependency output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Files outside the folder: every changed file lies in one of the pull request's own roadmap folders or family indexes; the three changed since `30a5c54` are in BreuilKisinModules and SelmerIwasawaCohomology, each with its own review.
- Pull request text: read against this head; the follow-up paragraph on this roadmap ("prose, Needs and supplier tables to the general-base Layer 1 and the §2.1 Cp comparison") describes the change; the eight layer titles and "42 numbered sections" agree with the head.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology (as in the previous review) and PadicPeriodRings Layers 1–3 and §5.1 at this head; the completed field, its action, fixed points, Tate invariants and the `O_C` envelope and period maps: PadicPeriodRings; the envelope for general rings and its identification at `O_C`: DerivedDeRhamCohomology §PD.7; nothing else shared. Four other open pull requests conflict with this head in this README; the description states the order (this one first, the others rebased).

Source independence: changed passages only; 5 changed passages compared with 1 source (Bhatt12, at Notation 9.1, Propositions 9.3 and 9.16, Remark 9.17), none shared: each rewrites supplier citations of another roadmap; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–5 are the derived de Rham theory of Illusie and of Bhatt (2012), whose identification of `A_cris` with p-completed derived de Rham cohomology of `O_C` (§5.12) recovers Fontaine's period rings (Fontaine 1994) used in the crystalline comparison theorems; from the README's summary and its citations of [Bhatt12] and [Fon94].

## Not verifiable

- [Fon94], §§4.1.1–4.1.3, p.83 (§5.14): no legal copy found by the previous review; the locator is untouched by this change and was not checked against the text.
- [Tat67], §3.3, Theorems 1–2, p.176 (§5.15): not among the cached texts; the locator is untouched by this change and was not checked against the text.

## Source issues

- **Misprint** in Bhatt12 at Remark 9.17, printed page 38: the source says the graded pieces of the plus ring are the twists for every integer k; it should be the graded pieces of `B_dR` (or k ≥ 0 for the plus ring); affects nothing.

## For the human reviewers

- none
