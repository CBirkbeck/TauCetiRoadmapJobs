<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8043589012 -->
Red team round 1 pass a (claude) of e4fe24f

Verdict: needs_changes

**Source independence:** 14 passages compared with 10 sources, none shared beyond formulas and the hypothesis lists of definitions; largest share GS26, 39 of 191 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2 against §§1.1–1.10): independent, the half-twists, algebroids and quantized contact transformations stand before the modules here and after them there, and §§1.4–1.5 come from PS04 and KS12.

**Research link:** Layer 1 is the vocabulary of Gunningham–Safronov (2026) and Kashiwara's algebroid (Polesello–Schapira 2004); Layer 2 of Kusakabe (2024) and Bera–Verma (2024); Layer 3 of Kim (2025) and Savale–Xiao (2025); Layer 4 of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Fernández de Bobadilla–Pełka (2024). Rests on the README's Downstream consumers and the texts opened.

**Scope:** mainstream mathematics — several complex variables; headline targets in Polesello–Schapira (IMRN 2004), Kashiwara–Schapira (Astérisque 345, 2012), Seade (Bull. AMS 56, 2019), Popescu-Pampu (Winter Braids Lect. Notes 3, 2016), Demailly and Choi–Jung (arXiv texts recalling Kobayashi and Shilov). Venues read from the texts' headers and the README's references, not from publishers' pages.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of §4.3 for the independence of the diffeomorphism type of the Milnor fibre uses a Thom stratification, stratified isotopy and real curve selection, which nothing in the roadmap, its suppliers or the pins provides

   An implementer of the first target of §4.3 is handed a route whose inputs are owned by nobody. The
   route (README lines 1164–1188) uses: (a) the existence, for a holomorphic function germ, of a Thom
   stratification in which the zero fibre is a union of strata (Hironaka); (b) the passage from
   "every level set of `ρ_t` is transverse to the strata, hence to the nearby fibres" to "the fibres
   form a trivial family" and "the larger fibre is the smaller one with a collar", which is Thom's
   first isotopy lemma for a Whitney stratified set; (c) the curve selection lemma for real
   semianalytic sets. The text itself closes with "the two classical inputs of this route … are taken
   from the sources at the places just given" (lines 1186–1188): a citation of a survey is not a
   supplier. The *Needs:* line of §4.3 (lines 1204–1206) lists only DonaldsonThomasTheoryDictionary
   §0.3, AlgebraicTopology §7.1, two Tau Ceti declarations and Mathlib `AnalyticAt`. I searched the
   roadmaps on main for the three objects: no README states a Thom (`a_f`) stratification;
   ComplexComparisonPartII §C-1.5 is the holomorphic curve selection, which the route rightly says it
   does not use; RealAnalyticGeometry (R1, semianalytic sets) has no curve selection lemma. Input (b)
   does have an owner: AlgebraicTopologyPartII §16.1a (Whitney's condition (b)) and §16.1e (Thom's
   first isotopy lemma, in the embedded form for a closed Whitney stratified subset on which a smooth
   map is proper and a submersion on every stratum), on main and earlier in the merge order.

   Smallest repair, checked against the instance that fails (the route as written): add to the
   *Needs:* line of §4.3 and to the Layer 4 Dependencies paragraph `AlgebraicTopologyPartII §§16.1a
   and 16.1e`; and make the two inputs that have no owner targets of this roadmap, as two further
   bullets of §4.3 (or a section of their own), each with its statement and locator: "for `f`
   holomorphic near `x` there is a Whitney stratification of a neighbourhood of `x`, with `f⁻¹(f(x))`
   a union of strata, satisfying Thom's condition for `f`" (Hironaka; Sea19 §4, the proof of Theorem
   4.2), and "if `x` lies in the closure of a real semianalytic set `A`, there is a real analytic arc
   `p : [0, δ) → ℝᴺ` with `p(0) = x` and `p(s) ∈ A` for `s > 0`" (Milnor; Sea19 §4). The last
   sentence of the route then says that they are those targets. The conic structure of §4.2 and the
   fibration theorems of §4.4 carry no route, so nothing is asked of them here; a repair that gives
   them one would need the same citations.

