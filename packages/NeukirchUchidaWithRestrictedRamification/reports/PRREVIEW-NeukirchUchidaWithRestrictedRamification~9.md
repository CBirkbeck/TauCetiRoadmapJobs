# Review of NeukirchUchidaWithRestrictedRamification (pull request #10920 at dd8969e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `21b310e`. Accepted after checking the application of Neumann’s theorem over general `F`, the distinction from the stable-set theorem, and Ivanov’s hypotheses at 2 and in the restriction argument. Both earlier corrections are resolved. Three small corrections concern untouched text for a separate pull request, with no format notes or questions beyond final human approval.

## C01 — Untouched text: README.md §7.1, lines 807–808, needs the five-term sequence for a general quotient

The procyclic comparison in IntegralIwasawaTheory §2.4a, lines 391–409, requires quotient `ℤ_l`. Here the quotient is `H' = Gal(F/K_∞)`. For `K = ℚ(ζ₅)`, `l = 3` and the cyclotomic tower, the maximal multiple extension inside `F` has rank `3 + δ₃(K)` by IntegralIwasawaTheory §2.7a. Removing one direction leaves a quotient of `H'` of rank at least two.

Cite the Pontryagin dual of ProfiniteCohomology §5.5, lines 1255–1280, with trivial coefficients `ℚ_l/ℤ_l`, and include it in the needs of §7.1. Keep §2.4a for the compact comparison and for line 811, where the quotient really is `Γ`.

## C02 — Untouched text: Suggested.lean, lines 43–44, overlooks the cyclotomic extension at the pin

The docstring lists the cyclotomic tower as missing. In `TauCeti/NumberTheory/Cyclotomic/ZpExtension.lean`, line 92 defines `TauCeti.cyclotomicZpExtension` and line 284 proves `TauCeti.nonempty_zpExtension_cyclotomicZpExtension` for a number field in an ambient field containing all the required roots of unity. Name that construction with the algebraic closure as ambient field and describe the remaining Frobenius requirement separately.

## C03 — Untouched text: Suggested.lean, lines 44–45, can state the density form of Theorem B

The acceptance test omits §9.5 on account of the common Galois closures. The join of two `normalClosure` fields in `AlgebraicClosure ℚ` gives their compositum (`Mathlib/FieldTheory/Normal/Closure.lean`, line 48). The density bounds in `TauCeti/NumberTheory/NumberField/DirichletDensityBounds.lean`, lines 74 and 83, give the exact strict inequality. Any lower bound `b` is at most the lower density, and conversely one can take `b` equal to that density.

Include this form in a follow-up and update the docstring. With the existing imports and variables at lines 125–126, this signature elaborated.

