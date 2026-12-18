# Review of HeegaardFloer (pull request #7146 at fa179e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `84200f8`. It checks M.5's switch to consuming CerfTheory §2.2 (the family normal form) and §2.5 (birth–death genericity, generic approximation and joining on closed manifolds) against CerfTheory at this head, recomputes the passage from CerfTheory's fold to M.5's halved local potential (critical points, values, indices and the birth/death sign agree), and reads the untouched passages that cite M.5; there is no finding, so the roadmap folder is accepted. Four small corrections, none blocking, concern pointers: the place of the conversion in CerfTheory, CerfTheory missing from Layer 1's Dependencies, F4.A still taking the Cerf path from M.5, and the open PseudoIsotopy roadmap citing M.5 for the jet transversality that moves to CerfTheory; nothing is left for a human to decide.

## C01 — The supplier contract credits CerfTheory §2.2 with the conversion to M.5's halved normal form, which §2.2 does not state

Under "From TauCetiRoadmap.CerfTheory" (lines 184–185), §2.2 is cited for the family normal form "with its conversion to the halved normalization of M.5". A reader who looks there finds only the rescaling `y = 3^(1/3) x₁` from Tau Ceti's `y³/3 − σ(t) y` form to `x₁³ + σ(t) x₁`, and nothing on halved quadratic coordinates. The comparison with M.5's `x₁³/3 ± (t−t₀)x₁ − Σx_j²/2 + Σx_j²/2` is item 7 of CerfTheory's Conventions, which M.5's own paragraph (line 650) already cites. The line would read: "§2.2 (the family normal form … at a birth–death point; its comparison with the halved normalization of M.5 is item 7 of CerfTheory's Conventions)".

## C02 — Layer 1's Dependencies do not name CerfTheory, which M.5 now needs

The Dependencies paragraph of Layer 1 (line 1458) names MorseTheory, DifferentialGeometry, AlgebraicTopology, GeometricCurrents, ComplexKahlerGeometry, CharacteristicClasses and Mathlib. M.5's *Needs:* line (line 745) now cites CerfTheory §2.2 and §2.5, so a reader of the layer's dependencies misses a supplier. Add "CerfTheory §§2.2 and 2.5" to that list.

## C03 — F4.A still takes the Cerf path from M.5, which now only consumes it

F4.A (§6.1, lines 3737–3738, and its *Needs:* line 3762) consumes "M.5's Cerf/handle comparisons" to turn a based Cerf path into diagram moves, translating critical-value exchanges and handle creation and cancellation into isotopies, handleslides and stabilizations. At this head M.5 consumes the Cerf theorem from CerfTheory §2.5 and keeps only the Morse chain changes. The effect of each event on a handle decomposition is CerfTheory §3.4, and the handle-move theorem is §3.5. CerfTheory no longer consumes this roadmap, so F4.A could now cite CerfTheory §2.5 (joining) and §§3.4–3.5 directly. It would keep M.5 only if the chain-level comparisons are also meant.

## C04 — The open PseudoIsotopy roadmap cites M.5 for the jet transversality that this change moves to CerfTheory

