<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44588#issuecomment-8031540078 -->
Red team round 2 pass b (claude) of b38f244

Verdict: accepted

**Source independence:** 7 further passages compared with 6 sources this round (KL97 §4.1.1–4.1.2, Qui02 §II.1.1 and §II.2.4–II.2.7, Kha26 §2.3 and §3.1, Tso26 §2, Bis25 pp. 6, 24, 28, GGKW17 Fact 2.18), none shared beyond formulas and definitions of a dozen words; largest share Dav08, 15 of 113 locators in Layers 1–7; contents compared with Dav08: independent (its Chapters 4, 5, 6, 7 and 18 are cited from 5.4, 6.1, 6.2 and 6.4, out of its order, and Layers 1–4 and 7 have no counterpart in it). AB08 and BH99 are uncertified and were not read.

**Research link:** Layer 2 is the vocabulary of Khalil (2026) on exponential mixing; Layer 3 of Lutsko–Weich–Wolf (2026), Tsouvalas (2026) and Quint (2002); Layer 4 of Fraczyk–Gelander (2023); Layers 5–7 of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Kleiner–Leeb (1997) as used by Stadler (2024). Rests on the README's consumer table and on Kha26, Qui02, Tso26, KL97 and OP25, which I read.

**Scope:** mainstream mathematics — Kleiner–Leeb, Publ. Math. IHÉS 86 (1997), running head and pages 149–151 read in the text; Khalil, J. Amer. Math. Soc. 39 (2026), Fraczyk–Gelander, Ann. of Math. 197 (2023), Evra–Kaufman, J. Amer. Math. Soc. 37 (2024), Quint, Comment. Math. Helv. 77 (2002), Davis, Princeton UP (2008): venues from the filed DOIs and the manifest.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every finding of round 1 is repaired at this head or was rightly disputed, and
no repair introduced an error. The full pass was run again on the whole README (28 sections and the
Conventions), the Lean file and the two sections added to RealSemisimpleLieGroups, with every
supplier citation resolved again against the suppliers as they stand now. No finding. Three small
corrections and one format note, none blocking.

Source independence: 7 further passages compared with 6 sources this round (KL97 §4.1.1–4.1.2, Qui02 §II.1.1 and §II.2.4–II.2.7, Kha26 §2.3 and §3.1, Tso26 §2, Bis25 pp. 6, 24, 28, GGKW17 Fact 2.18), none shared beyond formulas and definitions of a dozen words; largest share Dav08, 15 of 113 locators in Layers 1–7; contents compared with Dav08: independent (its Chapters 4, 5, 6, 7 and 18 are cited from 5.4, 6.1, 6.2 and 6.4, out of its order, and Layers 1–4 and 7 have no counterpart in it). AB08 and BH99 are uncertified and were not read.

Research link: Layer 2 is the vocabulary of Khalil (2026) on exponential mixing; Layer 3 of Lutsko–Weich–Wolf (2026), Tsouvalas (2026) and Quint (2002); Layer 4 of Fraczyk–Gelander (2023); Layers 5–7 of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Kleiner–Leeb (1997) as used by Stadler (2024). Rests on the README's consumer table and on Kha26, Qui02, Tso26, KL97 and OP25, which I read.

Scope: mainstream mathematics — Kleiner–Leeb, Publ. Math. IHÉS 86 (1997), running head and pages 149–151 read in the text; Khalil, J. Amer. Math. Soc. 39 (2026), Fraczyk–Gelander, Ann. of Math. 197 (2023), Evra–Kaufman, J. Amer. Math. Soc. 37 (2024), Quint, Comment. Math. Helv. 77 (2002), Davis, Princeton UP (2008): venues from the filed DOIs and the manifest.

