# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 9ec6e91)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 761 changed lines since `d1266a8`. Layer 0 was read in full, its new and changed statements recomputed (the Fricke–Klein presentation of the invariants of triples with its `GL₂` form, the multilinear Cayley–Hamilton identity at `n = 2`, §0.8's commutator traces in centralizers, the four-matrix identity of §0.5), and every citation of SchurWeyl Layer 10 resolved at that roadmap's open head; all the mathematics holds. One finding: the presentation of the invariants of triples, the one theorem of Layer 0 that is not a polynomial identity, is statable at the pins and is not in `Suggested.lean`, whose docstring says it cannot be stated. There are two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The Fricke–Klein presentation of §0.3 is statable at the pins, but `Suggested.lean` does not state it and its docstring says it cannot be stated

The overview, §0.3 and the ownership list all give this as a result of the layer ("in characteristic zero this Fricke–Klein relation generates all relations among the seven traces of a triple"), and it is the only statement of Layer 0 whose proof is more than an identity in the entries; without it the acceptance test does not test the one theorem this revision adds. The module docstring of `Suggested.lean` (lines 34–36) says it "needs the generic triple, a SchurWeyl carrier, and is not stated". It does not need it: over a field of characteristic zero the `K`-points of `SL₂³` are Zariski dense, so the relation half is a statement about `SL(2, K)` and `MvPolynomial (Fin 7) K` alone. This elaborates against the pinned Mathlib, with `sorry` the only warning:

```lean
noncomputable def frickeKlein (K : Type) [Field K] : MvPolynomial (Fin 7) K :=
  X 6 ^ 2 - (X 0 * X 5 + X 1 * X 4 + X 2 * X 3 - X 0 * X 1 * X 2) * X 6 +
    (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2 + X 3 ^ 2 + X 4 ^ 2 + X 5 ^ 2 - X 0 * X 1 * X 3 -
      X 0 * X 2 * X 4 - X 1 * X 2 * X 5 + X 3 * X 4 * X 5 - 4)
theorem frickeKlein_dvd_iff (K : Type) [Field K] [CharZero K] (p : MvPolynomial (Fin 7) K) :
    frickeKlein K ∣ p ↔ ∀ A B C : SL(2, K),
      eval ![A.1.trace, B.1.trace, C.1.trace, (A * B).1.trace, (A * C).1.trace, (B * C).1.trace,
        (A * B * C).1.trace] p = 0 := by
  sorry
```

(variables in the order `x_1, x_2, x_3, x_12, x_13, x_23, x_123`). The smallest change: state the relation half in this or an equivalent form (with `trSL`), and correct the docstring. The generation half can be written the same way on points (a polynomial in the twelve entries invariant under conjugation by `GL₂(K)` agrees on `SL₂(K)³` with a polynomial in the seven traces); if it is left out, the docstring should say that it is the generation half that is not stated, and why.

## C01 — The presentation of §0.3 and its `GL₂` form carry "Horowitz1972; Magnus1980" with no locator, and the Goldman locator given covers only the two root identities

A reader cannot find where the cited texts state that the single relation generates the ideal, nor the product formula with determinants. Goldman2009 §5.1, equations (5.1.1)–(5.1.2) (line 343), are the Sum and Product Relations for `SL(2, ℂ)`; the statement that the character ring is the quotient by the one polynomial is in its introduction and in §5.1 around (5.1.3)–(5.1.4) and Proposition 5.1.1 (Goldman2009 lines 207–212, 2529–2531, 2565–2580), over `ℂ` and for `SL₂` only. The `GL₂` product formula is not in Goldman; I verified it by computation (200 random triples in `M₂(𝔽_p)`, `p = 1000003`: both sides equal in 200 of 200). Give the theorem or page for Horowitz1972 and Magnus1980, or cite Goldman at the places above for the `SL₂` presentation and say that the `GL₂` form and the passage from `ℂ` to a field of characteristic zero are what the proof sketch gives.

