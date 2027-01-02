# Review of NeukirchUchidaWithRestrictedRamification (pull request #10925 at 2e511b3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 186 changed lines since `17c6c1f`. Accepted: the five-term sequence now used in §7.1 was checked against its supplier and dualized by hand, and the ten new Lean declarations for (F), `(⋆_l)`, Theorem B and §§9.5–9.6 were compared clause by clause with the README and with Shimizu's Definitions 1.12, 1.16 and Theorems 5.1, 5.5–5.8. No finding; one small correction and one format note, neither blocking. Nothing is left for a human beyond the final approval.

## C01 — The three Lean forms of §9.6 differ only in hypotheses that the README's own proof says are not used

An implementer who reads `Suggested.lean` alone is asked for three theorems, while the proof in §9.6 (README lines 1421–1431) derives all three from one statement: (a), `T₀(K₁) ⊆ S₁`, (c), and `δ_sup(T₀(N)) > 0` for a field `N ⊇ K₁` Galois over `ℚ`. The README says so itself: "The conditions on complex places, the total imaginarity in Cor. 5.6, and the Galois condition on `K_{3−i}` are not used". In particular the Lean form of Thm. 5.7 (`nonempty_ringEquiv_of_continuousMulEquiv_of_isGalois`, density `> 1/2`) is the Lean form of Cor. 5.6 with a stronger density hypothesis and without the unused alternative on total imaginarity.

The statements are true and are Shimizu's, so nothing need be removed. The docstrings would serve a reader better if they said, as the README does, which hypotheses are the source's and play no part for `K_{1,0} = ℚ`; or the common form (density `> 0` for `T₀(N)`, `K₁ ⊆ N`, `N/ℚ` Galois) could be stated once, with the three as its instances.

## N01 — `FrobeniusOpen`, `StarCondition` and `cyclotomicZpExtensionLift` do not carry `[NumberField K]`

