# Review of HilbertModularSurfaces (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change repoints three links in the table "Consumed, not redefined" of *Scope and ownership* (README lines 1913, 1914, 1920) from the active folders of GlobalNumberFields and AnalyticToricGeometry, which do not exist, to their archived copies under `Completed/`. Each new link resolves, and the sections they point to exist with the subjects the rows give them: GlobalNumberFields Layers 2 and 11, AnalyticToricGeometry Layers 0, 2 and 3. Every Tau Ceti name in the changed rows is declared at the pin, and the exact sequence `Cl⁺ → Cl` in the same rows agrees with the roadmap's own class numbers. The pull request's description is accurate for this folder. Accepted, with no finding, small correction or format note, and nothing left for a human to decide. The previous review of this folder had no open finding.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| README line 1913: `1 → {±1}²/sgn(R^×) → Cl⁺ → Cl → 1` | `ℚ(√3)`: `ε = 2+√3 ≈ (3.73, 0.27)`, `sgn(R^×) = {±(1,1)}`, quotient order 2, `h = 1` gives `h⁺ = 2`; README lines 463 and 1721 say `h⁺ = 2`. | Agrees |
| Same sequence, units of norm −1 | `ℚ(√5)`: `ε ≈ (1.618, −0.618)`, `sgn(R^×) = {±1}²`, kernel trivial, `h⁺ = 1` (README lines 205, 1661). `ℚ(√2)`: `1+√2 ≈ (2.414, −0.414)`, `h⁺ = 1` (README line 1677). | Agrees |
| Sequence against §0.2's `h⁺/h ∈ {1,2}`, `h⁺ = h ⟺ N(ε) = −1` (README line 191) | `sgn(R^×) ⊇ {±(1,1)}`, so the kernel has order 1 or 2. It has order 1 iff some unit has signs `(+,−)`, iff `N(ε) = −1`. | Consistent |
| Row 1913 kernel against Tau Ceti `toClassGroup_ker` | `NarrowClassGroup/Basic.lean:207`: `ker toClassGroup = mkPrincipal.range`, the image of the principal ideals. The sign map `F^× → {±1}²` is onto with kernel `F^×_{≫0}`, so the image is `{±1}²/sgn(R^×)`. | Same statement |
| Row 1913 Tau Ceti names | `NarrowClassGroup` Basic.lean:84; `toClassGroup_surjective` :160; `toClassGroup_ker` :207; `instFinite` Finite.lean:38; `card_eq_card_classGroup_mul_card_ker` Finite.lean:59 (`#Cl⁺ = #Cl · #ker`). | All declared |
| Row 1913 identification | `TauCeti.GlobalNumberFields.narrowEquivNarrowClassGroup` (RayClass/Narrow/Basic.lean:134): `RayClassGroup (narrowModulus K) ≃* NarrowClassGroup K`. `RayClassGroup` RayClass/Basic.lean:130; `narrowModulus` Modulus.lean:288. | Matches the row |
| Rows 1913–1914 link and GlobalNumberFields Layers 2, 11 | At the base, `TauCetiRoadmap/GlobalNumberFields` is absent and `Completed/GlobalNumberFields/README.md` is present. Layer 2 (line 279): `narrowModulus`, `RayClassGroup 𝔪`. Layer 11 (line 571): `NumberFieldOrder`, conductor, `Pic O`. | Resolves; subjects match |
| §3.5 consumer (README line 876) of the relinked Layer 11 | Needs `Pic` of an order and the extension/contraction equivalence prime to the conductor. The archived Layer 11 builds both on invertible ideals prime to the conductor (lines 592–594). | Supplied |
| Row 1920 link and AnalyticToricGeometry Layers 0, 2, 3 | Layer 0 (line 186): fans, regular cones, fan scheme, subdivisions. Layer 2 (:302): affine analytic charts. Layer 3 (:361): finite-fan gluing. Tau Ceti: `IsRegularCone` Regular.lean:113, `Fan.IsSubdivision` Fan/Subdivision.lean:51, `algebraicRealization` Fan/Scheme.lean:143. | Resolves; subjects match |
| Open revision of GlobalNumberFields (#1339) | At its head, `Completed/GlobalNumberFields/README.md` keeps Layer 2 (line 371) and Layer 11 (line 860) with the same subjects, in the same folder. | The new links stay valid after it merges |
| Description, sentences on this folder | "`HilbertModularSurfaces` (3)" under S7: 3 links changed. "Prose-only fixes to 18 roadmap READMEs": 18 folders. "60 insertions, 37 deletions": `git diff --stat` gives the same. "changes no `Suggested.lean`": true. | Agrees |

- Previous review: it was of the pull request that added this roadmap, and it accepted with R01–R04 already repaired. No finding is open, and nothing is re-raised or settled as not actionable.
- Record: the merge-base README and the head have the same 8 layers, with no heading removed, retitled or added and no `Suggested.lean` declaration changed. No completed item is reduced.
- Source locators: the three changed rows carry none. No README locator is marked unverified, and the seeded sample targets (1.3, 2.3, 2.5, 3.1, 3.5, 3.9, 3.11, 4.1, 4.6, 4.9, 5.1, 6.4, 6.5, 7.2, 7.3) lie outside the changed and affected text. Only the supplier reference of 3.5 to Layer 11 was rechecked, above.
- Library declarations opened at the pinned Tau Ceti: 12 (the six of row 1913, `RayClassGroup`, `narrowModulus`, `NumberFieldOrder` at Orders/Basic.lean:63, and the three toric ones). I also opened `NumberField.IsTotallyPositive` and `units_sq_index_eq` in the adjacent untouched row; both exist.
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2 and 11, and AnalyticToricGeometry Layers 0, 2 and 3, on main. All 15 relative links of the README (10 distinct targets) resolve at this head.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 41 roadmaps, 340 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The change touches no `*Needs:*` line, and both relinked suppliers are on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else. Six definitions (`hjStream`, `hjDigit`, `IsReduced`, `hjPeriod`, `IsOriented`, `multiplierUnits`) elaborate without `[NumberField F]`. Their bodies need only a field with a real embedding, and every theorem that uses them carries `[NumberField F]`, so this is not a defect, and the file is untouched.
- Changes outside the folder: the pull request changes only the 18 roadmap folders it names.

Overlap check: I read HilbertModularForms, QuaternionArithmetic and ShimuraCompactifications on main, and SiegelModularForms at its open head, for the objects of the changed rows (narrow class group, narrow ray classes, orders and `Pic`, toric fans and regular cones). Each that uses them consumes them from Tau Ceti, GlobalNumberFields or AnalyticToricGeometry, and none owns them. Nothing is shared.

Source independence: changed passages only. I compared 3 passages (the changed table rows), which cite no source and consist of library names, roadmap citations and links, so no wording is shared with any source. The arrangement was not compared, since no layer is added, removed or reordered, and the largest-share count was not recomputed.

Research link: The roadmap formalises Hirzebruch's resolution of the cusps and his proportionality formula (hirzebruch, 1973), the invariants and level-one classification of van der Geer (1988), and the invariants tabulated by Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) for the LMFDB. This rests on the README's summary and references.

## Not verifiable

- none: the changed rows cite no source. The settled uncertified texts (`vandergeer`, `prestel`, `hartshorne`, `hirzebruch`) are not cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
