# Review of MetricUltraproductsOfNormedRings (pull request #7675 at d61f64e)

**Verdict:** accepted

**Summary.** Accepted: the eight changed lines repair the library prerequisites and the neighbouring-roadmap pointer without changing a mathematical target. All three previous small corrections are repaired, and the title and description agree with this head. There are no findings, small corrections or format notes. The earlier questions for human reviewers about source coverage and the scope decision remain.

## Previous findings

The review of `75a120d` had no findings (R); its three small corrections are accounted for below.

- C01 — repaired: §2.1, README lines 435–439, now names `Memℓp.nsmul`, `Memℓp.zsmul` and `Function.Injective.ring`, matching `inftyRingOfMemℓp` and the supplier contracts.
- C02 — repaired: README lines 1549–1550 retain only ContinuousRankLatticesAndFiltrationsPartII §6.2; the nonexistent ContinuousRankLatticesAndFiltrations §§11.4–11.5 pointer is gone.
- C03 — repaired: the description says “Every prerequisite is on main (LengthSpacesAndPointedLimitsDictionary among them)” and distinguishes consumers and neighbouring owners from prerequisites.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 bounded-identity ring construction, cited by the changed needs | ℝ with norm cᵢ·abs(x), c_even = 1, c_odd = 2; zero rings | Natural cast 3: sup norm = 6 = 3·2; integer cast −2: sup norm = 4 = abs(−2)·2; zero-ring casts: 0 = 0. | The new citations supply the bounded casts; coordinatewise multiplication and identity are preserved. | Prerequisites corrected; statement unchanged. |
| Retained scope pointer: rescaled ultralimits, ContinuousRankLatticesAndFiltrationsPartII §6.2 | Principal ultrafilter; X = ℝ, base point 0; x = 1, y = 3; scales 2 and 0 | Scale 2: ρ(x,y) = 2·abs(1−3) = 4, quotient distance 4. Scale 0: ρ(x,y) = 0, quotient distance 0. | The cited section defines this metric quotient, including Hadamard factors. | Broken adjacent pointer removed. |

The rows for untouched statements stand as in the previous review, of `75a120d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, lines 1549–1550 | ContinuousRankLatticesAndFiltrationsPartII §6.2 | yes, “Rescaled ultralimits” | yes: the carrier for pointed pseudometric spaces, hence Hadamard spaces | Neighbouring object, not a prerequisite. |

- Changed passages: 2 README passages; no section, target or external source added or removed; no mathematical statement, Lean declaration or signature changed; the seeded source sample falls outside them.
- Library declarations opened at the pin: `Memℓp.nsmul`, `Memℓp.zsmul`, `Memℓp.infty_mul`, `lp.inftyRing` (Mathlib/Analysis/Normed/Lp/lpSpace.lean:304, 307, 931, 1019) and `Function.Injective.ring` (Mathlib/Algebra/Ring/InjSurj.lean:188); the three added names are used at Suggested.lean lines 150–154.
- The four Tau Ceti inputs of §2.1 were also opened: quotient ring instances (TauCeti/Analysis/Normed/Ring/TwoSidedIdeal.lean:102, 126; TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean:507) and closedness (TauCeti/Analysis/Normed/Lp/VanishingAtInfinity.lean:32); §§1.2 and 1.5 still supply the norm and induced operations.
- Elaboration of TauCetiRoadmap/MetricUltraproductsOfNormedRings/Suggested.lean: exit 0, twelve `declaration uses sorry` warnings only; its `rfl` comparison with `lp.inftyRing` passes. The elaborated ring and units signatures retain the bounded-identity hypothesis; no signature changed.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Fresh dependency check: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`. Fresh section check: `sections: 0 finding(s) against d931ea4d9d04 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Pull request text: title, `roadmap-summary` block and prose agree with the new folder, its targets, generality and prerequisite status; all three named supplier-contract roadmaps are on main. Other generated blocks were excluded as required.
- Outside-folder diff: empty; `metadata.toml` has `topic = "math.FA"` and `core = true`; no existing unit needs a fingerprint-change classification.
- Filed text: none found.

Overlap check: no object added. Re-read ContinuousRankLatticesAndFiltrationsPartII §6.2, which owns the retained neighbouring rescaled-ultralimit construction. The earlier scope audit of LengthSpacesAndPointedLimitsDictionary, ResolutionInPositiveCharacteristicPartV, MeasurableCardinalsAndUltrapowers and ContinuousRankLatticesAndFiltrations stands as at `75a120d`; this change creates no overlap.

## Not verifiable

- BBHU08 remains settled as uncertified; its untouched locators were not reopened.
- The description's account of AI assistance cannot be verified from the roadmap files.

## Source issues

- none

Source independence: changed passages only: 2 passages compared with pinned Mathlib and the cited neighbouring roadmap, with 0 new external source locators; no copied prose or reused material. No layer was added, removed or reordered, so the earlier arrangement comparison stands (largest share OAI26lib, 21 of 66 locators; contents independent).

Research link: Banach-space ultraproducts (Heinrich, J. reine angew. Math. 1980), continuous model theory (BBHU08; Farah–Hart–Sherman), ultraproducts of valued fields (Hils–Ludwig, J. Symb. Log. 2026). In the repository, PressureLawsAndTaggedPacketsPartIII §1.1 (open) cites nine sections here, and the planned parts of ResolutionInPositiveCharacteristic are to use Layers 3, 5 and 6.

Scope: in scope by a maintainers' decision — reduced products and metric ultraproducts are refereed mathematics (HEI80, HL22), but the unit criterion, spherical completeness, the embedding of §6.3, profile compactness and p-basis distortion are carried only by the unrefereed OpenAI `openai/math` development, which Decision 1 admits; the filter-level form of §5.5(a), beyond that development's ultrafilter form, is covered by the maintainer's decision on this pull request.

## For the human reviewers

- Layer 4 and §6.5 have no refereed source: only OAI26lib carries them. The mathematics was recomputed in an earlier review and is sound; whether Decision 1 is meant to cover whole layers is a maintainers' judgement.
- §5.5(a) for every countably incomplete proper filter is proved in no cited source; the route in the README was checked step by step in an earlier review and is complete.
- BBHU08 was not read; its four locators are unchecked.
