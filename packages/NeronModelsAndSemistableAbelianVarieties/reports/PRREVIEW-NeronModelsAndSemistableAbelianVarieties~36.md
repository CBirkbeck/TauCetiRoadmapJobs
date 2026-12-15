# Review of NeronModelsAndSemistableAbelianVarieties (pull request #6292 at 068d180)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `c50442c`. The one changed line, the `*Needs:*` line of §1.8, names exactly the five sections of AbelianSchemesAndArithmeticModuli that the range it replaces named on `main` (A0.1–A0.3, A1.1–A1.2), and each of them, with A1.8, states what §1.8 uses; the folder is unchanged since the head the previous review read. There are no findings. One small correction stands from the previous review, not repaired: nine other places of this README still cite the range `A0.1–A1`, which now takes in the new A0.4, so the description's sentence that the one such range is narrowed is not true of this folder. There are no format notes, and nothing is left for a human to decide.

## C01 — The range `AbelianSchemesAndArithmeticModuli:A0.1–A1`, cited in nine other places of this README, now takes in the new A0.4, so the description's "the one range that did is narrowed above" overstates the repair

A reader of §§1.5, 1.9 and 1.9a is told that these sections rest on formal abelian schemes, which none of them uses, and §1.8 itself now cites two different sets: its statement (line 392) keeps the wide range, its `*Needs:*` line (line 400) the narrowed list. At this head Layer A0 of AbelianSchemesAndArithmeticModuli ends with A0.4 (formal abelian schemes), added by this pull request; at the merge base it ended with A0.3. A0.4 lies between A0.1 and Layer A1, and A1.6a lies inside Layer A1. The range stands in the `*Needs:*` lines of §1.5 (line 296), §1.9 (line 432) and §1.9a (line 485), in the Dependencies of Layer 1 (line 595) and Layer 6 (line 4096), and in the prose of §1.8 (line 392), §6.5 (line 3712), the Scope (line 4355) and the Tau Ceti contracts (line 4539). The description says of the new sections that they are numbered "so that no range citation takes them in; the one range that did is narrowed above". No cycle results: A0.4 needs A0.1, and A1.2, A1.6, A1.9 for its Checks only, and the dependency check is clean.

