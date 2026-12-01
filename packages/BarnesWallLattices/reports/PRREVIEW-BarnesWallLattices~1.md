# Review of BarnesWallLattices (pull request #3380 at 4c04b14)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every one of the eleven statements was recomputed in small cases (Gram determinants, divisibility, the dual matrix, minima and minimal-vector counts, all affine bijections for `n ≤ 3`, the `E₈` Gram data, the lists at radius `N/2`, the subspace vectors of 3.4), every route was re-derived, and every locator into the two sources was read at its place; all agree with the text. There are no small corrections and one format note. Nothing is left for a human to decide beyond the final approval; one fact about the public Lean development the README describes is recorded for the human reviewers.

## N01 — Stray runs of spaces inside three code spans

In the small-radii step of 3.3 (README lines 331–332) the radii read `1/2 −   δ` and `1/2 −   ε`, and in the prior-formalization paragraph (line 429) the inclusion reads `⊆   ℚ^(2^l)`, each with three spaces; a single space is meant.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `φ` identities | `2 = (1−i)φ`, `φ² = 2i`, `conj φ = −iφ` | `(1−i)(1+i) = 2`; `(1+i)² = 2i`; `−i(1+i) = 1−i` | true | none |
| 1.1 squaring construction | `n → n+1` for `n = 0..3`, 30 random pairs and 30 random lattice vectors each way, membership by triangular solve in the span | every `(u, u+φv)` in the span; every span vector has `u` and `(w₁−w₀)/φ` in `BW_n` | true | none |
| 1.2 basis and determinant | `n = 0..4`, exact integer determinant of the `2N × 2N` Gram matrix | `1, 4, 256, 2²⁴, 2⁶⁴` against `2^(n·2ⁿ)`: equal | true | none |
| 1.3 divisibility | `n = 0..4`: all generator pairs, 40 random vectors; gcd of norms | `φⁿ` divides every product; norm gcd `1, 2, 4, 4, 8` against claimed `–, 2, 4, 4, 8`; `n = 0` gives norm `1` | true, sharp | none |
| 1.4 minimum | `n = 0..2` by enumeration in the span, `n = 3` through 1.1 from the 2401 vectors of `BW_2` of norm `≤ 8` | least norms `1, 2, 4, 8`; minimal vectors `4, 24, 240, 4320`; none shorter | true | none |
| 1.5 dual | `n = 0` by hand (`Re y, Im y ∈ ℤ` iff `y ∈ ℤ[i]`); matrix `A = Re h(φ⁻ⁿb_j, b_k)` for `n = 0..4` | `A` integral, `det A = 1` in all five cases | true | none |
| 2.1 affine symmetries | all `2, 24, 1344` affine bijections for `n = 1, 2, 3` on all generators; both generator formulas by hand; a transposition of two points at `n = 3` | every image in `BW_n`; the non-affine transposition sends `g_{0}` outside `BW_3` | true; the hypothesis matters | none |
| 2.2 `BW_2 ≅ E₈` | half the Gram matrix of 1.2 at `n = 2`; minimum; Tau Ceti's `typeE₈RootLattice` (Cartan Gram, norm 2) | integer entries, even diagonal, `det = 1`; minimum `4/2 = 2`; `240` minimal vectors on both sides | true; normalisation right | none |
| 3.1 Johnson-type bound | `d < 0`, `d = 0`, `ι` empty, `ε > 1/2`, `d = 0` in the second claim; the lemma in dimension `m = 0, 1` | `d<0`: empty list; `d=0`: at most `1 ≤ 4|ι|`; `ι` empty: `1 > 0`; `d=0, ε=1`: `1 > 1/2`; lemma gives `0, 2` | true as stated; both Checks true | none |
| 3.2 radius `N/2` | `BW_n ∩ {0,1,i,φ}^X` for `n = 0..3` by enumeration | `4, 8, 16, 32` against `2^(n+2)` | true | none |
| 3.3 upper bound | `n = 0`; `ε > 1`; `ε ∈ (4/5, 1]`; each recurrence constant | `n=0`: `≤ 4`; `ε>1`: empty; `24²(2/3)¹⁶ ≈ 0.877 < 1`; `13·0.8¹⁵ ≈ 0.457 ≤ 1`; `80+32 ≤ 2304`; `η₁` bounds `5/12, 7/16, 3/4−ε/2, 1/2−ε/4` | true; agrees with the source's proof | none |
| 3.4 lower bound | `ε = 1`, `ε = 2⁻ⁿ`, `n = 0`, `ε > 1`; `φ^k 𝟙_H` for all subspaces, `n ≤ 4` | `ε=1`: `2⁻ⁿ ≤ 1`; `ε=2⁻ⁿ`: `1 ≤ 1`; `ε>1` fails (empty list), so `ε ≤ 1` is needed; subspace counts `1,7,7,1` (`n=3`), `1,15,35,15,1` (`n=4`) `≥ 2^(k(n−k))`; `φ^(k−1)𝟙_H` never in `BW_n` | true | none |
| Layer 2 Example (`T` of Fact 3.1) | `w = (u, u+φv)` | `T w = (φu+iv, −iv) = (a, a+φb)` with `b = −u−φv`; `T² = (φ²/4)·2 = i` | true | none |
| Layer 3 Example (`n = 3`, `ε = 1/4`) | `k`, distance, bound | `k = 1`; `2·(4−1) = 6 = (3/4)·8`; `7` hyperplanes; bound `2^(1·1) = 2` | true | none |

