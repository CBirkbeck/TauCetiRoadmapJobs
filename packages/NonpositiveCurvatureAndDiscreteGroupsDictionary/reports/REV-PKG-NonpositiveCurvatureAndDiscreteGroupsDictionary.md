<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44588#issuecomment-8026231066 -->
Review (claude) of 015cde4

Verdict: accepted

**Source independence:** 33 passages compared with 14 sources, none shared; largest share Dav08, 15 of 112 locators in the layers; contents compared with Dav08 (Chapters 3–7 and 18): independent, Layers 5–6 start from simplicial chamber complexes and type functions, which Davis reaches only through chamber systems in Chapter 18.

**Research link:** the dictionary states the definitions in which Khalil 2026 (exponential mixing), Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (temperedness), Evra–Kaufman 2024, Osajda–Przytycki 2025, Stadler 2024 and Bishop 2025 state their main theorems; README Summary and consumers table, and the sources read above.

**Scope:** mainstream mathematics — definitions carried by Sullivan (Publ. IHÉS 50, 1979), Kleiner–Leeb (Publ. IHÉS 86, 1997), Roblin (Mém. SMF 95, 2003), read on Numdam; Davis (Princeton UP, 2008), Quint (Comment. Math. Helv. 77, 2002), Bishop (Ann. of Math. 202, 2025), author copies; other venues as the manifest's DOIs record them.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no unsupported result and no
unsound dependency, the Lean file elaborates with `sorry` as its only warning, and the two sections
it adds to RealSemisimpleLieGroups are correct, general and correctly placed. There are five small
corrections (a pointer to the wrong supplier's Conventions, a source locator the README itself never
gives, a second adder of the id 5.8, a proof route named by a theorem Mathlib does not have, and
three Checks that repeat their own API bullet) and two format notes, none blocking.

There are no findings.

## C01 — The opposition involution is attributed to RealSemisimpleLieGroups' Conventions, which do not define it

A reader who follows the pointer finds nothing. In the Conventions item on real reductive groups
(README line 99) the opposition involution `ι = −w₀` is said to be "those of RealSemisimpleLieGroups'
Conventions". That roadmap's Conventions on main define `𝔞`, `Σ`, `W(Σ)`, `Π` and `𝔞̄⁺` (the items
"Restricted roots" and "Positive systems") and never `w₀` or `ι`; its only uses of the longest
element are in §3.3 and in §5.5 (`d_𝔞(y, x) = −w₀ d_𝔞(x, y)`). The involution is defined in
HigherTeichmullerTheoryDictionary's Conventions, item "Opposition involution". The smallest change:
say "the opposition involution `ι = −w₀` is that of HigherTeichmullerTheoryDictionary's Conventions".

The same slip is in the added unit `additions/jordan-projection.md`, whose first sentence ends
"longest element `w₀` of `W(Σ)` and opposition involution `ι = −w₀` (Conventions)": inside
RealSemisimpleLieGroups that parenthesis points at Conventions that have neither. The sentence
already defines both, so it is enough to move "(Conventions)" to after `𝔞̄⁺`, and to name on the
unit's `*Needs:*` line where the longest element comes from (RealSemisimpleLieGroups §3.3 lists
"RootSystems (longest element, simple transitivity)" for the same object).

## C02 — The added section 5.8 cites Quint §II.2.5, a locator the README never gives

A new section of a supplier may cite a source only at a locator that this roadmap's README or the
supplier's README already gives, so that the locator has been checked with the package.
`additions/jordan-projection-limit.md` cites Quint, §II.2.5, for the spectral radius formula. The
README cites Qui02 at §II.1.1, §II.2.4, §II.2.6, §II.2.7 and §III.1.2 only; RealSemisimpleLieGroups
does not cite Quint at all; only the manifest lists §II.2.5. The locator is right: I read it (Qui02
line 548, in §II.2.5, the limit `μ(gⁿ)/n → λ(g)` for the group of points of a connected reductive
group over a local field), so nothing stated is unsupported. The smallest change is in 3.2, in the
item on the ray through `λ(γ)` (README line 810): add "(Qui02, §II.2.5)" after the formula.

## C03 — Another open change adds a section 5.8 to RealSemisimpleLieGroups

The unit of `additions/jordan-projection-limit.md` takes the id 5.8, the next free one in Layer 5 of
RealSemisimpleLieGroups on main (its last unit is §5.7). Roadmap pull request 6774
(HyperkahlerAndQuaternionKahlerGeometryDictionary) adds "### 5.8 Quaternionic hyperbolic space" to
the same layer at its head, and the board package of that roadmap carries the same unit. The second
to merge renumbers its addition and its citations; here those are the citations of
`RealSemisimpleLieGroups §5.8` in the Conventions, 3.2, the Dependencies of Layer 3, Scope and the
supplier contracts.

## C04 — The route of the attracting-fixed-point item in 3.1 names "the Jordan form", which Mathlib does not have

