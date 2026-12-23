<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43638#issuecomment-7992821639 -->
Review (claude) of 2c95ffc

Verdict: needs_changes

**Source independence:** 9 passages compared with 8 sources (Kha26, Rob03, LWW26, EK24, KL97, FG23, Gel18, Dav08), none shared beyond definitions of at most a dozen words that can be written one way; largest share Dav08, 15 of 102 locators; contents compared with Dav08: independent.

**Research link:** the sections are the vocabulary in which Khalil 2026 (exponential mixing), Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (growth indicator and temperedness), Evra–Kaufman 2024 (buildings as expanders), Kleiner–Leeb 1997 and Stadler 2024 (Euclidean buildings) and Osajda–Przytycki 2025 (Davis complexes) state their theorems; README Summary and the sources read.

**Scope:** mainstream mathematics — headline notions are in Rob03 (Mém. Soc. Math. Fr. 95, 2003), Sul79 and KL97 (Publ. Math. IHÉS 50, 1979; 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton University Press, 2008), Kha26, FG23, EK24; the first three verified on Numdam's records, the others from the copies read and the filed DOIs.

1. **F01** (P2) In 2.3 geometric finiteness is asked of the action on `∂X`, which holds only when the limit set is all of `∂X`

   A reader who follows the citation gets a notion that excludes every geometrically finite group of
   infinite covolume, which are the groups Khalil's theorem is about, so the cited finiteness of cusp
   classes (and through it the filed clause on `k_max` and `k_min`) covers less than it says. The
   cited remark of 2.3 (line 408) reads "when `Γ` is geometrically finite
   (CoarseGeometryOfGroupsDictionary §5.4, for its action on `∂X`)". That section calls a convergence
   action on a compact metrisable `Y` geometrically finite when *every point of `Y`* is conical or
   bounded parabolic, and its §5.2 defines a conical point `p` by a sequence with `γ_n p → a` and
   `γ_n y → b ≠ a` for all `y ≠ p`. Take a Schottky group in `PSL₂(ℝ)` and a point `p` of its domain
   of discontinuity on the circle: a sequence of distinct `γ_n` converges, off one repelling point of
   the limit set, to one attracting point, so `γ_n p` and `γ_n y` have the same limit and `p` is not
   conical; its stabilizer is finite, so it is not parabolic. The group is convex cocompact, hence
   geometrically finite in the sense of Kha26, §2.1, p. 7 (every *limit point* radial or bounded
   parabolic; Kha26 lines 337–339), and not in the sense written. The smallest change: "for its action
   on `Λ_Γ`, when `Λ_Γ` has at least three points". On the Schottky group every point of the Cantor
   set `Λ_Γ` is conical, as it should be. The cited remark of 2.6 should refer to the same notion.

2. **F02** (P2) The cited remark of 2.6 on geometrically finite groups is false for elementary groups, and Sullivan's §4 does not contain it

   The sentence (line 568) says that for a geometrically finite discrete group of isometries of real
   hyperbolic space `m_Γ` is finite, has full support on the nonwandering set, and normalizes to the
   unique measure of maximal entropy, citing "Sul79, §4; Kha26, §2.3, p. 8". With the
   Bowen–Margulis–Sullivan measure defined, as 2.6 defines it, from any invariant conformal density of
   dimension `δ_Γ`: for the trivial group `δ = 0`, a constant family `ν_x = ν` is such a density, and
   `m = ν × ν × dt` has infinite mass on `GX/Γ = GX`; for `⟨z ↦ z + 1⟩` on `ℍ²`, `δ = 1/2`, the only
   density of that dimension is carried by `{∞}`, and `m = 0` because `(∞, ∞) ∉ ∂²X`, so there is
   nothing to normalize; for `⟨z ↦ 2z⟩` the nonwandering set is two periodic orbits of entropy `0` and
   the measure of maximal entropy is not unique. Kha26 states the result under its standing
   assumption, fixed at the end of its §2.1, that `Γ` is non-elementary (Kha26 lines 354–356,
   395–399); the filed text also says "non-elementary". Sul79, §4 (Sul79 lines 438–469) constructs
   the measure, Proposition 11 and Corollary 12, and proves nothing about geometrically finite groups
   or entropy. The smallest change: "for a non-elementary geometrically finite discrete group (2.3)",
   cited to Kha26, §2.3, p. 8, with Sul79, §4, Proposition 11 and Corollary 12 cited for the
   construction of `m` only.

