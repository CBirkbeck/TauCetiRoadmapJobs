# Review of GeometricSatakeAndFusionPartII (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `6844336`. The change replaces the declared supplier gap for descent of normality in §7.6 by a five-line argument on pinned Mathlib and Tau Ceti declarations; the argument is correct, needs no noetherian hypothesis, and was elaborated from exactly those five declarations. No finding; two small corrections (the inherited supplier gaps, and one stale layer name in the Layer 7 dependencies) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The README still declares 30 supplier gaps inherited from `main`

Carried, with the count updated: the README has 31 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions; `main` has 43, and this pull request removes 12 (the twelfth, fpqc-normality-descent, at this head) and adds none. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## C02 — The Layer 7 dependencies still cite "DiamondsAndVStacksPartII D11", a layer that roadmap no longer has

The *Needs:* lines of §§7.1 and 7.5 now cite "DiamondsAndVStacksPartII Layers D11a–D11c", which are the three layers that roadmap has on `main` ("Layer D11a: Kimberlites and tubular neighbourhoods", "Layer D11b: Richness and connected components", "Layer D11c: π-adic kimberlites and specialization triples"). The Dependencies paragraph of Layer 7 (line 1016) was left with "DiamondsAndVStacksPartII D11;", so the layer's summary and the two lines it summarises name the same supplier differently, and a reader looking for a layer "D11" finds none. Writing "Layers D11a–D11c" there as well repairs it.

## N01 — From Layer 6 to the supplier contracts, 43 lines of the README still give locators by line number in a text extraction (the first is in the opening of Layer 6, line 797; "GL line 61" and "GLX line 749" stand in the statement of §7.6 beside the changed route), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Layers 0–5 have none.

## Previous findings

- The previous report, of `6844336`, has no finding.

