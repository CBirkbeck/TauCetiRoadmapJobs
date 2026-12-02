# Review of PadicComparisonForFunctorCohomology (pull request #3429 at fc041d6)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `e5bfa10`: the convention for "crystalline" and the proof route of 8.3. Both were checked against PadicPeriodRings §§4.1, 4.3, CrystallineRepresentationsAndKisinModules §§1.3, 3.1, 7.1, 7.2 and PadicHodgeTheory §§0.4, 0.5 as this pull request leaves them, and both are correct; the folder is accepted. No finding; two small corrections (the Summary still says crystallinity is defined with `B_max`, and the *Needs:* line of 8.3 and the scope list do not name PadicPeriodRings) and two format notes, none blocking. One question of scope is left for the human reviewers.

## C01 — The Summary still says that crystallinity is defined with `B_max`, against the new convention

The Conventions now say (lines 130–137) that crystalline means that `B_cris ⊗ D_cris(T) → B_cris ⊗ T` is an isomorphism, with `MaxAdmissible` as the route's auxiliary condition and "no second definition". The Summary still reads "crystallinity, defined here with the ring `B_max`, is crystallinity in Fontaine's sense" (line 23); the opening of Layer 8 (line 1252) and the scope list (lines 1476, 1482) speak of "crystalline representations through `B_max`" and "crystallinity through `B_max`" as a notion of CrystallineRepresentationsAndKisinModules §3.1, where that condition is now named `MaxAdmissible` and "crystalline" is the imported predicate. A reader of the Summary is told a definition the Conventions deny. Nothing stated is false: §7.2 (g) of that roadmap makes the two conditions equivalent for every rational representation of a group over `G_p`.

The same change touches 8.1 (d) (line 1291): "is crystalline (CrystallineRepresentationsAndKisinModules §3.1)" now means the comparison-map predicate, while the route of 8.1 (lines 1266–1267) carries the fixed elements of `B_max ⊗ Vⁿ(Y)`, that is `MaxAdmissible`. The statement holds, by §7.2 (g), which needs neither continuity nor finite dimension; the route and the *Needs:* line of 8.1 do not name it.

The smallest change: in line 23, "the auxiliary condition through `B_max` (`MaxAdmissible`) is equivalent to crystallinity"; in lines 1252, 1476 and 1482, "`MaxAdmissible`" for "crystallinity through `B_max`"; and in the route of 8.1 (d), "which gives `MaxAdmissible`, hence crystallinity by CrystallineRepresentationsAndKisinModules §7.2 (g)", with §7.2 added to its *Needs:* line.

## C02 — The *Needs:* line of 8.3 and the scope list do not name PadicPeriodRings, which the changed text now cites

The route of 8.3 (b) now takes `A_cris → A_max` from PadicPeriodRings §4.1 (line 1350), and the Conventions take the crystalline predicate from PadicPeriodRings §4.3 (line 131). The *Needs:* line of 8.3 (lines 1384–1388) lists neither section and still gives PadicHodgeTheory §0.5 for the maximal periods; the scope list (lines 1490–1493) attributes "`A_cris` and `B_cris` with the map `A_cris → A_max`" to PadicHodgeTheory §§0.4, 0.5, which at this head only reuse those objects from PadicPeriodRings §§3–4.1. PadicPeriodRings appears in no *Needs:* line and in no entry of the scope list, so an implementer of 8.3 is sent to a section that no longer builds the map.

The smallest change: add "PadicPeriodRings §4.1 (Period carriers and their structure maps), §4.3 (Fixed fields, regularity and the fundamental period identity)" to the *Needs:* line of 8.3, and in the scope list give the map `A_cris → A_max` and the crystalline predicate to PadicPeriodRings §§4.1, 4.3. The route of 8.3 (a) would also name where the comparison isomorphism becomes the dimension equality that (a) states (PadicPeriodRings §4.3, or §7.2 (b) of CrystallineRepresentationsAndKisinModules).