## Round 1 findings, checked at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (the added §2.6 does not say what a hyperbolic group element is) | disputed, and the dispute is right | RealSemisimpleLieGroups §2.4 on main, second paragraph: for `G` with semisimple Lie algebra, `g` is hyperbolic if `g = lieExp X` with `X` hyperbolic. The unit's "hyperbolic elements are those of §2.4" names it. Recomputed: `−1 ∈ SL₂(ℝ)` is not `lieExp` of a hyperbolic `X` (eigenvalues `e^{±a} > 0`), so its only decomposition is `(−1, 1, 1)` |
| pass a, F02 and pass b, F02 (Quint §II.2.5 given by neither README) | repaired | 3.2, fourth API item: "(RealSemisimpleLieGroups §5.8, with the Jordan projection `λ` of RealSemisimpleLieGroups §2.6; Qui02, §II.2.5, the spectral radius formula, for the real points of connected reductive groups)". Qui02 line 548–550 has `μ(gⁿ)/n → λ(g)` |
| pass b, F01 (masses of a conformal density "vary") | repaired | 2.4, last Check: "the masses of a conformal density need not be constant (those of the visual density of the first Check are all `1`, those of the following density are not)"; recomputed `(1/π)∫dξ/(ξ² + 2) = 1/√2` |
| pass a, C01 (locator of `ψ_Γ ≤ 2ρ`) | repaired | 3.3 cites "Qui02, Théorème IV.2.2, for Zariski dense `Γ`, where Quint's `ρ` is the sum of the positive roots counted with multiplicity"; Qui02 line 2069–2070 and line 80–81 |
| pass a, C02 (gloss of metric properness) | repaired | Conventions: "for every bounded set `B`, only finitely many group elements `g` have `g·B ∩ B` nonempty", the wording of CoarseGeometryOfGroupsDictionary §2.2 |
| pass a, C03 and pass b, N01 (needs lines of 3.1, 3.2 by layer and description) | disputed, settled | the two needs lines keep the layer and the title of the added section; the statements, the Dependencies and the contracts give §2.6 and §5.8. Not raised again |
| pass a, C04 and pass b, C04 (needs lines) | repaired | 2.6: "HyperbolicDynamicsAndThermodynamicFormalism §10.4 (for the cited item only)"; 6.3: "`TauCeti.TitsSystem` (for the cited item only)"; 7.1: "ReductiveGroupsPartII §§RG2.1.4 and RG2.2.1 (for the cited item only)"; 5.5: "sixth Check"; 5.2 and 2.3 widened |
| pass a, C05 and pass b, C02 (unused hypotheses of the confinement theorems) | repaired in the docstrings | both docstrings and the route of 4.5 say that local compactness (first theorem) and the Hausdorff property (second) are kept as standing hypotheses |
| pass b, C01 (opposition involution) | repaired | Conventions: "`ι = −w₀`, with `w₀` the longest element of `W(Σ)` (RealSemisimpleLieGroups §2.6)"; in the unit "(Conventions)" follows "closed chamber `𝔞̄⁺`" |
| pass b, C03 (Bowen–Margulis remark) | repaired | 2.6: "For `Γ` cocompact and torsion-free in `Isom(ℍⁿ)`, the normalized measure `m_Γ/m_Γ(GX/Γ)` … is the Bowen–Margulis measure" |
| pass b, C06 (`d = 1`) | repaired | 3.1: "(for `d = 1`, where there is no second modulus, every `g` is proximal)" |
| pass b, N02 (locator of `D(δ₁, δ₂)`) | repaired | 7.1: "§4.1.2, p. 150, for `D`"; KL97 line 1364–1365, printed p. 150 |
| pass a, N01 and pass b, C05 (id 5.8 added twice) | stands as a remark | N01 below |

No repair changed a statement of a target; the Lean signatures are those of round 1.

## C01 — The Scope says that both added sections are stated for any centre, and the second is stated for groups with a `CartanInvolution` datum, whose centre is finite