Their elaborated types keep only `[Field K]` (the section's `[NumberField K]` is not mentioned by the bodies), whereas §§7.5–7.6 define (F) and `(⋆_l)` for a number field. Every use in the file is at a number field, so no statement changes; write the binder in the signatures if the restriction is meant.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| §7.1, five-term sequence and its dual | `C₃ ⊴ C₉`, coefficients `ℚ₃/ℤ₃` | Terms `ℤ/3, ℤ/9, ℤ/3, H²(C₃,ℚ₃/ℤ₃) = 0`; orders `3·3 = 9`. Dual: `0 → C₃ → C₉ → C₃ → 0`. | exact, right-exact end as stated | none |
| §7.1, sequence for `N ⊴ H` | `K = ℚ`, `l = 3`, `S = {3,7}`, cyclotomic | `F = ℚ_∞`, so `H' = 1`, `H_2(H') = 0`, `X_{S_l} = 0`; `(N^{ab})_{H'} = X_S`, `J = J_7` of `ℤ₃`-rank 1. | `J⁰ = 0`, agrees with the Check of §7.1 | none |
| §7.1, why §5.5 and not the procyclic form | `K = ℚ(ζ₅)`, `l = 3` | `r₂ + 1 = 3`; quotient `H'` has rank `≥ 3 − 1 = 2 > 1`. §5.5 asks only closed normal. | §2.4a not applicable to `N ⊴ H`; applicable to `H' ⊴ Gal(F/K)`, quotient `Γ` | none |
| `cyclotomicZpExtensionLift` | `l = 2`, `K = ℚ` and `ℚ(i)` | Group `ℤ₂^× = {±1} × (1+4ℤ₂)`, fixed field of `±1` has group `ℤ₂`; over `ℚ(i)` torsion is trivial, whole tower. | the cyclotomic `ℤ₂`-extension in both | none |
| `FrobeniusOpen`, §7.5 (F) | `ℚ`, `l = 3`, `E` cyclotomic; `S = {3,7}` and all primes | `S∖S_l = {7}`: `T = ∅` allowed, subgroup `Gal(ℚ̄/ℚ_∞)` of infinite index. All primes: Frobenius at 7 generates `1+3ℤ₃`, index 1. | false / true, as Rem. 1.13 (`S∖S_l` infinite) | none |
| `FrobeniusOpen`, preimage claim | closed `A ⊇ N`, `N` compact normal | Closure of `⟨Frob⟩N` is `N`-saturated; image under the open quotient map is the closure of the image. Inertia at `v ∤ l` dies in a `ℤ_l`-extension. | open in `G_K` iff open in the quotient | none |
| `StarCondition`, §7.6 | `K = ℚ` | `r₂ + 1 + δ = 1`: the only `E` is cyclotomic; condition reduces to `S∖S_l` infinite. | matches Def. 1.16 | N01 |
| Theorem B, §9.3 Lean form | `ℚ, cs(ℚ(i)/ℚ)` against `ℚ(i)`, primes above | (a) both infinite; (b) density `1/2 > 0`; (c) `l = 5`, `S₂` of density 1. Conclusion `ℚ ≅ ℚ(i)` false. | no `σ` exists, as the Check of §9.3 says | none |
| Theorem B, clause (c) | `l = 5`, `w = (5)`; empty `S_i` | `(5 : 𝓞 ℚ) ∈ w` forces `w = (5)`; `S_{3−i} = S₂` for `i = 1`. Empty sets: `encard = 0 < 2`. | `l ∈ P_{S₁} ∩ P_{S₂}`; (a) excludes empty | none |
| §9.5 density form, Thm. 5.8 | `ℚ, ℚ` all primes; `ℚ` vs `ℚ(i)` | `b = 1`: `2 − 1 − 1 = 0` is not an upper bound of density 1. Second: needs `3/2 − b < 1/2` with `b ≤ 1`. | true / hypothesis fails, strictness kept | none |
| §9.5, bound predicates | limsup/liminf | Upper bound `c` iff `limsup ≤ c`; lower bound `b` iff `b ≤ liminf`. `∃ b` form iff `δ_sup + δ_inf > c`. | equivalent to the strict inequality | none |
| `primesAboveRat`, §9.6 `T₀(K)` | `ℚ(i)`, `T₀ = {5}`, `{3}` | Two primes `(2±i)`; one prime `(3)`. `primesAboveRat K T₀ ⊆ S` unfolds to `T₀ ⊆ ratPrimesBelow K S`. | fibres, consistent with `P_S` | none |
| §9.6, Thm. 5.5 form | `K₁ = K₂ = ℚ(i)`, all primes; `ℚ, ℚ` | `N = ℚ(i)`, degree 2, density `1 > 0`, one complex place. For `ℚ, ℚ` no complex place. | applies / silent | C01 |
| §9.6, Cor. 5.6 and Thm. 5.7 forms | `ℚ(i)`, `T₀` split primes, inert primes | Split: `T₀(K₁)` has density `1 > 1/2`. Inert: degree-two primes, density 0. | both apply / both fail | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | ProfiniteCohomology §5.5 | yes | yes | Five-term sequence for profinite `G`, closed normal `N`, with `M^N`; trivial coefficients give the displayed form |
| 7.1 | IntegralIwasawaTheory §2.4a | yes | yes | Compact comparison `H_b(J,ℤ_p) ≃ H^b(J,D_p)^∨` for `J = H` and the procyclic sequences, quotient `≃ ℤ_p` |
| 7.1 | IntegralIwasawaTheory §2.3 | yes | yes | The arithmetic modules and their extensions |
| 7.1 | IntegralIwasawaTheory §2.6 | yes | yes | Weak Leopoldt in every cyclotomic tower |
| 7.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | `G_{K,S}` for arbitrary sets |
| 7.1 | ArithmeticGaloisDuality §R02.4.4 | yes | yes | Finiteness for finite `S` |
| 7.1 | ArithmeticGaloisDuality §R02.7.2 | yes | yes | Neumann's theorem on `p`-closed fields |
| 7.1 | PadicMeasuresIwasawaAlgebras §5.2 | yes | yes | Topological Nakayama |
| 7.5 | PadicMeasuresIwasawaAlgebras §4.2 | yes | yes | Structure of finitely generated `Λ`-modules |
| 9.3 | StableSetsOfPrimes §0.3 | yes | yes | `δ_L(S) = [L:K] δ_K(S ∩ cs(L/K))` and the degree bounds |
| 9.5 | StableSetsOfPrimes §0.3 | yes | yes | same |
| 9.6 | StableSetsOfPrimes §0.3 | yes | yes | same |

- Earlier remarks on this folder (three small corrections on text that was then untouched): the §7.1 citation is repaired by "take the five-term sequence of ProfiniteCohomology §5.5 for `N ⊴ H` with trivial coefficients" (lines 805–813); the docstring now names `cyclotomicZpExtension l K (AlgebraicClosure K)` and `TauCeti.nonempty_zpExtension_cyclotomicZpExtension`; the density form is stated as `nonempty_ringEquiv_of_continuousMulEquiv_of_density`. All three repaired; there was no finding.
- Source locators checked in Shimizu 2022 (arXiv:2009.10431v4): Def. 1.12, Rem. 1.13, Lemma 1.14 (p. 10), Prop. 1.15, Def. 1.16, Lemma 1.17, Thm. 1.18 (pp. 10–11), Def. 4.4, Lemmas 4.5–4.6, Thm. 5.1 (p. 24), Thm. 5.5 (p. 27), Cor. 5.6 (pp. 27–28), Thms. 5.7–5.8 (p. 28): 14, all supporting the text. The sampled §§7.5, 7.6 and 9.5 are among them.
- Library declarations opened at the pin: `TauCeti.cyclotomicZpExtension`, `TauCeti.cyclotomicTorsionSubgroup` (`TauCeti/NumberTheory/Cyclotomic/ZpExtension.lean`), `TauCeti.cyclotomicTower` (`TauCeti/NumberTheory/Cyclotomic/Tower.lean`), `TauCeti.ZpExtension` (`TauCeti/FieldTheory/Galois/ZpExtension.lean`), `TauCeti.GaloisRep.frobeniusSet` (`TauCeti/NumberTheory/NumberField/AbsoluteGaloisGroup/Frobenius/Basic.lean`), `NumberField.Set.IsLowerDirichletDensityBound`, `IsUpperDirichletDensityBound` (`TauCeti/NumberTheory/NumberField/DirichletDensityBounds.lean`), Mathlib `IntermediateField.normalClosure`: 8. `TauCeti/NumberTheory/NumberField/ZpExtension/Ramification.lean` has only the infinite places, so the docstring's statement that `K_∞ ⊆ K_S` is not declared stands.
- Cross-roadmap citations resolved on main: 12 (table above). Dependency check: `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration with `lake env lean`: 11 `sorry` warnings and nothing else. The elaborated types of all ten new declarations were compared with the README; three definitions keep `[Field K]` only (N01). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a scratch copy: none of the 11 theorems closes.
- Record: all 10 layers and every numbered section of the README at the merge base are kept; no heading removed or renamed. Fingerprint record: 8 units (§§7.1, 7.5, 7.5.7, 7.6, 9.3, 9.3.5, 9.5, 9.6), all `editorial`; read at both ends, each keeps its statement, hypotheses and conclusion (§7.1 changes the route and adds a supplier citation; the others gain a *Lean:* line for the statement already there). The title and description agree with the head; nothing changed outside the folder but the pull request's own record. `core = true` is set.
- Filed text: none found.
- Downstream use: Theorem B (Summary, §9.3), 5 clauses: restricted groups → `galoisGroupS`; (a) → `ratPrimesBelow` and `Set.encard`; (b) → `splitRatPrimes`, `IsUpperDirichletDensityBound`; (c) → `StarCondition`, `FrobeniusOpen`, `TauCeti.cyclotomicZpExtension`, `TauCeti.GaloisRep.frobeniusSet`; conclusion → `K₁ ≃+* K₂`.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida (on main) and, as far as the change reaches them, ProfiniteCohomology §5.5 and IntegralIwasawaTheory §2.4a; nothing shared. (F), `(⋆_l)` and `T₀(K)` are declared in no other roadmap's Lean file. The other open revision of this roadmap changes §§0.2, 7.8, 8.3, 8.4 and merges cleanly with this one; the description says so.

Source independence: changed passages only. 6 passages (§7.1 sequence, the *Lean:* lines of §§7.5, 7.6, 9.3, 9.5, 9.6 and the new docstrings) compared with 1 source, Shimizu 2022; none shared. Largest share Shimizu 2022, as before; no layer added, removed or reordered, so the arrangement was not compared again. NSW could not be read.

Research link: The Summary and Shimizu (2022), Theorem 5.1, Corollary 5.2 and Theorems 5.5–5.8, connect restricted ramification to the recovery of number fields from `G_{K,S}`; Theorem A rests on Ivanov (2017), Corollary 3.6, and Theorem B on local fullness from Chenevier–Clozel (2009). Rests on the README and on Shimizu's text.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in an earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- NSW, Prop. 10.3.20(ii), cited in the new module docstring for `K_∞ ⊆ K_S`: the book is behind Springer's paywall. The statement (a `ℤ_l`-extension is unramified outside `l`) was checked only as mathematics.
- NSW, Thm. 11.3.5 and Prop. 11.3.1, cited in §7.1 beside the changed proof sketch: same reason; the sequence was checked against the suppliers and by hand.
- Shimizu (2022): the text read is arXiv:2009.10431v4; the journal's pagination was not compared.

## Source issues

- none

## For the human reviewers

- none
