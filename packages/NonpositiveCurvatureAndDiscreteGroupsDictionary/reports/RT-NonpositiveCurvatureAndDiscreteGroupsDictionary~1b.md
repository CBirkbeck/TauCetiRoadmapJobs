<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44588#issuecomment-8029499564 -->
Red team round 1 pass b (claude) of 015cde4

Verdict: needs_changes

**Source independence:** 14 passages compared with 6 sources (Kha26, FG23, EK24, KL97, Qui02, Rob03), none shared beyond what the mathematics forces; largest share Dav08, 15 of 112 locators in Layers 1–7; contents compared with Dav08 (its §§4.1, 5.2, 6.4, 7.1–7.3, 18.1–18.3 are used out of its order in 5.4, 6.1, 6.2 and 6.4, and Layers 5–6 also rest on EK24 and AB08): independent. AB08 and BH99 are uncertified and were not read.

**Research link:** 2.1–2.6 are the vocabulary of Khalil (2026) on exponential mixing; 3.2–3.3 of Lutsko–Weich–Wolf (2026) and Quint (2002); 4.1–4.5 of Fraczyk–Gelander (2023); 5.1–6.3 of Evra–Kaufman (2024); 7.1–7.2 of Kleiner–Leeb (1997) as used by Stadler (2024). Rests on the README's Downstream table and on Kha26 §§2–3, FG23 §1, EK24 §5.1, KL97 §4.1, Qui02 §II–III, which I read.

**Scope:** mainstream mathematics — headline notions are stated in Kha26 (J. Amer. Math. Soc. 39, 2026), FG23 (Ann. of Math. 197, 2023), EK24 (J. Amer. Math. Soc. 37, 2024), KL97 (Publ. Math. IHÉS 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton UP, 2008). Venues as the manifest and the filed DOIs record them; KL97's printed pages 149–151 read in the text.

1. **F01** (P2) The last Check of 2.4 says that the masses of a conformal density of positive dimension vary, and the first Check of 2.4 is a density of dimension `n − 1` whose masses are all `1`

   A reader takes from the last Check of 2.4 (README line 543–545) a general fact, that a conformal
   density of positive dimension never has constant total mass, and concludes that normalizing each
   orbit sum `μ_{x,s}` by its own mass can never give a Patterson–Sullivan density. Both are false. The
   first Check of the same section (lines 530–536) takes for `ν_x` the image of the *normalized* measure
   of the unit tangent sphere at `x`, so `ν_x(∂ℍⁿ) = 1` for every `x`, and shows that this family is a
   conformal density of dimension `n − 1 > 0` (the Poisson kernel integrates to `1` against `ν_0`). For
   a cocompact lattice of `Isom(ℍⁿ)` this visual density is the Patterson–Sullivan density, and there
   normalizing by the own mass gives the same limit. What the Check then computes is correct and is
   what it needs: for `PSL₂(ℤ)` on `ℍ³` I recomputed `e^{β_ξ(o, x)} = (ξ² + 1)/(ξ² + 2)` at
   `x = (i, 1)` (ratio of the kernels `y/(|z − ξ|² + y²)`) and `ν_x(ℝ̂) = (1/π)∫ dξ/(ξ² + 2) = 1/√2 ≠ 1`.
   The smallest repair is to replace "while the masses of a conformal density of positive dimension
   vary" by "while the masses of a conformal density need not be constant" and keep the `PSL₂(ℤ)`
   instance as the witness; a half sentence noting that for the visual density of the first Check the
   masses are constant would make the two Checks agree in words as well.

