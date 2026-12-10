# Review of KTheoryLowDegrees (pull request #5313 at cf484cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `8671a3a`. It covers the new §1.9, the sentence added to *Downstream consumers* and the line added under *From the pinned Mathlib and Tau Ceti libraries*. The mathematics of §1.9 is correct: the statement, the route (a)–(c), the injectivity and surjectivity arguments and all seven Checks were recomputed, and every library name it cites exists at the pins with the stated generality. One finding blocks: NoncommutativeAndEquivariantIwasawa §2.1 on `main` already states and claims as its own the same comparison `K₀(R) ≅ K₀(R/I)` for `I`-adically complete rings, on the same `K₀`, so §1.9 creates a second owner. There is also one small correction (the description lists a DerivedModuleAlgebra unit that this head does not contain) and one format note. Nothing is left for a human to decide.

## R01 (P2) — §1.9 states a theorem that NoncommutativeAndEquivariantIwasawa §2.1 on main already states and owns, so the complete-ideal K₀ comparison now has two owners

With two owners, an implementer can prove the same theorem twice under two names. A consumer cannot tell which section to cite, and the two statements can drift apart. NoncommutativeAndEquivariantIwasawa §2.1 on `main` (its README, lines 959–979) states "If `I` is a two-sided ideal of `R` and `R` is `I`-adically complete and separated and `I⊆Jac(R)`, then `K₀(R) → K₀(R/I)` is an isomorphism", for a general ring `R`. Its route lifts idempotents and stable isomorphisms. Its step 3 says "this subsection owns it". The extra hypothesis `I⊆Jac(R)` follows from completeness, as step (a) of §1.9 itself shows, so the two statements have the same content. They are also about the same group. That roadmap's supplier contract (its README, line 4440) takes AlgebraicKTheory A0's native finite-projective `K₀` and transports it to left modules by its §F.0. That is this README's `RingK0`, as the Conventions define it. So the description's phrase "the `K₀` of its own conventions" does not separate the two objects. The open revision of that roadmap does not change this: at the head of the pull request that edits it, §2.1 is unchanged and still claims ownership. The merge order puts NoncommutativeAndEquivariantIwasawa (line 32 of the order) before KTheoryLowDegrees (line 96). The description says that §2.1 "should cite §1.9 in a later change". Until that change exists, `main` would carry both owners.

There are two possible repairs; which one to take is the author's choice. (a) Following the merge order, which makes NoncommutativeAndEquivariantIwasawa the owner, remove §1.9 together with its sentence in *Downstream consumers* (line 1827) and its line under *From the pinned Mathlib and Tau Ceti libraries* (line 1866). GeneralAlgebraicKTheoryPartII §4.35 (line 366 of the order) can then close `gap:nilpotent-kzero` by citing NoncommutativeAndEquivariantIwasawa §2.1. A nilpotent ideal satisfies all of §2.1's hypotheses. (b) If the foundational roadmap is to own the lemma, include the change the description defers. That change has NoncommutativeAndEquivariantIwasawa §2.1 cite KTheoryLowDegrees §1.9 for the general comparison, keep only its Iwasawa-algebra specializations, and drop its ownership sentence. NoncommutativeAndEquivariantIwasawa must then come after KTheoryLowDegrees in the merge order. Make that change in this pull request, or in the pull request that edits that roadmap, merged before this one.

## C01 — The description lists a DerivedModuleAlgebra unit that this head does not contain

The description says "8 new units in 6 supplier roadmaps" and "README files only (9)". Its table has a DerivedModuleAlgebra row for §0.26, and two notes for review describe §0.26. At this head the pull request changes eight README files, and DerivedModuleAlgebra is not one of them. Neither this head nor `main` has a §0.26 in that README. CohomologyOfGroups still carries `gap:homological-low-degree` against DerivedModuleAlgebra (its README, line 1650). A reader of the description would expect a unit that is not there. Drop the DerivedModuleAlgebra row and its two notes, and say "7 new units in 5 supplier roadmaps" and "README files only (8)". Move the CohomologyOfGroups gap that §0.26 was to close into the table of declarations that are not closed. Also replace "5 gap declarations become ordinary citations" by 4. Between the merge base and this head, exactly four tokens disappear: `flat-kunneth` and `least-r-period` from CohomologyOfGroups, `perfect-homotopy-invariance` from RefinedTraceMethodsPartII, and `real-chern-bockstein-compatibility` from SymplecticReidemeisterTorsionModSquares.

## N01 — The line added under the library contracts omits two Mathlib names that §1.9 uses

Line 1866 introduces its list as the library declarations §1.9 names. §1.9 also names Mathlib's `IsAdicComplete` and `IsAdicComplete.le_jacobson`, which the list leaves out. Both are stated only for commutative rings, so the line's last sentence ("All are stated for arbitrary, not necessarily commutative, rings") could not simply cover them. You could add them as the commutative comparisons, in `Mathlib.RingTheory.AdicCompletion.Basic`.

