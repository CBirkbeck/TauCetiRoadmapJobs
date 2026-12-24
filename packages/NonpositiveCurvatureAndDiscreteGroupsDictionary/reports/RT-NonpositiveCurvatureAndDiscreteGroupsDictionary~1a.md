<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44588#issuecomment-8028390453 -->
Red team round 1 pass a (claude) of 015cde4

Verdict: needs_changes

**Source independence:** 21 passages compared with 8 sources, none shared beyond formulas and statements of a dozen words (the nearest: thickness of a Euclidean building in 7.1 and KL97 line 1387, a definition that can be written one way); largest share Dav08, 16 of 113 locators; contents compared with Dav08: independent (its Chapters 4, 5, 6, 7 and 18 are cited from 5.4, 6.1, 6.2 and 6.4 in no run of consecutive sections, and Layers 1 to 4 and 7 have no counterpart in it). Rob03's extraction is garbled by its fonts, so its wording was compared at §1A only.

**Research link:** Layer 2 is the vocabulary of Khalil 2026 (exponential mixing; §§2–3), Layer 3 of Lutsko–Weich–Wolf 2026 and Tsouvalas 2026, Layer 4 of Fraczyk–Gelander 2023 and Gekhtman–Levit 2023, Layers 5–7 of Evra–Kaufman 2024, Osajda–Przytycki 2025 and Stadler 2024; rests on the README's Summary and consumer table and on the sources opened above.

**Scope:** mainstream mathematics — Roblin, Mém. SMF 95 (2003) and Kleiner–Leeb, Publ. IHÉS 86 (1997), venues read in the texts; Sullivan, Publ. IHÉS 50 (1979), Numdam record; Davis, Princeton UP 2008 and Fraczyk–Gelander, Ann. of Math. 197 (2023), venues from the filed DOIs and the README only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Jordan decomposition added to RealSemisimpleLieGroups as §2.6 never says what a hyperbolic element of the group is, and under the reading that matches its definition of "elliptic" the claimed uniqueness is false

   An implementer of the new section cannot state the theorem, and one natural completion of it is
   false. The unit `additions/jordan-projection.md` defines *elliptic* (`Ad(g)` semisimple with
   eigenvalues of modulus `1`) and *unipotent* (`g = lieExp N`, `ad N` nilpotent) for elements of `G`,
   and then says "hyperbolic elements are those of §2.4". RealSemisimpleLieGroups §2.4 on main defines
   hyperbolic only for `X ∈ 𝔤₀` (`ad X` diagonalizable over `ℝ`); it has no notion for group elements.
   So "`g_h` hyperbolic" in the statement "every `g ∈ G` is in exactly one way a product
   `g = g_e g_h g_u`" is undefined. If it is read through `Ad`, as *elliptic* is (`Ad(g_h)`
   diagonalizable over `ℝ` with positive eigenvalues), uniqueness fails whenever the centre is not
   trivial: in `SL₂(ℝ)`, `g = −1` has `Ad(−1) = 1`, so both `(g_e, g_h, g_u) = (−1, 1, 1)` and
   `(1, −1, 1)` are commuting decompositions of the required kinds. The route of the unit uses the
   other reading (`g_h = lieExp X` with `X` hyperbolic, where `exp` is injective), and the consumer's
   own contract paragraph says it that way. The smallest repair is one clause in the unit: "call
   `g ∈ G` **hyperbolic** if `g = lieExp X` for a hyperbolic `X ∈ 𝔤₀` (§2.4)". On the witness: `−1`
   is then not hyperbolic (`exp(ad X) = 1` forces `X = 0`), and the only decomposition is
   `(−1, 1, 1)`; in the universal cover of `SL₂(ℝ)` the Check of the unit on central elements stays
   true.