A reader of the Scope ("Both are stated there in that roadmap's generality, connected Lie groups
with semisimple Lie algebra and any centre", in the item on symmetric spaces) expects the spectral
radius formula of §5.8 for groups such as the universal cover of `SL₂(ℝ)`. The unit
`additions/jordan-projection-limit.md` assumes a LieGroups Layer 9 `CartanInvolution` datum with
`K = G^Θ`; that structure has the field `compact_fixed` (the fixed group is compact), and by
RealSemisimpleLieGroups §2.2 the group `K` contains `Z(G)` and is compact exactly when `Z(G)` is
finite. So §5.8 is stated for finite centre, as the contract paragraph of the same README says
correctly ("for such `G` with a `CartanInvolution` datum"). Only §2.6 is stated for any centre.
Write "The first is stated there for connected Lie groups with semisimple Lie algebra and any
centre, the second for those with a `CartanInvolution` datum".

## C02 — The cited item of 2.6 says that Khalil states finiteness of the Bowen–Margulis–Sullivan measure for rank-one symmetric spaces; his sentence is for real hyperbolic space

The statement of the item (real hyperbolic space) is right; its parenthesis describes the source
as stating it "for rank-one symmetric spaces under its standing hypothesis". In Kha26 §2.3, after
(2.2) (Kha26 line 395–398, printed p. 8), the sentence begins with the case of the real field: for
geometrically finite `Γ` and real hyperbolic space, Patterson and Sullivan give the density, and
geometric finiteness then makes the measure built from it finite, of full support and of maximal
entropy. Write "which states it for real hyperbolic space".

## C03 — An apartment, as a subcomplex on the vertices of the building, is not a Mathlib `AbstractSimplicialComplex`

The Conventions take complexes to be Mathlib's `AbstractSimplicialComplex` on a vertex type, and
6.1 takes apartments to be subcomplexes that are thin chamber complexes. At the pin
`AbstractSimplicialComplex ι` extends `PreAbstractSimplicialComplex ι` by the field
`singleton_mem`: every element of `ι` is a vertex (`Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`).
A line in a tree does not contain every vertex of the tree, so an implementer cannot give it that
type on the same vertex type. Tau Ceti's `IsPure` and `SimplicialMap` are already stated for
`PreAbstractSimplicialComplex`. It would help to say in the Conventions that a subcomplex is a
`PreAbstractSimplicialComplex` on the same vertices, or a complex on the subtype of its vertices.

## N01 — The id 5.8 of RealSemisimpleLieGroups is added by this package and by HyperkahlerAndQuaternionKahlerGeometryDictionary

That roadmap's open pull request and its board package add "5.8 Quaternionic hyperbolic space" to
the same layer; it is earlier in the merge order. The second to merge renumbers its addition and
its citations.

## Verified sound

**Counts.** Declarations read: 6 of 6 (3 definitions, 3 theorems). Targets read: 28 sections, the
Conventions, the Scope, the contracts and the 2 added units, every line. Locators opened in the
texts this round: 26 (Qui02 8, KL97 6, Kha26 4, Bis25 3, GGKW17 2, OP25 2, Tso26 1). Checks
and routes recomputed: 41 rows below. Supplier citations resolved: 87 rows below. Pinned
declarations opened: 27.

**Suggested.lean.**

| declaration | context | README | values on each side |
|---|---|---|---|
| `exists_forall_busemann_eq_add` | own binders `[PseudoMetricSpace X] [TauCeti.IsCATZeroSpace X]`, `c c' : Set.Ici 0 → X`, two `Isometry`, a bound `D` | 1.1, independence of the ray | `TauCeti.busemann γ x = ⨆ t, (t − dist (γ t) x)` at the pin, for `γ : Ici 0 → X`; `IsCATZeroSpace` is the CN inequality on a geodesic pseudometric space; route recomputed (first rows below); max-norm control gives `0` against `1` |
| `chabauty` | `(G) [Group G] [TopologicalSpace G]`, real body | Conventions, Subgroups | generated by `{H | Disjoint H K}`, `K` compact, and `{H | (H ∩ U).Nonempty}`, `U` open: the preimages of the generators of LatticesInLieGroups' `fell`, so the induced topology of its §2.2; other namespace |
| `conjugateLimits` | real body | 4.4 | closure of `{L | ∃ g, L = gHg⁻¹}` |
| `IsConfined` | real body | 4.5 | no member of the closure has `toSubgroup = ⊥` |
| `isConfined_iff_exists_isCompact` | own `[IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]` | 4.5, compact-set form | a basic neighbourhood of `⊥` is a finite intersection of generators; those of the second kind containing `⊥` have `1 ∈ U` and contain every subgroup; the union of finitely many compact `K_i ∌ 1` is the `C`. Trivial `G`: left side false, right side needs `C = ∅` nonempty, false |
| `isConfined_iff_exists_isCompact_of_noSmallSubgroups` | own instances and `hG` | 4.5, Fraczyk–Gelander's form | first power of `h_α` outside `U₀` lies in `Ū₀·Ū₀ ∖ U₀`, compact without `1`; `ℚ_p` control: conjugates `p^kℤ_p → {0}`, `C = ℤ_p` meets each off `1`, `hG` fails |

Headline theorems of the Summary: (1) independence of the ray, stated; (2) the flow factor of
`m_{μ,ν}`, not statable (no visual boundary with a topology at the pins), named in the module
docstring; (3) confinement in both forms, stated; (4) the thin Coxeter complex as a building and
the apartments of the Davis realization, not statable (no buildings at the pins), named in the
docstring. No statable headline is absent and none is forced through a stand-in. No padding: none
of the three theorems follows by one tactic or one library lemma, and each definition is used by a
theorem. No `set_option`, no `lemma`, no sorry'd data, no `#check`. No Lean was run in this pass; the
elaborated types were read and compared with the README (generality equal: locally compact
Hausdorff groups in 4.5, a CAT(0) pseudometric space in 1.1).

**The adversarial pass (values computed this round).**

| statement | instance | computed | result |
|---|---|---|---|
| 1.1 route, first step | general | `h(t) = b(c′(t)) + t ∈ [−D, D]`, convex, so nonincreasing; `b(c′(t)) ≥ b(c′(s)) − (t − s)` gives nondecreasing | constant |
| 1.1 route, last step | quadrilateral `c(0), c(t), c′(t), c′(0)` | `(t + a)² + (t + a′)² ≤ 2t² + D² + d₀²`, so `2t(a + a′) ≤ D² + d₀²`, `A + B ≤ 0` | `b′ = b − A` |
| 1.1 continuity | CN at `c_ξ(t)` on `[x₀, c_ξ(s)]`, `s → ∞` | `(t/s)(s + b)² − ts + t² + d₀² → t² + 2tb + d₀²` | bound `d₀²/(2t)` holds |
| 1.1 negative control | max norm, `(0,0)`, `(0,10)` | `min(0,10) − min(0,0) = 0`; `min(0,9) − min(0,−1) = 1` | CAT(0) needed |
| Conventions, asymptoty | Hausdorff distance `R` against pointwise bound | `|s − t| ≤ d₀ + R`, so `d(c(t), c′(t)) ≤ 2R + d₀` | the two forms agree, as the supplier's §3.2 proves |
| 1.2 | `S` compact closure, `X̄` Hausdorff; `X̄` compact, `S` unbounded | `ι(closure S)` closed in `X̄`; closure inside `ι(X)` would make `S` relatively compact | holds |
| 1.3 | `Λ = {∞}`; two points | `Hull = ∅`; the line | two points needed |
| 2.1 not metrically proper | `g·B ∩ B ≠ ∅` | `d(o, go) ≤ 2 sup_{b∈B} d(o, b)` | some `N_Γ(R, o) = ∞`, both sides `∞` |
| 2.1 finite index | `Γ = ⋃ Γ′γ_i` | `d(o, γ′γ_i o) ≥ d(o, γ′o) − d(o, γ_i o)` | bound of the item |
| 2.1 Checks | free group; `⟨z + 1⟩` | `Σ 4·3^{n−1}e^{−sn}` finite iff `s > log 3`; `Σ n^{−2s}`, `δ = 1/2`, metric doubled `1/4` | hold |
| 2.3 elementary case | `Λ_Γ = {a, b}`; `Λ_Γ = {a}`, `p ≠ a` | finite-index subgroup generated by a loxodromic, so no parabolic point; `Γ_p` fixes the line `ap` pointwise, so it is finite | at most one |
| 2.3 Checks 1, 2 | `ℤ^k`; Heisenberg lattice | `cosh d = 1 + |v|²/2`, `N ≍ e^{kR/2}`; `#{‖γ‖ ≤ e^{R/2}} ≍ e^{2R}` | `k_p = k`; `k_p = 4` |
| 2.4 Check 4 | `ℝ`, trivial group | `a e^{sy} = e^{s(y−x)} a e^{sx}` at `+∞`, `b e^{−sy} = e^{s(x−y)} b e^{−sx}` at `−∞` | holds |
| 2.4 Check 5 | `ℍ³`, `x = (i, 1)` | kernels `1/(ξ² + 1)`, `1/(ξ² + 2)`; mass `1/√2` | holds |
| 2.4 Patterson | finite `Γ`; `δ_Γ = 0`, `Γ` infinite | no `h` makes a finite sum diverge; `P(0) = ∞`, `h = 1` | existence only claimed for `Λ_Γ` infinite |
| 2.5 | isometry `φ`; flip | `β_{φη}(φc(0), o) = β_η(c(0), o) + β_η(o, φ⁻¹o)`; `β_{c⁺}(c(τ), o) = β_{c⁺}(c(0), o) − τ` | as stated, slope `−1` |
| 2.6 flow | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}` | `e^{(s₁−s₂)a}da` pushed by `τ`: `e^{(s₂−s₁)τ}` times itself | `e^{(s′−s)τ}` |
| 2.6 Check 4 | `⟨z + 1⟩`, dimension `1/2` | `γ_*((1 + ξ²)^{1/2}ν_o) = (1 + (ξ−1)²)^{1/2}·((1 + ξ²)/(1 + (ξ−1)²))^{1/2}ν_o` | invariant, so `ν_o(ℝ) = 0` |
| 3.1 `spectralNorm` | `1 + i`, `X² − 2X + 2` | `max(2^{1/2}, 2) = 2`, modulus `√2` | as stated |
| 3.1 last point of item 1 | characteristic `p` | minimal polynomial `(X − λ)^{p^k}` divides the characteristic polynomial; simple root forces `k = 0` | `λ ∈ K` |
| 3.1 converse, `|λ_v| < |λ₁|` | `w ∈ V⁺_g` | `‖gⁿw‖ ≥ |λ₁|ⁿ‖w‖/(Cn^k) ≫ |λ_v|ⁿ` | `[v + εw]` leaves |
| 3.1 converse, equal moduli | nonarchimedean; `ℝ`, `ℂ` | binomial coefficients of norm `≤ 1`, uniformly bi-Lipschitz; `P/Kv` of dimension `1` or `2`: rotation, `y ↦ ζy`, or `[[1, c], [0, 1]]` (three distinct eigenvalues are semisimple) | no attracting point |
| 3.1 Checks | `diag(p, 1)` over `ℚ_p`; trivial absolute value on `ℚ` | moduli `1 > 1/p`; `ℙ(ℚ²)` discrete, moduli `1, 1` | hold |
| 3.2 | `S = ∅`; finite; `K` compact (field `compact_fixed`) | `∅`; `{0}`; `μ` proper on discrete `Γ` | holds |
| 3.3 rank one | infinite `Γ` | `P(s) = ∞` for `s ≤ 0`, so `inf` over `ℝ` equals `inf` over `s ≥ 0` | `ψ_Γ(u) = δ_Γ‖u‖` |
| 3.3 norm independence | ratio `r ± ε` on `C` | `τ′_C` between `τ_C/(r + ε)` and `τ_C/(r − ε)` | holds |
| 4.1 | discrete subgroups of a Lie group | a limit of subgroups containing one-parameter groups contains one | open set |
| 4.2 | `xgΛg⁻¹ ↦ xgΛ` | `φ_Λ(xgΛ) = xgΛg⁻¹x⁻¹ = φ_{gΛg⁻¹}(xgΛg⁻¹)` | `ν_{gΛg⁻¹} = ν_Λ` |
| 4.2 inclusion `Sub(H) → Sub(G)` | generators | `C ∩ H` compact in closed `H`; `U ∩ H` open | continuous |
| 4.5 | trivial `G`; `ℤ` in `ax + b`; `ℚ_p` | not confined both sides; `tℤ → {1}`; control | hold |
| 5.4 | `ℤ/2`; `S₃`; `S = ∅` | two points; hexagon, 6 chambers; no chamber | rank zero excluded |
| 5.5 | Klein four on `ℝ²`, `T = ℤ × {0}` | `(−x₁ + n, x₂)` reflection in `x₁ = n/2`; `(x₁ + n, −x₂)` reflection only for `n = 0` | as stated |
| 5.5 | coweights of `A₂` | `⟨α, cα^∨⟩ = 2c`, `⟨β, cα^∨⟩ = −c`, so `c ∈ ℤ`; index `3` | not reflection-generated |
| 5.5 special point | reflection-generated, `o` special | `g·w_o⁻¹` is a translation for the lift `w_o` of the rotational part | `W_aff = T ⋊ W` |
| 6.1 retraction | two apartments `Σ′, Σ″ ∋ C, x` | `φ″ ∘ ψ` and `φ′` both fix `C`, equal by rigidity; `ψ(x) = x` | independent of the apartment |
| 6.1 last Check | finite Coxeter group, `T = 0` | discrete, reflection-generated, `T` does not span | lattice condition needed |
| 6.4 second item | residues of `Σ` in those of `Δ` | `R ∩ Σ` is a `J`-residue of `Σ`; `W_J = W_{J′}` only for `J = J′` | injective, order kept |
| 7.1 Check 2 | tree, `W_aff = {±x + 2n}` | overlaps of positive length change coordinates by `±x + c`, parity gives `c` even; a one-point overlap is at a vertex | (EB4) |
| 7.2 | `w(y″ + Δ) ⊆ y + Δ` | recession cones: `ρ(w)Δ ⊆ Δ` | `ρ(w) = 1` |
| unit §2.6 | uniqueness; `[[2, 1], [0, 1/2]]` | `Ad` of a second decomposition is that of `Ad(g)`, `exp` injective on `ℝ`-diagonalizable and nilpotent operators; `σ² + σ⁻² = 4 + 1 + 1/4` | holds |
| unit §5.8 | `uⁿ`; `gⁿ` | `(σ₁ − σ₁⁻¹)² = n²`; `b_{n+1} = 2ⁿ + b_n/2`, `b₁ = 1`, `b₂ = 5/2 = (2/3)(4 − 1/4)` | limits `0` and `diag(log 2, −log 2)` |

**Supplier citations.** CATZeroSpacesPartII, GromovHyperbolicGroups and LatticesInLieGroups were
read at the heads of the open pull requests of another author that add them;
HigherTeichmullerTheoryDictionary at its open head (earlier in the merge order); the rest on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | rays; asymptoty by Hausdorff distance, with the bounded-distance form as an API item |
| 1.1 | CATZeroSpaces §1.3 | yes | yes | Berg–Nikolaev quadrilateral inequality, pseudometric |
| 1.1 | CATZeroSpaces §2.1 | yes | yes | `d(γt, σt) ≤ (1−t)d(x, x′) + t d(y, y′)` |
| 1.1 | CATZeroSpaces §3.1 | yes | yes | `IsGeodesicallyConvexSet` |
| 1.1 | CATZeroSpacesPartII §12.1 | yes | yes | one asymptotic ray from each point, complete CAT(0) |
| 1.1 | CATZeroSpacesPartII §12.2 | yes | yes | cone topology and its basic neighbourhoods |
| 1.2 | CATZeroSpacesPartII §12.2 | yes | yes | open embedding with dense image; isometries extend |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | Gromov bordification, open embedding |
| 1.2 | GeometricTopology §7.1 | yes | yes | `UpperHalfSpace (EuclideanSpace ℝ (Fin (n−1)))` is `ℍⁿ` |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | `Hull(A)` for `A ⊆ ∂X` |
| 1.3 | CATZeroSpacesPartII §3.3 | yes | yes | `IsCATSpace.mono` |
| 1.3 | CATZeroSpacesPartII §3.5 | yes | yes | CAT(κ), κ < 0, is Gromov hyperbolic |
| 1.3 | CATZeroSpacesPartII §6.5 | yes | yes | Hadamard manifolds of curvature `≤ κ` |
| 1.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 1.3 | CATZeroSpacesPartII §12.3 | yes | yes | visual and Gromov boundaries, proper CAT(0) hyperbolic |
| 1.3 | GromovHyperbolicGroups §4.1 | yes | yes | lines joining distinct boundary points |
| 1.3 | CATZeroSpaces §2.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.3 | yes | yes | nearest point in a complete convex set |
| 1.3 | CATZeroSpaces §5.2 | yes | yes | flat strip with `D ≥ 0` |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | yes | yes | `d(p, [x, y]) ≤ (x|y)_p + 2δ` is in its route, as the README says |
| 1.3 | GeometricTopology §7.1 | yes | yes | |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `C_Γ`, "the closed hyperbolic convex hull of `Λ_Γ`" |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | limit set, invariance, cobounded case |
| 2.2 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.2 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.1 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `Core(Γ) = Γ\C_Γ` |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.3 | yes | yes | Bowditch's form |
| 2.3 | RealSemisimpleLieGroups §5.3 | yes | yes | Killing metric, curvature |
| 2.3 | RealSemisimpleLieGroups §5.5 | yes | yes | rank one and negative curvature |
| 2.3 | RealSemisimpleLieGroups §5.6 | yes | yes | properly discontinuous, finite stabilizers |
| 2.3 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.3 | GeometricTopology §7.1 | yes | yes | Checks only |
| 2.3 | RealSemisimpleLieGroups §5.7 | yes | yes | Checks only |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | yes | yes | Heisenberg translations, dilations `a` |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | compact metrisable `Y` with at least three points; used on `Λ_Γ` infinite |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | |
| 2.4 | CATZeroSpacesPartII §12.2 | yes | yes | `∂X` closed in the compact `X̄` |
| 2.4 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.4 | GromovHyperbolicGroups §4.2 | yes | yes | `∂X` compact metrizable |
| 2.4 | GeometricTopology §7.1 | yes | yes | the ball model with `4|dx|²/(1 − |x|²)²` |
| 2.5 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | ends of a line are distinct |
| 2.5 | GromovHyperbolicGroups §4.1 | yes | yes | |
| 2.5 | CATZeroSpaces §5.2 | yes | yes | |
| 2.5 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes | yes | geodesic flow `φ^t` |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.6 | HyperbolicDynamicsAndThermodynamicFormalism §10.4 | yes | yes | unique measure of maximal entropy of a basic set |
| 3.1 | RealSemisimpleLieGroups Layer 2 (the added §2.6) | in the package | yes | the layer on main ends with §2.5; the unit takes 2.6 |
| 3.1 | HigherTeichmullerTheoryDictionary §3.1 | yes | yes | `P_Θ = Q_{Π∖Θ}`, `F_Θ = G/P_Θ` |
| 3.1 | RealSemisimpleLieGroups §4.4 | yes | yes | `G/Q` compact |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | yes | yes | attracting by the derivative; its own remark that pointwise convergence does not suffice agrees with the unipotent Check |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ(g) = d_𝔞(o, g·o)`, `μ(g⁻¹) = ι(μ(g))` |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, `|d_𝔞(x, y)|_o = d(x, y)` |
| 3.2 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 3.2 | RealSemisimpleLieGroups Layer 2 (the added §2.6) | in the package | yes | |
| 3.2 | RealSemisimpleLieGroups Layer 5 (the added §5.8) | in the package | yes | the layer on main ends with §5.7; N01, C01 |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.5 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 4.1 | LatticesInLieGroups §2.2 | yes | yes | its Lean statements of compactness and the Hausdorff property ask for locally compact Hausdorff `G` only, although its Conventions make `G` second countable in that layer |
| 4.2 | LatticesInLieGroups §1.1 | yes | yes | proportional measures, full support |
| 4.2 | LatticesInLieGroups §2.2 | yes | yes | continuity of conjugation |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | second countable `G`, as 4.2 says |
| 4.3 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.4 | LatticesInLieGroups §2.2 | yes | yes | metrizable for second countable `G` |
| 4.5 | LatticesInLieGroups §2.1 | yes | yes | `{F | (F ∩ K).Nonempty}` closed |
| 4.5 | LatticesInLieGroups §2.2 | yes | yes | |
| 5.2 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | `IsThick`, in the layer's opening; the layer's own sections 8.1–8.4 do not define it |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | yes | yes | vertices of the reduced building of `GL(V)` are homothety classes of lattices |
| 5.5 | ReflectionInvariantTheory §3.1 | yes | yes | simply transitive on chambers |
| 5.5 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | walls, alcoves and special points of the apartment |
| 6.1 | ArithmeticKTheory §3.2 | yes | yes | `titsBuilding`, the nerve of nonzero proper subspaces |
| 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | Check only |
| 7.1 | CATZeroSpacesPartII §1.1 | yes | yes | `comparisonAngle 0` |
| 7.1 | CATZeroSpacesPartII §2.1 | yes | yes | Alexandrov angle |
| 7.1 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | cited item only |
| 7.1 | ReductiveGroupsPartII §RG2.2.1 | yes | yes | cited item only; the section has the complete CAT(0) metric, Euclidean on apartments, for a discrete valuation; the directions of (EB1) and (EB2) are not there, and no target depends on the item |
| 7.2 | ReflectionInvariantTheory §3.1 | yes | yes | |
| added §2.6 | LieGroups Layer 9 | yes | yes | on main under RepresentationTheory; the restricted roots and `N_K(𝔞)`; the unit's other needs, §§2.2–2.4, are the supplier's own and state what is used (`existsUnique_ad_mem_closedChamber` is in §2.4) |
| added §5.8 | LieGroups Layer 9 | yes | yes | the `CartanInvolution` datum, with compact fixed group; `X_{𝔤₀}` and the isometry `G/K ≅ X_{𝔤₀}` are in the supplier's §§5.2–5.3 |