**Summary.** One finding (P2): the proof route of §4.3 rests on three inputs that no target, supplier
section or pinned declaration provides. Three small corrections and one format note, none blocking.
Every Check and worked example was recomputed and agrees with its section; the twelve Lean
declarations are true as typed on the degenerate cases tried; all supplier sections cited exist and
state what is used; the dependency and section checks are clean.

## C01 — The module docstring of `Suggested.lean` says the pins have no holomorphic cotangent bundle; the pinned Tau Ceti has one

In the paragraph on Layer 1 of the "Not statable at the pins" list (`Suggested.lean` lines 47–50)
the first missing carrier named is the holomorphic cotangent bundle. The pinned Tau Ceti defines
`TauCeti.CotangentBundle (I : ModelWithCorners 𝕜 E H) M` over an arbitrary nontrivially normed
field, in `TauCeti/Geometry/Manifold/VectorBundle/Cotangent/Basic.lean`, as the total space of the
bundle of continuous linear functionals on the tangent spaces, a manifold modelled on
`I.prod 𝓘(𝕜, E →L[𝕜] 𝕜)`; with `I = 𝓘(ℂ, E)` this is `T*X`. The conclusion stands: the
projectivization, a complex contact structure (Tau Ceti's `IsContactDistribution` is real), the
sheaves of microdifferential operators and linear stacks are absent, so no Layer 1 headline is
statable. Drop "no holomorphic cotangent bundle" from the list (or say that the bundle exists and
its projectivization does not).

## C02 — The filed boundary with SingularHermitianMetricsAndL2Methods is not in the list of what is left to other roadmaps

The filed text (board issue 41464, the scope paragraph) leaves Bergman kernels to
SingularHermitianMetricsAndL2Methods. The list "What it leaves to other roadmaps" (README lines
1359–1388) carries every other boundary of that paragraph and not this one; a reader of §§3.5–3.7
who looks for Bergman kernels is told nothing. That roadmap is on main
(`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods`).
Add the line, with the section that states the Bergman kernel there.

## C03 — The Dependencies paragraph of Layer 3 names Mathlib's unit disc for §3.1, which uses `MDifferentiableOn` and `TopologicalSpace.Opens`

Line 1075 says §3.1 uses "Mathlib's unit disc"; the *Needs:* line of §3.1 (lines 859–861) and the
Lean file use discs as maps `ℂ → M` holomorphic on `ball 0 1` and the polydisc as an open subset;
`Complex.UnitDisc` is the *Needs:* of §3.2 (line 895), which the paragraph omits. Move the phrase
to the sentence on §§3.2–3.3.

## N01 — Four *Needs:* lines name the three added supplier sections by layer and description while the rest of the README cites their ids

§§2.1, 2.2, 2.6 (lines 622, 650, 743) and §4.6 (lines 1308–1310) write "ComplexComparisonPartII
Layer C-1 (its section on …)", "Layer C0 (…)", "Layer C1 (…)"; the layer text, the Dependencies
paragraphs and the supplier contracts cite `§C-1.6`, `§C0.8` and `§C1.10`. At the port, when the
units are in the supplier, write the ids on these four lines as well.

## The pass: Suggested.lean declarations

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `HolomorphicDiscChain` | explicit `E`, `M`, charted space; `k + 1` discs | `k = 0`: one disc, `start` and `finish` only, `link` over `Fin 0` empty; no chain with zero discs exists | intended object; the zero-disc variant is excluded by `Fin (k + 1)` |
| `kobayashiPseudodist` | same; value in `ℝ≥0∞` | no chain: `⨅` over the empty type `= ⊤`; `p = q`: constant disc, `a = b = 0`, `ofReal (artanh 0) = 0`; sum of `artanh` of values in `[0, 1)` is `≥ 0`, so `ofReal` loses nothing | matches §3.1 |
| `isGreatest_kobayashiPseudodist` | no `IsManifold` needed | membership: one-disc chain gives `d ≤ ofReal ρ(a, b)`; symmetry by reversing a chain (`hyperbolicDist_comm`); triangle by concatenation (`k₁ + k₂ + 2` discs); upper bound: `δ(p, q) ≤ Σ δ(fᵢ aᵢ, fᵢ bᵢ) ≤ Σ ofReal ρ = ofReal Σ ρ`; two-point discrete `M`: `d = ⊤` off the diagonal, and `δ = ⊤` off the diagonal is admissible, so `⊤` is needed | true |
| `kobayashiPseudodist_map_le` | `F` `MDifferentiable` on all of `M` | `F = id`: equality; `F(z) = z²` on `Δ`: `ρ(0, 1/4) = ½ log(5/3) ≈ 0.255 ≤ ½ log 3 ≈ 0.549`; `F` constant: `0 ≤ d` | true |
| `kobayashiPseudodist_polydisc` | `n : ℕ`, sup-norm ball of `Fin n → ℂ` as `Opens` | `n = 0`: one point, both sides `0` (`⨆` over `Fin 0` is `⊥`); `n = 1`: `d_Δ = ρ`; `n = 2`, `z = 0`, `w = (1/2, 1/3)`: single disc `ζ ↦ (ζ, 2ζ/3)` gives `ρ(0, 1/2) = ½ log 3`, projections give the same lower bound | true |
| `IsClosedBoundary`, `shilovBoundary` | any set `A ⊆ C(K, ℂ)` | `K = ∅`, `A ∋ 1`: no `S` is a boundary, `⋂₀ ∅ = univ = ∅`; `K = {x, y}`, constants: `{x}`, `{y}` boundaries, intersection `∅` not one | real bodies; the two negative controls are README Checks |
| `isClosedBoundary_shilovBoundary` | `CompactSpace`, `T2Space`, `Nonempty` in the signature; `Subalgebra` contains the constants | disc algebra: `T`; without `Nonempty`, false (row above); without `SeparatesPoints`, false (row above); non-closed `A`: boundaries of `A` and of its closure agree since `sup_S` is continuous for the sup norm | true |
| `boundedDomainAlgebra` | `D` any set | `D` open: the functions continuous on `D̄`, holomorphic on `D`; fields `mul_mem'`, `add_mem'`, `algebraMap_mem'` proved | real body, no lost binder |
| `shilovBoundary_boundedDomainAlgebra_subset_frontier` | `1 ≤ n`, `IsOpen`, `IsConnected` (so nonempty), bounded | `n = 0`: `D = {0}`, frontier `∅`, Shilov boundary `{0}`: false, hypothesis needed; `Δ`: `T ⊆ T`; `f` with interior maximum is constant, and the frontier is nonempty because `ℂⁿ` is connected and `D` is a proper nonempty open subset | true |
| `conicStructure` | `g i` analytic at `0` only; `ε ≤ ε₀` | `k = 0`: `V` the whole ball, cone the whole ball, `Φ = id`; `N = 0`: ball `{0}`, sphere empty, cone `{0}` by the first disjunct; `V = {0}` in `ℂ`: same; node `xy = 0`: union of two discs, radial already | true (Sea19 Theorem 3.2 (2)); the disjunct `x = 0` is needed |
| `milnorFibre_finiteCWType` | `ε < ε₀`, then `δ₀(ε)`, then `δ ≠ 0` | `f` constant: fibre empty, and the empty set is a finite CW complex with no cell, so `FiniteCWType` holds; `f = z₀ + c`: an open ball; `f = zᵏ` on `ℂ`: `k` points; order of quantifiers `ε` before `δ₀` as in §4.3 | true (Sea19 §6) |

The elaborated signatures supplied with this pass were compared with the README statements one by
one; none lost a hypothesis.

## The pass: README targets, Checks and conventions

| statement | values computed | result |
|---|---|---|
| Conv. 3, Poisson bracket | `{ξ, x} = ∂_ξξ·∂_x x = 1`; `H_{xξ} = x∂_x − ξ∂_ξ` | agrees with §1.9 |
| Conv. 5, symbol product | `ξ ∘ x = xξ + 1` | ✓ |
| Conv. 7 | `artanh(1/2) = ½ log 3`; pinned `hyperbolicDist = artanh ‖(z − w)/(1 − w̄z)‖` | ✓ |
| §1.1 adjoint | `(x∂_x)* = −∂_x x = −x∂_x − 1`; `[∂_x, x²] = 2x = {ξ, x²}` | ✓ |
| §1.2 | `(dy − p dx) ∧ dx ∧ dp = dy ∧ dx ∧ dp`; line of `dt − p dx` is `(ξ, τ) = (−p, 1)`, and GS26 Example 1.3 gives `ξ/τ′ = pτ/(−τ) = −p` | ✓, consistent with §1.10 |
| §1.4 growth | `(j!)² R^{−j} ≤ C^{j+1} j!` fails; `r^{−j}/j! ≤ C^{j+1} j!` with `C = max(1, 1/r)` | ✓ |
| Conv. 11, lattice argument | `{v : s^b v ∈ R} = s^{−b}R ∩ Ê(0)^r`, a left `Ê(0)`-module because `s^b Ê(0) s^{−b} = Ê(0)` | ✓ |
| §1.7 | `x∂_x u = ∂_x x u − u = −u` in `E/E·x`; `𝒪` microlocalizes to `0`; `Ch` of dimension `≤ n` iff off-zero part empty or pure `n` | ✓ |
| §1.8 | weight of `dξ₁∧⋯∧dξ_n ⊗ (dx)⁻¹` is `n` | ✓ |
| §1.9 orders | `θ′ = −x∂_x − ½`: subprincipal `−½ + ½ = 0`, field `ξ∂_ξ`; `θ′u = u/2`; `x∂_x²u = −2∂_x u`, `θ′∂_x u = (3/2)∂_x u`; transport of `x∂_x + 1`: `−ξ∂_ξ + ½` kills `(dξ)^{1/2}` | ✓ |
| §1.10 | `f u^a τ^j ↦ f ℏ^{|a|−j}∂^a`, so `k = |a| − j ≥ −m`, `|a| ≤ k + m`; `ℏ^k∂^{2k}` has symbol `u^{2k}τ^k`; `(∂_t⁻¹)* = −∂_t⁻¹` | ✓ |
| §2.1 | flow of `z²∂_z`: `z/(1 − tz)`; `∂_z` on the half-plane real complete, `z − is` leaves | ✓ |
| §2.2, §2.4 | complete fields on `ℂ` affine; bounded domain: orbits bounded entire, constant | ✓ |
| §2.5 | `sup_{|z| ≤ 1/2} |z − c| ≥ 1/2`; `m = 0` trivial; dimension `0` uses `K` connected and nonempty | ✓ |
| §2.6 third Check | `Ω` a point, retraction onto a convex neighbourhood is the identity near `K` | ✓ |
| §2.7 | `f₁ = z − 1`: basin `{1} = f₁⁻¹{0}`; `F_n = z/(n+1)!`, `G_n = 2z/(n+2)!`, `G_n ∘ f₁ = F_{n+1}` | ✓ |
| §2.8 | `f_{n+1}(B(0, r)) ⊆ B(0, Br)`, so the preimages increase; `∏ j/(j+1) = 1/(N+1)` | ✓ |
| §3.2–3.4 | `h = (id + ds∘s)/2` gives `h∘s = ds∘h`; `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹` recomputed; sector of angle `< π` | ✓ |
| §3.5 | `|(1 + ā z)/2| = 1` only at `z = a` for `|a| = 1`; scaled factor `(1 + 4ā₂z₂)/2` with `|a₂| = 1/2` | ✓ |
| §3.6 sign | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ([L, L̄]) = 2·½ = 1 = ∂²ρ/∂z₁∂z̄₁`; in general `∂∂̄ρ(U, V̄) = −∂̄ρ([U, V̄]) = +∂ρ([U, V̄])` | `+`, as the README says |
| §3.7 | `Lρ = 0`; `[L, L̄] = 2k²|z₁|^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`; `k = 2`: `[L, L̄] = −8i|z₁|²T`, `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`, `[x₁T, L + L̄] = −T` | ✓ |
| §4.2 | `(t³)² + (−t²)³ = 0`, `r⁶ + r⁴ = ε²`; `z·z = |a|² − |b|² + 2i a·b` | ✓ |
| §4.3–4.5 | `χ = 1, k, 1 + (−1)ⁿ`; `|x|² + |y|² = (|u|² + |v|²)/2`, annulus; `x = Φ(x)²` two-to-one | ✓ |
| §4.6 | degree of the conormal powers `3k > 0`, `H¹ = 0`; `R¹b_*𝒪 = 0` for a point blow-up | ✓ |
| additions | `[z∂, z²∂] = z²∂`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)`; `y = vx` gives `v² = x`; `h¹(P¹, O(−2)) = 1`; `z` invertible on the stalk of `j_*O` | ✓ |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 3, 9; §1.1; §1.2; §2.3 | ComplexManifolds §§7.1, 7.3, 7.5, Milestones 2 and 7 | yes | yes | |
| §2.1 | ComplexManifolds §1.1 | yes | yes (realified model) | |
| §1.1 | ComplexKahlerGeometry §4.1 | yes | yes | |
| §1.2, §4.5, additions C-1.6, C0.8 | ComplexKahlerGeometry §1.2 | yes | yes (implicit maps, submanifolds) | |
| §3.6 | ComplexKahlerGeometry §1.3 | yes | yes (eigenbundles) | |
| §§4.1, 4.2, 4.5, 4.6 | ComplexKahlerGeometry §3.4 | yes | yes | |
| §§4.2, 4.6; Conv. 2 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| §§1.1, 1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | |
| §1.1 | ComplexComparisonPartII §C5.1 | yes | yes (`DifferentialOperatorAnalytification`) | |
| §§1.7, 4.6 | ComplexComparisonPartII §C0.1 | yes | yes | |
| §4.6 | ComplexComparisonPartII §§C0.5, C1.9 | yes | yes (`HigherImageComparison`, `properSchemeGagaPushforward`) | |
| §4.6 | ComplexComparisonPartII §C0.6 | yes | yes: `analyticSetGeometry` has global components and finite normalization | the section's title is "Fibre-dimension loci" |
| §§2.1, 2.2, 2.6 | ComplexComparisonPartII §C-1.6 | the unit this package adds; `C-1.6` is the next free id after `C-1.5` | yes | N01 |
| §4.6 | ComplexComparisonPartII §C0.8 | added unit; next free id after `C0.7` | yes | N01 |
| §4.6 | ComplexComparisonPartII §C1.10 | added unit; next free id after `C1.9` | yes | N01 |
| addition C0.8 | ComplexComparisonPartII §§C-1.2, C0.2, C0.6 | yes | yes | |
| addition C1.10 | ComplexComparisonPartII §§C1.5, C1.6; SchemeAndStackFoundations §2.1 | yes | yes (`cartanTheoremB`, `cartanSerreFiniteness`, `schwartzFiniteness`, `Sheaf.higherDirectImage`) | |
| §§1.1, 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes | yes; §9.4 defines holonomic by `dim Ch(M) ≤ n` | |
| §§1.2, 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes (dimension `2n − 1`, symplectization `(TV/H)^∨ ∖ 0`) | |
| §1.2; Conv. 4 | SchemeAndStackFoundations §5.4 | yes | yes (`relativeProj (Sym E^∨)`) | |
| §§2.5, 2.6 | RealAnalyticGeometry §3.1 | yes | yes | |
| §§3.2, 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes (Cartan uniqueness, `Aut(B)`) | |
| §4.2 | ContactGeometry §1.2 | yes | yes | |
| §§4.1, 4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes, at the head of the open pull request that adds it | yes (Milnor fibre, homotopy type; local constancy) | earlier in the merge order |
| §4.3 | AlgebraicTopology §7.1 | yes | yes (`TauCeti.eulerChar`) | |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes: rational singularities are defined inside §7.4 | the title is about discrepancies |
| §4.6, addition C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes (generically reduced noetherian quasi-excellent `ℚ`-schemes) | |
| Conv. 7 | Completed/ConformalMapping §2.1 | yes | yes (factor `2`) | |

Scope-list pointers also opened and found: MixedHodgeModulesAndIrregularHodgeTheory §4.2,
EuclideanJordanAlgebras Layer 3, ShimuraVarieties §P.2, SteinFunctionAlgebras §0.2, Hyperfunctions
Layer 3a, RealSemisimpleLieGroups Layer 5, LefschetzPencilsAndVanishingCycles §0.5,
AlgebraicTopologyPartII §§4.1–4.2, ContactGeometry §§4.1 and 5.3, CotangentLagrangian §1.2,
BallQuotientsAndComplexHyperbolicLattices §1.3.

Dependency check:

    depcheck: 115 roadmaps, 524 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Headline theorems and padding

Headlines of the Summary: Kashiwara's theorem and the symbol calculus of `Ê_X` (not statable; named
in the module docstring); the Kobayashi pseudodistance (three theorems stated); Shilov's theorem
and `∂A(D) ⊆ ∂D` (stated); the conic structure (stated); finite CW type of the Milnor fibre
(stated); independence of the diffeomorphism type, the fibration theorems, the geometric genus (not
statable; named with the missing carriers). No statable headline is absent and none goes through a
stand-in. No declaration follows by one tactic or one library lemma; the five definitions are each
used by a stated theorem.

