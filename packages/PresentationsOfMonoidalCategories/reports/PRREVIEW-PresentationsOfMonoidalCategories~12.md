# Review of PresentationsOfMonoidalCategories (pull request #3307 at 30aca93)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `97f58b1`, and of the pull request's title and description against this head. The rewritten Downstream consumers bullet now agrees, item by item, with what the Ocneanu rigidity roadmap on main cites from this roadmap, and the description states that change correctly. There is no finding, so the change is accepted. One small correction is carried over, about untouched text and so for a separate pull request; there are no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: the Layer 0 example "The triangle forces `F^{ubc}_d = F^{abu}_d = 1`" (README line 203) credits the triangle alone with what also needs the pentagon

A reader who takes the sentence literally expects the triangle of the conventions to force these values by itself, and it does not. Take `ι = ℤ/2`, `N_{ab}^c = [a + b = c]` over `ℚ`, with `F^{u11}_u = 2` (inverse `1/2`) and every other entry `1`. The triangle only constrains blocks with middle index `u`, so it holds. The pentagon at `(A, B, C, D) = (u, u, 1, 1)` reads `F^{u11}_u · F^{uuu}_u = F^{uu1}_1 · F^{u11}_u · F^{u11}_u`, that is `2 · 1 = 1 · 2 · 2`, which fails; with the pentagon the equation is `f = f²` and forces `f = 1`. The derivation that 1.3 cites, [EGNO] Prop. 2.2.4, p. 24, uses the pentagon as well (EGNO2015 line 1624). Would "The triangle and the pentagon force …" do? This pull request does not touch the line, and the point does not block it.

## Previous findings

- The previous report (at `97f58b1`) had no finding (no R01).
- Its C01 — repaired: "consumes Layers 0–6, in particular the F- and R-symbols, relabeling and base change, the model and its braidings of 4.1, … the equality `(simple a)ᘁᘁ = simple a` of Layer 6" (README lines 485–488).
- Its C02 — not repaired (untouched text, README line 203): C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Downstream bullet, lines 485–488: OcneanuRigidity "Layers 5–8" consume "Layers 0–6" | OcneanuRigidity on main, Dependencies of Layers 5, 6, 7, 8 | Line 685: "Layers 0–6"; 866: "Layers 0–3 and 5"; 961: "Layer 0"; 1059: "Layers 2–3"; Layer 9 (1061 on): no citation | True; union is Layers 0–6 | none |
| Same bullet: "relabeling and base change" | contract line 1158; 0.2 here (line 163) | Contract lists `map`, `reindex`; 0.2 defines `FSymbols.reindex`, `FSymbols.map` | True | none |
| Same bullet: "the model and its braidings of 4.1" | OcneanuRigidity 5.5, line 630 | Uses `Center.ofBraided (Model P)` for `R : RSymbols`; 4.1 here gives `BraidedCategory (Model P)` from `RSymbols P` | True | none |
| Same bullet: "extraction, reconstruction and the classification of Layers 2–3" | lines 746, 977, 1059, 1158 | "§§2.2–2.3"; "Layers 2, 3"; "Layers 2–3"; contract names all three | True | none |
| Same bullet: "the equality `(simple a)ᘁᘁ = simple a` of Layer 6" | Layer 6 here (line 443); OcneanuRigidity 5.1 (line 590); `ℤ/3` | 5.2 picks dual `simple ā`; `ā̄ = a`: `1 ↦ 2 ↦ 1`, `u ↦ u`. Line 590 cites it as Layer 6 | True; stated where cited | none |
| Same bullet: "gauge action of 3.1", "rigidity criterion of 5.1" | lines 583, 606, 691 | 583 and 691 use the criterion; 606 *Needs* 3.1; headings 3.1 and 5.1 here have those subjects | True | none |
| Description, second paragraph, against the bullet | item by item | Nine items named in the description; the same nine in lines 485–488 | Agrees | none |
| Description: "No layer, target or Lean declaration changes" | diff against main | 10 lines, README only; 0 headings, 0 declarations changed; 7 layers before and after | True | none |
| Layer 0 example, line 203 (untouched) | `ℤ/2` over `ℚ`, `F^{u11}_u = 2` | Triangle: middle-`u` blocks all `1`; pentagon at `(u,u,1,1)`: `2` against `4` | Triangle alone insufficient | C01 |

The rows of the previous review for untouched statements stand as in that review, of `97f58b1`.

- Changed passages: one bullet (4 lines); it carries no source locator, and none of the fifteen seeded targets lies in it. Source locators reread: 1 (EGNO2015 line 1624, for C01).
- Cross-roadmap citations resolved on main: OcneanuRigidity README lines 58, 583, 590, 606, 630, 685, 691, 746, 866, 961, 977, 1059, 1158–1160; PivotalSpherical README line 160 and `Suggested.lean` line 89 for `IsSplitSimpleFamily.exists_homDual`.
- Library at the pin: `exists_homDual` has no occurrence in the pinned Tau Ceti; it is cited as a PivotalSpherical target, correctly.
- Record: 7 layers at the merge base and at this head; no layer, item, heading or id removed or retitled; `Suggested.lean` unchanged; nothing changed outside the folder.
- Pull request text: the title names the two reference repairs and the description adds the extended consumer bullet; every sentence agrees with the head. The other open revision of this roadmap merges cleanly with this one, and the description gives the order.
- Automatic checks rerun at this head: all pass. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with exactly two `sorry` warnings (lines 125, 142) and nothing else.

Overlap check: read OcneanuRigidity, PivotalSpherical, TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open) as in the previous review; the change adds no object. F-symbols, R-symbols, model, gauge, extraction, classification: owner this roadmap, as OcneanuRigidity's scope (its lines 1105–1106) says; dual bases of split simple families: owner PivotalSpherical §3.3, cited here; nothing else shared.

Source independence: changed passages only; 1 passage compared (Downstream bullet, lines 485–488), which cites no source and shares nothing with Kitaev2006 or EGNO2015; largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and its classification modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015, §§4.9–4.10; the OcneanuRigidity roadmap on main builds its formal rigidity on them. Rests on the README overview and EGNO2015.

## Not verifiable

- none: the changed lines cite no source.

Automatic checks set aside as false positives:
- The citation scan lists `IsSplitSimpleFamily.exists_homDual` as found nowhere: it searches Lean names in the pinned libraries only, and this name is declared in PivotalSpherical's `Suggested.lean` on main and cited here as a PivotalSpherical target.
- The signature scan says the two extraction headlines lost section binders: `[Nontrivial R]` and `[MonoidalLinear R C]` are present, unnamed, in the elaborated types.

## Source issues

- none

## For the human reviewers

- none