2. **F02** (P2) The addition §5.8 cites Quint at §II.2.5, a locator that neither this README nor the supplier's README gives

   A new section of a supplier may cite a source only at a locator that the consumer's README or the
   supplier's README already gives; otherwise a reader of either README cannot find where the cited
   statement is used or checked. `additions/jordan-projection-limit.md` rests its only non-derived
   step, the spectral radius formula on `Int(𝔤₀)`, on Quint §II.2.5. This README cites Qui02 at
   §II.1.1, §II.2.4, §II.2.6, §II.2.7 and §III.1.2 (3.1, 3.2, 3.3) and never at §II.2.5; the README of
   RealSemisimpleLieGroups on main does not cite Quint at all (no occurrence of his name). The locator
   itself is right: Qui02 §II.2.5 states, for the Cartan projection `μ` it defines there,
   `μ(g⁻¹) = ι(μ(g))` and `μ(gⁿ)/n → λ(g)` (Qui02 lines 547–550), and `sources.toml` already records
   it. The smallest repair is in 3.2, in the item on the ray through `λ(γ)` (README line 809–811): add
   "(Qui02, §II.2.5, the spectral radius formula)" after the citation of RealSemisimpleLieGroups §5.8,
   so that the locator the unit uses is one this README gives.

**Summary.** Two findings, both P2 and both repaired by one sentence each: a false general sentence
in the last Check of 2.4, refuted by the first Check of the same section, and a source locator in the
supplier addition §5.8 that neither README gives. Six small corrections and two format notes, none
blocking. The Lean file, the 28 sections, the two supplier additions, every cross-roadmap citation of
a `*Needs:*` line and 32 source locators were read; no statement of a target was found false.

Source independence: 14 passages compared with 6 sources (Kha26, FG23, EK24, KL97, Qui02, Rob03), none shared beyond what the mathematics forces; largest share Dav08, 15 of 112 locators in Layers 1–7; contents compared with Dav08 (its §§4.1, 5.2, 6.4, 7.1–7.3, 18.1–18.3 are used out of its order in 5.4, 6.1, 6.2 and 6.4, and Layers 5–6 also rest on EK24 and AB08): independent. AB08 and BH99 are uncertified and were not read.

Research link: 2.1–2.6 are the vocabulary of Khalil (2026) on exponential mixing; 3.2–3.3 of Lutsko–Weich–Wolf (2026) and Quint (2002); 4.1–4.5 of Fraczyk–Gelander (2023); 5.1–6.3 of Evra–Kaufman (2024); 7.1–7.2 of Kleiner–Leeb (1997) as used by Stadler (2024). Rests on the README's Downstream table and on Kha26 §§2–3, FG23 §1, EK24 §5.1, KL97 §4.1, Qui02 §II–III, which I read.

Scope: mainstream mathematics — headline notions are stated in Kha26 (J. Amer. Math. Soc. 39, 2026), FG23 (Ann. of Math. 197, 2023), EK24 (J. Amer. Math. Soc. 37, 2024), KL97 (Publ. Math. IHÉS 86, 1997), Qui02 (Comment. Math. Helv. 77, 2002), Dav08 (Princeton UP, 2008). Venues as the manifest and the filed DOIs record them; KL97's printed pages 149–151 read in the text.

## C01 — The Conventions and the addition §2.6 send the reader to RealSemisimpleLieGroups' Conventions for the opposition involution, which those Conventions do not define

The item "Real reductive groups" of the Conventions (README line 98–99) says that `ι = −w₀` is "those
of RealSemisimpleLieGroups' Conventions", and the first sentence of `additions/jordan-projection.md`
ends its list (chamber, `w₀`, `ι = −w₀`) with "(Conventions)". The Conventions of
RealSemisimpleLieGroups on main (README lines 70–118) define `Σ⁺`, `Π`, `𝔞̄⁺` and `W(Σ)`, and no
opposition involution and no longest element; `w₀` first appears in its §3.3 and `−w₀` in §5.5. The
unit defines both in its own sentence, so nothing is lost; move "(Conventions)" in the unit to after
"closed chamber `𝔞̄⁺`", and in this README say "the opposition involution `ι = −w₀`, with `w₀` the
longest element of `W(Σ)` (RealSemisimpleLieGroups §2.6)".

## C02 — Both confinement theorems of `Suggested.lean` carry hypotheses their truth does not use