## N01 — The changed convention writes `K_0` without saying what it is

Line 131 writes `B_cris⊗_{K_0}D_cris(T)`; the sentence before it says "the maximal unramified subfield of `K_Γ`" and 8.3 writes `F_0`. "(`K_0` that subfield)" would do. The sentence "General-filter conditions retain their auxiliary names" (line 136) refers to names (`MaxAdmissibleAlong`, `PotentiallyMaxAdmissible`) that this README does not otherwise mention.

## N02 — Untouched text: symbols reused in 8.1, 8.3 and 6.5

Carried from the previous review, unchanged: `ι` names `ι_S` of 6.1, `ι_Y` of 8.1 (whose route says "carried along `ι`") and `B_cris → B_max` in the route of 8.3; the *In standard terms* of 6.5 writes the Hodge–Tate decomposition with `Vⁱ` where étale cohomology is meant.

## Previous findings

The previous report had no finding (no R01). Its other remarks:

- C01 — partly repaired: the Conventions now define crystalline by the comparison map and name `MaxAdmissible` as auxiliary (lines 130–137); the Summary (line 23), Layer 8 opening and scope list keep the old wording. Carried as C01.
- C02 — repaired: the head now contains the changes to PadicPeriodRings §4.1 and PadicHodgeTheory §0.5 that the description names; no sentence of the description is contradicted by this folder.
- N01 — not repaired (untouched text): carried as N02.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the supplier side | Result |
|---|---|---|---|---|
| Conventions, changed: crystalline = `α : B_cris ⊗_{K_0} D_cris(T) → B_cris ⊗ T` bijective | `T = 0`; `T = ℚ_p(1)`; `T = ℚ_p(η)`, `η` ramified of finite order; `T = ℚ̄_p` trivial | `0 → 0` bijective; `D_cris = K_0·t⁻¹⊗e`, `α` bijective; `D_cris = 0`, `α : 0 → B_cris` not surjective; `D_cris = K_0 ⊗ ℚ̄_p`, `α` associativity | PadicPeriodRings §4.3: same map, any `ℚ_p`-space, pulled-back action and `Γ`-invariants of §4.2; checks zero and `ℚ̄_p` there | same object |
| Conventions, changed: equivalent to `dim_{K_0} D_cris = dim T` for finite-dimensional continuous `T` | `ℚ_p(1)`: 1 = 1; `ℚ_p(η)`: 0 ≠ 1 | `α` injective always, so bijective iff ranks agree when `dim T < ∞` | PadicPeriodRings §4.3 states the equivalence on that domain; injectivity in general | true |
| Conventions, changed: `MaxAdmissible` ⇔ crystalline by §7.2 (g) | `T = 0`: both hold; `ℚ_p(1)`: `t⁻¹⊗e` spans, both hold; `ℚ_p(η)`: `D_max = 0`, both fail | forward: base change of `α` along `ι`; converse: `1⊗v = Σ b_i d_i`, apply `φ⊗1`, `φ(B_max) ⊆ B_cris` | CrystallineRepresentationsAndKisinModules §7.2 (g): any rational representation of `(Γ, j)`, no continuity or finite dimension; `φ(B_max) ⊆ B_cris` in PadicPeriodRings §4.1 | true; citation resolves |
| 8.3 route (a), changed | `(D_A, j)`, `T = Vⁿ(Y)`, `dim < ∞` by 5.3 (a) | 7.6 (a) gives spanning; §7.2 (g) gives `α` bijective; rank count gives `dim_{F_0} D_cris = dim_{ℚ_p} Vⁿ(Y)` | §7.2 (g), (b) at this head | proves 8.3 (a) as stated; the last step is unnamed (C02) |
| 8.3 route (b), changed: `ι : B_cris → B_max` from `A_cris → A_max` of PadicPeriodRings §4.1 | `γ_n(ξ) ↦ (p^n/n!)(ξ/p)^n`; `n = 2`, `p = 2`: `ξ²/2 = 2(ξ/2)²` | injective, compatible with `φ` and `G_p` | PadicPeriodRings §4.1: injective `A_cris → A_max`, `B_cris → B_max → B_dR`; §7.1 (c), (d) reuse them; §1.3 uses the same `B_max` | true; same map |
| 8.1 (d), affected by the convention | comparison-map reading; `MaxAdmissible` reading | route gives `MaxAdmissible` for `ρ_ét` through `1 ⊗ ι_Y` | §7.2 (g) makes the readings equivalent without hypotheses | true; route omits (g) (C01) |
| 7.6 *In standard terms*, untouched, cites §7.2 (b), (d) | `D_A` through `j`, continuous finite-dimensional | `MaxAdmissible` iff imported predicate | §7.2 (b) at this head is that equivalence | consistent |

