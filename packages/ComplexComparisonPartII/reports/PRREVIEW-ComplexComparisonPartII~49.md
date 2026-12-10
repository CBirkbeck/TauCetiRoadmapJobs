# Review of ComplexComparisonPartII (pull request #4811 at 858b07d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 47 changed lines since `5255483`. It covers the new §C5.8 (Griffiths's residue description of the Hodge filtration of a smooth projective hypersurface), its four Checks, the added consumer and reference lines, the sections C5.8 cites, Batyrev–Cox at the cited locator, the build and the dependency check. For `ℙ^(m+1)`, the statement of C5.8 and its Checks are correct. However, C5.8 credits Batyrev–Cox with a toric generality that fails in the middle degree (R01). Its statement and route also rest on a Gysin map, a residue sequence along a smooth divisor and Bott's vanishing, and none of the sections it cites provides them (R02). Two small corrections, three format notes and one question for the author follow; nothing is left for the human reviewers to decide.

## R01 (P2) — Batyrev–Cox prove the isomorphism for toric varieties only outside the middle degree, where they prove an exact sequence instead

Two kinds of reader are misled. One who takes the toric generality from this sentence gets a false statement. One who checks the `ℙ^(m+1)` case against Theorem 10.13 alone finds no isomorphism when `m` is odd and `q = (m+1)/2`. The plane-cubic Check's degree-3 piece is such a case.

C5.8 (lines 3842–3844) says that "Batyrev–Cox prove it for quasi-smooth ample hypersurfaces of complete simplicial toric varieties, of which `ℙ^(m+1)` is one (BC, Theorem 10.13, PDF p. 34)". BC Theorem 10.13 (p. 34) gives `R(f)_((d−p)β−β₀) ≅ PH^(p,d−1−p)(X)` only for `p ≠ d/2 − 1`, with `d = dim P`. For `p = d/2 − 1` it gives instead the exact sequence `0 → H^(d−2)(P) → H^d(P) → R(f)_((d/2+1)β−β₀) → PH^(d/2−1,d/2)(X) → 0`. Remark 10.14 adds that the extra term vanishes when `∪[X] : H^(d−2)(P) → H^d(P)` is bijective, as on (weighted) projective space.

A counterexample in the toric generality: take a smooth curve `X` of bidegree `(2,2)` in `P = ℙ¹×ℙ¹`, of genus 1. Here `d = 2` and `p = 0`, which is the middle degree; in C5.8's indexing `m = 1`, `q = 1`. The eight products `x_k ∂f/∂x_i` and `y_l ∂f/∂y_j` lie in the 9-dimensional `S_(2,2)`. They span at most 7 dimensions, because `Σ x_i ∂f/∂x_i = 2f = Σ y_j ∂f/∂y_j`. So `dim R(f)_(2,2) ≥ 2`, while `PH^(0,1)(X) = H^(0,1)(X)` is a line. On `ℙ^(m+1)` with `m` odd, the map `∪[X] : H^(m−1) → H^(m+1)` is multiplication by `d` on a line, so C5.8's own statement stands.

A repair: "Batyrev–Cox prove it for quasi-smooth ample hypersurfaces of complete simplicial toric varieties outside the middle degree, where they give an exact sequence whose extra term vanishes on `ℙ^(m+1)` (BC, Theorem 10.13 and Remark 10.14, p. 34)". The consumer's README already gives the locator Remark 10.14, in MordellLawrenceVenkateshPartII §8.6.

## R02 (P2) — C5.8 uses a Gysin map, the residue sequence of a smooth divisor and Bott's vanishing, and none of the sections it cites provides them

Without them, an implementer cannot write the statement, because the primitive part is defined through a Gysin map that no section owns. Nor can they follow the route, because two of its steps rest on results that no section owns. For one of those steps the `*Needs:*` line names `CanonicalLogExtension`, which does not state the result.

- **The statement.** The statement defines `H^m(X, ℂ)_prim` as the kernel of "the Gysin map `H^m(X, ℂ) → H^(m+2)(ℙ^(m+1), ℂ)`" (line 3836) and takes "the Poincaré residue" of a cohomology class. This README states neither, except for curves: C5.7's `curveResidueLocalization`, in the setting of `CurveLogComplex`. C5.5's `logAnalytification` (lines 3386–3387) fixes only the local convention `Res_z(dlog z ∧ η) = η|_(z=0)`.
- **The residue sequence.** The route (lines 3845–3849) uses "the logarithmic de Rham complex along the smooth divisor `X` of `CanonicalLogExtension` and its residue sequence" to obtain the Gysin sequence. C5.6's `CanonicalLogExtension` (line 3649) constructs Deligne's extension of a local system and states no residue sequence. The logarithmic complex itself is C5.5's `LogDeRham`. CrystallineCohomology CR.5.1 defines residues only on semistable charts.
- **Bott's vanishing.** The route (line 3850) uses "Bott's vanishing of `H^i(ℙ^(m+1), Ω^j(k))` for `i, k > 0`". No roadmap on `main` or in an open pull request states it. CrystallineCohomology states only the untwisted `H^q(ℙⁿ, Ω^p)`, and neither pinned library has it.

