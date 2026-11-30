# Review of PresentationsOfMonoidalCategories (pull request #3307 at 9ecf0b6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `699d335`. The new name in the PivotalSpherical supplier contract, `IsSplitSimpleFamily.exists_homDual`, is declared in PivotalSpherical §3.3 on main. Its statement is the dual-basis fact the contract describes, at this roadmap's generality and in the direction PivotalSpherical 3.2 gives, so there is no finding. This repairs the earlier remark that the contract named a declaration found nowhere. There are two small corrections, both about untouched text and so for a separate pull request, and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: the Layer 0 example "The triangle forces `F^{ubc}_d = F^{abu}_d = 1`" (README line 203) credits the triangle alone with what also needs the pentagon

A reader who takes the sentence literally will expect the triangle to force these values without the pentagon, and it does not. Take `ι = ℤ/2` with `N_{ab}^c = [a + b = c]` over `ℚ`. Set `F^{u11}_u = 2` with inverse `1/2`, and every other entry `1`. The inverse laws hold, and so does the triangle of lines 96–97, which only constrains blocks with middle index `u`. The pentagon of lines 88–93 at `(A, B, C, D) = (u, u, 1, 1)` gives `F^{u11}_u · F^{uuu}_u = F^{uu1}_1 · (F^{u11}_u)²`, that is `2 · 1 = 1 · 4`. So these data satisfy the triangle but not the pentagon. In an `FSymbols` the same equation reads `f = f²` and forces `f = 1`. The derivation 1.3 cites, [EGNO] Prop. 2.2.4, p. 24, also uses the pentagon axiom (EGNO2015 line 1624). Would "The triangle and the pentagon force …" do?

## C02 — Untouched text: the overview (README line 55) and Downstream consumers (line 485) call the Ocneanu rigidity roadmap "proposed", but it is on main

A reader looking for that roadmap is told it does not exist yet. `TauCetiRoadmap/OcneanuRigidity/README.md` is on main and names this roadmap as its supplier at its line 58. Write "The [Ocneanu rigidity roadmap](../OcneanuRigidity/README.md) uses …" in both places.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract bullet, line 540–542: dual bases are `IsSplitSimpleFamily.exists_homDual` | PivotalSpherical on main; pinned Tau Ceti and Mathlib | README line 160 (§3.3) and `Suggested.lean` line 89 declare it; zero hits at either pin | Resolves; correctly filed "as targets" | none |
| `exists_homDual` on `X = S i ⊞ S i` | `R` commutative, basis `(inl, inr)` of `S i ⟶ X ≅ R²` | `c = (fst, snd)`: `inl ≫ fst = 𝟙`, `inl ≫ snd = 0`, `inr ≫ fst = 0`, `inr ≫ snd = 𝟙` | Kronecker condition holds | none |
| `exists_homDual`, degenerate cases | `X = S j`, `j ≠ i`; `R = 0` | `S i ⟶ S j = 0`, `κ = ∅`, `c` empty, vacuous; `R = 0`: `End(S i) = 0`, so `𝟙 = 0`, both sides `0` for any `κ` | True | none |
| Direction of the cited dual bases | Conventions line 73, `ψ` dual to a fusion basis of `S_a ⊗ S_b ⟶ S_c` | `exists_homDual`: basis of `S i ⟶ X` gives family in `X ⟶ S i`; `ψ` needs the reverse | `ψ` comes from the perfect pairing, listed in the same bullet (dot product on `R^{f⁻¹(i)}`) | none |
| Generality of the contract against 2.1–2.2 | PivotalSpherical `Suggested.lean` lines 70–75 vs `existsUnique_fSymbols` lines 126–128 | Fields `bijective_algebraMap`, `homOrthogonal`, `exists_iso_biproduct` against `_hS`, `_horth`, `_hdec`, same binders | Identical; commutative `R` both sides | none |
| Headline `existsUnique_fSymbols` (unchanged) | elaborated type | `[Nontrivial R]`, `[MonoidalLinear R C]` present, unnamed; sorry at line 125 | Stands | none |
| Headline `existsUnique_rSymbols` (unchanged) | elaborated type | Same binders plus `[BraidedCategory C]`; sorry at line 142 | Stands | none |
| Layer 0 example, line 203 (untouched) | `ℤ/2` over `ℚ`, `F^{u11}_u = 2` | Triangle: all middle-`u` blocks `1`; pentagon at `(u,u,1,1)`: `2` vs `4`; with pentagon `f = f²`, so `f = 1` | Triangle alone insufficient | C01 |
| Description against head | title and one prose sentence | "replaces `b.homDual` in the supplier contracts … with `IsSplitSimpleFamily.exists_homDual`": the diff is that one replacement | True; no section, headline or supplier change | none |

- Earlier remarks: the previous review was of the other open revision of this roadmap and had no finding. Its C08 (`b.homDual` found nowhere) is repaired here. Its C01–C07 and N01–N02 concern pre-F-symbols, 1.4, 4.4 and Lean lines that only that revision adds; this head has none of them.
- Record: no layer, item or heading changes (7 layers at the merge base and at this head). No id is dropped. Nothing is changed outside the folder.
- Seeded sample: none of the fifteen targets lies in the changed text or in text it affects. Locator checked this round: EGNO2015 Prop. 2.2.4 (line 1589, printed p. 24), whose proof uses the pentagon (line 1624).
- Library at the pins: pinned Tau Ceti has no `IsSplitSimpleFamily` or `homDual` (only the unrelated `homDualNumberFreeEquiv`). Mathlib has neither.
- Cross-roadmap citations resolved on main: PivotalSpherical §3.3 (README line 149, declarations at its `Suggested.lean` lines 70–99) and §8.1 (line 365). OcneanuRigidity line 58 cites this roadmap.
- The other open revision of this roadmap merges cleanly with this change. Its head leaves the changed line as on main, so no order between the two is needed.
- Automatic checks rerun at this head: every check 0, `OK`. Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Lean: `Suggested.lean` is unchanged by the change and elaborates with exactly two `sorry` warnings (lines 125, 142).

Overlap check: read PivotalSpherical, OcneanuRigidity and TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open). The change adds no object. Dual bases for split simple families are owned by PivotalSpherical (§3.3), which this roadmap cites and does not restate. OcneanuRigidity consumes this roadmap's F-symbols. QuantumGroupsAtRootsOfUnity takes its fusion-category vocabulary from PivotalSpherical. Nothing shared.

Source independence: changed passages only. 1 passage was compared (the contract bullet at lines 540–542); it cites no source and shares nothing with Kitaev2006 or EGNO2015. Largest share Kitaev2006, 17 of 28 bracketed citations. No layer is added, removed or reordered, so the contents comparison of the accepted text stands.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and their classification modulo gauge. These are Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015, §§4.9–4.10, and the OcneanuRigidity roadmap on main consumes them. Rests on the README overview and EGNO2015 §4.10.

## Not verifiable

- none: the changed line cites no source.

Automatic checks set aside as false positives:
- The citation scan lists `IsSplitSimpleFamily.exists_homDual` as found nowhere. It looks for Lean names only in the pinned libraries. The name is declared in PivotalSpherical's `Suggested.lean` on main and is cited here as a PivotalSpherical target.
- The signature scan says the two extraction headlines lost section binders. Those binders, `[Nontrivial R]` and `[MonoidalLinear R C]`, are present, unnamed, in the elaborated types.

## Source issues

- none

## For the human reviewers

- none