## C02 — The proof sketch of the presentation takes `dim SL₂³//SL₂ = 6` from "the generic stabilizer of a triple is the centre", an input no layer, supplier or pinned declaration provides

The step (line 354) needs the dimension of an affine quotient in terms of generic orbits, which the `*Needs:*` line does not list. The line does list Mathlib's `AlgebraicIndependent`, which the sketch never uses, and that gives the elementary route: the six functions `x_1, …, x_23` are algebraically independent on `SL₂³` (the map to `𝔸⁶` is onto: Goldman2009, Proposition 5.1.1), so the kernel of `K[x_1, …, x_123] → O(SL₂³)` is a prime meeting `K[x_1, …, x_23]` in zero, hence of height at most one, and it contains the irreducible Fricke–Klein polynomial. Replace the sentence on the generic stabilizer by this, or name the supplier of the dimension formula. The last Check of §0.3 ("larger than `dim SL₂³//SL₂ = 6`") uses the same number and may stay as it is.

## N01 — The supplier contract "From TauCetiRoadmap.RepresentationTheory/SchurWeyl" narrates the merge

Line 2755 reads "Layer 10, added by that roadmap's open revision, which merges first". "Layer 10:" alone is timeless; the order of merging belongs in the description, which already states it.

## N02 — Untouched text: `README.md` §1.3, line 711, still gives the locator "Definition 1.1.1 and the paragraph after it"

The other citations of the same place say "the remark after it"; the same wording would do here.

## Previous findings