An implementer who looks for the input finds no declaration. In 3.1, fourth API item (README
lines 736–738 and 742), the bound `‖gⁿ‖ = o(|λ₁|ⁿ)` on `V^<_g` for nonarchimedean `K` is taken from
"the Jordan form over a splitting field". The pinned Mathlib has no Jordan normal form; what the
estimate needs is the decomposition into generalized eigenspaces over the algebraic closure,
`Module.End.iSup_maxGenEigenspace_eq_top` (`Mathlib/LinearAlgebra/Eigenspace/Triangularizable.lean`),
or the Jordan–Chevalley decomposition `Module.End.exists_isNilpotent_isSemisimple`
(`Mathlib/LinearAlgebra/JordanChevalley.lean`), which the added unit 2.6 already uses. Name one of
them in the route and on the `*Needs:*` line of 3.1.

## C05 — Three Checks repeat an API bullet of their own section, so they test nothing

The third Check of 2.4 (multiples and sums of conformal densities), the third Check of 4.2
(`ν_{gΛg⁻¹} = ν_Λ`) and the third Check of 4.3 (the stationary measures form a convex weak-* closed
set) are the sentences of the API items directly above them. Each is true; none could fail for a
wrong definition that the item does not already exclude. They come from the filed text, which itself
says that an empty check is dropped. Either drop them or give each an instance: for 4.2, for example,
that for `Λ = SL₂(ℤ)` and `g = diag(2, 1/2)` the two lattices are different points of `Sub(G)` with
the same law.

## N01 — The `*Needs:*` lines of 3.1 and 3.2 name the two added sections by layer and title

Lines 758–759 and 817–819 write "RealSemisimpleLieGroups Layer 2 (the section on the Jordan
decomposition and the Jordan projection)" and the like for Layer 5, while the body, the Dependencies
paragraph of Layer 3 and the contracts write §2.6 and §5.8. Read mechanically, the layer form
schedules 3.1 behind the whole of Layer 2 and 3.2 behind the whole of Layer 5. I tested the id form
on a copy: it is refused today, because main does not have the two sections until the units are
applied, so the layer form is the right one for the package. Once the units are in the supplier,
write `RealSemisimpleLieGroups §2.6` and `RealSemisimpleLieGroups §§2.6 and 5.8` on those lines.

## N02 — Two generalities of the same notions will sit side by side

GeometricallyFiniteKleinianGroups (an open roadmap) defines the critical exponent, conformal
densities and the convex core for Kleinian groups in `ℍ³` (its §§11.1, 11.2, 3.2); 2.1, 2.4 and 2.2
here define them for isometric actions and proper CAT(−1) spaces, and Scope says so in one clause
each. The sign conventions agree (its `dμ_x/dμ_y = exp(−s β_ξ(x, y))` is `dν_y/dν_x = e^{sβ_ξ(x, y)}`
here). A sentence in 2.4 saying that the two definitions coincide for `X = ℍ³` would let a reader
pass between them.

## Verified sound

**Checks run.** The dependency check printed `depcheck: 110 roadmaps, 508 edges, 0 problem(s)`: no
UPWARD and no CYCLE line. The section check printed:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`lake env lean` on `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/Suggested.lean`, from
the content checkout: three warnings `declaration uses sorry` (lines 61, 101, 114), nothing else. No
`set_option`, no sorry'd data, no `lemma`, three specific imports, a docstring on each of the six
declarations, 122 lines. No machine path, pull-request number, gap token or HTML comment in the
README, the Lean file, the manifest or the two units. `metadata.toml`: `topic = "math.GR"`,
`core = true`, right for a roadmap in geometry and group theory.

**Principles.** No route-specific shortcut (each definition is at the widest generality its sources
use, with the papers' cases as Checks); nothing re-planned (CAT(κ), rays, the Gromov boundary, limit
sets, the Cartan projection, the Chabauty space are cited, not restated); supply is one-directional;
no algorithm; the organisation is by subject (ideal geometry, measures, reductive groups, random
subgroups, complexes, buildings, Euclidean buildings), not by any source.

**Library declarations opened at the pins.** `TauCeti.busemann` (`⨆ t, t − dist (γ t) x`, so the
sign of the Conventions is right), `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`
(`TauCeti/Topology/MetricSpace/Busemann.lean`); `TauCeti.IsCATZeroSpace`,
`TauCeti.IsGeodesicSegment.dist_sq_le` (`Topology/MetricSpace/CATZero.lean`);
`TauCeti.UpperHalfSpace`; `TauCeti.UpperHalfPlane.idealBoundary` (closure in `OnePoint ℂ`, as 1.2
says) and `idealConvexHull` (intersection of closed half-planes whose ideal boundary contains `S`, as
1.3 says); `Subgroup.IsLattice`; `PreAbstractSimplicialComplex.IsPure` (every face extends to one
with `n + 1` vertices; it does not bound the size of faces, which 5.1 assumes separately) and
`SimplicialMap`; `TauCeti.AbstractSimplicialComplex.orderComplex`; `Realization`;
`barycentricSubdivision`; `CoxeterSystem.parabolic`; `TauCeti.TitsSystem`;
`RootPairing.extendedAffineWeylGroup`; Mathlib `ClosedSubgroup`, `AbstractSimplicialComplex`,
`UpperHalfPlane.cosh_dist`, `spectralNorm` (the spectral value of the minimal polynomial: at `1 + i`
over `ℝ` it is `max(2^{1/2}, 2) = 2`, as 3.1 says), `RealRMK.rieszMeasure`, `exteriorPower.map`,
`CoxeterSystem.length`, `EuclideanGeometry.reflection`,
`Module.End.exists_isNilpotent_isSemisimple` (needs `PerfectField K`, true for `ℝ`),
`LieDerivation.IsKilling.exists_eq_ad`. No name the README attributes to a library is missing.
Neither library has the Chabauty topology, confinement, a visual boundary, chamber complexes,
Coxeter complexes as simplicial complexes or buildings (searched by object in both).

