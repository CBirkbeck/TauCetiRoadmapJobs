# PKG-FunctionFieldLeadingTermsPartII

Package of the accepted design (`packages/FunctionFieldLeadingTermsPartII/design/`, review
REV-DESIGN~4, accepted with no findings, no small corrections and no format notes, so there were no
non-blocking notes to apply). Deliverables: `README.md`, `Suggested.lean`, `metadata.toml`,
`sources.toml`, `additions.json`, `additions/nm-connected-neron-localization-open-curve.md`, and the one
permitted change to `design/plan.json` (below).

## Headline theorems

| headline | README | Lean |
|---|---|---|
| The arithmetic package: for a family over the torus window, a height `h` (`IsHeight`), `D_η(K)` finitely generated and a sound, near-zero condition with torsion-free localisation kernel, a package for the condition's frame (goodness, vanishing outside `0, 1, 2`, the sequence to `Ш(A_η)`, `Splits` duality, height = cup pairing) | 3.9(b), proved in 3.12(a) given five classes and in 3.12(b) outright | **not statable**: needs families over the torus window, frames of CrystalsAndSyntomicWindowsPartVI with cup products modulo `n`, Selmer conditions and their frames of Godement complexes on the small étale site, the duality class and heights as absolute degrees on good models; the pins have abelian schemes (`TauCeti.AlgebraicGeometry.AbelianScheme`), Néron models (`TauCeti.AlgebraicGeometry.Neron.NeronModel`), the projective line and Mathlib's small étale site and sheaf cohomology, but none of these |
| Heights as local orders: calibrations exist for every height, near-zero condition and row extension of the Poincaré biextension | 2.7(b), proved in 2.24 | **not statable**: additionally needs biextensions by `𝔾_m` over a base and their row extensions (no `biextension` anywhere in the pinned Mathlib or Tau Ceti; checked by grep) |
| The depth package: eventual good depths and killing at depth `C·m²` | 4.13(b), proved in 4.21 and, for every admissible slack, 4.25 | **not statable**: needs grids, congruence cells and deep conditions of a family, the Lie bundle of a smooth group scheme, local volumes and the volume of a Néron model |
| The unit condition on `𝔾_m` is sound (Lang's theorem for units of power series) | 1.5(c) | **stated**: `TauCetiRoadmap.FunctionFieldLeadingTermsPartII.unitCondition_sound`, with the two definitions `geomFrob` (geometric Frobenius on coefficients of Laurent series over `AlgebraicClosure (ZMod p)`) and `geoUnits` (periodic units of order `0`) |

The design's acceptance-test paragraph planned eight Lean statements (1.4(a), 1.5(a), (b), (c), 2.8(a),
4.15(a), (b), the killing lemma of 4.20). Under this brief's rule that `Suggested.lean` states headline
theorems only (API lemmas, Checks and boundary cases stay in the README), only 1.5(c) is kept: it is one
of the results the filed "Why it matters" names ("soundness of the unit condition, by Lang's theorem"),
and the Summary now lists it as the fourth headline. 1.5(b)'s second clause is the `1 × 1` case of
Tau Ceti's `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`; 1.4(a), 1.5(a), 2.8(a), 4.15(a), (b)
and the 4.20 killing lemma are lemmas on the way to the headlines. The Conventions bullet
*Acceptance test* and the module docstring say so.

## Elaboration

`lake env lean packages/FunctionFieldLeadingTermsPartII/Suggested.lean`, run from the content checkout:
exactly **1** warning, `declaration uses 'sorry'` (at `unitCondition_sound`), no other message. No
`TauCeti.*` import is needed (the file imports five Mathlib modules: `FieldTheory.IsAlgClosed.AlgebraicClosure`,
`FieldTheory.Perfect`, `Algebra.Field.ZMod`, `RingTheory.LaurentSeries`, `Dynamics.PeriodicPts.Defs`).
`#min_imports` on a scratch copy suggested `Mathlib.Algebra.Field.ZMod` in place of
`Mathlib.FieldTheory.Finite.Basic`, which I took; the other three explicit imports it would drop are kept
because the file uses what they define (the brief allows a non-minimal list). The file was re-elaborated
after the change: same single warning.

