# Review of HilbertModularSurfaces (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change repoints three links in the table "Consumed, not redefined" of *Scope and ownership* (README lines 1913, 1914, 1920) from `../GlobalNumberFields/` and `../AnalyticToricGeometry/`, which do not exist, to the archived copies under `Completed/`. I checked that each new link resolves, that the cited layers exist there with the subjects the rows give them (GlobalNumberFields Layers 2 and 11, AnalyticToricGeometry Layers 0, 2, 3), that every Tau Ceti name in the changed rows is declared at the pin, and that the exact sequence `Cl⁺ → Cl` in those rows agrees with the roadmap's own class numbers. Accepted: no finding, one small correction (a line count in the pull request's description), no format note, nothing left for a human to decide. The previous review of this folder accepted with no open finding, and this folder's text is unchanged since the head it read.

## C01 — The description's count of the diff is out of date

A reader told to read "the diff (61 insertions, 38 deletions)" will find a different diff. At this head `git diff --stat origin/main...HEAD` reports 18 files changed, 64 insertions and 40 deletions; the last commit added 6 and removed 5 lines in `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`. The text that would be right is "(64 insertions, 40 deletions)". Everything the description says about this folder ("`HilbertModularSurfaces` (3)" under S7, no `Suggested.lean` changed, no target added, removed or restated) agrees with the head.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| README line 1913: `1 → {±1}²/sgn(R^×) → Cl⁺ → Cl → 1` | `ℚ(√3)`: `ε = 2+√3`, conjugates `3.732, 0.268`, norm `+1`; `sgn(R^×) = {±(1,1)}`, kernel order 2, `h = 1` so `h⁺ = 2`; README line 463 says `h⁺ = 2`. | Agrees |
| Same sequence, a unit of norm −1 | `ℚ(√5)`: `ε` conjugates `1.618, −0.618`, norm −1, kernel trivial, `h⁺ = 1` (README lines 205, 1661). `ℚ(√2)`: `2.414, −0.414`, norm −1, `h⁺ = 1` (line 1677). | Agrees |
| Sequence against §0.2: `h⁺/h ∈ {1,2}`, `h⁺ = h ⟺ N(ε) = −1` (README line 191) | `sgn(R^×) ∋ ±(1,1)`, so the kernel has order `4/2` or `4/4`; order 1 iff a unit has signs `(+,−)`, iff `N(ε) = −1`. | Consistent |
| Row 1913 kernel against Tau Ceti `toClassGroup_ker` | `NumberTheory/NumberField/NarrowClassGroup/Basic.lean:207`: `ker toClassGroup = mkPrincipal.range`. Image of `F^×` is `F^×/(F^×_{≫0}·R^×) ≅ {±1}²/sgn(R^×)`. | Same statement |
| Row 1913 Tau Ceti names | `NarrowClassGroup` Basic.lean:84; `toClassGroup_surjective` :160; `toClassGroup_ker` :207; `instFinite` Finite.lean:38; `card_eq_card_classGroup_mul_card_ker` Finite.lean:59. | All declared |
| Row 1913 identification (and §0.2, line 189) | `narrowEquivNarrowClassGroup`, `NumberTheory/NumberField/Global/RayClass/Narrow/Basic.lean:134`: `RayClassGroup (narrowModulus K) ≃* NarrowClassGroup K`. `RayClassGroup` RayClass/Basic.lean:130; `narrowModulus` Modulus.lean:288. | Matches |
| Rows 1913–1914 link; GlobalNumberFields Layers 2, 11 | `TauCetiRoadmap/GlobalNumberFields` absent; `Completed/GlobalNumberFields/README.md` present. Layer 2 (line 279) has moduli, `narrowModulus`, ray class carriers; Layer 11 (line 571) has `NumberFieldOrder`, conductor, `Pic O`. | Resolves; subjects match |
| Row 1920 link; AnalyticToricGeometry Layers 0, 2, 3 | `Completed/AnalyticToricGeometry/README.md`: Layer 0 line 186 (algebraic supplier in `TauCeti/Geometry/Toric/Algebraic/`), Layer 2 line 302, Layer 3 line 361. Tau Ceti: `IsRegularCone` Regular.lean:113, `Fan.IsSubdivision` Fan/Subdivision.lean:51, `algebraicRealization` Fan/Scheme.lean:143. | Resolves; subjects match |
| Sampled §0.2 (cited by row 1913): components of `X₀(𝔑)` are `Cl⁺(R)`; principally polarized iff class of `𝔡⁻¹` | `lmfdb-component` line 90: components in bijection with the narrow class group; principally polarized exactly for the inverse different. | Supported |
| Open revision of GlobalNumberFields | At its head the folder is still `Completed/GlobalNumberFields`, with Layer 2 (line 371) and Layer 11 (line 860), same titles. | Links stay valid |
| Description against the head | "`HilbertModularSurfaces` (3)": 3 links changed. "61 insertions, 38 deletions": head gives 64 and 40. "18 roadmap READMEs": 18 files. | One count stale (C01) |

- Previous review: accepted with no finding; nothing to repair, re-raise or settle. This folder is byte-identical to the head it read (the later commit touches only ClassicalArithmeticCompletion).
- Record: the README at the merge base and at the head have the same 8 layers; no heading, item or `Suggested.lean` declaration removed, retitled or added.
- Source locators checked against the text: 1 (`lmfdb-component` line 90, for §0.2). The changed rows carry no locator; no README locator is flagged unverified; the other sampled targets (0.4, 1.3, 2.2, 2.3, 3.8, 3.9, 4.2, 4.6, 5.3, 6.2, 6.5, 7.1–7.3) lie in untouched text the change does not affect.
- Library declarations opened at the pinned Tau Ceti: 14 (the six of row 1913, `RayClassGroup`, `narrowModulus`, `NumberFieldOrder` at Orders/Basic.lean:63, three toric ones, and `IsTotallyPositive`, `units_sq_index_eq` of the adjacent row).
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2 and 11 and AnalyticToricGeometry Layers 0, 2, 3, on main; all 15 relative links of the README (10 distinct targets) resolve at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change touches no `*Needs:*` line and both relinked suppliers are on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else; no `set_option`. The file is unchanged, so signatures and the one-tactic probe were not redone.
- Changes outside the folder: only the 17 other roadmap folders the pull request names as its own.

Overlap check: read HilbertModularForms, QuaternionArithmetic, ShimuraCompactifications on main and SiegelModularForms (open); the objects of the changed rows (narrow class group, ray classes, orders and `Pic`, toric fans) are owned by Tau Ceti, GlobalNumberFields and AnalyticToricGeometry; nothing shared.

Source independence: changed passages only; 4 passages compared (the three changed rows, which cite no source, and §0.2's component sentence with `lmfdb-component` line 90) with 1 source, none shared; arrangement not compared (no layer added, removed or reordered) and the largest-share count not recomputed.

Research link: The roadmap states Hirzebruch's cusp resolution and proportionality (hirzebruch, 1973), van der Geer's invariants and level-one classification (vandergeer, 1988), and the invariants tabulated by Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) for the LMFDB; this rests on the README's summary and references.

## Not verifiable

- none: the changed rows cite no source; the settled uncertified texts (`vandergeer`, `prestel`, `hartshorne`, `hirzebruch`) are not cited in the changed or affected text.

## Source issues

- none

## For the human reviewers

- none