```lean
open IntermediateField NumberField.Set
theorem densityForm
    (h : ∃ b : ℝ, IsLowerDirichletDensityBound S₂ b ∧
      ¬ IsUpperDirichletDensityBound S₁
        (2 - 1 / (Module.finrank ℚ ↥(normalClosure ℚ K₁ (AlgebraicClosure ℚ) ⊔
          normalClosure ℚ K₂ (AlgebraicClosure ℚ)) : ℝ) - b))
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) := by sorry
```

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| §0.2 and Provenance, Ivanov Def. 2.1 | `p = 2, u = −1` | Abelianization `C₂ × ℤ₂` gives rank 2 and `q = 2`. Action image has order 2, kernel `2ℤ₂`. | Ivanov admits it, Shimizu Def. 2.2 excludes it | none |
| §0.2, Lemma 2.2(i)–(ii) | `⟨a,b²⟩` | Index 2, action `(−1)² = 1`, hence abelian rank 2. The alternatives require rank 1 or noncommutativity. | both fail for inversion | none |
| Provenance, Lemma 2.2(iii) | `⟨a⟩, ⟨b²⟩` | Normal lines intersect in 1. Their product has rank 2, exceeding the procyclic bound 1. | no unique maximal line | none |
| Provenance, faithful action at 2 | `u = 3,5` | Torsion orders 2, 4. Squaring gives 9, 25, both of infinite order. On the index-two subgroup the normal line remains `⟨a⟩`. | faithfulness survives restriction | none |
| §0.2(ii),(vi) | `p = 3, u = 4, N = ⟨x³,y⟩` | Index 3, `v₃(4−1)=1` on both groups, normal line `⟨x³⟩ = N ∩ ⟨x⟩`. | open | none |
| §§0.3–0.4 | `ℚ₂, p=3` and `ℚ₃(μ₃)` | `⟨2⟩ = −2`, `3^{v₃(4−1)} = 3`, rank 2 away from 3. At 3 local maximal pro-3 rank is `2+2=4`. | distinct cases | none |
| §0.5 | `ℚ₂, l=3`, maximal unramified vs full | Unramified pro-3 rank 1, no tame inertia. Over `ℚ₂(μ₃)` full pro-3 rank 2, Frobenius acts by 4. | false/false and true/true | none |
| §§1.1, 8.2 | all primes of ℚ, places above 2 and 3 | Distinct absolute decomposition groups intersect in 1, index infinite on both sides. Each normalizer fixes its own place. | separated | none |
| §1.2 | `H=D₇` over ℚ, all primes, `p=3` | `μ₃ ⊂ ℚ₇` gives local `H²=𝔽₃`. Its own coordinate sends 1 to 1, distinct places have trivial intersection. | zero kernel | none |
| §1.5 | identity, all primes, auxiliary 3 and 5 | Above 3 the 5-test applies, above 5 the 3-test applies. Both stabilizers map to themselves. | both covered | none |
| §2.5 | identity on ℚ, split primes for ℚ(i) | Both prime sums coincide termwise, both densities 1/2, compositum multiplier 1. | equal | none |
| §3.1 | ℚ, `l=3, S={3}` | `r₂+1+δ=0+1+0=1`, cyclotomic quotient rank 1. | equal | none |
| §3.2 | ℚ to ℚ(√2), `l=3` | Unit ranks 0, 1 and localization ranks 0, 1 yield defects 0, 0. | nondecreasing | none |
| §4.2 | ℚ and ℚ(√2), `l=3` | Both multiple towers become the same cyclotomic tower over ℚ(√2). Degrees 1 and 2, complex places 0 and 0. | hypothesis excludes pair | none |
| §§5.1–5.2, A | `M=K=ℚ`, identity, all or no primes | Missing split density 0 or 1. All primes give the absolute group and identical fields of degree 1. | empty set excluded | none |
| §6.1, Provenance | ℚ at 2, `S={2,3}` or `{2}` | One auxiliary prime gives local kernel 1. Singleton gives zero auxiliary primes. | Cor. 2.6 applies in first case | none |
| §7.1, §7.8 use | ℚ cyclotomic, `l=3, S={3,7}` | `v₃(7−1)=1`, decomposition index 1, inertia rank 1. Replacing 7 by 2 gives zero local module. | agrees with local terms | none |
| §7.1, five-term sequence | ℚ(ζ₅), `l=3` | `r₂=2`, quotient rank at least `3−1=2` versus required 1. | citation too narrow | C01 |
| §7.4 | `K=ℚ(μ₃), S=S₃` | Empty product gives `J=0`. Both 1 and `w` belong to `A_J`, with values 1 and 7 at Frobenius over 7. | nonempty difference needed | none |
| §§7.5–7.6 | ℚ cyclotomic, `l=3, S={3,7}` | Deleting 7 leaves rank 0 against ambient rank 1. At level 9 torsion removal gives degree `6/2=3`. | (F) fails, tower exists | C02 |
| §7.7 | ℚ, all primes, `l=3` | Density 1. Frobenius at 7 generates `1+3ℤ₃`, rank 1. After finite deletions any remaining Frobenius has rank 1. | open | none |
| §7.8, Neumann | `K=ℚ, l=3, S=S₃, F=K_S` | `[ℚ(μ₃):ℚ]=2` cannot divide a 3-power. Relative group 1 gives higher cohomology 0 and `H¹=0`, matching empty sum. | works beyond pro-3 tower | none |
| §7.8, coefficients | `C₃ → C₉ → C₃`, then direct limit | For each `i≥2` outer groups 0 and 0 force middle 0. Limit for `ℚ₃/ℤ₃` remains 0. | dévissage valid | none |
| §7.8, trivial action | `S₃` symmetric group and cyclic `C₆` | Maps from the symmetric group to `C₂,C₃` number 2,1, unchanged on respective maximal quotients. `C₆→C₃` gives 3 both ways. | inflation bijective in degree 1 | none |
| §7.8, comparison | finite `S_l` vs all primes | At each finite level densities are 0 and 1. Only 1 admits a strictly positive uniform lower bound. | distinct base hypotheses | none |
| §8.1, Provenance | ℚ₃ and ℚ₃(μ₄) | Residue sizes 3 and 9 give `v₂(q_κ−1)=1,3`, hence invariants 2 and 8. | second meets §8.1 | none |
| §8.3, Lemma 3.4 and proof | ℚ(μ₃), all primes, 3-Sylow at 7 | `H₀=⟨x³,y⟩` has index 3, core index 3 since `7≡1 mod 3`. Both characters give 7 on Frobenius, 1 on inertia. | over 7, whole Sylow contained | none |
| §8.4, Lemma 3.9 | trace zero over `𝔽₃` | `(1,0,−1)` gives 1 and 0 at distinct slots. Same slot gives equal kernels. On `(x,−x)` both kernels vanish. | third slot separates | none |
| §8.4, roots of unity | ℚ, `l=3, S={2,3,5}` | At 2 and 5, residue units have orders 1 and 4. Both local `H²(−,𝔽₃)` vanish, giving identical full restriction kernels. | count alone insufficient | none |
| §8.4, transport | ℚ, `l=3`, Frobenius at 2 | `w=−2`, `χ₃=2`. On its square both give 4 over ℚ(μ₃). | agree on index-two subgroup | none |
| §9.1 | identity over ℚ, all primes, level ℚ(i) | `5=(2+i)(2−i)` gives 2 primes on both sides, degrees 1,1. | bijective | none |
| §§9.3–9.4, B | both ℚ, primes 2 modulo 3, identity | Both split densities 1/2, common prime 2, both field degrees 1. Empty sets give 0,0 and zero common primes. | positive and negative cases | none |
| §9.5, B | ℚ and ℚ(i), split primes and lifts | Compositum degree 2. `1/2+1=3/2=2−1/2` fails strictly, all primes give `2>3/2`. | matches Lean bounds | C03 |
| §9.6, B | both ℚ(i), identity, all primes | Totally real base ℚ, one complex pair, densities 1 on both levels, `1>1/2`. | all three alternatives apply | none |
| Shimizu Thm. 2.6, proof | ℚ(i)/ℚ, allowed finite primes 3,5,7 | At 2, ℚ(i) has ramification index 2, every finite subfield of the restricted extension of ℚ has index 1 there. | equality fails, inclusion suffices | source only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ProfiniteProPGroups Layer 7 | yes | yes | Demushkin groups and open subgroups, line 1440 |
| 0.2 | ProfiniteProPGroups Layer 9 | yes | yes | Marked presentation for `q ≠ 2`, lines 2106, 2813 |
| 0.2 | ProfiniteCohomology Layer 11 | yes | yes | Cohomological dimension, line 2611 |
| 7.8 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | Restricted extension for arbitrary sets, line 1413 |
| 7.8 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | Inverse limits of primes, line 7488. The added point for infinite sets contributes zero. |
| 7.8 | ArithmeticGaloisDuality §R02.7.2 | yes | yes | Lines 7532–7554 allow the Galois extension `K_S/F` with `S` pulled up from `K`. Only the dimension corollary requires pro-`l`. |
| 7.8 | ClassFieldTheory Layer 7 | yes | yes | Local reciprocity at finite levels, line 814 |
| 7.8 | ClassFieldTheory Layer 13 | yes | yes | Ray class fields for finite conductors, lines 1911–1916 |
| 7.8 | StableSetsOfPrimes §1.1 | yes | yes | Comparison only. Positive lower bound, lines 217–224 |
| 7.8 | StableSetsOfPrimes §4.1 | yes | yes | Comparison only. Sharp stability and finite splitting set, line 642 |
| 8.3 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | Duality for possibly infinite sets with `l` invertible, line 3062 |
| 8.3 | DecompositionGroupsOfNumberFields §2.1 | yes | yes | Continuity over finite levels, line 350 |
| 8.3 | DecompositionGroupsOfNumberFields §4.2 | yes | yes | Full local groups preserve the cyclotomic character, line 585 |
| 8.4 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | Primes over finite levels and action, line 7488 |
| 8.4 | DecompositionGroupsOfNumberFields §4.1 | yes | yes | Check only. Algebraic closures satisfy solvable closedness, line 569 |

