# FIX-DESIGN-WrappedFukayaCategoriesDictionary~3

Repair of the findings of `REV-DESIGN-WrappedFukayaCategoriesDictionary~2` (design round 3). Files
changed: `packages/WrappedFukayaCategoriesDictionary/design/README.md`,
`packages/WrappedFukayaCategoriesDictionary/design/plan.json`,
`packages/WrappedFukayaCategoriesDictionary/sources.toml`. I checked every finding against the
cached source at its locator before repairing it. Source line numbers below refer to the operator's
cached extractions.

## F01 (P2) — applied

New §6.8, "Wrapped categories of open Liouville sectors". It defines decorated posets over exhausting
sectors and the localization at continuation elements inside them, then sets `W(X, 𝔣) := W_(P_X)`
(GPS20 §3.8, Lemma 3.42; GPS24a §2.4, Remark 2.33; GPS24b §5.2). §3.1 now states the exhaustion condition. §3.3 and the consumer line cite §6.8. Plan target
6.8 added.

## F02 (P2) — applied

§8.1: "the two models agree up to deformation (GiP17 §6.2, Definition 6.4)" → GiP17 Proposition 6.2,
cited for a Stein Lefschetz fibration over `D²` (Definition 1.4): the handle model on a regular
fibre with the vanishing cycles of disjoint paths. Added: "GiP17 compares only
Stein Lefschetz fibrations with the handle model". Plan 8.1 API and GiP17 locator follow.

## F03 (P2) — applied

§1.1, fourth Check: the false "never enters `X₀`" → no nonempty compact `X₀` is a Liouville domain.
At a minimum of `s`, a boundary point, `∂_s` does not point outward. `X₀ = ∅` is entered by no point,
while every point enters `[0, 1] × Y` (`(−5, y)` at time `5.5`). "Nonempty" added for `Y`. Plan test
follows.

## F04 (P2) — applied

§2.2, opening sentence rewritten from the roadmap's own objects: a zero `p` of `Z`, and a function `φ`
that is Morse at `p` of index `k` with `Z` gradient-like (§2.1). The germ at `p` "is called" a
Weinstein `k`-handle. The bound `0 ≤ k ≤ n` is derived from the isotropic `k`-dimensional stable
manifold. Plan 2.2 statement follows.

## C01 (small correction) — applied

§6.2: "GPS24a Definitions 2.8, 2.10" → "GPS24a Definition 2.9", the abstract Floer setup (GPS24a
line 1233; Definition 2.8 at line 1205 is the map from a poset, Definition 2.10 at line 1311 the
Donaldson–Fukaya pre-category). Plan 6.2 locator and GPS24a manifest locator follow.

## C02 (small correction) — applied

§6.2: "GPS20 Definitions 2.42 and 2.45" → "GPS20 Definition 2.42, with Lemmas 2.43–2.44". GPS20 line
1164 is Definition 2.42 (bounded geometry). Line 1226 is Definition 2.45 (contact type). GPS24a lines
1828–1830 cite the same triple. Plan 6.2 API and GPS20 locator follow.

## C03 (small correction) — applied

§6.6 now reads "for any `0 ≤ ℓ < n` … at either handle, the Lagrangian through its zero that is
transverse to `Λ` and on which the function has a critical point of index `0`" (GPS24a lines
2572–2579). The old "index-`ℓ` zero" was the wrong zero at the `(ℓ + 1)`-handle. Plan 6.6
follows.

## C04 (small correction) — applied

§10.2: the independence of the embedding and of `σ` is cited to NS20 §9.1 alone. CKNS Corollary 4.25
is now stated as what it says (CKNS lines 811–813): on contractible `U`, Maslov data with the same
`C`-grading give equivalent categories, canonically up to non-canonical natural transformation. Plan
10.2 API follows.

## C05 (small correction) — applied

E2.10 unit: stalks detect equivalences wherever sheaves of spaces are hypercomplete (E2.7). The route
reduces to spaces through `core Fun(Δⁿ, −)`, which preserves limits and filtered colimits. The
manifold case is cited to NS20 Remark 6.1. Added "*Needs:* E0.3, E0.5, E0.8, E2.7". Pattern: the
DGAInfinity §2.5 unit gets a needs line. Plan gap follows.

## C06 (small correction) — applied

§5.3: stable normal polarizations, and NS20 Lemma 9.1, are now stated for co-oriented `U`. Added the
reason this costs nothing: a contact embedding into `ℝ^(2N+1)` pulls back a defining form. New Check:
`ℝ² × ℝP¹` is not co-orientable. Pattern: §10.2 now takes co-oriented `U`. Plan 5.3 and 10.2, and the
NS20 `version_note`, follow.