## Ownership

Searched by object on main and at the open heads: Kobayashi pseudodistance, Shilov boundary of a
function algebra, Oka manifolds, density property, microdifferential operators, algebroids in the
sense of Kashiwara–Schapira, bounded symmetric domains (as a definition), Kohn type, Milnor
fibration, link of a singularity, geometric genus of a surface singularity, Grauert's direct image
theorem for complex spaces, resolution of analytic germs, holomorphic vector fields as a Lie
algebra with topology. None has another owner. BanachAlgebras, which the filed text names for the
Shilov boundary, does not mention it, so §3.5 is the owner. No other open pull request or board
package adds `C-1.6`, `C0.8` or `C1.10` to ComplexComparisonPartII.

## Verified sound

- 12 declarations read (5 definitions, 7 theorems), each with degenerate instances above; 29 filed
  definitions and the 31 numbered sections of the README read, every line, with the three added
  units.
- 135 Checks read (123 in the README, 12 in the added units); every one with a computable value
  was recomputed (the table above gives the values) and the others were argued through; none false,
  none vacuous, none a restatement of its definition.
- 27 cross-roadmap citations of *Needs:* lines opened (table above), 11 scope pointers opened;
  22 library names checked at the pins (all exist; `lieExp` and Tau Ceti's `IsCoherent` class by their
  files, the others by namespace too: `TauCeti.hyperbolicDist`,
  `TauCeti.hyperbolicDist_map_le`, `TauCeti.FiniteCWType`, `TauCeti.eulerChar`,
  `TauCeti.holomorphicStructureSheaf`, `TauCeti.ComplexAnalyticSpace.ofManifold`,
  `TauCeti.IsCompleteVectorField`, `lieExp`, `TauCeti.IsPolynomiallyConvex`, `TauCeti.leviForm`,
  `TauCeti.manifoldLeviForm`, `TauCeti.IsCoherentRing`, `Manifold.IsSubmersion`,
  `CategoryTheory.Pseudofunctor.IsStack`, `SheafOfModules.IsFiniteType`,
  `SheafOfModules.IsFinitePresentation`, `Subalgebra.SeparatesPoints`,
  `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`,
  `IsMIntegralCurve`, `VectorField.mlieBracket`, `ContinuousMap.compactOpen`).
