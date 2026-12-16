# Review of FiniteGroupInvariants (pull request #6701 at 6e8ac8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `2eed295`. Checked: the new section 10.2a (the theorem, its restatement of Schur's bound against Serre §2.2, Theorem 2′, p. 9, its route and the six Mathlib names it cites, and both Checks, recomputed), the new downstream-consumer clause, the additions to the contracts and the references, and the proof fix in `Suggested.lean` (the file now elaborates with `sorry` as its only warning). There is no finding, so the folder is accepted, with three small corrections and one format note, none blocking. The consumer clause credits HermitianFormsAndLattices with a citation of 10.2a that only another open pull request's version of that roadmap makes. The route of 10.2a uses two cyclotomic facts its *Needs:* line does not list. The third correction and the format note concern untouched text. For the human reviewers there is only a fact about merge order.

## C01 — The new consumer clause says HermitianFormsAndLattices uses 10.2a for its §5.2 (e), but that roadmap, on `main` and at this head, proves (e) by its own route and cites only 10.2

A reader who follows the clause (Downstream consumers, line 1603) finds no citation of 10.2a in the consumer. `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md` is not changed by this pull request. There the route of 5.2 (e) argues directly from the irreducibility of `Φ_ℓ` over `E`. Its *Needs:* line (line 1867) names "FiniteGroupInvariants 10.2" only, and its contract under `From TauCetiRoadmap.FiniteGroupInvariants` (line 3646) reads "10.2: `minkowskiBound`, `card_dvd_minkowskiBound`, used in 5.2(c)". The citation of §10.2a (a *Corollary of:* line before 5.2, and a second contract sentence) exists only in that roadmap's version at the head of #3027.

The smallest repair: drop "and 10.2a for its §5.2 (e)" here, so that it arrives with that consumer's revision. Alternatively, say what is true now, for instance "its §5.2 (e) is the case of 10.2a with `ℓ` unramified in `E` and `n + 1 < ℓ`".

## C02 — The route of 10.2a uses two cyclotomic facts that its *Needs:* line does not list

The two facts are that `X − 1` is prime to `Φ_ℓ`, and that the complex roots of `Φ_ℓ` are exactly the primitive `ℓ`-th roots of unity. The route uses the first where it passes from "does not divide `X − 1`" to an irreducible factor `f` dividing `Φ_ℓ`. Without it, `(X − 1)^k` with `k ≥ 2` is not excluded. It uses the second where it says "a root `ζ` of `f` in `ℂ` is a primitive `ℓ`-th root of unity". Both fail in characteristic `ℓ`. There `X^ℓ − 1 = (X − 1)^ℓ`, and a unipotent Jordan block of size 2 has order `ℓ` and minimal polynomial `(X − 1)²`, whose only root is `1`. Over `F ⊆ ℂ` both hold because `Φ_ℓ(1) = ℓ ≠ 0`, so the theorem is untouched; only the list of inputs is short.

The repair: add the clause ("`X − 1` is prime to `Φ_ℓ`, as `Φ_ℓ(1) = ℓ ≠ 0`"). Then add Mathlib `Polynomial.eval_one_cyclotomic_prime` (or `Polynomial.X_pow_sub_one_separable_iff`) and `Polynomial.isRoot_cyclotomic_iff` to the *Needs:* line of 10.2a and to the matrices row of the Mathlib contracts. Both are in the pinned Mathlib, in `Mathlib/RingTheory/Polynomial/Cyclotomic/Eval.lean` and `.../Cyclotomic/Roots.lean`.

## C03 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, Scope and ownership (lines 1639–1641) and the contracts from InductionRestriction (lines 1760–1761), name two Gassmann declarations that do not exist

The two names are `Gassmann.almostConjugate_iff_permutation_equiv` and `Gassmann.exists_S16_gassmann_pair`. Neither is declared in the pinned Tau Ceti. Neither is declared in InductionRestriction's `Suggested.lean` on `main` either: its `Gassmann` namespace holds only `restrictEquiv` and `normalInvariantEquiv`. InductionRestriction's own Scope section on `main` says that this roadmap cites those names, and that the statements are Tau Ceti's `TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction` (`TauCeti/RepresentationTheory/CharacterTable/FixedPointCount.lean`) and `TauCeti.exists_S16_gassmann_pair` (`TauCeti/GroupTheory/AlmostConjugate/GassmannPair.lean`). Using those two names in both places would fix it. This is for a separate pull request.

## N01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, about fifteen locators give line numbers of a text extraction

