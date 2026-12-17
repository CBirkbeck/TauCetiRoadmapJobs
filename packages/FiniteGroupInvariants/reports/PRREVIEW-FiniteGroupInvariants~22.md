# Review of FiniteGroupInvariants (pull request #6701 at 11b3c3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `ecfde0d`. Checked: the new section 10.2a (the theorem on degenerate and boundary instances, its restatement of Schur's bound against Serre §2.2, Theorem 2′, p. 9, its route and the six Mathlib names it cites, and both Checks, recomputed), the new downstream-consumer clause, the additions to the contracts and the references, and the proof fix in `Suggested.lean`, which elaborates with `sorry` as its only warning. There is no finding, so the folder is accepted, with three small corrections and one format note, none blocking: the folder has not changed since the previous review, and its remarks stand as they were. The consumer clause credits HermitianFormsAndLattices with a citation of 10.2a that only another open pull request's version of that roadmap makes; the route of 10.2a uses two cyclotomic facts its *Needs:* line does not list; the third correction and the format note concern untouched text. For the human reviewers there is only a fact about merge order.

## C01 — The new consumer clause says HermitianFormsAndLattices uses 10.2a for its §5.2 (e), but that roadmap, on `main` and at this head, proves (e) by its own route and cites only 10.2

A reader who follows the clause (Downstream consumers, line 1603) finds no citation of 10.2a in the consumer. `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md` is not changed by this pull request, and on `main` as it is now it names this roadmap only for 10.2: in 5.2 (c) (lines 1819 and 1839), in the *Needs:* line of 5.2 (line 1867, "FiniteGroupInvariants 10.2"), in its Layer 5 dependencies (line 2120) and in its contract under `From TauCetiRoadmap.FiniteGroupInvariants`. The citation of §10.2a (a *Corollary of:* line and a second contract sentence) exists only in that roadmap's version at the head of #3027.

The smallest repair: drop "and 10.2a for its §5.2 (e)" here, so that it arrives with that consumer's revision. Alternatively, say what is true now, for instance "its §5.2 (e) is the case of 10.2a with `ℓ` unramified in `E` and `n + 1 < ℓ`".

## C02 — The route of 10.2a uses two cyclotomic facts that its *Needs:* line does not list

The two facts are that `X − 1` is prime to `Φ_ℓ`, and that the complex roots of `Φ_ℓ` are exactly the primitive `ℓ`-th roots of unity. The route uses the first where it passes from "does not divide `X − 1`" to an irreducible factor `f` dividing `Φ_ℓ`: without it, a minimal polynomial `(X − 1)^k` with `k ≥ 2` is not excluded. It uses the second where it says "a root `ζ` of `f` in `ℂ` is a primitive `ℓ`-th root of unity". Both fail in characteristic `ℓ`, where `X^ℓ − 1 = (X − 1)^ℓ` and a unipotent Jordan block of size 2 has order `ℓ` and minimal polynomial `(X − 1)²`. Over `F ⊆ ℂ` both hold because `Φ_ℓ(1) = ℓ ≠ 0`, so the theorem is untouched; only the list of inputs is short.

The repair: add the clause ("`X − 1` is prime to `Φ_ℓ`, as `Φ_ℓ(1) = ℓ ≠ 0`"), and add Mathlib `Polynomial.eval_one_cyclotomic_prime` (or `Polynomial.X_pow_sub_one_separable_iff`) and `Polynomial.isRoot_cyclotomic_iff` to the *Needs:* line of 10.2a and to the matrices row of the Mathlib contracts. Both are in the pinned Mathlib, in `Mathlib/RingTheory/Polynomial/Cyclotomic/Eval.lean` and `Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean`.

## C03 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, Scope and ownership (lines 1640–1642) and the contracts from InductionRestriction (lines 1760–1761), name two Gassmann declarations that do not exist

The two names are `Gassmann.almostConjugate_iff_permutation_equiv` and `Gassmann.exists_S16_gassmann_pair`. Neither is declared in the pinned Tau Ceti, and InductionRestriction's own Scope section says that the statements are Tau Ceti's `TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction` (`TauCeti/RepresentationTheory/CharacterTable/FixedPointCount.lean`) and `TauCeti.exists_S16_gassmann_pair` (`TauCeti/GroupTheory/AlmostConjugate/GassmannPair.lean`); both are there at the pin. Using those two names in both places would fix it. This is for a separate pull request.

## N01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, fourteen lines give locators as line numbers of a text extraction

