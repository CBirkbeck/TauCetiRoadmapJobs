# Review of InstantonFloerTheory (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is byte-identical to the one read at `2279c5e` (the head only merges `main`), and this round read the pull request's title and description against the head. They describe the change to this folder correctly: one sentence of §9.4 now says "momentum map", with no statement, heading, citation or Lean declaration touched. There are no findings, no small corrections and no format notes; one point of project policy on terminology is left for the human reviewers.

## Previous findings

- The previous review, of `2279c5e`, had no finding, small correction or format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.4, the one sentence the pull request changes: the finite-dimensional endpoint is not obtained solely from curvature being a momentum map | Supplier's conventions (GaugeQuiltFieldTheory supplier contract for HamiltonianReduction R5): generator `−d_Aξ`, `Ω=∫B(a∧b)`, `⟨μ,ξ⟩=∫B(F_A,ξ)` | `Ω(−d_Aξ,a)=−∫B(d_Aξ∧a)`; `dμ_ξ(a)=∫B(d_Aa,ξ)=∫B(a∧d_Aξ)=−∫B(d_Aξ∧a)` by Stokes on closed Σ. Equal; the identity carries no Maslov or index data | True; supplier at this head names the same map "momentum map" | none |

The rows for all other statements stand as in the previous review, of `2279c5e`: the folder is byte-identical to the one it read.

- Source locators checked against the text: 0 this round (no passage changed since `2279c5e`; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 (`Suggested.lean` declares nothing; the change cites none).
- Cross-roadmap citations resolved at this head: 2 (GaugeQuiltFieldTheory §1.5 and its supplier contract for HamiltonianReduction R5, both reading "momentum map" for the curvature map the changed sentence names).
- Record: the folder's change against the merge base `29845f9` is one line of README §9.4 (one insertion, one deletion); the same 11 layers and headings; no item removed or reduced; no occurrence of "moment map" remains in the folder.
- Pull request text against the head: the title names the rename; InstantonFloerTheory is in the description's list, and the 13 roadmaps listed plus the SymplecticGeometry family are exactly the folders the diff changes (22 files); "The completed roadmaps are left alone" holds (no file under `Completed/` in the diff); "Only comments change in the Suggested.lean files" holds (three Lean files, docstring and comment lines only; this folder's is unchanged); "Every renamed heading keeps its old link anchor" holds (11 renamed headings, each preceded by its `<a id>` line; none in this folder); "written without a hyphen" holds (no "momentum-map" in the changed files); the ConvexityToric T2 title and its two citations in BordismFormalGroups agree; the order against the conflicting open pull requests is stated.
- Changes outside the folders the pull request owns: none (the diff against `main` restricted to everything else is empty).
- Dependency check: `depcheck: 34 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks at this head: all passed.
- Elaboration of `TauCetiRoadmap/InstantonFloerTheory/Suggested.lean` with `lake env lean`: exit 0, no output, no warning (the file states no declaration, so there is nothing for a `#check @name` comparison or a one-tactic probe).

Overlap check: read GaugeQuiltFieldTheory, HeegaardFloer, FourManifolds; the odd-bundle surface moduli space is shared with GaugeQuiltFieldTheory and owned there (GQ1), cited here; cylindrical ASD analysis is owned here (Layers 3–4); the compact four-dimensional SU(2) core is owned by FourManifolds Layer 5, cited here. Nothing moved. The other open pull requests listed as overlapping conflict only in `TauCetiRoadmap/GeometricQuantization/README.md` and `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md`, not in this folder, and the description states the order (they go first, the rename is reapplied).

Source independence: changed passages only: no passage changed since `2279c5e`, so 0 passages compared this round (an earlier review compared the one renamed sentence with `dfl07032` and `dfl07038`, none shared); largest share Donaldson, *Floer Homology Groups in Yang–Mills Theory*, about 53 of 159 page locators by mention; contents not compared (the diff adds, removes and reorders no layer; that book is not in an open repository and was not read).

Research link: Layers 9–10 state the admissible Atiyah–Floer isomorphism of Daemi–Fukaya–Lipyanskiy (2021); Layers 7–8 state Frøyshov's reduced groups (1999), Scaduto's framed decomposition (2014), Kronheimer–Mrowka excision (2008) and Chen–Scaduto nilpotency (2016); rests on the README's overview and references and on `dfl07032` §1.

## Not verifiable

- Donaldson, *Floer Homology Groups in Yang–Mills Theory*: not in an open repository; none of its locators lies in changed or affected text, so none was needed.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces the name "moment map" by "momentum map" across roadmaps while the Tau Ceti declarations keep `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; whether prose and library names may differ is a project choice.