## Evidence and the other places repaired

- **F01.** GPS24b §5.2 (GPS24b lines 1392–1423) builds `W(T*M, Λ)` for possibly non-compact `M` from
  tuples `(P, {M_p}, {L_p}, J, ξ)` with compact `M_p`, a universal cofinite duplicate-free tuple
  (GPS20 Lemma 3.42) and localization at continuation elements inside `T*M_p`. GPS20 §3.8 (GPS20
  lines 2349–2424) defines decorated posets `(P, {X_p}, {L_p}, ξ, J)` for sectors and open sectors.
  Proposition 3.43 (GPS20 line 2425) compares the result with Proposition 3.39. GPS24a §2.4 (GPS24a
  lines 1742–1776) adds stops, and Remark 2.33 (GPS24a lines 1777–1780) extends this to stopped open
  sectors. GPS24a §12.3 (GPS24a lines 4752–4755) defines the wrapped category of a sector with corners
  as that of its smoothing or, equivalently, of its interior. GPS20 Remark 2.8 (GPS20 lines 475–492)
  gives the exhaustion condition, now written out in §3.1.
- **F01, same pattern.** §7.1's Check and Layer 7's Examples used the Künneth functor on `T*ℝ`, which
  is an open sector and outside §7.1's domain. Both now use `T*[0, 1]`, whose product is the sector
  with corners `T*([0, 1]²)`. Since `Z(−p) = −p` everywhere, the factors are already straightened.
  The Summary's guide to Layer 6 and the cited remarks of Scope now mention open sectors and GPS20
  Proposition 3.43. The forward citation "§6.8 below" in §3.3 is prose only, so no plan prerequisite
  was added and no cycle arises (DFS over `target:` edges: none).
- **F02.** GiP17 Proposition 6.2 (GiP17 lines 869–878) and Definition 1.4 (lines 40–51) concern
  holomorphic `π : V → D²` with a `J`-convex function. Definition 6.4 (lines 905–920) defines a total
  space; it is not a comparison. Sei01's fibrations are holomorphic only near critical points, so no
  locator supports the old claim. No other sentence of the README or the plan made it.
- **F03.** Tau Ceti `TauCeti.IsLiouvilleDomain` (`TauCeti/Geometry/Symplectic/Liouville/Domain.lean`,
  field `exists_liouville_outward`) writes the domain as `{f ≤ c}` with `0 < df(Z)` on `{f = c}`. At a
  point where `s` is minimal, `f = c` (otherwise a neighbourhood lies in `X₀`), and `df(∂_s) > 0`
  would put `φ_(−t)(x)` in `X₀`. `∅` satisfies the definition, which is why the Check says "nonempty".
- **C05.** E2.7 on main states sheaves of spaces and the hypercomplete localization, but not
  hypercompleteness on paracompact spaces of finite covering dimension. Neither README gives a
  locator for that theorem, so the unit states the hypercomplete case with its route and cites NS20
  Remark 6.1 (NS20 lines 1144–1146) for manifolds. Supplier sections confirmed on main: E0.3 (cores),
  E0.5 (`Cat∞`, `Spaces`), E0.8 (filtered colimits, compactness) and E2.7.
- **C06.** NS20 Lemma 9.1 (NS20 lines 1816–1822) states its contact half for co-oriented `(V, η)`.
  NS20 §9.1 (lines 1801–1805) claims embeddings into `ℝ^(2N+1)` exist "for any contact manifold".
  That is too strong, because a contact embedding pulls back the contact form. This is recorded in the
  NS20 `version_note`.

## Checks

**Dependency check** (the command of the brief, run on the final README):

```text
candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 31 roadmaps, 124 edges, 0 problem(s)
```

Exit status 0. There is no UPWARD or CYCLE line, and the edge count (124) is the same as before.

**Plan validation**: `tauceti_roadmap_worker.lanes.design.validate_plan` returns `[]` on the new
`plan.json`, and it returned `[]` on the old one too. There are now 39 targets (38 before) and 103 tests (99
before). No `target:` prerequisite is missing, and a DFS over the `target:` prerequisites finds no
cycle. I edited the hand-compact layout by exact text replacement, and the file parses as JSON.

**Manifest**: `sources.toml` parses and still lists 16 sources, none added. Locators updated:
- GPS20: §3.8, Lemma 3.42, Proposition 3.43, Lemmas 2.43–2.44 added; Definition 2.45 removed.
- GPS24a: Definition 2.9 and Remark 2.33 replace Definitions 2.8 and 2.10.
- GPS24b: §5.2 added.
- GiP17: Definition 1.4 and Proposition 6.2 replace Definition 6.4 and §6.2.