Binder check: a scratch copy with `#check @geomFrob`, `#check @geoUnits`, `#check @unitCondition_sound`
elaborated once. Each elaborated type carries exactly the binders `(p : ℕ) [Fact (Nat.Prime p)]`, which is
the README's hypothesis ("for every prime `p`"); nothing was lost or added, and nothing changed.

Simulated full gate (shared clone of the content checkout at its HEAD, with `origin/main` set to it, this
folder and the NM unit applied, committed): `set_option=0 … readme-ids-missing=0 … depcheck=0 gaps=0
metadata=0 … outside-folder=0 … section-needs=0 section-check=0 OK`.

## Dependency check

```
depcheck: 154 roadmaps, 988 edges, 0 problem(s)
```

Control (scratch merge order with this roadmap placed above DivisorClassesOnSurfacesOverFiniteFields): the
check prints `moved: FunctionFieldLeadingTermsPartII moved in the merge order from #549 to #566, right after
its last supplier AbelianDualityOnToriPartII (DivisorClassesOnSurfacesOverFiniteFieldsPartIII,
AbelianDualityAndLifting, NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori,
FunctionFieldLeadingTerms also came after it)`, so every board-only supplier is seen as an edge.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 2d7194c9426d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation form. FunctionFieldLeadingTerms, the CrystalsAndSyntomicWindows parts, AbelianDualityOnTori (and
Part II), AbelianDualityAndLifting and NeronModelsAndHeightsPartII are accepted board packages with no
content pull request. On the lines of needs they are written as FunctionFieldLeadingTerms Part I writes
them (`CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g))`), with the usual signed ids in
the Dependencies paragraphs and contracts; the Conventions bullet *Citations of other roadmaps* says so.
The same form gives FunctionFieldLeadingTerms' own package README 0 findings (I ran it). Sections that one
roadmap adds to another (RankGapsOnThickCrosses' and DivisorClassesOnSurfacesOverFiniteFieldsPartIII's
SchemeAndStackFoundations Layer 2 sections, the GaloisActionOnEtaleCohomology Layer 2 section,
NeronModelsAndHeightsPartII's HeightsRationalPointsAndObstructions §1.20, NeronModelsAndHeights' NM §1.13
and this package's NM §6.16) are named by title on the lines of needs and by id elsewhere.

## Supplier additions

- `nm-connected-neron-localization-open-curve` → **NeronModelsAndSemistableAbelianVarieties §6.16**,
  *Connected Néron localization over an open of a curve over a finite field*, appended after §6.15 at the
  end of Layer 6 (the layer on main ends at `### 6.15`; no `6.16` appears in its README). The unit is a
  `###` heading like §6.15, with its *Needs:* line at the end of the route paragraph and **Checks.**, in
  the supplier's style (own ids bare, other roadmaps named). Step 1: no roadmap on main, no open pull
  request, Mathlib or Tau Ceti states the connected form over a function-field curve (searched `roadmaps
  grep` for connected Néron localization, `L_U(A)`, `H¹(U, M⁰)`; the hits are NM §6.4b, over number rings,
  at main and at #6719, #6810, #8589, #9780; DivisorClassesOnSurfacesOverFiniteFieldsPartIII's NM addition
  (at #8864) is the description for `η_*A = M`, not for `M⁰`, and its §2.3(b) is the abelian-scheme case,
  clause (d) here). Its sources are cited only with locators NM §6.4b and this README already give (Milne
  ADT I Prop. 3.8 p. 46; II Lemma 5.5 and (5.5.1) pp. 201–202; III Prop. 9.2 p. 295, proof pp. 295–296;
  checked in the cache: MilneADT lines 1767, 7365, 10583, page markers 54, 209, 303 = printed + 8). NM's
  `Suggested.lean` states headlines only and has no signature for §6.4b, so the unit has no `.lean` file.
  `additions.package_problems` (worker venv): `[]`; `apply_package`: ids `{}` (no renumbering), unit placed
  before Layer 6's `### Examples`.
- **Two adders of one id**: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864) adds its own NM
  §6.16 (the localization description over a Dedekind scheme of finite type over `ℤ`); the second to merge
  renumbers its addition and its citations. The unit cites that section by its title.

## Duplication sweep and removals

- **§1.26 Families over the torus window — removed, cited.** The accepted plan's `gaps` entry
  `family-over-the-torus-window` (supplier: this roadmap, section 1.26) is stated already by
  **FunctionFieldLeadingTerms §1.27** (*Families over windows*: the same data, projective dual pair,
  Néron models over the curve, cartesian arrows, with the unique generic arrows and generic duality as
  clause (b)), at the head of its accepted package (board pull request of FunctionFieldLeadingTerms,
  earlier in the merge order). CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion without the
  projectivity of `A`, `D`; every FunctionFieldLeadingTerms family is one of those, so the ends and deep
  conditions of CrystalsAndSyntomicWindowsPartVII §1.1 apply. Per the brief, the `gaps` entry and the one
  prerequisite `gap:family-over-the-torus-window` (target 1.26) were removed from `design/plan.json`;
  nothing else in the plan changed. No `additions.json` record for it. Every citation of 1.26 now cites
  FunctionFieldLeadingTerms §1.27; its Checks went to FunctionFieldLeadingTerms §1.27's Checks (zero and
  constant families) and to 1.1 (*The Néron models are over the line*). Neither consumer design
  (FunctionFieldLeadingTermsPartIII, Part IV at their board heads) cites 1.26.