`isConfined_iff_exists_isCompact` assumes `[LocallyCompactSpace G] [T2Space G]`. With
`IsTopologicalGroup G` alone the statement holds: if `{1}` is closed, the neighbourhoods of `⊥` for
`chabauty` are generated by the sets `{H | Disjoint H K}`, `K` compact with `1 ∉ K` (a set
`{H | (H ∩ U).Nonempty}` containing `⊥` is everything), which is the README's route and uses neither
hypothesis; if `{1}` is not closed, its closure `N` is a closed subgroup inside every closed subgroup,
so `IsConfined H` holds for every `H`, and `C = {n}` with `n ∈ N ∖ {1}` satisfies the right side. In
`isConfined_iff_exists_isCompact_of_noSmallSubgroups`, `T2Space G` follows from the hypothesis `hG`
(the closure of `{1}` is a subgroup inside every neighbourhood of `1`). The README states both for
locally compact Hausdorff groups, so the Lean agrees with it; the statements could drop the unused
instances, or the docstrings could say that they are kept to match the README.

## C03 — The remark of 2.6 identifies `m_Γ` with the Bowen–Margulis measure without the normalization and without excluding torsion

The last sentence of the cited item of 2.6 (README line 627–629) says that for `Γ` cocompact in
`Isom(ℍⁿ)`, "`m_Γ` is the Bowen–Margulis measure of HyperbolicDynamicsAndThermodynamicFormalism
§10.4". That section's measure is the unique measure of maximal entropy of a flow on a compact
manifold, a probability measure, while `m_Γ` depends on the scale of `μ` and, when `Γ` has torsion,
lives on a quotient that is not the unit sphere bundle of a manifold. Read "for `Γ` cocompact and
torsion-free, the normalized measure `m_Γ/m_Γ(GX/Γ)` is the Bowen–Margulis measure of …".

## C04 — Five `*Needs:*` lines do not match what their sections use

One kind, one remark. 7.1 uses ReductiveGroupsPartII §§RG2.2.1 and RG2.1.4 in its cited item (README
line 1493–1495, the second written as a bare "§RG2.1.4"), and neither its `*Needs:*` line nor the
Dependencies of Layer 7 lists them. 2.6 uses HyperbolicDynamicsAndThermodynamicFormalism §10.4 in
its cited item, and its `*Needs:*` line and the Dependencies of Layer 2 omit it. In 5.5 the Check
that uses ReductiveGroupsPartII §RG2.1.4 is the sixth, not "the fifth". In 5.2
DistanceRegularGraphsCodesAndPolygons Layer 8 is used by the second API item as well as by the
third Check, and in 2.3 §2.2 and CoarseGeometryOfGroupsDictionary §5.4 are used by the cited item
as well as by the fifth Check, so "for the … Check only" is too narrow in both. Each edge exists
elsewhere in the README (the supplier contracts list every one), so no supplier is lost.

## C05 — RealSemisimpleLieGroups §5.8 is added by this package, by the package of HyperkahlerAndQuaternionKahlerGeometryDictionary and by that roadmap's open pull request

At the head of the open pull request that adds HyperkahlerAndQuaternionKahlerGeometryDictionary,
RealSemisimpleLieGroups has a `### 5.8 Quaternionic hyperbolic space`. This package adds
`### 5.8 The Jordan projection as asymptotic displacement` and cites it as §5.8 in the Conventions,
3.2, the Dependencies of Layer 3, the Scope and the contracts. The second to merge renumbers its
addition and its citations.

## C06 — For `d = 1` the definition of "proximal" in 3.1 and its first API item disagree

3.1 defines `i`-proximal for `1 ≤ i ≤ d − 1` and "proximal" as `1`-proximal, which for `d = 1` is no
condition that is defined; the first API item then says `g` is proximal exactly when
`dim V⁺_g = 1`, true of every `g ∈ GL₁(K)`, and the fourth that this is having an attracting fixed
point on `ℙ(V)`, a point. Saying once that for `d = 1` every `g` is proximal (`|λ₂| = 0` by
convention) makes the three agree.

## N01 — The `*Needs:*` lines of 3.1 and 3.2 name the two added sections by layer and description