2. **F02** (P2) The section added as RealSemisimpleLieGroups §5.8 rests its statement on a locator of Quint's paper that neither README gives

   A section added to a supplier may cite a source only at a locator that this roadmap's README or the
   supplier's README already carries; otherwise the port brings into RealSemisimpleLieGroups a
   citation no reviewed text records. The unit `additions/jordan-projection-limit.md` reduces to
   `Int(𝔤₀)` and then takes the formula from Quint's paper at §II.2.5. This roadmap's README cites
   Qui02 at §II.1.1, §II.2.4, §II.2.6, §II.2.7 and §III.1.2 only, and cites the limit formula each time
   as "RealSemisimpleLieGroups §5.8" (Conventions; fourth item of 3.2; Scope); the README of
   RealSemisimpleLieGroups on main does not cite Quint at all. The locator itself is right: the
   formula `μ(gⁿ)/n → λ(g)` is the last display of Qui02 §II.2.5 (Qui02 line 548–550, printed p. 15).
   The smallest repair is in this roadmap's README: where the fourth item of 3.2 (or the Conventions)
   cites the formula, add "(Qui02, §II.2.5, for the real points of connected reductive groups)", so
   that the unit's locator is one the README gives. (The other unit's locator, Qui02 §II.2.4, is given
   by 3.1 and is correct: Qui02 line 509–526.)

**Summary.** Two findings, both in the two sections the package adds to RealSemisimpleLieGroups; the
roadmap's own 28 sections and its three Lean theorems survived the computed pass. Five small
corrections and one format note, none blocking.

## C01 — The bound `ψ_Γ ≤ 2ρ` is not in the section of Quint's paper cited for it

The cited item of 3.3 gives "(LWW26, §2.2; Qui02, §III.1.2)" for `ψ_Γ ≤ 2ρ`. LWW26 §2.2 does state
it (LWW26 line 423, printed p. 9). Qui02 §III.1.2 defines the indicator of an abstract measure on
`E` and has no `ρ`; the bound for a discrete subgroup is Qui02 Théorème IV.2.2 (Qui02 line
2069–2070), for Zariski dense `Γ`, with Quint's `ρ` the sum of the roots weighted by multiplicity
(Qui02 line 80–81), which is the `2ρ` of 3.3. Cite Théorème IV.2.2 for the bound and keep §III.1.2
for the definition.

## C02 — The Conventions gloss "every bounded set meets only finitely many of its translates" is not the definition it cites

CoarseGeometryOfGroupsDictionary §2.2 asks that `{g : g·B ∩ B ≠ ∅}` be finite. Counting translates
instead of group elements differs when a stabiliser is infinite: an infinite group acting trivially
on a point has one translate of every set, yet is not metrically proper, and with the gloss the
sentence of 2.1 "when the action is metrically proper every `N_Γ(R, o)` is finite" would fail there
(`N = ∞`). The citation governs, so nothing stated is wrong; write the gloss as "only finitely many
group elements move a bounded set to meet itself".

## C03 — The needs lines of 3.1 and 3.2 name the two added sections by layer and description, while the text cites them as §2.6 and §5.8

The Conventions, the statements of 3.1 and 3.2, the layer's Dependencies paragraph, the Scope and the
supplier contracts all cite RealSemisimpleLieGroups §2.6 and §5.8; only the two `*Needs:*` lines
still read "RealSemisimpleLieGroups Layer 2 (the section on …)" and "Layer 5 (the section on …)",
the form a design uses before the unit has an id. A reader matching a statement to its needs finds
two spellings of one section. Write `RealSemisimpleLieGroups §2.6` in the needs line of 3.1 and
`RealSemisimpleLieGroups §§2.6 and 5.8` in that of 3.2.

## C04 — Three needs lines omit what their cited remarks name

The cited remark of 7.1 uses ReductiveGroupsPartII §§RG2.1.4 and RG2.2.1, that of 2.6 uses
HyperbolicDynamicsAndThermodynamicFormalism §10.4, and that of 6.3 uses Tau Ceti's
`TauCeti.TitsSystem`; none is on the section's `*Needs:*` line, although the supplier contracts list
each. Section 2.3 shows the form the README uses elsewhere ("… (for the fifth Check only)"): add
each with "(for the cited remark only)".

## C05 — Local compactness is not used by the compact-set form of confinement

