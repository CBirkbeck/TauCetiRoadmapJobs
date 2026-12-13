# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `9df4214`: five `*Needs:*` lines (§§F.2, F.3, F.4, 4.0, 4.3) whose citations of DerivedModuleAlgebra §1.T.1 and of ImaginaryQuadraticClassNumber H3.1–H3.2 now name Tau Ceti's module towers and §§3.1–3.2. Each new citation resolves and states what the section uses; no statement changed. No finding, no small correction, two format notes (one carried over); nothing is left for a human to decide in this folder.

## N01 — In §0.19 the letter `L` is both the coefficient field and the Lie-algebra functor (lines 655–669)

`dim_L M`, `L(G)`, `L_H` and `L_G` stand within a few lines of one another. A different letter for one of them (say `Lie(G)`) would remove the clash. Carried over; the text is unchanged.

## N02 — The same two suppliers are still cited by their former labels in seven other places

The five changed lines now write "ImaginaryQuadraticClassNumber §§3.1–3.2" and "Tau Ceti's module towers", while the text of §F.3 (line 1876), the construction of §4.3 (lines 2091, 2093), the Layer 4 Dependencies (line 2329) and the supplier contracts (lines 4599, 4656, 4758) still write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1". Both forms resolve (ImaginaryQuadraticClassNumber's note on former numbering, and DerivedModuleAlgebra's sentence sending §1.T.1 to the Tau Ceti tower declarations), so nothing is broken; one form throughout would read more easily.

## Questions for the author

- §F.9 asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2` by the route of §F.5, whose upper bound rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Both are behind paywalls and I could not read them. (Carried over; the text is unchanged.)

## Deferred findings

- D04 — stands

## Previous findings

The previous report, of `9df4214`, has no finding and no small correction.

- N01 — not repaired: §0.19 still writes `dim_L M` beside `L(G)`, `L_H` and `L_G`. Written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.3, Milnor sequence `0 → lim¹ H^(i−1) → H^i → lim H^i → 0` (its `*Needs:*` now cites `TauCeti.ComplexTower`) | towers `ℤ/pⁿ` (surjective) and `ℤ ←p ℤ ←p …` | first: `lim=ℤ_p`, `lim¹=0`; second: `lim=0`, `lim¹=ℤ_p/ℤ≠0`; pin has `exact_limOneToHomology_homologyToLim` under degreewise surjective difference map, §F.3's hypothesis | Holds; the cited declarations give the sequence used |
| §F.2 Check (`K=ℤ_p`, trivial `O`; `*Needs:*` changed) | resolution `O[[T]] →(T) O[[T]]`, tensored to `O →(0) O` | `H₀=coker 0=O`, `H₁=ker 0=O`; coinvariants of `H₀` alone give `O` in degree 0 only | Holds; unchanged |
| §4.3, `h_K=1` from CM reciprocity (citation now ImaginaryQuadraticClassNumber §3.1) | `E/ℚ` with CM by `O_K` | `j(E)∈ℚ`, so `H_K=K(j)=K` and `h_K=[H_K:K]=1`; §3.1 states `H_K=K(j(τ_D))` with its Artin isomorphism | Holds; §3.1 states what is used |
| §4.0 Check (`1+5M₂(ℤ₅)`; `*Needs:*` changed) | reduction mod 5; `#GL₂(𝔽₅)` | image of order `1`; `(25−1)(25−5)=480` | Holds; unchanged |