The smallest repair has three parts.

1. In the `*Needs:*` line, cite `LogDeRham` and `logAnalytification` for the logarithmic complex.
2. State the smooth-divisor form of `curveResidueLocalization`, in C5.8 or in a unit right after it: for a smooth divisor `D` of a smooth projective `X`, the sequence `0 → Ω^•_X → Ω^•_X(log D) → Ω^(•−1)_D → 0` is exact, and under `properDeRhamBetti` its connecting map is the Gysin map up to the factor `2πi`. Define the Gysin map through Poincaré duality (AlgebraicTopology §6.4), or define the primitive part as the kernel of cup product with the hyperplane class.
3. State Bott's vanishing as an input of C5.8, derived from the algebraic Euler sequence and from the cohomology of `O(n)` on `ℙ^N` (AlgebraicModuliForArithmeticGeometry §1.2, `projectiveSpaceCechComparison`), and cite both in the `*Needs:*` line.

Layer C5's Dependencies already name both of those roadmaps.

## C01 — The description does not say that this pull request adds §C5.8 to ComplexComparisonPartII

The "New sections" table has 23 rows and omits ComplexComparisonPartII, and the opening bullet speaks of "New sections in 23 supplier roadmaps". The description never says that this roadmap, which is on `main`, gains a section. Nor does it say that MordellLawrenceVenkateshPartII §8.6 cites the new section in place of `gap:griffiths-residue-hodge-filtration`. A repair: add the row "ComplexComparisonPartII | §C5.8" and make the count 24. Then add one sentence: "In MordellLawrenceVenkateshPartII, §8.6 cites the new ComplexComparisonPartII §C5.8 (Griffiths's residue description of the Hodge filtration of a smooth hypersurface) in place of `gap:griffiths-residue-hodge-filtration`."

## C02 — The build guide and the Layer C5 introduction still describe C5 as seven parts ending with C5.7

Lines 80–84 ("C5 is the de Rham layer, in seven parts: …") and lines 2173–2177 ("Its seven parts are: … (C5.7)") both list C5.1–C5.7. A reader of either overview does not learn that C5 now ends with Griffiths's residue description. A supplier addition keeps old lines as they stand, so the fix belongs to the next revision of this roadmap: "eight parts", with "Griffiths's residue description of the Hodge filtration of a hypersurface (C5.8)" added to each list.

## N01 — Untouched text: `Suggested.lean`, line 167, uses `contMDiff_subtype_val`, which the pinned Mathlib deprecates in favour of `contMDiff_subtypeVal`; the file elaborates with this warning beside the `sorry` warnings.

## N02 — In the quadric Check (lines 3866–3868), "as the cohomology of an odd-dimensional quadric is" reads as if all cohomology vanished; "as the middle cohomology `H^m` of an odd-dimensional quadric is" says what is meant.

## N03 — C5.8 writes `F` both for the defining polynomial (`P·Ω₀/F^(q+1)`) and for the Hodge filtration (`F^(m−q)H^m(X, ℂ)_prim`) in one sentence (lines 3837–3839); another letter for one of them (Batyrev–Cox write `f` for the polynomial) removes the clash.

## Questions for the author

- PotentialAutomorphyDworkMotivesPartII on `main` declares `gap:griffiths-residue-hodge-filtration` against this roadmap as well (its contract under "From TauCetiRoadmap.ComplexComparisonPartII" and the *Needs:* line of its §2.1, on the cohomology of the Fermat hypersurface). Its contract has one more clause than C5.8 states: for a linear automorphism `g` with `F ∘ g = F`, the residue intertwines `g^*` with `P ↦ det(g)·(P ∘ g)`. That gap therefore stays open. Would you add the equivariance clause to C5.8, so that a later change can close that gap too? It follows from `g^*Ω₀ = det(g)·Ω₀` and the naturality of the residue. I did not raise this as a correction because this pull request does not touch that roadmap, and whether C5.8 should serve it is your decision.

