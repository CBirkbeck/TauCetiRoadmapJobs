# Review of MatroidIntersectionCohomology (pull request #5479 at 69335ae)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, none of them a false stated result for `IH(M)` itself. The folder has no `Suggested.lean`; the ordinary pushforward `A(M/F) ⊗ A(M|F) → A(M)` that defines the ordinary companion modules in §2.1 is neither constructed in Layer 1 nor stated by the cited supplier section; and §2.2 asserts the Hodge package for the `IH∘` and ordinary companions without stating their definitions, degrees or Lefschetz classes, where the one class the section names makes hard Lefschetz for `IH∘` false. There are two small corrections and two format notes. Every statement about `C(M)`, `H(M)`, `IH(M)`, `P_M` and `Z_M` that I checked agrees with the sources at the cited locators. Three points are left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and the targeted build has no module to build

`TauCetiRoadmap/MatroidIntersectionCohomology/` holds only `README.md` and `metadata.toml`. A roadmap's Lean file is where its headline theorems are stated against the pinned libraries, or where its module docstring says which headline is not statable and which carrier it lacks; without the file neither is recorded, and `lake build TauCetiRoadmap.MatroidIntersectionCohomology.Suggested` has nothing to build.

Something is statable. I wrote the augmented quotient of §1.1 in a separate test file on Mathlib carriers only (`MvPolynomial (ProperFlat M ⊕ E) ℚ` with `ProperFlat M := {F : Set E // M.IsFlat F ∧ F ≠ M.E}`, the ideal spanned by the three families of §1.1, and the quotient), with `y_i² = 0` for `[M.Loopless]` as a test statement; it elaborates at the pins with `sorry` the only warning, importing `Mathlib.Combinatorics.Matroid.Loop`, `Mathlib.RingTheory.MvPolynomial.Basic` and `Mathlib.RingTheory.Ideal.Quotient.Operations`. MatroidHodgeTheory's `Suggested.lean` on main states its hard Lefschetz and Hodge–Riemann targets on the ordinary quotient written the same way.

The smallest repair: add `Suggested.lean` with the module docstring in the usual form. State the headlines that are statable on that quotient (for instance the vanishing of `C^k` for `k > d` and the injectivity of `H(M) → C(M)` of §1.1, or the Poincaré duality of §1.3 on monomial-degree spans as MatroidHodgeTheory does), and name in the docstring those that are not, with the missing carrier: the equalities of §3.2 and the nonnegativity of `P_M` lack a Lean carrier for `P_M` (MatroidKazhdanLusztigPolynomials has no Lean file either), and the package of §2.2 lacks the recursively defined `IH(M)`.

## R02 (P2) — The ordinary pushforward `ψ_F : A(M/F) ⊗ A(M|F) → A(M)` that §2.1 uses to define `IHord` and `Jord` has no owner

§2.1 defines `IHord` "as the orthogonal complement of the sum over nonempty proper F of psi_F(Jord(M/F) tensor A(M|F))" (line 113). §1.2 constructs two pairs of maps only, both out of the augmented ring (`C(M) → A(M/F) ⊗ C(M|F)` and `C(M) → C(M/F)`), and ends "Keep the two Gysin constructions … distinct" (line 81). The sources have three: BHM20 Propositions 2.20–2.22 and BHMPW Definition 2.8, Proposition 2.9, Lemma 2.10 and Proposition 2.11 (BHMPW line 622–651) are the ordinary pair, which is the one §2.1 needs. §1.2's own source line covers BHM20 Propositions 2.17–2.25, so the range is cited while the construction is absent, and its *Needs:* says only "ordinary minor maps/PD".