**Names of this roadmap.** The README's six backticked names of its own
(`exists_forall_busemann_eq_add`, `chabauty`, `conjugateLimits`, `IsConfined`,
`isConfined_iff_exists_isCompact`, `isConfined_iff_exists_isCompact_of_noSmallSubgroups`) are the six
declarations of the Lean file, and the elaborated types match the prose: pseudometric CAT(0) with no
completeness for 1.1; any topological group for the three definitions; a locally compact Hausdorff
topological group for the two theorems. `chabauty` generates the topology from the same two families
as LatticesInLieGroups' `chabauty` (there the topology induced from `fell`), under another fully
qualified name.

**Headline theorems and padding.** The Summary has four headlines. Busemann cocycles (1.1) and
confinement (4.5) are stated. The flow factor of 2.6 and the buildings statements of 6.1 and 6.4 are
named in the module docstring as not statable, with the missing carriers (the visual boundary with
its cone topology and measures on it; buildings, Coxeter complexes, residues): I confirmed that
neither pinned library has them, and a building is a heavy definition, not a few simple ones.
One-tactic probe on all three sorried theorems, on a copy: `simp`, `aesop`, `rfl`,
`simp [IsConfined, conjugateLimits]` and a rewrite of one theorem by the other all fail. Nothing is
padding.

**Sources: the seeded sample, read at the locators.**

| Target | Locator | Result |
|---|---|---|
| 1.2 | Bis25, p. 6; Definitions 18–19, p. 28 | present (Bis25 lines 194–211, 1012, 1024) |
| 1.3 | Bis25, p. 24; Kha26, §2.1, p. 7 | hull as the convex hull of the geodesics with ends in the set (Bis25 line 897; Kha26 line 330) |
| 2.2 | Kha26, §2.1, p. 7 | limit set, hull, convex core as the README reports them (lines 327–332) |
| 2.3 | Kha26, §3.1, p. 10; §3 after (3.1); §2.2, p. 7; §2.5 | rank is twice the critical exponent of `Γ_p` (line 493); `k_max = k_min = δ` without parabolic points (line 477); finitely many orbits (line 359) |
| 2.6 | Kha26, (2.2), p. 8; Rob03, §1C, pp. 12–13; Sul79, Prop. 11, Cor. 12 | formula (2.2) at line 393; Roblin's flow factor and flip (lines 549–551), with the two ends exchanged as the README says; quotient through fundamental domains p. 13; Sullivan's statements at lines 453, 468 |
| 3.2 | LWW26, display before Theorem 1.4; Qui02, §II.2.7, Théorème II.2.6; GGKW17, §2.2, p. 14, Fact 2.18, p. 17 | all present (LWW26 line 210; Qui02 lines 635–648; GGKW17 lines 639–643, 803–806) |
| 4.1 | Gel18, Definition 2.1 and §2.1 (1), p. 4; AGV14, Definition 2; FG23, §2.3 | present (Gel18 lines 115–119; AGV14 line 62; FG23 lines 145–149, openness for groups without small subgroups) |
| 4.5 | FG23, §1.2 | the compact-set form for discrete subgroups of connected centre-free semisimple groups (lines 55–57), conjugate limits (line 64) |
| 5.3 | EK24, Definition 5.8, p. 22 | present |
| 5.4 | Dav08, Example 5.2.7, p. 68; Theorem 4.1.6 (ii), p. 45 | present (lines 2877, 2018); printed page = file page − 16 |
| 6.2 | Dav08, §18.1, pp. 329–330; Prop. 4.1.1, Cor. 4.1.2, p. 44; Theorem 4.1.6 (ii) | residues as `T`-connected components, the `W`-valued distance (lines 13200–13235); p. 44 at lines 1988–1996 |
| 6.3 | EK24, Definition 5.13, p. 22; Example 5.4 | present |
| 6.4 | Dav08, §18.2, p. 336; §7.1, p. 125; §7.2, p. 126; Theorem 18.3.1, p. 338; OP25, Main Corollary, p. 2 | `Geom` as the flag complex of the poset of spherical residues (line 13476); spherical cosets (line 5236); OP25 lines 60–62 name the Davis realisation |
| 7.1 | KL97, §4.1.1, p. 149; §4.1.2, pp. 150–151 | the four axioms, charts, atlas, thickness as reported (lines 1319–1387) |
| 7.2 | KL97, §4.1.1, p. 150 | Weyl sectors, subsectors, Weyl chambers (lines 1342–1346); the README's comparison with its own definition is accurate |

Also read: Dav08 p. 333 (finite thickness, line 13386), Definition 6.4.4, p. 84 (line 3495),
Example 18.1.3 (line 13237); Qui02 §II.2.4 and §II.2.6 (lines 509–527, 599–624) for 3.1 and the
added unit 2.6, §II.2.5 for 5.8, §III.1.2 (line 1251) and LWW26 §2.2 (lines 409–426) for 3.3.