Examples: "Remark 1, lines 109–111" and "serre-bounds, lines 113–116" (10.2), "Remark 2, line 132" (10.2). A reader holding the paper cannot use them. Where a theorem, section or printed page already stands beside the line numbers, the line numbers can go. The new 10.2a cites by section, theorem and printed page only. This is for a separate pull request.

## Previous findings

The previous review read this folder at `6e8ac8e`; the folder is unchanged since. It had no finding.

- C01 there (consumer clause ahead of the consumer): **not repaired**. Line 1603 still reads "and 10.2a for its §5.2 (e)", and HermitianFormsAndLattices on `main` still cites only 10.2. Kept as C01.
- C02 there (two cyclotomic inputs unlisted): **not repaired**. The *Needs:* line of 10.2a still lists six names, neither of the two among them. Kept as C02.
- C03 and N01 there (untouched text): **not repaired**, kept as C03 and N01, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.2a: `t = [F(ζ_ℓ):F] > n` ⇒ no `g ∈ GL_n(F)` of order `ℓ` | `n = 0`; `ℚ, ℓ=3, n=1`; `ℚ(i), ℓ=5, n=2` | `GL_0` trivial, `t ≥ 1 > 0`; `t = 2 > 1`, torsion of `ℚˣ` is `±1`; `t = 4 > 2`, minimal polynomial of degree ≤ 2 cannot have `ζ₅` as root | true | none |
| 10.2a, boundary `t ≤ n` | `ℚ(√−3), ℓ=3, n=1`; `ℚ(√5), ℓ=5, n=2` | `t = 1`: `ζ₃ ∈ GL_1` has order 3; `t = 2`: companion of `X² − ((√5−1)/2)X + 1` has order 5 | hypothesis sharp | none |
| 10.2a, `ℓ = 2` (excluded by "odd") | any `F`, `n ≥ 1` | `t = 1 ≤ n`, and `−1` has order 2 | "odd" costs nothing | none |
| Schur's bound as restated vs serre-bounds §2.2, Theorem 2′, p. 9 (lines 436–467) | `t`, `a` (source's `m`), `M_F` | README `a⌊n/t⌋ + ⌊n/ℓt⌋ + ⌊n/ℓ²t⌋ + …`; source the same for `ℓ > 2`, `ℓ`-subgroup of `GL_n(ℂ)`, traces in `k` | agrees; all terms 0 iff `t > n` | none |
| Check 1: `v_ℓ(minkowskiBound n) = M_ℚ(n, ℓ)` | `n < 40`, odd primes `ℓ < 60` | 0 mismatches; `minkowskiBound 0..4 = 1, 2, 24, 48, 5760`; source line 466 says the two agree | true | none |
| Check 2: companion of `Φ_ℓ` has order `ℓ` in `GL_{ℓ−1}(ℚ)` | `ℓ = 3, 5, 7, 11, 13` | orders 3, 5, 7, 11, 13; `t = ℓ − 1 = n` | true; `t ≥ n` would be false | none |
| Route of 10.2a | char 0 vs char `ℓ` | char 0: `Φ_ℓ(1) = ℓ ≠ 0`, `deg f = t ≤ n`; char `ℓ`: Jordan block, minimal polynomial `(X−1)²` | sound over `F ⊆ ℂ`; two inputs unlisted | C02 |
| Consumer clause, HermitianFormsAndLattices §5.2 (c), (e) | `main` (= this head) vs the head of #3027 | (c) cites 10.2 (lines 1819, 1839, 1867); (e) cites no section of this roadmap here, §10.2a at #3027 (its lines 2323, 4558) | (c) true; (e) ahead of the consumer | C01 |
| Instance of 3.7 (`Quotient.inductionOn`) | elaboration | exit 0, 53 `sorry` warnings, no other warning | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.2a (Check 1) | FiniteGroupInvariants 10.2 (`minkowskiBound`) | yes, this README | yes: exponent `∑_k ⌊n/(ℓ^k(ℓ−1))⌋`, `k` from 0 in `Suggested.lean` | internal |
| Downstream consumers | HermitianFormsAndLattices §5.2 (c) | yes, on `main` | yes: cites 10.2, `card_dvd_minkowskiBound` | consumer, not supplier |
| Downstream consumers | HermitianFormsAndLattices §5.2 (e) | yes, on `main` | no: own route, no citation of this roadmap | C01 |