Everywhere else the README writes RealSemisimpleLieGroups §2.6 and §5.8; the two `*Needs:*` lines
write "Layer 2 (the section on …)" and "Layer 5 (the section on …)". Once the units are in the
supplier, these read `RealSemisimpleLieGroups §2.6` and `RealSemisimpleLieGroups §§2.6 and 5.8`.

## N02 — "(KL97, §4.1.1, p. 149)" is given for the finite set `D(δ₁, δ₂)` of 7.1

KL97 only recalls `D` in §4.1.2, before EB2 (printed p. 150), from its section on spherical Coxeter
complexes; §4.1.1, p. 149, has the anisotropy polyhedron and the directions. Cite §4.1.2 for `D`.

## Questions for the author

- The route of the addition §5.8 reduces to `Int(𝔤₀)` and then applies Quint, whose statement is for
  the full group of real points `𝐆(ℝ)` of a connected reductive group with a good maximal compact
  subgroup. `Int(𝔤₀)` is the identity component of `𝐆(ℝ)` for the adjoint group. Is one sentence
  wanted saying that the Cartan and Jordan projections of `𝐆(ℝ)` restrict to those of its identity
  component (same `𝔞`, same restricted Weyl group)? I did not find it false; the route leaves it
  unsaid.
- 3.3 states in its definition that `ψ_Γ` takes values in `[−∞, ∞)` for every `G` of the Conventions,
  and gives a reason (`ψ_Γ ≤ 2ρ`, cited) only for semisimple `G`. For reductive `G` finiteness follows
  from the exponential volume growth of `K exp(B_R) K`; is that the intended reason?

## Verified sound

**Counts.** Declarations read: 6 of 6. Targets read: 28 sections (1.1–7.2), the Conventions, and the
2 supplier additions, every line. Locators verified against the texts: 32 (Kha26 6, FG23 3, EK24 5,
KL97 5, Qui02 6, Rob03 1, Dav08 6 by item number). Checks and witnesses recomputed: about 45 (the table of the adversarial pass gives the values).
Cross-roadmap citations of `*Needs:*` lines checked: all of them, those of the two added units included, 43 rows below.

**Suggested.lean, declaration by declaration.**

| declaration | context | README | compared |
|---|---|---|---|
| `exists_forall_busemann_eq_add` | own binders: `[PseudoMetricSpace X] [TauCeti.IsCATZeroSpace X]`, `c c' : Set.Ici 0 → X`, two `Isometry`, bounded distance | 1.1, independence of the ray | same generality (the README says completeness is unused); `TauCeti.busemann` takes `Ici 0 → X` at the pin (`Topology/MetricSpace/Busemann.lean`); route recomputed (below); not in Tau Ceti (the file has existence and the Lipschitz bound only) |
| `chabauty` | `(G) [Group G] [TopologicalSpace G]`, real body | Conventions, Subgroups | the generating sets are the preimages of those of the Fell topology, so it is the induced topology of LatticesInLieGroups §2.2; that roadmap's own `chabauty` is in another namespace |
| `conjugateLimits` | `{G}`, real body | 4.4 | closure of the set of conjugates; same |
| `IsConfined` | real body | 4.5 | `⊥` not in the closure, written as "no member is `⊥`"; same when `{1}` is closed |
| `isConfined_iff_exists_isCompact` | own instances | 4.5, compact-set form | true (C02); not one tactic: needs the description of the neighbourhoods of `⊥` |
| `isConfined_iff_exists_isCompact_of_noSmallSubgroups` | own instances, `hG` | 4.5, Fraczyk–Gelander's form | route recomputed: first power of `h_α` leaving `U₀` lies in `Ū₀·Ū₀ ∖ U₀`, compact and without `1`; the `ℚ_p` control fails `hG` and the conclusion |

No `set_option`, no sorry'd data, no `lemma`, no padding found (none of the three theorems follows by
one tactic or one library lemma; no declaration mirrors a Check). Headline theorems: the four of the
Summary; two are stated, and the module docstring names 2.6 and 6.1/6.4 as not statable with the
missing carriers (cone topology and measures on the boundary; buildings), which I confirm absent at
the pins.

**The adversarial pass (values computed).**

