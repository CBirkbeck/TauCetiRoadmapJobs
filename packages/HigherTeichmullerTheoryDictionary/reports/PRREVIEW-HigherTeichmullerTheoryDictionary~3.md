# Review of HigherTeichmullerTheoryDictionary (pull request #6376 at 489bfcd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 18 lines changed since `503f28b` found no finding. The generating-family statement of 4.1 in its integral form is now stated for any commutative ring `R`, field `K` over `R` and unit `ϖ`, which is true (the argument compares word lengths only), and the README sentence and the docstring agree with the new signature; the description's validation paragraph now names the AutomorphicBundles addition, and the title and description agree with this head. Two format notes are carried over and one question for the author stands; none blocks, and nothing is left for a human to decide beyond the final approval.

## N01 — In 3.2, `gap_k(g) = ν_k(g)·log q` uses `gap_k` over `F`, which 3.2 defines over `ℝ` and `ℂ` only

The identity (README line 555) is true with the non-archimedean singular values `σ_i = q^{−a_{i−1}}` of Conventions: `log(σ_k/σ_{k+1}) = (a_k − a_{k−1})·log q`. A clause "with the non-archimedean singular values of Conventions" would say which `gap_k` is meant.

## N02 — The module docstring could say where the Lie-group carriers of the 4.1 comparison are planned

The docstring of `Suggested.lean` says Tau Ceti has no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group. LieGroups declares `CartanInvolution`, `IwasawaData` and `kakDecomposition` in `TauCetiRoadmap/RepresentationTheory/LieGroups/Suggested.lean`, which this file cannot import; one clause saying so would point the reader to the planned carrier.

## Questions for the author

- 3.3 asks of a flow space a properly discontinuous, cocompact, isometric action of `Γ`, but not that the orbit maps `Γ → Γ̂` be quasi-isometries (GW12, Theorem 2.9(iii), lists that property; GGKW17, §2.1.3(2), derives it, which the Milnor–Švarc argument gives for geodesic spaces, and the spaces of 3.3 need not be geodesic). Do the clauses of 3.3 imply it? I could neither prove it in general nor build a counterexample; if it does not follow, 3.3 would need the orbit-map clause for 4.3's sentence on GGKW17's properties. (Carried from the review of `503f28b`; the text is unchanged.)

## Previous findings

The review of `503f28b` had no finding (no `R` item); its small corrections and format notes are accounted for here.

- C01 — repaired: the description now reads "outside the roadmap folder the diff changes only `TauCetiRoadmap/AutomorphicBundles/README.md`, where it adds §0.11", which is what the head shows.
- C02 — repaired: `isIntegralKAnosov_iff_of_generators` now assumes only `(R) [CommRing R] [Field K] [Algebra R K] (ϖ : Kˣ)`; the README says the statement "holds, and is stated, for any commutative ring `R`, field `K` over `R` and unit `ϖ`". No new problem.
- N01 — not repaired: README line 555 is unchanged; written again above as N01.
- N02 — not repaired: the module docstring is unchanged; written again above as N02.

## Verified sound

| statement | instances tried | values computed, README side | values computed, other side | result | change |
|---|---|---|---|---|---|
| 4.1 `isIntegralKAnosov_iff_of_generators`, any `R`, `K`, `ϖ` | `S`, `S′` finite; `ι` empty; `d = 0`; `R` not a DVR (no `g` with exponents); zero ring | from `c\|γ\|_S − C ≤ ν`: `c′ = c/max(m,1)`, same `C`, `m = max_s \|s\|_{S′}` | `\|γ\|_{S′} ≤ m\|γ\|_S` gives `c′\|γ\|_{S′} ≤ c\|γ\|_S`; trivial `Γ`: both sides hold; no exponents: both vacuous; `R = 0` has no algebra map to a field | true in both directions without the DVR hypotheses | none |
| 4.1 `isIntegralKAnosov_conj_iff` (untouched, cited by the changed sentence) | signature after the change | "only the conjugation item needs the hypotheses of the setting" | elaborated type keeps `IsDomain`, `IsDiscreteValuationRing`, `IsFractionRing`, `hϖ₀`, `hϖ` | agrees | none |
| AutomorphicBundles §0.11, degenerate Check | `f = id_G` | `ι : P → P ×^G G`, `t ↦ [t, 1]`, an isomorphism | `[tg, 1] = [t, g] = [t, 1]·g`: equivariant map of right `G`-torsors; SchemeAndStackFoundations §1.15 *Torsor.hom_isIso* | agrees | none |
| AutomorphicBundles §0.11, non-example | trivial `𝔾_m`-torsor over `ℚ` | `(t, g′) ∼ (2t, g′/2)`; images `[t, g′⁻¹v]` and `[2t, 2g′⁻¹v]` | `2 ∈ 𝔾_m(ℚ)`; `[2t, 2g′⁻¹v] = [t, 2·2g′⁻¹v] = [t, 4g′⁻¹v] ≠ [t, g′⁻¹v]` for `v ≠ 0` | not well defined, as stated; the base makes `2` a point | none |
| description | validation paragraph; dependencies | "changes only `TauCetiRoadmap/AutomorphicBundles/README.md`" ; depends on CoarseGeometryOfGroupsDictionary | diff outside the folder: that file only; the nine other suppliers have folders on main | agrees | none |