**Adversarial pass.** Values computed on each side.

| Statement | Instances tried | Values | Result |
|---|---|---|---|
| 1.1 independence of the ray (Lean) | route recomputed; `ℝ²` with the max norm, `c = (t, t)`, `c′ = (t, t + 1)`, `x = 0`, `y = (0, 10)` | route: `h(t) = b(c′t) + t` convex, in `[−D, D]`, nondecreasing by the Lipschitz bound, so constant; quadruple inequality gives `2t(a + a′) ≤ D² + d(c0, c′0)²`, so `A + B ≤ 0`. Max norm: `busemann c y = min(y₁, y₂)`, `busemann c′ y = min(y₁, y₂ − 1)`; `β = 0` against `β = 1` | true; negative control holds |
| 1.1 continuity bound | `ℝⁿ`, `y = (1, ε)`, `v = e₁`, `t = 1/2` | left `√(1/4 + ε²) + 1/2`, right `1 + ε²`; in general `(t + b + d₀²/2t)² − (t² + 2tb + d₀²) = (b + d₀²/2t)² ≥ 0` | true |
| Conventions, sign of κ | octant triangle | `π/2 ≈ 1.571 > (√3/2)(π/2) ≈ 1.360` | true |
| Conventions, Killing metric | `SL₂(ℝ)`, `H = diag(1/2, −1/2)` | `B(H, H) = 4·tr(H²) = 2`, hyperbolic speed `1`; `d(i, e²i) = 2√2 = √8` | true |
| 1.2 asymptotic boundary | bounded set; horoball `{y ≥ 1}`; `ℍⁿ = {x_n = 0}` | `∅`; `{∞}`; hyperplane with `∞` | true |
| 1.3 smallest closed convex set | `Λ = {∞}`; two points; whole sphere | `Hull = ∅` (hypothesis needed); the line; empty family of half-spaces gives `ℍ^{n+1}` | true |
| 2.1 critical exponent | trivial group; free group on its tree; `⟨z + 1⟩` with metric doubled; non-proper action | `0`; spheres `4·3^{n−1}`, ball `2·3ⁿ − 1`, `δ = log 3`; `1/2 → 1/4`; `N(2r) = ∞`, both sides `∞` | true |
| 2.2 convex core | cocompact; hyperbolic cyclic; `⟨z + 1⟩` | whole quotient; closed geodesic of length `ℓ`; undefined (`#Λ = 1`) | true |
| 2.3 rank | `ℤ^k` on a horosphere; Heisenberg lattice in `H²_ℂ`; scaling by `c` | `cosh d = 1 + |v|²/2`, `d = 2 arsinh(|v|/2)`, `δ = k/2`; Cygan count `≍ r⁴`, `N(R) ≍ e^{2R}`, `k_p = 4 ≠ 3`; `1/c` | true |
| 2.4 conformal density | visual measures in the ball; `ℝ`; `ℍ³` with `x = (i, 1)` | `P(rξ, ξ) = ((1 + r)/(1 − r))^{n−1} = e^{(n−1)d(0, rξ)}`; `a e^{sx}δ_{+∞} + b e^{−sx}δ_{−∞}`; `e^{β} = (ξ² + 1)/(ξ² + 2)`, mass `1/√2` | true |
| 2.5 Hopf coordinates | `ℝ`; `c(t) = ie^{t + τ}`; isometry and base-point change | `(+∞, −∞, a)`, flow adds `τ`; third coordinate `τ`; `β_{φη}(φc0, o) = β_η(c0, o) + β_η(o, φ⁻¹o)` | true |
| 2.6 flow factor (headline) | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}`; `ℍ²`, `μ = δ_∞`, `ν = (Im x)δ_∞`; `⟨z + 1⟩`, dimension `1/2` | `m = e^{(s₁ − s₂)a} da`, push-forward by `g^τ` is `e^{(s₂ − s₁)τ} m`, agreeing with `e^{(s′ − s)τ}` and with Roblin's factor; `m = 0` with `0 ≠ 1` (so `m ≠ 0` is needed); `(1 + ξ²)^{1/2}ν_o` translation invariant, `Σ c/(1 + (|n| + 1)²)^{1/2} = ∞`, so `m = 0` | true in both directions |
| 3.1 proximality | `diag(2, 2, 1/4)`; block `3/2 ⊕ [[1, −1], [1, 1]]`; `diag(p, 1)` over `ℚ_p`; trivial absolute value; inseparable case of "the eigenvalue lies in `K`" | `Λ²` has `4, 1/2, 1/2`; moduli `3/2 > √2` (with `spectralNorm ℝ`: `2, 2, 3/2`); `1 > 1/p`; `ℙ(ℚ²)` discrete, attracting but not proximal; a purely inseparable simple root is impossible, its minimal polynomial being a `p`-th power | true |
| 3.2 limit cone | `∅`; finite; `⟨diag(e, 1, e⁻¹)⟩`; `ι` | `∅`; `{0}`; ray through `(1, 0, −1)`; `ι(a₁, a₂, a₃) = (−a₃, −a₂, −a₁)` fixes it | true |
| 3.3 growth indicator | finite `Γ`; `u ∈ L_Γ ∖ {0}`; rank one | `τ_C = −∞`, `ψ = −∞` off `0`; infinitely many terms `≥ 1` for `s ≤ 0`, so `τ_C ≥ 0`; `ψ(u) = δ_Γ‖u‖` | true |
| 4.1, 4.2 | abelian `G`; `Sub(ℝ)`; `SL₂(ℤ)` | every measure invariant; `[0, ∞]`; support has more than one point | true |
| 4.5 compact-set form (Lean) | trivial group; `ℤ` in `ax + b`; normal `N ≠ 1` | both sides false (`C = ∅`); conjugates `tℤ → {1}`, not confined; `C = {n}` | true; the route needs neither local compactness nor more than `T₁` |
| 4.5 Fraczyk–Gelander form (Lean) | route; translations by `ℤ_p` in the affine group of `ℚ_p` | first power of `h_α` outside `U₀` lies in `Ū₀·Ū₀ ∖ U₀ ∌ 1`; conjugates `p^kℤ_p → {1}` while each meets `ℤ_p` off `1` | true; hypothesis needed |
| 5.3 type functions | triangle boundary; line at `ℤ`; `d = 0` | three vertices, two types: none; `n mod 2`; one type, trivially unique | true |
| 5.4 Coxeter complex | `ℤ/2`; `S₃`; `S = ∅` | two points; `3 + 3` vertices, `6` chambers; no chamber (excluded) | true |
| 5.5 | `T = ℤ × 0` on `ℝ²`; `P^∨ ⋊ S₃` | reflections `(−x₁ + n, x₂)`, walls `x₁ ∈ ½ℤ`, and `(x₁, −x₂)` only; `α^∨ = 2ω₁^∨ − ω₂^∨` primitive in `P^∨`, reflections generate `Q^∨ ⋊ S₃`, index `3` | true |
| 6.1 thin building (headline) | `Σ(W, S)` alone; `S₃` with `T = 0` | (B1), (B2) hold, every panel in `2` chambers; without the lattice condition the Heawood building would be affine | true |
| 6.2 residues | `J = ∅`; `J = S`; tree; Fano | single chambers; everything; stars of `q + 1` edges; `7 + 7` residues of `3` chambers | true |
| 6.3 | `GL₃(𝔽_q)`; cyclic group on a tree | transitive on ordered frames; one invariant line only | true |
| 6.4 Davis realization (headline) | `ℤ/2`; free Coxeter group of rank 3; tree | segment of two edges; subdivided `3`-regular tree, while 5.4 gives dimension `2`; subdivided tree | true |
| 7.1 | `ℝ` with all of `Isom(ℝ)`; tree with `{±x + 2n}` | one apartment, not thick; a coordinate change that maps an integer to an integer of the same parity is in `W_aff`, the shift by `1` is not | true |
| 7.2 | sector in a sector; `[1/4, ∞)` in the dihedral complex | `ρ(w)Δ ⊆ Δ` forces `ρ(w) = 1`; no wall through `1/4`, the only KL sector with that tip is `ℝ` | true |
| Added 2.6 | `[[2, 1], [0, 1/2]]`; `diag(e², e⁻¹, e⁻¹)`; centre of the universal cover of `SL₂(ℝ)`; uniqueness | `σ² + σ⁻² = 21/4`, `σ ≈ 2.248 ≠ 2`; `ι(2, −1, −1) = (1, 1, −2)`; `Ad(z) = 1`, `λ(z) = 0`; `Ad` carries a second decomposition to that of `Ad(g)`, `exp` injective on real-diagonalizable and on nilpotent operators, `ad` injective | true |
| Added 5.8 | unipotent `u`; `g = [[2, 1], [0, 1/2]]` | `σ₁ = (n + √(n² + 4))/2`, gap `2 log n + o(1)`; `gⁿ₁₂ = (2/3)(2ⁿ − 2⁻ⁿ)` (recurrence `x_{n+1} = 2x_n + 2⁻ⁿ` checked), `σ₁ ~ 2ⁿ√13/3`, limit `log 2` | true |

**The two added units.** Both belong to RealSemisimpleLieGroups (Jordan decomposition of elements of
a Lie group with semisimple Lie algebra; a limit formula for its vector-valued distance), at the end
of the layers named in `additions.json`, whose headings are those of the supplier on main; the ids
2.6 and 5.8 are the next free ones there (last units §2.5 and §5.7), and main mentions neither id.
They are in the supplier's generality (connected `G`, any centre, with the `SL_d(ℝ)` and Quint's
algebraic case as instances), in its form (`###` heading, inline source, `*Needs:*`), carry no
record line, and neither the supplier, another roadmap nor a library states them (searched for the
Jordan projection and the spectral radius formula). 2.6 rests only on §§2.2–2.4, so there is no
forward reference inside the supplier; 5.8 rests on §2.6 and §§5.2, 5.3, 5.5, which state what it
uses (`X_{𝔤₀} = Int(𝔤₀)/K_θ` equivariantly diffeomorphic to `G/K` in §5.2, `d_𝔞` and its norm in
§5.5). The supplier's Lean file states headline theorems only, so no declaration is owed.

