# Review of PeriodsAndSpecialValues (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 105 lines the folder changed since `5ec944d`. All of them arrive by the merge of `main`: `main` narrowed this README's citations of AutomorphicLFunctionsAndLocalFactors from whole layers to sections and moved the completed Hecke L-function to AnalyticNumberTheoryPartI §2.3a, and added a progress report. Every newly cited section exists and states what is used, and the pull request's own text (§PS.1.9 and its contracts) merges with it without contradiction. The description now names the three suppliers that §PS.1.9 adds. Accepted: no findings, one small correction on text that is not the pull request's, and one format note carried over, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/PeriodsAndSpecialValues/README.md`, supplier contract "AnalyticNumberTheoryPartI §2.3a" (line 2568): the "Dedekind comparison of PS.1.1" it names is not stated in PS.1.1

An implementer of PS.1.1 cannot tell which of its facts needs the Hecke supplier. The contract reads "Use the absolute convergence of Hecke L-functions for Re(s) > 1 in the Dedekind comparison of PS.1.1", and the *Needs:* paragraph of PS.1.1 (line 248) lists `AnalyticNumberTheoryPartI §2.3a` with no gloss. PS.1.1 itself (lines 214–247) contains neither "Dedekind" nor "Hecke": its only statements about a unit system over a number field are the Check on conductors (F = ℚ(i), f = (1), N = 4) and the Check that the unit motive over ℚ has finite L-function ζ(s), which cites Mathlib. The Dependencies of the layer (line 491) gloss the same citation differently, as "completed Hecke L-functions".

This text is `main`'s, not this pull request's, so it is for a separate pull request. One sentence in PS.1.1 would do, for example an interface bullet "the unit system over a number field F has finite L-function ζ_F on Re s > 1, the case ω = 1 of AnalyticNumberTheoryPartI §2.3a", with the same gloss on the *Needs:* line; or the contract could name the Check it means.

## N01 — Code-font names that the cited supplier does not declare

