# Review of InstantonFloerTheory (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `5bf1356`. The change replaces "moment map" by "momentum map" in one sentence of §9.4 and alters no statement, hypothesis, locator, citation, heading or Lean declaration; the sentence stays true, agrees with the wording and normalisation of the supplier it rests on at this head, and the folder elaborates and passes the dependency check. There are no findings; one small correction (the pull request also edits a completed roadmap's README, which no folder review covers) and no format notes, and that same point is left for the human reviewers to decide.

## C01 — The pull request also changes `Completed/AnalyticToricGeometry/README.md`, a file outside every roadmap folder it revises

A reader of the folder reviews would take the pull request as reviewed in full, while one changed file belongs to none of the reviewed folders. The change there is one word in the scope paragraph: "symplectic moment maps" becomes "symplectic momentum maps" in the list of things outside that roadmap (one insertion, one deletion; the description names the file). It asserts nothing new and removes nothing from that record, so it is not raised as a finding here. The smallest change is either to move that one line to a pull request of its own, or to keep it and have the approving human confirm that line explicitly.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.4, changed sentence: the finite-dimensional endpoint (minimal Maslov number 4, Maslov image in 4ℤ) is not obtained solely from curvature being a momentum map | Momentum equation with the supplier's conventions: generator `−d_Aξ`, `Ω=∫B(a∧b)`, `⟨μ,ξ⟩=∫B(F_A,ξ)` | `Ω(−d_Aξ,a)=−∫B(d_Aξ∧a)`; `dμ_ξ(a)=∫B(d_Aa,ξ)=∫B(a∧d_Aξ)=−∫B(d_Aξ∧a)` (Stokes on closed Σ). Equal; says nothing about Maslov indices | True; the term names the same map as GaugeQuiltFieldTheory R5 adapter | none |
| §9.3 form against the supplier's (affected: same object as the renamed map) | `B=−tr₂/(4π²)` | README: `dθ(a,b)=(1/(4π²))∫tr₂(a∧b)=−Ω(a,b)`, so `Ω=−(1/(4π²))∫tr₂(a∧b)`; supplier: `∫B(a∧b)=−(1/(4π²))∫tr₂(a∧b)` | Agree | none |
| §9.4 Check, minimal Maslov number 4 (seeded sample; cited by the changed paragraph) | Strip of index ≤ 2 splitting a disc of Maslov ≥ 4; Maslov 2 control | Remaining index ≤ 2−4 = −2 < 0, so no disc bubbling; Maslov 2 would give grading ℤ/2, not ℤ/4 | True; source: `dfl07032` Theorem 1 (line 91), Proposition 2.27 (line 496) | none |
| §9.4, coherent orientations, Definition 2.37 locator (seeded sample) | Locator and printed page | `dfl07032` line 577, printed page 16 (foot at line 596); README says p. 16 | Matches | none |

- Source locators checked against the text: 3 (`dfl07032` Theorem 1, printed p. 4; Proposition 2.27, p. 14; Definition 2.37, p. 16), all of §9.4, the only seeded-sample section the change touches or affects. The other fourteen sampled sections are untouched and unaffected and were not re-read.
- Library declarations opened at the pin: 0 (`Suggested.lean` declares nothing and the change cites none).
- Cross-roadmap citations resolved at this head: 3 (GaugeQuiltFieldTheory GQ1 as owner of the surface moduli space, its README §1.5–1.6 and its statement of what InstantonFloerTheory IF9 consumes; HamiltonianReduction R5's momentum map as quoted in the GaugeQuiltFieldTheory supplier contract; HeegaardFloer's statement that InstantonFloerTheory IF3–IF4 owns the cylindrical analysis).
- Record: the README at the merge base and at the head have the same 11 layers and the same headings; no item removed or reduced; the only occurrence of "moment" in the folder at the merge base is the changed one, and none remains.
- Dependency check: `depcheck: 50 roadmaps, 225 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/InstantonFloerTheory/Suggested.lean` with `lake env lean`: no output, no error, no warning (the file states no declaration, so there is no `sorry`, no `#check @name` comparison and no one-tactic probe to make).
- Headline theorems: the four of the README's overview are all named in the module docstring as not statable, each with its missing carrier; the change does not touch them.
- Pull request text: the title and description name InstantonFloerTheory among the renamed roadmaps and call the change a pure rename with Lean identifiers unchanged; the head shows exactly that for this folder.

Overlap check: read GaugeQuiltFieldTheory, HeegaardFloer, FourManifolds; the odd-bundle surface moduli space is shared with GaugeQuiltFieldTheory and owned there (GQ1), cited here; cylindrical ASD analysis is owned here (Layers 3–4) and HeegaardFloer says so; the compact four-dimensional SU(2) core is owned by FourManifolds Layer 5, cited here. The change moves none of these. The other open pull requests listed as overlapping conflict only in files of other folders, not in this one.

Source independence: changed passages only: 1 passage compared with 2 sources (`dfl07032`, `dfl07038`), none shared (neither text contains "moment" or "momentum"); largest share Donaldson, *Floer Homology Groups in Yang–Mills Theory*, about 53 of 159 page locators by mention; contents not compared (the diff adds, removes and reorders no layer; that book is not in an open repository and was not read).

Research link: Layers 9–10 state the admissible Atiyah–Floer isomorphism of Daemi–Fukaya–Lipyanskiy (2021); Layers 7–8 state Frøyshov's reduced groups (1999), Scaduto's framed decomposition (2014), Kronheimer–Mrowka excision (2008) and Chen–Scaduto nilpotency (2016); rests on the README's overview and references and on `dfl07032` §1.

## Not verifiable

- Donaldson, *Floer Homology Groups in Yang–Mills Theory*: not in an open repository; none of its locators lies in the changed or affected text, so none was needed.

## Source issues

- none

## For the human reviewers

- Scope of the pull request: it changes `Completed/AnalyticToricGeometry/README.md` (one word, "symplectic moment maps" to "symplectic momentum maps", in the scope paragraph), a completed roadmap that none of the folder reviews covers.
- Terminology: the pull request replaces the name "moment map" by "momentum map" across roadmaps while the Tau Ceti declarations keep `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; whether prose and library names may differ is a project choice.
