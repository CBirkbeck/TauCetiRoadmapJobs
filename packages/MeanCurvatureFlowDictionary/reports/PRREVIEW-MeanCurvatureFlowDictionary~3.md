# Review of MeanCurvatureFlowDictionary (pull request #6329 at 41616f9)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The previous review had no findings; both of its small corrections are repaired (the round-ball Check of 6.4 now asks for (N − 1)/R < H_trig, and the scope cites Varifolds Layer 6 as it is on main instead of a section that only the open Varifolds revision has), and the repairs introduce nothing new. The title and description agree with this head. For the human reviewers: once the open Varifolds revision also merges, the Gaussian area for 1 ≤ k ≤ N is stated in both roadmaps, and which then cites the other is theirs to decide.

## Previous findings

The previous review, of `f2b6b71`, had no findings (no R01); its two small corrections are accounted for here.

- C01 — repaired: the scope now reads "of which the range 1 ≤ k ≤ N is that of Varifolds Layer 6" (README line 1269), true on main; the description now says the pull request does not wait for the Varifolds revision, in agreement with its merge-order paragraph.
- C02 — repaired: the third Check of 6.4 (README line 1156) now reads "(N − 1)/R ≤ γ and (N − 1)/R < H_trig", so the first smooth piece has positive length.

## Verified sound

| statement | instances tried | values computed (README / source or supplier) | result | change |
|---|---|---|---|---|
| 6.4 round-ball Check (changed) | radius R, N ≥ 3; (N−1)/R < H_trig; the excluded case (N−1)/R = H_trig | H(t) = (N−1)/√(R² − 2(N−1)t); reaches H_trig at t₁ = (R² − (N−1)²/H_trig²)/(2(N−1)) > 0 iff (N−1)/R < H_trig; equality gives t₁ = 0, no piece [t₀, t₁] with t₀ < t₁ | holds as now written | none |
| 6.4 round-ball Check, items 1–3 | same ball on [0, t₁] | item 1: H ≤ H_trig on [0, t₁], equality only at t₁; item 2: empty collection; item 3: H = H_trig > H_th on the one component; λ₁ + λ₂ = 2/r ≥ β(N−1)/r iff β ≤ 2/(N−1), and β < 1/(N−2) ≤ 2/(N−1) for N ≥ 3 | holds; agrees with Haslhofer–Kleiner (surgery) Remark 1.18 (unit ball there) | none |
| Scope sentence on 1.5 and Varifolds Layer 6 (changed) | Varifolds on main; the open Varifolds revision | main: Layer 6 opens "From here on 1 ≤ k ≤ N", conventions "0 ≤ k ≤ N; from Layer 6 on, 1 ≤ k ≤ N", no §6.3b; the revision has "6.3b Gaussian area" in Layer 6 | true on main and after the revision | none |
| 1.5 against the scope sentence | k = 0, S⁰ = {±1} | F with k = 0 has factor (4πt₀)⁰ = 1, sup → 2 (1.4 Check); k = 0 lies outside 1 ≤ k ≤ N, so 1.5 is the wider statement, as the scope says | consistent | none |

The rows for the untouched statements stand as in the previous review, of `f2b6b71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | Varifolds Layer 6 | yes (main) | yes: the layer's standing range 1 ≤ k ≤ N | a scope sentence, not a `*Needs:*` citation; the citation of §6.3b is gone |

- Source locators checked against the text: 2 (Haslhofer–Kleiner (surgery) Definition 1.17 and Remark 1.18, HaslhoferKleinerSurgery lines 229–249); both support the changed Check; the source's example is the unit ball, the README's the ball of radius R with the strict inequality the definition needs. Of the seeded sections only 6.4 falls in the changed passages.
- Cross-roadmap citations resolved: 1 changed (Varifolds Layer 6, on main); the five supplier roadmaps the description names (Varifolds, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary, GeometricMeasureTheory, CalibratedGeometry) are all on main and are the five `### From TauCetiRoadmap.…` subsections of the contracts.
- Library declarations: none touched by the change; no Lean line changed.
- Dependency check: `depcheck: 26 roadmaps, 113 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks, run again on this head: all pass. Nothing changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else, as at `f2b6b71`; the file is unchanged, so the one-tactic probe and the signature comparison of the previous review stand.
- Title and description against the head (step 8): the summary block and the prose were read sentence by sentence. Confirmed: the pull request adds the roadmap (not on main; README, `Suggested.lean`, `metadata.toml`); thirty sections in six layers; the four headline statements with the constants of the README's summary (r² = 2j; α ≤ n, β ≤ 2/n; α ≤ n − 1, β ≤ 1/(n − 1)); the sphere radius √(R² − 2nt); the five suppliers; that the open Varifolds revision has §6.3b in a layer with 1 ≤ k ≤ N while 1.5 here takes k ≥ 0; that the scope cites Layer 6 and not §6.3b; that the Lean imports no roadmap module. No sentence is contradicted and no change is left unstated.

Overlap check: read Varifolds (main and the open revision that adds §6.3b), MinimalSurfaces and SingularRicciFlows (main). Shared: the Gaussian area of a measure, stated here (1.5, every k ≥ 0) and as §6.3b of the open Varifolds revision (1 ≤ k ≤ N). A revision of a roadmap on main is not a supplier, so 1.5 keeps its statement and the README no longer cites the revision's numbering; the matter is with the human reviewers, as in the previous review. Nothing else is shared.

Source independence: changed passages only; 2 passages compared with 1 source (the Check of 6.4 beside Haslhofer–Kleiner (surgery) Remark 1.18; the scope sentence has no source), none shared beyond the standard names. No layer was added, removed or reordered, so the arrangement was not compared again; the previous review found it independent (largest share Daniels-Holgate, about 20 of about 150 locators).

Research link: Layers 1–4 are the vocabulary of the generic-flow theorems of Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025); Layer 5 that of Hershkovits–White (2020) and Chodosh–Daniels-Holgate–Schulze (2024); Layer 6 that of Haslhofer–Kleiner (2017) and Daniels-Holgate (2022). Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (Mem. AMS 1994): paywalled and recorded as uncertified; cited for attribution only, untouched by the change and not opened.

## Source issues

- none

## For the human reviewers

- The open Varifolds revision #6212 adds §6.3b, the Gaussian area for 1 ≤ k ≤ N; 1.5 here states it for every k ≥ 0 (README line 1269). After both merge the case 1 ≤ k ≤ N stands in both; which cites the other is yours to decide.
- Two sources are preprints only: Lahiri (arXiv:1705.08789), cited for the list of equivalent formulations in 3.1, and Ilmanen's lectures (arXiv:2601.21952), cited for the subsolution form in 5.2–5.4. Every definition they support also has a refereed source.