The Scope's citations that are on no needs line were opened too and state what the Scope says:
GeometricallyFiniteKleinianGroups §§3.2, 11.1, 11.2, ScalarCurvatureAndHyperbolicVolume §0.5,
CATZeroCubeComplexes §10.5 and RightAngledArtinGroupsAndSpecialCubeComplexes §0.8 (cubes `wW_T` for
cliques `T`), RandomClosedSetsAndBooleanModels §1.1, AdelicAlgebraicGroups §3.4 (its items on
`S`-arithmetic subgroups as lattices and arithmetic lattices in a real Lie group),
PolyhedralAndCubicalComplexesDictionary §3.1, KleinianGroups.

**Supplier additions.** Both units end their layers on main (after `### 2.5` and `### 5.7`), take
the next free ids, which the supplier's README mentions nowhere, follow its form (statement,
Checks, `*Needs:*`), state no gap and carry no record line. Their source locators, Quint §II.2.4
and §II.2.5, are given by 3.1 and 3.2 of this README. No roadmap on main or open, and neither
library, states a Jordan projection (search by object). The layer names of the record file are the
supplier's headings.

**Pins.** `TauCeti.busemann`, `tendsto_busemannApprox`, `lipschitzWith_busemann`
(`Topology/MetricSpace/Busemann.lean`); `IsCATZeroSpace`, `IsGeodesicSegment.dist_sq_le`
(`Topology/MetricSpace/CATZero.lean`); `UpperHalfPlane.idealBoundary` (closure in `OnePoint ℂ`) and
`idealConvexHull` (intersection of the closed half-planes whose ideal boundaries contain the set, as
1.3 says); `UpperHalfSpace`; `Subgroup.IsLattice`; `PreAbstractSimplicialComplex.IsPure K n` (every
face lies in a face with `n + 1` vertices), `SimplicialMap`, `orderComplex`, `Realization`,
`barycentricSubdivision`; `CoxeterSystem.parabolic`; `TauCeti.TitsSystem`;
`RootPairing.extendedAffineWeylGroup` (`P^∨ ⋊ W`), `RootPairing.Base.affineWeylCoxeterSystem` (on
the reflections in the walls of the fundamental alcove). Mathlib: `ClosedSubgroup`, `spectralNorm`,
`RealRMK.rieszMeasure`, `UpperHalfPlane.cosh_dist`, `Module.End.exists_isNilpotent_isSemisimple`
(perfect field), `LieDerivation.IsKilling.exists_eq_ad`, `Topology.IsOpenEmbedding`,
`AbstractSimplicialComplex` (C03).