- N01 of the previous review — not repaired, in untouched text the change does not affect: line 711 still reads "Definition 1.1.1 and the paragraph after it" (N02 above).
- The previous review had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.1 multilinear Cayley–Hamilton at `n = 2` | 200 random pairs in `M₂(𝔽_p)`, `p = 1000003` | `AB + BA = tr B·A + tr A·B + (tr AB − tr A tr B)·1` in 200 of 200; by hand from `det(A+B) − det A − det B = tr A tr B − tr AB` | holds | none |
| §0.3 sum and product (`SL₂`) | 200 random triples in `SL₂(𝔽_p)`; Check triple | product identity 200 of 200; Check: `13 = 8+8+9−12`, `42 = 58−60+48−4` | holds | none |
| §0.3 `GL₂` product formula with determinants | 200 random triples in `M₂(𝔽_p)` | `tr ABC · tr ACB` equals the eleven-term right side in 200 of 200; sum formula 200 of 200 (no determinants) | holds | C01 (locator) |
| §0.3 presentation: generation | SchurWeyl §10.6, §10.7 at open head | Sibirskii generators `tr X_i, tr X_i², tr X_iX_j, tr X_1X_2X_3`; `tr X² = tr(X)² − 2` on `SL₂` leaves seven | holds | none |
| §0.3 presentation: irreducibility | `(x_1,…,x_23) = (0,0,0,2,2,2)` | `P = 0`, `Q = 4+4+4+8−4 = 16`, `P² − 4Q = −64 < 0`; top-degree part of `P² − 4Q` is `(x_1x_2x_3)²`, degree 6 against `deg Q = 3` | holds | none |
| §0.3 presentation: height one | dimension count | 7 generators, kernel a nonzero prime; height one needs six independent traces or `dim = 9 − 3` | holds; route input unowned | C02 |
| §0.3 presentation in Lean | scratch statement on `SL(2, K)` points | elaborates at the pins, `sorry` the only warning; needs `[Field K] [CharZero K]` only | statable, absent | R01 |
| §0.4 `Aⁿ = S_{n−1}A − S_{n−2}` (sample) | MPvL equation (10); Check `D = [[2,1],[1,1]]` | source: `M^j = f_j M − f_{j−1}`, `f_j = S_{j−1}`; `D³ = 8D − 3 = [[13,8],[8,5]]` | holds; locator right | none |
| §0.5 items 1–3 (sample) | Goldman Theorem A, §2.2, §5.7; four-matrix identity on 200 random quadruples in `SL₂(𝔽_p)` | `2 tr ABCD` equals the twelve-term expression with `−t₁₃t₂₄` in 200 of 200; with the printed `t₁₃t₂t₂₄` the term has degree 3 in a degree-4 identity | holds; locators right | none |
| §0.5 new sentences | SchurWeyl §10.9 item 3, item 5; §10.7 | item 3: integer polynomial in traces of positive words and `σ_j`; at `n = 2` on `SL₂`, `σ_2 = 1`; `N(2) = 3` | cited correctly | none |
| §0.6 adjoint trace (sample) | 200 random `G ∈ GL₂(𝔽_p)`; SchurWeyl §10.11 item 2 | trace of `X ↦ GXG⁻¹` on `M₂` equals `tr G · tr G⁻¹` in 200 of 200; Check `G = [[2,1],[0,3]]`: `25/6 − 1 = 19/6` | holds | none |
| §0.8 determinant of `α + βg` | 200 random `g ∈ SL₂(𝔽_p)`, `α, β` | `det = α² + αβc + β²` in 200 of 200 | holds | none |
| §0.8 `tr⁅a, λ⁆ = 2 + β²(x² + y² + c² − cxy − 4)` | 200 random cases (scaled to `det λ ≠ 1`); Check over `ℤ`; `β = 0` | `(tr⁅a,λ⁆ − 2) det λ = β²(…)` in 200 of 200; Check: `λ = [[−1,1],[1,−2]]`, `det 1`, `y = 4`, both sides `3`; `β = 0` gives `2` | holds | none |
| §0.8 centralizer claim and Checks | `g = 1`; `g = [[1,1],[0,1]]` over `ℤ` | `g = 1`: centralizer all of `SL₂`, `R + Rg = R`; unipotent: `[[1,n],[0,1]] = (1−n) + n g` | holds | none |
| `trSL_commutatorElement_of_eq_add_smul` | `#check`; one-tactic probe | binders `R`, `[CommRing R]`, `a g l`, `α β`, `h` present; `simp [trSL, h]` and `rfl` do not close it | not padding | none |
| §0.7 (unchanged since the previous review) | as recomputed there | rows of the previous review stand | holds | none |