| statement | instance | computed | result |
|---|---|---|---|
| Conventions, CAT(κ) witness | octant of `S²` | vertex to midpoint `π/2 ≈ 1.571`; Euclidean median `(√3/2)(π/2) ≈ 1.360` | not CAT(0); holds |
| Conventions, rank-one normalization | `SL₂(ℝ)/SO(2)`, `H = diag(1, −1)` | `B(H, H) = 8`, Killing length `√8` to `e²i`, hyperbolic `2` | holds |
| Conventions, `λ ≠ μ` | `[[2, 1], [0, 1/2]]` | `tr(gᵀg) = 21/4`, `σ² = (5.25 + √23.5625)/2 ≈ 5.052`, `σ ≈ 2.248` | holds |
| 1.1 independence of the ray | route | `h(t) = b(c′(t)) + t` convex in `[−D, D]` and nondecreasing, so constant; quadrilateral inequality gives `2t(a + a′) ≤ D² + d₀² − a² − a′²`, so `A + B ≤ 0` | holds, pseudometric, no completeness |
| 1.1 negative control | `ℝ²`, max norm | `busemann c y = min(y₁, y₂)`, `busemann c′ y = min(y₁, y₂ − 1)`; at `(0,0)`: `0, −1`; at `(0,10)`: `0, 0`; cocycles `0` and `1` | CAT(0) needed |
| 1.1 continuity bound | general | from `d² ≤ t² + 2tb + d₀²`: `(t + b + d₀²/2t)² − (t² + 2tb + d₀²) = (b + d₀²/2t)² ≥ 0` | bound `d₀²/(2t)` holds for both signs of `b` |
| 1.1 Checks | `ℝⁿ`; `ℍ²`, `ξ = ∞` | `⟨y − x, v⟩`; `log(Im y/Im x)`, positive when `y` is higher | sign as the Conventions |
| 1.2 | horoball `{y ≥ 1}`; bounded set; `X̄` compact, `S` closed unbounded | `{∞}`; `∅`; closure in `X̄` inside `ι(X)` would make `S` compact | holds |
| 1.3 | `Λ = {∞}`; two points | `Hull = ∅`; the line | two-point hypothesis needed |
| 2.1 | finite group; free group on tree; not metrically proper | `0 = 0`; spheres `4·3^{n−1}`, balls `2·3ⁿ − 1`, `δ = log 3`; both sides `∞` | holds |
| 2.3 Check 1 | `ℤ^k` on the horosphere | `cosh d = 1 + |v|²/2`, `N(R) ≍ e^{kR/2}`, `k_p = k` | holds |
| 2.3 Check 2 | Heisenberg lattice in `H²_ℂ` | dilation by `(s, s²)` moves `log s` (complex lines of curvature `−4`); `N(R) ≍ (e^{R/2})⁴`, `δ = 2`, `k_p = 4` | holds; agrees with Kha26 (2.7) |
| 2.4 one point determines | invariance at `o` implies at `x` | `γ_*ν_x = e^{sβ_ξ(γo, γx)} e^{sβ_ξ(o, γo)} ν_o = ν_{γx}` | holds |
| 2.4 Check 1 | `x = rξ` | both sides `((1 + r)/(1 − r))^{n−1}` | holds; masses all `1` (R01) |
| 2.4 Check 5 | `PSL₂(ℤ)` on `ℍ³` | `(ξ² + 1)/(ξ² + 2)`, mass `1/√2` | instance holds; general sentence false (R01) |
| 2.5 Hopf coordinates | `ℝ`, line `a + t`; isometry `φ` | `β_{−∞}(a, 0) = a`; third coordinate `t + β_η(o, φ⁻¹o)` | holds |
| 2.6 flow | density `D(c)` | `D(g^τc) = e^{(s − s′)τ}D(c)`, so `(g^τ)_*m = e^{(s′ − s)τ}m` | holds; `ℝ` Check gives `e^{(s₂ − s₁)τ}`, agrees |
| 2.6 Check 4 | `⟨z ↦ z + 1⟩`, dimension `1/2` | `(1 + ξ²)^{1/2}ν_o|ℝ` translation invariant; `ν_o([n, n+1)) ≳ c/|n|`, sum diverges | `ν_o` on `{∞}`, `m = 0` |
| 2.6 Check 5 | `μ_x = δ_∞`, `ν_x = (Im x)δ_∞` | dimensions `0`, `1`; `m = 0` flow invariant | `m ≠ 0` needed |
| 3.1 | `1 + i` over `ℝ`; `diag(p, 1)` over `ℚ_p`; `g⁻¹` | `spectralNorm = max(2, √2) = 2`; moduli `1 > 1/p`; `|λ_{d−i}(g⁻¹)| > |λ_{d−i+1}(g⁻¹)| ⟺ |λ_i| > |λ_{i+1}|` | holds |
| 3.1 eigenvalue in `K` | characteristic `p` | fixed by all automorphisms and a simple root, so separable and purely inseparable | holds |
| 3.2 | `S = ∅`; finite; `diag(e, 1, e⁻¹)` | `∅`; `{0}`; ray through `(1, 0, −1)`, fixed by `ι` | holds |
| 3.3 | finite `Γ`; rank one | `τ_C = −∞`; `ψ_Γ(u) = δ_Γ‖u‖` on the chamber | holds |
| 4.4 Check 1 | `ℤ` in `ax + b` | conjugates `tℤ`; new limits `ℝ` and `{0}` | holds |
| 4.5 control | translations by `ℤ_p` in the affine group of `ℚ_p` | conjugates `p^kℤ_p → {0}`; `C = ℤ_p` meets each off `1` | not confined; no-small-subgroups needed |
| 5.1–5.4 | `d = 0`; `W = ℤ/2`; `S₃`; `S = ∅` | any two chambers adjacent through `∅`; two points, thin; hexagon; no chamber | holds |
| 5.5 | `T = ℤ × {0}`; coweight lattice of `A₂` | glide reflections for `n ≠ 0`; `P^∨ ∩ ℝα^∨ = ℤα^∨` (`⟨β, cα^∨⟩ = −c`), index `3` | holds |
| 5.5 trichotomy | `W` irreducible | closure of `T` has identity component a `W`-invariant subspace, `0` or `V` | holds |
| 6.1 (B2) | the two forms | fixing `Σ ∩ Σ′` for a shared chamber gives the two-simplex form by composing through a third apartment, without Coxeter structure | Tits's theorem applies |
| 6.4 | `ℤ/2`; free Coxeter group of rank 3; tree | segment of two edges; subdivided `3`-regular tree; subdivided tree | holds |
| 7.1 Check 2 | tree, `W_aff = {±x + 2n}` | coordinate changes preserve parity; one-point overlaps are restrictions too | (EB4) holds |
| 7.2 | sector in a sector | recession cones give `ρ(w)Δ ⊆ Δ`, so `ρ(w) = 1` | holds |
| addition §2.6 | `diag(e², e⁻¹, e⁻¹)`; universal cover of `SL₂(ℝ)` | `λ(g⁻¹) = (1, 1, −2) = ι(2, −1, −1)`; uniqueness through `Ad` and injectivity of `ad` | holds with any centre |
| addition §5.8 | `uⁿ`; `[[2, 1], [0, 1/2]]ⁿ` | `σ₁ = (n + √(n² + 4))/2`; upper right `(2/3)(2ⁿ − 2⁻ⁿ)`, `σ₁ ~ 2ⁿ√13/3` | holds |

