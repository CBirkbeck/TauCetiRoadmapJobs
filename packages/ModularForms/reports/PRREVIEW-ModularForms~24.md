# Review of ModularForms (pull request #4811 at 560cf8e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `a1addea`. The previous review had no finding; this head repairs its one small correction inside this folder: §10E and the ComplexKahlerGeometry contract now say that the tensor products, duals and canonical bundle come from ComplexManifolds Milestone 7 through ComplexKahlerGeometry §4.1, and the cited sections state that. Accepted, with no small correction, one format note carried over and one question carried over, none blocking; nothing is left for the human reviewers to decide.

## N01 — Layer 7's title and the Dependencies paragraphs of Layers 7 and 10 describe only the earlier units

Not repaired (the text is unchanged). Layer 7 is titled "sharp L-series convergence", and its Examples and Dependencies (lines 623–630) speak only of §7.1; Layer 10's Dependencies (lines 1431–1439) mention neither §10E nor ComplexKahlerGeometry. A sentence for each new unit in its layer's Dependencies would do. If Layer 7 is retitled, it keeps its old anchor.

## Questions for the author

- §10E forms `E⊗𝒪(nD)` with `𝒪(nD)` "built on each component as in §10B". §10B builds the divisor sheaf over its own holomorphic structure sheaf; ComplexKahlerGeometry §4.1 rebuilds a bundle only from a locally free module over its structure sheaf R. Is §10B's structure sheaf meant to be that R, so that §4.1's reconstruction turns `𝒪(nD)` into a bundle, or is a comparison needed that no unit states? What stopped me: §10B does not say which carrier its line bundles live on, and I did not trace FuchsianOrbifolds Layers 4–5 for it.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `a1addea`) had no finding R01, R02, …: it accepted with small corrections C01–C02, format note N01 and one question. Their state at this head:
- C01 (the contract credited ComplexKahlerGeometry §4.1 with bundle operations it consumes) — repaired: line 1819, "Section 4.1 supplies, on the bundle operations and canonical bundle of ComplexManifolds Milestone 7 (§§7.2 and 7.5 there) that it consumes, holomorphic vector bundles of a fixed finite rank"; the *Needs:* line of §10E (line 1419) says the same.
- C02 (the lattice–modular comparison of §10D and EllipticCurvePeriodsAndModularParametrizations §1.1) — not repaired: deferred (D01).
- N01 (Layer 7 title, Dependencies of Layers 7 and 10) — not repaired: written again above.

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §10E vanishing of `H¹(C;E⊗𝒪(nD))` for n≥n₀, whose *Needs:* line changed | genus 1, D=P, E=𝒪; ℙ¹, D=P, E=𝒪(−3)⊕𝒪 | Genus 1: `h¹(𝒪(nP))=h⁰(𝒪(−nP))`: 1 at n=0 (=g), 0 for n≥1, n₀=1. ℙ¹: n=1 gives `h¹(𝒪(−2)⊕𝒪(1))=1`; n=2 gives 0 | holds; agrees with the unit's D=0 Check | none |
| Contract clause: duals and canonical bundle from ComplexManifolds §§7.2, 7.5 | line bundle with cocycle g; ℙ¹ with `w=1/z` | dual cocycle `g⁻¹`, `L⊗L*` from `g·g⁻¹=1`; `dw=−z⁻²dz`, so `K_ℙ¹=𝒪(−2)`, degree 2g−2=−2 | holds; convention matches Serre duality `E*⊗K` of §5.10 | none |

The rows for the untouched statements stand as in the previous review, of `a1addea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10E | ComplexKahlerGeometry §4.1 | yes, on `main` | yes: fixed-rank holomorphic bundles and their section sheaves; consumes the operations of ComplexManifolds Milestone 7 | as the changed text now says |
| §10E | ComplexKahlerGeometry §4.4 | yes, on `main` | yes: componentwise assembly, varying rank, rank zero, bundle-valued forms | unchanged |
| §10E | ComplexKahlerGeometry §2.5 | yes, on `main` | yes: holomorphic-form sheaves and the Dolbeault theorem | unchanged |
| §10E | ComplexKahlerGeometry §5.10 | yes, on `main` | yes: compact Dolbeault Hodge theory and Serre duality | unchanged |
| §10E, contract | ComplexManifolds Milestone 7, §7.2 | yes, on `main` | yes: cocycle gluing; duals as Hom bundles; tensor and exterior powers holomorphic | named as what §4.1 consumes |
| §10E, contract | ComplexManifolds Milestone 7, §7.5 | yes, on `main` | yes: holomorphic cotangent bundle and canonical line bundle `K_M` | named as what §4.1 consumes |

- Change since `a1addea`: 38 insertions, 29 deletions; in the README, 8 insertions and 6 deletions in two passages (the *Needs:* line of §10E and the ComplexKahlerGeometry contract). `PROGRESS.md` and `STATUS.md` changed only by the merge of `main` and equal `main`'s files. Against `main` the folder differs in the README alone (107 insertions, 23 deletions); no layer, item, heading or anchor is removed or retitled.
- Sample: none of the seeded targets falls in the changed passages, which cite no external source. Source locators checked against a text: 0.
- Library declarations opened: 0 (`Suggested.lean` is unchanged and identical to `main`'s).
- Cross-roadmap citations resolved (7): ComplexKahlerGeometry §§2.5, 4.1, 4.4, 5.10 and ComplexManifolds §§7.2, 7.5 on `main`; EllipticCurvePeriodsAndModularParametrizations §1.1 (for D01: it still does not cite ModularForms §10D).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else. Automatic checks: all passed.
- Pull request's text: its sentence on this folder (the ComplexKahlerGeometry contract for §10E, the removal of EllipticPeriods, "no roadmap takes that comparison from §10D") agrees with the head; every file the pull request changes lies in a roadmap folder it owns.
- Overlap check: read HalfIntegralWeightModularForms, EisensteinIdealAndRationalTorsion, MaassForms; nothing shared with the change. The lattice–modular comparison of §10D is shared with EllipticCurvePeriodsAndModularParametrizations §1.1; owner ModularForms §10D (deferred, D01). The open pull requests listed as conflicting with this one conflict in other folders, not in this one.

Source independence: 2 changed passages compared (changed passages only) with 0 sources: they cite no external source and were compared with ComplexKahlerGeometry §4.1 and ComplexManifolds §§7.2, 7.5, none shared; no layer was added, removed or reordered, so the contents were not compared.

Research link: per the README's References and Downstream consumers, the roadmap is the classical theory beneath Deligne–Serre 1974 (weight-one forms, §8.1), Atkin–Li 1978 (twists of newforms) and Popa–Zagier 2017 (the trace formula, §11.1). §7.2 supplies CMRankZeroConverse's central L-values.

## Not verifiable

- none in the changed passages (they cite other roadmaps only).

## Source issues

- none

## For the human reviewers

- none