**Sources read at their locators and found to support the claim.** Qui02 §II.1.1 (proximal, the
eigenvalue in `K`, the attracting point), §II.2.4, §II.2.5, §II.2.6 (`θ`-proximal and the attracting
point of the flag variety), §II.2.7 with Théorème II.2.6 (convex, nonempty interior over `ℝ`),
Théorème IV.2.2; KL97 §4.1.1 (pp. 149–150: affine Weyl group, polyhedron, walls, Weyl cones, sectors
and chambers, the trichotomy for `T`) and §4.1.2 (pp. 150–151: `D`, EB1–EB4, thickness); Kha26 §2.3
with (2.2), §3 (`k_max = k_min = δ` without parabolic points), §3.1 (rank); Bis25 p. 6, p. 24,
Definitions 18–19 on p. 28; GGKW17 §2.2, p. 14, and Fact 2.18, p. 17; Tso26 §2, p. 3; OP25 Main
Corollary, p. 2, and §4 with Dav08 Proposition 7.3.4.

**Ownership.** Searched by object on main and at the open heads: Jordan projection, confined
subgroups, invariant random subgroups, growth indicator, Busemann cocycle, chamber complexes and
buildings have no other owner; the instances (Bruhat–Tits building, flag complex, Nielsen core,
Kleinian convex core and conformal densities, the cubical Davis complex) are cited as such. No fully
qualified name of the Lean file is declared by another roadmap.