- Source locators checked against the text: 13 into Grigorescu–Peikert (Definition 1.1, the generator matrix, the minimum, footnote 1, Lemma 1.7, Lemmas 2.1, 2.3, 2.5, 2.6, Corollary 2.4, Theorems 1.2 and 1.3 with proofs, Fact 3.1) and 3 into Nebe–Rains–Sloane (Theorem 2.2, the remark on `E₈`, Proposition 5.3); all at the stated printed pages.
- Library declarations opened at the pin: 11. Mathlib: `GaussianInt.toComplex` (`NumberTheory/Zsqrtd/GaussianInt.lean:68`), `GaussianInt.toComplex_injective` (`:123`), `Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec` (`LinearAlgebra/Matrix/Transvection.lean:674`), `AffineEquiv.linear` (`LinearAlgebra/AffineSpace/AffineEquiv.lean:50`). Tau Ceti, under `LinearAlgebra/IntegralLattice/`: `ofGramMatrix` (`Basic.lean:281`), `isEven_iff_forall_norm` (`Even.lean:87`), `isUnimodular_iff_natAbs_gramDet_eq_one` (`Unimodular.lean:204`), `IsPosDef.nonempty_isometry_typeE₈RootLattice_of_isEven` (`PosDef/SmallRankUnimodular.lean:407`), `Isometry.map_app` and `Isometry.carrierEquiv` (`Isometry/Basic.lean:115, 280`), `typeE₈RootLattice` (`RootLattice/TypeE/Basic.lean:676`), `kissingNumber_typeE₈RootLattice` (`RootLattice/TypeE/Roots.lean:119`); each with the hypotheses the README gives.
- Cross-roadmap citations resolved: none are made; the README consumes only Mathlib and Tau Ceti.
- Duplication by object: neither pinned library mentions Barnes–Wall lattices, a Johnson-type bound for Euclidean point sets, or the bound `2m` on vectors with pairwise nonpositive inner products; no roadmap on main or open head mentions Barnes–Wall lattices or list decoding of lattices (BoundsOnCodes on main excludes list decoding and Reed–Muller codes).
- Overlap check: read LatticePackingsAndPerfectForms, Rank24LatticeConstructions, SphericalCodesAndKissingNumbers; nothing shared.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 warnings, one per theorem); the 15 elaborated types were compared with the README statements and agree, with no lost binder. One-tactic probe (`rfl`, `simp`, `decide`) on a copy of the file: none of the 11 theorems closes. All 11 headline theorems of the README are stated; none is declared not statable.
- Automatic checks: all passed on this head.

Source independence: 16 locators and 6 further passages (the routes of 1.3, 1.5, 2.1, 3.1, 3.3 and the module docstring) compared with 2 sources, none shared beyond two attributed phrases of 12 and 4 words; largest share Grigorescu–Peikert, 13 of 16 locators; contents compared with Grigorescu–Peikert: independent (Layers 1 and 2 have no counterpart in its sections; the order 3.1, 3.3, 3.4 is forced by the `*Needs:*` lines of 3.3 and 3.4).

Research link: Layer 3 states the combinatorial theorems of Grigorescu–Peikert (2012) on list decoding Barnes–Wall lattices; Layers 1 and 2 are the invariants and symmetries studied by Barnes–Wall (1959) and Nebe–Rains–Sloane (2001). Rests on the README's references and both sources as read.

## Not verifiable

- The README's description of the second file of the public Lean development (`BWGroup.lean`: `isExtraspecial_pauli`, `two_modular`, `unimodular`, `even_unimodular_three`) was not opened; only the declaration list of `BarnesWall.lean` at the stated commit was read (it contains `isBasis_lat`, `isBasis_lat'`, `bw_parts`, `bw_group`, `sharp_lat` and no `sorry`).
- Barnes–Wall (1959) is cited only through the two works above and was not read.

## Source issues

- **Misprint** in Grigorescu–Peikert (arXiv:1112.1994v2) at footnote 1, printed page 3: the source says the fundamental volume equals the determinant of the generator matrix `W`, namely `2^(nN/2)`; it should be the squared modulus of that determinant, since `det W = φ^(nN/2)` has modulus `2^(nN/4)`; affects nothing.
- **Error** in Grigorescu–Peikert (arXiv:1112.1994v2) at Fact 2.8(2), printed page 9: the source says the displayed product with its factor `2^d` counts subspaces of dimension `n − d` and strictly exceeds `2^(d(n−d))`; it should be the count of affine subspaces (linear ones omit the factor `2^d`), with `≥` since equality holds at `d = 0`; affects nothing.

## For the human reviewers

- **Licence.** The README (Scope and ownership, "Prior formalization") describes anthropics/formal-math, Apache-2.0. Its `BarnesWall.lean` works in `ℚ(√2)^(2^l)`; no declaration of `Suggested.lean` shares a name or statement with the list read from that file.