- Previous review had no blocking findings. C01 repaired by “`𝓛 = F` and `𝓜 = K_S`” and “maximal pro-`l` quotient of `Gal(K_S/F)`” (1048–1050). C02 repaired by “the base set here is `S_l`, which is finite” (1057).
- Source locators checked include 13 in Ivanov 2014 v1 (Rem. 1.2 p. 2, Def. 2.1 pp. 4–5, Lemmas 2.2–2.3 pp. 5–6, Prop. 2.4 pp. 6–7, Cors. 2.6–2.7 pp. 7–8, Lemmas 3.2, 3.4 pp. 9–10, Prop. 3.5 pp. 10–12, Rem. 3.6 p. 12, §3.4 pp. 13–15, Lemma 3.9 pp. 14–15).
- Further comparisons include Ivanov 2017 v1 Def. 3.1, Lemma 3.3, Cor. 3.6 (pp. 4–7), Shimizu 2023+ v1 Def. 2.2 and Lemma 2.3 (p. 7), Shimizu 2022 v4 Props. 1.1, 2.1, Thm. 2.6, Rem. 2.7, Thm. 5.1, Cor. 5.2 and Thm. 5.8 (pp. 6, 13–14, 16, 24, 26, 28).
- Pin checks include five declarations under `TauCeti/Topology/Algebra/Group/Profinite/Demushkin/` in `Basic.lean:84,117`, `NormalForm/IsDemushkin.lean:76`, `NormalForm/Existence.lean:376`, `NormalForm/Marked.lean:120`, and two in `TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean:87,101`. All 12 supplier needs and three contextual citations above resolved on main.
- Automatic checks passed, including text scans, targeted build and supplier-gap check. Reruns gave `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)` and `sections: 0 finding(s) against 21b310eafb83 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration with `lake env lean` gave six `sorry` warnings only. Compared all 11 `#check @` types with the README, with no lost binders. None of six theorems closed by `simp`, `rfl` or `infer_instance`, and no matching single library theorem surfaced.
- All 10 layers and 42 numbered sections retained. Four editorial classifications agree with the diff. The title and description cover the five hunks. Only the fingerprint record changed outside the folder. Number theory has `core = true`.
- Filed text: none found.