As in the previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2560), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` contain none of them (searched again at this head: no occurrence), so a reader who searches for them finds nothing. Prose ("the rank-zero family of §1.7") would suit. This pull request edits line 216 only in its citation of AutomorphicGaloisRepresentationsPartII; line 2560 is not its text, and the wording of both could as well go in a separate pull request.

## Previous findings

The previous report (at `5ec944d`) had no findings; its small correction and its format note are accounted for here.

- C01 — repaired: the description's entry now reads "which adds GlobalNumberFields (Layers 9–10), ComplexMultiplicationAndExplicitReciprocity (§4.1) and ShimuraVarieties (§§5.3, 5.5, 5.8, 5.10, 7.0b and 7.0i), all three on `main`, as suppliers".
- N01 — not repaired: the names stand at lines 216 and 2560; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.1.2 Check on Γ_ℂ in both normalizations, against the cited §AL.1.4.2 (`Γ_C = 2(2π)^(−s)Γ(s)`) | s = 1, 2, 3 | Deligne: Γ_C(1) = 2/(2π) = 1/π. Half of it: 1/(2π), 1/(4π²), 2/(8π³) = 1/(4π³): the README's three values | agrees | none |
| PS.1.3 pole set of Γ, cited to §AL.1.2.4 | Γ_ℝ(s) = π^(−s/2)Γ(s/2); Γ_ℂ | Γ(s/2) has poles at s/2 ∈ −ℕ, so s ∈ {0, −2, −4, …}; Γ_ℂ at s ∈ {0, −1, −2, …}: the sets §AL.1.2.4 states | agrees | none |
| PS.1.7 product constraint, cited to §§AL.1.3.1 and AL.1.6.1 | F = ℝ, ω = sgn; the conductor-4 character over ℚ | local: ε·ε = i·i = −1 = sgn(−1). Global: i·(−i) = 1, ε(s) = 4^(1/2−s), ε(s)ε(1−s) = 1 | agrees | none |
| PS.1.5 leading-term correction, cited to §AL.5.1.2 | trivial character modulo p at s = 0 | E(s) = 1 − p^(−s): E(0) = 0, E′(0) = log p; (Eζ)′(0) = log p · ζ(0) = −(log p)/2 ≠ 0, value not recovered by division | agrees | none |
| PS.6.6 "the centre 1/2 and the twist n move together", cited to §AL.4.2.4 | Sym^(n−1)H¹ ⊗ Sym^n H¹ | weights n−1 and n, sum 2n−1; motivic s = n ↦ unitary n − (2n−1)/2 = 1/2 | agrees | none |
| PS.1.1 Check N = 4 for the unit system over ℚ(i), against AnalyticNumberTheoryPartI §2.3a | ω = 1, K = ℚ(i) | A = \|D_K\|·N𝔣 = 4·1 = 4; over ℚ, A = 1 | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.1 | AnalyticNumberTheoryPartI §2.3a | yes, "Hecke continuation and functional equation" | yes: absolute convergence on Re s > 1 and the ideal-series form | where it is used: C01 |
| PS.1.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, "Transport of supplied local parameter comparisons" | yes: comparison only from supplied compatibility | |
| PS.1.2 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.4 and AL.1.4.2 | yes, both | yes: Γ-factors of the archimedean theory and the canonical factors | |
| PS.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.4 and AL.1.4.2 | yes | yes: the pole sets over ℝ and ℂ | |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.5.1.1 and AL.5.1.2 | yes, three headings | yes: ε and γ; finite Euler corrections; the leading term | |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1, AL.5.1.2 and AL.5.2.1 | yes | yes; §AL.5.2.1 is a newform over ℚ with a complex embedding, as PS.1.6 says | |
| PS.1.7 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 and AL.1.6.1 | yes | yes: (3.29) for the character, measure scaling of γ, ε(s)ε(1−s) = ω(−1), the global product | |
| PS.4.3 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1 and AL.5.1.2 | yes | yes | |
| PS.6.6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 and AL.4.2.4 | yes, five headings | yes: local factor, unfolding, pole criterion, functional equation, motivic centre | number fields, unitary cuspidal inputs |
| PS.7.2 | AutomorphicLFunctionsAndLocalFactors §AL.5.1.2 | yes | yes | |
| PS.1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes, "Minimal lifts and their compatible families" | yes: the raw compatible-system carrier with its realization fields, and restriction, sum, tensor, dual and twist, are a target of that section | untouched by this change |
| PS.1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, "Arbitrary-rank compatible data and operations" | yes: the heading is the one the README quotes | the pull request narrowed AG2.P to this section |
| PS.1.1 | PotentialModularityAndCompatibleSystems §§1.6, 1.7, 1.15 | yes: "Regularity, purity, strictness and automorphy", "Linear-algebra operations on families", "L-functions and archimedean factors" | yes for strictness, operations and L-functions; the code-font names attributed to them are not there | N01 |
| PS.1.1 | ArithmeticGaloisRepresentations §§2.4, 2.5, 2.6, 3.3 | yes: "Arithmetic Weil–Deligne adapter", "Local factors", "Monodromy filtration and purity", "Weil–Deligne and global conductors" | yes, one heading per gloss | |
| PS.1.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes, "Integral blocks, Whittaker projectives and families" | yes: its unit "WD Frobenius semisimplification" | |
| PS.1.2 | PotentialModularityAndCompatibleSystems §1.15 | yes, "L-functions and archimedean factors" | yes: completion and Gamma factors are its subject | |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes, "complex special values, common algebraic data and the Iwasawa logarithm" | yes: §0.4 "Generalized Bernoulli comparison and conductors" | |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10, §§2.1–2.8 | yes: "pure motives, twists, and duality"; "Artin and pure Tate acceptance cases"; eight headings 2.1 to 2.8 | yes: projectors (Layer 1), Artin motives, realizations and normalized comparisons | |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1, 1.2 | yes: "Period lines and integral periods", "The twisted Mellin formula and algebraicity of critical values" | yes | |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8 | yes, as above | yes: projectors and realizations | |
| PS.1.6 | ModularCurvesPartII §§14.1, 14.2, 14.3, 14.4, 14.4a, 16.1, 16.2, 16.3, 16.4 | yes, nine headings | yes: parabolic cohomology of weight coefficient systems; "The modular abelian variety A_f" with its Tate module and differentials | |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, "The classical rank-two cohomological summand" | yes by its subject; the de Rham comparison and projector were not read line by line in this round | |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes: "Classical Kuga–Sato and Hilbert projector comparisons", "The classical compactification" | yes: W_r for r = k − 2 and the Scholl projector, in both | |
| PS.1.6 | ModularForms Layer 8 | yes, "weight-one arithmetic and Galois stability" | yes, through that README's table of earlier labels: the modular symbols of the former Layer 8 are Tau Ceti's period map, weight one in §§8.0–8.1 | the citation carries no gloss |
| PS.1.7 | ArithmeticGaloisRepresentations §3.3 | yes, "Weil–Deligne and global conductors" | yes: conductor exponents | |
| PS.4.3 | SelmerIwasawaCohomology Layer 2, §4.9 | yes: "Selmer structures and complexes"; "The Bloch–Kato local condition on T and W" | yes | |
| PS.4.3 | EllipticCurves Layer 4 | yes, "elliptic curves over local fields — reduction, Tate's algorithm, the Tate curve" | yes: c_p = n for split I_n and gcd(2, n) for nonsplit, the values PS.4.3's Check uses | that folder is changed by this pull request; the layer stands at this head |
| PS.6.6 | SelmerIwasawaCohomology Layer 2, Layer 4 | yes: "Selmer structures and complexes", "Finite conditions and arithmetic applications" | yes: the finite-condition Selmer group | whole layers cited |
| PS.6.6 | AutomorphicGaloisRepresentationsPartII AG2.5, AG2.6 | yes: "Local comparison, monodromy and purity", "Coefficient-prime comparison and compatible systems" | yes: the Galois systems and the strong coefficient field | whole layers cited, without a sign |

- What changed: `git log` of the folder since `5ec944d` shows two commits of `main` (a citation-tightening change and a progress report) and the merge; the folder's difference from `main` is the same 57 lines as before (50 insertions, 7 deletions; headings 0 removed, 5 added; `Suggested.lean` unchanged), so no line of the 105 is the pull request's.
- Cross-roadmap citations resolved: 29 rows above. The first 10 are the citations the change touches: 15 distinct sections opened and read in AutomorphicLFunctionsAndLocalFactors and AnalyticNumberTheoryPartI, 0 missing; neither supplier is changed by this pull request. The other 19 are the remaining supplier citations of the same sections, whose text the change leaves as it was: each heading was found at this head and its subject set beside the use, 0 missing. Read with the content repository's own reader of *Needs:* lines, the nine sections give 2, 2, 2, 3, 3, 3, 2, 5 and 1 edges to these two suppliers, the number each line lists: none is dropped.
- Merged lines that carry both texts (the Dependencies of Layer PS.1, line 491, and the scope list, line 2464) hold `main`'s section list and the pull request's §PS.1.9 citations together; the union of the sections' needs equals the lists of line 491 and of the contract heading at line 2562.
- Pull request text against the head: title and prose read whole at the live head, which is this head. The entry on this roadmap holds and now carries the supplier clause. Counted again: 91 READMEs and 15 `Suggested.lean` files changed, 48 entries marked strengthened in the record. Nothing the merge brought needs stating, since it is `main`'s.
- Source locators checked against the text: 0 new (no passage with a locator changed). Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): both in Layer PS.8, outside the changed passages; they stand as checked in the earlier full review. Library declarations opened: 0 new.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, all `declaration uses sorry`.
- Automatic checks: the worker's run passed every check at this head; one note about the bare `import Mathlib`, form only. Dependency check: `depcheck: 169 roadmaps, 1204 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: one other open pull request changes this folder (the one specifying braid-computation suppliers); the heads merge cleanly. No cited id is dropped by an open pull request; this pull request drops no id of this roadmap. The two ids that this pull request and another both add lie in other folders (AdicSpacesPartII, ReductiveGroups) and the description names both.
- Filed text: none found.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared.

Source independence: changed passages only; the changed passages are citations of supplier sections and one supplier-contract paragraph, none worded from a source, so 0 passages compared with 0 sources; largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

Scope: mainstream mathematics — Deligne (Proc. Sympos. Pure Math. 33, 1979), Bloch–Kato (Grothendieck Festschrift I, 1990), Burns–Flach (Documenta Math. 6, 2001), Deligne–Goncharov (Ann. Sci. ÉNS 38, 2005), Brown (2011 preprint read), Nikulin (Izv. 43, 1979); Burns–Flach and Nikulin venues read on their first pages, the others from the README.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record, and the description's totals of 2470 sections, 86 roadmaps and 2422 editorial: the worker's fingerprint report could not be made, so they were not checked.
- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section cites Kufner, which was read in an earlier review.

## Source issues

- none

## For the human reviewers

- none