Examples: "serre-bounds, §1.3.1, p. 4, lines 189–192" (10.1), "desmit-perlis lines 29–32" (7.4) and "kubota lines 19–21" (9.4). A reader holding the paper cannot use them. Where a theorem, section or printed page already stands beside the line numbers, the line numbers can go. The new 10.2a cites by section, theorem and printed page only. This is for a separate pull request.

## Previous findings

The previous review read this folder in another pull request (#6060).

- C01 there (`Quotient.inductionOn'` deprecated in the instance of 3.7): **repaired**. Lines 255 and 259 now read "induction C using Quotient.inductionOn with | h g => ?_", and the file elaborates with no deprecation warning.
- N01 there (locators by extraction line numbers): **not repaired**. It is untouched text and is kept as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.2a: `t = [F(ζ_ℓ):F] > n` ⇒ no `g ∈ GL_n(F)` of order `ℓ` | `n = 0`; `ℚ, ℓ=3, n=1`; `ℚ(i), ℓ=5, n=2` | `GL_0` trivial, `t ≥ 1 > 0`; `t = 2 > 1`, torsion of `ℚˣ` is `±1`; `t = 4 > 2`, none | true | none |
| 10.2a, boundary `t ≤ n` (consistency) | `ℚ(√−3), ℓ=3, n=1`; `ℚ(√5), ℓ=5, n=1, 2` | `t = 1`, `ζ₃ ∈ GL_1` has order 3; `t = 2`: `n=1` none (real field), `n=2` companion of `X² − ((√5−1)/2)X + 1` has order 5 | hypothesis sharp | none |
| 10.2a, `ℓ = 2` (excluded) | any `F` | `t = 1`, so `t > n` only at `n = 0`; `−1` has order 2 when `n ≥ 1` | "odd" harmless | none |
| Schur's bound as restated vs serre-bounds §2.2, Th. 2′, p. 9 (lines 436–467) | `t`, `a` (Serre's `m`), `M_F` | README `a⌊n/t⌋ + ⌊n/ℓt⌋ + …`; source the same, for `ℓ > 2`, traces in `k` | agrees; `M_F = 0 ⇔ t > n` as `a ≥ 1` | none |
| Check 1: `v_ℓ(minkowskiBound n) = M_ℚ(n, ℓ)` | `n ≤ 30`, odd `ℓ < 40`; `n = 4` | 0 mismatches; `n=4`: `ℓ=3` 2 = 2, `ℓ=5` 1 = 1, `ℓ=7` 0 = 0; source line 466 says so | true for odd `ℓ` | none |
| Check 2: companion of `Φ_ℓ` has order `ℓ` in `GL_{ℓ−1}(ℚ)` | `ℓ = 3, 5, 7, 11, 13` | orders 3, 5, 7, 11, 13; `t = ℓ − 1 = n` | true; `t ≥ n` fails | none |
| Route of 10.2a | char 0 vs char `ℓ` | char 0: `Φ_ℓ(1) = ℓ ≠ 0`, `deg f = t ≤ deg charpoly = n`; char `ℓ`: Jordan block, minpoly `(X−1)²` | sound over `F ⊆ ℂ`; two inputs unlisted | C02 |
| Consumer clause, HermitianFormsAndLattices §5.2 (c), (e) | `main` (= this head) vs #3027 head | (c) cites 10.2 (lines 1819, 1839, 1867, 3646); (e) cites no FGI section here, cites §10.2a at #3027 | (c) true; (e) ahead of the consumer | C01 |
| 10.2 (sampled; used by Check 1) | `minkowskiBound 0..4`; locators | `1, 2, 24, 48, 5760` vs source p. 3: `2, 24, 48, 5760`; Th. 1 (i) p. 3, Lemma 1 p. 4 | agree | none |
| Instance of 3.7 (`Quotient.inductionOn`) | elaboration | exit 0, 53 `sorry` warnings, no other warning | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.2a (Check 1) | FiniteGroupInvariants 10.2 (`minkowskiBound`) | yes, this README | yes: exponent `∑_k ⌊n/(ℓ^k(ℓ−1))⌋`, `k` from 0 in `Suggested.lean` | internal |
| Downstream consumers | HermitianFormsAndLattices §5.2 (c) | yes, on `main` | yes: cites 10.2, `card_dvd_minkowskiBound` | consumer, not supplier |
| Downstream consumers | HermitianFormsAndLattices §5.2 (e) | yes, on `main` | no: own route, no FGI citation | C01 |