- Source locators checked against the text: Goldman2009 Theorem A, (2.1.1), (2.2.1)–(2.2.8), Theorem 2.2.1, (5.1.1)–(5.1.3), §5.7 (Goldman2009 lines 97, 389–407, 486, 2549–2580, 3340–3348); MacasiebPetersenVanLuijk2011 equation (10), Propositions 2.2, 3.7, 3.8 (lines 358, 731–745, 756); Vogt1889 n° 1–4 (lines 94, 161, 235, 338).
- Seeded sample: §§0.4, 0.5, 0.6 lie in the changed passages and were checked as above; the other sampled targets lie in untouched text the change does not affect. No locator of the README is flagged as unverified.
- Library declarations opened at the pins: Mathlib `Matrix.discr` (`LinearAlgebra/Matrix/Charpoly/Disc.lean`), `Matrix.discr_fin_two`, `AlgebraicIndependent`, `Ideal.Quotient.mkₐ`, `Matrix.GeneralLinearGroup.center_eq_range_scalar`, `Matrix.ProjGenLinGroup`, `Polynomial.Chebyshev.C_eq_two_mul_T_comp_half_mul_X`, `S_eval_two`, `C_two_mul_real_cos`; Tau Ceti `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two`, `trace_commutatorElement_sub_two_fin_two`, `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`, `Matrix.pow_add_two_fin_two` (`TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.lean`), `Matrix.adjugate_fin_two_eq_trace_smul_one_sub` (`TauCeti/LinearAlgebra/Matrix/Adjugate/FinTwo.lean`).
- Cross-roadmap citations resolved: SchurWeyl §§10.3–10.11 at its open head `e12bd4d` (§10.6 trace generation for `SL_n^g`; §10.7 `N(2) = 3` and Sibirskii; §10.9 items 1–3 and 5; §10.11 items 1–2), each saying what Layer 0 cites it for. That head names SurfaceGroupCharacterVarieties §§4.1, 7.2 only to identify the quotient and has no supplier contract from this roadmap: no cycle. It assigns the Fricke presentation, Horowitz's reduction and commutator traces in centralizers to Layer 0 here.
- Record: the README at the merge base has 7 layers; the head keeps all of them with their titles and adds Layer 0; no heading and no Lean declaration of the base is removed.
- Automatic checks: all passed. Dependency check: `depcheck: 49 roadmaps, 240 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 warnings, all ``declaration uses `sorry` ``, no error. The elaborated types of the 45 declarations were compared with the README; none lost a binder.
- Pull request text: title and description read against the head: a revision adding Layer 0, 21 declarations added, none removed, SchurWeyl Layer 10 named as the supplier still open; every sentence agrees with the head.
- Downstream use: the Fricke–Klein presentation, 4 clauses: characteristic-zero field → Mathlib `CharZero`; seven traces of a triple → `trSL` and §0.3; generation → SchurWeyl §§10.6, 10.7; relation ideal principal → §0.3 (Lean statement absent: R01). Downstream use: §0.8's formula, 3 clauses: `λ = α + βg` → hypothesis `h`; traces → `trSL`; centralizer description → SchurWeyl §10.11 item 1.

Overlap check: read SchurWeyl, GeometricTopologyPartII and TanglesLongKnotsAndSatellites (open heads) and MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh (main; they share nothing with Layer 0). Invariant theory of matrix tuples for general `n`, the multilinear Cayley–Hamilton identity, centralizers with invertible discriminant and the adjoint trace on `M_n`: owner SchurWeyl Layer 10, cited here. The explicit rank-two results (Fricke–Klein presentation, Horowitz's reduction, Chebyshev powers, double-twist identities, commutator traces in centralizers): owner this roadmap, as SchurWeyl's scope section says. Riley's normal form and polynomial: TanglesLongKnotsAndSatellites; character curves: GeometricTopologyPartII.

Source independence: changed passages only. 9 passages compared with 3 sources (Goldman2009, MacasiebPetersenVanLuijk2011, Vogt1889), none shared beyond formulas; largest share Goldman2009, 9 of 22 locators in Layer 0; contents compared with Goldman2009 (§§2–5): independent (its §2.2 feeds §§0.1, 0.2 and 0.5, its §5.1 and §5.7 feed §§0.3 and 0.5; §§0.4, 0.6, 0.7, 0.8 have no counterpart there). Horowitz1972 and Magnus1980 were not read.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889, Fricke–Klein, Horowitz 1972 and Magnus 1980, surveyed by Goldman 2009 for trace coordinates on Fricke spaces, as the rank-two case of Procesi's invariant theory of matrix tuples; §0.7 follows Macasieb–Petersen–van Luijk 2011 on double twist knots. Rests on the README and the three sources read.

## Not verifiable

- Horowitz1972 and Magnus1980, cited in §0.3 for the presentation of the invariants of triples: neither is recorded with a readable text and neither carries a locator; the statement was checked against Goldman2009 §5.1 and by computation instead.
- The attributions "Fricke–Vogt" and "Horowitz" in the overview and §0.5 carry no locator of their own.

## Source issues

- **Misprint** in Goldman2009 at §5.7, the displayed identity for `2 t₁₂₃₄` (arXiv v1, p. 77): the source says the eighth term is `t₁₃ t₂ t₂₄`; it should be `t₁₃ t₂₄`; affects nothing.

## For the human reviewers

- none
