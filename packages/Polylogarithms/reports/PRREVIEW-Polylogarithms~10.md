# Review of Polylogarithms (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `9c39f15`. The change adds §3.9 (decorated flags of every length, exactness of their generic complexes over an infinite field, and the comparison with a projective resolution together with its naturality). It also adds a downstream-consumer paragraph and rewrites one sentence of the scope section. §3.9 matches its source definition (Goncharov–Rudenko §7.1, (131)–(132), p. 63) and states exactly what ZagierConjecturePolylogarithms §§4.2–4.4 ask of it. Its coning argument, its K-projective route and all four Checks are correct; I recomputed the 𝔽₂ counterexample, which gives ranks 1, 3, 6, 6 and `H₃ = ℚ²`. There are no findings; there are two small corrections (a miscount in the description, and §3.9 does not tie itself to the decorated-flag resolution that §§3.4 and 3.7 already use) and two format notes. Nothing is left for a human to decide.

## C01 — The description says two existing supplier sentences are corrected, but the pull request corrects three, and this roadmap's scope sentence is one of them

The first bullet says "Two existing sentences of suppliers are corrected", and so does the heading of the matching item under Notes for review. That item then lists three sentences: IntegralIwasawaTheory's Layer 4 Dependencies, this roadmap's scope sentence on what Polylogarithms, Part II owns, and KatoEulerSystems' sentence on EllipticCurveModularityPartII. The diff confirms all three are rewritten, not just extended. A reader who counts them against the diff will think one is unannounced. Would "Three existing sentences of suppliers are corrected" do, in both places?

## C02 — §3.9 does not say that it states the decorated-flag resolution that §§3.4 and 3.7 already use, and the two passages now describe "the decorated-flag comparison" differently

§3.4 (untouched) builds stabilizedConfigurationComparison from decorated flags "with the acyclic generic resolution". Its API bullet calls "the decorated-flag comparison" independent of auxiliary complements, natural, and compatible with stabilization. §3.7 uses "the decorated-flag resolution" to define configurationHomologyMap_i. §3.9 now states that resolution and a comparison it names decoratedFlagComparison, and it closes by saying "No compatibility between different ranks `N` is asserted." A reader of §3.4 cannot tell whether the compatibility with stabilization is being claimed of §3.9's map. A reader of §3.9 does not learn that §§3.4 and 3.7 rest on it.

Since §3.4 cannot be edited by an addition, the fix would be one sentence in §3.9 (line 488). It would say that the acyclic resolution of §§3.4 and 3.7 is this complex at the flag length their weight uses. It would also say that the compatibility with stabilization in §3.4 belongs to stabilizedConfigurationComparison, not to the rank-`N` comparison here.

## N01 — §3.9's first Check relies on §3.4, which its *Needs:* line does not list

The Check identifies the case `k=1` with genericVectorConfig and `C_m(N)` of §3.4, but the *Needs:* line (line 496) lists only Mathlib. Adding "§3.4 (used by the Checks only)" would record the edge.

## N02 — The Mathlib declarations §3.9 introduces are missing from the supplier contracts

`MvPolynomial.funext`, `CochainComplex.isKProjective_of_projective`, `CochainComplex.IsKProjective.Qh_map_bijective`, `CategoryTheory.ProjectiveResolution` and `groupHomology` are not listed under "From Mathlib and Tau Ceti". One sentence there would keep that list complete.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9 decorated `k`-flag and genericity | GR p. 63 (131)–(132); `N=1,k=1`; `N=2,k=1`; `N=5,k=2` with equal first lines | GR: direct sum for `Σaᵢ≤n`; `N=1`: every tuple of nonzero scalars is generic; `N=5`: `dim(F₁,₁+F₂,₁)=1≠2` | matches source; sums with `Σaᵢ>N` then span `V` | none |
| decoratedFlagComplex_exact, cone step | `h(y)=(x,y)` on an `m`-tuple; empty tuple | `∂(x,y)=y−Σⱼ(−1)ʲ(x,∂ⱼy)=y−h(∂y)`; `∂h(∅)=∅` | identity holds in every degree, including 0 | none |
| decoratedFlagComplex_exact, choice of `x` | `a≤k`, `a+Σaᵢ≤N`; nonzero minor at a basis extension; `MvPolynomial.funext` needs `[IsDomain R] [Infinite R]` | product of nonzero polynomials is nonzero in a domain; it has a non-root because `F` is infinite | sound | none |
| exactness, `N=1` over `𝔽₂` | `F^×={1}`, all tuples generic | ranks `1,1,1,…`; differentials `1,0,1,0,…`; exact | infinitude not needed at `N=1`, consistent | none |
| decoratedFlagComparison | `P` bounded above with projective terms (`IsStrictlyLE d`, all `Projective`); target exact, not projective | homotopy `Pⁿ→ℚ[0]ⁿ⁻¹` nonzero only at `n=1`, `P¹=0`, so `ε_L∘φ=ε_P` exactly | existence and uniqueness up to homotopy hold | none |
| decoratedFlagComparison_natural | `σ:F→F′`, lift `ρ` into exact `P(F′)` | `σφ` and `φ′ρ` are both `GL_N(F)`-maps over `id_ℚ` into an exact complex, hence homotopic; maps on `H_•` agree | holds | none |
| Check 1 (`k=1`) | `N=1`, `N=3` | a 1-flag is a vector (`F₁=span f₁`); generic ⇔ any `≤N` vectors independent; `ℚ[X]_G=ℚ[X/G]=C_m(N)` | true | N01 |
| Check 2 | `N=5,k=2`, `F₁,₁=F₂,₁` | `dim=1<2`; the variant "only `Σaᵢ=N`" is vacuous for two 2-flags in `F⁵` and would accept them | true, discriminating | none |
| Check 3 | `𝔽₂`, `N=2`, `k=1` | generic tuples: 1, 3, 6, 6, 0; boundary ranks 1, 2, 4; `H₃=ℚ²`; `χ=−2` | true | none |
| Check 4 | `H=Stab(e₁)⊂GL₂(ℚ)` contains `[[1,b],[0,1]]` | `ℚ[G·e₁]` restricted to `H` has `ℚ·e₁` as a summand; `ℚ[H]^H=0` for infinite `H`, so `ℚ` is not projective | true | none |
| Downstream paragraph | ZagierConjecturePolylogarithms §§4.2–4.4, on main and at its open head | §4.2 length `k=N−3∈[1,N]` for `N≥4`; §4.4 acyclicity, comparison, naturality; contract decorated-flag-lengths = §3.9 | true | none |
| Scope sentence | ZagierConjecturePolylogarithms §4.2 and its ownership list | it defers the flags to Polylogarithms and owns the map `t` and the maps on homology | consistent; ends the previous two-way hand-off | C02 |
| Headline: §3.8 Checks (unchanged) | `F=ℚ`; `F=ℚ(i)` | `ℚ`: `e₃=0`, `Z₃=L₃(1)=ζ(3)`; `ℚ(i)`: `e₃=3`, `Z₃=π³ζ(3)/2`, `ζ_F(3)=π³ζ(3)/32`, ratio 16 | agrees with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.9 *Needs:* | no other roadmap | — | — | Mathlib only |
| Downstream consumers, new paragraph | ZagierConjecturePolylogarithms §§4.2–4.4 (consumer) | yes, on main and at its open head | yes | the consumer still cites §3.4 with its contract, as the description says |
| Scope and ownership, rewritten sentence | ZagierConjecturePolylogarithms (maps from flags to weight-four complexes) | yes, §§4.3–4.4 and its scope list | yes | single owner of the flags: Polylogarithms §3.9 |

