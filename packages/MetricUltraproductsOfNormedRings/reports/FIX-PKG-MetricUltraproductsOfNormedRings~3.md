# FIX-PKG-MetricUltraproductsOfNormedRings~3

The review `REV-PKG-MetricUltraproductsOfNormedRings~2` has three findings (F01, F02 and F03, all
P2), two small corrections (C01, C02) and one format note (N01). All three findings and both
corrections are applied, and so is the format note. Only `README.md` and `sources.toml` changed.
`Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — applied

§2.2 "Over a normed field `k`", the Layer 4 head "a normed field `k`" and §4.1
`NormedAlgebra k A` → `k` a seminormed commutative ring with `‖1‖ ≤ 1` (Conventions), algebras
being `Algebra k A` with `IsBoundedSMul k A`; `NormedAlgebra` is kept for a normed field. New §4.1
Check: `k = ℤ`, `A = ℤ_p`.

**Verification of the finding.** The finding is right. Mathlib's `NormedAlgebra` asks for
`[NormedField 𝕜]` (`Mathlib/Analysis/Normed/Module/Basic.lean:271`). The filed conventions fix `k`
as a seminormed commutative ring with `‖1‖ ≤ 1`, and the filed §2(b) and §5 use that `k`.

**The repair, at every occurrence:**
- **Conventions.** A new bullet, *Scalars*, fixes `k` as the filed text does, with Mathlib's form
  (`SeminormedCommRing`, and `Algebra k A` with `IsBoundedSMul k A`). It says that over a normed
  field the two are bundled as `NormedAlgebra k A`. The universe bullet now says "the ring of
  scalars".
- **§2.2, Algebras.**
  - Stated for that `k`: the algebra map is `c ↦ [(c·1_{A_i})]`, a family bounded by
    `‖c‖ sup_i ‖1_{A_i}‖`, and `‖c·ξ‖ ≤ ‖c‖‖ξ‖`. Complete factors give a complete product.
  - The normed-field case keeps `NormedSpace` and `NormedAlgebra`.
  - The formal paragraph now cites Tau Ceti `TwoSidedIdeal.Quotient.algebra`
    (`TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean:379`, for `[CommSemiring R] [Ring A]
    [Algebra R A]`), and `TwoSidedIdeal.Quotient.normedAlgebra` over a normed field.
  - The *Needs* line adds Mathlib `SeminormedCommRing` and `Algebra`, and Tau Ceti
    `TwoSidedIdeal.Quotient.algebra`.
- **Layer 4 head.** It now reads "`k` is a seminormed commutative ring with `‖1‖ ≤ 1`
  (Conventions), for instance `ℤ` with the absolute value or a normed field".
- **§4.1.**
  - A structure is now `SeminormedRing A`, `Algebra k A` and `IsBoundedSMul k A`, with
    `NormedAlgebra k A` when `k` is a normed field.
  - The sentence on operator norms is kept for a nontrivially normed field, as the review asks.
    It now adds that `LinearMap.mkContinuous` works over any ring of scalars
    (`Mathlib/Analysis/Normed/Operator/ContinuousLinearMap.lean:56`), while the operator norm
    needs a `NontriviallyNormedField` (`Mathlib/Analysis/Normed/Operator/Basic.lean:51`).
  - The *Needs* line adds `SeminormedCommRing`, `Algebra` and `IsBoundedSMul`.
- **Exact supplier contracts.** The Mathlib bullet adds `SeminormedCommRing`, `Algebra` and
  `IsBoundedSMul` (`Mathlib/Topology/MetricSpace/Algebra.lean:119`). The Tau Ceti bullet adds
  `TwoSidedIdeal.Quotient.algebra`.

**New Check (§4.1).** It works through the review's instance:
- With `k = ℤ`, every seminormed ring with `‖1‖ ≤ 1` is a `k`-algebra.
- For `A = ℤ_p` and `a_1 = p`, the word `2·a_1 + 1` has norm `1 ≤ b = 3`.
- `ℤ_p` is an algebra over no field: a field with a ring map to `ℤ_p` would embed in it, would have
  characteristic `0` and so would contain `ℚ`, but `1/p ∉ ℤ_p`.

**Routes.** None used that `k` is a field. The bounds of §4.1 use `‖c·x‖ ≤ ‖c‖‖x‖` and `‖1_A‖ ≤ 1`.
The operators of §4.2 are `k`-linear by §2.3. `Suggested.lean` states nothing over `k`, so it is
unchanged.

## F02 (P2) — applied

Absent → §3.1 API bullet *Exact norms pass*: if `r_i = ‖y_i‖` for `U`-most `i` with `(r_i)` bounded
on a member of `U`, then `‖[y]‖ = lim_U r_i` (`limsup_F r_i` along a proper `F`), so "every positive
real is a norm" passes for every `U`. Also §6.2(e), the same for value groups, and a §3.1 Check.

**Verification of the finding.** The finding is right. §6.2(b)–(c) assume countable
incompleteness and (d) is the case `ρ^ℤ`, so along a principal ultrafilter the README gave nothing.

**The repair:**
- **§3.1.**
  - The new API bullet, with the formal form: OAI26lib,
    Analysis/Nonarchimedean/Ultraproduct/Basic.lean (exists_norm_eq, the instance AllRadii;
    OAI26lib line 383 and line 388).
  - The *Needs* line is now §§1.2 and 1.3, because the class `[y]` of a family defined on a member
    of `U` is §1.3's. Layer 3 *Dependencies* now says that 3.1 uses 1.2 and 1.3.
- **§6.2(e).** For every `U`, a family bounded on a member of `U` with `lim_U ‖x_i‖ = r > 0` gives
  `r = ‖[x]‖ ∈ |K^×|`. So if every positive real is a norm at `U`-most indices, then
  `|K^×| = ℝ_{>0}`. One sentence says how this differs from (b).
- **New Check (§3.1).** Exact norms, not approximate ones:
  - for `E_i = ℚ` along a principal ultrafilter, `√2` is a limit of norms but not a norm;
  - along a nonprincipal ultrafilter on `ℕ`, rationals `y_i → √2` give `‖[y]‖ = √2`.

## F03 (P2) — applied

README: no Source clauses and `OAI26lib` only in References → each section the filed Source lines
cover now says where no printed source among the References states it, and names OAI26lib's file
and declarations, with the form proved. References lists every file. New source BBHU08
(uncertified). GLG22 now cited in §3.3.

**Verification of the finding.** The finding is right. Before this round `OAI26lib` occurred only in
References, and §§2.6, 3.3, 4.1–4.4, 6.1 and 6.3–6.5 had no source locator. I fetched the thirteen
OAI26lib files not yet in the cache at the recorded commit, through the sources service. I checked
every declaration named in the README by name in the fetched text. Each file line is the extraction
line minus 4.

**"No printed source" clauses.** They follow the filed list, each in the roadmap's own words:

| Filed clause | README section | Clause added |
|---|---|---|
| §4(a): the ultrametric inequality and power-multiplicativity | §2.5 | No printed source among the References states their passage |
| §4(c) | §2.6 | No printed source states (a) or (b) |
| §5(b) | §4.3 | None states the theorem for profiles; BBHU08 Theorem 5.8 is compared |
| §5(c) | §4.4 | None states these closure properties for classes of structures |
| §7(a) | §5.3 | FHS10 and BBHU08 (Definition 7.5, Proposition 7.6) compared; neither covers unbounded seminormed groups or filters |
| §8(d)(i), (i′) | §5.4 | None states the centre-nested conditions |
| §8(b)–(c) | §5.5 | None states (a) or (b) |
| §9(a) | §6.1 | None states the theorem |
| §10 | §§6.4, 6.5 | None states (a) or (b) of §6.4, or (a)–(d) of §6.5 |

Before writing the §6.1 clause I searched HL22 for "algebraically closed". Every passage is about
ACVF, residue fields, the fixed-point class with `F = ACF0` (HL22 line 699 to line 707) or
extensions of difference fields. None states that a metric ultraproduct of algebraically closed
fields is algebraically closed.

**OAI26lib paragraphs.** Each gives the file relative to `lean/OAI`, the declarations, and the
form, as the filed Source lines do. They are in:
- §§1.1, 1.3, 1.4 and 2.1;
- §§2.3–2.6;
- §§3.1, 3.2 and 3.4;
- §4.3;
- §§5.1 and 5.3–5.5;
- §§6.1–6.5.

Each locator was checked in the fetched file, for example:
- Map.lean has ofFamily at OAI26lib line 54, diagonal at line 74, map at line 102,
  Represents.isUnit at line 151 and Represents.isUnit_iff at line 162. The last asks for
  NormedCommRing, NormOneLeOne, IsUltrametricDist and HasSummableGeomSeries, the form §2.6 states.
- Completeness.lean has exists_diagonal at line 59, and sphericallyComplete_of_tendsto at line 126.
  The SphericallyComplete and CompleteSpace instances are at line 131 and line 134.
- AlgebraicClosure.lean has exists_root_boundedSubring at line 39, isAlgClosed at line 69 and
  allRadii_of_isAlgClosed at line 99. Its variables include `[∀ i, IsAlgClosed (K i)]`, hence
  "algebraically closed at every index" in §6.1.
- Profiles.lean has Bundle.yard at line 36, realize_filter at line 171 and compact at line 201.
  Model.lean has ModelCompact at line 109, and Bool.lean has lamp at line 65.
- Saturation/Diagonal.lean has Saturation at line 37 and ultrapowerDiagonal at line 233.
  Saturation/Ultrapower.lean has exists_metricUltrapower at line 130, HasNormApproximation at
  line 160 and IsMetricUltrapower.hasNormApproximation at line 168.
  Saturation/PBasis.lean has monomialBound at line 37 and IsMetricUltrapower.pBasis at line 87.
- PotentArc.lean has SpecializesPolynomialNorms at line 30. Frobenius/Completion.lean has
  IsPIndependent.coeff_bound at line 160. FieldExtensions.lean has
  exists_sphericallyComplete_isAlgClosed at line 78.

The README cites these by name only, never by line, so the locators stay stable, as the review
suggests. The names are written without backticks, as other packages cite this library, so the
gate does not read them as Lean names of the pinned libraries.

**§3.3**, which the review lists among the sections without a locator, is not on the filed list. The
filed §4 Source line names no source for inner products. I found one printed source: GLG22 uses the
case of the spaces `ℓ_2^(n_i)` along a countably incomplete ultrafilter (GLG22 line 567, proof of
Proposition 6.2, p. 12). §3.3 now cites it. I put no "no printed source" clause there, because the
HEI80 extraction is garbled OCR and I could not check that negative.

**Manifest.**
- `OAI26lib` `cited_for` is recomputed from the README: 1.1, 1.3, 1.4, 2.1, 2.3–2.6, 3.1, 3.2, 3.4,
  4.3, 5.1, 5.3–5.5 and 6.1–6.5.
- Its `locator` names every file that was read (450 characters). The declarations are not listed
  there, because the README names them in each section. Its `version_note` says that every file named
  was read at the commit.
- `GLG22` adds 3.3 to `cited_for` and the proof of Proposition 6.2 (p. 12) to its locator. The
  README entry in References has the same addition.
- Every `cited_for` list agrees with the README's citations; I recomputed them by script.

## Small corrections and the format note

- **C01 — applied, all four clauses:**
  - (i) §2.4: additive maps or module maps of norm at most `1` from one seminormed `A` induce
    `a ↦ [(f_i(a))]` of norm at most `1`, the composite of `Δ` with the §2.3 map (`C_i = 1`). In
    each case the induced map is norm preserving when `f_i` is for `F`-most `i`.
  - (ii) §4.4: the class with `‖1_A‖ = 1` is closed under reduced products along every proper
    filter.
  - (iii) §5.2: norm preserving additive maps with dense image give the same conclusion, hence
    `∏_F E_i ≅ ∏_F Ê_i`. Mathlib `UniformSpace.Completion`, `UniformSpace.Completion.norm_coe` and
    `UniformSpace.Completion.denseRange_coe` are added to *Needs* and to the contracts.
  - (iv) §6.4(a): every isometric `ι : K → L′` with an isometric isomorphism `θ` onto such a
    subfield and `θ ∘ ι = Δ` specialises, since `‖(ιP)(ξ)‖ = ‖(ΔP)(θ(ξ))‖`.
- **C02 — applied, with two citations left out.**
  - BBHU08 (*Model theory for metric structures*, LMS Lecture Note Ser. 350, 2008,
    doi:10.1017/CBO9780511735219.011) is a new source in References and the manifest, recorded as
    `uncertified` (`licence_class = "none"`). The publisher's copy is paywalled, the author's page
    timed out, and the text was not read.
  - It is cited by result number for the comparisons the filed text makes, at:
    - §1.4 (Proposition 5.3, complete factors);
    - §3.2 (Theorem 5.4, Łoś's theorem);
    - §4.3 (Theorem 5.8, compactness);
    - §5.3 (Definition 7.5, Proposition 7.6, saturation);
    - the Scope bullet on first-order statements.
  - Not carried: the filed citations of p. 24 (the diagonal) and p. 35 (countable incompleteness).
    They give only page numbers of an unread version, which I could not check, and §§2.4 and 5.1
    have verified sources for the same facts.
  - The spherical-completeness Scope bullet now names PadicFunctionalAnalysis §1.3,
    LocallyAnalyticDistributions §0.2 and EnhancedDerivedSheaves §E1.7 (finite freeness of saturated
    lattices over `TauCeti.SphericallyCompleteSpace`). I found each section on main.
- **N01 — applied.**
  - `FHS10` `cited_for` is now 3.2 and 5.3.
  - `HL22` keeps 6.3: §6.3(a) now cites it ("§6.2(c); HL22, Lemma 3.7(2), pp. 12–13, for the value
    group"), the citation the filed §9 makes. The README and the manifest agree.

## Adversarial pass on the changed statements

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| §2.2 algebras over `k` | `k = ℤ`; `A_n = ℝ` with norm `c_n\|·\|`, `c_n = 1` (even `n`), `2` (odd `n`); cofinite `F` | `‖3·1_{A_n}‖ = 3c_n ≤ 3·2 = ‖3‖ sup ‖1‖`; `‖[(3)]‖ = 6`; `‖3·[x]‖ = limsup 3c_n\|x_n\| = 3‖[x]‖` | holds with equality |
| §4.1 structure and bound | `k = ℤ`, `A = ℤ_p`, `a_1 = p`, word `2·a_1 + 1` | `b = 2·1 + 1 = 3`; value `2p + 1`; `p = 2`: `\|5\|_2 = 1`; `p = 3`: `\|7\|_3 = 1`; `‖a_1‖ = 1/p ≤ 1`, `‖1‖ = 1` | `1 ≤ 3`: a structure, as the Check says |
| Same, degenerate `k` | `k` the zero ring (`‖1‖ = 0 ≤ 1`) | a ring map `k → A` forces `1_A = 0`, so `A = 0`; every profile is `0` | consistent |
| Same, degenerate seminorm | `k = ℤ` with `‖n‖ = 0` for all `n` | `‖a‖ = ‖1·a‖ ≤ 0·‖a‖`, so every `A` has zero seminorm; `b(c·w) = 0` and `‖w(a)‖ = 0` | consistent |
| §3.1 exact norms | principal `U` at `i₀`, `r_(i₀) = 5` | `‖[y]‖ = 5 = lim_U r_i` | holds |
| Same, along a filter | `E_i = ℝ`, `y = (1, 2, 1, 2, …)`, cofinite `F`; `U` containing the evens | `limsup_F = 2 = ‖[y]‖`; `lim_U = 1 = ‖[y]‖` in `∏_U ℝ` | holds |
| Same, unbounded | `r_i = i`, nonprincipal `U` on `ℕ` | bounded on no member of `U`: the hypothesis fails, and no class exists | correctly excluded |
| §6.2(e) | `ℚ` with `\|·\|_p^(1/(i+1))`, `x_i = p^(−m_i)`, `m_i` the integer nearest `√2(i+1)` | `‖x_i‖ = p^(m_i/(i+1)) → p^(√2)`, bounded by `p^2`; so `p^(√2) ∈ \|K^×\|` | agrees with (b) along a countably incomplete `U` |
| Same | `K_i = ℝ`, principal `U` (the review's instance) | `x_i = r` gives `‖[x]‖ = r` for every `r > 0` | `\|K^×\| = ℝ_{>0}`, which (b)–(d) do not give |
| Same, discrete | `K_i = ℚ_p`, `x_i = p^(−2)` | `‖[x]‖ = p^2 ∈ p^ℤ` | agrees with (d) |
| C01(i) | `A = E_i = ℝ`, `f_i = (1 − 1/(i+1))·id`, cofinite `F` | `‖f_i‖ < 1` for all `i`, yet `‖[(f_i(a))]‖ = limsup (1 − 1/(i+1))\|a\| = \|a\|` | norm at most `1`; "norm preserving when `F`-most `f_i` are" is sufficient, not necessary, as stated |
| C01(ii) | `A_i` with `‖1‖ = 1`; proper `F` | `‖1‖ = limsup_F 1 = 1`; the zero algebra has `‖1‖ = 0` and is not in the class | holds |
| C01(iii) | `ℚ ⊂ ℝ` along the cofinite filter; seminormed `ℝ²` with `\|x\|` mapping to `ℝ` by `(x, y) ↦ x` | onto in both cases; the second is the Hausdorff completion, not injective, allowed because the map is only additive and norm preserving | holds; along a principal ultrafilter `∏ ℚ = ℚ ≠ ℝ` (§5.2 Check), so countable incompleteness is needed |
| C01(iv) | `θ = id`, `L′ = L ⊆ K^U` | reduces to the subfield case | holds |

## Checks run

- **Elaboration.** `lake env lean packages/MetricUltraproductsOfNormedRings/Suggested.lean`, run
  from the content checkout, exits 0. The only warnings are 11 `declaration uses 'sorry'`, at lines
  78, 85, 150, 165, 180, 197, 207, 218, 229, 245 and 257, and there are no errors. The file is
  unchanged, so the worker's elaborated signatures still apply: 17 declarations, no binder lost.
  No README statement with a Lean counterpart changed.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 66 roadmaps, 235 edges, 0 problem(s)
  ```

