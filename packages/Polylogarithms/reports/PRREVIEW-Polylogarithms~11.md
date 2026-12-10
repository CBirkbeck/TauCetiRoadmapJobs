# Review of Polylogarithms (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `9c39f15`. The folder is unchanged since the head the previous review read, and I recomputed its checks: §3.9's definition against Goncharov–Rudenko §7.1, the coning and K-projective arguments, the four Checks (the `𝔽₂` complex has ranks 1, 3, 6, 6 and Euler characteristic −2), the five Mathlib names at the pin, and the consumer's contract in ZagierConjecturePolylogarithms §§4.2–4.4. There are no findings. The previous review's two small corrections and two format notes are not repaired and are repeated below; none blocks. Nothing is left for a human to decide.

## C01 — The description says two existing supplier sentences are corrected, but it lists three, and this roadmap's scope sentence is one of them

The first bullet says "Two existing sentences of suppliers are corrected", and the matching item under Notes for review has the same heading. That item then names three: IntegralIwasawaTheory's Layer 4 Dependencies, this roadmap's scope sentence on what Polylogarithms, Part II owns, and KatoEulerSystems' sentence on EllipticCurveModularityPartII. The diff rewrites all three (here, "decorated flags" became "the maps from the generic decorated flags of §3.9" in the scope section, line 1514). A reader who counts against the diff will take one for unannounced. "Three existing sentences of suppliers are corrected", in both places, would be right.

## C02 — §3.9 does not say that it states the decorated-flag resolution §§3.4 and 3.7 already use, and the two passages describe "the decorated-flag comparison" differently

§3.4 (untouched, lines 317 and 323) builds stabilizedConfigurationComparison from decorated flags "with the acyclic generic resolution" and calls the decorated-flag comparison compatible with stabilization; §3.7 (line 438) uses "the decorated-flag resolution". §3.9 now states that resolution and a comparison, and ends "No compatibility between different ranks `N` is asserted." A reader of §3.4 cannot tell whether its stabilization compatibility is claimed of §3.9's map, and a reader of §3.9 does not learn that §§3.4 and 3.7 rest on it.

§3.4 stays as it is; one sentence in §3.9 (after line 488) would settle it: the acyclic resolution of §§3.4 and 3.7 is this complex at the flag length their weight uses, and the compatibility with stabilization in §3.4 belongs to stabilizedConfigurationComparison, not to the rank-`N` comparison here.

## N01 — §3.9's first Check relies on §3.4, which its *Needs:* line does not list

The Check identifies the case `k=1` with genericVectorConfig and `C_m(N)` of §3.4; the *Needs:* line (line 496) lists only Mathlib. "§3.4 (used by the Checks only)" would record the edge.

## N02 — The Mathlib declarations §3.9 introduces are absent from the supplier contracts

`MvPolynomial.funext`, `CochainComplex.isKProjective_of_projective`, `CochainComplex.IsKProjective.Qh_map_bijective`, `CategoryTheory.ProjectiveResolution` and `groupHomology` are not named under "From Mathlib and Tau Ceti" (line 1518). One sentence there would keep that list complete.

## Verified sound

Previous review (at 329dc8e): accepted with no finding. Its C01, C02, N01, N02: not repaired (the folder and the two description sentences are unchanged); repeated above under the same numbers.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9 decorated `k`-flag, genericity | GR (131)–(132), GR lines 2867–2876; `N=1,k=1`; `N=5,k=2`, equal first lines | source: `dim(ΣF_{i,aᵢ})=Σaᵢ` whenever `Σaᵢ≤n`; `N=1`: every tuple generic; `N=5`: dim 1 ≠ 2 | matches source; README adds the needed `0≤aᵢ≤k` | none |
| decoratedFlagComplex_exact, cone | `h(y)=(x,y)`, `y` an `m`-tuple; `y=∅` | `∂(x,y)=y−(x,∂y)`; cycle `z`: `∂h(z)=z−h(∂z)=z`; `∂(x)=∅` | exact in every degree, 0 included | none |
| decoratedFlagComplex_exact, choice of `x` | `a≤k`, `a+Σaᵢ≤N`; empty `y` with `a=k` | nonzero minor exists by basis extension; `a=k`, `y=∅` forces `v₁..v_k` independent, so decorations nonzero; product nonzero in a domain, non-root as `F` infinite | sound; `MvPolynomial.funext` has `[IsDomain R] [Infinite R]` | none |
| decoratedFlagComparison | `P` projective, bounded above; target exact, not projective | `Hom_K(P,L)≅Hom_D(P,L)`; homotopy `P→ℚ[0]` has components `Pⁿ→ℚ[0]ⁿ⁻¹`, zero since `P¹=0` | existence, uniqueness up to homotopy, exact commutation with augmentations | none |
| decoratedFlagComparison_natural | `σ:F→F′`; `P_•(F′)` restricted to `GL_N(F)` | restricted complex exact (not projective), so `ρ` exists; `σφ`, `φ′ρ` both lift `id_ℚ` into an exact complex | homotopic; maps on `H_•` agree | none |
| Check 1 (`k=1`) | `F₁/F₀=F₁`; coinvariants of a permutation module | flag = nonzero vector; `ℚ[X]_G=ℚ[X/G]`, which is §3.4's `C_m(N)` | true | N01 |
| Check 2 | `N=5,k=2`, `F_{1,1}=F_{2,1}` | `a=(1,1)`, `Σ=2≤5`, dim of sum 1 | true; excludes the variant testing only `Σaᵢ=N` | none |
| Check 3 | `𝔽₂`, `N=2`, `k=1` | 3 nonzero vectors, pairwise independent; injective tuples: 1, 3, 6, 6, 0; `χ=−2` | true | none |
| Check 4 | `H=Stab(e₁)⊂GL₂(ℚ)` | `ℚ·e₁` is an `H`-summand of `ℚ[G·e₁]`; `ℚ[H]^H=0` for infinite `H`; restriction preserves projectivity | true | none |
| Downstream paragraph (line 1496) | ZagierConjecturePolylogarithms §§4.2–4.4 on main | §4.2: length `N−3`, `N≥4`, so `1≤k≤N`; §4.4: comparison then `t`; contract decorated-flag-lengths = §3.9 clause for clause | true | none |
| Scope sentence (line 1514) | ZagierConjecturePolylogarithms §§4.2–4.3 | §4.2 "Nothing about flags is constructed here"; §4.3 owns `t` | consistent | C01, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.9 *Needs:* | no other roadmap | — | — | Mathlib only |
| Downstream consumers, new paragraph | ZagierConjecturePolylogarithms §§4.2–4.4 (consumer) | yes, on main | yes | the consumer cites §3.4 with its contract until its own revision merges, as the description says |
| Scope and ownership, rewritten sentence | ZagierConjecturePolylogarithms (maps from flags to weight-four complexes) | yes, §§4.3–4.4 | yes | flags owned once, by §3.9 |