The rows for untouched statements stand as in the previous review, of `e5bfa10`.

- Changed passages reviewed: 2 (the convention on `D_cris` and "crystalline", lines 127–137; the route of 8.3 (a), (b), lines 1347–1352). Affected text read: Summary lines 18–26, 50–58, 64–70; 7.6 statement and *In standard terms*; Layer 8 opening; 8.1 in full; 8.3 in full; scope list lines 1470–1495; the docstring of `Suggested.lean`.
- Cross-roadmap citations resolved at this head (9): PadicPeriodRings §4.1 (`A_max`, `A_cris → A_max`, `φ(B_max) ⊆ B_cris`), §4.3 (predicate, injectivity, dimension criterion); CrystallineRepresentationsAndKisinModules §1.3, §3.1, §7.1 (c), (d), §7.2 (a), (b), (d), (g); PadicHodgeTheory §0.4, §0.5.
- Published locators read against the text: 0; the change adds or alters none. Of the seeded sample only 8.3 falls in the changed text, and its changed locators are roadmap sections, all resolved.
- Merge base against head: 8 layers keep id and title; no heading, item or Lean declaration removed, added or restated (30 changed lines in all, in the Conventions, 7.6 (a), *In standard terms* of 7.6 and the route of 8.3).
- Supplier order: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no upward line, no cycle. PadicPeriodRings and PadicHodgeTheory are on `main` and earlier in the merge order; the sections cited are as this pull request revises them.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged: a module docstring and `import Mathlib`, no declaration) exits 0 with no warning; nothing to compare by `#check` and nothing to probe for padding. Every headline is named in the docstring as not statable.
- Changes outside the folder: none beyond the folders the pull request owns (PadicHodgeTheory, PadicPeriodRings, four ShortGRH siblings and the family's index).
- Overlap check: read CrystallineRepresentationsAndKisinModules, CohomologyOfFunctorsOnTestRings, PerfectoidQuotientsPartII; shared: the crystalline predicate (owner PadicPeriodRings §4.3, cited), `MaxAdmissible` and its comparison (owner CrystallineRepresentationsAndKisinModules §§3.1, 7.2, cited), `A_max`, `B_max` and `A_cris → A_max` (owner PadicPeriodRings §4.1, cited in the route of 8.3); the other two share nothing with the changed text. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 0 published sources (they cite roadmap sections only) and with the wording of PadicPeriodRings §4.3 and CrystallineRepresentationsAndKisinModules §§3.1, 7.2 in the same pull request, none shared beyond the defining condition; largest share Scholze (2013), 6 of about 31 published-source citations (count of an earlier review; the change alters none); the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018), and a Frobenius congruence relation after Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines.

## Not verifiable

- The sampled targets outside the changed passages (1.2, 3.2, 4.1, 4.3, 5.4, 5.5, 6.1, 6.3, 6.4, 6.5, 7.3, 7.4, 8.2, 8.4) were not read again: the change does not touch or affect them.
- The published locators that PadicPeriodRings §4.1 gives for the maximal period rings (Colmez) were not read here: they belong to that folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Scholl 1990). The family it serves follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication (README Summary and References).