- **Sections check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
  sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations.** `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name
  that is found nowhere. It does not check names outside the roadmap repository, so I checked the
  new ones at the pins:
  - Mathlib `SeminormedCommRing` (`Mathlib/Analysis/Normed/Ring/Basic.lean:127`);
  - `IsBoundedSMul` (`Mathlib/Topology/MetricSpace/Algebra.lean:119`);
  - `NormedAlgebra` (`Mathlib/Analysis/Normed/Module/Basic.lean:271`);
  - `UniformSpace.Completion.norm_coe` (`Mathlib/Analysis/Normed/Group/Completion.lean:39`);
  - `UniformSpace.Completion.denseRange_coe` (`Mathlib/Topology/UniformSpace/Completion.lean:326`);
  - Tau Ceti `TwoSidedIdeal.Quotient.algebra` (`TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean:379`).
- **Manifest.** `sources.toml` parses, and every `cited_for` list matches the README's citations.
  No value is longer than 1000 characters or spans three lines. The longest locator is OAI26lib's,
  at 450 characters.
- **Hygiene.** The diff has no absolute or home path and no `line N` in the README or the
  manifest. No line I added exceeds 100 characters.

## For the maintainer

- No Lean name changed. `Suggested.lean`, `additions.json` (still `{"additions": []}`) and the
  `gaps` of `design/plan.json` are unchanged, and no supplier gap is involved.
- BBHU08 is `uncertified`, cited for comparisons only and never as the ground of a route. No
  `needs-references.toml` was filed. A maintainer with library access could certify it and check the
  two page-only citations left out (C02).
- The filed `‖1_k‖ ≤ 1` is kept as filed (F01). No route uses it: `IsBoundedSMul` with `c = 1` gives
  `‖a‖ ≤ ‖1_k‖‖a‖` and nothing more.
- OAI26lib declarations are cited unbackticked by name, the form other packages use for this
  library.

## Beyond the filed text

- The §4.1 Check `k = ℤ`, `A = ℤ_p` (from the review's instance), and the §3.1 Check on exact norms
  (`ℚ`, `√2`).
- The `limsup_F` form of the exact-norm statement along proper filters (§3.1). §6.2(e) is stated for
  any family bounded on a member of `U`, not only for norms that are exact at each index.
- §5.2 for any norm preserving additive maps with dense image, of which completions are a case.
- The OAI26lib declaration names. The filed text gives file and line; the README gives file and
  declaration, as the review suggests.
- GLG22's case of §3.3 (`ℓ_2^(n_i)`, proof of Proposition 6.2).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Conventions (`k`) | Conventions; §§2.2, 4.1; Layer 4 head | same: a seminormed commutative ring with `‖1‖ ≤ 1`, the normed field as a case |
| §2(b) (algebras) | §2.2 | same: the algebra clause is over that `k` again |
| §3(b) (groups and modules) | §2.4 | same: contractive additive and module maps from one `A` added (C01) |
| §4(d), last sentence | §3.1 (API), §6.2(e) | same: exact norms pass for every `U`, and with them "every positive real is a norm" |
| §5 | §§4.1–4.4 | same: scalars restored; the class with `‖1‖ = 1` added (C01) |
| §8(e) (completions) | §5.2 | same: carried, through dense-image maps (C01) |
| §10(a) (isomorphic extensions) | §6.4(a) | same: carried (C01) |
| Source lines | §§1.1, 1.3, 1.4, 2.1, 2.3–2.6, 3.1–3.4, 4.3, 4.4, 5.1, 5.3–5.5, 6.1–6.5; References | same: "no printed source" clauses and OAI26lib forms carried, by declaration instead of line |
| Ben Yaacov–Berenstein–Henson–Usvyatsov citations | §§1.4, 3.2, 4.3, 5.3; Scope | four of six carried, recorded `uncertified`; p. 24 and p. 35 not carried |
| Neighbours (spherical completeness) | Scope and ownership | same: PadicFunctionalAnalysis §1.3, LocallyAnalyticDistributions §0.2, EnhancedDerivedSheaves §E1.7 |