The rows for the untouched statements stand as in the previous review, of `503f28b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1, generating sets | CoarseGeometryOfGroupsDictionary §1.4 | yes, at its open head | yes | `\|g\|_Q ≤ M·\|g\|_P`, `M = max_i \|P.val i\|_Q`, for finite generating families |
| AutomorphicBundles §0.11, degenerate Check | SchemeAndStackFoundations §1.15 | yes, on main | yes | *Torsor.hom_isIso*: equivariant maps of torsors are isomorphisms; fpqc torsors for `G` flat affine, the hypotheses of §0.11 |
| AutomorphicBundles §0.11, needs line (unchanged) | SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes | as in the previous review |

- Source locators checked this round: 0 (the changed passages carry none; the seeded target 4.1 was checked where it falls in them: its changed sentence cites a roadmap section only).
- Library declarations: `Group.Generators.wordLength`, `IsDiscreteValuationRing`, `IsFractionRing`, `DoubleCoset.doubleCoset`, `TauCeti.diagGL` resolve in the elaboration of the changed file.
- Cross-roadmap citations resolved: 2 in the changed passages (table above); no id cited is dropped by an open pull request.
- `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems), no `set_option`. `#check @isIntegralKAnosov_iff_of_generators` and `#check @isIntegralKAnosov_conj_iff`: the first has exactly the binders `R`, `[CommRing R]`, `K`, `[Field K]`, `[Algebra R K]`, `ϖ`, `S`, `S'`, `k`, `ρ` and `[Finite ι] [Finite κ]`; the second keeps the setting's hypotheses.
- One-tactic probe of the changed theorem on a copy (`simp [IsIntegralKAnosov]`, `rfl`, `tauto`, `Iff.rfl`): none closes it.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`. Outside the folder the pull request changes only `TauCetiRoadmap/AutomorphicBundles/README.md` (the §0.11 addition; since `503f28b`, two of its Checks).
- Title and description read against this head: no sentence contradicted; the pull request adds the roadmap, removes nothing, and names its one supplier addition and its one open supplier.

Overlap check: read CoarseGeometryOfGroupsDictionary (open), RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces, as in the previous review; the change touches no shared object. Limit sets of convergence actions: CoarseGeometryOfGroupsDictionary §5.1, a different object from 5.1 here; vector-valued distance: RealSemisimpleLieGroups §5.5, cited; `KAK`: LieGroups Layer 9, cited.

Source independence: changed passages only; 3 passages (the generating-sets sentence of 4.1, the docstring of `isIntegralKAnosov_iff_of_generators`, the two Checks of AutomorphicBundles §0.11) compared with 0 sources, since none cites or follows a source; none shared. Largest share and contents comparison stand as in the review of `503f28b` (GGKW17 and DGK24, 20 each of about 121 locators; independent); no layer was added, removed or reordered.

Research link: Layers 3–4 and 6–9 state the notions in which Guichard–Labourie–Wienhard (2026) formulate Θ-positive representations and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024) the Cayley correspondence; Layers 1–2 and 5 those of Blayac–Viaggi (2025) and Danciger–Guéritaud–Kassel on divisible and convex cocompact sets. Rests on the README's Downstream consumers and on BCGGO24 §§5–6, BV25 §3.1 and DGK24 §1, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