**Supplier citations of the `*Needs:*` lines.** Roadmaps not on main were read at the heads of the
open pull requests that add them (CATZeroSpacesPartII, GromovHyperbolicGroups, LatticesInLieGroups,
by another author; HigherTeichmullerTheoryDictionary, earlier in the merge order).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | rays, asymptoty as bounded distance, visual boundary as a set |
| 1.1 | CATZeroSpaces §§1.3, 2.1, 3.1 | yes | yes | quadrilateral inequality; Busemann convexity; convex sets |
| 1.1 | CATZeroSpacesPartII §§12.1, 12.2 | yes | yes | ray from each point; cone topology |
| 1.2 | CATZeroSpacesPartII §12.2 | yes | yes | open embedding with dense image; isometries extend |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | Gromov bordification, open embedding |
| 1.2 | GeometricTopology §7.1 | yes | yes | `TauCeti.UpperHalfSpace` with the hyperbolic metric |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | `Hull(A)` |
| 1.3 | CATZeroSpacesPartII §§3.3, 3.5, 6.5, 12.2, 12.3 | yes | yes | monotone in κ; hyperbolic; Hadamard manifolds; boundaries agree |
| 1.3 | GromovHyperbolicGroups §4.1 | yes | yes | lines between boundary points |
| 1.3 | CATZeroSpaces §§2.1, 3.1, 3.3, 5.2 | yes | yes | flat strip with `D ≥ 0` |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | yes | yes | the bound is in that section's route, as the README says |
| 1.3 | GeometricTopology §7.1 | yes | yes | the upper half space with the metric `(dx² + dy²)/y²`, complete of curvature `−1`, used for the half-space item |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `C_Γ` as an intersection of half-planes |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | limit set, invariance, cobounded case |
| 2.2 | CATZeroSpacesPartII §12.3; CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §§0.1, 0.2 | yes | yes | |
| 2.3 | CoarseGeometryOfGroupsDictionary §§5.3, 5.4 | yes | yes | Bowditch's form; geometric finiteness on a compact metrisable space |
| 2.3 | RealSemisimpleLieGroups §§5.3, 5.5, 5.6, 5.7 | yes | yes | Killing metric unscaled; rank one; proper discontinuity |
| 2.3 | CATZeroSpacesPartII §§6.5, 12.2; GeometricTopology §7.1 | yes | yes | |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | yes | yes | Heisenberg translations at `∞` |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1; CATZeroSpacesPartII §§12.2, 12.3 | yes | yes | |
| 2.4 | GromovHyperbolicGroups §4.2 | yes | yes | `∂X` compact metrizable |
| 2.4 | GeometricTopology §7.1 | yes | yes | ball model |
| 2.5 | HigherTeichmullerTheoryDictionary §5.2; GromovHyperbolicGroups §4.1; CATZeroSpaces §5.2 | yes | yes | ends distinct |
| 2.5 | CoarseGeometryOfGroupsDictionary §3.2; CATZeroSpacesPartII §§6.5, 12.2, 12.3 | yes | yes | |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes | yes | geodesic flow of a Riemannian manifold |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | §10.4 of the dynamics roadmap is used and not listed (C04) |
| 3.1 | RealSemisimpleLieGroups Layer 2 (the added §2.6) | in the package | yes | N01 |
| 3.1 | HigherTeichmullerTheoryDictionary §§3.1, 4.2; RealSemisimpleLieGroups §4.4 | yes | yes | `P_Θ = Q_{Π∖Θ}`; attracting by the derivative |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ(g⁻¹) = ι(μ(g))`; the bound cited there for the class of GGKW17 |
| 3.2 | RealSemisimpleLieGroups §§5.5, 5.6; Layers 2 and 5 (the added §§2.6, 5.8) | yes; in the package | yes | N01, C05 |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2; RealSemisimpleLieGroups §§5.5, 5.6 | yes | yes | |
| 4.1 | LatticesInLieGroups §2.2 | yes | yes | compact Hausdorff, closed sets `{H | H ∩ U = {1}}`, discrete case |
| 4.2 | LatticesInLieGroups §§1.1, 2.2; ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | uniqueness and full support |
| 4.3, 4.4 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.5 | LatticesInLieGroups §§2.1, 2.2 | yes | yes | `{F | (F ∩ K).Nonempty}` closed |
| 5.2, 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | `IsThick`; the layer has no numbered sections |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | yes | heading read | the tree |
| 5.5 | ReflectionInvariantTheory §3.1; ReductiveGroupsPartII §RG2.1.4 | yes | yes; heading read | simply transitive on chambers |
| 6.1 | ArithmeticKTheory §3.2 | yes | yes | `titsBuilding` as the nerve of proper subspaces |
| 7.1 | CATZeroSpacesPartII §§1.1, 2.1 | yes | yes | comparison angle; Alexandrov angle |
| 7.2 | ReflectionInvariantTheory §3.1 | yes | yes | |
| 2.6 (the unit added to RealSemisimpleLieGroups) | LieGroups Layer 9 | yes | yes | on main as `TauCetiRoadmap/RepresentationTheory/LieGroups`; its §9.2 defines the `CartanInvolution` datum whose `θ`, `𝔨 ⊕ 𝔭` the unit uses; cited by layer, as the supplier's own sections cite it |
| 5.8 (the unit added to RealSemisimpleLieGroups) | LieGroups Layer 9 | yes | yes | the same datum with `K = G^Θ` (§9.2), as in the supplier's Conventions; the other needs of both units (§§2.2–2.4, 2.6, 5.2, 5.3, 5.5) are the supplier's own sections, which exist and state what is used |

**Supplier additions.** Both units end their layers of RealSemisimpleLieGroups on main (after
`### 2.5` and `### 5.7`), take the next free ids, which that README mentions nowhere, are written in
its "Prove …" form with its `*Needs:*` line, state no gap and carry no record line. Every name they
use exists: `existsUnique_ad_mem_closedChamber` (that roadmap's §2.4 and `Suggested.lean`), Mathlib's
`Module.End.exists_isNilpotent_isSemisimple` and `LieDerivation.IsKilling.exists_eq_ad`, the
isometry `G/K ≅ X_{𝔤₀}` of its §§5.2–5.3. No roadmap on main or open states a Jordan projection
(search by object). Generality is the supplier's (any centre). Remarks: R02, C01, C05.

**Ownership.** Searched by object in main and the open heads: confined subgroups, invariant random
subgroups, the Busemann cocycle, growth indicator and Jordan projection have no other owner; the
critical exponent, conformal densities and convex core of Kleinian groups in
GeometricallyFiniteKleinianGroups are the `ℍ³` cases the Scope names.

**Dependency check.**

    depcheck: 105 roadmaps, 489 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
    sections: 0 finding(s) against 2cd83c7b4018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Policy.** The pull request changes only the package folder and its reports; no pull-request
number, process word or machine path in the README, the Lean file or the units.

Filed text: 28 sections compared, with the "Builds on" paragraph and the four rules (board issue 41465); departures: none. The seven rows marked `corrected:` in the package's report (Proximal element, Rank of a parabolic fixed point, Bowen–Margulis–Sullivan measure, Building twice, Davis realization, Euclidean Coxeter complex) were checked against findings F01, F02, F04, F05 and F08 of the first design review and C01 of the third, and each matches.

## Not verifiable

- AB08 and BH99 are recorded as uncertified; their chapter locators (Chapters 3–6 of AB08, Theorem
  4.131; BH99 Part II, Chapter 8) were not opened.
- Dav08: the worker's extraction is interleaved with undecoded page streams, so the numbered items
  (Theorem 4.1.6, Proposition 4.1.1, Corollary 4.1.2, Example 5.2.7, Definition 6.4.4, §§7.1–7.3 with
  Proposition 7.3.4, Example 18.1.3, §§18.1–18.3 with Theorem 18.3.1) were confirmed to exist with
  the subjects the README gives, but none of the printed page numbers (pp. 44, 45, 68, 84, 125, 126,
  329–330, 333, 336, 338) could be read.
- Rob03: only §1A, printed p. 7 (horospheres and horoballs) was read; pp. 9–13 and Théorème 1.1 were
  not.
- Sul79, Bis25, LWW26, Tso26, GGKW17, Gel18, GL23, AGV14, OP25: locators not opened in this pass.
- Elaboration was not run (the pass is read-only); the elaborated types of the six declarations
  were read and compared with the README instead.

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), printed p. 8: the source says the measure built from two conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be that the flow at time `t` multiplies it by `e^{(s₂ − s₁)t}`, invariant only for `s₁ = s₂` or the zero measure; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "015cde452e26495612bb8aba754ed9dea36fc574", "job": "RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
