# Review of LocallyAnalyticRepresentationsOfLocalGroups (pull request #4856 at 63d529e)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `0383a67`, together with a check of the pull request's title and description against this folder. The one changed line is the Lie theory bullet of the scope section, which now names ArithmeticLocallySymmetricSpaces ALS.4.14 beside ALS.4.5 as the owner of Kostant's theorem; ALS.4.14 was read at this head and states what the bullet says, so the previous review's small correction is repaired and no finding remains. Accepted with two small corrections and no format note, none blocking: the description never says what the pull request does in this folder, and the six supplier gaps the roadmap has on main stay declared. Nothing is left for a human to decide.

## C01 — The description does not say what the pull request changes in this roadmap

A reader who comes to the pull request for this roadmap cannot learn from its text what happened to it. The description's prose names 49 of the 51 roadmaps whose README it changes; LocallyAnalyticRepresentationsOfLocalGroups appears only in the generated list of shared folders. ArithmeticLocallySymmetricSpaces §ALS.4.14 is listed under "New units", with no word on which gap it closes or which roadmap cites it, and the gap this folder loses, kostant-split-reductive, is not named anywhere. The description also says, roadmap by roadmap, how many contracts stay declared; for this one it does not.

The change against main is five lines of the README: 4.6 and its *Needs:* line, the Layer 4 dependencies, the Lie theory bullet of the scope section and the supplier contract for ArithmeticLocallySymmetricSpaces. A sentence that would be right, under "Citations in 28 consumer roadmaps": "In LocallyAnalyticRepresentationsOfLocalGroups, gap kostant-split-reductive, declared on ArithmeticLocallySymmetricSpaces, becomes a citation of that roadmap's new §ALS.4.14 (Kostant's theorem for an arbitrary split connected reductive group over a field of characteristic zero); 4.6, its *Needs:* line, the Layer 4 dependencies, Scope and ownership and the supplier contract cite it. Its other six contracts stay declared, as on main; `Suggested.lean` is unchanged."

## C02 — Six supplier gaps that the roadmap has on main stay declared

The roadmap still asks LocallyAnalyticDistributions for two statements (the lattice-sense comparison of barrelledness and Banach–Steinhaus; exactness of the completed tensor product on compact-type spaces) and SmoothRepresentationsOfLocalGroups for four (generic principal series, their Jacquet modules, finite length of parabolic induction, each over a coefficient field of characteristic zero or a finite extension of ℚ_p, and the ordered character map of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin, Lemma 3.22), in the "What … must provide" paragraphs of the supplier contracts (lines 1679, 1681, 1715–1721). They are on main already and this pull request neither adds nor changes them, so they do not block. The same repair as for the Kostant gap would close each: state it in the supplier as a new section at the end of the layer whose subject it is (LocallyAnalyticDistributions §0.0's layer; SmoothRepresentationsOfLocalGroups SR.2 and SR.3) and cite that section, or state it in this roadmap where it is special to it.

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — repaired: the bullet now ends "Kostant's theorem on the cohomology of a nilradical over a splitting field and for an arbitrary split connected reductive group over a field of characteristic zero (ArithmeticLocallySymmetricSpaces ALS.4.5 and ALS.4.14)" (line 1648).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Scope bullet on Kostant's theorem (the changed line), against ALS.4.14 at this head | hypotheses read; GL_2, λ = (k, 0), P = B; SL_2, λ = 0 | bullet: split connected reductive, char 0; ALS.4.14: same, P ⊇ B. GL_2: s·λ = s(k+½, −½) − (½, −½) = (−1, k+1) = ALS.4.14's H¹; SL_2: s·0 = −α | faithful |
| Scope bullet, clause on ALS.4.5 | heading and Scope of ALS.4.5 read | "over a splitting field": ALS.4.5 is titled so and is the case H = 𝐆_E of ALS.4.14 | faithful |
| 4.6 as it cites the two sections (text unchanged since `0383a67`) | GL_2, P = B, λ = (k, 0) | H_1(𝔫⁻, L(λ)) = 𝔫⁻ ⊗ V^(𝔫⁻) = (−1, 1) + (0, k) = (−1, k+1) = s·λ; H_0 = (k, 0) = 1·λ | holds |

The rows for the untouched statements stand as in the previous review, of `0383a67`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, Lie theory bullet | ArithmeticLocallySymmetricSpaces ALS.4.5 | yes, on main and at this head | yes: Kostant's theorem over a splitting field | unchanged citation |
| Scope and ownership, Lie theory bullet | ArithmeticLocallySymmetricSpaces ALS.4.14 | yes, at this head (added by this pull request; not on main) | yes: arbitrary split connected reductive group, char 0, P = M ⋉ N ⊇ B | its Needs line cites ALS.4.5, ALS.F.5, ALS.F.7 only |

- Source locators checked against the text: 0 new; the changed line carries no source locator, and the fifteen sampled targets lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved: 2 (ALS.4.5; ALS.4.14). Since `0383a67` the statement of ALS.4.14 changed only by a reference key after "Kostant's theorem holds"; its hypotheses and conclusion are the same.
- Record: the README at the merge base (`72435ad`) and at the head have the same 11 layers; no heading, item, section tag or Lean declaration is removed, retitled or added.
- Automatic checks: all passed for this folder; the changes in the other 50 roadmap folders are the pull request's own and no file outside `TauCetiRoadmap/` changes. Dependency check output: `depcheck: 33 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line (ArithmeticLocallySymmetricSpaces at line 64 of the merge order, this roadmap at 278; the ALS README does not name this roadmap).
- Elaboration: `lake env lean` on `TauCetiRoadmap/LocallyAnalyticRepresentationsOfLocalGroups/Suggested.lean` exits 0 with no output. The file is unchanged and declares no theorem (its docstring names the headlines as not statable), so there is no `#check` comparison and no one-tactic probe.
- Pull request text: read in full from the live description (it is longer than the quoted part). Checked against the head: "51 README files and twelve Lean files" (51 and 12 counted), ALS.4.14 among the new units, "Every cited roadmap is on main", no supplier added to or dropped from this roadmap, no section or declaration removed. Nothing about this folder is contradicted; what is left out is C01.
- Overlap check: read LocallyAnalyticDistributionsPartII, PadicHodgeParametersInLocallyAnalyticRepresentations and PadicLocalLanglandsForGL2QpPartII for the object the change touches (the third list is empty); Kostant's theorem is owned by ArithmeticLocallySymmetricSpaces ALS.4.5/ALS.4.14 and cited here, Kostant homology of nilradicals is owned here (4.6); nothing else shared. The one other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the changed clause of the scope bullet) compared with 1 source (SCH11, Théorème 4.10) and with ALS.4.14's wording, none shared; largest share DING25 (65 of about 280 locators at the last full review; no locator changed); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's Kostant homology (4.6) feeds Schraen's spectral sequence (Schraen 2011, Corollaire 4.9 and Théorème 4.10) and Ding's computation of Ext¹ of locally analytic GL_n(L)-representations (Ding 2024), which Layers 8–10 state; rests on the README's summary and on SCH11 p. 82.

## Not verifiable

- none: the changed line cites no source.

## Source issues

- none

## For the human reviewers

- none
