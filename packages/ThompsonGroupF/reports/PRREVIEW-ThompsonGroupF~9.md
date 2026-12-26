# Review of ThompsonGroupF (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `4cd81a7`: accepted, with no findings, no small corrections and no format notes. The only change to the roadmap's text is the clause in the proof sketch of §4.5 that the previous review's C01 asked for, and it is true: AsymptoticDimension §4.3 takes its hyperbolic groups from HyperbolicGroups §4.1, whose defining inequality is the four-point condition §4.5 writes out. The other 52 lines are the generated `PROGRESS.md` and `STATUS.md`, which arrived with the merge of `main`. The source locators and the suppliers of AsymptoticDimension §4.3 stay with the human reviewers, as before.

## Previous findings

- C01 — repaired: "If `F` were hyperbolic, AsymptoticDimension §4.3, which is stated for the same four-point condition on the word metric of a finite generating family, would make its asymptotic dimension finite."

The previous report had no finding (R-numbered) to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.5 sketch, new clause: AsymptoticDimension §4.3 uses the same four-point condition | HyperbolicGroups §4.1 form `min((x·y)_w, (y·z)_w) − δ ≤ (x·z)_w`, doubled and rearranged | gives `d(x,z) + d(w,y) ≤ max(d(x,y) + d(w,z), d(y,z) + d(w,x)) + 2δ`: the display of §4.5 and `IsHyperbolicGroup`, same `2δ` | true; both quantify `∃ n, P : Group.Generators G (Fin n), δ` | none |
| `not_isHyperbolicGroup` (§4.5, cited by the changed text) | `ℤ²` square of side `n` in `F`'s `ℤ × ℤ`; trivial group | `4n ≤ 2n + 2δ` fails for large `n` in `ℤ²`; trivial group satisfies the definition with `n = 0`, `δ = 0` | statement non-vacuous; unchanged since `4cd81a7` | none |

The rows for the untouched statements stand as in the previous review, of `4cd81a7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | AsymptoticDimension §4.1 | on `main` | yes: `Group.asdim G` for a finitely generated group | unchanged |
| 4.5 | AsymptoticDimension §4.2 | on `main` | yes: `ℤⁿ` embedded for every `n` gives `Group.asdim G = ⊤` | unchanged |
| 4.5 | AsymptoticDimension §4.3 | on `main` | yes: a hyperbolic group has finite asymptotic dimension; its notion is `Group.IsHyperbolic` of HyperbolicGroups §4.1, the four-point condition on `P.wordLength (g⁻¹ * h)` | the new clause says so |
| 4.5 | CoarseGeometryOfGroupsDictionary §4.1 | on `main` | yes: hyperbolic when the word metric of some finite generating set satisfies the four-point condition | unchanged |

- Changed passages: 1 in `README.md` (2 lines of the sketch of §4.5). `Suggested.lean`, `metadata.toml` and every heading are as at `4cd81a7`. `PROGRESS.md` and `STATUS.md` are identical to `main`'s copies: `main`'s text, not the pull request's.
- Source locators checked against the text: 0; the change adds none (see Not verifiable).
- Declarations opened: HyperbolicGroups `Suggested.lean` at its open head (`IsHyperbolicWith`, `Group.Generators.IsHyperbolicWith`, `Group.IsHyperbolic`); `IsHyperbolicGroup` in `TauCetiRoadmap/ThompsonGroupF/Suggested.lean`. The pinned Tau Ceti has no `ThompsonF`.
- Cross-roadmap citations resolved: 4 of 4 on `main`; AsymptoticDimension and CoarseGeometryOfGroupsDictionary READMEs unchanged since `4cd81a7`.
- Dependency check: `depcheck: 143 roadmaps, 710 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration: 15 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Fingerprints: §4.5 is recorded `strengthened` and read so; the new clause adds no requirement. 19 units classified, 0 unclassified. Record: no layer, section or item removed or renumbered.
- Pull request's text: the description's account of this folder (suppliers replaced, definitions of 4.3 and 4.5, the statements added to `Suggested.lean`) agrees with the head; the new clause changes nothing it describes.
- Filed text: none found.

Overlap check: read LamplighterGroups, RightAngledArtinGroups, DehnFunctions, GrowthOfGroups, HyperbolicGroups, EndsOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary. Nothing changed in what is shared: restricted wreath products in general stay with LamplighterGroups and growth with GrowthOfGroups (open); hyperbolic groups are owned by CoarseGeometryOfGroupsDictionary §4.1, which §4.5 cites. The one other open pull request listed as changing this roadmap merges cleanly with this head.

Source independence: changed passages only. 1 changed passage (the clause in the sketch of §4.5) compared with 0 sources: it describes a supplier roadmap, not a source, and none of the 3 sources could be read. Largest share: clayMargalit17, 12 of 22 locators. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Thompson's group `F` is the standard test case for the amenability of finitely presented groups without free subgroups of rank two (README, Downstream consumers). Its presentations, normal form and simple commutator subgroup are those of Cannon, Floyd and Parry (1996), and its lack of free subgroups is due to Brin and Squier (1985), as the README cites them.

Scope: mainstream mathematics — geometric group theory; the change adds no section, target or source. Headlines: Cannon–Floyd–Parry, Enseign. Math. 42 (1996) (journal archive's record reached, text behind a login); Brin–Squier, Invent. Math. 79 (1985); Clay–Margalit (eds.), Princeton University Press (2017), as cited.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, every locator: no legal copy of the book was found.
- cannonFloydParry96, every locator, among them Theorem 3.4 in the docstring of the two-relator presentation: the journal archive's copy of volume 42 (1996) requires a login, and no other legal copy was found.
- brinSquier85, Theorem 3.1: the publisher's copy is paywalled.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 12 of 22 locators and could not be read, so neither the wording nor the arrangement was compared with it. No locator of cannonFloydParry96 or brinSquier85 was checked.
- §4.5 rests on AsymptoticDimension §§4.1–4.3, on `main`. Those sections in turn need QuasiIsometries, EndsOfGroups and HyperbolicGroups (`TauCetiRoadmap/AsymptoticDimension/README.md`, *Needs:* lines of §§4.1 and 4.3), none of which is on `main`.
- `TauCetiRoadmap/ThompsonGroupF/STATUS.md` (from `main`) records Layer 1 as done in Tau Ceti beyond the pin; the pinned Tau Ceti has no `ThompsonF`, so the README carries no `*In Tau Ceti:*` lines and `Suggested.lean` still defines the group itself.
