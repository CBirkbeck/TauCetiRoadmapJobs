# Review of PresentationsOfMonoidalCategories (pull request #3307 at 97f58b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `699d335`. The three changed sentences were checked against the roadmaps they name: `IsSplitSimpleFamily.exists_homDual` is the dual-basis target of PivotalSpherical §3.3 on main, and the Ocneanu rigidity roadmap is on main, its Layers 5–8 citing this roadmap for everything the two sentences list. There is no finding, so the change is accepted. There are two small corrections, one of them about untouched text and so for a separate pull request, and no format notes; nothing is left for a human to decide.

## C01 — The Downstream consumers bullet (README line 485) lists less than the Ocneanu rigidity roadmap's Layers 5–8 consume

Now that the bullet points at a roadmap a reader can open, someone revising Layers 2, 3 or 6 here would conclude from it that the consumer does not depend on them. It does. In `TauCetiRoadmap/OcneanuRigidity/README.md` on main, the Layer 6 dependencies (line 866) name "PresentationsOfMonoidalCategories Layers 0–3 and 5", a Layer 6 target at line 746 cites "§§2.2–2.3", the Layer 8 dependencies (line 1059) name "Layers 2–3", and 5.1 (line 590) uses `(simple a)ᘁᘁ = simple a` from Layer 6; its supplier contract (lines 1158–1160) lists extraction and reconstruction, the classification and Layer 6 beside the items this bullet names. Nothing the bullet says is false. Would "… the gauge action of 3.1, extraction, reconstruction and the classification of Layers 2–3, the rigidity criterion of 5.1 and the biduals of Layer 6" do?

## C02 — Untouched text: the Layer 0 example "The triangle forces `F^{ubc}_d = F^{abu}_d = 1`" (README line 203) credits the triangle alone with what also needs the pentagon

A reader who takes the sentence literally expects the triangle of lines 96–97 to force these values by itself, and it does not. Take `ι = ℤ/2`, `N_{ab}^c = [a + b = c]` over `ℚ`, with `F^{u11}_u = 2` (inverse `1/2`) and every other entry `1`. The triangle only constrains blocks with middle index `u`, so it holds. The pentagon of lines 88–93 at `(A, B, C, D) = (u, u, 1, 1)` reads `F^{u11}_u · F^{uuu}_u = F^{uu1}_1 · F^{u11}_u · F^{u11}_u`, that is `2 · 1 = 1 · 2 · 2`, which fails; with the pentagon the equation is `f = f²` and forces `f = 1`. The derivation that 1.3 cites, [EGNO] Prop. 2.2.4, p. 24, uses the pentagon axiom as well (EGNO2015 line 1624). Would "The triangle and the pentagon force …" do?

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract bullet, lines 540–542: dual bases are `IsSplitSimpleFamily.exists_homDual` | PivotalSpherical on main; pinned Tau Ceti | PivotalSpherical README line 160 (§3.3), `Suggested.lean` line 89 declare it; zero hits in pinned Tau Ceti | Resolves; filed under "as targets" correctly | none |
| `exists_homDual` on `X = S i ⊞ S i`, standard basis | `b = (inl, inr)` | `c = (fst, snd)`: `inl ≫ fst = 𝟙`, `inl ≫ snd = 0`, `inr ≫ fst = 0`, `inr ≫ snd = 𝟙` | Kronecker condition holds | none |
| `exists_homDual`, non-standard basis | `b = (inl + inr, inr)` | `c = (fst, snd − fst)`: `𝟙`, `𝟙 − 𝟙 = 0`, `0`, `𝟙 − 0 = 𝟙` | Holds; dual family depends on basis, as stated (`∃ c`) | none |
| `exists_homDual`, degenerate | `X = S j`, `j ≠ i`; `R = 0` | `S i ⟶ S j = 0`, `κ = ∅`, vacuous; `R = 0`: `𝟙 = 0`, both sides `0` | True | none |
| Direction of the cited dual bases against Conventions line 73 | `ψ_i ≫ φ_j = δ_{ij} • 𝟙`, `φ : S_a ⊗ S_b ⟶ S_c` | `exists_homDual` dualises a basis of `S i ⟶ X`; `ψ` dualises one of `X ⟶ S_c` | `ψ` comes from the perfect pairing, named in the same bullet | none |
| Overview line 52–53: Ocneanu rigidity "uses the F- and R-symbols, the model and the gauge action" | OcneanuRigidity on main, lines 58, 583, 606, 1158–1160 | Contract lists `FSymbols`, `RSymbols`, `Model`, gauge group; 5.2 uses the gauge formula | True | none |
| Downstream bullet line 485: "Layers 5–8" consume F/R-symbols, base change, model, gauge 3.1, criterion 5.1 | OcneanuRigidity lines 685, 866, 961, 1059; Layer 9 (lines 1061–1083) | Layers 5, 6, 7, 8 each cite this roadmap; Layer 9 has no citation; `map` and `reindex` in its contract | True; list not exhaustive (Layers 2–3, 6 also) | C01 |
| Links `../OcneanuRigidity/README.md` (two places) | folder at this head and on main | `TauCetiRoadmap/OcneanuRigidity/README.md` present in both | Resolves | none |
| Headlines `existsUnique_fSymbols`, `existsUnique_rSymbols` (unchanged) | elaboration at this head | `sorry` warnings at lines 125 and 142 only; `[Nontrivial R]`, `[MonoidalLinear R C]` in the elaborated type | Stand | none |
| Layer 0 example, line 203 (untouched) | `ℤ/2` over `ℚ`, `F^{u11}_u = 2` | Triangle: middle-`u` blocks all `1`; pentagon at `(u,u,1,1)`: `2` against `4` | Triangle alone insufficient | C02 |
| Title and description against the head | two claims | Contract now names `exists_homDual`; overview and Downstream link OcneanuRigidity: the three changed lines | True; no section, headline or supplier change | none |

