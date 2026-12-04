# Review of PresentationsOfMonoidalCategories (pull request #3307 at 8e4ad79)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `4fbe32d`. The four changed passages were checked: the overview sentence and the Downstream consumers bullet against the Ocneanu rigidity roadmap on main, the renamed element `s` of `S(G)` in 4.4 against the hexagon lemmas of the same section (with a computed instance on `ℤ/2`), and the supplier contract's `IsSplitSimpleFamily.exists_homDual` against PivotalSpherical on main; the title and description agree with the head. There is no finding, so the change is accepted. There is one format note, about untouched text and so for a separate pull request; no small correction, and nothing is left for a human to decide.

## N01 — Untouched text: three proposed names in 1.4 and 4.4 stand in code font although `Suggested.lean` does not declare them

In 1.4 (lines 290 and 293) and 4.4 (line 493), the first-slot reduction `PreFSymbols.pentagonAt_of_generators'`, the constructor `FSymbols.ofGenerators'` and `RSymbols.ofGenerators G` are each marked "(proposed name)" but written in backticks, the form the README otherwise keeps for names that `Suggested.lean` declares; a reader who searches the Lean file for them finds nothing. Writing them in prose ("a first-slot version of the reduction", "the corresponding constructor") would remove the ambiguity. This pull request does not touch these lines.

## Previous findings

- The previous report (at `30aca93`) had no finding (no R01).
- Its C01 (the Layer 0 example crediting the triangle alone with `F^{ubc}_d = F^{abu}_d = 1`) — repaired: the head reads "The triangle and the pentagon force `F^{ubc}_d = F^{abu}_d = 1` on the unit-indexed blocks (derived in 1.3). The triangle alone does not: …" (README lines 212–213), with the `ℤ/2` instance as a negative control.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.4, line 486: forward hexagon at `(a,b,v)`, `v ∈ G`, gives `(a,b,c)`, `c ∈ S(G)`, through `HexF a b (s ⊗ v)`, `s ∈ S(G)` | Lemma with `X=a, A=b, B=s, C=v`; strict case | Both sides of the iff equal `(β_{a,b}⊗sv)(b⊗β_{a,s}⊗v)(bs⊗β_{a,v})`; inputs `HexF a b s` (induction), `HexF a s v`, `HexF a (b⊗s) v` (hypothesis) | True; `s` is the induction element, distinct from index `d` | none |
| Same, computed | `ι = ℤ/2`, `G = {1}`, `F^{111}_1 = ω = ±1`, `r = R^{11}_0` | `c=1` instances force `R^{10}_1 = 1`, `R^{00}_0 = 1`, `(R^{01}_1)² = 1`, `r² = ω`; `c=0` instance reads `R^{ab}_{a+b} = R^{ab}_{a+b} R^{a0}_a` | Holds: `R^{a0}_a = 1` both `a`; `0 ∈ S(G)` via `s = v = 1` | none |
| 4.4, line 489: reverse hexagon at `(v,b,c)` gives `(a,b,c)`, `a ∈ S(G)`, through `HexR (s ⊗ v) b c` | Lemma with `A=s, B=v, C=b, Z=c` | Inputs `HexR s v c` and `HexR s (v⊗b) c` (induction, all second slots), `HexR v b c` (hypothesis); output `HexR (s⊗v) b c` | True | none |
| 4.4 against `Suggested.lean` | `hexagonForwardAt_of_generators`, `hexagonReverseAt_of_generators` | Lean: generator in slot 3 (forward), slot 1 (reverse), `Reach G` on that slot, other slots universally quantified; README the same | Agree | none |
| Overview, line 52: Ocneanu rigidity "uses the F- and R-symbols, the model and the gauge action" | OcneanuRigidity on main, overview and Layer 5 | Its overview: this roadmap "supplies F-symbols, R-symbols and their classification"; 5.2 *Needs* 3.1 (gauge); 5.5 uses `Model P` | True; roadmap is on main | none |
| Downstream bullet, lines 592–595: Layers 5–8 consume Layers 0–6 | Dependencies of OcneanuRigidity Layers 5–8 | "Layers 0–6"; "Layers 0–3 and 5"; "Layer 0"; "Layers 2–3"; union 0–6; Layer 9 cites none | True | none |
| Same bullet, the nine items | OcneanuRigidity supplier contract; 0.2, 2.2, 2.3, 3.1, 3.2, 4.1, 5.1, Layer 6 here | Contract: `FSymbols`, `RSymbols`, `map`, `reindex`, `Model`, extraction, reconstruction, gauge, classification, criterion, `(simple a)ᘁᘁ = simple a`; 5.5 uses `Center.ofBraided (Model P)` | Each item named there and stated here under the cited id | none |
| 4.1 (cited by the bullet; seeded) | Kitaev2006 lines 6058, 4602 | Definition E.29 on printed p. 103; Fig. 20, the hexagons, on p. 81 | Locator correct | none |
| Supplier contract, line 651: dual bases `IsSplitSimpleFamily.exists_homDual` | PivotalSpherical on main | README 3.3 names it; its `Suggested.lean` declares `exists_homDual` in that namespace; `b.homDual` occurs nowhere there | True; a target, not a pinned declaration | none |
| Description: "No layer, target or Lean declaration changes" | diff against the merge base | README only, 10 insertions, 8 deletions; 0 headings, 0 declarations; 7 layers before and after | True | none |