- Downstream use: ZagierConjecturePolylogarithms §4.4 (maps `H_•(GL_N(F),ℚ)` → dual weight-four Bigrassmannian), 7 clauses: infinite `F` → hypothesis; `k=N−3`, `N≥4` → §3.9 range `1≤k≤N`; generic flag complex → §3.9; exactness before coinvariants → decoratedFlagComplex_exact; comparison unique up to homotopy → decoratedFlagComparison; naturality → decoratedFlagComparison_natural; `t` and duality → ZagierConjecturePolylogarithms §§4.1, 4.3; group homology → Mathlib `groupHomology`.
- Source locators checked: 1 of 1 in the changed text (GR §7.1, (131)–(132), printed p. 63; GR lines 2867–2876; context pp. 61–62 read). The other seeded targets lie in untouched text and were not re-read.
- Library declarations opened at the pin: 5 (`MvPolynomial.funext`, Mathlib/Algebra/MvPolynomial/Funext.lean:85; `CochainComplex.isKProjective_of_projective`, Mathlib/Algebra/Homology/HomotopyCategory/KProjective.lean:113; `CochainComplex.IsKProjective.Qh_map_bijective`, Mathlib/Algebra/Homology/DerivedCategory/KProjective.lean:46; `CategoryTheory.ProjectiveResolution`, Mathlib/CategoryTheory/Preadditive/Projective/Resolution.lean:43; `groupHomology`, Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean:226).
- Cross-roadmap citations resolved: 3, against ZagierConjecturePolylogarithms on main and at its open head; Polylogarithms at the head of the other open revision adds only §2.6 and a consumer line, with no id clash.
- Automatic checks: all passed. Dependency check output: `depcheck: 31 roadmaps, 157 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` (unchanged since the merge base) exits 0 with only `sorry` warnings (8); the pull request adds and removes no declaration.
- Record: no layer, item or heading removed or retitled; the one rewritten sentence is in the scope section.
- Files outside the pull request's own roadmap folders: none changed.

Overlap check: read ZagierConjecturePolylogarithms (on main and at its open head), MotivicEtaleKTheory, PolylogarithmFunctions and K3BlochGroups. One object is shared: decorated flags with their generic complexes and comparison maps. They are owned by Polylogarithms §3.9; ZagierConjecturePolylogarithms §4.2 defers them here and owns only the maps from them to the weight-four complexes. K3BlochGroups' configuration complexes of sets and of `ℙ²(F)` are different objects.

Source independence: changed passages only; 4 passages compared (the §3.9 definition, its exactness route, its comparison route, its Checks) with 1 source (GR §7.1, pp. 62–63). The longest shared run is 4 words, forced by the definition. The arrangement was not compared, since no layer is added, removed or reordered. Largest share of the README's bracketed citations: G95 and G04, 38 each of 216.

Research link: §3.9 states the decorated-flag complexes that Goncharov–Rudenko (arXiv 1803.08585v5, §7.1, Theorem 7.1) use to map group homology of `GL_N` to the Bigrassmannian in their proof of Zagier's conjecture on `ζ_F(4)`. The roadmap's own headline is Goncharov's weight-three theorem ([G95], Theorem 1.1). This rests on the README summary and GR §7.1.

## Not verifiable

- none

## Source issues

- **Misprint** in GR at §7.1, after (129), printed p. 62: the source sums the face maps of `C_m(n)` over indices 1 to m, though it numbers them from 0 (vectors `l₀,…`); it should sum over 0 to m−1 with sign `(−1)ˢ`, for ∂ and p alike; affects nothing.

## For the human reviewers

- none
