# Review of HilbertSpaceManifolds (pull request #7209 at 0b9ba33)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the restated ANR predicate is now the supplier's, with the retraction a continuous map on the open set, and the empty space is an ANR under it, proved in Lean at the pin), and the two-sided completion step of §5.3 is now spelled out and checks. There are no findings, no small corrections and no format notes. Left for a human: one unread book, as before.

## Questions for the author

- §1.3, Z-set unknotting: is "any `𝒱` whose fourfold star refines `𝒰` serves" the constant of Anderson and McCharen, Theorem 4.2? The text could not be read.
- §5.1, convex sets: does statement (b) of the abstract of Dobrowolski and Toruńczyk assume only "not locally compact", as written? The paper is paywalled.

## Previous findings

- R01 — repaired: `∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)), ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x`, the supplier's predicate word for word; §1.1 gains the empty-space Check.
- C01 — repaired: §5.3 now gives the bound for products of `ρ`-Cauchy sequences, equicontinuity of the conjugations, and the extension by `IsDenseInducing.continuous_extend`; both Mathlib names are on the *Needs:* line and in the contracts.

## Verified sound

Incremental re-review of 34 changed lines since `6e363da`.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Lean `IsAbsoluteNeighborhoodRetract` | `X = PEmpty`, any `Z` | `U = ∅`, `r : C(∅, PEmpty)` the empty map: predicate proved in Lean at the pin; identical to the supplier's body | the supplier's object |
| Lean `IsAbsoluteRetract`, Check "empty is not an AR" | `X = PEmpty`, `Z = PUnit` | no `C(PUnit, PEmpty)`; negation proved in Lean; agrees with AbsoluteRetractsAndExtensors §1.1 Check | Check true |
| 1.1 `M` is an ANR (Lean) | `M = PEmpty` | hypotheses by instance and `ChartedSpace.empty`; conclusion now provable | holds |
| ANR hypotheses of §§3.1, 4.2 (Lean) | `X = ∅` | `∅ × ℓ² = ∅` is an `ℓ²`-manifold; DAP vacuous (no map `Q → ∅`); both sides of the iff true | hold |
| 5.3 product bound | left-invariant `d` | `d(xₙyₙ, xₘyₘ) ≤ d(xₙyₙ, xₙyₘ) + d(xₙyₘ, xₘyₘ) = d(yₙ, yₘ) + d(yₘ⁻¹xₘ⁻¹xₙyₘ, 1)`; `d(xₘ⁻¹xₙ, 1) = d(xₙ, xₘ)` | holds |
| 5.3 equicontinuity of conjugations | `K = {yₘ}` totally bounded for `d` | `W³ ⊆ V`, `K ⊆ F·W` with `F` finite, `f⁻¹Uf ⊆ W` for `f ∈ F`; then `y⁻¹ay = u⁻¹(f⁻¹af)u ∈ W³ ⊆ V` | holds |
| 5.3 inverses | `(yₙ⁻¹xₙ⁻¹)` | `≤ d(xₙ⁻¹, xₘ⁻¹) + d(xₘ(yₘyₙ⁻¹)xₘ⁻¹, 1)`, `d(yₘyₙ⁻¹, 1) = d(yₙ⁻¹, yₘ⁻¹)`; `{xₘ⁻¹}` is `d`-Cauchy, so totally bounded | holds |
| 5.3 `G = Ĝ` | coset `g * G`, `g ∉ G` | two disjoint dense `G_δ` sets in the complete metric space `Ĝ`; Baire excludes | holds |