## Verified sound

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| C5.8 isomorphism, quartic surface Check | `m = 2`, `d = 4`, `q = 0,1,2` | `(1+t+t²)⁴`: `t⁰,t⁴,t⁸` coefficients `1,19,1`; K3 primitive `h^(2,0), h^(1,1)−1, h^(0,2)` = `1,19,1` | agree | none |
| C5.8, plane cubic Check | `m = 1`, `d = 3`, degrees `0, 3` | `(1+t)³`: `1, 1`; genus-1 `h^(1,0) = h^(0,1) = 1`; degree 3 is BC's middle case | agree | R01 |
| C5.8, quadric Check | `d = 2`, `m = 1, 2` | degree `2q − m`; `m = 2`: `R_0 = ℂ` vs `h^(1,1)_prim = 2 − 1 = 1`; `m = 1`: both 0 | agree | N02 wording |
| C5.8, boundary `d = 1` | hyperplane `X ≅ ℙ^m` | degree `q − m − 1 < 0` for all `q ≤ m`; `H^m(ℙ^m)_prim = 0` | agree | none |
| C5.8, cubic surface | `m = 2`, `d = 3` | degrees `−1, 2, 5`; `(1+t)⁴`: `R_2 = 6`, `R_5 = 0`; `h^(1,1)_prim = 7 − 1 = 6`, `h^(2,0) = 0` | agree | none |
| C5.8, symmetry | general `m`, `d` | `deg(q) + deg(m−q) = (m+2)(d−2)` = socle degree of `R` | consistent with Hodge symmetry | none |
| Pole-order negative Check | `F^0` for `q = 0`, `d ≥ m+2` | `deg P = −m−2` forces `P = 0`; `h^(m,0) = dim S_(d−m−2) ≥ 1` | Check true | none |
| Route: forms on affine `U` | `m = 1`, `d = 3`, `k = 1` | `Γ(U, Ω^(m+1)) = ∪_k S_(kd−m−2)·Ω₀/F^k`; `k = 1`: constants, residue gives holomorphic 1-form | agree | none |
| Route: `H^(m+1)(ℙ) → H^(m+1)(U)` vanishes | `m` even; `m` odd | even: `H^(m+1)(ℙ) = 0`; odd: `h^((m+1)/2) = d⁻¹·i_*(h_X^((m−1)/2))` restricts to 0 | true | none |
| Route: pole reduction | BC Lemma 10.7, `k = q ≥ 1`; `q = 0` | `A∂_iF·Ω₀/F^(q+1) ≡ q⁻¹∂_iA·Ω₀/F^q` mod exact; `J_(d−m−2) = 0` since `deg ∂_iF = d−1` | true | none |
| Route: Bott's vanishing | `N = 1`, `j = 1` | `Ω¹(k) = O(k−2)`, `H¹ = 0` for `k ≥ 1` | true; no provider | R02 |
| "BC prove it for toric varieties" | `ℙ¹×ℙ¹`, bidegree `(2,2)`, `p = 0` | `dim R_(2,2) ≥ 9 − 7 = 2` vs `dim PH^(0,1) = 1` | false off `ℙ` | R01 |
| BC locator | Theorem 10.13 | BC lines 1341–1346, page marker 34, printed footer 34; middle case exact sequence only; Remark 10.14 lines 1347–1352 | locator right, scope overclaimed | R01 |
| Primitive part via Gysin vs BC Def. 10.9 | quartic surface | `ker(H²(X) → H⁴(ℙ³))` dim `22 − 1 = 21`; `coker(H²(ℙ³) → H²(X))` dim 21 | agree | none |
| Consumer line (4546) | MordellLawrenceVenkateshPartII §8.6 at head | its route takes `m = n−1`, `q = p`: `(p+1)d − n − 1 = (q+1)d − m − 2` | agree | none |
| Reference line (5511) | arXiv:alg-geom/9306011v1 | title page: Batyrev, Cox, *On the Hodge Structure of Projective Hypersurfaces in Toric Varieties*, 25 Jun 1993 | agree | none |

### Supplier and internal citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C5.8 | ComplexComparisonPartII `properPureHodge` (C5.3) | yes, line 2863 | yes: form-degree Hodge filtration on `H^n` of smooth proper `X` | used for `X` and `ℙ^(m+1)` |
| C5.8 | ComplexComparisonPartII `regularSingularDeRhamComparison` (C5.6) | yes, line 3729 | yes, for `(O_U, d)` and `Ω^•(log X) ≃ Rj_*ℂ` | residue 0 is not a positive integer |
| C5.8 | ComplexComparisonPartII `CanonicalLogExtension` (C5.6) | yes, line 3649 | no: Deligne extension of a local system; no residue sequence | R02 |
| C5.8 | ComplexComparisonPartII `properDeRhamBetti` (C5.1) | yes, line 2432 | yes | none |
| C5.8 statement | a Gysin map `H^m(X) → H^(m+2)(ℙ^(m+1))` | not cited | — | R02 |
| C5.8 route | residue sequence of a smooth divisor and the Gysin sequence | not cited; curves only in C5.7 | — | R02 |
| C5.8 route | Bott's vanishing | not cited; stated nowhere | — | R02 |
| Downstream line 4546 | MordellLawrenceVenkateshPartII §8.6 | yes, head line 2387 | yes: its route and *Needs:* cite §C5.8 | on `main` |

