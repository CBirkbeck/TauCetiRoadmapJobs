# Review of PeriodsAndSpecialValues (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `0aacbae`. The one finding of the previous review is repaired: §AL.4.2.4, §AL.1.3.2 and §AL.5.2.1 are now on the `*Needs:*` lines of PS.6.6, PS.1.7 and PS.1.6, and each cited section was opened again at this head and states what is used. No finding remains, so the folder is accepted. There are four small corrections, none blocking: two glosses that name something the cited sections do not state, the layer Dependencies lists that still disagree with the sections' own citations, and a supplier the description leaves unstated. Nothing is left for a human to decide.

## C01 — "Conjugation" names nothing that the cited epsilon sections state

The `*Needs:*` line of PS.1.7 (line 429) glosses §§AL.1.3.1, AL.1.3.2 and AL.1.6.1 as "local epsilon and gamma factors, change of character and measure, and conjugation", and the supplier-contract paragraph (line 2538) says the same sections supply "conjugation identities". None of the five sections listed there states an identity under conjugation. What PS.1.7 takes beyond the change of character and measure is the contragredient identity `ε(s, ω, ψ)ε(1 − s, ω⁻¹, ψ) = ω(−1)` of §AL.1.3.1 (the README's own text cites Tate for "the contragredient identity") and the global product `ε(s, ω) = ε(1/2, ω)(|d_k|N𝔣(ω))^(1/2−s)` of §AL.1.6.1, which the contract paragraph does not mention at all. A reader looking for a conjugation statement in the three sections finds none.

Write "the contragredient identity and the global epsilon product" in both places. No prerequisite is affected: the three sections are the right ones.

## C02 — §AL.5.2.1 is described as "the ordinary GL₂ stabilization setting", which is the neighbouring section

The supplier-contract paragraph (line 2538) says §§AL.5.1.1, AL.5.1.2 and AL.5.2.1 supply "finite Euler corrections, leading-term comparisons and the ordinary GL₂ stabilization setting". §AL.5.2.1 is "The complex period and character dictionary": a holomorphic newform over ℚ with a complex embedding, nonzero periods Ω⁺ and Ω⁻, and its critical-value algebraicity as an input. Stabilization is §AL.5.2.2, which this roadmap does not cite, and ordinarity enters there only as a remark. PS.1.6 uses §AL.5.2.1 exactly as the dictionary (the newform, its periods, the range 0 ≤ j ≤ weight − 2). The gloss on the `*Needs:*` line of PS.1.6 (line 404), "(finite Euler corrections and leading terms)", likewise describes only the first two of its three sections.

Write "the complex period and character dictionary for a newform over ℚ" in the contract paragraph, and add the same words to the gloss of line 404.

## C03 — Three summary lists still disagree with the sections' own citations

This is what remains of the previous C03; the contract paragraph and the missing contract entry are repaired.

- The Dependencies of Layer PS.1 (line 465) list §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 and, since this change, §AL.4.2.4. No section of PS.1 cites any of the five: they are used in PS.6.6 only.
- AnalyticNumberTheoryPartI §2.3a is on the `*Needs:*` line of PS.1.1 and now has a contract entry, but it is absent from the Dependencies of Layer PS.1 (line 465) and from the list of suppliers in Scope and ownership (line 2438), which says it lists what "other roadmaps supply … as specified in Exact supplier contracts".
- The Dependencies of Layer PS.7 (line 1311) list §AL.1.4.2. No section of PS.7 cites it; PS.7.2 cites §AL.5.1.2 only.

Remove the five Rankin–Selberg and centre-shift sections from line 465, add AnalyticNumberTheoryPartI §2.3a to lines 465 and 2438, and drop §AL.1.4.2 from line 1311 (or cite it from the section of PS.7 that uses it).

## C04 — The description does not say that this roadmap gains AnalyticNumberTheoryPartI as a supplier

On the base, PS.1.1 took the completed Hecke L-function from "AutomorphicLFunctionsAndLocalFactors AL.1". At this head it takes it from AnalyticNumberTheoryPartI §2.3a, a roadmap this README did not cite before, with a new supplier-contract heading. The description says whole-layer citations are replaced "with the specific results each roadmap uses" and names AnalyticNumberTheoryPartII §5.3g for the Fourier suppliers; it does not say that a Hecke-continuation supplier is added. A sentence such as "Where a roadmap used AL.1 only for the completed Hecke L-function, cite its owner AnalyticNumberTheoryPartI §2.3a directly (PeriodsAndSpecialValues PS.1.1)" would state it.

## Previous findings

- R01 — repaired: line 1161 "§§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 and AL.4.2.4"; line 429 "§§AL.1.3.1, AL.1.3.2 and AL.1.6.1"; line 404 "§§AL.5.1.1, AL.5.1.2 and AL.5.2.1"; lines 465, 1192, 2438, 2536 list them.
- C01 — repaired: line 286 now reads "the pole set of Γ from AutomorphicLFunctionsAndLocalFactors §AL.1.2.4".
- C02 — repaired: "Hecke functional equation" is gone from line 429; the new gloss introduces "conjugation" (C01 of this report).
- C03 — partly repaired: the contract paragraph is rewritten and "### AnalyticNumberTheoryPartI §2.3a" added; the Dependencies of Layers PS.1 and PS.7 and the Scope list are as before (C03 of this report).
- C04 — repaired: the description's merge-order paragraph says "Land this PR before … #4629, which also edit … `PeriodsAndSpecialValues`".
- N01 — repaired: all eight lines now write `§§AL.…`; line 465 has a single "and".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| PS.1.7 epsilon conventions against §§AL.1.3.1, AL.1.6.1 | β = −1 in (3.29); rank one over ℚ, conductor N | ε(s,ω,ψ)ε(1−s,ω⁻¹,ψ₋₁) = ω(−1)·ω⁻¹(−1) = 1; ε(R) = W√N, ε(R)ε(R^∨) = W(ω)W(ω⁻¹)N = ω(−1)N = N | agrees with PS.1.7 and its Check ε² = N | C01 (gloss only) |
| PS.1.3 pole set, now from §AL.1.2.4 | ℚ(0) at m = 0, 1, 2 | poles of Γ_ℝ at s = −r, r even ≥ 0: m = 0 pole; m = 1: Γ_ℝ(1−1) pole; m = 2: Γ_ℝ(2), Γ_ℝ(−1) regular, critical | agrees | none |
| PS.6.6 centre against §AL.4.2.4 | n = 2, 3 | weights 3, 5; 2 − 3/2 = 1/2, 3 − 5/2 = 1/2 | motivic centre n is unitary 1/2 | none |
| PS.1.6 setting against §AL.5.2.1 | README weight k = supplier weight + 2; k = 2, 4 | j = m − 1: k = 2 gives m = 1, j = 0; k = 4 gives m = 1..3, j = 0..2 = 0..(weight − 2) | same critical range; §AL.5.2.1 states no stabilization | C02 (gloss only) |
| PS.1.1 Dedekind comparison against AnalyticNumberTheoryPartI §2.3a | ω = 1; rank d, weight w | Λ_H(1, s) converges absolutely on Re s > 1; d factors with |α| = q^(w/2) dominated by ζ_F(Re s − w/2)^d, convergent on Re s > 1 + w/2 | the contract entry is true and gives the half-plane of PotentialModularityAndCompatibleSystems §1.15 | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0aacbae`.

Citations of other roadmaps in the sections changed since `0aacbae`, each opened at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| PS.1.2 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.4 and AL.1.4.2 | yes | yes: archimedean local theory; Γ_ℝ(s+t+a), Γ_ℂ(s+t+\|κ\|/2) | sign added |
| PS.1.2 | PotentialModularityAndCompatibleSystems §1.15 | yes, on main | yes | untouched; folder unchanged |
| PS.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.4 and AL.1.4.2 | yes | yes: the poles are in §AL.1.2.4, which the sentence now cites | |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.5.1.1, AL.5.1.2 | yes | yes: local ε and γ; E_S and L^S = E_S·L; leading term | sign added |
| PS.1.5 | DirichletPadicLFunctions Layer 0; MotivesAndAlgebraicCycles Layer 1, §6.10, §§2.1–2.8 | yes, on main | yes | untouched; folders unchanged |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1, AL.5.1.2 and AL.5.2.1 | yes | yes: Euler corrections, leading terms, the newform period and character dictionary | gloss omits §AL.5.2.1 (C02) |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3; MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8; ModularCurvesPartII §§14.1–14.4a, 16.1–16.4; AlgebraicModularFormsAndSerreWeights §6.1; WeightsInEtaleCohomology §§5.2, 5.5; ModularForms Layer 8 | yes, on main | yes | untouched; folders unchanged |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes, at this head | yes: period lines and periods; twisted Mellin formula and algebraicity | untouched; that folder unchanged since `0aacbae` |
| PS.1.7 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 and AL.1.6.1 | yes | yes: ε, γ, (3.29), the contragredient identity; γ scales with the additive measure; global ε product | "conjugation" stated nowhere (C01) |
| PS.1.7 | ArithmeticGaloisRepresentations §3.3 | yes, on main | yes | untouched; folder unchanged |
| PS.6.6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 and AL.4.2.4 | yes | yes: local factor, unfolding, continuation (entire for n ≠ m), functional equation; the centre shift | |
| PS.6.6 | SelmerIwasawaCohomology Layer 2 and Layer 4; AutomorphicGaloisRepresentationsPartII AG2.5–AG2.6 | yes, on main | yes | untouched; folders unchanged |
| supplier contracts | AnalyticNumberTheoryPartI §2.3a | yes, on main | yes: absolute convergence of Λ_H on Re s > 1 | new entry; absent from two lists (C03) |

- Supplier sections opened at this head: 14 of AutomorphicLFunctionsAndLocalFactors (AL.1.2.4, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1, AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.4.2.1, AL.4.2.4, AL.5.1.1, AL.5.1.2, AL.5.2.1, and AL.5.2.2 for C02) and AnalyticNumberTheoryPartI §2.3a on main. That supplier's README changed by 16 lines since `0aacbae`; of the cited sections only §AL.5.2.1 changed, by gaining a `*Needs:*` line.
- The 12 other roadmaps cited in untouched text of the changed sections: their folders are unchanged since `0aacbae` (11 are identical to main; ModularSymbolsPadicLFunctions is the pull request's own and §§1.1–1.2 are present).
- Record: 10 layers at the merge base, 10 at the head; no layer, item or id removed or retitled. `Suggested.lean` is identical to the base.
- Fingerprint changes: 28 units of this folder, all recorded and read as editorial. Read against the base: every change is a supplier citation or its gloss; no hypothesis or conclusion changes. In PS.1.1 the completed Hecke L-function moves from the whole layer AL.1 to its owner AnalyticNumberTheoryPartI §2.3a, the same statement. Editorial holds.
- Dependency check: `depcheck: 55 roadmaps, 222 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` run at this head: exit 0, `sorry` the only warning. No one-tactic probe: no Lean statement changed.
- Source locators checked: 0; the change alters no source locator.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged.

Overlap check: read NoncommutativeAndEquivariantIwasawa, BorelRegulators, KatoEulerSystems (the list by results and headings is empty); the change adds no object, so nothing shared arises from it. One other open pull request (#4629) changes this README; the description states the order (this one first).

Source independence: changed passages only: 15 changed lines compared, all of them section citations, their glosses and two contract sentences, with 0 sources (no source wording or locator is touched), none shared; largest share Deligne, about 26 of the README's locators, not recounted; arrangement not compared (no layer added, removed or reordered).

Research link: Deligne's conjecture on critical values (Deligne 1979), the Bloch–Kato and Burns–Flach Tamagawa number conjectures (1990, 2001) and the Beilinson–Bloch–Kato prediction for Rankin–Selberg motives (Liu–Tian–Xiao–Zhang–Zhu 2022), stated as predicates with proved cases; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README's references give them, venues not re-verified here: Deligne, Proc. Sympos. Pure Math. 33 (1979); Burns–Flach, Documenta Math. 6 (2001); Liu–Tian–Xiao–Zhang–Zhu, Invent. Math. 228 (2022).

## Not verifiable

- The seeded sample (“Fixed-fibre projective map”, “Residue coordinates and the small prime”) was not checked against its sources: both targets lie in text the change does not touch or affect.
- Which section of Layer PS.7 was meant to use §AL.1.4.2 (C03): no section cites it, so its use could not be compared.

## Source issues

- none

## For the human reviewers

- none