The rows for untouched statements stand as in the previous review, of `6e363da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbsoluteRetractsAndExtensors §§1.2, 3.1 | yes | yes | Conventions there: "The empty space is an ANR"; §1.1 Check: empty is not an AR |
| 1.1 | HilbertCubeAndZSets §§1.2, 4.1, 4.2 | yes | yes | |
| 5.3 | AbsoluteRetractsAndExtensors §§1.1, 1.2, 2.4 | yes | yes | §2.4: ANRs locally path connected |
| 5.3 | LocallyCompactGroupsAndGleasonYamabe §0.3 | yes (open new roadmap) | yes: invariant metrics | named in the description as merging first |
| Conventions, 4.1 (unchanged) | MetrizationTheorems §1.1 | yes (open new roadmap) | yes: `IsDiscreteFamily`, any index type | named in the description |

- Library declarations opened at the pin: `IsDenseInducing.continuous_extend` (`Mathlib/Topology/DenseEmbedding.lean`; `T3Space` target, pointwise limits along the comap filter), `UniformSpace.Completion` (`Mathlib/Topology/UniformSpace/Completion.lean`).
- Supplier predicate compared: `IsAbsoluteNeighborhoodRetract` of `TauCetiRoadmap/AbsoluteRetractsAndExtensors/Suggested.lean`, body identical.
- Lean probes against the built module: `IsAbsoluteNeighborhoodRetract PEmpty` and `¬ IsAbsoluteRetract PEmpty` both elaborate with no error; `#check` of `isAbsoluteNeighborhoodRetract_of_chartedSpace_l2` and `nonempty_chartedSpace_l2_iff` shows no lost binder.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, nothing else.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the pull request's five folders changes.
- Section check: two lines, `UNRESOLVED: … MetrizationTheorems §1.1: no roadmap has that name` and `UNRESOLVED: … LocallyCompactGroupsAndGleasonYamabe §0.3: no roadmap has that name` (set aside below).
- Pull request text: the paragraph on HilbertSpaceManifolds and the sentence on imports and restated predicates agree with this head; the diff adds no section, target or source.
- No source locator was added or changed; the diff's one source citation (Banakh and Repovš, proof of Corollary 2.2) was read in the previous round (BanakhRepovs lines 203–206).

Overlap check: read WhiteheadTorsionAndSCobordism, CantorSetAndCompactMetricSpaces, MetrizationTheorems and LocallyCompactGroupsAndGleasonYamabe; discrete families are owned by MetrizationTheorems §1.1 and invariant metrics by LocallyCompactGroupsAndGleasonYamabe §0.3, both cited here; nothing else shared.

Source independence: changed passages only; 2 passages (the §1.1 Check and the §5.3 route) compared with 1 source (Banakh–Repovš, proof of Corollary 2.2), none shared: the source does not spell the step out. Largest share Toruńczyk 1981, about 16 of about 60 locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Toruńczyk's characterisation (Layer 4) is the tool by which groups and homogeneous spaces are recognised as Hilbert manifolds: Dobrowolski–Toruńczyk 1981, Banakh–Zarichnyi 2008, Banakh–Repovš 2009 (Corollary 2.3). Rests on README §5.3 and on Banakh–Repovš §§1–2, read.

Scope: mainstream mathematics — headlines stated in Toruńczyk, Fund. Math. 86 (1974), 111 (1981), 125 (1985), venues read on the scans' running heads, and Dobrowolski–Toruńczyk, Topology Appl. 12 (1981), by DOI in the previous round. Infinite-dimensional topology; no cited author is the pull request's author; lowest rung is Mathlib's `lp`, `PolishSpace`, `ChartedSpace`.

## Not verifiable

- Anderson–Schori 1969, Anderson–McCharen 1970, Henderson–Schori 1970, Cutler 1969, Henderson 1975 (AMS journals): the publisher's site refuses the fetch.
- Henderson 1970 and 1971, Chapman 1971, Curtis–Vo-Thanh-Liem 1979, Dobrowolski–Toruńczyk 1981 (Elsevier): paywalled; cited by locator only.
- Sakai 2020, Bessaga–Pełczyński 1975, Kadec 1967, Banakh–Zarichnyi 2008: no legal copy read.

Automatic checks set aside as false positives: the check that every cited section resolves reports the citations of MetrizationTheorems §1.1 and LocallyCompactGroupsAndGleasonYamabe §0.3 as naming no roadmap, because it reads the main branch only; both are new roadmaps of open pull requests, both sections exist at those heads and state what is used, and the description says this roadmap merges after them.

## Source issues

- **Misprint** in Torunczyk1981 at §5 and the Appendix to §6, pp. 256–260: the source says 5.2 and 5.2(a) for the product theorem it prints as Theorem 5.1; it should be 5.1 and 5.1(a); affects nothing.
- **Error** in Torunczyk1981 at Lemma 2.2, p. 251: the source says the collapse `π_K` is a near-homeomorphism for every Z-set `K`; it should be for every strong Z-set; affects a stated result; corrected in print at Toruńczyk 1985, Theorem B1 and §C.

## For the human reviewers

- Sakai, *Topology of Infinite-Dimensional Manifolds* (Springer 2020), cited by section in eight sections, could not be read; its table of contents was not set beside the layers.