- Source locators checked against the text: 5 (serre-bounds §2.2, Theorem 2′, p. 9; §2.2 notation, p. 9; line 466, `k = ℚ`; §1.1, Theorem 1 (i) and Remark 1, p. 3; §1.2, Lemma 1, p. 4).
- Mathlib declarations opened at the pin: `Polynomial.cyclotomic_prime_mul_X_sub_one` (`RingTheory/Polynomial/Cyclotomic/Basic.lean`), `Matrix.minpoly_dvd_charpoly` (`LinearAlgebra/Matrix/Charpoly/Minpoly.lean`), `Matrix.charpoly_natDegree_eq_dim` (`.../Charpoly/Coeff.lean`), `minpoly.eq_of_irreducible_of_monic` (`FieldTheory/Minpoly/Field.lean`), `IntermediateField.adjoin.finrank` (`FieldTheory/IntermediateField/Adjoin/Basic.lean`), plus `eval_one_cyclotomic_prime`, `isRoot_cyclotomic_iff`, `X_pow_sub_one_separable_iff` for C02; all exist with the statements used.
- Cross-roadmap references resolved: 3 (HermitianFormsAndLattices §5.2 on `main` and at #3027's head; InductionRestriction Scope and `Suggested.lean` on `main` for C03). 10.2a's *Needs:* cites Mathlib only.
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and nothing else. No declaration added, removed or retyped, so signatures were not compared again. The automatic checks all passed.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered. One section is added (10.2a), and no existing id changes. The folder is byte-identical to its version at #3027's head.
- Seeded sample: only 10.2 falls in affected text (Check 1 of 10.2a uses it), and it was checked above. 0.5, 1.2, 1.5, 1.7, 5.2, 5.4, 6.1–6.3, 6.6, 6.7, 7.4, 9.3 and 10.1 are untouched and unaffected. The README flags no locator as unverified.
- Pull request text: the bullet "FiniteGroupInvariants (1): elements of order `ℓ` in `GL_n` over a number field" and "the six `Suggested.lean` files that change … compile" agree with the head. No headline, declaration or supplier is removed or added.

Downstream use: HermitianFormsAndLattices §5.2 (e) as a corollary of 10.2a, 4 clauses: number field `E ⊆ ℂ` → 10.2a's `F`; prime `ℓ > n + 1` (odd when `n ≥ 1`; `n = 0` trivial) → 10.2a's `ℓ`; `[E(ζ_ℓ):E] = ℓ − 1` for `ℓ` unramified in `E` → the consumer's own argument (`ℚ(ζ_ℓ)` totally ramified at `ℓ`); `ℓ − 1 > n` → 10.2a's hypothesis `t > n`.

Overlap check: read OddOrderTheorem, InductionRestriction and PolynomialGaloisGroupsPartIII (the list by results and headings is empty), the consumer HermitianFormsAndLattices, and a search of `main` and all open heads for Schur's bound and for elements of order `ℓ` in `GL_n`. None of the three owns 10.2a's object. HermitianFormsAndLattices §5.2 (e) on `main` states the special case (unramified `ℓ`, `n + 1 < ℓ`) for its own use, and #3027 makes it a corollary of 10.2a. 10.2a is owned here. Only #3027 carries the same section, byte-identical.

Source independence: changed passages only; 5 passages compared (10.2a's restatement of Theorem 2′ and its notation, its route against Serre's proof sketch, Check 1 against line 466, Check 2, the references entry) with 1 source (serre-bounds). Nothing is shared beyond the formula for `M_F` and at most four consecutive words of the theorem's statement. Largest share: serre-bounds, isaacs and curtis-reiner-1962, 6 each of 64 key mentions. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: 10.2a is the vanishing case of Schur's 1905 bound for finite `ℓ`-subgroups with traces in a number field, which generalises Minkowski's 1887 bound (10.2), as Serre (2010, §§1–2) presents both. The roadmap's Layer 10 continues with Jordan's theorem and Collins (2007). This rests on the README's Layer 10 and on serre-bounds §2.2.

## Not verifiable

- none

## Source issues

- **Misprint** in serre-bounds at the proof of Theorem 2, §2.1, printed p. 9: the source bounds `v_ℓ(N)` strictly by `d + v_ℓ(d!)`; it should be a non-strict bound, with equality at `n = ℓ − 1` for `A` cyclic of order `ℓ` (`N = ℓ`, `d = 1`); affects nothing.

## For the human reviewers

- **Merge order.** #3027 adds the same 10.2a, byte-identical, and is the only place where HermitianFormsAndLattices cites it. The description says #3027 drops these files once this pull request merges. The consumer clause of C01 becomes true when that revision of HermitianFormsAndLattices merges.