The supplier table gives "Ordinary Chow ring, degree and minor/flip interfaces" to MatroidZetaFunctions §2.2. That section constructs the ring, its Poincaré duality, and the order-filter pullback and Gysin maps of a matroidal flip (AHK §6); it states no map between `A(M)` and `A(M/F) ⊗ A(M|F)`. The nearest statements on main are in MatroidHodgeTheory §1.3: the ring isomorphism `A*(star(e_F)) ≅ A*(M|F) ⊗ A*(M/F)`, the surjective pullback `p_e`, and the degree identity `deg_star(b) = deg(x_e·a)`. Those give the ordinary pullback, not the pushforward, its module-homomorphism law, `ψ_F ∘ φ_F = x_F·`, its injectivity, or `deg_M ∘ ψ_F = deg ⊗ deg`.

The smallest repair: add the ordinary pair to §1.2 as a third construction for nonempty proper `F` (the pullback consumed from MatroidHodgeTheory §1.3, the pushforward and its four laws stated here, BHM20 Propositions 2.20–2.22), list it in §2.1's *Needs:*, and include the ordinary cases of the nested and incomparable compatibilities (BHMPW Lemmas 2.16–2.18, which §3.5–3.7 of the source use for the orthogonality of the summands).

## R03 (P2) — §2.2 asserts the Hodge package for `IH∘` and the ordinary companions without stating it, and the only Lefschetz class it names makes hard Lefschetz for `IH∘` false

§2.2 says "Prove the canonical direct-sum decompositions, no-socle, PD, HL and HR for augmented, IHcircle and ordinary companions" (line 139), then states degrees, class and no-socle range for `IH` alone. `IH∘`, `H∘`, the marked-element module and `H_i` are named in §2.1 ("Define the IHcircle and marked-element ordinary companions needed in the induction", line 126) but never defined, so ten of the fifteen statements of BHMPW Theorem 3.17 are present only as a pointer to the source.

The omitted hypotheses are not routine. BHMPW Definitions 3.15–3.16 state HL and HR for `IH∘` for `y − εx_∅` with some `ε > 0` depending on the positive combination `y`, not for `y`. With `y` alone the statement fails: for any `M` of rank 3, `Jord(M)⁰ = ℚ`, so `x_∅ = ψ_∅(1)` lies in `IH∘(M)¹` (the summands over all proper flats are mutually orthogonal, BHMPW Proposition 3.7), and `y·x_∅ = 0` because `y_i x_∅ = 0` for every `i`; multiplication by `y^(3−2) : IH∘¹ → IH∘²` is not injective. A reader who applies the section's "ell is a strictly positive combination of rank-one y_F" to `IH∘` proves a false target. Likewise the ordinary no-socle range is `2k ≤ d − 2`, not `2k ≤ d`, and its PD, HL and HR are of degree `d − 1` with respect to `β`.

The smallest repair: in §2.1 define `H∘` (generated by the `y_i` and `x_∅`), `IH∘` (the complement of the sum over nonempty proper `F`, for `E` nonempty) and, if the marked-element statements are kept as targets, `H_i` and its module (BHMPW Definitions 3.3–3.4); in §2.2 add one sentence per family giving the decomposition, the socle range, the duality degree and the Lefschetz class, as Definitions 3.9 and 3.13–3.16 give them.

## C01 — Four supplier rows and the *Needs:* lines name suppliers without the section that states what is used

