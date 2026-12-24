# Review of PeriodsAndSpecialValues (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 97 lines changed since `70f8b4d`. All of them come from the merge of main: the uniqueness statement for primitive embeddings in PS.8.4 with its new supplier, the new section PS.9.24 on mixed Tate motives over a number field, a reference entry, the progress and status files and the `core = true` line. The pull request's own text in this folder, PS.1.9 and the citations around it, is as the previous review read it, and the merged text is consistent with it. The verdict is accepted: no findings, no small corrections and two format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — "the motives h¹ of abelian varieties with complex multiplication and of finite étale F-schemes"

Unchanged from the previous review: in the first paragraph of PS.1.9 (line 458) the phrase reads as h¹ of a finite étale scheme, which is zero; the Artin motives h⁰ are meant, as the route ("an Artin motive twisted by a Tate motive") and the Check on ℚ(i) show. "the motives h¹ of abelian varieties with complex multiplication and h⁰ of finite étale F-schemes" would say it.

## N02 — Code-font names that the cited supplier does not declare

As in the previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2560), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` do not contain them (searched again at this head). Prose ("the rank-zero family of §1.7") would suit. This pull request edits line 216 only in its citation of AutomorphicGaloisRepresentationsPartII; line 2560 is not its text, and the wording of both could as well go in a separate pull request.

## Previous findings

The previous report (at `70f8b4d`) had no findings and no small corrections; its two format notes are accounted for here.

- N01 — not repaired: the phrase stands at line 458; written again above as N01.
- N02 — not repaired: the names stand at lines 216 and 2560; written again above as N02.

## Verified sound

The diff changes no statement of the pull request's own; the rows are for the statements the merge of main brought in.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.8.4 uniqueness of primitive embeddings, against Nikulin Theorem 1.14.4 | S = ⟨2⟩ in U ⊕ U; S = ⟨2⟩ in U; the README's own counterexample U ⊕ U ⊕ ⟨−6⟩ | U ⊕ U: (2,2) against (1,0), 3 ≥ l(A_S) + 2 = 3, complement of signature (1,2) indefinite: unique. U: l₊ = s₊, excluded. Third: ambient not unimodular, excluded | README's hypothesis implies Nikulin's conditions 1)–3) (l(A_S) ≥ l(A_(S_p)) for every p) | none |
| PS.8.4 "Theorem 1.14.2 … treats rank K = 2 directly" | rank K = 2 with rank K ≥ l(A_K) + 2 | l(A_K) = 0, K even unimodular indefinite of rank 2, so K = U; Nikulin treats U and U(2) | agree | none |
| OrthogonalTamagawaAndLatticeMass §0.3 with S = {∞}, "meets its hypothesis for an indefinite space" | rank 3; rank 4 with square and non-square discriminant; rank ≥ 5 | rank 3, ≥ 5: Spin absolutely almost simple, real points noncompact. Rank 4, square disc: signature (2,2), both factors SL₂(ℝ). Non-square: one ℚ-simple factor, real points SL₂(ℂ) or SL₂(ℝ)² | every factor noncompact at ∞ | none |
| PS.9.24 Beilinson–Soulé vanishing from PS.3.0 | (i, n) with i ≤ 0: n < 0; n = 0, i < 0; n > 0 with 2n − i even; odd | n < 0: 0. n = 0: weight-0 part of K_(−i), 0 for −i ≥ 1. Even degree ≥ 2: 0. Odd degree 2k − 1: weight k ≥ n + 1 ≠ n, so 0 | vanishing holds; (0,0) gives ℚ | none |
| PS.9.24 Ext¹ and Ext² | n = 1; n ≥ 2; b − a = 1 | Ext¹(ℚ(0), ℚ(1)) = F^× ⊗ ℚ (K₁ of weight one); Ext¹(ℚ(0), ℚ(n)) = K_(2n−1) ⊗ ℚ. Ext²: K₀ ⊗ ℚ has weight 0 ≠ 1, so 0; K_(2n−2) ⊗ ℚ = 0 for n ≥ 2 | agree | none |
| PS.9.24 Checks on ranks | F = ℚ, ℚ(i), real quadratic | ℚ: 1 for odd n ≥ 3, 0 for even n. ℚ(i): r₂ = 1 for even n, r₁ + r₂ = 1 for odd n. Real quadratic: 2 for odd n ≥ 3, 0 for even n | agree with the three Checks | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.8.4 | IntegralLattices Layer 5 milestone 5G | yes, "5G. Primitive embeddings into an even unimodular lattice" | yes: existence (Theorems 1.12.2, 1.12.4); that roadmap says uniqueness is its Part II's | main's text |
| PS.8.4 | IntegralLattices Layer 6 milestone 6A | yes, "6A. Indefinite classification" | yes | main's text |
| PS.8.4 | OrthogonalTamagawaAndLatticeMass §0.3 | yes, "Approximation and Eichler applications" | yes: rational Spin density and the closure of its image as the spinor kernel, for rank ≥ 3 and noncompact factors at S | main's text |
| PS.8.4 | K3Surfaces Layer 2, K3SurfacesAndSymplecticBoundedness §3.1 | yes | yes, as in the earlier reviews | item unchanged |
| PS.9.24 | MotivesAndAlgebraicCycles §3.6 | yes, "Tannakian terminology" | yes | main's text |
| PS.9.24 | MotivesAndAlgebraicCycles §4.19 | yes, "Stable duality and Tate motives" | yes: DTM(k, R) as the thick tensor subcategory generated by the R(n) | main's text |
| PS.9.24 | MotivesAndAlgebraicCycles §§6.1–6.3 | yes, three headings | yes: neutral reconstruction, the group, generation | main's text |
| PS.9.24 | ArithmeticKTheory §3.4 | yes, "Ranks, finite even groups and infinite field groups" | yes | main's text |
| PS.9.24 | BorelRegulators §6.3 | yes, "The rational Adams weight" | yes: ψ^a acts by a^n on K_(2n−1)(F) ⊗ ℚ, n ≥ 2 | main's text |

- Source locators checked against the text: 3, all in Nikulin (Proposition 1.14.1 on printed p. 134, Theorem 1.14.2 on pp. 134–135, Theorem 1.14.4 on p. 135; Nikulin lines 1037, 1056, 1092); all agree.
- Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): both in PS.8.13 and after (lines 1781 and 1794), outside the changed passages; they stand as checked in the earlier full review.
- Record check: against main the folder differs in the README only (50 insertions, 7 deletions; 0 headings removed, 5 added), as at the previous head; `Suggested.lean`, `metadata.toml` (with `core = true`) and the progress and status files are main's.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, all `declaration uses sorry`; the file did not change.
- Automatic checks: the worker's run passed every check on this head; one note about the bare `import Mathlib`, form only.
- Dependency check: `depcheck: 116 roadmaps, 554 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text: its paragraph on PS.1.9 describes the section as this head has it; the description names the other open pull request that changes this folder and says whichever merges second is rebased, so the conflict in this README has a stated order.
- Filed text: none found.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed passages. Mixed Tate motives over a number field (PS.9.24) rest on MotivesAndAlgebraicCycles §4.19, which says it claims no mixed Tate heart, so PS.9.24 is the single owner.

Source independence: changed passages only; 3 passages (the uniqueness statement of PS.8.4 and its two inputs) compared with 1 source, Nikulin, none shared: the README states a sufficient special case in its own notation; largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

Scope: mainstream mathematics — Deligne (Proc. Sympos. Pure Math. 33, 1979), Bloch–Kato (Grothendieck Festschrift I, 1990), Burns–Flach (Documenta Math. 6, 2001), Deligne–Goncharov (Ann. Sci. ÉNS 38, 2005), Brown (2011 preprint read), Nikulin (Izv. 43, 1979); Burns–Flach and Nikulin venues read on their first pages, the others from the README.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked.
- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section cites Kufner, which was read in an earlier review.
- Reference [13] of Nikulin, on which the proof of Theorem 1.14.2 rests for rank at least three: not in the sources read; the README's sentence that the proof uses strong approximation for the spin group was not checked against it.

## Source issues

- none

## For the human reviewers

- none
