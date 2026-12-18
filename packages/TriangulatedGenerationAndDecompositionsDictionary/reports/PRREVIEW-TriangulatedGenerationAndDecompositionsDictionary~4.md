# Review of TriangulatedGenerationAndDecompositionsDictionary (pull request #6850 at 3b71ffd)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of 0 changed lines in the folder since 0ce4487; the one change of the pull request since then is a section citation inside its DGAInfinity addition (§5.7), and it is correct. The title and description were read against this head: one sentence of the description drops the fullness hypothesis of the K₀ basis, and its validation line counts no path outside the folder although the addition is one. Two small corrections and one format note (carried), none blocking. Three points remain for the human reviewers.

## C01 — The description says a Hom-finite exceptional collection gives a basis of K₀; it is a full one that does

The description's prose reads: "A Hom-finite exceptional collection gives an admissible hull, the decomposition ⟨Ku, E₁, …, Eₙ⟩ and a basis of K₀." A reader takes the three conclusions under one hypothesis. The head states the third under another: README 3.1(iv) and `exists_basis_K0_of_isFull` assume the collection full and T essentially small, and no Hom-finiteness. Without fullness the sentence fails: on D^b(coh ℙ¹) the collection (𝒪) is exceptional and Hom-finite, K₀ = ℤ², and the one class [𝒪] is no basis. The summary block above it has it right ("a full exceptional collection gives a basis of K₀").

Text that would be right: "A Hom-finite exceptional collection gives an admissible hull and the decomposition ⟨Ku, E₁, …, Eₙ⟩; a full one gives a basis of K₀."

## C02 — The validation line says the diff outside the folder has no path, and the supplier addition is one

The description's validation line says that the diff has "0 path(s)" outside the roadmap's folder, and it stands two paragraphs below "Supplier addition: `TauCetiRoadmap/DGAInfinity` §5.7". Against main the pull request changes `TauCetiRoadmap/DGAInfinity/README.md` (33 added lines, the unit §5.7) and nothing else outside the folder. Text that would be right: "outside the folder the diff has one path, the supplier addition to `TauCetiRoadmap/DGAInfinity/README.md`".

## N01 — DGAInfinity's list of downstream consumers has no entry for this roadmap

Carried. The addition of §5.7 adds the unit only. An entry under DGAInfinity's Downstream consumers naming this roadmap and the sections it uses (§§3.5, 5.2, 5.4, 5.5, 5.7, 8.1, 9.1) would let a reader of DGAInfinity find the consumer of the new section.

## Previous findings

The previous report (of 0ce4487) had no finding. Its one format note:

- N01 — not repaired: DGAInfinity's Downstream consumers names no entry for this roadmap; written again above as N01.

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| DGAInfinity §5.7 route, "strictly unital right A∞ modules (§§2.4, 5.1)" | DGAInfinity §2.4 and §5.1 read at this head; one-object category of a field k | §2.4: A∞ modules, Yoneda functor; §5.1: defines strictly unital A∞ modules and D_∞(A). For k: modules = complexes, D_∞(k) = D(k) | citation correct; §5.1 is where the cited notion is defined |
| 9.1(i), A∞ case, via DGAInfinity §5.7 | k in degree 0; twisted objects on 0, 1, 2 terms | no terms: zero object; cone(0 : k → k) = k ⊕ k[1], 1 cone for r = 2; cone(id) = 0 | holds; statement of §5.7 unchanged since 0ce4487 |
| 3.1(iv), `exists_basis_K0_of_isFull`, against the description's sentence (C01) | D^b(coh ℙ¹): (𝒪) and (𝒪, 𝒪(1)) | K₀ = ℤ²; (𝒪): 1 class, rank 2, not a basis; (𝒪, 𝒪(1)) full: [𝒪], [𝒪(1)] a basis | README and Lean right (fullness assumed); description sentence wrong |
| Description, "Levels are identified with Mathlib's `ObjectProperty.triangEnvelopeIter`" | pinned Mathlib, `Mathlib/CategoryTheory/Triangulated/Generators.lean`; README 1.1(i) | declaration present; README: ⟨𝒢⟩_(n+1) = `triangEnvelopeIter 𝒢 n` for nonempty 𝒢; ∅: zero objects against the empty class | true, with the README's nonemptiness proviso |