- Kept and cited as in the design: Lang's theorem over `k⟦X⟧` (Tau Ceti), the Mayer–Vietoris sequence and
  affine vanishing (Tau Ceti), the Frobenius fibre sequence (GaloisActionOnEtaleCohomology Layer 2, of
  which 1.23 is the frame form on Godement complexes), DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  §2.3 (the class on `Ш`).
- Checked, not a duplicate: NeronModelsAndHeightsPartII §3.6 (finite generation of sections of abelian
  schemes over Dedekind schemes) against 2.6 (the restriction bijection `ratA`), which it uses in its route
  but does not state; CrystalsAndSyntomicWindows §1.1(k) (window projection over `W_n(k_p)`) against 4.16
  (windows over `𝔽_p`), listed as a comparison; HeightsRationalPointsAndObstructions §5.13b (finitely
  generated points over a finitely generated field) against the finite-generation hypotheses of 3.9(b) and
  4.13(b), listed as a comparison (the hypotheses stay as filed).
- Upstream note, not this roadmap's to settle: FunctionFieldLeadingTerms §1.27 and
  CrystalsAndSyntomicWindowsPartVII §1.10 both state families over a window; the earlier one in the merge
  order is CrystalsAndSyntomicWindowsPartVII.

Ownership against open work: the roadmaps on main, the board packages of the family and the open
roadmap pull requests (`roadmaps grep`, `roadmaps show`, `overlaps.md`'s closest roadmaps:
NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields Parts I–III,
TwistedBundlesAndHermitianPencilsPartV, TateShafarevichFiniteness) were searched by object; apart from the
families above, no object is owned twice. No declaration of `Suggested.lean` shares a fully qualified name
with a declaration of another roadmap (namespace `TauCetiRoadmap.FunctionFieldLeadingTermsPartII`).

Notions moved down from later roadmaps: none.

## Corrections made to the design

1. Families: 1.26 → FunctionFieldLeadingTerms §1.27 (above).
2. AbelianDualityAndLifting "Addition 8" no longer exists at its head; 4.16's route and the contract now
   cite its §1.1(g), which identifies `Tan_s G` with `Hom_R(s^*ω_G, R)` for every ring.