Downstream use: Theorem A (Summary, §5.1), 4 clauses: restricted groups → §0.1 and `galoisGroupS`, almost containment for both finite Galois extensions → `AlmostSubset` and `Chebotarev.frobeniusPrimeSet`, transport → §§1.5–2.3, field isomorphism → §§4.1–5.1 and `nonempty_ringEquiv_of_continuousMulEquiv`.

Downstream use: Theorem B (Summary, §§9.3–9.6), 5 clauses: common prime and positive split densities → §9.4 and `ratPrimesBelow`, `splitRatPrimes`, tower condition → §§7.5–7.7, local transport → §§8.4–9.2, field isomorphism → §9.3 and symmetric signature at §9.4, alternate hypotheses → §§9.5–9.6 (C03 for §9.5).

Downstream use: §7.8 in §7.1, 3 clauses: closed base `K_{S_l}(l)` → ArithmeticGaloisDuality §R02.7.2, vanishing → same theorem with pro-`l` upper field, characters of inertia → §7.8 with `A=ℚ_l/ℤ_l` and §7.1 lines 803–806.

Overlap check: read StableSetsOfPrimes (sharply stable free products), DecompositionGroupsOfNumberFields (solvably closed correspondence), NeukirchUchida (unrestricted theorem), LocalAnabelianGeometry (local characters, #6810), ProfiniteProPGroups (abstract Demushkin classification, #6810) and ArithmeticGaloisDuality (Neumann, #9832, #3027, #6810). This roadmap owns §7.8 over an `l`-`S_l`-closed field and the restricted recognition arguments. No conflicting edit or dropped citation.

Source independence: changed passages only. Compared four passages (§§0.2, 8.3, 8.4 and Provenance) with four papers and §7.8 with its suppliers. No copied expression or reuse found. NSW and Labute unavailable. Largest share Shimizu 2022, 52 of 119 named locator groups before References. No layer added, removed or reordered, so no new arrangement comparison.

Research link: The Summary and Shimizu (2022), Theorem 5.1, Corollary 5.2 and Theorem 5.8, connect restricted ramification to recovery of number fields. Theorem A uses decomposition-group recognition from Ivanov (2017), Corollary 3.6. Theorem B uses local fullness from Chenevier–Clozel (2009), Theorem 5.1.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in an earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- NSW §10.5, Theorem 10.5.1, Corollary 10.5.4 and following remark. The source service reached Springer’s paywall. The generality in `F` and infinite `S` could only be checked against the suppliers and argument.
- Labute (1967), Theorem 1, relation (3). The service returned Cambridge’s landing page. The rank-two presentation was checked against the pin.
- For Ivanov (2017) and Shimizu (2022), the accessible texts were arXiv:1309.3046v1 and arXiv:2009.10431v4. Journal pagination was not verified.

## Source issues

- **Error** in Ivanov 2014 (arXiv:1309.2801v1) at Lemma 2.2(i)–(iii), p. 5: the source says every nontrivial continuous action is injective and the subgroup conclusions hold for every prime; it should be restricted to faithful actions at 2 since inversion gives an open abelian plane and two independent normal procyclic subgroups; affects a stated result.
- **Error** in Ivanov 2017 (arXiv:1309.3046v1) at the paragraph following Definition 3.1, p. 4: the source says every nonabelian rank-two Demushkin group has a faithful semidirect presentation; it should be qualified at 2 since inversion gives a nontrivial center whereas faithful actions give trivial center; affects a stated result.
- **Error** in Shimizu 2022 (arXiv:2009.10431v4) at the proof of Theorem 2.6, p. 16: the source says the restricted maximal extensions over the field and its totally real subfield are equal; it should be inclusion from the subfield by base change, sufficient for fullness, since ℚ(i)/ℚ ramifies at 2 even with only 3, 5, 7 allowed; affects the proof.

## For the human reviewers

- none
