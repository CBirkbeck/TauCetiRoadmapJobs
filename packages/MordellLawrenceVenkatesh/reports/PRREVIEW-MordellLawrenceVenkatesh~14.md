# Review of MordellLawrenceVenkatesh (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `2defaf5`. Both small corrections of the previous review are repaired: §2.12 no longer imposes the local constancy of the relative dimension as a condition, and the four new units (§2.12, §3.20, §7.10, §8.15) now carry locators into LV20 and say which parts are the roadmap's own; each locator was read in the source and fits. The remaining changed lines are two library names brought in with `main`, both of which exist at the pins under the names now written. There is no finding and no small correction; two format notes on untouched text are carried over, and nothing is left for a human to decide.

## N01 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, Layer LV.7 and §7.9: "Rational points on the base of an abelian-by-finite family" is the title of Section 6 of LV20 (contents, p. 28). A title naming the mathematics (for example "Finiteness of rational points with few short Frobenius orbits") would be the roadmap's own; the layer id and its anchor stay. For a separate pull request.

## N02 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 state no dependencies. For a separate pull request.

## Previous findings

- The previous review had no finding (no R01).
- Its C01 (§2.12, local constancy of `δ` as a condition): repaired. "Its relative dimension `δ` … is locally constant, as for every abelian scheme (AbelianSchemesAndArithmeticModuli §A1.1), and no condition is imposed on it"; `(b)` and the first bullet no longer mention it.
- Its C02 (no locators in the four new units): repaired. 2.12 cites Definition 5.1, p. 25; 3.20 cites (6.2), p. 30; 7.10 is marked an own derivation adapting Lemma 6.4; 8.15 cites property (iii), (5.5) and Lemma 7.4 (2).
- Its N01 and N02 lie in untouched text and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.12 definition: `δ` locally constant, no condition | `Y′ = Y ⊔ Y`, `E × Y` and `A × Y`; `δ` constant; `∅ → Y` | `δ = 1, 2` on the two open-closed pieces; constant `δ = d` gives 2.1 with `π` surjective; empty cover excluded by surjectivity (`E_y = 0`) | Holds; agrees with §A1.1 ("`g_A : S → ℕ` is locally constant") | none |
| 2.12 `(b)`: pullback preserves surjectivity and decomposition | `Y₁ → Y` arbitrary | surjectivity is stable under base change; `δ(y′₁) = δ(image)`, so `(Y′₁)_d = Y′_d ×_Y Y₁` | Holds | none |
| 2.12 locator | LV20 Definition 5.1, p. 25 (LV20 line 1138) | the definition there asks a polarized abelian scheme over a finite étale cover and fixes no dimension; `d` is introduced afterwards (line 1180) | Locator and gloss hold | none |
| 3.20 locator | LV20 (6.2), p. 30 (LV20 lines 1382, 1400) | the splitting of `V_v` and the product splitting of the period variety follow (6.2); one rank `2d` throughout | Locator and gloss hold | none |
| 7.10 locator | LV20 Lemma 6.4 and proof, pp. 33–34 (LV20 lines 1544–1600) | source: `F_1, F_2, F_3` as here, `F_4 = span(e_i + 2^i e′_i)`, i.e. `D = diag(2^i)` with distinct entries in characteristic zero; a fifth `F_5` removes finitely many `W` | "generalises the fourth", "takes the place of the fifth" true | none |
| 8.15 locator | LV20 property (iii), p. 26; (5.5), p. 27; Lemma 7.4 (2), pp. 37–38 (LV20 lines 1194, 1254, 1729–1732) | (iii): `G_K`-equivariant description of `π^{-1}(y_0)`; (5.5): `π^{-1}(y) → H¹_et(Y_K̄, ℤ/(q−1))`; 7.4 (2): geometric fibre is `S(y_0)`, `G_K`-equivariant for `K`-points | Locators hold; source is over `K` only, as stated | none |
| 0.14: `T_v^r ∈ LinearMap.isometryGroup ω` | general `x, y`; characteristic two | carrier at the pin is `{e | ∀ x y, B (e x) (e y) = B x y}`; `⟨x + r⟨v,x⟩v, y + r⟨v,y⟩v⟩ = ⟨x,y⟩ + r⟨v,y⟩⟨x,v⟩ + r⟨v,x⟩⟨v,y⟩ = ⟨x,y⟩` by `⟨x,v⟩ = −⟨v,x⟩`, `⟨v,v⟩ = 0` | Holds; name exists at the pin | none |
| Supplier contract: `adicCompletionSemilocalEquiv` | pinned Tau Ceti; NumberFieldArithmetic Layer 5 | declared in `TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`; NumberFieldArithmetic uses `v.adicCompletionSemilocalEquiv K (𝓞 L) L : K_v ⊗[K] L ≃ ∏ L_w` | Name resolves | none |

The rows for untouched statements stand as in the previous review, of `2defaf5`.

- Source locators read in LV20 for this re-review: 6 (Definition 5.1 p. 25; property (iii) p. 26; (5.5) p. 27; (6.2) p. 30; Lemma 6.4 pp. 33–34; Lemma 7.4 pp. 37–38). All six were already locators of the README on `main`, so the description's note on sources stands for this folder.
- Library declarations opened at the pin: 2 (`LinearMap.isometryGroup`, `TauCeti/LinearAlgebra/SesquilinearForm/IsometryGroup.lean`; `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv`, `TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`). Neither old name (`TauCeti.BilinForm.isometryGroup`, bare `semilocalEquiv` as the 5.3 map) remains in the folder.
- Cross-roadmap citations resolved: AbelianSchemesAndArithmeticModuli §A1.1 (local constancy of the relative dimension, at this head); GaloisSectionsPadicPeriodMaps at this head still cites the four new units by section.
- Record: against `main` the folder differs by 66 added lines and no deletion; no layer, item or id is removed or retitled. The name changes since `2defaf5` are `main`'s own text, merged in.
- Dependency check: `depcheck: 34 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: the single warning `declaration uses sorry` (59:8). The file is unchanged; both elaborated signatures keep their binders. The automatic checks all passed.
- Changes outside the folder: every changed file lies in a roadmap folder that is the pull request's own.
- Pull request text: the title and description describe this folder correctly at this head (four new units §2.12, §3.20, §7.10, §8.15; no statement moved or renumbered; no Lean change here).

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII; the four new objects are owned here, GaloisSectionsPadicPeriodMaps consumes them by section, and neither of the other two states them.

Source independence: changed passages only; 5 passages (the reworded definition of 2.12 and the four locator sentences) compared with 1 source, LV20, at Definition 5.1, (6.2), Lemma 6.4 and Lemma 7.4; none shared beyond standard names. Largest share LV20, about 114 of 151 locators; no layer added, removed or reordered, so contents not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020), LV.8–LV.10 their full-monodromy Theorem 8.1 for the Kodaira–Parshin family, giving Mordell's conjecture; the new units supply the generality GaloisSectionsPadicPeriodMaps uses. Rests on the README summary, its Downstream consumers and LV20 §§5–8.

## Not verifiable

- The seeded sample targets (0.1, 0.16, 0.18, 1.9, 3.6, 3.16, 5.16, 5.17, 5.18, 7.3, 8.1, 8.2, 8.5, 9.9, 10.8) lie in untouched text that the change does not alter; they were not reopened in this re-review beyond what the changed passages cite.
- The description's counts over the whole pull request (49 gaps, 17 suppliers, 27 consumers) were not recomputed; only what concerns this folder was checked.

## Source issues

- none

## For the human reviewers

- none