- Source locators checked against the text: 2 (Kitaev2006 Definition E.29 p. 103 and Fig. 20 p. 81, for 4.1). The changed passages carry no locator; 4.4, the one seeded target the diff touches, is the roadmap's own with no source.
- Cross-roadmap citations resolved on main: OcneanuRigidity README (overview, 5.1, 5.2, 5.5, the Dependencies of Layers 5–8, scope, supplier contract); PivotalSpherical README 3.3 and its `Suggested.lean`.
- Library at the pin: `exists_homDual` has no occurrence in the pinned Tau Ceti, so it is rightly listed under "From PivotalSpherical, as targets".
- Record: 7 layers at the merge base and at this head; no layer, item, heading or id removed or retitled; `Suggested.lean` unchanged; nothing changed outside the folder.
- Pull request text: every sentence of the title and description agrees with the head; the three changes (two references, the extended bullet, the rename in 4.4) are all stated. No other open pull request changes this roadmap.
- Automatic checks rerun at this head: all pass except the one behind N01. Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings (the three generator reductions and the two extraction theorems) and nothing else. No declaration changed, so no one-tactic probe or binder comparison was repeated; the two extraction theorems keep `[Nontrivial R]` and `[MonoidalLinear R C]` in their elaborated types.

Overlap check: read OcneanuRigidity, PivotalSpherical, TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open); the change adds no object. F-symbols, R-symbols, model, gauge, extraction, classification: owner this roadmap, as OcneanuRigidity's scope says; dual bases of split simple families: owner PivotalSpherical 3.3, cited here; nothing else shared.

Source independence: changed passages only; 4 passages compared (overview sentence, the two 4.4 bullets, the Downstream bullet, the contract line) with Kitaev2006 and EGNO2015, none shared and none citing a source; largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and its classification modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015; the OcneanuRigidity roadmap on main builds formal rigidity and finiteness on them. Rests on the README overview and the OcneanuRigidity README.

## Not verifiable

- none: the changed lines cite no source.

Automatic checks set aside as false positives:
- The citation scan lists `IsSplitSimpleFamily.exists_homDual` as found nowhere: it searches the pinned libraries, and the name is declared in PivotalSpherical's `Suggested.lean` on main and cited here as a PivotalSpherical target.
- The same scan lists five names that `Suggested.lean` of this roadmap declares, or that structure extension generates (`FSymbols.toPreFSymbols`), as found nowhere in the pinned libraries; they are this roadmap's own.
- The signature scan says two declarations lost section binders: the instance hypotheses are present, unnamed, in the elaborated types.

## Source issues

- none

## For the human reviewers

- none