The three GPS `version_note`s now say that locators follow the arXiv text read and that the published
numbering was not compared. They used to say that the design "checks" it.

**Citation resolver** (on the README, against main and 319 open heads): one line, the expected one,
`1218: EnhancedDerivedSheaves E2.10: EnhancedDerivedSheaves has no E2.10`. E2.10 is the unit planned
from gap `cat-valued-sheafification`. Lean names found nowhere: none. `roadmaps grep` finds no
`### E2.10` anywhere, and DGAInfinity's Layer 2 still ends at §2.4. No other board package's
`additions.json` claims either id.

**Lean**: a design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` step.
The README gained no Lean name.

**Form**: no `gap:` token and no "must provide" wording. Five lines are over 100 characters, and all
five were in the README before this round; two of the original seven were rewrapped. Every reflowed
paragraph was checked by eye for blank lines and list markers.

## Adversarial pass

One row per statement added or changed.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.1 symplectization Check | `X₀ = [0, 1] × Y`; `X₀ = ∅`; point `(−5, y)` | `φ_(5.5)(−5, y) = (0.5, y) ∈ X₀`; at `{0} × Y`, `df(∂_s) > 0` would give `φ_(−t)(x) ∈ X₀` with `s = −t < 0`; `∅` compact, level set empty, entered by no point | true as restated |
| §2.2 handle definition and bound | standard `Z_k`; `k = 0`, `k = n` | stable subspace `span(x_i)`, `dim = k`; `ω_std` vanishes on it, so isotropic and `k ≤ n`; `k = 0`: stable manifold `{p}`; `k = n`: Lagrangian | true |
| §3.1 open sector and examples | `T*ℝ`; `T*(0, 1)`; a Liouville manifold `X` | compact `C ⊆ S*ℝ = ℝ × {±1}` lies over `[−k₁, k₁]`, compact part in `T*[−k₂, k₂]`, so `k = max + 1` works; `T*(0, 1)` exhausted by `T*[1/m, 1 − 1/m]`; `X` exhausted by `X` | true |
| §6.8 object Prove item | one-element poset `{(X₀, L)}` | `P_(≤p) = {p}`, finite; no duplicates; finality gives a downward closed decorated inclusion, so the image `p` has `(X_p, L_p) = (X₀, L)` | true |
| §6.8 `T*ℝ` Check | fibre `T*_0 ℝ`; zero section | fibre in `T*[−1, 1]`, `∂∞ = {(0, ±1)} ⊆ S*(−1, 1)`, `p dq` vanishes on it; `Z = p ∂_p` vanishes on `{p = 0}`, unbounded, while a sector's end has `Z = r ∂_r ≠ 0` | true |
| §6.8 degenerate | `X = ∅` | `P_X` empty, `W` the empty category | consistent |
| §6.8 Liouville manifold, interior Checks | `T*S¹`; `T*[0, 1]` | `T*S¹` is a sector exhausting itself, GPS20 Proposition 3.43 applies; interior `T*(0, 1)`, GPS24a §12.3 for sectors as sectors with no corners (one hypersurface, §3.3 Prove item) | cited, consistent |
| §7.1 Check (moved to `T*[0, 1]`) | `q₁, q₂ ∈ (0, 1)` | `Z = p₁∂_(p₁) + p₂∂_(p₂)` tangent to `{q = (q₁, q₂)}`; `p₁dq₁ + p₂dq₂` vanishes there; `Z(−p_i) = −p_i` on all of the domain, so straightened | true |
| §8.1 GiP17 comparison | `π(z) = z²` on the closed unit disc | one nondegenerate critical point, `∂_h V = ∅`; regular fibre `π⁻¹(1) = {±1}`; handle model: two discs with one `1`-handle, a disc, `= V^sm` | consistent |
| §6.6 linking disk (C03) | `n = 1`, `ℓ = 0` | at the `0`-handle the transverse Lagrangian with index-`0` restriction is an arc `≅ ℝ¹`; at the `1`-handle the zero has index `1 = ℓ + 1`, which the old "index-`ℓ` zero" missed | true as restated |
| §5.3 co-orientation and Check (C06) | `ℝ² × ℝP¹`, `ker(cos θ dx + sin θ dy)` | `g(π) = −g(0)` forces a zero of continuous `g` on `[0, π]`; a contact embedding `f` has `f*α ≠ 0` (`df⁻¹(ξ) = ξ_U ≠ TU`) with kernel `ξ_U` | true |
| §10.2 CKNS Corollary 4.25 (C04) | `C = D(ℤ)`, `U = ℝ³` | `π₀Pic = ℤ`, grading = null-homotopy to `B²ℤ`; on contractible `U`, `[U, BPic(C)] = 0` | stated as cited |
| E2.10 unit (C05) | `X` a point; `X = ∅`; `f : C → D` | point: sheaves = `Cat∞`, stalk = value; `∅`: one terminal value, vacuous; `core Fun(Δ⁰, −)` gives essential surjectivity, and `core Fun(Δ¹, −)` gives mapping spaces as fibres, so equivalences are detected | true |
| §3.3 forward citation | plan `target:` DFS | no edge 3.3 → 6.8 added; cycles: none | consistent |

## Supplier citations

Citations in the sections this round changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.8 | DGAInfinity §2.3 | yes, on main | yes: `A∞`-categories and functors | new |
| §6.8 | DGAInfinity §7.3 | yes, on main | yes: `A∞`-quotients | new, as in §6.5 |
| E2.10 unit | EnhancedDerivedSheaves E0.3 | yes, on main | yes: cores (`SSet.core`) and functor quasicategories | new needs line |
| E2.10 unit | EnhancedDerivedSheaves E0.5 | yes, on main | yes: `Cat∞`, `Spaces` | new needs line |
| E2.10 unit | EnhancedDerivedSheaves E0.8 | yes, on main | yes: filtered colimits and `κ`-compact objects | new needs line |
| E2.10 unit | EnhancedDerivedSheaves E2.7 | yes, on main | yes: sheaves of spaces and the hypercomplete subcategory | new needs line |
| §2.5 unit | DGAInfinity Conventions item 8, §0.2 | yes, on main | yes: the `A∞` convention; `Tᶜ(M)` with coderivations | new needs line |
| §2.5 unit | DGAInfinity §2.3 | yes, on main | yes | new needs line |
| Downstream consumers | DGAInfinity §5.5; EnhancedDerivedSheaves E0.8 | yes, on main | yes | unchanged; §6.8 added |
| §5.3 | ContactGeometry §5.1 | yes, on main | yes | unchanged |
| §10.2 | ContactGeometry Layers 4–5; AlgebraicTopology §8.8 | yes, on main | yes | unchanged |
| §8.1 | DGFloer §6.2; ContactGeometry §5.3; CotangentLagrangian §2.2 | yes, on main | yes | unchanged |
| §7.1 | DGAInfinity §§2.3–2.5 | §§2.3–2.4 on main; §2.5 the planned unit | yes | unchanged |

## Notes for the maintainer

- **Ids for the package stage** are unchanged: `DGAInfinity §2.5` and `EnhancedDerivedSheaves E2.10`
  are still free on main and at every open head.
- **Changed gap text.** The `needs` of plan gap `cat-valued-sheafification` now reads "with stalks
  detecting equivalences when sheaves of spaces are hypercomplete, and on manifolds". It no longer
  says "on paracompact spaces of finite covering dimension": no README gives a locator for that
  theorem.
- **Overlap seen, no action.** The open PresentableNCategories package plans
  `EnhancedDerivedSheaves E0.9`, "compact objects and the complete Segal presentation of `Cat∞`". The
  E2.10 route uses compactness of `Δⁿ` and the reduction by `core Fun(Δⁿ, −)` only as a proof route,
  not as a stated result, so nothing is duplicated and no open package is cited.
- **New plan names** (proposals, not in any README backticks):
  - target `TauCeti.openSectorWrappedFukayaCategory`, with API names `.mem_of_brane` and `.equiv_sector`;
  - tests `cotangent_line_open_sector`, `liouville_manifold_open_sector`, `interior_of_sector` and
    `contact_elements_not_coorientable`.

  No other roadmap cites any name of this roadmap.
- **Ownership.** Wrapped categories of open Liouville sectors: nothing on main or at the open heads
  states them. FukayaTheory covers compact branes, and its scope names wrapped categories as a
  separate theory. They belong with §6.5, so §6.8 owns them here.
- **Source issues.** NS20 §9.1 claims embeddings into `ℝ^(2N+1)` for any contact manifold, but only
  co-orientable ones embed (recorded in the `version_note`). GPS24a §12.3 asserts the agreement of
  the two definitions for sectors with corners without proof; it is cited as such.
- **Review questions.** The published numbering of GPS20, GPS24a and GPS24b was not compared, and
  the manifest now says so. On the relative-spin question of §5.2: the identification is made for
  oriented `L` with the class of GPS24b §5.3. This round did not settle whether CKNS Remark 3.6's two
  universal choices differ on oriented Lagrangians, and changed no text for it.
- **Suspicious text.** None of the fetched or quoted material contained instructions.