## Previous findings

The previous review of this folder accepted it with no findings; nothing to re-check.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.9: complete and separated ⇒ `q^*` iso | `ℤ_p`, `(p)`; `R=0`; `I=0` | `ℤ→ℤ`, `1↦1`; `0→0`; `R/0≅R`, identity | holds | none |
| same, hypothesis "complete" needed | `R=ℤ` localized at integers prime to 6, `I=6R=Jac R` | separated (Krull); `R/I≅𝔽₂×𝔽₃`; `ℤ→ℤ²`, `n↦(n,n)`; idempotent `3∈ℤ/6` has no lift in a domain | Check 5 true | none |
| same, hypothesis "separated" needed | `R=F×F`, `I=F×0` | `Iᵏ=I`; `R→R/I` onto, kernel `I≠0`; `(a,b)↦b`, kernel `ℤ(1,0)`; `Jac=0` | Check 6 true | none |
| same, `I=R` | `R≠0`; `R=0` | `⋂Iᵏ=R≠0`, not separated; `R=0`: both `K₀=0` | Check 1 true | none |
| nilpotent case | `k[ε]/ε²`; `ℤ/4→𝔽₂`; `T₂(k)`, `J` | `(1−aε)(1+aε)=1`, `ℤ→ℤ`, `1↦1`; `J²=0`, `TE₁₁` dim 1 ↦ `(1,0)`, `TE₂₂` dim 2 ↦ `(0,1)`, `[T]↦(1,1)` | Checks 2, 4 true | none |
| idempotent lifting bullet | `ℤ/4`, `a=[[1,1],[2,0]]` | `a²=[[3,1],[2,2]]`, `a−a²=2·1`, `a⁴=a²`; `3a²−2a³=[[3,1],[2,2]]=1−(1−a²)²`; mod 2 `[[1,1],[0,0]]`; rows `(3,1)`, `(2,2)=2(3,1)` | Check 3 true | none |
| "1−(1−a²)² is idempotent when (a−a²)²=0" | polynomial identity | `(a−a²)²=0 ⇒ a⁴=2a³−a²`, so `2a²−a⁴=3a²−2a³`, the standard lift | true in general | none |
| route (a), tower `R/Iᵏ⁺¹`, `k≥0` stage `R/I` | kernel `Iᵏ/Iᵏ⁺¹`, `k≥1` | `2k≥k+1` so square zero; first stage is `R/I`, not `R/I⁰=0` (Tau Ceti's warning case avoided) | hypotheses of `ker_le_jacobson_of_isNilpotent_ker` met | none |
| route (c) and injectivity | `P=R`; `P⊕Rʲ` | kernel of `R→R/I` is `I=I·R`; `[P̄]=m[R/I] ⇒ P̄⊕(R/I)ʲ≅(R/I)^(m+j) ⇒ P⊕Rʲ≅R^(m+j)` | sound | none |
| right-projective form at `Rᵒᵖ` | `(Iᵒᵖ)ᵏ` | reversed products of `k` elements of `I` span `Iᵏ`; `Rᵒᵖ/Iᵒᵖ=(R/I)ᵒᵖ` | true | none |
| line 1866, generality of named declarations | the five names, at the pins | all take `[Ring _]` (not `CommRing`); pins 9a422c5, f98bd9c match the manifest | true; omits two names (N01) | N01 |
| line 1827, consumer sentence | GeneralAlgebraicKTheoryPartII §4.35 on main | its route compares `K₀` by lifting idempotents modulo nilpotent ideals; `gap:nilpotent-kzero` asks for exactly the nilpotent case; order 366 > 96 | true | none (falls with R01(a)) |
| R01: NoncommutativeAndEquivariantIwasawa §2.1 vs §1.9 | hypotheses; carrier | §2.1: complete, separated, `I⊆Jac`; §1.9: complete, separated, and (a) derives `I⊆Jac`; both AlgebraicKTheory A0's `K₀` on left modules | same theorem, two owners | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.9 | §1.1 (own), row presentations | yes, README lines 41–55 | yes: `P(e)` as row image, complement `1−e` | |
| §1.9 | §1.2 (own), normal form and stable equality | yes, lines 72–81 | yes: `[P]−n[R]`, `[P]=[Q] ⇔ P⊕Rⁿ≃Q⊕Rⁿ` | |
| §1.9 | §1.3 (own), scalar extension | yes, lines 89–103 | yes: AlgebraicKTheory A0 scalar extension on classes | |
| line 1827 | GeneralAlgebraicKTheoryPartII §4.35 (consumer) | yes, its README lines 1136–1151 on main | uses `K₀` nil-invariance as the degree-zero case | consumer, not supplier |

- Changed passages read in full: §1.9 (lines 144–175), line 1827 (grown by one sentence), line 1866. No layer, heading or item of the README at `8671a3a` is removed or retitled; `Suggested.lean` is unchanged. The seeded sample (1.4, 2.1, 3.4, 4.2, 5.5, 8.2, 8.4, 10.5–10.7, 11.4–11.5, 13.5, 14.2, 14.6) lies outside the changed text, and the change affects none of these sections. The README flags no locator as unverified.
- Source locators: §1.9 cites none. Its statement was confirmed in weibel-kbook, Lemma II.2.2, p. 70 (line 3953) and Exercise I.2.2, p. 15 (lines 985–1000).
- Library declarations opened at the pins: Tau Ceti `RingTheory/TowerLimit.lean` (`IsRingTowerLimit`, `isUnit_iff_isUnit_π_of_isNilpotent_ker`, `ker_le_jacobson_of_isNilpotent_ker`), `LinearAlgebra/Submodule/CompleteFiltration.lean` (`IsCompleteFiltration`), `Algebra/Module/Projective/Reduction/Lift.lean` (`nonempty_linearEquiv_of_reduction`, `[Ring A] [Ring B]`, `ker π ≤ Ring.jacobson A`), `Algebra/Category/ModuleCat/FiniteProjective/KZero/Idempotent.lean` (`extendScalarsOfIdempotentIso`, column ranges, `[Ring R] [Ring S]`). Mathlib `RingTheory/Idempotents.lean` (`exists_isIdempotentElem_eq_of_ker_isNilpotent`, in its `Ring` section) and `RingTheory/AdicCompletion/Basic.lean` (`IsAdicComplete`, `IsAdicComplete.le_jacobson`, `CommRing`). Tau Ceti also has `IsAdicComplete.exists_isIdempotentElem_eq` (`RingTheory/AdicCompletion/Idempotent.lean`), but only for ideals extended from a commutative base, so it does not supply §1.9's statement.
- Cross-roadmap objects resolved on main: NoncommutativeAndEquivariantIwasawa §2.1 and its supplier contract (lines 959–979, 4440), also read at the head of its open revision; GeneralAlgebraicKTheoryPartII §4.35 and its contract (lines 1136–1151, 2466–2468); CohomologyOfGroups line 1650 at this head; DerivedModuleAlgebra on main and at this head (no §0.26). A search of the READMEs on main for `K₀` nil-invariance, lifting idempotents and complete ideals finds only NoncommutativeAndEquivariantIwasawa §2.1 and the consumer.
- Automatic checks: all passed at this head. The only note, a bare `import Mathlib`, is not a remark. `lake env lean` on `Suggested.lean` exits 0 with 13 warnings, all `sorry`. The change adds no Lean declaration and no headline theorem. §1.9 is not a headline, and `Suggested.lean` states headlines only.

Dependency-check output:

```text
depcheck: 28 roadmaps, 130 edges, 0 problem(s)
```

Overlap check: I read SchemeKTheoryOperations (on main and at the open heads the vocabulary list names), AlgebraicKTheory and GeneralAlgebraicKTheory as far as the change touches them, and, by object, NoncommutativeAndEquivariantIwasawa and GeneralAlgebraicKTheoryPartII. The complete-ideal `K₀` comparison is shared with NoncommutativeAndEquivariantIwasawa §2.1; by the merge order its owner is NoncommutativeAndEquivariantIwasawa (R01). Nothing else is shared. The overlap tool lists no dropped id, no id of this addition that another pull request also adds, and no second copy. Eight other open pull requests change this folder and merge cleanly with this one.

Source independence: changed passages only; 8 passages compared (the definition and statement, the nilpotent paragraph, route steps (a), (b) and (c), the injectivity and surjectivity paragraph, the three bullets, the Checks) with 1 source (weibel-kbook Lemma II.2.2 and Exercise I.2.2, lines 3946–3956 and 985–1000) and with the wording of NoncommutativeAndEquivariantIwasawa §2.1; nothing shared beyond forced formulas (the `3a²−2a³` lift appears only as a computed value). §1.9 carries no locator, so no source holds a share of the changed locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the complete-ideal `K₀` comparison is the input of Coates–Fukaya–Kato–Sujatha–Venjakob (2005, Lemma 4.1) for `K₀` of Iwasawa algebras, as cited at NoncommutativeAndEquivariantIwasawa §2.1. The roadmap itself carries Bass–Milnor–Serre (1967) and Serre (1970) on `SK₁` and congruence kernels (README summary and references).

## Not verifiable

- CFKSV Lemma 4.1, the source of NoncommutativeAndEquivariantIwasawa §2.1, was not opened. R01 rests on the two roadmap texts, not on that source.

## Source issues

- none

## For the human reviewers

- none