`isConfined_iff_exists_isCompact` holds for every Hausdorff topological group: the subbasic sets of
`chabauty` that contain the trivial subgroup are the sets missing a compact `K ∌ 1` and the sets
meeting an open `U ∋ 1`, the latter containing every subgroup, so the trivial subgroup is in the
closure of the conjugates exactly when every compact `C ∌ 1` misses one, with no use of
`[LocallyCompactSpace G]` (the README's route uses none either). The hypothesis matches the
README's standing convention and the filed statement, so it may stay; it would be more useful to a
consumer without it, and the second theorem does need it (for `U₀` with compact closure).

## N01 — The id 5.8 of RealSemisimpleLieGroups is added by three changes

This package, the package of HyperkahlerAndQuaternionKahlerGeometryDictionary and the open pull
request of that roadmap (whose head has "5.8 Quaternionic hyperbolic space") each add a §5.8 to
RealSemisimpleLieGroups: the second to merge renumbers its addition and its citations.

## Questions for the author

- 7.1, cited remark: the Bruhat–Tits building of ReductiveGroupsPartII §RG2.2.1 is said to be a
  Euclidean building in Kleiner and Leeb's sense (complete CAT(0), with the directions `θ` and EB1–EB4).
  The remark is marked "cited, not proved here" but names no source, and I did not find the CAT(0)
  metric or EB1–EB2 in the heading and opening of RG2.2.1 that I read. Which statement carries it?
- GeometricallyFiniteKleinianGroups §§11.1 and 11.2 (an open pull request of another author) state
  the critical exponent and conformal densities in `ℍ³`. The Scope calls them narrower forms. I did
  not compare the sign of the Busemann function and the normalization of the density there with
  the Conventions here; do they agree?

## Verified sound

Counts: 6 declarations read (3 definitions, 3 theorems), 28 README sections and the Conventions read
in full, 2 supplier additions read, 61 source locators opened in 8 sources (Qui02, LWW26, Dav08,
KL97, EK24, FG23, Gel18, Kha26; Rob03 and Sul79 partly), 116 Checks read and tested against their
sections (the values computed are in the table of the adversarial pass), 79 supplier citations
resolved (table below), 31 pinned declarations grepped.

**Dependency check** (output): `depcheck: 110 roadmaps, 506 edges, 0 problem(s)`. No UPWARD or
CYCLE line. **Section check** (output): `sections: citations of roadmaps not on main read against
the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (at 46f2fb3); GromovHyperbolicGroups (at b78d487);
LatticesInLieGroups (at 6d68aca)` (pull-request numbers left out of the quoted line);
`sections: 0 finding(s)`. CATZeroSpacesPartII, GromovHyperbolicGroups and LatticesInLieGroups are
new roadmaps in open pull requests of another author, which a roadmap may consume;
HigherTeichmullerTheoryDictionary and CoarseGeometryOfGroupsDictionary are earlier in the merge
order; every other supplier is on main.

**Headline theorems** (README Summary): (1) independence of the Busemann cocycle of the ray: stated,
`exists_forall_busemann_eq_add`; (2) the flow factor `e^((s′−s)t)` of `m_{μ,ν}`: not statable (no
visual boundary with a topology at the pins; grep of both libraries for a visual boundary or cone
topology finds none), named in the module docstring; (3) confinement in both forms: stated, two
theorems; (4) buildings (thin Coxeter complex; apartments of the Davis realization): not statable (no
buildings at the pins), named in the docstring. No statable headline is absent; no stand-in.
**Padding probe:** none of the three theorems follows by one tactic or one library lemma (the
compact-set form needs the neighbourhood basis of a generated topology and a finite union of
compacts; it is not an unfolding). The three definitions have real bodies and each is used by a
theorem. No `sorry`'d data, no `set_option`, no `lemma`, no `#check`/`#eval`.

**Elaborated signatures** compared with the README: the three theorems carry
`[IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]` explicitly; the definitions mention
only `[Group G] [TopologicalSpace G]`, which the Conventions say is their generality. `chabauty`
(generated by the pulled-back subbasis) is the same topology as LatticesInLieGroups'
`chabauty` (induced from its `fell`): the induced topology of a generated topology is generated by
the preimages. No fully qualified name of `Suggested.lean` is declared by another roadmap (search
of the open heads and main: no match).

**Pins:** `TauCeti.busemann` is `⨆ t, (t − dist (γ t) x)` (`Topology/MetricSpace/Busemann.lean`),
the sign the Conventions state; `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`,
`TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace` (CN inequality on a pseudometric
geodesic space), `TauCeti.UpperHalfSpace`, `TauCeti.UpperHalfPlane.idealBoundary` (closure in
`OnePoint ℂ`), `idealConvexHull`, `Subgroup.IsLattice`, `PreAbstractSimplicialComplex.IsPure` and
`SimplicialMap`, `orderComplex`, `Realization`, `barycentricSubdivision`, `CoxeterSystem.parabolic`,
`TauCeti.TitsSystem`, `RootPairing.extendedAffineWeylGroup`, `affineWeylCoxeterSystem`; Mathlib
`ClosedSubgroup`, `spectralNorm` (= `spectralValue (minpoly K y)`, value `2` at `1 + i` over `ℝ`, as
3.1 says), `RealRMK.rieszMeasure`, `UpperHalfPlane.cosh_dist`, `exteriorPower.map`,
`Module.End.exists_isNilpotent_isSemisimple`, `LieDerivation.IsKilling.exists_eq_ad`: all present.
Neither library has a Chabauty topology, confined subgroups, conjugate limits or a statement that
Busemann functions of asymptotic rays differ by a constant.

**Ownership:** roadmaps on main searched by object (Coxeter complex, chamber complex, building,
critical exponent, Patterson–Sullivan, proximal, limit cone, random subgroup, horoball, convex core,
Weyl distance): only instances (Bruhat–Tits building in ReductiveGroupsPartII, the flag complex in
ArithmeticKTheory, the Nielsen core in FuchsianOrbifoldsPartII), each cited as such. The Jordan
projection is stated by no roadmap, Mathlib or Tau Ceti (grep): the two additions duplicate nothing.

### Adversarial pass (values computed)

| statement | instance | computed | result |
|---|---|---|---|
| 1.1 independence of the ray, route | general | `h(t) = b(c′(t)) + t` convex, in `[−D, D]`, Lipschitz ⇒ constant; quadrilateral inequality gives `2t(a + a′) ≤ D² + d₀² − a² − a′²`, so `A + B ≤ 0`; then `b − A ≤ b′ ≤ b + B ≤ b − A` | true, completeness unused |
| 1.1 negative control | max norm on `ℝ²`, `c = (t, t)`, `c′ = (t, t+1)` | `busemann c = min(y₁, y₂)`, `busemann c′ = min(y₁, y₂ − 1)`; at `(0,0)`, `(0,10)`: `0 − 0 = 0` and `0 − (−1) = 1` | conclusion fails without CAT(0) |
| Busemann sign | `ℝ`, `c(t) = t` | `busemann c y = y`, `β_{+∞}(0, 1) = 1` | consistent with Lean |
| 1.1 continuity bound | `ℝⁿ`, `x₀ = 0` | `|y − tv|² = t² − 2t⟨y, v⟩ + |y|²`, equality in the comparison; `(t + b + D²/2t)² − ((t+b)² + D² − b²) = (b + D²/2t)² ≥ 0` | true |
| CAT(κ) sign | octant of `S²` | `π/2 ≈ 1.571 > (√3/2)(π/2) ≈ 1.360` | not CAT(0) |
| rank-one normalization | `SL₂(ℝ)/SO(2)` | `B(H, H) = 4 tr(H²) = 8`, `d(i, e²i) = √8` Killing, `2` normalized | true |
| Jordan/Cartan witness | `[[2,1],[0,1/2]]` | `tr(gᵀg) = 21/4`, `σ² = (5.25 + √23.5625)/2 = 5.052`, `σ = 2.248` | `λ ≠ μ` |
| 2.1 critical exponent | finite group; `ℤ` on `ℝ`; `F₂` on its tree; `⟨z+1⟩` | `0`; `0`; spheres `4·3^{n−1}`, balls `2·3ⁿ − 1`, `δ = log 3`; `Σ n^{−2s}`, `δ = 1/2`, metric ×2 gives `1/4` | true |
| 2.1 orbit growth, junk | infinite group fixing a point | `N = ∞`, series `∞` for all `s`, both sides `∞` | true with `log ∞ = ∞` |
| 2.3 Heisenberg cusp | `H²_ℂ`, curvature in `[−4, −1]` | dilation `(a, t) ↦ (sa, s²t)` moves `log s`; `#{‖γ‖ ≤ r} ≍ r⁴`; `N(R) ≍ e^{2R}`, `δ = 2`, `k_p = 4` | true |
| 2.4 visual density | ball model, `x = rξ` | `((1−r²)/(1−r)²)^{n−1} = ((1+r)/(1−r))^{n−1} = e^{(n−1) d(0, rξ)}` | dimension `n − 1` |
| 2.4 last Check | `ℍ³`, `o = (0,1)`, `x = (i,1)` | kernel ratio `(ξ²+1)/(ξ²+2)`, mass `(1/π)(π/√2) = 1/√2` | true |
| 2.5 Hopf third coordinate | `ℍ²`, `c(t) = ie^{t+τ}` | `(τ − log ε) − (−log ε) = τ` | flow adds `τ` |
| 2.6 flow factor | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}` | `m = e^{(s₁−s₂)a} da`; push by `τ`: `e^{(s₁−s₂)(a−τ)} = e^{(s₂−s₁)τ}·e^{(s₁−s₂)a}` | factor `e^{(s′−s)τ}`, as stated |
| 2.6 fourth Check | `⟨z+1⟩`, `s = 1/2` | `(1+ξ²)^{1/2} ν_o|ℝ` is translation invariant; `ν_o(ℝ) ≥ Σ m (1 + (|n|+1)²)^{−1/2} = ∞` unless `m = 0` | `m_{ν,ν} = 0` |
| 2.6 fifth Check | `μ_x = δ_∞`, `ν_x = (Im x)δ_∞` | product carried by `(∞, ∞) ∉ ∂²X` | `m = 0`, hypothesis `m ≠ 0` needed |
| 3.1 inverse | general | `|λ_{d−i}(g⁻¹)| > |λ_{d−i+1}(g⁻¹)| ⟺ |λ_i| > |λ_{i+1}|` | true |
| 3.1 moduli over `ℝ` | `diag(3/2) ⊕ [[1,−1],[1,1]]` | `3/2 > √2 = √2`; `spectralNorm ℝ` would give `2, 2, 3/2` | proximal only with the modulus |
| 3.1 `ℚ_p` | `diag(p, 1)` | `|1| = 1 > |p| = 1/p`, attracting line `ℚ_p e₂` | true |
| 3.1 trivial absolute value | `ℚ`, `diag(2, 1)` | `ℙ(ℚ²)` discrete, `[e₁]` attracting, moduli `1, 1` | hypothesis needed |
| 3.1 simple root in `K`, char `p` | purely inseparable root | minimal polynomial `X^{p^k} − a` divides the characteristic polynomial, multiplicity `≥ p^k` | simple forces `k = 0` |
| 3.2 `L_S = {0}` | `S = ∅`; finite; unbounded | `∅`; `{0}`; a unit vector by `t_i = 1/‖μ(γ_i)‖` | true with nonempty |
| 3.3 `ψ_Γ` | finite `Γ`; rank one | every `τ_C = −∞`; `ψ(u) = δ_Γ‖u‖` on the ray, `−∞` on the other half | true |
| 4.5 compact-set form | trivial `G`; discrete `G`; `ℤ` in `ax + b` | `C = ∅` fails, not confined; finite `C ∌ 1`; `tℤ → {1}` misses every compact `C ∌ 1` | true |
| 4.5 Fraczyk–Gelander form | `ℚ_p`: translations by `ℤ_p` | conjugates `p^kℤ_p → {1}`; `C = ℤ_p` meets each off `1` | fails without no small subgroups; with it the route's set `Ū₀Ū₀ ∖ U₀` is compact and misses `1` |
| 5.1–5.4 | two points; `ℤ/2`; `S₃`; `S = ∅` | one empty panel, two chambers, thin; hexagon with `6` chambers; no chamber | rank zero rightly excluded |
| 5.5 coweight lattice | `A₂` | `⟨α, cα^∨⟩ = 2c`, `⟨β, cα^∨⟩ = −c` ⇒ `c ∈ ℤ`; index `[P^∨ : Q^∨] = 3` | not reflection-generated |
| 5.5 irreducible `W` | `T` any invariant subgroup | identity component of the closure of `T` is an invariant subspace: `0` or `V` | zero, lattice or dense |
| 6.4 | `ℤ/2`; tree; free Coxeter group on 3 | poset `{C₁, C₂, whole}`; edges below vertex stars; `W_J` finite iff `#J ≤ 1` | as stated |
| 7.2 containment of sectors | `w(y″ + Δ) ⊆ y + Δ` | recession cones: `ρ(w)Δ ⊆ Δ`, both chambers, so `ρ(w) = 1` | true |
| addition 2.6 | `diag(e², e⁻¹, e⁻¹)` | `ι(2, −1, −1) = (1, 1, −2) = λ(g⁻¹)` | true |
| addition 2.6 uniqueness | `−1 ∈ SL₂(ℝ)` | `(−1, 1, 1)` and, if hyperbolic is read through `Ad`, `(1, −1, 1)` | R01 |
| addition 5.8 | `[[2,1],[0,1/2]]ⁿ`; `[[1,n],[0,1]]` | `g² = [[4, 5/2],[0, 1/4]]`, `(2/3)(4 − 1/4) = 5/2`; `σ₁ ≈ 2ⁿ√13/3`; `σ₁ − σ₁⁻¹ = n`, limit `0` | true |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | rays, asymptoty as bounded distance |
| 1.1 | CATZeroSpaces §1.3 | yes | yes | quadrilateral inequality, pseudometric |
| 1.1 | CATZeroSpaces §2.1 | yes | yes | convexity of the distance |
| 1.1 | CATZeroSpaces §3.1 | yes | yes | geodesically convex sets |
| 1.1 | CATZeroSpacesPartII §12.1 | yes | yes | the ray from a base point |
| 1.1 | CATZeroSpacesPartII §12.2 | yes | yes | cone topology, `∂ℝⁿ` |
| 1.2 | CATZeroSpacesPartII §12.2 | yes | yes | open dense embedding, isometries extend |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | Gromov bordification |
| 1.2 | GeometricTopology §7.1 | yes | yes | `UpperHalfSpace (EuclideanSpace ℝ (Fin (n−1)))` is `ℍⁿ` |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | `Hull(A)` |
| 1.3 | CATZeroSpacesPartII §3.3 | yes | yes | CAT(−1) ⇒ CAT(0) |
| 1.3 | CATZeroSpacesPartII §3.5 | yes | yes | Gromov hyperbolic |
| 1.3 | CATZeroSpacesPartII §6.5 | yes | yes | Hadamard manifolds of curvature `≤ κ` |
| 1.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 1.3 | CATZeroSpacesPartII §12.3 | yes | yes | visual = Gromov boundary |
| 1.3 | GromovHyperbolicGroups §4.1 | yes | yes | lines joining boundary points |
| 1.3 | CATZeroSpaces §2.1 | yes | yes | continuity of segments |
| 1.3 | CATZeroSpaces §3.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.3 | yes | yes | nearest point in a complete convex set |
| 1.3 | CATZeroSpaces §5.2 | yes | yes | flat strip |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | yes | yes | the bound is in its route, as the README says |
| 1.3 | GeometricTopology §7.1 | yes | yes | |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `C_Γ` as an intersection of half-planes |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | see C02 on the gloss |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | limit set, invariance, cobounded case |
| 2.2 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.2 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.1 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `Core(Γ) = Γ\C_Γ` |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.3 | yes | yes | Bowditch's form |
| 2.3 | RealSemisimpleLieGroups §5.3 | yes | yes | metric and curvature |
| 2.3 | RealSemisimpleLieGroups §5.5 | yes | yes | rank one |
| 2.3 | RealSemisimpleLieGroups §5.6 | yes | yes | properly discontinuous |
| 2.3 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.3 | GeometricTopology §7.1 | yes | yes | Checks only |
| 2.3 | RealSemisimpleLieGroups §5.7 | yes | yes | Checks only |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | yes | yes | Check only |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | Check only; free group Check is there |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | |
| 2.4 | CATZeroSpacesPartII §12.2 | yes | yes | compactness |
| 2.4 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.4 | GromovHyperbolicGroups §4.2 | yes | yes | compact metrizable boundary |
| 2.4 | GeometricTopology §7.1 | yes | yes | ball model, Check only |
| 2.5 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | ends of a line are distinct |
| 2.5 | GromovHyperbolicGroups §4.1 | yes | yes | |
| 2.5 | CATZeroSpaces §5.2 | yes | yes | |
| 2.5 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §§6.5, 12.2, 12.3 | yes | yes | three sections, each opened |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes | yes | geodesic flow `φ^t` |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 3.1 | RealSemisimpleLieGroups §2.6 (addition) | in the package | yes, after R01 | cited by layer and description: C03 |
| 3.1 | HigherTeichmullerTheoryDictionary §3.1 | yes | yes | `P_Θ = Q_{Π∖Θ}`, `G/P_Θ` |
| 3.1 | RealSemisimpleLieGroups §4.4 | yes | yes | parabolic subgroups, `G/Q` compact |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | yes | yes | attracting by the derivative |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ`, `μ(g⁻¹) = ι(μ(g))`, the cited bound |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, its norm |
| 3.2 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 3.2 | RealSemisimpleLieGroups §2.6 (addition) | in the package | yes | C03 |
| 3.2 | RealSemisimpleLieGroups §5.8 (addition) | in the package | yes | R02 on its source; C03; N01 |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §§5.5, 5.6 | yes | yes | |
| 4.1 | LatticesInLieGroups §2.2 | yes | yes | Chabauty topology, the closed sets, `Sub(ℝ)` |
| 4.2 | LatticesInLieGroups §1.1 | yes | yes | proportional measures, full support |
| 4.2 | LatticesInLieGroups §2.2 | yes | yes | continuity of conjugation |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | lattice by an invariant probability |
| 4.3 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.4 | LatticesInLieGroups §2.2 | yes | yes | metrizable when second countable |
| 4.5 | LatticesInLieGroups §2.1 | yes | yes | `{F : F ∩ K ≠ ∅}` closed |
| 4.5 | LatticesInLieGroups §2.2 | yes | yes | |
| 5.2 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | `IsThick` is in the layer's opening, before 8.1 |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | yes | heading only | Check only; the tree's lattice description not read through |
| 5.5 | ReflectionInvariantTheory §3.1 | yes | yes | simply transitive on chambers |
| 5.5 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | Check only |
| 6.1 | ArithmeticKTheory §3.2 | yes | yes | `titsBuilding`, flag complex |
| 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | Check only |
| 7.1 | CATZeroSpacesPartII §1.1 | yes | yes | `comparisonAngle 0` |
| 7.1 | CATZeroSpacesPartII §2.1 | yes | yes | Alexandrov angle |
| 7.2 | ReflectionInvariantTheory §3.1 | yes | yes | |
| 2.6 | LieGroups Layer 9 | yes | yes | the section added to RealSemisimpleLieGroups as §2.6; LieGroups §9.5 gives the restricted roots, the closed chamber and `N_K(𝔞)`, used on the adjoint datum of `Int(𝔤₀)` through RealSemisimpleLieGroups §§2.3 and 2.4, so the infinite-centre case of the unit is covered; the whole layer is cited, as the supplier's own §§2.3 and 2.4 cite it |
| 5.8 | LieGroups Layer 9 | yes | yes | the section added to RealSemisimpleLieGroups as §5.8; LieGroups §9.2 states the `CartanInvolution` datum with compact fixed group `K = G^Θ` that the unit assumes, and §9.5 the chamber of `d_𝔞`; the whole layer is cited, as the supplier's §§5.2 and 5.5 cite it |

**Sources.** Read at the locator and found to support the claim: Qui02 §II.1.1, §II.2.4, §II.2.6,
§II.2.7 with Théorème II.2.6, §III.1.2 (definition); LWW26 §1 (display before Theorem 1.4) and §2.2,
printed p. 9; Dav08 Proposition 4.1.1 and Corollary 4.1.2 (p. 44), Theorem 4.1.6 (p. 45), Example
5.2.7 (p. 68), Definition 6.4.4 (p. 84), §7.1–7.2 (pp. 125–126), Proposition 7.3.4, §18.1 (pp.
329–330, 333) with Example 18.1.3, §18.2 (p. 336), Theorem 18.3.1 (p. 338); KL97 §4.1.1 (pp.
149–150) and §4.1.2 (pp. 150–151), including EB1–EB4, thickness and the trichotomy for `T`; EK24
Definitions 5.1, 5.2, 5.13 and Example 5.4 (its "`q`-thick" is `q + 1` chambers, its third axiom
has no shared chamber, as the README says); FG23 §1.2, §2.3, Theorem 1.9 and the sentence after it;
Gel18 Definition 2.1 and §2.1 items (1), (2); AGV14 Definition 2; GL23 §1; Kha26 §2.1, §2.2, §2.3
with (2.1), (2.2), §3 and §3.1 (pp. 7, 8, 10); Rob03 §1A, p. 7; Sul79 Theorem 1, Proposition 11,
Corollary 12.

Filed text: 28 sections compared (board issue 41465, Layers 1 to 3, with its "Builds on" and
"Rules" paragraphs); departures: none. Each filed definition is a numbered section here or is
carried as the citation of its owner (asymptotic rays: CoarseGeometryOfGroupsDictionary §3.2 and
CATZeroSpacesPartII §12.1; CAT(κ): CATZeroSpacesPartII §3.1), with its filed Checks. The rows
`corrected:` of the package report (proximal elements over complete fields; geometric finiteness
read on the limit set; finiteness of the Bowen–Margulis–Sullivan measure; "affine" asking for a
lattice spanning `V`; `S` finite and nonempty) were each checked on the mathematics and hold: for
instance without the lattice condition `S₃` with `T = 0` would make every spherical building affine.
The filed need "AdelicAlgebraicGroups §3.4 (lattices in locally compact groups)" is kept in the
Scope for arithmetic lattices, and the needs lines of 4.1–4.2 cite the sections that state lattices
and the invariant probability in general (Tau Ceti `Subgroup.IsLattice`,
ProbabilisticAndMetricNumberTheory §4.9a, LatticesInLieGroups §1.1); AdelicAlgebraicGroups §3.4 on
main is about adelic Siegel sets and arithmetic quotients and does not state the general notion, so
carrying it on those needs lines would have been a citation that does not hold. The filed names
CoarseGeometryOfGroups, HigherTeichmullerTheory and PolyhedralAndCubicalComplexes follow those
texts to the names they have now.

Source independence: 21 passages compared with 8 sources, none shared beyond formulas and statements
of a dozen words (the nearest: thickness of a Euclidean building in 7.1 and KL97 line 1387, a
definition that can be written one way); largest share Dav08, 16 of 113 locators; contents compared
with Dav08: independent (its Chapters 4, 5, 6, 7 and 18 are cited from 5.4, 6.1, 6.2 and 6.4 in no
run of consecutive sections, and Layers 1 to 4 and 7 have no counterpart in it). Rob03's extraction
is garbled by its fonts, so its wording was compared at §1A only.

Research link: Layer 2 is the vocabulary of Khalil 2026 (exponential mixing; §§2–3), Layer 3 of
Lutsko–Weich–Wolf 2026 and Tsouvalas 2026, Layer 4 of Fraczyk–Gelander 2023 and Gekhtman–Levit 2023,
Layers 5–7 of Evra–Kaufman 2024, Osajda–Przytycki 2025 and Stadler 2024; rests on the README's
Summary and consumer table and on the sources opened above.

Scope: mainstream mathematics — Roblin, Mém. SMF 95 (2003) and Kleiner–Leeb, Publ. IHÉS 86 (1997), venues read in the texts; Sullivan, Publ. IHÉS 50 (1979), Numdam record; Davis, Princeton UP 2008 and Fraczyk–Gelander, Ann. of Math. 197 (2023), venues from the filed DOIs and the README only.

## Not verifiable

- Rob03 §1B (pp. 9–10, Théorème 1.1) and §1C (pp. 11–13): the extraction is unreadable at those
  pages (font encoding); only the section and page structure could be matched.
- BH99 and AB08: settled as uncertified; cited by chapter, not opened.
- Bis25 (p. 6, p. 24, Definitions 18–19), Tso26 §2, GGKW17 §2.2 and Fact 2.18, OP25 §1 and §4, Gel18
  printed page 4: not opened in this pass.
- ReductiveGroupsPartII §RG2.2.4: the Check of 5.3 on the tree was computed here, but the cited
  section was read at its heading and opening only.
- No Lean was elaborated in this pass (none is permitted); the signatures were read from the
  elaborated types supplied with the package.

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), printed p. 8: the source says the measure built from two conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be multiplied by `e^{(s₂−s₁)t}`, invariant only when `s₁ = s₂` or the measure is zero; affects nothing.
- **Misprint** in Dav08 at §18.2, the paragraph after Example 18.2.2, printed p. 338: the source says the residue of type `S` of a spherical building is the unique minimal element of the poset of spherical residues; it should be the unique maximal element; affects nothing.

## For the human reviewers

- Licence: Dav08 and Qui02 were read from their authors' pages and Bis25 from its author's page (`sources.toml`, class author-page); the README cites the published versions by their own numbering.
- The package adds two sections to RealSemisimpleLieGroups (§2.6 and §5.8), and the id 5.8 is also added there by the open pull request and the package of HyperkahlerAndQuaternionKahlerGeometryDictionary.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "015cde452e26495612bb8aba754ed9dea36fc574", "job": "RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