- Source locators checked against the text: 6 (BC Theorem 10.6, Lemma 10.7, Definition 10.9, Proposition 10.11, Theorem 10.13, Remark 10.14; BC lines 1237–1352). None of the worker's 15 seeded sample targets lies in the changed passages (all are at README lines 1202–4384, outside 3831–3872, 4546–4547 and 5511–5513), so none was checked in this review of the change. The README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `MvPolynomial.pderiv` (`Mathlib/Algebra/MvPolynomial/PDeriv.lean`); Mathlib `contMDiff_subtypeVal` and its deprecated alias `contMDiff_subtype_val` (`Mathlib/Geometry/Manifold/ContMDiff/Basic.lean`). There is no Bott vanishing or algebraic Euler sequence in pinned Mathlib or Tau Ceti; Tau Ceti's `Geometry/Manifold/Projectivization/MFDeriv.lean` is the manifold one.
- Cross-roadmap citations resolved: 9. These are MordellLawrenceVenkateshPartII §8.6 and its supplier contract (head); PotentialAutomorphyDworkMotivesPartII's same-slug contract (`main`); CrystallineCohomology CR.5.1 and its projective-space Hodge cohomology; AlgebraicModuliForArithmeticGeometry §1.2; AlgebraicTopology §6.4; CharacteristicClasses 7.3; EtaleCohomologyFoundations §F.6. Internally, C5.1, C5.3, C5.5, C5.6 and C5.7 were resolved.
- Record: the diff has 47 insertions and 0 deletions; all 8 layers of the merge-base README are present with the same titles; C5.8 is the next free id at the end of Layer C5, before its Examples and Dependencies, and has no record line.
- Automatic checks: the build flagged one warning other than `sorry`, the deprecated alias at untouched `Suggested.lean` line 167 (N01). The note about the bare `import Mathlib` is not raised.
- Elaboration: `lake env lean` on `Suggested.lean` gives 4 `sorry` warnings and 1 deprecation warning, with no errors. The pull request changes no Lean file, and the four elaborated signatures match the merge base.
- Dependency check output: `depcheck: 31 roadmaps, 148 edges, 0 problem(s)`.
- Downstream use: MordellLawrenceVenkateshPartII §8.6's primitive Hodge numbers of a smooth degree-`d` hypersurface in `ℙⁿ`, 5 clauses. Hypersurface with `n ≥ 2`, `d ≥ 2` → C5.8 with `m = n−1`. Jacobian graded pieces → C5.8. `h^(p,q)_prim = dim gr_F` → C5.8 with C5.3 `properPureHodge`. Hodge symmetry → C5.3. Hilbert series → Mathlib `RingTheory.Sequence.IsRegular`. C5.8's own inputs: see R02.

Overlap check: read ComplexKahlerGeometry (on `main` and at the head of #3027), Hyperfunctions and EtaleCohomologyFoundations. None states Griffiths's residue theorem, Bott's vanishing or a Betti Gysin sequence; EtaleCohomologyFoundations §F.6 has étale Gysin maps of smooth pairs with finite coefficients, which C5.8 does not use. Nothing is shared. No other open pull request adds a ComplexComparisonPartII §C5.8: the `C5.8` in HodgeTateAndCanonicalSubgroups is DiamondEtaleCohomology's.

Source independence: changed passages only; 8 passages compared with 1 source (the C5.8 statement, its route, 4 Checks, the consumer line and the reference line, against BC §10). Nothing is shared beyond formulas and standard names. The largest share among the changed passages is BC, 2 of 2 locators. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer C5's de Rham–Betti and Hodge comparisons (Grothendieck 1966; Deligne 1968, 1970) feed Lawrence–Venkatesh, *Diophantine problems and p-adic period mappings*. C5.8 gives the hypersurface Hodge numbers behind LV (10.6) via MordellLawrenceVenkateshPartII §8.6. Caraiani–Scholze (arXiv:1511.02418) use C5.6's Riemann–Hilbert. Basis: the README's Downstream consumers, C5.6 and the consumer's README.

## Not verifiable

- none

## Source issues

- **Misprint** in BC (Batyrev–Cox, arXiv:alg-geom/9306011v1) at the proof of Proposition 10.11, p. 33: the source says that the primitive part is the kernel of the Gysin map from `H^(d−1)(X)` to `H^(d−1)(P)`; it should be the Gysin map to `H^(d+1)(P)`, as diagram (16) with `i = d − 1` gives; affects nothing.

## For the human reviewers

- none