The rows for the untouched statements stand as in the previous review, of `0ce4487`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DGAInfinity §5.7 | yes (added by this pull request) | yes | triangulated structure of H⁰(tw A), cones, image of tw A′; its route now cites §§2.4, 5.1, both on main |

- Change since 0ce4487: 1 line, in `TauCetiRoadmap/DGAInfinity/README.md`, inside the added unit §5.7 ("(§2.4)" became "(§§2.4, 5.1)"); the folder's three files are unchanged.
- Supplier addition against main: 33 added lines, the unit `### 5.7` alone, after `### 5.6` and before `### Examples`; no old line changed; main has no §5.7 of its own; no other path outside the folder changes.
- Suppliers: TensorTriangularGeometryDictionary, DGAInfinity, EnhancedDerivedSheaves, SchemeAndStackFoundations, StratifiedAlgebras, TiltingTheory, VStackSheavesAndLisseCategories are on main; MotivicHomotopyAndCobordismDictionary and MinimalModelProgramDictionary are open new roadmaps, both named in the description's list of dependencies.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: `sorry` the only warning, at the 9 theorems (lines 91, 102, 114, 155, 166, 176, 184, 208, 248).
- Pull request text: title, summary block and 7 paragraphs of prose read against the head and the 20 declarations; 2 sentences corrected (C01, C02); the rest agrees (new roadmap, three files, the §5.7 addition at the end of Layer 5 cited from 9.1, "given a strictly unital model").
- Venues checked for the scope line: 5 (Rouquier, Kuznetsov, Alonso–Jeremías–Souto, Dimitrov–Haiden–Katzarkov–Kontsevich by search of bibliographic records; Bondal–Van den Bergh from the bibliographies of Rouquier2008 line 2640 and DimitrovHaidenKatzarkovKontsevich2014 line 1576).

Overlap check: read DGAInfinity (the changed passage and §§2.4, 5.1), TensorTriangularGeometryDictionary and RealizationAndSimpleMindedCollections as in the previous review; ownership unchanged (twisted objects, Perf: DGAInfinity; compact generation, Bousfield subcategories: TensorTriangularGeometryDictionary; silting: here); nothing else shared. No other open pull request adds §5.7 to DGAInfinity.

Source independence: changed passages only; the change adds a section number and no prose, so 0 passages compared; largest share Kuznetsov2014, 11 of 84 source citations; contents not compared again (no layer added, removed or reordered): independent as in the previous review.

Research link: Layers 2, 3, 5 state the vocabulary of Kuznetsov–Shinder 2025 and Kuznetsov 2014; Layer 4 that of Gorchinskiy–Orlov 2013 and Krah 2024; Layer 7 that of Neeman 2026 and 2024; 2.3 that of Fargues–Scholze 2021 and Hamann–Hansen–Scholze 2026; Layer 8 that of Dimitrov–Haiden–Katzarkov–Kontsevich 2014; 9.1 that of Ganatra–Pardon–Shende 2024. Rests on the sources read.

Scope: mainstream mathematics — triangulated categories; headlines stated in Kuznetsov, Proc. ICM Seoul 2014 vol. II; Rouquier, J. K-Theory 1 (2008); Bondal–Van den Bergh, Mosc. Math. J. 3 (2003); Alonso–Jeremías–Souto, Trans. AMS 355 (2003); Dimitrov–Haiden–Katzarkov–Kontsevich, Contemp. Math. 621 (2014). Venues verified by bibliographic search; no source is the author's; base is Mathlib's pretriangulated categories.

## Not verifiable

- The nine theorems are `sorry`; their truth was checked on paper in the review of 030ec59, not in Lean.
- The description's account of its own history (the number of review and red-team rounds) cannot be checked from the repository.
- TiltingTheory's open revision was not read in this re-review; the bullet about it below is carried.

## Source issues

- none

## For the human reviewers

- By its own Summary the roadmap proves no theorem of its papers; its headline theorems are the elementary closure and adjunction facts about the definitions (README, opening Summary). Whether a dictionary on those terms is wanted is yours to decide.
- TiltingTheory's open revision defines tilting objects of a triangulated category (its §T0.0a); 6.1 recalls the same definition to state 6.1(ii). Whichever merges second can cite the other.
- RealizationAndSimpleMindedCollections (open) lists silting objects among things no roadmap states (its scope section); that sentence goes stale when this roadmap merges.
