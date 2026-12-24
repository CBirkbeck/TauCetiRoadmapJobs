<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8043829397 -->
Red team round 1 pass b (claude) of e4fe24f

Verdict: needs_changes

**Source independence:** 9 passages compared with 8 sources (GS26, Kus24, Dem20, Sea19, CJ21, MilSVI, FdBP24, PS04), none copied; the closest are the definition of regular holonomic modules in §1.7 against GS26 Definition 3.3 (GS26 line 1202) and the chain of three definitions in §1.8 against GS26 §3.2 (GS26 lines 1259–1265), each a list of conditions and formulas with a longest shared run of 8 words; largest share GS26, 38 of 165 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent (Layer 1 puts operators and half-twists first, algebroids before the modules, and draws §§1.4–1.5 from PS04 and KS12; Layers 2–4 do not come from GS26).

**Research link:** The layers are the vocabulary in which Gunningham–Safronov (2023), Kusakabe (2020), Kim (2023), Konno–Lin–Mukherjee–Muñoz-Echániz (2024), Bera–Verma (2022), Savale–Xiao (2023) and Fernández de Bobadilla–Pełka (2022) state their main theorems; this rests on the README's "Downstream consumers" and on the texts of GS26, Kus24, Kim25, BV24, SX25 and FdBP24, which I opened.