Either repair makes the text true. Write `A0.1–A0.3, A1` for `A0.1–A1` on those lines, which keeps the sections they named on `main` (Layer A1 is then a whole-layer citation, which the description's paragraph on whole-layer citations already covers). Or amend the description's sentence to say that this roadmap's `A0.1–A1` citations (§§1.5, 1.8, 1.9, 1.9a, 6.5 and the Dependencies of Layers 1 and 6) still take in A0.4.

## Verified sound

Previous review (at 17bb72a): no findings; its small correction C01 is not repaired (the nine lines and the description's sentence are as they were) and is carried above. The folder and AbelianSchemesAndArithmeticModuli are unchanged between 17bb72a and this head.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.8 `*Needs:*` (the changed line) | headings of Layers A0–A1 of AbelianSchemes at merge base and head | base: A0.1–A1.2 = {A0.1, A0.2, A0.3, A1.1, A1.2}, 5 units; head: old range would be 6 (adds A0.4); new list = the same 5 | equal to the merge-base set | none |
| §1.8 abelian scheme is the Néron model | `y² = x³ − x` over ℤ₃ and ℤ₂ | Δ = −16·(4·(−1)³) = 64: a unit in ℤ₃, so abelian scheme, Φ trivial; ord₂ Δ = 6 > 0, so §1.8 is silent at 2 | consistent with §1.8 and its first Check | none |
| §1.8 Check 3 (negative control) | split Tate curve, q = 9 over ℚ₃ | ord(Δ) = ord(q) = 2 > 0, ord(j) = −2 < 0: no abelian-scheme model; Φ = ℤ/2, identity fibre 𝔾_m | fails `GoodReduction`, as stated | none |
| A1.8(2) as §1.8 uses it | S = Spec ℤ₃, X = S, A the model of `y² = x³ − x` | Hom_S(S, A) = A(ℤ₃) → A(ℚ₃) bijective; 2-torsion x = 0, 1, −1 reduces to 0, 1, 2 mod 3, three distinct points | the Néron mapping property on a test scheme | none |
| `HasGoodModel` against the README's `GoodReduction` | field-by-field; relative dimension 0 | Lean asks Smooth, IsProper, GeometricallyConnected, GrpObj, generic iso; Tau Ceti `AbelianScheme` has toOver + the same 4; dim 0: X = Spec R qualifies | same object over a DVR | none |
| range `A0.1–A1` (C01) | AbelianSchemes at merge base and head | base: A0.1–A0.3 and 10 units of Layer A1; head: A0.4 and A1.6a added, 2 more | the range grows by A0.4 (and A1.6a through Layer A1) | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AbelianSchemesAndArithmeticModuli A0.1 | yes | yes: the abelian-scheme carrier (proper, smooth, geometrically connected group object) and its base change | |
| §1.8 | AbelianSchemesAndArithmeticModuli A0.2 | yes | yes: the field adapters that identify the generic fibre with `A` | |
| §1.8 | AbelianSchemesAndArithmeticModuli A0.3 | yes | yes, through A1.2: `O_T ≅ (π_T)_*O_{A_T}` for every `T → S` | in the range on `main` |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.1 | yes | yes: base change to the local ring at `s` | |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.2 | yes | yes: pointed rigidity over any base | |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.8 | yes | yes: item 2 gives bijective restriction `Hom_S(X, A) → Hom_η(X_η, A_η)` for `X` smooth over a connected Dedekind `S` | untouched by the diff |

- Supplier sections opened at this head: A0.1, A0.2, A0.3, A0.4 (with its `*Needs:*` line), A1.1, A1.2, A1.8; the headings of Layers A0–A1 compared at the merge base (13 units) and the head (15). The supplier's Downstream consumers names §1.8 for A1.8 and §§1.5, 1.8, 1.10 for A0.1.
- Library: Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) opened and compared field by field with `HasGoodModel`.
- Cross-roadmap citations resolved: 6, all from §1.8. The citation tool lists no cross-roadmap citation of the README as found nowhere.
- Dependency check: `depcheck: 27 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. AbelianSchemesAndArithmeticModuli stands before this roadmap in the merge order.
- Elaboration: `Suggested.lean` (unchanged since the merge base) gives four `sorry` warnings and no error. The worker's automatic checks all passed; its note on the bare `import Mathlib` is form only and no remark.
- Record: 6 layers at the merge base and 6 at the head; no heading, layer, item or Lean declaration removed or retitled.
- Other open pull requests that change this folder: #4856 and #5417; neither touches §1.8, and both merge with this folder's change (the reported conflict of #4856 is in PadicHodgeTheory and ShimuraCompactifications, outside this folder). The description's merge-order list names both.
- Seeded sample: none of the 15 targets lies in the changed or affected text (§1.8's `*Needs:*` line), so none was checked in this review of the change.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, RelativeJacobiansAndIntegralCurveModels, FiniteFlatGroupsAndIntegralPadicHodgeTheory; for the changed text, abelian schemes and Weil extension are owned by AbelianSchemesAndArithmeticModuli (A0.1, A1.8) and "abelian schemes are Néron models" by this roadmap (§1.8); nothing else shared.

Source independence: changed passages only; 1 passage compared (the `*Needs:*` line of §1.8), which carries no source wording, so with 0 sources, none shared; largest share Conrad's *Semistable reduction for abelian varieties*, about 35 locators, ahead of Bosch–Lütkebohmert–Raynaud (about 22), as counted in the previous review of the unchanged text; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap builds Néron models, Grothendieck's semistable reduction theorem and monodromy pairing (SGA 7 IX, 1972), the Néron–Ogg–Shafarevich criterion and Raynaud's uniformisation; the README names Faltings's isogeny theorem, the Faltings height and level lowering among its consumers. Rests on the README's statement of purpose and references.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §1.2, Proposition 8, p. 15 (the source of §1.8, in text the change leaves untouched): not in the sources cache; no copy was sought, since the changed line cites no source.
- The description was read from the pull request as it stands now; the branch has moved past 068d180 since, in other folders only (this folder and AbelianSchemesAndArithmeticModuli are the same at the newer head).

## Source issues

- none

## For the human reviewers

- none