- Earlier remarks: the previous review (at `9ecf0b6`) had no finding. Its C02 (overview line 55 and Downstream line 485 call the Ocneanu rigidity roadmap "proposed") is repaired: both now read "The [Ocneanu rigidity roadmap](../OcneanuRigidity/README.md) …". Its C01 (line 203) is not repaired; it lies in untouched text and is C02 above.
- Record: 7 layers at the merge base and at this head; no layer, item, heading or id removed or retitled; `Suggested.lean` unchanged; nothing changed outside the folder.
- Seeded sample: none of the fifteen targets lies in the changed text or in text it affects; the changed lines carry no source locator. Source locator reread: EGNO2015 Prop. 2.2.4 (line 1589), whose proof invokes the pentagon (line 1624).
- Library at the pin: no `IsSplitSimpleFamily` or `exists_homDual` in the pinned Tau Ceti; the name is a PivotalSpherical target, cited as such.
- Cross-roadmap citations resolved on main: PivotalSpherical §3.3 (README lines 149–162, `Suggested.lean` line 89); OcneanuRigidity lines 58, 583–606, 685, 866, 961, 1059, 1105, 1158.
- The other open revision of this roadmap leaves the three changed lines as on main and merges cleanly with this change; the description states the order between the two.
- Automatic checks rerun at this head: every count 0, `OK`. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with exactly two `sorry` warnings (lines 125, 142) and nothing else.

Overlap check: read PivotalSpherical, OcneanuRigidity, TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open); the change adds no object. Dual bases of split simple families: owner PivotalSpherical §3.3, cited here. F-symbols, R-symbols, model, gauge: owner this roadmap, as OcneanuRigidity's scope (its line 1105) says. TemperleyLieb and QuantumGroupsAtRootsOfUnity mention none of these; nothing shared.

Source independence: changed passages only; 3 passages compared (overview line 52–53, Downstream line 485, contract lines 540–542), none cites a source, none shared with Kitaev2006 or EGNO2015; largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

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