**Scope:** mainstream mathematics — several complex variables and singularity theory. Headline targets: Kashiwara's theorem (PS04, Int. Math. Res. Not. 2004; KS12, Astérisque 345, 2012), the Kobayashi pseudodistance (Dem20), Shilov's theorem (CJ21, recalling Shilov), Milnor's theorems (Sea19, Bull. Amer. Math. Soc. 56, 2019). Venues are those of the README's reference list; none was opened at a publisher's page in this pass.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two proof routes of Layer 4 rest on classical theorems that no section, supplier or pinned declaration provides, and the text says they are "taken from the sources"

   An implementer who follows the route of §4.3 for the independence of the Milnor fibre from `ε` and from the chart needs, before anything else, the existence of a Thom stratification adapted to `f` (Hironaka's theorem) and the curve selection lemma for real semianalytic sets. Neither is a target of this roadmap, a section of a supplier, or a declaration at the pins: the last sentence of that bullet (README lines 1186–1188) says in so many words that "the two classical inputs of this route … are taken from the sources at the places just given", and the places given are the proof of Sea19 Theorem 4.2 and Sea19 §4, a survey that itself only names Hironaka's paper and Milnor's lemma (Sea19 lines 472–479 and 451, 488). The same holds in §4.6: the route for the independence of `p_g` (README lines 1289–1291) uses that a proper modification between complex surfaces is a composite of blow-ups of points, on the strength of PP16 Proposition 3.12 alone. I searched the roadmaps on main for these statements: curve selection occurs only as ComplexComparisonPartII §C-1.5, which the README rightly says is the holomorphic form and not the one needed; "Thom stratification" occurs nowhere; the factorization of modifications occurs only for algebraic regular surfaces. So the three inputs are unowned, and the two targets whose plans rest on them are unsupported by the roadmap's own rule that a citation is not a supplier.

   The smallest change that makes the text sound: state the three inputs as targets where they are used, each with the locator it already has. In §4.3, two bullets before the independence target: (a) for a holomorphic `f` near `x` there is a Whitney stratification of a neighbourhood satisfying Thom's condition for `f` in which `f⁻¹(f(x))` is a union of strata and `{x}` is a stratum (Hironaka; Sea19, proof of Theorem 4.2); (b) the curve selection lemma: if `x` lies in the closure of a real semianalytic set `A ⊆ ℝᵐ`, there is a real analytic arc `p : [0, ε) → ℝᵐ` with `p(0) = x` and `p(s) ∈ A` for `s > 0` (Milnor; Sea19 §4). In §4.6, one bullet: a proper bimeromorphic holomorphic map between two-dimensional complex manifolds is, over a relatively compact open set of the target, a composite of finitely many blow-ups of points (PP16 Proposition 3.12). Then replace the sentence "are taken from the sources at the places just given" by a reference to these bullets. Tested on the instance that refuted the original: with (a) and (b) as targets, every step of the chart-independence argument (transversality of `{ρ_t = r²}` to the strata, hence to the nearby fibres) cites a target, Sea19 Theorem 3.2 (1) being a consequence of (a) and (b) that the route already derives.

**Summary.** One finding (R01, P2), six small corrections (C01–C06) and two format notes (N01–N02). Every stated result I computed is true as stated; the Lean statements are true as typed and at the README's generality; all supplier sections exist and state what is used; the three supplier additions are sound. The finding is about two proof routes of Layer 4 whose inputs are classical theorems that nothing in the repository provides.

Source independence: 9 passages compared with 8 sources (GS26, Kus24, Dem20, Sea19, CJ21, MilSVI, FdBP24, PS04), none copied; the closest are the definition of regular holonomic modules in §1.7 against GS26 Definition 3.3 (GS26 line 1202) and the chain of three definitions in §1.8 against GS26 §3.2 (GS26 lines 1259–1265), each a list of conditions and formulas with a longest shared run of 8 words; largest share GS26, 38 of 165 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent (Layer 1 puts operators and half-twists first, algebroids before the modules, and draws §§1.4–1.5 from PS04 and KS12; Layers 2–4 do not come from GS26).

Research link: The layers are the vocabulary in which Gunningham–Safronov (2023), Kusakabe (2020), Kim (2023), Konno–Lin–Mukherjee–Muñoz-Echániz (2024), Bera–Verma (2022), Savale–Xiao (2023) and Fernández de Bobadilla–Pełka (2022) state their main theorems; this rests on the README's "Downstream consumers" and on the texts of GS26, Kus24, Kim25, BV24, SX25 and FdBP24, which I opened.

Scope: mainstream mathematics — several complex variables and singularity theory. Headline targets: Kashiwara's theorem (PS04, Int. Math. Res. Not. 2004; KS12, Astérisque 345, 2012), the Kobayashi pseudodistance (Dem20), Shilov's theorem (CJ21, recalling Shilov), Milnor's theorems (Sea19, Bull. Amer. Math. Soc. 56, 2019). Venues are those of the README's reference list; none was opened at a publisher's page in this pass.

## C01 — The conic structure theorem for arbitrary analytic germs is attributed to Milnor, but the source cited gives it to Burghelea and Verona

In the conic structure bullet of §4.2 (README line 1131) and in the docstring of `conicStructure` ("Milnor's conic structure theorem"), a reader is told that Milnor proved the statement "for every complex analytic set germ, isolated singularity or not". Sea19 states Milnor's Theorem 3.1 for `V ∖ {0}` a manifold, and says that it "was extended" to arbitrary singular loci by Whitney stratifications, citing Burghelea–Verona (Sea19 lines 403–409 and 426–427, reference [50]). Write "(Milnor for an isolated singular point, Burghelea–Verona in general; Sea19 Theorems 3.1 and 3.2 (2))".

## C02 — Kim25 does not define the Shilov boundary through the algebra `A(D)`, nor identify it with the orbit `S_{p,q,0}`; it gives that orbit the name

§3.5 cites "Kim25 §§1, 2.1" for the sentence that the Shilov boundary of `A(D)` is called the Shilov boundary of `D` (README line 949), its last Check says that "Kim25 §2.1 identifies the Shilov boundary with the closed boundary orbit `S_{p,q,0}`" (line 982), and the docstring of `shilovBoundary_boundedDomainAlgebra_subset_frontier` cites the same places for `∂A(D) ⊆ ∂D`. In Kim25 the words are a name for the unique closed orbit (Kim25 lines 88 and 184–185); no algebra of functions, closed boundary or maximum principle appears in §§1–2.1. The statements are true and the inclusion has its own route, so nothing stated fails; but the Check compares the roadmap's definition with a source that does not have it. Say "Kim25 §§1 and 2.1 call the closed orbit `S_{p,q,0}` the Shilov boundary; that it is the Shilov boundary of `A(D_{p,q})` in the sense above is classical", and cite Kim25 in the Lean docstring for the usage only.

## C03 — §1.8 states a property of modules "regular along `Λ`", a notion that §1.9 defines and that needs §1.8

The sentences "The case of a coherent module regular along `Λ` (§1.9) is the one the papers use" and "When `M` is regular along `Λ`, `μ_Λ^{dR}(M)` is lisse" (README lines 449–454) use the definition of §1.9, whose needs line lists §1.8; §1.8's own needs line cannot list §1.9 without a cycle. GS26 states the lisse property with the definition (after Definition 3.8, GS26 lines 1365–1366), not in its §3.2. Move the second sentence to the third bullet of §1.9 ("A module regular along `Λ` is regular holonomic, and its de Rham microlocalization is a vector bundle of finite rank"), and keep in §1.8 only the pointer.

## C04 — The needs line of §1.6 omits §1.1, which its first sentence uses twice

§1.6 builds the half-twisted sheaves "glued from local square roots as in §1.1" and extends "the adjoint of §1.1" (README lines 333–334), while its needs line reads "§§1.2–1.5" (line 372). Write "§§1.1–1.5".

## C05 — The definition of topological type stands after Question 1.2 in FdBP24, not before it

§4.5 cites "FdBP24 §1.3, Question 1.2 and the definition before it" (README line 1242). The definition is the sentence that follows the question (FdBP24 lines 253–254). Write "and the definition after it".

## C06 — The route of the polydisc formula divides by zero when the largest coordinate distance is zero

In §3.1 the map `ζ ↦ (b/a)ζ` (README line 836, and again in the bidisc Check, line 850) is undefined when `a = 0`, that is when `z_j = w_j` for the coordinate of largest distance; then `z = w` and both sides are `0`. Add "(if `a = 0` then `z = w` and there is nothing to prove)".

## N01 — Whitney stratifications are used in §§4.2–4.3 without their owner

The conic structure bullet and the route of §4.3 speak of Whitney and Thom stratifications; AlgebraicTopologyPartII §16.1a (on main) defines Whitney stratifications of closed subsets of a manifold. Citing it in the needs line of §4.3 would tell a reader which notion is meant.

## N02 — The three layer-form needs citations of ComplexComparisonPartII

The needs lines of §§2.1, 2.2, 2.6 and 4.6 name the added sections by layer and description; this was settled in the package's repair round and is right while the supplier on main lacks the units. They become `§C-1.6`, `§C0.8` and `§C1.10` when the units stand in the supplier.

## Verified sound

**Declarations of `Suggested.lean` (12 read; the elaborated type of each compared with its README statement).**

| declaration | context | instances tried, values | result |
|---|---|---|---|
| `HolomorphicDiscChain`, `kobayashiPseudodist` | `[ChartedSpace E M]`, no manifold axiom | empty `M`: no chain, `⨅ ∅ = ∞`; two-point 0-dimensional `M`: discs constant, `d(p,q) = ∞`, `d(p,p) = 0` by the constant disc with `a = b = 0`; a chain has `k + 1 ≥ 1` discs | matches §3.1 |
| `isGreatest_kobayashiPseudodist` | same | membership: `d(x,x) = 0` (constant disc), symmetry (reversed chain, `hyperbolicDist_comm`), triangle (concatenation, `ofReal` additive on nonnegative sums), contraction (one disc). Upper bound: `δ(p,q) ≤ Σ δ(fᵢaᵢ, fᵢbᵢ) ≤ Σ ρ(aᵢ,bᵢ)` | true |
| `kobayashiPseudodist_map_le` | two charted spaces | `F = z²` on `Δ`: `ρ(0,1/4) = ½ log(5/3) ≈ 0.255 ≤ ½ log 3 ≈ 0.549`; composition of `MDifferentiable` maps needs no manifold axiom | true |
| `kobayashiPseudodist_polydisc` | `Opens (Fin n → ℂ)`, sup norm | `n = 0`: one point, `0 = ⨆ ∅ = 0`; `n = 1`: `d_Δ = ρ`; `n = 2`, `(0,0)` and `(1/2,1/3)`: `max(½ log 3, ½ log 2) = ½ log 3`, not the sum | true |
| `IsClosedBoundary`, `shilovBoundary` | any topological `K` | `K = ∅`: no closed boundary, `⋂₀ ∅ = univ = ∅` | match §3.5 |
| `isClosedBoundary_shilovBoundary` | compact, `T2`, `Nonempty`, separating subalgebra | `K = ∅` excluded by `Nonempty`; constants on two points: `{x} ∩ {y} = ∅`, excluded by separation; non-closed `A`: a closed boundary of `A` is one of its closure (limits of maxima over a compact `S`) | true |
| `boundedDomainAlgebra` | `D : Set (EuclideanSpace ℂ (Fin n))` | body real; for open `D` the carrier is the functions continuous on `D̄`, holomorphic on `D` | matches |
| `shilovBoundary_boundedDomainAlgebra_subset_frontier` | `1 ≤ n`, open, connected, bounded | `n = 0`: `D = {0}`, `∂D = ∅`, Shilov boundary `{0}`: excluded; `n ≥ 1`: `∂D ≠ ∅` since `D` is a nonempty proper open subset of a connected space | true |
| `conicStructure` | `g i` analytic at `0` only | `N = 0`: both sides `{0}`; `k = 0`: `V` the ball, cone the ball; `V = {0}`: link empty, cone `{0}` by the vertex clause; node: two discs to cones over two circles | true |
| `milnorFibre_finiteCWType` | `f` analytic at `x` only | `f` constant: fibre empty (empty finite CW complex); `z^k`: `k` points; regular point: a ball; quantifier order `∃ε₀ ∀ε ∃δ₀ ∀δ` as in §4.3 | true |

No sorry'd data, no `set_option`, `theorem` throughout, every declaration with a docstring. Padding probe: none of the seven theorems follows by one tactic or one library lemma; `Subalgebra.SeparatesPoints`, `TauCeti.hyperbolicDist`, `TauCeti.FiniteCWType` opened at the pins. Headline theorems: Kashiwara's theorem and the symbol calculus (not statable, named in the docstring), the three Kobayashi statements (stated), Shilov's theorem and `∂A(D) ⊆ ∂D` (stated), conic structure and finite CW type (stated), the diffeomorphism type, the fibration theorems and the geometric genus (not statable, named). None statable is absent.

**README targets (29 filed definitions in 31 sections, all read).** Values recomputed:

| statement | instance | values | result |
|---|---|---|---|
| Conventions 3, 5, 6, 7 | `{ξ,x}`; `∂_x∘x`; `[∂_z, z∂_z]`; `ρ(0,½)` | `1`; `xξ + 1`; `∂_z`; `artanh ½ = ½ log 3` | true |
| §1.1 adjoint | `(x∂_x)*`, twice | `−x∂_x − 1`, then `x∂_x`; half-twisted `x∂_x + ½ ↦ −(x∂_x + ½)` | true |
| §1.2 contact form | `n = 2`; `n = 1` | `(dy − p dx) ∧ dx ∧ dp = dy ∧ dx ∧ dp`; `P*ℂ ≅ ℂ`, condition `θ ≠ 0` | true |
| §1.4 growth | `Σ ξ^{−j}/j!`; `Σ (j!)² ξ^{−j}` | `r^{−j}/j! ≤ C^{j+1} j!`; `(j!)²R^{−j}` exceeds `C^{j+1} j!` | true |
| §1.7 Checks | `E/Ex`; `D/D(∂_x − 1)` | `x∂_x u = −u`; pole of order 2 at `w = 0`, microlocalization `0` | true |
| §1.9 order | `u ∈ E/Ex`, `∂_x u` | subprincipal term of `∂_x x` is `1 − ½`; `θ′u = u/2`; `x∂_x² u = −2∂_x u`, `θ′∂_x u = (3/2)∂_x u` | true |
| §1.10 | `Σ ℏ^k ∂^{2k}`; `Σ (k!)² ℏ^k ∂^k`; `ℏ*` | symbol `u^{2k}τ^k`, unbounded order; `p̃₀ = Σ (k!)² u^k` divergent; `−ℏ` | true |
| §2.1–2.2 | `z²∂_z`; `∂_z` on the half-plane; `ℂ` | flow `z/(1 − tz)`; `z − is` leaves for `s > Im z`; complete fields `(az + b)∂_z` | true |
| §2.5–2.6 | disc; point base | `max_{|z| ≤ ½} |z − c| ≥ ½`; both directions of "Oka iff Oka property over a point" (with `Ω = ℂ⁰`) | true |
| §2.7–2.8 | `f₁ = z − 1`; `z/(n+1)`; `(1 − 1/(n+1))z` | basin `{1} = f₁⁻¹{0}`; `F_n = z/(n+1)!`, `G_n = 2z/(n+2)!`; `∏ = 1/(N+1)` | true |
| §3.4 | `D_{n,n}` | `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹` | true |
| §3.5 Checks | polydisc, scaled bidisc | peak functions have modulus `1` only at `a` | true |
| §3.6 sign | `ρ = Re z₂ + |z₁|²` | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ([L, L̄]) = 1 = ρ_{1\bar 1}` | true (`+`) |
| §3.7 | `k = 2` | `[L, L̄] = −8i|z₁|²T`; `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`; `[(Re z₁)T, L + L̄] = −T`; type `4`, the pointwise recursion gives `3` | true |
| §4.1 unit multiple | `uf` | `u df = d(uf) − f du = 0` on the critical locus of `uf` | true |
| §4.2–4.4 Checks | cusp, `A₁`, `z^k`, `x² + y²` | `(t³, −t²)` on the curve, `r⁶ + r⁴ = ε²`; `|a| = |b|`, `a ⊥ b`; `k` points; annulus | true |
| §4.6 Checks | `A₁`; cubic cone | `p_g = 0`; `H¹(E, N^{−k}) = 0` for degree `3k > 0`, `p_g = 1` | true |
| additions | `[z∂_z, z²∂_z]`; cusp; `c₀`; `O(−2)` on `P¹`; `z ↦ z²`; glued `P¹` | `z²∂_z`; `6(y² − x³)`; `v ∉ c₀`; `h¹ = 1`, `h⁰ = 0`; basis `1, z`; `H¹ = O(ℂ)/ℂ` | true |

Counts: 12 declarations read; 31 README sections and 3 addition units read; about 90 locators found at their numbers in 20 source texts, those of GS26, PS04, KS12, Kus24, Sea19, Dem20, CJ21, Kim25, SX25, FdBP24 and MilSVI read against the README's sentences; more than 40 Checks recomputed (table above); 33 supplier citations and 14 boundary citations checked (table below); 23 pinned declaration names opened at the pins, all present under the names the README gives (`Manifold.IsSubmersion`, `CategoryTheory.Pseudofunctor.IsStack`, `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `SheafOfModules.IsFiniteType`, `TauCeti.eulerChar`, `Module.IsCoherent`, `TauCeti.IsCoherentRing` among them).