- 66 source locators looked up in 20 texts: 39 read in full at the locator and found to hold what is
  claimed (those of Sea19, Dem20, Kus24 and PP16, eleven of GS26, PS04 (5.3) and Lemmas 5.3 and 8.5,
  CJ21, FdBP24, SX25, BV24), the other 27 found at the cited number with the right subject. They are: Sea19 Theorems 3.1, 3.2,
  4.1, 4.2, Example 6.1 and the paragraph after it; Dem20 (1.1′), (1.1′′), Definition 1.3, (1.4);
  Kus24 Definitions 1.1, 2.1, 2.2 and the paragraph after, 3.1; GS26 Example 1.3, Remark 3.1,
  Definitions 3.2, 3.3, 3.6, 3.8, 3.9, 3.12, 3.13, Remarks 3.4, 3.7, §§3.2–3.4, 4.1; PS04 (5.3),
  Definition 5.2, Lemma 5.3 (iii), Theorem 6.1, Definition 8.1, (8.3), Lemma 8.5, Theorem 9.1; KS12
  Example 2.1.2, Proposition 2.1.3, Remark 1.6.9; DS07 Definitions 4.1, 4.3, 5.1, Remark 4.2,
  (4.5); PP16 Definitions 2.32, 2.41, 3.31, Theorem 2.40 and the sentence after Definition 2.41,
  Proposition 3.12; CJ21 §2; SX25 (2.1), (2.2); BV24 (1.1); FL11 Definitions 3.4, 5.1, 6.3; FK22
  Definition 1.2; MilSVI Theorem 1.25; Kim25 Lemma 2.2; FKW24 Corollary 3.3.19; FdBP24 Question
  1.2; KV14 §2, Lemma 4.3; SY25 Theorem 0.1; CNPP06 Definition 1.1.