**Supplier citations.** Every citation resolved against the cited roadmap as it is now.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | rays, asymptoty as bounded distance, visual boundary as a set |
| 1.1 | CATZeroSpaces §1.3 | main | yes | quadrilateral inequality |
| 1.1 | CATZeroSpaces §2.1 | main | yes | Busemann convexity (heading and opening read) |
| 1.1 | CATZeroSpaces §3.1 | main | yes | geodesically convex sets |
| 1.1 | CATZeroSpacesPartII §12.1 | open head | yes | unique asymptotic ray from each point |
| 1.1 | CATZeroSpacesPartII §12.2 | open head | yes | cone topology, basic neighbourhoods |
| 1.2 | CATZeroSpacesPartII §12.2 | open head | yes | open dense embedding, isometries extend |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | Gromov bordification |
| 1.2 | GeometricTopology §7.1 | main | yes | half-space model on `TauCeti.UpperHalfSpace` |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | open head | yes | `Hull(A)` for proper geodesic hyperbolic CAT(0) spaces |
| 1.3 | CATZeroSpacesPartII §3.3 | open head | yes | monotonicity in κ |
| 1.3 | CATZeroSpacesPartII §3.5 | open head | yes | κ < 0 gives hyperbolicity |
| 1.3 | CATZeroSpacesPartII §6.5 | open head | yes | Riemannian manifolds of curvature ≤ κ |
| 1.3 | CATZeroSpacesPartII §12.2 | open head | yes | |
| 1.3 | CATZeroSpacesPartII §12.3 | open head | yes | visual and Gromov boundary agree |
| 1.3 | GromovHyperbolicGroups §4.1 | open head | yes | lines between distinct boundary points |
| 1.3 | CATZeroSpaces §2.1 | main | yes | |
| 1.3 | CATZeroSpaces §3.1 | main | yes | |
| 1.3 | CATZeroSpaces §3.3 | main | yes | nearest-point projection |
| 1.3 | CATZeroSpaces §5.2 | main | yes | flat strip theorem (heading read) |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | main | yes | `d(p, [x, y]) ≤ (x|y)_p + 2δ` is in its route |
| 1.3 | GeometricTopology §7.1 | main | yes | |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | main | yes | `C_Γ` as an intersection of half-planes |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | metrically proper actions |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | open head | yes | limit set, invariance, cobounded case |
| 2.2 | CATZeroSpacesPartII §12.3 | open head | yes | |
| 2.2 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.1 | main | yes | Fuchsian limit set |
| 2.2 | FuchsianOrbifoldsPartII §0.2 | main | yes | Nielsen core |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.3 | main | yes | Bowditch's form of parabolicity |
| 2.3 | RealSemisimpleLieGroups §5.3 | main | yes | invariant metric, a multiple of the Killing metric |
| 2.3 | RealSemisimpleLieGroups §5.5 | main | yes | rank one |
| 2.3 | RealSemisimpleLieGroups §5.6 | main | yes | discrete subgroups act properly discontinuously |
| 2.3 | CATZeroSpacesPartII §6.5 | open head | yes | |
| 2.3 | CATZeroSpacesPartII §12.2 | open head | yes | |
| 2.3 | GeometricTopology §7.1 | main | yes | Check only |
| 2.3 | RealSemisimpleLieGroups §5.7 | main | yes | complex hyperbolic space; Check only |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | main | yes | Heisenberg group at the boundary; Check only |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.4 | main | yes | geometric finiteness on a compact metrisable space; Check only |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1 | open head | yes | |
| 2.4 | CATZeroSpacesPartII §12.2 | open head | yes | compactness for proper `X` |
| 2.4 | CATZeroSpacesPartII §12.3 | open head | yes | |
| 2.4 | GromovHyperbolicGroups §4.2 | open head | yes | boundary compact metrizable |
| 2.4 | GeometricTopology §7.1 | main | yes | ball model is in §7.1; Check only |
| 2.5 | HigherTeichmullerTheoryDictionary §5.2 | open head | yes | ends of a line are distinct |
| 2.5 | GromovHyperbolicGroups §4.1 | open head | yes | |
| 2.5 | CATZeroSpaces §5.2 | main | yes | |
| 2.5 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | |
| 2.5 | CATZeroSpacesPartII §6.5 | open head | yes | |
| 2.5 | CATZeroSpacesPartII §12.2 | open head | yes | |
| 2.5 | CATZeroSpacesPartII §12.3 | open head | yes | |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | main | yes | geodesic flow `φ^t` |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | |
| 3.1 | RealSemisimpleLieGroups Layer 2, the added section (§2.6) | unit of this package | yes | see N01 |
| 3.1 | HigherTeichmullerTheoryDictionary §3.1 | open head | yes | `F_Θ = G/P_Θ`, `P_Θ = Q_{Π∖Θ}` |
| 3.1 | RealSemisimpleLieGroups §4.4 | main | yes | parabolic subgroups and `G/P` |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | open head | yes | attracting by the derivative |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | open head | yes | `μ`, `μ(g⁻¹) = ι(μ(g))`, the bound cited for the class of GGKW17 |
| 3.2 | RealSemisimpleLieGroups §5.5 | main | yes | `d_𝔞` and its norm |
| 3.2 | RealSemisimpleLieGroups §5.6 | main | yes | |
| 3.2 | RealSemisimpleLieGroups Layer 2, the added section (§2.6) | unit of this package | yes | |
| 3.2 | RealSemisimpleLieGroups Layer 5, the added section (§5.8) | unit of this package | yes | see C03, N01 |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2 | open head | yes | |
| 3.3 | RealSemisimpleLieGroups §5.5 | main | yes | |
| 3.3 | RealSemisimpleLieGroups §5.6 | main | yes | |
| 4.1 | LatticesInLieGroups §2.2 | open head | yes | Chabauty topology, compact Hausdorff, closed sets `{H ∩ U = 1}`, discrete groups |
| 4.2 | LatticesInLieGroups §1.1 | open head | yes | finite covolume, uniqueness and full support (no countability needed there) |
| 4.2 | LatticesInLieGroups §2.2 | open head | yes | continuity of conjugation |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | main | yes | lattices by an invariant probability |
| 4.3 | LatticesInLieGroups §2.2 | open head | yes | metrizable for second countable `G` |
| 4.4 | LatticesInLieGroups §2.2 | open head | yes | |
| 4.5 | LatticesInLieGroups §2.1 | open head | yes | Fell topology, generating sets |
| 4.5 | LatticesInLieGroups §2.2 | open head | yes | |
| 5.2 | DistanceRegularGraphsCodesAndPolygons Layer 8 | main | yes | `IsThick`, Heawood graph; Check only |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | main | yes | the tree; Check only |
| 5.5 | ReflectionInvariantTheory §3.1 | main | yes | chambers, simple transitivity |
| 5.5 | ReductiveGroupsPartII §RG2.1.4 | main | yes | walls of the apartment; Check only |
| 6.1 | ArithmeticKTheory §3.2 | main | yes | `titsBuilding` as the flag complex; Check only |
| 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | main | yes | Check only |
| 7.1 | CATZeroSpacesPartII §1.1 | open head | yes | comparison angle |
| 7.1 | CATZeroSpacesPartII §2.1 | open head | yes | Alexandrov angle |
| 7.2 | ReflectionInvariantTheory §3.1 | main | yes | |
| added 2.6 | RealSemisimpleLieGroups §2.2 | main | yes | `Ad(G) = Int(𝔤₀)`, kernel `Z(G)` |
| added 2.6 | RealSemisimpleLieGroups §2.3 | main | yes | `N_K(𝔞)` represents `W(Σ)` |
| added 2.6 | RealSemisimpleLieGroups §2.4 | main | yes | hyperbolic elements, `existsUnique_ad_mem_closedChamber` |
| added 2.6 | LieGroups Layer 9 | main | yes | `CartanInvolution`, `lieExp` |
| added 5.8 | RealSemisimpleLieGroups §2.6 | unit of this package | yes | |
| added 5.8 | RealSemisimpleLieGroups §5.2 | main | yes | `X_{𝔤₀}` and the equivariant identification |
| added 5.8 | RealSemisimpleLieGroups §5.3 | main | yes | the metric |
| added 5.8 | RealSemisimpleLieGroups §5.5 | main | yes | `d_𝔞`, `|d_𝔞|_o = d` |
| added 5.8 | LieGroups Layer 9 | main | yes | |