**Supplier additions.** §C-1.6, §C0.8 and §C1.10 take the next free ids of their layers on main (which end at C-1.5, C0.7 and C1.9), in heading form like the last unit of each; each has a needs line, no record line, no gap; their sources carry locators the README gives. §C1.10 stands in Layer C1 and not in Layer C0 as planned, because it rests on §§C1.5–C1.6; that is the layer whose earlier units it rests on. ResolutionOfSingularitiesCharacteristicZero §7.5 (generically reduced noetherian quasi-excellent `ℚ`-schemes, centres off the regular locus) covers the use in §C0.8, and that roadmap is already a supplier of ComplexComparisonPartII, so no cycle arises.

**Ownership.** Searched main for the Shilov boundary (only the non-archimedean one of the adic roadmaps), the Kobayashi pseudodistance (used, not defined, in BallQuotientsAndComplexHyperbolicLattices; the open EntireCurvesAndGeneralTypePartIV says it does not plan it), microdifferential operators (SheafConvolutionOnAbelianVarieties asks for them and nobody states them), Milnor fibrations, bounded symmetric domains, Oka manifolds, Kohn type: this roadmap is the first owner of each. The Milnor fibre is cited from DonaldsonThomasTheoryDictionary §0.3 (an open new roadmap, earlier in the merge order). No declaration name of `Suggested.lean` occurs in another roadmap.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 2, §4.2, §4.6 | ComplexComparisonPartII §C-1.1 | yes | yes | complex spaces, fibre products |
| Conv. 3, §1.1, §1.2 | ComplexManifolds §7.5 | yes | yes | cotangent and canonical bundles |
| Conv. 3, §1.2, §1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | dimension `2n − 1`, symplectization, the `P*ℂ` Check |
| Conv. 3 | CotangentLagrangian §1.2 | yes | yes | comparison only |
| Conv. 4, §1.2 | SchemeAndStackFoundations §5.4 | yes | yes | `Proj Sym(E^∨)` |
| Conv. 7 | Completed/ConformalMapping §2.1 | yes | yes | half-plane distance is twice `hyperbolicDist` |
| Conv. 9 | ComplexManifolds Milestone 2 | yes | yes | |
| §1.1 | ComplexManifolds §7.3 | yes | yes | |
| §1.1 | ComplexKahlerGeometry §4.1 | yes | yes | |
| §1.1, §1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | Checks only |
| §1.1 | ComplexComparisonPartII §C5.1 | yes | yes | algebraic operators of order at most `m` and their analytic comparison |
| §1.1, §1.7 | SpringerResolutionAndCharacteristicCycles §8.1 | yes | yes | |
| §1.2, §4.5 | ComplexKahlerGeometry §1.2 | yes | yes | |
| §1.7 | ComplexComparisonPartII §C0.1 | yes | yes | |
| §1.7 | SpringerResolutionAndCharacteristicCycles §§8.5, 9.4, 9.7 | yes | yes | `dim Ch(M) ≤ n`; the curve criterion of regularity |
| §2.1 | ComplexManifolds §1.1 | yes | yes | |
| §2.1, §2.2, §2.6 | ComplexComparisonPartII §C-1.6 (addition) | unit read | yes | vector fields, topology, submersions, vertical fields |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes | yes | the joint holomorphic implicit map on complex manifolds, for the converse direction of the submersion comparison (section of the supplier addition) |
| §2.3 | ComplexManifolds §7.1 (Milestone 7) | yes | yes | |
| §2.5, §2.6 | RealAnalyticGeometry §3.1 | yes | yes | Oka–Weil for `O(X)`-convex compact sets |
| §3.2, §3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | Cartan uniqueness for bounded domains; isotropy of the ball unitary |
| §3.6 | ComplexKahlerGeometry §1.3 | yes | yes | |
| §4.1, §4.2, §4.5, §4.6 | ComplexKahlerGeometry §3.4 | yes | yes | |
| §4.1, §4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes (open head) | yes | Milnor fibre, homotopy type, local constancy on the reduced critical locus |
| §4.2 | ContactGeometry §1.2 | yes | yes | |
| §4.3 | AlgebraicTopology §7.1 | yes | yes | `TauCeti.eulerChar` of a space of finite CW type |
| §4.3 (remark) | ComplexComparisonPartII §C-1.5 | yes | yes | cited as not the lemma used |
| §4.6 | ComplexComparisonPartII §C0.6 | yes | yes | global irreducible components (Hausdorff, second countable) and finite normalization, under the heading on fibre-dimension loci |
| §4.6 | ComplexComparisonPartII §C0.8 (addition) | unit read | yes | |
| C0.8 | ComplexKahlerGeometry §1.2 | yes | yes | holomorphic submanifolds, for the centres as closed submanifolds (section of the supplier addition) |
| C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | strong resolution of every generically reduced noetherian quasi-excellent `ℚ`-scheme by blow-ups in regular centres off the inverse image of the regular locus; covers `Spec O_{V,x}` once quasi-excellence is proved, as the route says (section of the supplier addition) |
| §4.6 | ComplexComparisonPartII §C1.10 (addition) | unit read | yes | Hausdorff spaces, as the contract says |
| C1.10 | SchemeAndStackFoundations §2.1 | yes | yes | `Sheaf.higherDirectImage` and its description as the sheafification of `V ↦ H^i(u(V), F)`; §2.1 states them for abelian sheaves on sites, and the unit reads the `O_Y`-module structure off that description (section of the supplier addition) |
| §4.6 | ComplexComparisonPartII §§C0.5, C1.9 | yes | yes | Check only |
| §4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | rational singularities, under a heading on discrepancies |
| Scope | SpringerResolutionAndCharacteristicCycles §§8.1–8.6; MixedHodgeModulesAndIrregularHodgeTheory §4.2; EuclideanJordanAlgebras Layer 3; ShimuraVarieties §P.2; BallQuotientsAndComplexHyperbolicLattices §1.3; SteinFunctionAlgebras §0.2; ContactGeometry §§4.1, 5.3; Hyperfunctions Layer 3a; RealSemisimpleLieGroups Layer 5; LefschetzPencilsAndVanishingCycles §0.5; AlgebraicTopologyPartII §§4.1–4.2; WrappedFukayaCategoriesDictionary Layers 9–10; EnhancedDerivedSheaves; AffineMorseLefschetz | yes, each | yes | boundaries, not dependencies |