- Downstream use: ZagierConjecturePolylogarithms §4.4 (maps from `H_•(GL_N(F),ℚ)` to the homology of the dual weight-four Bigrassmannian), 7 clauses: infinite `F` → hypothesis of §3.9; `k=N−3`, `N≥4` → §3.9 range `1≤k≤N`; generic flag complex → §3.9; exactness before coinvariants → decoratedFlagComplex_exact; comparison unique up to homotopy → decoratedFlagComparison; naturality in embeddings → decoratedFlagComparison_natural; `t` and Gale duality → ZagierConjecturePolylogarithms §§4.1, 4.3; group homology → Mathlib `groupHomology`.
- Source locators checked: 1 of 1 in the changed text ([GR] §7.1, (131)–(132), printed p. 63; GR lines 2867–2876). Of the seeded sample only §3.9 lies in changed or affected text; the other fourteen targets are untouched and were not re-read.
- Library declarations opened at the pin: 5 (`MvPolynomial.funext`, Mathlib/Algebra/MvPolynomial/Funext.lean; `CochainComplex.isKProjective_of_projective`, Mathlib/Algebra/Homology/HomotopyCategory/KProjective.lean; `CochainComplex.IsKProjective.Qh_map_bijective`, Mathlib/Algebra/Homology/DerivedCategory/KProjective.lean; `CategoryTheory.ProjectiveResolution`, Mathlib/CategoryTheory/Preadditive/Projective/Resolution.lean; `groupHomology`, Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean). Neither library has decorated flags.
- Cross-roadmap citations resolved: 3, against ZagierConjecturePolylogarithms on main. No open pull request drops an id this README cites or adds §3.9 to it; the one conflicting open head has its order stated in the description.
- Automatic checks: all passed. Dependency check output: `depcheck: 30 roadmaps, 156 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` (unchanged since the merge base) gives 8 `sorry` warnings and nothing else; the change adds and removes no declaration, so no signature or padding probe applies.
- Record: no layer, item or heading removed or retitled; one heading added (§3.9, after §3.8, the layer's last unit); the one rewritten sentence is in the scope section. Files outside the pull request's own folders: none changed.
- The pull request's branch has six commits past this head, none in this folder; the description's lines on other folders (seven suppliers, fifteen READMEs) describe that later head and were not weighed here.

Overlap check: read ZagierConjecturePolylogarithms (on main), MotivicEtaleKTheory, PolylogarithmFunctions and K3BlochGroups. One object is shared: decorated flags with their generic complexes and comparison maps, owned by Polylogarithms §3.9; ZagierConjecturePolylogarithms §4.2 constructs nothing about flags and owns only the maps from them. The other three do not mention flags.

Source independence: changed passages only; 4 passages compared (the §3.9 definition, its exactness route, its comparison route, its Checks) with 1 source (GR §7.1, pp. 62–63), none shared beyond the wording the definition forces; the source gives neither proof route. Largest share G95, 35 of 189 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: §3.9 states the generic decorated-flag complexes that Goncharov–Rudenko (2026, §7.1, Theorem 7.1) map to the Bigrassmannian in their proof of Zagier's conjecture on `ζ_F(4)`; the roadmap's headline is Goncharov's weight-three theorem ([G95]). Rests on the README summary and GR §7.1.

## Not verifiable

- none

## Source issues

- **Misprint** in GR at §7.1, after (129), printed p. 62: the source sums the face maps of `C_m(n)` over indices 1 to m although it numbers the vectors from 0; it should sum over 0 to m−1 with sign `(−1)ˢ`; affects nothing.

## For the human reviewers

- none