- The three added units: each belongs to its layer, takes the next free id, changes no line of the
  supplier, carries a needs line and no record line, and cites sources only by locators the two
  READMEs give; no other roadmap, Mathlib or Tau Ceti states any of the three.
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, machine path or
  extraction line number in the README, the Lean file, the manifest or the units.
- Filed text: 29 sections compared (the 29 filed definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The rows `corrected: F03` (the needs of the de Rham microlocalization) and `corrected: C07` (the third Check of Kohn finite type) of the earlier repair were checked against those findings and hold: the canonical V-filtration of §1.8 is the microlocal one of GS26 §3.2, not the filtration of MixedHodgeModulesAndIrregularHodgeTheory §4.2, and `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` refutes "all brackets vanish". C02 is the one filed boundary note not carried.

Source independence: 14 passages compared with 10 sources, none shared beyond formulas and the hypothesis lists of definitions; largest share GS26, 39 of 191 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2 against §§1.1–1.10): independent, the half-twists, algebroids and quantized contact transformations stand before the modules here and after them there, and §§1.4–1.5 come from PS04 and KS12.

Research link: Layer 1 is the vocabulary of Gunningham–Safronov (2026) and Kashiwara's algebroid (Polesello–Schapira 2004); Layer 2 of Kusakabe (2024) and Bera–Verma (2024); Layer 3 of Kim (2025) and Savale–Xiao (2025); Layer 4 of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Fernández de Bobadilla–Pełka (2024). Rests on the README's Downstream consumers and the texts opened.