3. **F03** (P2) The densities of 2.4 and 2.6 need `ξ ↦ β_ξ(x, y)` to be measurable, and no section provides it

   Without it the defining equation `ν_y = e^{s β_ξ(x, y)} ν_x` of 2.4 (through
   `MeasureTheory.Measure.withDensity`), the density of `m_{μ,ν}` on `∂²X × ℝ` in 2.6, and the limit
   argument behind Patterson's construction cannot be written. The API of 1.1 has existence,
   independence of the ray, the cocycle law, equivariance, rays and horoballs, and nothing on the
   dependence on `ξ`; CATZeroSpacesPartII §12.2 defines the cone topology and proves compactness, and
   neither it nor any other supplier read here mentions Busemann functions at ideal points. The fact
   is available at the locator 1.1 already cites: Rob03, §1A, p. 7, records the continuity of
   `(ξ, x, y) ↦ β_ξ(x, y)` on `∂X × X²` (Rob03 lines 291–294). The smallest change is one API item in
   1.1, for a proper CAT(0) space with the cone topology of CATZeroSpacesPartII §12.2: the map
   `(ξ, x, y) ↦ β_ξ(x, y)` is continuous, with that locator, and 2.4 and 2.6 then need nothing new
   since they already list §1.1. Tested on `ℝⁿ`: `β_ξ(x, y) = ⟨y − x, v⟩` is continuous in the unit
   vector `v`.