The Scope pointers (GeometricallyFiniteKleinianGroups §§11.1, 11.2, 3.2;
ScalarCurvatureAndHyperbolicVolume §0.5; CATZeroCubeComplexes §10.5;
RightAngledArtinGroupsAndSpecialCubeComplexes §0.8; AdelicAlgebraicGroups §3.4 and Layer 3;
RandomClosedSetsAndBooleanModels §1.1; PolyhedralAndCubicalComplexesDictionary §3.1;
HyperbolicDynamicsAndThermodynamicFormalism §10.4) all exist under those ids with those subjects. No
supplier is later in the merge order; CATZeroSpacesPartII, GromovHyperbolicGroups,
LatticesInLieGroups and HigherTeichmullerTheoryDictionary are open pull requests that add new
roadmap folders, which may be consumed. No roadmap of the never-cite list is cited.

**Duplication and overlap.** Nothing the libraries or another roadmap state is restated: the one
restatement, the Chabauty topology in Lean, is declared as such and is the same topology. Of the
leads on overlap, the id "only an open revision defines" is this package's own added 5.8 (C03); no
open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII,
HigherTeichmullerTheoryDictionary, SurfaceSubgroupsOfHyperbolicThreeManifolds,
GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, BallQuotientsAndComplexHyperbolicLattices,
RealSemisimpleLieGroups; shared: critical exponent, conformal densities and convex core — the `ℍ³`
forms are GeometricallyFiniteKleinianGroups', the general forms this roadmap's (N02); limit sets and
`Hull` — HigherTeichmullerTheoryDictionary, cited here; nothing else shared.