PseudoIsotopy (pull request #7162, a new roadmap) cites "HeegaardFloer §1.5 (jet transversality through order three, extended here to order four for the swallowtail)" in the *Needs:* line of its §2.1 (its README, line 123). Its contract with HeegaardFloer (line 338) lists "§1.5 (jet transversality and the parametrized birth–death normal form)". After this change M.5 no longer mentions jet transversality, and it consumes the normal form from CerfTheory §2.2. The relative jet transversality through order three is now CerfTheory §2.5's. The id §1.5 survives, so the citation is not reported as broken, but it points to a section that no longer states what PseudoIsotopy uses. The description would name this consequence, and PseudoIsotopy would cite CerfTheory §§2.2 and 2.5 (it already cites §2.5) in place of HeegaardFloer §1.5.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| M.5: CerfTheory's fold `c+x₁³+σx₁+Q_k` becomes `x₁³/3±(t−t₀)x₁−Σx_j²/2+Σx_j²/2` (lines 647–652) | m=2, k=1, σ=−3(t−t₀), t−t₀=1 | Cerf: x₁=±1, values ∓2, indices 1, 2. M.5 (y=3^(1/3)x₁, s−t₀=3^(2/3)(t−t₀), y₂=√2x₂, i=2): y=±3^(1/3), values ∓2, indices 1, 2 | agree; the minus sign is a birth | none |
| Same, death sign | σ=+(t−t₀) | Cerf: two critical points for t<t₀, none after; M.5 with +: two for s<t₀, none after | agree | none |
| "require i≥1" against CerfTheory's 0≤k≤m−1 | k=0, m=1: x³+σx | M.5 i=k+1=1, empty negative sum; pair indices 0, 1 on both sides | agree | none |
| M.5's A₂ conditions against CerfTheory §2.1 (birth–death point) and §2.2 (transverse) | x³−(t−t₀)x; x³−(t−t₀)²x; x⁴ | first: D³=6, ∂_t(df)(e₁)=−1, both accept; second: ∂_t term 0, both reject; x⁴: D³=0, both reject | agree | none |
| M.5 "densely" (head) against "a residual set" (merge base) | paths with fixed excellent ends | CerfTheory §2.5: generic paths open and dense, hence residual; uses of residuality of this set elsewhere in the README: 0 | no consumer loses anything | none |
| Endpoint germs of M.5 against CerfTheory paths constant outside (0,1) | f_t constant on [0,ε) and (1−ε,1] | CerfTheory's G equals F on (−∞,ε]∪[1−ε,∞): germs kept | agree | none |
| CerfTheory §2.5 closed-manifold reduction, consumed by M.5 | X=S¹, f=cos θ, A=2 | (f+2)/4 ∈ [1/4,3/4] ⊂ (0,1); Hessians scaled by 1/4, indices 0, 1 kept; values 0, 1 never taken | agree | none |
| Contract: §2.2 "with its conversion to the halved normalization" (lines 184–185) | text of CerfTheory §2.2 and Conventions 7 | §2.2: only y=3^(1/3)x₁, halved quadratics mentioned 0 times; Conventions 7 states the comparison with M.5 | pointer misplaced | C01 |
| Layer 1 Dependencies (line 1458) | suppliers named against M.5's Needs | 7 suppliers named, CerfTheory absent; M.5 cites CerfTheory §§2.2, 2.5 | incomplete | C02 |
| F4.A "M.5's Cerf/handle comparisons" (lines 3737–3738, 3762) | M.5 and CerfTheory at this head | M.5: Cerf theorem consumed, chain changes owned; handle-decomposition events CerfTheory §3.4, handle moves §3.5 | resolves only through M.5 | C03 |
| PseudoIsotopy cites HeegaardFloer §1.5 for jet transversality | M.5 at this head and at the merge base | "jet" in M.5: 0 times (3 at the merge base); CerfTheory's scope owns jet transversality through order three | stale once this merges | C04 |
| Headline `sharp_sard` (file unchanged) | constant map ℝ³→ℝ, k=3 | m−n=2<3; critical image {0}, measure 0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 (M.5), lines 647–650 and 745 | CerfTheory §2.2 | yes | yes: chart preserving t, `c(t)+x₁³+σ(t)x₁+Q_k(x′)`, σ(t₀)=0, σ′(t₀)≠0 | smooth chart a target there; a `C^(k+1)` chart for every k at the pin |
| 1.5 (M.5), lines 640–646 and 745 | CerfTheory §2.5, closed manifolds and birth–death genericity | yes | yes: Morse ends, G=F near the ends, isolated degenerate points, each a transversally crossed birth–death point | weak Whitney topology, fixed ends |
| 1.5 (M.5), lines 646 and 745 | CerfTheory §2.5, generic approximation and joining | yes | yes: excellent ends, ends fixed | — |
| 1.5 (M.5), line 650 | CerfTheory Conventions, item 7 | yes | yes: comparison with M.5's halved fold | it says "rescalings … of the parameter"; M.5's reparametrization making σ linear is the exact step |
| Exact supplier contracts, lines 184–187 | CerfTheory §2.2 (with the conversion) and §2.5 | yes | §2.5 yes; §2.2 not for the conversion | C01 |
| Scope and ownership, lines 42–46 | CerfTheory §§2.2, 2.5 as owner | yes | yes: CerfTheory's scope at this head owns both | CerfTheory names this roadmap only as a consumer |

- Previous review: of another pull request's head; no finding, no correction, nothing to carry over.
- Changed passages: four (the suppliers sentence of Scope and ownership, lines 42–46; the new contract subsection, lines 182–187; M.5's paragraph on Cerf events, lines 639–651; M.5's *Needs:* line, 745). `Suggested.lean` is identical to the merge base. Record: 9 layers at the merge base, none removed, retitled or added; M.5 keeps its id, its title and the statements of A₂ genericity and of the fold, now consumed.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage; the README flags no locator as unverified; the changed passages cite no source.
- Cross-roadmap citations resolved: CerfTheory §2.2, §2.5, Conventions 7 and §§3.4–3.5 at this head; the citations of M.5 in InstantonFloerTheory (continuation, unaffected), MorseNovikov and GaugeQuiltFieldTheory at this head; PseudoIsotopy at its head (C04). CerfTheory at this head cites this roadmap only as a consumer and in what it does not use, so the new edge makes no cycle.
- Library declarations opened: `TauCeti.exists_birthDeathPotential_chart` (TauCeti/Analysis/Calculus/Morse/Cerf/BirthDeathChart.lean) and the module docstring of TauCeti/Analysis/Calculus/Morse/Cerf.lean. F0.S, dropped from M.5's needs, is still used by M.0c (line 405).
- Automatic checks: the worker's run passed every check; my own run agrees apart from the flag set aside below. Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line. The other open pull request that changes this folder merges cleanly with this one; no id this README cites is dropped, and this pull request drops no id.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps and PseudoholomorphicCurveAnalysis, and also CerfTheory, KnottedSurfaceMovies and PseudoIsotopy because they cover Cerf theory. The one-parameter Cerf theorem, birth–death genericity and the family normal form are owned by CerfTheory (§§2.2, 2.5) and consumed here by M.5. DGFloer's birth/death is the fold of a Floer section along a path of J and X, a different object. Nothing else is shared.

Source independence: changed passages only: 4 passages changed, none cites a source; the M.5 paragraph restates CerfTheory's statements in its own notation, so there is no source wording to compare. No layer is added, removed or reordered, so no share or arrangement was computed.

Research link: the roadmap builds integral Morse homology and the Fredholm and holomorphic-curve foundations for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008); M.5's chain changes at Cerf events are the Morse-theoretic input to invariance. This rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources are as the README's references give them, and these match standard records: Ozsváth–Szabó, Ann. of Math. 159 (2004); Gromov, Invent. Math. 82 (1985); Sard, Bull. Amer. Math. Soc. 48 (1942). Venues not re-fetched this round.

## Not verifiable

- none

Automatic checks set aside as false positives: my own run of the checks reported the changes to the CerfTheory, GaugeQuiltFieldTheory and MorseNovikov folders (four files) as changes outside this roadmap's folder that are not supplier additions; those three folders are this pull request's own roadmaps, each reviewed separately, and the worker's run passed.

## Source issues

- none

## For the human reviewers

- none