Of its other remarks: C01 is carried as C01 (one gap fewer). N01 is carried as N01. Its C02 and C03, repaired there, concern the description; see `## Not verifiable` for what of the description could be read this round.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §7.6 route and Tau Ceti contract: normality descends along every flat surjective morphism of schemes, no noetherian hypothesis | general `f : X ⟶ Y` flat, surjective, `X` normal, elaborated; `Spec O_Ĕ → Spec O_E`; negative control `A = ℤ_p + pO_L`, `L/ℚ_p` unramified of degree 2 | Lean: `IsNormalScheme Y` proved in five lines from exactly the five cited declarations, no error. DVR extension: flat, local, surjective. Control: `A ⊗ W(𝔽̄_p)` not normal, so no contradiction with descent | true | none |
| §7.6 statement (untouched) against the changed route | base change `X ⊗ O_Ĕ → X` of the model | flat (base change of flat) and surjective (base change of surjective `Spec O_Ĕ → Spec O_E`); stalk map `O_{X,x} → O_{X',x'}` flat local ⇒ faithfully flat ⇒ injective; subring of a domain; integrally closed by `bB ∩ A = bA` | route supports the statement | none |
| `flat_standardChainScheme_hom` (§2.5) under the new import header | header `Mathlib.AlgebraicGeometry.Morphisms.Flat`, `Mathlib.RingTheory.DiscreteValuationRing.Basic`, the Tau Ceti module | elaborates; elaborated type unchanged: `Irreducible π → StrictMono a → Flat (standardChainScheme O π q a).hom`, binders `IsDiscreteValuationRing`, `IsAdicComplete`, `PerfectField` all present | statement as in the previous review | none |
| Gap count | `gap:` labels at merge base and head | 43 at base, 31 at head (30 and `gap:name`); `fpqc` occurs only in the unrelated loop-representability contract | 12 removed, none added | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | DiamondsAndVStacksPartII Layers D11a–D11c | yes, on `main` (three layer headings) | yes: kimberlites, tubes, specialization triples; the tube-stalk comparison itself stays the declared contract general-tube-cohomology | changed |
| §7.1 | DiamondsAndVStacksPartII §D11.5 | yes ("Tubular neighbourhoods and the spectral specialization map of smelted kimberlites") | yes | untouched item |
| §7.1, §7.5 | GeometricSatakeAndFusion GS4, §4.17 | yes ("Integral local models and admissible special fibres") | yes | untouched item |
| §7.5 | DiamondsAndVStacksPartII Layers D11a–D11c | yes, as above | yes | changed |
| §7.5 | DiamondsAndVStacksPartII §D11.21 | yes ("Connected tubes descend along surjections with connected reduction fibres") | yes | untouched item |
| §7.5 | GeometricSatakeAndFusion GS0, §0.40 | yes ("Connected fibres of the Iwahori-to-parahoric admissible projection") | yes | untouched item |
| §7.6 | DiamondsAndVStacksPartII §D11.20 | yes ("Normality of weakly normal formal schemes through connected tubes"; `k` algebraically closed, `A` flat weakly normal π-adically complete, `A[1/π]` normal) | yes: the criterion applied after the base change that the changed sentence descends from | untouched item |
| §7.6 | DiamondsAndVStacksPartII §D10.12 | yes ("Proper flat normal schemes over O_E are determined by their v-sheaves") | yes | untouched item |
| §7.6 | SchemeAndStackFoundations §§0.8, 0.30, 4.13 and §1.1 | yes, all four headings on `main` | yes (flatness over Dedekind bases, normal schemes, Serre's criterion, descent) | untouched item |

- Changed passages read in full: the *Needs:* lines of §§7.1, 7.5 and 7.6, the route of §7.6, the Layer 7 dependencies, the added paragraphs of "From Mathlib" and "From Tau Ceti", the removed contract paragraph, the import header of `Suggested.lean`.
- Library declarations opened at the pin (5): `AlgebraicGeometry.Flat.stalkMap` (Mathlib/AlgebraicGeometry/Morphisms/Flat.lean), `RingHom.FaithfullyFlat.injective` (Mathlib/RingTheory/RingHom/FaithfullyFlat.lean), `AlgebraicGeometry.Scheme.Hom.faithfullyFlat_stalkMap` (TauCeti/AlgebraicGeometry/Morphisms/Flat/Basic.lean), `TauCeti.IsIntegrallyClosed.of_faithfullyFlat` (TauCeti/RingTheory/Flat/IntegrallyClosed.lean; integral closedness in the total ring of fractions, no domain or noetherian hypothesis), `TauCeti.AlgebraicGeometry.isNormalScheme_iff_forall_stalk` (TauCeti/AlgebraicGeometry/Scheme/Normal.lean). Each says what the contract paragraph says of it, in the file named. The pinned Tau Ceti has no single declaration for the descent of `IsNormalScheme` along a flat surjection, so the five are the right citation.
- Cross-roadmap citations resolved: 9 rows above, all on `main`.
- Source locators checked against the text: none this round; the seeded sample falls in no changed passage (§§7.2 and 7.4 are untouched), and the changed sentences cite no source.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at the one theorem is the only warning.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII; nothing shared. No open pull request drops an id this README cites; #5417 merges cleanly with this head. The ids two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; 2 passages compared (the route sentence of §7.6 and the Tau Ceti contract paragraph), with 0 sources, since neither cites or follows one (the argument is the standard one, stated in the README's words); largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The description as available this round is cut after its paragraph on CountingBundlesAndHallAlgebrasOfCurves. The part read agrees with the head: it says that fpqc-normality-descent becomes "a citation of pinned declarations in §7.6", and its counts (121 citations and 18 statements by the consumer, 139 in the title) are consistent with this folder's share of 12. The later paragraphs on §7.9, on `Suggested.lean` and on the order against #4628 and #4629, which the previous review read and passed, were not read again; whether they mention the new import header was not checked.
- The count in the title (139 across all folders) was not recounted; this folder's share was.

## Source issues

- none

## For the human reviewers

- none