- Source locators checked against the text: 3 (serre-bounds §2.2 notation and Theorem 2′, p. 9, lines 436–467; the remark on `k = ℚ`, line 466; the values of `M(n)`, checked by computation against 10.2's Check).
- Mathlib declarations opened at the pin: `Polynomial.cyclotomic_prime_mul_X_sub_one` (`RingTheory/Polynomial/Cyclotomic/Basic.lean`), `Matrix.minpoly_dvd_charpoly` (`LinearAlgebra/Matrix/Charpoly/Minpoly.lean`), `Matrix.charpoly_natDegree_eq_dim` (`LinearAlgebra/Matrix/Charpoly/Coeff.lean`), `minpoly.eq_of_irreducible_of_monic` (`FieldTheory/Minpoly/Field.lean`), `IntermediateField.adjoin.finrank` (`FieldTheory/IntermediateField/Adjoin/Basic.lean`), and for C02 `eval_one_cyclotomic_prime`, `isRoot_cyclotomic_iff`, `X_pow_sub_one_separable_iff`; all exist with the statements used. Tau Ceti: the two declarations of C03.
- Cross-roadmap references resolved: 3 (HermitianFormsAndLattices §5.2 on `main` and at the head of #3027; InductionRestriction's Scope section for C03). 10.2a's *Needs:* cites Mathlib only.
- Dependency check: `depcheck: 39 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and nothing else. No declaration is added, removed or retyped. The automatic checks all passed.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered; one section added (10.2a), no existing id changed. Nothing outside the pull request's own folders changes.
- Seeded sample: none of 0.5, 0.6, 1.3, 3.6, 4.1, 5.1, 5.3, 6.1, 6.2, 6.4, 7.1, 7.2, 7.5, 9.3, 10.4 lies in changed or affected text. The README flags no locator as unverified.
- Pull request text: the bullet "FiniteGroupInvariants (1): elements of order `ℓ` in `GL_n` over a number field" and "The five `Suggested.lean` files that change or are new compile" agree with the head (five such files; this one compiles). No headline, declaration or supplier is removed or added.

Downstream use: HermitianFormsAndLattices §5.2 (e) as a corollary of 10.2a, 4 clauses: number field `E ⊆ ℂ` → 10.2a's `F`; prime `ℓ > n + 1` (odd when `n ≥ 1`; `n = 0` trivial) → 10.2a's `ℓ`; `[E(ζ_ℓ):E] = ℓ − 1` for `ℓ` unramified in `E` → the consumer's own argument; `ℓ − 1 > n` → 10.2a's hypothesis `t > n`.

Overlap check: read OddOrderTheorem, InductionRestriction and PolynomialGaloisGroupsPartIII (the list by results and headings is empty), the consumer HermitianFormsAndLattices, and a search of `main` and all open heads for Schur's bound and for elements of order `ℓ` in `GL_n`; nothing shared. CommutingMatricesAndSchursBound (open) is about commutative subalgebras, another theorem. HermitianFormsAndLattices §5.2 (e) on `main` states a special case for its own use; 10.2a is owned here. Only #3027 carries the same section, at the same lines.

Source independence: changed passages only; 5 passages compared (10.2a's restatement of Theorem 2′ and its notation, its route against Serre's proof sketch, Check 1 against line 466, Check 2, the references entry) with 1 source (serre-bounds); nothing shared beyond the formula for `M_F` and at most four consecutive words of the theorem's statement. Largest share not recounted (serre-bounds, isaacs and curtis-reiner-1962 lead); contents not compared, because the change adds, removes and reorders no layer.

Research link: 10.2a is the vanishing case of Schur's 1905 bound for finite `ℓ`-subgroups with traces in a number field, which generalises Minkowski's 1887 bound (10.2), as Serre (2007, §§1–2) presents both; Layer 10 continues to Jordan's theorem and Collins (2007). Rests on the README's Layer 10 and on serre-bounds §2.2.

Scope: mainstream mathematics — the added section states the vanishing case of Schur's bound: Serre, in *Group Representation Theory*, EPFL Press, 2007, pp. 405–450 (read from the first page of arXiv:1011.0346v1), citing Schur, Sitz. Preuss. Akad. Wiss. Berlin 1905, 77–91. No source by the pull request's author.

## Not verifiable

- none

## Source issues

- **Misprint** in serre-bounds at the proof of Theorem 2, §2.1, printed p. 9: the source bounds `v_ℓ(N)` strictly by `d + v_ℓ(d!)`; it should be a non-strict bound, with equality at `n = ℓ − 1` for a cyclic group of order `ℓ` (`N = ℓ`, `d = 1`); affects nothing.

## For the human reviewers

- **Merge order.** #3027 adds the same 10.2a and is the only place where HermitianFormsAndLattices cites it (its README, lines 2323 and 4558). The consumer clause of C01 becomes true when that revision of HermitianFormsAndLattices merges.
