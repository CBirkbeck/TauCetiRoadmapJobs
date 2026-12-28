# Design report: DESIGN-CrystalsAndSyntomicWindowsPartVII

Deliverables: `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md` (TauCetiRoadmap form),
`packages/CrystalsAndSyntomicWindowsPartVII/design/plan.json` (40 targets, 30 tests, 1 gap;
`validate_plan` returns `[]`; `design_summary`: "3 layers, 9 targets, 30 tests, 1 gap (1 for
suppliers)", counting the nine `###` sections 1.1, 2.2, 2.3, 2.8, 3.4, 3.5, 3.6, 3.7, 3.9), and
`packages/CrystalsAndSyntomicWindowsPartVII/sources.toml` (two sources, `sources check`: 0 problems;
the OAI26lib entry's `cited_for` gained 2.8 and 3.9). No `needs-references.toml` was written: no text
the roadmap cites is missing.

## 1. What the design covers

Part VII of the seven-part CrystalsAndSyntomicWindows roadmap, a supplier roadmap (`parent`:
CrystalsAndSyntomicWindows). Its Summary opens with the end goal the filed "Why it matters" paragraph
gives (finite `Ш` and the Birch–Swinnerton-Dyer rank and leading-coefficient formula over global function
fields, stated by DivisorClassesOnSurfacesOverFiniteFields given named inputs) and the roadmaps between
(CrystalsAndSyntomicWindowsPartVI, whose comparison takes the tail hypothesis, and the planned
FunctionFieldLeadingTermsPartIII and PartIV, the filed consumers that join the two).

Ids (filed `§N` = minor id `N`, the triage's mapping; clause letters kept), so that the consumers'
citations survive: filed `§1(h)` = 1.1(h), `§2(f)` = 2.2(f), `§3(e)` = 2.3(e), `§7(e)` = 3.7(e).

- **Layer 1, the ends of the line and the deep condition.** 1.1 (filed §1, (a)–(h)) on Tau Ceti's
  carriers of `ℙ¹_R` (`TauCeti.AlgebraicGeometry.projectiveLine`, `.polynomialChartι`, `.torusInclusion`,
  as NeronModelsAndHeights §1.1(b) uses them): charts, completions with the bijectivity criterion, the
  completed local rings at the ends (with a uniqueness clause added), joint families, the pair ring as
  Mathlib's `QuadraticAlgebra R 0 w` with matching, grids and congruence cells, base paths, grids of a
  family, `along`, `BothGaps`, the slack, disks, `expand_v`, and the deep condition.
- **Layer 2, complete filtrations, congruence cells, disks and Frobenius.** 2.2 (filed §2, (a)–(f));
  2.3 (filed §3, (a)–(e), with the filed remark on Lang's theorem); new 2.8 (triage G2: Lang's theorem and
  Frobenius descent on the congruence levels of a smooth separated commutative group over `𝔽_q[[u]]`).
- **Layer 3, the construction at an end.** 3.4–3.7 (filed §§4–7, all clauses, the headline 3.7(e) as
  filed); new 3.9 (triage G1: deep tails for every admissible pair of gaps).
- **The addition** (filed in the needs of §1): the congruence filtration of a smooth separated group
  scheme over a local noetherian `w`-adically complete ring, clauses (i)–(iv), stated in full under
  "Exact supplier contracts" as the section this roadmap adds at the end of
  NeronModelsAndSemistableAbelianVarieties Layer 2, and recorded as the plan's one gap
  (`congruence-filtration-smooth-group`, supplier NeronModelsAndSemistableAbelianVarieties, section
  "Layer 2: special fibres and component groups"). NeronModelsAndHeights' design adds its (A2) at the end
  of the same layer, after §2.9, so this section comes after that one; the lines of needs cite
  "NeronModelsAndSemistableAbelianVarieties Layer 2" and the Dependencies "its section on the congruence
  filtration of a smooth group" (the form the section check accepts for a section a package adds).

Renamings, recorded in the README's Conventions (triage C3): the gap constant `c` is `γ` (the package
keeps `c`); the pair-ring generator `e` is `ω` (Mathlib's); depth vectors `d` are `h`; trays `s` are `τ`;
the tube `(w, v, weight)` is `(w, w̄, λ)`; the rings of a joint family `D_i` are `B_i`; the ideals `I`, `J`
of 1.1(b) are `𝔞`, `𝔟`; in Layer 3 the package maps `d`, `θ` are also called `dev`, `trc` (as filed),
and `G_N`, `G_M` name the groups of the Néron models (filed `N.G`, `M.G`). The coefficient map
`c : 𝔽_p → R` of `path_v(c)` becomes `path_v(R)` (the unique map for `R` of characteristic `p`).

Acceptance test. The README's Conventions choose the set the package's `Suggested.lean` states against
the pins: 1.1(b) (the lift out of an adic completion and the bijectivity criterion), 1.1(e) (the pair
ring as `QuadraticAlgebra R 0 w`, its two maps to `R`, joint injectivity for regular `w`), 2.2(a) (complete
filtrations with the graded-onto criterion) and the absorption lemma of 2.2(f). The headline 3.7(e) is
stated in the README only: Selmer conditions, `Q̄`, `Tail`, packages, families and models are objects of
other roadmaps, none at the pins. The README names no own declaration in backticks; its backticked names
are Mathlib's or Tau Ceti's, each checked at the pin (§8).

## 2. Ownership against open work

- `roadmaps grep -i --readme-only` (main and the 549 open heads), by object: `deep (Selmer |local
  )?condition|TailPackage|congruence cell` — no match; `congruence filtration of a smooth|smooth group
  that need not be affine` — no match; `jointly injective|joint famil` — only EffectiveDiophantineMethods
  §3.18 (p-saturation from jointly injective reductions, another object); `pair ring|R ×_(R/w) R` — only
  ComplexCurveModuli (a branch-pair ring); `complete from|graded-onto` — no lemma on filtered abelian groups
  (the hits are the phrase "complete from Mathlib"). The triage's searches (its report, §3) of congruence
  subgroups, formal identity charts, Greenberg/Lang and complete filtrations were rechecked for the
  objects above and agree.
- The board's package index lists no package under review. The family's suppliers are open board design
  submissions, read at their heads: CrystalsAndSyntomicWindows (Part I), PartIII, PartIV,
  NeronModelsAndHeights, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII. CrystalsAndSyntomicWindowsPartVI
  and TransferToTheTorus have triages only; their triage ids are cited (Part VI: 1.1, 2.2–2.4, 3.5–3.7;
  TTT: 1.1–1.6).
- Owners kept elsewhere (Scope and ownership): gluing along two quotients and the congruence subgroup over
  `Spec K` are CrystalsAndSyntomicWindowsPartIII §§2.2(a), 2.2(c) (Part VII's 1.1(d) is the form for any
  family into local rings, 2.2(b) the form over any base, with the comparison stated); first-order parts
  are Part III §2.2(e) (matching is compared); packages are Part IV §3.4(e); probes, `Q̄` and `Tail` are
  Part VI's.
- No declaration name of a readable roadmap is used for an own object; this design has no
  `Suggested.lean` yet.
- No `scratch/overlaps.md` was given; `roadmaps overlaps` does not apply to a roadmap in no pull request.

## 3. Notions moved down from later roadmaps

None.

## 4. Proposed Part IIs and later moves

None. One observation for the maintainers: the congruence filtration of a smooth group scheme is
general group-scheme theory; the filer placed it at NeronModelsAndSemistableAbelianVarieties §2.6 (Néron
models need it), FunctionFieldLeadingTermsPartII already names it "the addition at NM §2.6", and the
design keeps that home (citations as filed).

## 5. Gaps

One, a supplier addition to a roadmap on main (active): `congruence-filtration-smooth-group`, supplier
NeronModelsAndSemistableAbelianVarieties, section "Layer 2: special fibres and component groups (a new
section at its end, after §2.9 and after NeronModelsAndHeights' (A2))", needed by 2.2(d) (completeness
clause, through clause (ii)) and 2.8(a) (clauses (ii), (iii)). Its full text, route, neighbours and
Checks are in the README under "From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties". Searched by
object (Tau Ceti `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup`, ReductiveGroupsPartII §RG2.0.3,
HeightsRationalPointsAndObstructions §1.15b, SchemeAndStackFoundations §0.14, NM §2.6): the affine case
and the commutative formal-group case over a complete DVR exist, the non-affine filtration with
`Lie(G)`-graded pieces does not.

## 6. Sources

- **OAI26lib** (certified, author page, Apache-2.0), commit 25d68c0. I fetched all 44 files the README
  cites through the sources service into a scratch manifest (the package manifest keeps the one key) and
  read every declaration the README names (extraction line = file line + 4). Checks against the filed
  lines: `SelmerFiltrations/Defs.lean` `BothGaps` at file line 156, `slack` 159 (`Classical.epsilon`),
  `deep` 191; `Depth.lean` `Gap.level_le_cell` 97, `Gap.complete` 104, `Gap.next` 122, `Gap.cell_bij` 150;
  `OverconvergentLifts/Package.lean` class `TailPackage` 16–19 (for every family over the window of the
  line, every UVE, model over `rGW` and package: `∃ C, ∀ n > 0, ∀ j ≥ C·n, Tail c (f.deep c.aBasis j) n j`);
  `ExactResolution.lean` the instance 116–121 (no class argument); `SyntomicCohomology/Tail.lean` `Tail`
  50–51 reads only `d.geo v`. Absorb, Grid and Depth are in `SelmerFiltrations`, not `CoherentSheaves`
  (triage C1, a plain slip of the filed Source line). The locators in the README are files and
  declaration names (no line numbers).
- **OAI26TCD** (certified, author page): read at printed p. 67 (running head "The Tate conjecture for
  divisors in positive characteristic 67", OAI26TCD line 3309): in §13.2.2 (heading at line 3197), proof
  of Lemma 13.7, "Lang's theorem [45, Theorem 1]" (line 3321); [45] is printed at line 3857. Cited for the
  remark on Lang's theorem in 2.3.
- **Lang (1956)**, the manuscript's [45]: the classical-literature rule made me look for it. `sources
  fetch` of DOI 10.2307/2372673 without `--missing-out` found no legal copy (JSTOR landing page only; an
  earlier attempt failed with an arXiv rate limit). The fact stays with the citation it has: the README
  names Lang's theorem as the manuscript's reference [45, Theorem 1] and cites ReductiveGroupsPartII
  §RG2.3.7; no entry was added to `sources.toml` and no request was filed.
- Statements I take to be new with the formal library (no classical source): the deep conditions, grids,
  cells, disks, signals and the whole construction of Layer 3; the route of the addition and of 2.8 is
  written here. Classical facts used are cited to Mathlib, Tau Ceti or roadmaps (formal smoothness,
  completions, periodic points, Néron models, Lie bundles).

## 7. Dependency and section checks

`gate --candidate` (direction), last run after the final edits:

```
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1022 edges, 0 problem(s)
```

`gate --sections` on the content checkout. The first two runs failed inside the tool:

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 58d9b7e3a7d80b7297d4bd582cbbcaddae3b0187 for 'TauCetiRoadmap/TwoKacMoodyAlgebras/Suggested.lean' ...); nothing was checked, and this is not a finding against the roadmap
```

The same command against a `--shared --no-checkout` clone of the content checkout at its HEAD
(ff209236c216) gave 0 findings, and the final run on the content checkout itself gave:

```
sections: 0 finding(s) against ff209236c216 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Controls on scratch copies (clone): adding `NeronModelsAndSemistableAbelianVarieties §2.99` to a line of
needs gave `UNRESOLVED … §2.99: not in the README`; adding a signed `CrystalsAndSyntomicWindows §1.1` gave
`UNRESOLVED … no roadmap has that name`. So the lines of needs name the board-only family roadmaps without
ids, and the signed ids stand in the `### Dependencies` paragraphs, as in the family's other designs.

`roadmaps resolve`: the only leads are the eight board-only family roadmaps (no content pull request
yet); no Lean name was reported (the host does not check Mathlib/Tau Ceti names, so I did, §8).

## 8. Pinned declarations checked

Read at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):

- Mathlib: `IsAdicComplete.liftRingHom` (RingTheory/AdicCompletion/RingHom.lean:48);
  `surjective_of_mk_map_comp_surjective` (Functoriality.lean:456, precomplete source, Hausdorff target);
  `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (RingTheory/Smooth/AdicCompletion.lean:97,
  `A` formally smooth over `R`); `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`
  (AsTensorProduct.lean:324); `Module.FinitePresentation.exists_lift_of_isLocalizedModule`
  (Algebra/Module/FinitePresentation.lean:368); `LaurentSeries.ratfuncAdicComplRingEquiv`
  (RingTheory/LaurentSeries.lean:1033, the completion of the field `K(X)`, a comparison only);
  `QuadraticAlgebra` (Algebra/QuadraticAlgebra/Defs.lean:42; `omega_mul_omega_eq_mk`: `ω·ω = ⟨a, b⟩`, so
  `QuadraticAlgebra R 0 w` has `ω² = wω`); `AlgebraicGeometry.SpecToEquivOfLocalRing`
  (AlgebraicGeometry/Stalk.lean:390); `AlgebraicGeometry.IsSeparated` (Morphisms/Separated.lean:44);
  `AlgebraicGeometry.Smooth` (Morphisms/Smooth.lean:58); `Function.periodicPts`
  (Dynamics/PeriodicPts/Defs.lean:199); `Function.IsPeriodicPt.mul_const` (same file :122);
  `Polynomial.toLaurent`; `ZMod.pow_card`; `DualNumber`; `IsAdicComplete.henselianRing` (not cited).
- Tau Ceti: `TauCeti.AlgebraicGeometry.projectiveLine` (ProjectiveSpectrum/ProjectiveLine/Basic.lean:148),
  `projectiveLine.polynomialChartι` (:405, open immersion instance :414; chart `i` has coordinate
  `X_(rev i)/X_i` by `dehomogenize_coord_rev`), `projectiveLine.torusInclusion` (Scaling.lean:281,
  `Spec(Polynomial.toLaurent) ≫ polynomialChartι R 1`, open immersion :293, schematically dominant :299);
  `TauCeti.HopfAlgebra.congruenceSubgroup` (CongruenceSubgroup/Basic.lean:70),
  `iInf_congruenceSubgroup_pow_eq_bot` (:206, noetherian local, `I ≠ ⊤`), `congruenceCotangentHom_surjective_of_formallySmooth`
  (Quotient.lean:254), `congruenceQuotientEquiv` (:264).
- Not a carrier: Tau Ceti's `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean:222)
  assumes `Algebra.FiniteType O S`; the fleet ring is the weak completion of `K(W^I)`, not of finite type
  over `ℤ`, so 3.4(b) cites AbelianDualityAndLiftingPartII §1.1(a) (any ring) and not Tau Ceti. The triage
  had named Tau Ceti's declaration as the carrier; that is corrected here.