4. **F04** (P2) Over `ℝ`, Mathlib's `spectralNorm` is not the modulus on `ℂ`, so the eigenvalue moduli of 3.1 are wrong for the real matrices of its own Checks

   Section 3.1 (line 615) takes `K` complete for any absolute value and names `spectralNorm` as the
   extension to `K̄`. At the pin, `spectralNorm K y` is `spectralValue (minpoly K y)`, the supremum of
   `‖a_n‖^{1/(deg − n)}` over the coefficients (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`),
   and it is shown to be the extension of the norm only under `IsUltrametricDist K`
   (`spectralNorm_eq_invariantExtension`). For `1 + i` over `ℝ` the minimal polynomial is
   `X² − 2X + 2`, so the value is `max(2^{1/2}, 2) = 2`, not `√2`. Take the block matrix of `3/2` and
   `[[1, −1], [1, 1]]` in `GL₃(ℝ)`: its eigenvalue moduli are `3/2 > √2 = √2`, so it is proximal;
   with `spectralNorm` they read `2 = 2 > 3/2`, not proximal. The smallest change: name
   `spectralNorm` for nonarchimedean `K` and, for `K = ℝ` or `ℂ` (the only complete archimedean
   fields), the usual norm of `ℂ`; the same in the *Needs:* line and the Mathlib contract.

5. **F05** (P2) The definition of an affine building in 6.1 admits finite Coxeter groups, so the Heawood graph is both spherical and affine

   Section 6.1 (line 1145) calls a building of type `(W, S)` affine when `(W, S)` is the Coxeter
   system of a discrete reflection-generated Euclidean Coxeter complex, and 5.5 lets `W_aff` be any
   group generated by reflections with finite rotational part. The finite group `S₃` acting on `ℝ²`
   (`T = 0`) is generated by reflections and discrete, its alcove is a chamber and its Coxeter system
   is `(S₃, {s₁, s₂})`; so the second Check of 6.1, the Heawood graph of type `A₂`, is an affine
   building by the definition as written, and so is every spherical building. Kleiner and Leeb do
   allow a trivial translation group (KL97, §4.1.1, p. 150: for an irreducible complex `T` is trivial,
   a lattice or dense), which is why "discrete" alone does not exclude it, while the source cited
   for the classification by type says Euclidean when `W` is a Euclidean reflection group (Dav08,
   §18.1, p. 330; Dav08 lines 13233–13234). The filed text says the translations form a lattice in the
   discrete case. The smallest change: ask in 6.1 that `W_aff` be discrete and cocompact on `E`
   (equivalently `T` a lattice spanning `V`). Tested: `S₃` with `T = 0` is excluded, `Ã₁` and `Ã₂` of
   the Checks of 5.5 stay.

6. **F06** (P2) The section planned for RealSemisimpleLieGroups Layer 2 rests on §5.5 of that roadmap, three layers later

   An implementer of the new Layer 2 section would be held behind Layer 5, and the supplier's own
   guide says Layer 5 needs Layers 0–2, so at the level of layers the addition closes a cycle. The
   supplier contract (line 1556) and the plan's entry for the Jordan projection include
   `λ(g) = lim μ(gⁿ)/n` "with `μ` the vector-valued distance of §5.5", and the Check on the unipotent
   element compares with the Cartan projection. RealSemisimpleLieGroups §5.5 defines that distance
   from `kakDecomposition` and proves it well defined there. Everything else in the entry (the
   decomposition, `λ`, conjugation invariance, powers, inverses, eigenvalue moduli of `Ad`, the
   `SL_d(ℝ)` formula) rests on §§2.2–2.4 and does belong to Layer 2. The smallest change a design can
   make: keep the Layer 2 entry without the limit formula and that Check, and plan the formula
   `λ(g) = lim d_𝔞(o, gⁿ·o)/n` as a second entry, a section at the end of RealSemisimpleLieGroups
   Layer 5 whose needs are §5.5 and the Layer 2 section; 3.2 then cites the Layer 5 section for the
   item on rays through `λ(γ)`.

7. **F07** (P2) The conjugation invariance of the limit cone in 3.2 rests on a bound that its supplier only cites, for a smaller class of groups

   The item (line 693) stands under "proved here unless cited" and is not marked cited; it uses
   `‖μ(g₁g₂) − μ(g₁)‖ ≤ ‖μ(g₂)‖`. HigherTeichmullerTheoryDictionary §3.2 lists that bound as "cited,
   not proved here", for the class of GGKW17 (finite unions of components of real points of algebraic
   groups). The groups of this roadmap's Conventions include connected semisimple groups with finite
   centre that are not linear, for example the double cover of `SL₂(ℝ)`, which is outside that class;
   RealSemisimpleLieGroups §5.5 proves `G`-invariance, the symmetry under `−w₀` and the norm of the
   vector-valued distance, and not that it is `1`-Lipschitz. So nothing proves the bound where the
   item is stated. The smallest change: mark the item "cited, not proved here" for the class of
   GGKW17, Fact 2.18, as the supplier does (the invariance under `ι` in the same bullet is proved and
   stays).

8. **F08** (P2) For the Coxeter system of rank zero the complex of 5.4 is empty, and its first API statement fails

   With `S = ∅`, a case Mathlib's `CoxeterSystem` allows, `W` is trivial and the vertex set, a union
   over `s ∈ S`, is empty; a Mathlib complex has no empty face, so there is no chamber, the chamber
   graph is empty and not connected, while "its chambers are in bijection with `W`" asks for one. So
   "`Σ(W, S)` is a thin chamber complex of dimension `#S − 1`" (line 1045) is false there, and with it
   the dimension statement of 6.1. The Conventions already treat `#S = 1` with care (the empty
   panel); rank zero needs the hypothesis. The smallest change: "with `S` finite and nonempty" in 5.4,
   6.1 and 6.4. The same kind of slip, one word: in 3.2 "`L_S = {0}` exactly when `μ(S)` is bounded"
   needs `S` nonempty (`L_∅ = ∅`).

**Summary.** The design is careful and almost all of it survives recomputation: the routes of 1.1,
1.3, 4.5, 6.1 and 7.2 are correct as written, the fifteen sampled targets match their sources at the
locators given, and every supplier section and library name cited exists. Changes are needed on
eight points, each a sentence or two: geometric finiteness is taken on the wrong space in 2.3, a
cited remark of 2.6 is false without "non-elementary" and is not in the section of Sullivan it
cites, the continuity of the Busemann cocycle in the ideal point is used and provided nowhere,
`spectralNorm` is not the modulus over `ℝ`, the definition of an affine building admits finite
Coxeter groups, the planned Jordan-projection unit of Layer 2 rests on a section of Layer 5, one
item of 3.2 rests on a bound nobody proves at its generality, and 5.4 fails in rank zero. There are
eleven small corrections and one format note, none blocking.

## C01 — The inequality quoted for finite index in 2.1 gives the bound that was already known

The parenthesis (line 325) cites `d(o, γ′γ_i o) ≤ d(o, γ′o) + d(o, γ_i o)`, which yields
`P_Γ ≥ c·P_{Γ′}`, that is `δ_Γ ≥ δ_{Γ′}` again. The other direction needs
`d(o, γ′γ_i o) ≥ d(o, γ′o) − d(o, γ_i o)`, so that `P_Γ(s) ≤ (Σ_i e^{s d(o, γ_i o)}) P_{Γ′}(s)`.
Checked on `2ℤ ≤ ℤ` acting on `ℝ` with `γ_1 = 1`: `|2n + 1| ≥ |2n| − 1`.

## C02 — Upper semicontinuity of `ψ_Γ` at `0` uses the finiteness that 3.3 only cites

The one-line argument (line 728) covers `u ≠ 0`. At `0`, `ψ_Γ(u′) = ‖u′‖ψ_Γ(u′/‖u′‖) → 0` needs
`sup ψ_Γ < ∞` on the unit sphere, that is `τ_𝔞 < ∞`, which is the cited bound `ψ_Γ ≤ 2ρ`. Say that
the item is proved for `u ≠ 0` and at `0` follows from the cited bound.

## C03 — Attracting fixed points are defined on compact Hausdorff spaces, and `ℙ(V)` is not compact for a complete field that is not locally compact

Section 3.1 defines the notion for a compact Hausdorff `Y` (line 624) and then applies it to
`ℙ(V)` over every complete valued field; for `ℂ_p` the projective line is not compact. The
definition uses no compactness, so "a topological space `Y`" repairs it. In the same route,
`g/|λ₁|` (line 650) is not an element of `GL(V)` when `K` is nonarchimedean, `|λ₁|` being a real
number; the argument only needs that `gⁿ` and `g⁻ⁿ` on `V⁺_g` have norms `|λ₁|^{±n}` up to a
polynomial factor.

## C04 — HigherTeichmullerTheoryDictionary §4.2 defines an attracting fixed point on the same flag manifolds by the derivative, and 3.1 does not say that the two notions agree

A reader of both roadmaps meets two definitions of one term on `G/P_Θ`: there, the derivative at
the fixed point has spectral radius `< 1` (GGKW17, Definition 2.25); here, a neighbourhood converges
uniformly. On `ℙ(V)` over `ℝ` they agree: at an eigenline `[v]` with eigenvalue `λ_v` the derivative
acts on `Hom(ℝv, V/ℝv)` with eigenvalues `λ_j/λ_v`, so its spectral radius is `< 1` exactly when
`|λ_v| > |λ_j|` for all other `j`, which is proximality with `[v] = V⁺_g`. One sentence in 3.1
saying so, with HigherTeichmullerTheoryDictionary §4.2 named, would settle it; both roadmaps use
the same unipotent non-example.

## C05 — For a building of type `(W, S)` in the general sense no isomorphism of an apartment with `Σ(W, S)` is fixed, so `δ` and the `J`-residues are defined up to an automorphism of the diagram

The first paragraph of 6.1 makes the isomorphism part of the type; the second ("each simplicially
isomorphic to `Σ(W, S)`", line 1143) does not, and 6.2 starts from the second. In the Fano-plane
building of type `A₂` the `{s₁}`-residues are the points or the lines according to the choice.
Add "together with an isomorphism of one apartment onto `Σ(W, S)`" to the general definition.

## C06 — `RootPairing.Base.affineWeylCoxeterSystem` is declared for irreducible root pairings

Section 5.5 (line 1087) says "for a reduced crystallographic root system". At the pin the
declaration stands under `[P.IsReduced] [P.IsIrreducible]`
(`TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Coxeter.lean`). Add "irreducible" where that
declaration is named.

## C07 — Davis defines finite thickness on p. 333, not p. 330

Sections 5.2 and 6.1 give "Dav08, §18.1, p. 330" for finite thickness. Thickness is on p. 330
(Dav08 line 13235); "finite thickness" is under "The thickness vector", three pages on (Dav08 line
13386, printed p. 333). The manifest's "§18.1 (pp. 328–330)" should reach p. 333.

## C08 — Metrizability of `∂X` in 2.4 is not in the section cited for it

"`∂X` is a compact metrizable space (CATZeroSpacesPartII §12.2)" (line 440): that section proves
compactness. Metrizability of the boundary of a proper geodesic hyperbolic space is
GromovHyperbolicGroups §4.2 (visual metrics), carried over by CATZeroSpacesPartII §12.3. Cite
those, and list GromovHyperbolicGroups §4.2 in the *Needs:* line.

## C09 — The two roadmaps named under "Downstream consumers" do not consume this one

GeometricallyFiniteKleinianGroups states the critical exponent, conformal densities and the convex
core for `ℍ³` in its own §§11.1, 11.2 and 3.2 and cites nothing here; that sentence is a statement
of ownership (narrower forms stated elsewhere) and belongs under "Scope and ownership". Its
conventions agree with this design (same sign of `β`, same normalization by the series at the base
point, the same value `1/√2`). HomogeneousDynamicsOnHyperbolicManifolds lists "Patterson–Sullivan
theory and infinite-volume quotients" among what it does not treat, so the sentence that its
Bowen–Margulis–Sullivan measure "in infinite volume is 2.6" describes nothing in that roadmap; the
sentence, and the two entries of the plan's consumers, would be better dropped or reworded as
"would be cited by a roadmap on infinite-volume quotients".

## C10 — The filed citation of AdelicAlgebraicGroups §3.4 is not a slip of numbering, and the README carries it by layer only

The filed text cites that section for lattices (the filed text, Layer 1, "Invariant random
subgroup" and "Lattice invariant random subgroup", board issue 41465). The design's report calls
this a plain slip because §3.4 is adelic reduction. That section does state lattices:
`S`-arithmetic subgroups are lattices, and arithmetic lattices in a real Lie group, with the
definition of its §2.3. The design is right that the invariant probability on `G/Λ` comes from
Tau Ceti's `Subgroup.IsLattice`, ProbabilisticAndMetricNumberTheory §4.9a and LatticesInLieGroups
§1.1; but the scope paragraph should name "AdelicAlgebraicGroups §3.4" as filed, not "Layer 3",
and the report's row should read "moved to Scope", not "plain slip".

## C11 — The Check planned with the Jordan projection misstates the Cartan projection of the unipotent element

"Its Cartan projection grows like `2 log n`" (line 1559): for `uⁿ = [[1, n], [0, 1]]` the singular
values are `≈ n` and `1/n`, so `μ(uⁿ) ≈ (log n, −log n)`; it is the gap `α(μ(uⁿ))`, or the
hyperbolic distance `d(i, i + n)`, that grows like `2 log n`.

## N01 — `∂_∞` means two things between this design and its supplier

CoarseGeometryOfGroupsDictionary §3.2 writes `∂_∞X` for the visual boundary and `∂X` for the Gromov
boundary; here `∂X` is the visual boundary and `∂_∞S` the asymptotic boundary of a subset. A clause
in the Conventions would spare the reader.

## Questions for the author

- The filed "Why it matters" names no end goal and the Summary names none. Is there a result this
  dictionary was written toward (the Summary lists seven papers), or is it general vocabulary?
- The filed definition of a conformal density is for "a CAT(−1) space"; 2.4 asks for a proper one.
  Properness is what Patterson's construction in the same filed sentence needs. Would the first
  definition be better stated for complete CAT(−1) spaces, properness entering only for
  Patterson–Sullivan densities? I did not check the measurability of `β_ξ` in `ξ` without
  properness.
- GeometricallyFiniteKleinianGroups and this roadmap are both unmerged. If it merges first, should
  2.1, 2.2 and 2.4 each say in one clause that its section is the case `X = ℍ³`?

## Verified sound

Adversarial table (values computed by me; sampled targets, headlines and every target a finding
touches).

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions, Busemann sign | `ℝ`, `c(t) = t` | `busemann c y = lim(t − abs(t − y)) = y`; `β(0, 1) = t − (t − 1) = 1` | holds | none |
| Conventions, Killing normalization | `SL₂(ℝ)`, `H = diag(1, −1)` | `B(H, H) = 4·2 = 8`; `exp(tH)·i = e^{2t}i`, hyperbolic speed `2`; ratio `8/4 = 2` | Killing metric is twice the hyperbolic one, `d(i, e²i) = √8` | none |
| 1.1 independence of the ray | `ℝ`: `c = t`, `c′ = t − 1`; max-norm plane | `A = 1`, `B = −1`, `A + B = 0`, `b′ = b − 1`; max norm: `min(0, 10) − 0 = 0` against `min(0, 9) − min(0, −1) = 1` | route correct; CAT(0) needed | none |
| 1.1 quadrilateral step | general | `(t + a)² + (t + a′)² ≤ 2t² + D² + d₀²` gives `a + a′ ≤ (D² + d₀²)/2t → 0` | holds; CATZeroSpaces §1.3 has this form | none |
| 1.1 dependence on `ξ` | `ℝⁿ` | `⟨y − x, v⟩` continuous in `v`; not stated in the API | missing | R03 |
| 1.2 half-space bordification | `{y ≥ 1}`; `{x_n = 0}` | closure meets `ℝⁿ × {0}` in `∅`, contains `∞`; hyperplane `∪ {∞}` | holds | none |
| 1.3 smallest closed convex set | `Λ = {0, ∞}`; `Λ = {∞}` | imaginary axis; horoballs `{Im ≥ h}` nested with empty intersection | holds; two points needed | none |
| 1.3 half-spaces | `Λ` the whole sphere | no half-space, empty intersection `= ℍ³` | holds | none |
| 2.1 base point | general | `e^{−s d′} ≥ e^{−2s d(o,o′)} e^{−s d}` | both bounds hold | none |
| 2.1 finite index | `2ℤ ≤ ℤ` on `ℝ` | quoted inequality gives `P_ℤ ≥ e^{−s}P_{2ℤ}` only | statement true, quoted step is the other one | C01 |
| 2.1 free group | `F₂` on its tree | `1 + Σ 4·3^{n−1}e^{−sn} < ∞` iff `s > log 3`; `N(n) = 2·3ⁿ − 1` | holds | none |
| 2.1 not metrically proper | bounded `B` moved back by infinitely many `γ` | `d(o, γo) ≤ 2 diam(B ∪ {o})`, `N = ∞`, `δ = ∞` both sides | holds | none |
| 2.2 smallest invariant set | `⟨z ↦ 2z⟩` | `Λ = {0, ∞}`, axis, quotient of length `log 2` | holds | none |
| 2.3 geometric finiteness | Schottky group, `p` in the domain of discontinuity | `γ_n p` and `γ_n y` have the same limit: not conical; finite stabilizer: not parabolic | not geometrically finite on `∂X` | R01 |
| 2.3 Checks | `ℤ^k` at height `1`; Heisenberg lattice | `cosh d = 1 + abs(v)²/2`, `N ≍ e^{kR/2}`, `k_p = k`; `a_s` moves `(1/2)log s² = log s` in curvature `−4`, `N ≍ e^{2R}`, `k_p = 4` | hold | none |
| 2.4 one point determines | general | `γ_*(e^{sβ_ξ(o,x)}ν_o) = e^{sβ_ξ(γo,γx)}e^{sβ_ξ(o,γo)}ν_o = ν_{γx}` | holds | none |
| 2.4 last Check | `x = (i, 1)`, `o = (0, 1)` in `ℍ³` | `(1/(ξ² + 2))/(1/(ξ² + 1))`; `(1/π)·π/√2 = 1/√2` | holds | none |
| 2.5 Hopf coordinates | `ie^{t+τ}`, `o = i`; flip | `(τ − log ε) − (−log ε) = τ`; `β_ξ(c(τ), o) = β_ξ(c(0), o) − τ` | flow adds `τ`; flip has slope `−1` | none |
| 2.6 flow factor | general; `ℝ` | density `e^{2s(ξ∣η)_o}e^{(s − s′)t}`; pushed by `τ`: factor `e^{(s′ − s)τ}`; `ℝ`: `e^{(s₁ − s₂)a} ↦ e^{(s₂ − s₁)τ}·` | holds; agrees with Rob03 | none |
| 2.6 cited remark | trivial group; `⟨z + 1⟩`; `⟨2z⟩` | mass `∞`; `m = 0`; two periodic orbits, entropy `0` | false for elementary groups | R02 |
| 3.1 moduli over `ℝ` | `diag(3/2) ⊕ [[1, −1], [1, 1]]` | moduli `3/2, √2, √2`; `spectralNorm`: `3/2, 2, 2` | `spectralNorm` wrong over `ℝ` | R04 |
| 3.1 eigenvalue in `K` | inseparable root | minimal polynomial `(X − λ)^{p^k}` makes `λ` a multiple root | simple root forces separable; holds | none |
| 3.1 inverse | `diag(2, 1, 1/2)` | `abs(λ_j(g⁻¹)) = 1/abs(λ_{4−j}(g))` | `i ↔ d − i` holds | none |
| 3.1 `ℚ_p` and unipotent | `diag(p, 1)`; `u` | moduli `1 > 1/p`; `uⁿ[−n : 1] = [0 : 1]` | hold | none |
| 3.2 limit cone | `⟨diag(e, 1, e⁻¹)⟩`; `S = ∅`; `2^ℤ·1 ⊂ GL_d(ℝ)` | ray through `(1, 0, −1)`; `L = ∅`; line through `(1, …, 1)` | holds for nonempty `S` | R08 |
| 3.2 conjugation | double cover of `SL₂(ℝ)` | not in the class for which the bound is cited | unsupported there | R07 |
| 3.3 growth indicator | finite `Γ`; rank one; two norms | `τ_C = −∞`; `ψ = δ_Γ‖u‖`; `‖u‖′τ′ = ‖u‖r·τ/r` | holds | C02 at `0` |
| 4.1 discrete subgroups | `ℝ`; Lie groups | `{H : H ∩ U = {1}}` closed; in `Sub(ℝ)` the complement of the point `ℝ` | Borel; open for Lie groups (FG23 line 147) | none |
| 4.4 conjugate limits | `ℤ` in `ax + b` | `g(x) = 2x`: `x ↦ x + 2n`; limits `tℤ`, `ℝ`, `{1}` | holds | none |
| 4.5 Fraczyk–Gelander form | NSS group, `U₀` symmetric | first power outside `U₀` lies in `Ū₀Ū₀ ∖ U₀ ∌ 1` | equivalence holds | none |
| 5.2 thickness | `C_n`; biregular `(3, 4)` tree; `d = 0` with two points | degrees `2`; `≥ 3` not constant; one panel in `2` chambers | hold | none |
| 5.4 Coxeter complex | `S₃`; `ℤ/2`; `S = ∅` | `6` chambers, `3 + 3` vertices; two points; no vertex, no chamber, `abs(W) = 1` | fails in rank `0` | R08 |
| 5.5 coweight lattice | `A₂` | `cα^∨ ∈ P^∨` iff `2c, c ∈ ℤ`; index `3` | holds | none |
| 6.1 affine | `S₃` on `ℝ²`, `T = 0` | discrete, generated by reflections, Coxeter system `A₂` | Heawood graph "affine" | R05 |
| 6.1 rigidity, retraction | two isomorphisms equal on `C` | `ψ⁻¹φ` fixes `C`, then each adjacent chamber | unique; `ρ` independent of the apartment | none |
| 6.2 residues | tree; Fano; `J = S` | stars, `q + 1` chambers; `7 + 7` residues of `3`; no simplex of cotype `S` | holds | C05 |
| 6.4 Davis realization | `D_∞`; `ℤ/2`; free on `3` | subdivided tree; two edges; subdivided `3`-regular tree | holds | none |
| 7.1 axioms | tree, `W_aff = {±x + 2n}`; overlap a single vertex | `t ↦ t − 1 ∉ W_aff` without types; same parity with types | EB4 holds with the typed atlas | none |
| 7.2 subsectors | `w(y″ + Δ) ⊆ y + Δ` | recession cones: `ρ(w)Δ ⊆ Δ`, so `ρ(w) = 1` | holds | none |
| Jordan projection (planned) | `diag(2, 1, 1/2)`; `u`; central element of the universal cover of `SL₂(ℝ)` | `(log 2, 0, −log 2)`; `λ = 0`, `μ(uⁿ) ≈ (log n, −log n)`; `g_e = g`, `λ = 0` | statement general and sound; limit formula needs §5.5 | R06, C11 |

Sources read at their locators, sample of fifteen targets: Kha26 §2.1 p. 7, §2.3 with (2.1), (2.2)
p. 8, §3 after (3.1) and §3.1 p. 10 (lines 311–404, 467–494); Rob03 §1A p. 7, §1B pp. 9–10 with
Théorème 1.1, §1C pp. 11–13 (lines 281–303, 390–442, 500–575; the Hopf map, the formula for
isometries, the factor `e^{(δ_ν − δ_μ)t}` and the flip agree with 2.5 and 2.6); Sul79 pp. 175–176
and §4 (lines 165–226, 438–469); Bis25 pp. 24 and 28 (lines 897–899, 1012–1026); Tso26 §2 p. 3
(lines 102–103); Qui02 §§II.1.1, II.2.4, II.2.6, II.2.7 with Théorème II.2.6, III.1.2 (lines
193–208, 509–535, 624–647, 1251–1261); LWW26 §1 and §2.2, printed p. 9 (lines 210–216, 409–426);
Gel18 Definition 2.1 and §2.1 (lines 115–126); AGV14 Definition 2; GL23 §1; FG23 §1.2, Theorem 1.9,
§2.3 (lines 55–66, 96–102, 145–150); EK24 Definitions 5.1, 5.2, 5.8, 5.13, Example 5.4, pp. 21–22
(lines 1084–1151); Dav08 Proposition 4.1.1, Corollary 4.1.2, Theorem 4.1.6, §18.1 pp. 329–333,
§18.2 p. 336, Theorem 18.3.1 (lines 1988–2027, 13177–13262, 13386, 13476–13559); KL97 §§4.1.1–4.1.2,
pp. 149–151 (lines 1319–1389; EB1–EB4 as numbered in 7.1). One locator slip (C07) and one
unsupported citation (R02).

Library declarations opened at the pins: `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox`,
`TauCeti.lipschitzWith_busemann` (`Topology/MetricSpace/Busemann.lean`; `busemann` is the supremum
of `t − d(γ t, x)`, the sign of the Conventions); `TauCeti.IsCATZeroSpace`;
`TauCeti.UpperHalfSpace` (an open subset of `WithLp 2 (E × ℝ)`);
`TauCeti.UpperHalfPlane.idealBoundary` (closure in `OnePoint ℂ`) and `idealConvexHull` (the
intersection of closed half-planes, as 1.3 says); `Subgroup.IsLattice`;
`PreAbstractSimplicialComplex.IsPure`, `PreAbstractSimplicialComplex.SimplicialMap`,
`TauCeti.AbstractSimplicialComplex.orderComplex`, `AbstractSimplicialComplex.Realization`,
`TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`; `CoxeterSystem.parabolic`,
`TauCeti.TitsSystem`, `RootPairing.affineWeylGroup`, `RootPairing.Base.affineWeylCoxeterSystem`,
`RootPairing.extendedAffineWeylGroup`; Mathlib `ClosedSubgroup`, `AbstractSimplicialComplex`,
`Topology.IsOpenEmbedding`, `spectralNorm`, `spectralRadius`, `exteriorPower.map`,
`RealRMK.rieszMeasure`, `UpperHalfPlane.cosh_dist`. All exist.

Supplier sections resolved, on main or at the head of the pull request that adds the roadmap:
CATZeroSpaces §§1.3, 2.1, 3.1, 3.3, 5.2; CATZeroSpacesPartII §§1.1, 2.1, 3.1, 3.3–3.5, 6.5,
12.1–12.3; CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 3.3, 5.3, 5.4; GromovHyperbolicGroups §4.1;
HigherTeichmullerTheoryDictionary Conventions, §§3.1, 3.2, 5.1, 5.2; RealSemisimpleLieGroups
§§2.3, 2.4, 4.4, 5.3, 5.5, 5.6, 5.7; LatticesInLieGroups §§1.1, 2.1, 2.2; GeometricTopology §7.1;
FuchsianOrbifoldsPartII §§0.1, 0.2; BallQuotientsAndComplexHyperbolicLattices §1.5;
HyperbolicDynamicsAndThermodynamicFormalism §§9.3, 10.4; ProbabilisticAndMetricNumberTheory §4.9a;
ReflectionInvariantTheory §3.1; ReductiveGroupsPartII §§RG2.1.4, RG2.2.1, RG2.2.4;
ArithmeticKTheory §3.2; DistanceRegularGraphsCodesAndPolygons Layer 8. Each states what is used,
except as R01, R03, R07 and C08 say.

The planned addition: RealSemisimpleLieGroups is on main; its Layer 2 ends at §2.5 and its README
mentions no §2.6 and no Jordan decomposition; no roadmap on main or open states the Jordan
projection; the statement is at the supplier's generality (connected, semisimple Lie algebra, any
centre: for a central element of the universal cover of `SL₂(ℝ)`, `g_e = g` and `λ = 0`); the
README lists it under its supplier as a section the package adds. Its one defect is R06.

Dependency check:

```text
candidate: NonpositiveCurvatureAndDiscreteGroupsDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 93 roadmaps, 394 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 7263ed5); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 87b791cf22bc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The check does not name CATZeroSpacesPartII among the
heads it read; I resolved its ten cited sections by hand.

Duplication audit, by object: no roadmap on main or open, and neither library, defines invariant or
stationary random subgroups, confined subgroups, the Busemann cocycle at ideal points, the growth
indicator, proximal elements, chamber or Coxeter complexes as simplicial complexes, buildings by
apartments, Euclidean buildings or Weyl sectors. The Davis complexes of the open cube-complex
roadmaps are the cubical ones of right-angled groups. The Chabauty topology is cited from
LatticesInLieGroups §2.2, as GeometricConvergenceOfHyperbolicManifolds also does. No machine path,
pull-request number or LaTeX delimiter in the three files; the manifest records every cited work.

Overlap check: read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII,
HigherTeichmullerTheoryDictionary, SurfaceSubgroupsOfHyperbolicThreeManifolds,
GeometricConvergenceOfHyperbolicManifolds, CoarseGeometryOfGroupsDictionary,
BallQuotientsAndComplexHyperbolicLattices, RealSemisimpleLieGroups; critical exponent, conformal
densities and convex core: this roadmap owns the general forms, GeometricallyFiniteKleinianGroups
the case `ℍ³` (C09); attracting fixed points on flag manifolds: HigherTeichmullerTheoryDictionary
§4.2, with this roadmap's topological form to be related to it (C04); CAT(κ), rays, limit sets,
`Hull`, the Cartan projection, the Chabauty space: their suppliers, cited here; nothing else shared.

Downstream use: the Bowen–Margulis–Sullivan measure of a non-elementary geometrically finite group
of a rank-one space (the filed text; Kha26, Theorem 1.1), 10 clauses: rank-one space with curvature
normalized → Conventions with RealSemisimpleLieGroups §§5.3, 5.5; discrete group → Conventions with
CoarseGeometryOfGroupsDictionary §2.2; non-elementary → HigherTeichmullerTheoryDictionary §5.1;
geometrically finite → 2.3, provider misapplied (R01); `δ_Γ` → 2.1; Patterson–Sullivan density →
2.4; the density `e^{δβ}` as a measurable function → no provider (R03); Hopf coordinates → 2.5;
`m` and `m_Γ` → 2.6; normalization when finite → 2.6 (R02).

Downstream use: a confined discrete subgroup of a connected centre-free semisimple Lie group (FG23,
Theorem 1.5), 4 clauses: `Sub(G)` → LatticesInLieGroups §2.2; conjugate limit → 4.4; confined, both
forms → 4.5; lattice in a normal subgroup → `Subgroup.IsLattice`.

Downstream use: a thick Euclidean building modelled on `(E, W_aff)` (KL97, §4.1.2; Sta24, §1), 6
clauses: Euclidean Coxeter complex → 5.5; Hadamard space → Conventions; directions and `D` → 7.1;
comparison and Alexandrov angles → CATZeroSpacesPartII §§1.1, 2.1; atlas and EB1–EB4 → 7.1; thick →
7.1.

Copyright and arrangement. The layers are seven subjects from three areas and follow no source: the
most cited source, Dav08, is used in 5.4, 6.1, 6.2 and 6.4 from its Chapters 4, 5, 7 and 18, in an
order the definitions force (Coxeter complex before buildings before residues before the
realization). No table, figure or list of a source is reused.

Source independence: 9 passages compared with 8 sources (Kha26, Rob03, LWW26, EK24, KL97, FG23,
Gel18, Dav08), none shared beyond definitions of at most a dozen words that can be written one way;
largest share Dav08, 15 of 102 locators; contents compared with Dav08: independent.

Research link: the sections are the vocabulary in which Khalil 2026 (exponential mixing),
Fraczyk–Gelander 2023 (confined subgroups), Lutsko–Weich–Wolf 2026 (growth indicator and
temperedness), Evra–Kaufman 2024 (buildings as expanders), Kleiner–Leeb 1997 and Stadler 2024
(Euclidean buildings) and Osajda–Przytycki 2025 (Davis complexes) state their theorems; README
Summary and the sources read.

Scope: mainstream mathematics — headline notions are in Rob03 (Mém. Soc. Math. Fr. 95, 2003), Sul79 and KL97 (Publ. Math. IHÉS 50, 1979; 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton University Press, 2008), Kha26, FG23, EK24; the first three verified on Numdam's records, the others from the copies read and the filed DOIs.

Filed text: 28 sections compared; departures: none (the citation of AdelicAlgebraicGroups §3.4 is carried by layer only, C10; R01, R02 and R05 bring the text back to what the filed text says).

## Not verifiable

- AB08 and BH99 are recorded as uncertified and were not read; the design cites them by chapter,
  and for Tits's theorem as EK24 cites it. No target rests on them: the routes of 1.1, 6.1 and 6.2
  are written out and I checked them.
- Sta24, OP25, JW24 and LR24 are cited only in the table of motivating papers; their locators were
  not opened beyond the design's own record.
- Printed pages of Dav08 for Theorem 4.1.6 (p. 45), Example 5.2.7 (p. 68) and §7.2 (pp. 125–126),
  and of Gel18 (p. 4), were not read from the running heads.
- This lane does not elaborate Lean; a design has no `Suggested.lean`.

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), printed p. 8: the source says the measure built from two conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be multiplied by an exponential factor in `(s₂ − s₁)t`, invariant only when the dimensions agree; affects nothing; corrected in print at Rob03, §1C, p. 12.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2c95ffc4b50c0c80c3ab4f031a8d11e5247ef3dd", "job": "REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