The table gives "degree" of the ordinary Chow ring to MatroidZetaFunctions §2.2; on main the normalised degree map (1 on every maximal-flag monomial) is MatroidHodgeTheory §3.1, and MatroidZetaFunctions §2.2 states only the perfect pairing. "Minor comparisons" of characteristic polynomials is given to TuttePolynomialAndArrangements §§2.1–2.2; §2.1 states the Whitney and flat-lattice forms and single-element deletion–contraction, §2.2 is broken circuits, and the identification of the flats of `(M|G)/F` with the interval `[F,G]` that `χ_[F,G]` in §3.1 needs is in the conventions of MatroidKazhdanLusztigPolynomials. MatroidHodgeTheory and MobiusFunctionsOfLattices are cited with no section (what is used is MatroidHodgeTheory §2.2 for ordinary HL and HR and §3.1 for the degree; the cancellation `Σ_(F≤H) μ(F,H) = δ` is Mathlib's `IncidenceAlgebra.sum_Icc_mu_left`). The *Needs:* lines then say "the finite matroid and ordinary Chow suppliers", "ordinary Hodge foundations", "ordinary PD". Naming the section in each place lets an implementer open the statement relied on.

## C02 — §1.2 does not say for which flats the second pair of maps is constructed, and §3.1 needs it at `F = E`

The paragraph before it fixes "each proper F"; the second paragraph (line 77) names no range. BHMPW Definition 2.12 constructs `C(M) → C(M/F)` for every flat, and the isomorphism `y_F·IH(M) ≅ IH(M/F)[−rk F]` behind §3.1 (BHMPW Lemma 6.2(1)) is used for every nonempty flat including `E`, where `M/E` has rank zero and the term is `ℚ[−d]`, the top coefficient of `Z_M`. Say "for every flat F, E included" in §1.2.

## N01 — The closing paragraph of "Acceptance and limits" narrates the submission

"This submission is a roadmap specification. No native implementation or Lean proof is included. … a complete line-by-line audit of all 95 pages of BHMPW is not claimed" (lines 216–220) describes the state of a pull request, not the mathematics; a reader a year on cannot use it. The same holds for "do not copy the source's unqualified zero-composition sentence" in §1.2, which could say instead that BHM20 Proposition 2.24 states the vanishing without the restriction to nonempty `F`.

## N02 — Locator labels and display formulas

"Lemmas3.5–3.7" includes Proposition 3.7 and "Definitions3.1–3.4" includes Convention 3.2; several locators lack the space after the label ("Lemma2.9", "Propositions2.8/2.10/2.15", "Theorem3.17"). The display formulas stand as plain one-space-indented lines, so `x_F x_G` and `m^k IH/m^(k+1)IH` render as running text with markdown emphasis at risk; inline code spans or indented code blocks would keep them intact.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 augmented ring, degree | `E = ∅`; rank 1 on one element | `E=∅`: no generators, `C=ℚ`. Rank 1: `ℚ[y,x_∅]/(y−x_∅, y·x_∅)=ℚ[y]/(y²)`, dims (1,1), `deg(y_E)=deg(x_∅)=1` | agrees with BHM20 §1.2, Def. 2.12 | none |
| 1.1 `H → C` injective, product rule | `U_(2,3)` | `H` dims (1,3,1); `C` dims (1,4,1); `y_F y_G = y_E` for distinct atoms (ranks add), `y_F² = 0` | agrees with BHM20 Def. 2.14, Prop. 2.15 | none |
| 1.2 pullback/pushforward, tensor order | `F = ∅`; rank `F > 0` | target `A(M/F)⊗C(M|F)` = source's `CH(M_F)⊗CH(M^F)` (underlined first); `F=∅`: second pair identity; `φψ = φ(y_F)· = 0` iff `rk F > 0` | README right; BHM20 Prop. 2.24 unrestricted (source issue) | C02 |
| 1.2 ordinary pair | used in 2.1 | BHM20 Props 2.20–2.22 exist; README constructs 2 of 3 pairs; MatroidZetaFunctions §2.2 has flip maps only | unowned | R02 |
| 1.3 deletion decomposition | `E = {i}` (coloop) | `S_i = ∅` (∅ not a proper subset of ∅); `C = ℚ ⊕ x_∅ℚ = ℚ ⊕ ℚy`, dims (1,1) | agrees with BHM20 Thm 1.2 (D2) | none |
| 1.3 augmented PD/HL/HR | degrees | PD `C^k × C^(d−k)`, `k ≤ d/2`; ordinary `k < d/2`, degree `d−1` | agrees with BHM20 Thm 1.3(4)–(6) | none |
| 2.1 `Jord`, `IHord` | rank 1, 2, 3 | rank 1: `2k ≥ −1`, `β·IH^(−1) = 0`, `Jord=0`; rank 2: `Jord=ℚ`; rank 3: `Jord⁰=ℚ`, `Jord¹=β·IHord⁰`; boundary `2k=d−2` gives `β⁰` | agrees with BHMPW Def. 3.1 | none |
| 2.1 `IH(M)` | rank 1; `U_(2,3)` | rank 1: `IH=C`, dims (1,1). `U_(2,3)`: only `ψ_∅(1)=x_∅` removed, `IH` dims (1,3,1) `= H` | agrees with BHMPW Def. 3.4 | none |
| 2.2 package for `IH` | rank 1; `E=∅` | rank 1: `soc⁰ = {a : ya=0} = 0`; `E=∅`: `soc⁰=ℚ≠0`, NS fails as README says | agrees with Thm 3.17, Rem. 3.18, Thm 1.5 | none |
| 2.2 package for `IH∘`, ordinary | rank 3, class `y` | `x_∅ ∈ IH∘¹`, `y·x_∅ = 0`: HL with `y` fails; source uses `y − εx_∅`; ordinary NS range `2k ≤ d−2` | README silent | R03 |
| 2.2 quotient bound from NS + PD | `k` with `2k ≥ d` | dual of `(IH/mIH)^k` is `soc^(d−k)`, `d−k ≤ d/2`, zero | agrees with BHMPW §12.3, Prop. 1.6 | none |
| 3.1 filtration isomorphism | `U_(3,4)` | `Hilb(IH)=1+6t+6t²+t³`; right side `(1+2t) + 4t·1 + 6t²·1 + t³` | equal; agrees with Prop. 1.7 | none |
| 3.1 `Σ_(F≤G) χ_[F,G] = t^(rk G)` | `U_(2,3)`, `G=E` | `(t²−3t+2) + 3(t−1) + 1 = t²` | true | none |
| 3.1 `rev_d Z = Z` from EPW recursion | general | `rev(t^(rk F)P_(M/F)) = Σ_(G≥F) χ_[F,G]P_(M/G)`; sum over `F` gives `Σ_G t^(rk G)P_(M/G)` | true; uniqueness is BV20 Lemma 2.1, Thm 2.2 | none |
| 3.2 `P_M`, `Z_M` as graded dimensions | `E=∅`; rank 1; `U_(3,4)` | `E=∅`: 1, 1. Rank 1: `P=1`, `Z=1+t`. `U_(3,4)`: `IH¹/(mIH)¹` has dim `6−4=2`, `P=1+2t` | agrees with BHMPW Thm 1.8, MatroidKazhdanLusztigPolynomials control | none |
| `Suggested.lean` | folder listing; test quotient | file absent; augmented quotient elaborates at the pins | not present | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions table | MatroidOptimization (no section) | on main | yes, in general | no section named (C01) |
| Conventions table, 3.1 | TuttePolynomialAndArrangements §§2.1–2.2 | on main | χ and flat-lattice form yes; interval-minor comparison no | C01 |
| Conventions table, 3.1 | MobiusFunctionsOfLattices (no section) | on main | cancellation is Mathlib `IncidenceAlgebra.sum_Icc_mu_left` | C01 |
| Conventions table, 1.1, 1.2, 2.1 | MatroidZetaFunctions §2.2 | on main | ring and PD yes; normalised degree no; minor pushforward no | R02, C01 |
| Conventions table, 1.3, 2.2 | MatroidHodgeTheory (no section) | on main | HL/HR in §2.2, degree in §3.1 | C01 |
| Conventions table, 3.1, 3.2 | MatroidKazhdanLusztigPolynomials §1.2 | open pull request, head 7e90b29 | yes: rank zero, `2i ≥ d` vanishing, recursion, invariance | named in the description |

Downstream use: nonnegativity of the coefficients of `P_M` for every finite loopless `M` (README §3.2, BHMPW Theorem 1.2(1)), 5 clauses: finite loopless matroid → Mathlib `Matroid`, `Matroid.Loopless`; `P_M` → MatroidKazhdanLusztigPolynomials §1.2 (no Lean carrier); `IH(M)` → §2.1; `m`, `IH/mIH` → §1.1, §2.2; coefficient equality → §§3.1–3.2. In Lean: not written (R01).

Downstream use: PD, HL, HR for `IH(M)` (README §2.2, BHMPW Theorem 1.5), 4 clauses: `C(M)`, degree → §1.1 (statable, test quotient elaborates); `IH(M)` → §2.1 through `Jord`, which rests on the ordinary pushforward → no provider (R02); class `ℓ` → §2.2; induction companions → §2.2 unstated (R03).

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (ordinary Chow ring: MatroidZetaFunctions; ordinary HL/HR: MatroidHodgeTheory; `P_M` and the inverse family: MatroidKazhdanLusztigPolynomials; `Z_M`, `C(M)`, `H(M)`, `IH(M)`: this roadmap only).

Source independence: 12 passages compared with 3 sources (BHM20, BHMPW, BV20), none shared beyond formulas; largest share BHMPW, 21 of 34 locators; contents compared with BHMPW: independent (Layer 1 is BHM20 §§1–4, Layer 2 is BHMPW §3 with §§5–12, Layer 3 is BHMPW §1.2 and §12.3 with BV20; the order ring → maps → modules → filtration is forced by the *Needs:* lines).

Research link: Layers 2–3 are the Kähler package for `IH(M)` and the nonnegativity of matroid Kazhdan–Lusztig polynomials of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §1.1–1.2 as read and the README's references.

- Source locators checked against the text: 31 (BHM20 13, BHMPW 16, BV20 2), all at the cited numbers; BHMPW pp. 7–8 are the printed pages.
- Library declarations opened at the pin: `Matroid.IsFlat` (Mathlib/Combinatorics/Matroid/Closure.lean), `Matroid.Loopless` (Mathlib/Combinatorics/Matroid/Loop.lean), `IncidenceAlgebra.sum_Icc_mu_left` and `sum_Icc_mu_right` (Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean); no matroid Chow ring, characteristic polynomial or Kazhdan–Lusztig polynomial in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: 6 (table above).
- Duplication search over main and the open roadmap pull requests for the augmented Chow ring, the graded Möbius algebra, top-heavy and the two source titles: this roadmap only.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failure, the missing `Suggested.lean` (R01). No change outside the folder.
- Elaboration: no file to elaborate; the test quotient elaborated with `sorry` the only warning.
- Title and description read against the head: nothing contradicted; the description says the roadmap is added, that no Lean is included, and names the open supplier.

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3, where Lemma 2.1 and Theorem 2.2 are in §2.2; the journal's numbering was not compared. BHMPW cites the same result as [BV20, Theorem 2.2].
- EPW §2: not cited by any layer statement; fetched (arXiv:1412.7408v2) but compared only through BHMPW's footnote on the restriction/contraction notation.

## Source issues

- **Error** in BHM20 at Proposition 2.24, printed p. 23: the source says the pullback after the pushforward along `C(M/F) → C(M)` is zero for the closure `F` of any independent set; it should be zero when `F` is nonempty and the identity when `F = ∅`; affects nothing.

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) credits two AI tools for drafting and source review; the description calls the roadmap a prose-only specification with no Lean file (see R01).
- Scope: both main sources are cited as arXiv v2 preprints (README lines 224–227); whether published versions exist with the same numbering was not checked.
- Dependency: MatroidKazhdanLusztigPolynomials §1.2, which supplies `P_M`, is an open pull request by the same author and is not yet in the merge order; this roadmap cannot merge before it.