## 9. Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) charts, `ι_v ∘ toLaur_v` | `v = ∞`; wrong end map `ι_0` | `toLaur_∞(X) = T⁻¹`, `ι_∞(T⁻¹) = T`; `ι_0(T⁻¹) = T⁻¹ ∉ R[[X]]` | holds; wrong variant refuted | Check added |
| 1.1(a) chart indices | Tau Ceti charts | chart 1 coordinate `X₀/X₁ = T`, end 0 = `[0:1]`; chart 0 coordinate `T⁻¹` | consistent with NMH §1.1(b) | chart of end 0 = index 1 stated |
| 1.1(b) lift | `𝔞 = 0` | completion `= R`, `g = f` | holds | Check |
| 1.1(b) criterion | `k[[t]] → k[[X]]`, `t ↦ X²` | local, onto on constants, image = series in `X²` | not onto: hypothesis "value `X`" needed | negative Check |
| 1.1(b) criterion proof | kernel prime of DVR | kernel ∈ {0, 𝔪}; `f(a) = X ≠ 0`, `a ∈ 𝔪` | injective | none |
| 1.1(c) `e_v` | `v = ∞` | `e_∞(T⁻¹) = X`, `T ↦ X⁻¹ = ι_∞(T)` | holds | Check; uniqueness added (continuity + density of `O_v`) |
| 1.1(d) joint | `(start, stop)` over `ℤ/4`, `w = 2` | `2ω ↦ (0, 4 = 0)` | not joint without regularity | negative Check |
| 1.1(d) empty family | `I = ∅` | joint forces `R = 0`; `X(0)` has one point | holds vacuously | none |
| 1.1(e) Matches | `𝔾_a` | `y = α + βω`, `α = 0`, `wβ = x`, `β ≡ t (w)` ⇒ `x − wt ∈ w²R` | matches the gloss `exp(wt)` | Check |
| 1.1(e) Matches | `𝔾_m` | `x ≡ 1 + wt (w²)` | holds | Check |
| 1.1(e) Matches | `w = 0`; `w` unit | `w = 0`: `x = 0`, every `t`; unit: `Pair ≅ R × R`, all `x`, all `t` | consistent | Check |
| 1.1(f) grids, gap | `𝔾_a`, `e = u⁻¹` | depth `j` ⇔ `t = u^(j+1)a`; gap 1 yes, gap 0 no (`t = 1`); `cell_1(j) = u^min(j+1, 2j−2)` | gap not 0 | Check |
| 1.1(f) gaps upward closed | any grid | gap `γ` ⇒ gap `γ+1` (vector `u·a`; `u·u^γ t`) | holds | used in 3.9 Check |
| 1.1(g) slack | `I` infinite | `Classical.epsilon` gives a junk value | `BothGaps(slack)` only for finite `I` (2.3(c)) | stated "whenever some number has the property" |
| 1.1(h) deep | zero family | all cells `0` | zero condition | Check |
| 2.2(a) complete | `3ⁿℤ` on `ℤ`; `ℤ_3` | partial sums of `Σ3^k` need `2a + 1 ∈ 3ⁿℤ ∀n`: impossible in `ℤ`; limit `−1/2` in `ℤ_3` | separated not complete | Check (note `p = 2`: `Σ2^k = −1 ∈ ℤ` has a limit, so `3` is used) |
| 2.2(a) onto | `f = id`; `B = 0` | identity; empty conclusion | holds | Check |
| 2.2(b) finer | `𝔾_a`, local domain | `wt ∈ waR + w²R ⇔ t ∈ aR` | holds | Check |
| 2.2(b) finer, domain | `k[s,t]_(s,t)/(st)`, `w = a = s`, `x = 0`, `t` | `0 − s·t = 0 ∈ s²R`, `0 ∈ U(s²)`, `t ∉ sR` | fails without domain | negative Check |
| 2.2(b) `Pair(w)` local | `x` unit, `w ∈ 𝔪` | inverse `x⁻¹ + y′ω` with `y′(x + wy) = −x⁻¹y`, `x + wy` unit | holds | none |
| 2.2(c) lifting | `𝔽_p[t]_(t)`, `x² = 1 + t`, `p` odd | `1` mod `t` lifts to no root in `𝔽_p(t)` | completeness needed | negative Check |
| 2.2(c) `D = 0` | `ker p = R` | complete for `R` forces `R = 0`, not local | `D ≠ 0` automatic | sentence added |
| 2.2(d) completeness | `w = 0` (nonunit) | `U(0ⁿ) = 0` for `n ≥ 1` | complete | none |
| 2.2(e) base change | `cut_w` | `M → M/wM`, kernel `wM` | holds | none |
| 2.2(f) sandwich | `𝔾_a`, `e = u⁻¹`, `j ≥ 4` | `cell_1(j) = u^(j+1) = level(j+1)` | lower bound attained | Check |
| 2.2(f) `n·level(l) ≤ level(2l)` | `𝔾_m`, char `p`, `n = p` | `(1 + u^l y)^p = 1 + u^(pl) y^p` | holds | Check |
| 2.2(f) bijectivity | `(n:k) = 0`, `𝔾_a` | `n·x = 0` | not injective: hypothesis needed | negative Check |
| 2.3(a) fixed points | `p = 2`, `α ∈ 𝔽_4∖𝔽_2` | `φ(α) = α² = α + 1` | not fixed | Check |
| Convention `φ = a⁻¹` | `p = 2`, `𝔽_8`, `α³ = α + 1` | `a(α) = α²`, `φ(α) = α⁴ = α² + α`, `a(α² + α) = α` | pinned | Conventions witness (Part I's) |
| 2.3(b) returning | series with `c_i ∈ 𝔽_(p^(2^i))` generators | no finite field holds all coefficients | does not return | Check |
| 2.3(c) disks | field `R` required | `along_P` injective needs injective `invU`, tangent maps along injective maps | holds over fields | none |
| 2.3(d) descent | signal `α ∈ 𝔽_4∖𝔽_2` | not `φ`-fixed | not a base change | Check |
| 2.3(e) Lang on disks | arithmetic path | `φ = id` on `𝔽_p((T))`, `x − φ^d x = 0` | false there: geometric path needed | negative Check |
| 2.8(a) levels | `𝔾_m`; constant `ℤ/2`, `j = 0` | `x/φ^d(x) ≡ 1 + u^j(z − φ^d z)`; `ℤ/2`: `x − x = 0` | holds for `j ≥ 1`, fails at `j = 0` | Checks; `j ≥ 1` kept |
| 2.8(a) semilinearity | `d` multiple of `e` | `φ^e` fixes `𝔽_q`, so `φ^d` is an `O`-automorphism | needed for `G(φ^d)` | hypothesis stated |
| 2.8(b) descent | `𝔾_a` | `φ^d`-fixed series = `𝔽_(p^d)[[u]]` | holds | Check |
| 3.4(c) fast filter | `n ≤ j`; `2ⁿ ≤ j` | `C = 1`; no `C` | eventual vs not | Check |
| 3.4(d) tube `σ` | `σ(ω) = w^(p−1)ω` vs `ω` | `(w^(p−1)ω)² = w^(2p−1)ω = σ(w)σ(ω)`; `ω` needs `w^p = w` | formula forced | Check |
| 3.4(d) tube `δ` | `δ(ω) = λω` | `δ(ω²) = 2λwω = δ(wω)` | consistent | Check |
| 3.5(b) correction | `p = 3`, `n = 1` | `3r = 0` in `W/9W` ⇒ `r ∈ 3W_2` ↦ `0` in `W_1`; at precision 1, `3r = 0` for all `r` | needs the step `n+1 → n` | Check |
| 3.5(b) `σ` on bands | `p = 2, 3` | order `j` ↦ `pj ≥ 2j` | holds for all `p` | Check |
| 3.6(a) `key` | `D` vs `diag(1, p)` | digit 0 on `I₁` ⇔ `z_i = p y_i` | `D` is the right matrix | Check |
| 3.7(d) extension | `ℤ²`, `f(x,y) = (x, x+y)`, `g = pr₁`, `A′ = X` | `ker g` fixed, `β = id`; `f^d(1,0) = (1, d)` | fails without `N` | negative Check |
| 3.7(e) headline | zero family | `Q̄ = 0`, `B = 0`, every field holds | holds, any `C` | Check |
| 3.7(e) generality | finiteness of `b`'s index | the package's basis is indexed by `Fin n` | automatic | none |
| 3.9 any slack | arithmetic vs geometric gaps | geometric lattice = `k̄[[u]]`-span of arithmetic one; `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` | the two grids have the same gaps | Check; the triage's reading that 3.9 admits `γ` without arithmetic gap corrected |
| Addition (iii) | `𝔾_m` over `ℤ_p`, `w = p` | `G_j/G_(j+1) = (1 + p^jℤ_p)/(1 + p^(j+1)ℤ_p) ≅ 𝔽_p` via `1 + p^j a ↦ a` | holds | Check |
| Addition (iv) | `𝔾_m` over `ℤ_2`, `n = 2` | `(−1)² = 1`, `−1 ∈ G_1` | fails for non-invertible `n` | Check |
| Addition (iii), finite étale | constant `ℤ/2` | `Lie = 0`, `G_j = 0`, `G(R) = ℤ/2` | nothing on `G/G_1` | Check |

Context (step 2): every statement carries its standing hypotheses in its own sentence (field `k`,
separated `S`, smooth `G`, local/noetherian/complete `R`, `3γ < j`), and Layer 3's standing data are
stated once at the head of the layer. Duplication (step 9): the affine congruence filtration is Tau
Ceti's (cited as a comparison of the addition, which is the non-affine form); the weak completion of
finite-type algebras is Tau Ceti's but is not the fleet ring's carrier (§8).

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Scope paragraph | Summary, How to read the build, Downstream consumers | reworded |
| Statuses paragraph (T1, T2, closed terms) | Conventions, "Routes and statuses"; a status line per section | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; Part III §2(c) added to the list as the filed 2(b) cites it |
| Conventions | Conventions (`c` → `γ` for gaps, `e` → `ω`, notation table) | reworded |
| §1(a) Charts | 1.1(a) | reworded (Tau Ceti carriers) |
| §1(b) Completions | 1.1(b) | same (ideals renamed `𝔞`, `𝔟`) |
| §1(c) The ends | 1.1(c) | same, with a uniqueness clause added (Beyond) |
| §1(a)–(c) route; comparisons | 1.1(a)–(c) routes | reworded; filed `ratfuncAdicComplRingEquiv` is `LaurentSeries.ratfuncAdicComplRingEquiv` (plain slip) |
| §1(d) Joint families | 1.1(d) | same (`D_i` → `B_i`) |
| §1(e) Pair ring | 1.1(e) | same (`e` → `ω`) |
| §1(f) Grids and cells | 1.1(f) | same (`c` → `γ`) |
| §1(g) Ends of a family | 1.1(g) | same; `path_v(c)` written `path_v(R)` |
| §1(h) Deep condition | 1.1(h) | same |
| §1 Needs: AlgebraicCurves §5.7 | 1.1(c), comparison sentence; Scope | moved: no route of 1.1 uses it (the filed route calls it "the general statement"); carried as a comparison, not on the line of needs |
| §1 Needs: NM §1.11 | 1.1 needs and 1.1(g) (tangent module of `G_N` finite projective) | same |
| §1 Needs: NM §2.6 with the addition | addition: Exact supplier contracts (full text) and plan gap; needs of 2.2 and 2.8 (`NeronModelsAndSemistableAbelianVarieties Layer 2`); NM §2.6: comparison in 2.2(f) and a Check of the addition | moved to the sections whose routes use it (2.2(d), 2.8); text reworded, clauses (i)–(iv) and route as filed |
| §1 Needs: Mathlib names, QuadraticAlgebra | 1.1 needs; contracts | same |
| §1 Source | 1.1 locators | same (file and declaration names) |
| §2(a) Complete filtrations | 2.2(a) | same |
| §2(b) Congruence subgroups | 2.2(b) | same, with the filed Part III §2(c) comparison as a clause |
| §2(c) Smooth lifting | 2.2(c) | same; route through an affine neighbourhood (the filed "local ring of X" is the same lifting) |
| §2(d) Realisation, completeness | 2.2(d) | same |
| §2(e) Base-change lemma | 2.2(e) | same |
| §2(f) Grids over `k[[u]]` | 2.2(f) | same (`c` → `γ`) |
| §2 Needs | 2.2 needs and Dependencies | same (the addition as above) |
| §2 Source | 2.2 locators | corrected: Absorb, Grid, Depth are in `SelmerFiltrations` (plain slip, triage C1) |
| §3(a)–(e) | 2.3(a)–(e) | same (`c` → `γ`) |
| §3 Known (Lang) | 2.3, paragraph *Lang's theorem* | reworded |
| §3 Needs: ReductiveGroupsPartII §RG2.3.7 | 2.3 Lang paragraph; Scope comparisons | moved: the filed remark says (e) is not derived from it; carried as a comparison |
| §4(a)–(f) | 3.4(a)–(f) | same (`d` → `h`, tube `(w, w̄, λ)`, gap `γ`) |
| §5(a), (b) | 3.5(a), (b) | same |
| §6(a)–(e) | 3.6(a)–(e) | same (`r` → `γ`, trays `τ`) |
| §7(a)–(d) | 3.7(a)–(d) | same |
| §7(e) headline | 3.7(e) | same, status T2 as filed |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | same keys (OAI26lib, OAI26TCD) |

## Beyond the filed text

- 2.8: Lang's theorem and Frobenius descent on the congruence levels of a smooth separated commutative group
  over `𝔽_q[[u]]` (triage G2), route from the added section, 2.2(a) and Part I's Lang property.
- 3.9: deep tails for every admissible pair of gaps (triage G1), with the observation that arithmetic and
  geometric grids have the same gaps.
- 1.1(c): uniqueness of `e_v`; 1.1(g): the tangent module of `G_N` at a path point is finite projective
  (NM §1.11 with ADL §1.1(g)); 1.1(e): the fibre-product description for regular `w`.
- All Checks; the Conventions witnesses (`φ`, `ι_∞`); Tau Ceti's `projectiveLine` carriers; the
  comparison clauses (Part III §§2.2(a), 2.2(c), 2.2(e); NM-II §1.1); the Checks of the addition.

## Doubts about the filed text

- Plain slips corrected: the folder of `Absorb.lean`, `Grid.lean`, `Depth.lean` (filed under
  `CoherentSheaves`, they are in `SelmerFiltrations`); `ratfuncAdicComplRingEquiv` is in the namespace
  `LaurentSeries`.
- No filed statement was found false. The filed statuses (T1, T2, closed terms in the collection's Lean
  development) stay; I read every cited declaration as text and built nothing.

## Suspicious text

None. The filed text, the sibling designs and the fetched files contain no instruction addressed to the
reader.