**Policy.** The pull request changes only the package folder with its reports; no pull-request
number, process word or machine path in the README, the Lean file or the units; every target has a
locator.

**Dependency check.**

    depcheck: 113 roadmaps, 513 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Section check** (pull-request numbers left out of the quoted line).

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (at 46f2fb3); GromovHyperbolicGroups (at b78d487); LatticesInLieGroups (at 6d68aca)
    sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text: 28 sections compared, with the "Builds on" paragraph and the rules (board issue 41465); departures: none. Each filed definition is a numbered section or the citation of its owner (asymptotic rays: CoarseGeometryOfGroupsDictionary §3.2 and CATZeroSpacesPartII §12.1; CAT(κ): CATZeroSpacesPartII §3.1), with its filed Checks. The rows `corrected:` of the package's report (proximal elements; rank of a parabolic point; Bowen–Margulis–Sullivan measure; building; Davis realization; Euclidean Coxeter complex) agree with the findings they name. The filed citation of AdelicAlgebraicGroups §3.4 is carried in the Scope for what that section states.

## Not verifiable

- AB08 and BH99: uncertified, cited by chapter, not opened.
- Rob03: the extraction is garbled by its fonts beyond §1A; §1B (pp. 9–10, Théorème 1.1) and §1C
  (pp. 11–13), with the remark that Roblin exchanges the two ends, were not read.
