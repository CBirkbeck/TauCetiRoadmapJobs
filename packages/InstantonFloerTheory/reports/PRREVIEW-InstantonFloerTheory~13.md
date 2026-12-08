# Review of InstantonFloerTheory (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cdf5b6b`, and this round read the pull request's title and description against the head. The one small correction of the previous review is repaired (the edit to a completed roadmap's README is gone), and the title and description describe the change to this folder correctly: one sentence of §9.4 now says "momentum map", with no statement, heading, citation or Lean declaration touched. There are no findings, no small corrections and no format notes; one point of project policy on terminology is left for the human reviewers.

## Previous findings

- C01 — repaired: the pull request's diff against `main` no longer contains `Completed/AnalyticToricGeometry/README.md`; every changed file lies in one of the roadmap folders the pull request revises or in the SymplecticGeometry family index. (The previous review had no finding R01.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.4, the sentence the pull request changes: the finite-dimensional endpoint is not obtained solely from curvature being a momentum map | Supplier's conventions (GaugeQuiltFieldTheory supplier contract for HamiltonianReduction R5): generator `−d_Aξ`, `Ω=∫B(a∧b)`, `⟨μ,ξ⟩=∫B(F_A,ξ)` | `Ω(−d_Aξ,a)=−∫B(d_Aξ∧a)`; `dμ_ξ(a)=∫B(d_Aa,ξ)=∫B(a∧d_Aξ)=−∫B(d_Aξ∧a)` by Stokes on closed Σ. Equal; no Maslov information | True; the supplier at this head uses the same name, "momentum map", for this map | none |

The rows for all other statements stand as in the previous review, of `cdf5b6b`: the folder is byte-identical to the one it read.

- Source locators checked against the text: 0 this round (no passage changed since `cdf5b6b`; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 (`Suggested.lean` declares nothing; the change cites none).
- Cross-roadmap citations resolved at this head: 2 (GaugeQuiltFieldTheory §1.5 and its supplier contract for HamiltonianReduction R5, both reading "momentum map" for the curvature map the changed sentence names).
- Record: the folder's change against the merge base is one line of README §9.4 (one insertion, one deletion); the same 11 layers and headings; no item removed or reduced; no occurrence of "moment map" remains in the folder.
- Pull request text against the head: InstantonFloerTheory is in the description's list of renamed roadmaps; "The completed roadmaps are left alone" now holds (no file under `Completed/` in the diff); "Only comments change in the Suggested.lean files" holds (the three changed Lean files differ in docstrings and comments only, and this folder's Lean file is unchanged); "Every renamed heading keeps its old link anchor" holds (11 renamed headings in the diff, each preceded by an `<a id>` line; none in this folder); Lean identifiers unchanged, as stated.
- Changes outside the folders the pull request owns: none (the diff against `main` restricted to everything else is empty).
- Dependency check: `depcheck: 45 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks at this head: all passed.
- Elaboration of `TauCetiRoadmap/InstantonFloerTheory/Suggested.lean` with `lake env lean`: no output, no error, no warning (the file states no declaration, so there is nothing for a `#check @name` comparison or a one-tactic probe).

Overlap check: read GaugeQuiltFieldTheory, HeegaardFloer, FourManifolds; the odd-bundle surface moduli space is shared with GaugeQuiltFieldTheory and owned there (GQ1), cited here; cylindrical ASD analysis is owned here (Layers 3–4); the compact four-dimensional SU(2) core is owned by FourManifolds Layer 5, cited here. Nothing moved. The other open pull requests listed as overlapping conflict only in `TauCetiRoadmap/GeometricQuantization/README.md` and `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md`, not in this folder, and the description states the order (they go first, the rename is reapplied).

Source independence: changed passages only: no passage changed since `cdf5b6b`, so 0 passages compared this round (the previous review compared the one renamed sentence with `dfl07032` and `dfl07038`, none shared); largest share Donaldson, *Floer Homology Groups in Yang–Mills Theory*, about 53 of 159 page locators by mention; contents not compared (the diff adds, removes and reorders no layer; that book is not in an open repository and was not read).

Research link: Layers 9–10 state the admissible Atiyah–Floer isomorphism of Daemi–Fukaya–Lipyanskiy (2021); Layers 7–8 state Frøyshov's reduced groups (1999), Scaduto's framed decomposition (2014), Kronheimer–Mrowka excision (2008) and Chen–Scaduto nilpotency (2016); rests on the README's overview and references and on `dfl07032` §1.

## Not verifiable

- Donaldson, *Floer Homology Groups in Yang–Mills Theory*: not in an open repository; none of its locators lies in changed or affected text, so none was needed.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces the name "moment map" by "momentum map" across roadmaps while the Tau Ceti declarations keep `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; whether prose and library names may differ is a project choice.