**Mechanical checks.**

    depcheck: 119 roadmaps, 540 edges, 0 problem(s)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
    sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

ComplexComparisonPartII §C0.8 and §C1.10 are on no branch yet: they are the package's own additions. No overlap with an open pull request. The pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, three units, `metadata.toml`, `sources.toml`, two reports). No `set_option`, no `lemma`, no machine path, no pull-request number in the README, the Lean file or the units.

Filed text: 29 sections compared (the 29 definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The filed scope sentence that leaves out "Milnor's fibration and bouquet theorems" stands beside the filed entry "Milnor fibration", which asks for existence and independence as targets; the README follows the entry and leaves out the bouquet theorem. The re-pointed filed citations (ContactGeometry for the complex contact structure, BanachAlgebras, DifferentialGeometry, MixedHodgeModulesAndIrregularHodgeTheory §4.2) carry rows in the reports of the design rounds, among them `corrected: F03`.

## Not verifiable

- BG77, GR84 and SKK73 are uncertified: their locators (the agreement of types in `ℂ²`, Chapter 10, Chapter II) were not opened.
- PP16 Propositions 5.11 and Definition 6.1, DS07 beyond its numbered statements, AAF16 §1 and KLMM26 (1) were located by number only, not read against the README's sentences.
- That `E_X(0)` is a Noetherian sheaf of rings by the route of §1.4 (Weierstrass theorems for microdifferential operators): the route's source is SKK73.
- The Lean file was not elaborated in this pass (no build is allowed); the elaborated types recorded for this head were compared instead.
- Venues of the sources were not opened at publishers' pages.

## Source issues

- **Misprint** in Dem20 at §1.A, (1.1′), printed page 7: the source says the length of a chain indexed from 0 to k is the sum of the Poincaré distances of the pairs numbered 1 to k; it should be the sum over the pairs numbered 0 to k; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out by the open ball, and then that its fibres are compact and must be restricted to the open ball; it should be the closed ball in the statement; affects a stated result.
- **Error** in SX25 at (2.1): the source says the Levi form on (1,0) fields equals minus the ∂ρ-component of their bracket with the conjugate field; it should be plus that component (or minus the ∂̄ρ-component); affects nothing.

## For the human reviewers

- MilSVI is the author's notes on his own page; the manifest records it as `open-repository` (`sources.toml`, entry `MilSVI`). It carries the definitions of §§3.2–3.3 beside Kim25.
- Dem20, CJ21 and AAF16 are cited as arXiv preprints (README references); Shilov's theorem and Milnor's theorems are cited through CJ21 and Sea19, with no entry for Shilov's or Milnor's own text.
- GS26 and KLMM26 are given with Duke Math. J. volume 175 (2026) as filed; no venue was opened at a publisher's page in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4fe24f67336f3b55638f45b760acf673295000e", "job": "RT-SeveralComplexVariablesDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