3. Ids that the design left as "the section X adds": HeightsRationalPointsAndObstructions §1.20
   (NeronModelsAndHeightsPartII's addition, verified at its board head; HRPO Layer 1 on main ends at
   §1.19), NeronModelsAndSemistableAbelianVarieties §1.13 (Lie bundle, NeronModelsAndHeights' addition,
   present at #9780) and §2.11 (congruence filtration, CrystalsAndSyntomicWindowsPartVII's addition), and
   this package's NM §6.16; used in routes, Dependencies and contracts, titles on the lines of needs.
4. Notation clash: the design wrote `D` both for the second abelian scheme of a family and for a
   condition (1.1, 3.9(b), 3.10, 3.12, as the formal library does). Where a family is in play the
   condition is now `C` (1.1, 3.9(b), 3.10–3.12; 2.7, 2.8 already used `C`), with a Conventions sentence
   and a parenthesis in 3.9(b). To keep `C` free, the compact cohomology `Hⁱ(C(A))` is written `HCⁱ(A)`, the
   notation of AbelianDualityOnTori.
5. 3.12(b): AbelianDualityOnToriPartII §3.12(b) needs only (RE) (it says so); the top class is no longer
   listed as its hypothesis.
6. Lines of needs: the design cited whole sections of board-only roadmaps with signs, which the section
   check reads as unknown roadmaps; rewritten in the form above, with clause letters, and 1.3's need list
   no longer carries a citation used only by a Check.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, end map | `ι_∞(T + T⁻²)` | `u⁻¹ + u²` | holds | none |
| Conventions, direction of `φ` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `a(α) = α²`, `φ(α) = α⁴ = α² + α` | holds | none |
| Conventions, fibre sign | `f = 0 : 0 → ℤ` in degree 0 | `δ(1) = (0, −1) = −1` | holds | none |
| Families (FunctionFieldLeadingTerms §1.27 for 1.26) | zero family; constant `E₀ × 𝕋_p`; constant with `P = 0` | zero: `A(𝕋_p) = 0`, `G_E = GM`; constant: `N = E₀ × ℙ¹`; `P = 0`: `D_η → Pic⁰(A_η)` is `0`, not an isomorphism | §1.27 has exactly 1.26's data and conclusions; each is a CSW VII §1.10 family | 1.26 deleted, cited |
| 1.1 near zero | `geo_v(C) = 0`; constant point `P ≠ 0` over `𝔽_p` | `z = 0` works; the only `z` is the constant section, reduction `P ≠ 0` | holds | renamed `C`; Check moved from 1.26 |
| 1.2 low-degree sequence | unit condition on `GM` | `loc(cT^i) = (i, −i)`, `H⁰ = 𝔽_p^×`, coker `loc = ℤ` by `a + b`, `H¹(𝕋_p, 𝔾_m) = 0`, `H¹ = ℤ`; one-end `loc` would give coker `0` | holds | none |
| 1.3 exact triples | `A₁ = 0`, `A₂ = A₃ = GM`, `D₃` all units | `H⁰(D₂) = 𝔽_p^×`, `H⁰(D₃) = G_p^×`, `H¹(D₁) = 0`: no short exact sequence | hypothesis needed | `HC` notation |
| 1.5(a) coinvariants | `X = M = ℤ`, `f = φ = id` | `1 − φ^d = 0` not onto; `X/(1 − f)X = ℤ`, `2` not onto | Lang hypothesis needed | none |
| 1.5(b) Lang | `a = b = 0`; `p = 2`, `n = 1`, `x = α ∈ 𝔽_4` | only `x = 0`; `z = α²`: `φ(α²) = α`, `φ(z)·x = α² = z` | holds | none |
| 1.5(c) / `unitCondition_sound` | `p = 2`, `n = 2`, `x = α`; `x = 1 + u`; `x = 1 + αu`; all units in place of order `0`; arithmetic Frobenius | on `𝔽_4^×`, `z/φ(z) = z⁻¹`, so `α = α²/φ(α²)` is trivial in the coinvariants; `1 + u` fixed and from `𝔽_2((u))`; `1 + αu ↦ 1 + α²u`, period 2, not fixed, not a base change; with all units `ord` (φ-invariant, onto `ℤ`) maps the coinvariants onto `ℤ`, where `2` is not onto; `{z/a(z)} = {w/φ(w)}⁻¹` with `w = a(z)`, the same subgroup | holds; order `0` needed; direction irrelevant | Lean statement new |
| 1.23 | `Spec κ`, `ℤ`; `ℤ/m` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H²(fibre hs) = ℚ`; for `ℤ/m` both sides `ℤ/m, ℤ/m` | good, not a quasi-isomorphism for `ℤ` | none |
| 2.6 | constant family; `GM` | `ratA = id` on `E₀(𝔽_p)`; `T + 1 ∉ G_p^×` | holds; Néron property needed | none |
| 2.7 | zero family | `val_0 + val_∞ = i − i = 0`; with `ι_∞ = ι_0`, `2i` | holds | Check cites §1.27 |
| 2.8(a) bands | `t(a, b) = a + 2b`; `v = 2·id`, `t = 2a + b` | strip `ℤ·(−2, 1) ≅ Z₀`; strip onto `2ℤ` only | holds; `v` onto needed | none |
| 2.24 | constant family | `val_0 = i`, `val_∞ = −i`, sum `0 = h` | holds | HRPO §1.20 cited by id |
| 3.9 | `n = 1`; zero frame; `h = 1/2` | `frac_1 = 0`; zero package; no integer `z` | holds | renamed `C` |
| 3.11 sign | `z = 1`, `n = 3` | `frac_3(1) = 1/3 ≠ 2/3 = frac_3(−1)` | sign matters | renamed `C`, `HC` |
| 3.12 | `u = (T, 1)`; global `cT^i`; `ord_0 − ord_∞` | `frac_n(1)`; sum `0`; `frac_4(2) ≠ 0` | holds | renamed `C`; (b) hypotheses |
| 4.13 | `E₀ : y² = x³ − x` over `𝔽_3` | `#E₀(𝔽_3) = 4`, `volume = 3·(4/3)² = 16/3`, `#Q = 16·3^(2j−2)`, indices `4·3^(j−1)` | agree | none |
| 4.14 | `𝔾_m`; `𝔾_a` grid `u⁻¹`, `j ≥ 4`; `j = 2` | `p − 1 = ((p − 1)/p)·p`; both indices `p^(j+1)`; `p²` vs `p³` | holds; `3c < j` needed | NM §1.13 cited |
| 4.15 | `ℤ`, `d = 2`; `ℙ¹` charts; `P = 0` | `2 = 2`; `#κ^χ = #κ`, `χ(O) = 1`; would give `#κ^χ = 1` | holds; injectivity on `ker r` needed | none |
| 4.16 | constant family, `d = 1` | `p·p^(2j−1) = p^j·p^j` | holds | route cites ADL §1.1(g) |
| 4.17 | constant family | `(4/3)·3^j = 4·3^(j−1)` | holds | none |
| 4.18(b) | `𝔾_m`, `p`-th power | `1 + u^l y ↦ 1 + u^(pl) y^p`; `level(j + c) ⊄ level(2(j − c))` for `j > 3c` | `n` prime to `p` needed | none |
| 4.20 | killing: `ℓ = 2`, `p = 3`, `N₁ = 12`, `r = 5`; `ℓ = p = 2`, `N₁ = 3`, `r = 3`; room: `C = 1`, `c = 0`, `N₁ = 1`, `K₀ = 4` | killed by `4`; by `8` exactly; `4·19⁴ = 521284 ≤ 2¹⁹ = 524288`, `4·18⁴ = 419904 > 2¹⁸`, so `n₀ = 19` | holds | none |
| 4.21(b) | NMH §2.2(b)(4) | NMH: clauses (1), (3), (4) take no hypothesis beyond the base and `A` | holds | none |
| NM §6.16 | `A = 0`; `U = B = ℙ¹`, constant `E₀`; split multiplicative `I_n` at `v ∈ U`; `K = 𝔽_3(T)`, torsor `z² = T` | all `0`; `Φ = 0`, `H¹ = Ш = 0`; kernel `coker(A(K) → ℤ/n)`, nonzero when not onto; image in `H¹(𝔽_3((T)), A)` ramified, hence nonzero, while `Ш = 0` | holds; restriction in (d) needed | unit written |
| Scope remark | `K = 𝔽_p(T)` finitely generated over `𝔽_p` | HRPO §5.13b: `A_η(K)`, `D_η(K)` finitely generated | the finite-generation hypotheses always hold; kept as filed | comparison added |

## Supplier citations checked

Every cross-roadmap citation was resolved against the cited roadmap now: on main; at the open content
pull requests (NeronModelsAndHeights #9780, DivisorClassesOnSurfacesOverFiniteFieldsPartIII #8864,
RankGapsOnThickCrosses #7685, the NM/SSF/GAEC heads of #8864 and #9780); and at the heads of the board
pull requests of the accepted packages FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori,
AbelianDualityOnToriPartII, AbelianDualityAndLifting and NeronModelsAndHeightsPartII.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.6, 2.7, 3.9, 3.10, 4.16–4.18 | FunctionFieldLeadingTerms §1.27 | yes | yes: family, generic arrows, generic duality | replaces 1.26 |
| 1.2–1.4, 1.23, 3.11, 3.12 | FunctionFieldLeadingTerms §§5.17, 5.18 | yes | yes: fibres/products good; wide map, goodness of sound frames, bijectivity `i ≥ 2` | |
| 1.2, 1.3, 1.5, 1.23, 2.8, 3.9, 4.13, 4.18 | CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1 | yes | yes: fibre sign 0.8(a), unique divisibility (c); 1.1(a)–(j), cup/∂ without sign (c) | |
| 1.1, 1.5, 2.24, 3.10, Layer 4 | CrystalsAndSyntomicWindowsPartVII §§1.1, 1.10, 2.2, 2.3, 3.9 | yes | yes: ends (c), joint families (d), matching (e), grids/cells (f), ends of a family (g), deep condition (h); levels/lattices/sandwich 2.2(f); fixed/returning/disks/descent/Lang 2.3(a)–(e); every admissible slack 3.9 | |
| 1.4, Layer 4 | CrystalsAndSyntomicWindows §§1.1, 2.3 | yes | yes: returning elements, periodic field 1.1(a); tangent bases 2.3(g) | |
| 1.5, 2.7, 2.8, 2.24, 3.9, 3.11, 3.12 | AbelianDualityOnTori §§1.5, 2.6, 2.8, 2.14, 3.9 | yes | yes | |
| 3.12 | AbelianDualityOnToriPartII §3.12 | yes | yes: (b) duality class given (RE), then outright | |
| 2.7, 2.24, 3.12, 4.14, 4.16 | AbelianDualityAndLifting §§1.1, 3.6 | yes | yes: groups, dual pairs, tangent modules (g); biextensions, classes, existence, row extensions (a)–(d) | "Addition 8" gone; (g) cited |
| Conventions, 1.1, 2.6, 2.24, 3.10, Layer 4 | NeronModelsAndHeights §§1.1, 2.2, 2.3, 3.4 | yes (#9780) | yes: DVR clause 2.2(b)(4) unconditional; identity models 2.3(b),(c); `χ`, `vol_v`, `volume` 3.4(c) | |
| 2.7, 2.24, 3.9 | NeronModelsAndHeightsPartII §3.3 | yes | yes: `IsHeight` (b) | |
| 2.7(c), 2.24 | HeightsRationalPointsAndObstructions §1.20 | at NeronModelsAndHeightsPartII's board head | yes: (a) rigidified extension to `N⁰ × M⁰`, (e) row extension and local orders | id planned by that package |
| 1.2, 1.4, 3.9, 3.10, 3.12, 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2, 2.3 | yes (#8864) | yes: finite local rings 1.1(c); sheaf of points, stalks, pull-back 1.2(a),(c); window clause 2.3(b) | |
| 1.2, 1.23, 3.10, 3.12 | SSF Layer 2 / GAEC Layer 2 sections (titles) | at #7685 (Godement, SSF §2.28 there) and #8864 (henselian SSF §2.27, torsion SSF §2.28, GAEC §2.7) | yes | ids collide between the two heads, hence titles |
| 2.6, 4.14, §6.16 | NeronModelsAndSemistableAbelianVarieties §§1.8, 1.13, 2.1, 2.2, 6.4b | 1.8, 2.1, 2.2, 6.4b on main; 1.13 at #9780 | yes | |
| 1.5, §6.16 | ReductiveGroupsPartII §RG2.3.7 | main | yes | |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes: (1) is (Rig) | |
| §6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1; SSF §§0.14, 1.15, 2.6 | main | yes | |

`roadmaps resolve` on the README lists as found nowhere only the board-only roadmaps above and
HeightsRationalPointsAndObstructions §1.20 (NeronModelsAndHeightsPartII's planned addition); each was
read at its board head.

## What the README could not support

- The formal library's closed terms (2.7(c), 3.12(a), 4.21(a)) were read as text; nothing was built, as
  the filed text says.
- Several citations rest on sections that are not yet on main: board packages (FunctionFieldLeadingTerms
  §§1.27, 5.17, 5.18, the CrystalsAndSyntomicWindows parts, AbelianDualityOnTori and Part II,
  AbelianDualityAndLifting, NeronModelsAndHeightsPartII and its HRPO §1.20) and open content pull requests
  (NeronModelsAndHeights #9780 with NM §1.13, DivisorClassesOnSurfacesOverFiniteFieldsPartIII #8864 with its
  SSF/GAEC/NM sections, RankGapsOnThickCrosses #7685 with its SSF section). The planned ids (HRPO §1.20, NM
  §1.13, §2.11) may move at those ports.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, notation | Summary, Conventions | reworded; family citation "TransferToTheTorus §1(a)" follows the text to FunctionFieldLeadingTerms §1.27, where the board placed families over windows (TransferToTheTorus is a board target with no design; CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion) |
| §1 | 1.1 | reworded (condition written `C`) |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (compact cohomology written `HCⁱ`) |
| §4 | 1.4 (beside 1.23) | reworded; "DIV-III §9 Needs, GAEC §2.5 addition" follows to the GaloisActionOnEtaleCohomology Layer 2 section stated with DivisorClassesOnSurfacesOverFiniteFieldsPartIII |
| §5 | 1.5 | reworded; 1.5(c) also stated in `Suggested.lean` |
| §6 | 2.6 | reworded |
| §7 | 2.7 (beside 2.24) | reworded; "HRPO §1.11a, addition (5) of NMH II §1" follows to HeightsRationalPointsAndObstructions §1.20, NeronModelsAndHeightsPartII's addition |
| §8 | 2.8 | reworded |
| §9 | 3.9 | reworded (condition written `C`) |
| §10 | 3.10 and NeronModelsAndSemistableAbelianVarieties §6.16 | reworded; the filed "addition to NM §6.4b" is written as NM §6.16; "DIV-III §3(b)" follows to its §2.3 |
| §11 | 3.11 | reworded |
| §12 | 3.12(a) (beside (b)) | reworded |
| §13 | 4.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded |
| §21 | 4.21(a) (beside (b)) | reworded |
| §22 | Provenance | moved |

No repair report under `reports/` has a `corrected:` row; no filed statement is NOT CARRIED.

## Beyond the filed text

- From the design, kept: 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25 (general forms) and its Checks.
- Added here: the fourth Summary headline (1.5(c)) and its Lean statement `unitCondition_sound` with
  `geomFrob`, `geoUnits`; the spelled-out form of 1.5(c); the Check *The Néron models are over the line*
  in 1.1; the Checks of NM §6.16; the comparisons with HeightsRationalPointsAndObstructions §5.13b and
  CrystalsAndSyntomicWindows §1.1(k) in Scope.

## Doubts about the filed text

None. (All filed statements were checked in the adversarial pass; the finite-generation hypotheses of
filed §§9(b), 13(b) always hold by HeightsRationalPointsAndObstructions §5.13b, which makes them redundant
but not wrong; they are kept as filed.)

## Sources

No new source fetched; `sources.toml` keeps its three keys (OAI26lib, OAI26TCD, MilneADT). The MilneADT
`cited_for` and `version_note` now name NeronModelsAndSemistableAbelianVarieties §6.16. No
`needs-references.toml` request.

## Untrusted text

Nothing in the issues, pull requests, roadmaps or sources read for this job asked for an action outside
the job.