Scope: mainstream mathematics — several complex variables; headline targets in Polesello–Schapira (IMRN 2004), Kashiwara–Schapira (Astérisque 345, 2012), Seade (Bull. AMS 56, 2019), Popescu-Pampu (Winter Braids Lect. Notes 3, 2016), Demailly and Choi–Jung (arXiv texts recalling Kobayashi and Shilov). Venues read from the texts' headers and the README's references, not from publishers' pages.

## Not verifiable

- SKK73, GR84 and BG77 are cited by locator only; their texts were not read, so the route of §1.4
  (preparation and division theorems for microdifferential operators) and the agreement of Kohn's
  type with Bloom–Graham's rest on the secondary locators (KV14 §4, SX25 §2), which were opened.
- The conic structure for a general analytic set and the fibration theorems for a general germ
  were checked against Sea19's statements only; the primary proofs it cites were not opened.
- The journal data of the 2024–2026 articles in the References were not checked against the
  publishers' pages.
- No Lean was run in this pass: the truth of the seven theorems was judged by hand, and their
  elaboration by the signatures supplied.

## Source issues

- **Misprint** in Dem20 at (1.1′), printed page 7: the source says the length of a chain indexed from 0 to k is the sum of the Poincaré distances with indices 1 to k; it should be the sum over indices 0 to k; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out by the open ball and then that its fibres are compact; it should be the closed ball in the definition of the tube; affects nothing.
- **Error** in SX25 at (2.1): the source says the Levi form `∂∂̄ρ(U, V̄)` equals minus `∂ρ` of the bracket `[U, V̄]`; it should be plus, for the bracket with `[V, W]f = V(Wf) − W(Vf)`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.

## For the human reviewers

- Closest paraphrases of a source, for a reading of the wording: the definition of regular holonomic modules (README lines 379–381) against GS26 Definition 3.3, and the construction of §1.8 (lines 437–446) against GS26 §3.2; both are hypothesis lists in the source's notation and order.
- Licence: MilSVI is the author's notes on the author's own site, PP16 a HAL deposit of published lecture notes; both recorded as certified in the manifest.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4fe24f67336f3b55638f45b760acf673295000e", "job": "RT-SeveralComplexVariablesDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