- Dav08: the items were not opened again this round; round 1 confirmed them by number.
- Sul79, LWW26, EK24, FG23, Gel18, GL23, AGV14: not opened again this round; round 1 read them.
- Sta24, JW24, LR24 appear only in the table of consumers; their locators were not opened.
- GeometricallyFiniteKleinianGroups §11.2 writes the density as `exp(−s β_ξ(x, y))` and does not
  say which sign its Busemann function has; with the sign of this README the two agree.
- No Lean was elaborated (the pass is read-only).

## Source issues

- **Error** in Kha26 at §2.3, the sentence after (2.2), printed p. 8: the source says the measure built from conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be multiplied by `e^{(s₂ − s₁)t}`, invariant only for `s₁ = s₂` or the zero measure; affects nothing.
- **Error** in Qui02 at §II.2.4, last paragraph, p. 15 of the author's copy: the source says the Jordan projection is real analytic over `ℝ` or `ℂ`; it should be continuous only: on `SL₂(ℝ)` it vanishes on the open set of elliptic elements and not on hyperbolic ones; affects nothing.
- **Error** in Qui02 at §II.2.5, the paragraph of the spectral radius formula, p. 15 of the author's copy: the source says the Cartan projection is real analytic over `ℝ` or `ℂ`; it should be continuous: on `SL₂(ℝ)` it is `arcosh(tr(gᵀg)/2)/2`, not differentiable along `SO(2)`; affects nothing.

## For the human reviewers

- Licence: Dav08, Qui02 and Bis25 were read from their authors' pages (`sources.toml`, class author-page); the README cites the published numbering.
- The package adds §2.6 and §5.8 to RealSemisimpleLieGroups; the id 5.8 is also added there by HyperkahlerAndQuaternionKahlerGeometryDictionary, earlier in the merge order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b38f2444188c1ed75a028350e2c36e2e640e12d5", "job": "RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