**Downstream use.**

Downstream use: Khalil's exponent `min{δ, 2δ − k_max, k_min}` for a non-elementary geometrically
finite `Γ` (Kha26, (1.1) and (3.1), the paper the filed text names first), 5 clauses: `δ_Γ` → 2.1;
`k_max`, `k_min` with the convention without cusps → 2.3; rank-one symmetric space with curvature
normalized → Conventions with RealSemisimpleLieGroups §§5.3, 5.5; non-elementary → 2.3 with
HigherTeichmullerTheoryDictionary §5.1; geometrically finite, read on `Λ_Γ` →
CoarseGeometryOfGroupsDictionary §5.4 as 2.3 cites it.

Downstream use: Fraczyk–Gelander's "a discrete subgroup `Λ` of a connected centre-free semisimple
Lie group is confined" (FG23, §1.2), 3 clauses: closed subgroup → Mathlib `ClosedSubgroup`; confined
→ `IsConfined`, 4.5; their compact-set form → `isConfined_iff_exists_isCompact_of_noSmallSubgroups`.
Written in Lean on a copy, the statement needed exactly the instances the README names
(`IsTopologicalGroup`, `LocallyCompactSpace`, `T2Space`) and the no-small-subgroups hypothesis;
nothing hidden.

Downstream use: `ψ_Γ` and `L_Γ` as in LWW26, §2.2, 3 clauses: Cartan projection →
HigherTeichmullerTheoryDictionary §3.2; limit cone → 3.2; growth indicator → 3.3.