The diff changes no statement: the rows for the other statements of this folder stand as in the previous review, of `9df4214`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §F.2 | DerivedModuleAlgebra §§0.2, 1.1.1 | yes, on main | yes: derived tensor products; unbounded module derived Hom | unchanged ids |
| §F.2, §F.3, §F.4 | Tau Ceti `TauCeti.ModuleTower`, `TauCeti.ComplexTower` | yes, at the pin (`Algebra/Category/ModuleCat/Tower/Basic`, `Tower/Milnor/Basic`) | yes: `lim`, `limOne`, six-term and Milnor exactness | replaces DerivedModuleAlgebra §1.T.1, which that README sends to these declarations |
| §F.3 | DerivedModuleAlgebra §§0.2, 1.1, 1.1.1, S.1 | yes | yes: derived limits of towers, double-complex spectral sequence | |
| §F.3 | IntegralIwasawaTheory §2.0 | yes, at this head (`### 2.0 Finite-coefficient global duality and compact arithmetic cochains`) | yes: `arithmeticPoitouTate` for finite `p`-primary `A` over `G_{K,S}`, `S⊇S_p∪S_∞`, nine-term sequence, compact arithmetic cochains | untouched citation of the changed line; the same `Σ` hypotheses as §F.3 |
| §F.3 | ProfiniteCohomology Layers 5–12 | yes, on main (Layer 5 exact sequences … Layer 12 graded cup product) | yes: five-term sequence and transgression (Layer 5), change of groups, Shapiro, cups, all-degree cohomology, cohomological dimension | untouched citation of the changed line |
| §F.3 | ClassFieldTheory Layers 5, 10–13 | yes, on main (Layer 5 local invariant and duality; Layers 10–13 global carriers to norm theorems) | yes: local Tate duality, `eulerCharacteristic_finrank_fp` and `eulerCharacteristic_mixed` named in Layer 5 as §F.3 quotes them | untouched citation of the changed line |
| §F.3 | PadicMeasuresIwasawaAlgebras §5.2 | yes, at this head (`### 5.2 Compact inverse systems and topological Nakayama`) | yes: exact inverse limits of compact modules over countable-cofinal index sets, as the compact-limit step uses | untouched citation of the changed line |
| §F.4 | DerivedModuleAlgebra §§0.2, 1.1.1, 1.E.0 | yes | yes: finite models and perfect complexes | |
| §4.0 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: reciprocity on CM `j`-values through the Hilbert class field | former label H3.1, mapped by that README's note on former numbering |
| §4.3 | ImaginaryQuadraticClassNumber §§3.1–3.2 | yes | yes: CM reciprocity; Siegel functions with exact phases | former labels H3.1–H3.2 |
| §§F.2–F.4, 4.0, 4.3 | IntegralIwasawaTheory §§2.0, 2.2, 4.1, 7.1–7.3, 10.0, 10.2; PadicMeasuresIwasawaAlgebras Layer 3, §§1.7, 4.2, 4.6, 5.1, 5.2; ProfiniteCohomology Layers 5–12; ClassFieldTheory Layers 5, 10–13; EllipticCurves Layers 1, 2, 4, 7; LFunctions Layer 6; Chebotarev; SchemeAndStackFoundations; EtaleCohomologyFoundations | yes, each heading or folder on main | as in the previous reviews | untouched citations of the five changed lines; headings re-resolved this round |

- Source locators checked against the text: 0 this round. The five changed lines are `*Needs:*` lines and carry no source locator; of the seeded sample only §4.3 has a changed passage, and it is that line.
- Library declarations opened at the pin: `TauCeti.ModuleTower` (`TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`), `TauCeti.ModuleTower.lim`, `subsingleton_limOne_of_surjective`, `TauCeti.ComplexTower` and `TauCeti.ComplexTower.exact_limOneToHomology_homologyToLim` (`Tower/Milnor/Basic.lean`).
- Cross-roadmap citations resolved: the 5 changed ones and the 30 untouched headings of the same lines; DerivedModuleAlgebra's supplier contracts list the tower declarations and its Layer 1 text sends §1.T.1 to them; ImaginaryQuadraticClassNumber convention 9 maps H3.1–H3.6 to §§3.1–3.6.
- Record against the merge base: no heading removed or retitled; six added; no Lean declaration removed, added or restated.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Pull request text: title and live description read against this head for every sentence naming this roadmap (§0.18 as a citation target, the row §§0.16–0.19, 1.15, F.9 with its consumers, F.7 and F.8 unused, the hypotheses of §§0.19, 1.15, F.9, the one changed Lean line); none is contradicted. The table sums to 35 units in 16 suppliers; the diff has 24 READMEs. "Five Lean files" counts a commit made after this head, in EllipticCurveModularityTotallyReal only; this head has four. The description has no summary block.
- Changes outside the pull request's own folders: none (`git diff origin/main...HEAD` touches 24 roadmap folders, all named as the pull request's own).

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and PadicFamilies (the closest-roadmap lists) as in the previous review, and DerivedModuleAlgebra and ImaginaryQuadraticClassNumber for the changed citations; nothing newly shared: module towers are Tau Ceti's, cited and not restated here, and the Ore-domain rank on `O[[U]]` is shared with CompletedCohomologyPartII §F.5 (D04). The one other open pull request that changes this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one: the second to merge renumbers its addition and its citations; this folder does not cite §SR.5.4.

Source independence: changed passages only. 5 passages compared (the five `*Needs:*` lines) with 0 sources: they are lists of supplier sections and library names, with no source wording; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §F.9 is the Hilbert Hida families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- The existence of the open uniform subgroup of step 2 of §0.19 is asserted, not proved, in the proof of Ardakov–Wadsley's Theorem A; the README says it rests on that source.

## Source issues

- none

## For the human reviewers

- none