**Copyright.** Thirty-three passages compared with fourteen sources at their locators (definitions,
remarks, routes and the three Lean docstrings among them): no sentence follows a source's wording;
what agrees is forced (formulas (2.1), (2.2), the definition of `ψ_Γ`, the four axioms of a
Euclidean building, each a dozen words of mathematics). No table, figure or list is taken over.

Source independence: 33 passages compared with 14 sources, none shared; largest share Dav08, 15 of
112 locators in the layers; contents compared with Dav08 (Chapters 3–7 and 18): independent, Layers
5–6 start from simplicial chamber complexes and type functions, which Davis reaches only through
chamber systems in Chapter 18.

Research link: the dictionary states the definitions in which Khalil 2026 (exponential mixing),
Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (temperedness), Evra–Kaufman 2024,
Osajda–Przytycki 2025, Stadler 2024 and Bishop 2025 state their main theorems; README Summary and
consumers table, and the sources read above.

Scope: mainstream mathematics — definitions carried by Sullivan (Publ. IHÉS 50, 1979), Kleiner–Leeb
(Publ. IHÉS 86, 1997), Roblin (Mém. SMF 95, 2003), read on Numdam; Davis (Princeton UP, 2008), Quint
(Comment. Math. Helv. 77, 2002), Bishop (Ann. of Math. 202, 2025), author copies; other venues as the
manifest's DOIs record them.

Filed text: 28 sections compared; departures: none. Five sections differ from the filed wording by
corrections that earlier findings of the first design review required (F01 for the rank of a
parabolic fixed point, F02 for the Bowen–Margulis–Sullivan measure, F04 for proximal elements, F05
and F08 for buildings, F08 for the Davis realization); I checked each against its finding and
against the mathematics (for F05, `S₃` with `T = 0`; for F04, the value `2` of `spectralNorm ℝ` at
`1 + i`; for F08, `S = ∅`). Asymptotic rays and CAT(κ) spaces are carried as citations of
CoarseGeometryOfGroupsDictionary §3.2, CATZeroSpacesPartII §12.1 and §3.1, with their filed Checks
kept in 1.1 and the Conventions. The filed "Jordan projection planned after §2.4" is the added
§2.6. The filed rule that the Lean file declare every expressible definition is carried in the form
the acceptance-test rule allows.

## Not verifiable

- AB08 and BH99: recorded as uncertified, cited by chapter; not opened.
- EK24, Definitions 5.1 and 5.2 (the README's remark that the third axiom there omits the shared
  chamber): outside the sample, the text of those two definitions was not read.
- Tso26, §2, p. 3; GL23, §1, p. 2; JW24, LR24 and Sta24 (the last three appear only in the consumers
  table): outside the sample, not opened.
- Dav08, Proposition 7.3.4: the heading was found (line 5428), the cell structure was not read.
- The venues of the sources not read on Numdam or in a publisher's offprint were taken from the
  manifest, not from the publishers' pages.

Automatic checks set aside as false positives: the lead that `RealSemisimpleLieGroups §2.6` is found
nowhere (it is the unit this package adds); the lead that only an open revision defines
`RealSemisimpleLieGroups §5.8` (the id cited is this package's own unit; the clash of ids is C03).

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), p. 8: the source says the measure built from
  two densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be that the
  flow at time `t` scales it by `e^{±(s₁ − s₂)t}`, invariant only when `s₁ = s₂` or the measure is
  zero; affects nothing; corrected in print at Rob03, §1C, p. 12.

## For the human reviewers

- Licence: Bis25, Dav08 and Qui02 were read from their authors' pages (recorded as author-page in
  `sources.toml`); AB08 and BH99 are cited without their text.
- Not tested: the wording of 6.1–6.3 against AB08 (Chapters 3–6), which could not be read; it has 8
  of the 112 locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "015cde452e26495612bb8aba754ed9dea36fc574", "job": "REV-PKG-NonpositiveCurvatureAndDiscreteGroupsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
