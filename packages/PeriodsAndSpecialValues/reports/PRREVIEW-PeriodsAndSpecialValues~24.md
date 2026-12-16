# Review of PeriodsAndSpecialValues (pull request #6510 at 9cba1d1)

**Verdict:** accepted

**Summary.** Accepted with no finding: an incremental re-review of the six lines changed since `2461105`, which make the supplier contract for MotivesAndAlgebraicCycles and the list of suppliers under Scope and ownership name §§2.1–2.8, as the fifteen *Needs:* lines already did; no statement, Check or Lean declaration changes. The description's account of this folder and of the other five holds at this head. There is one small correction (the title places six sections in six roadmaps; they lie in five) and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The title says "six sections in six roadmaps", but the six new sections lie in five roadmaps

A reader of the title expects a new section in each of six roadmaps and looks for one in PeriodsAndSpecialValues, which gains none. The description's own table lists six sections in five roadmaps (two of them, §0.9 and §4.7, in CrystallineCohomologyPartII), and its bullet for this roadmap says that only citations change; the change touches six READMEs, of which this one by 18 substituted lines.

"six sections, six roadmaps edited" or "six sections in five roadmaps, citations updated in a sixth" would be right.

## N01 — The *Needs:* line of PS.3.3a (line 714) omits BorelRegulators §1.1

The section's route uses that section (line 692, the two rational structures). Adding "§1.1 (the embedding space and its integral coordinates)" to the BorelRegulators item would complete the line. The omission is older than this pull request.

## Previous findings

The previous review, of `2461105`, had no finding (no R item). Its other remarks:

- C01 (the contract and the suppliers' summary still named all of MC.2) — repaired: "### MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8 and Layers 3–6" (line 2466), "§§2.1–2.8 supply tensor-compatible geometric realization functors" (line 2468), "§§2.1–2.8 realizations" (line 2416). The repair introduced no new problem.
- N01 (BorelRegulators §1.1 missing from the *Needs:* line of PS.3.3a) — not repaired; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract sentence "§§2.1–2.8 supply … realization functors … cycle maps" (line 2468) | Layer 2 of MotivesAndAlgebraicCycles at this head | headings 2.1–2.9; realizations in §2.3, cycle maps §2.4, comparisons §2.5, Betti/de Rham §2.6, étale §2.7; §2.9 crystalline, characteristic p only | §§2.1–2.8 cover what the sentence names | none |
| PS.0.1 Check, H¹(𝔾_m), which the contract's realizations feed | dlog z on the positive loop | MotivesAndAlgebraicCycles §2.6 Check: period 2πi, so integration matrix [2πi]; PS.0.1 line 72: I = [(2πi)⁻¹] | agree | none |
| Contract sentence "per : P → ℂ with per(L) = 2πi" (line 2468, unchanged words in a changed line) | the Tate class of (𝔾_m, {1}, dlog z, γ₊) | §6.7: P = P_eff[ℓ⁻¹]; §6.9: per sends ℓ to 2πi and ℓ⁻¹ to (2πi)⁻¹ | agree (the README writes L for ℓ) | none |
| Count of the substitution against the description | diff against the merge base | 18 added lines carry "§§2.1–2.8": 15 *Needs:*/Dependencies lines, plus lines 2416, 2466, 2468 | "fifteen citations" plus contract and suppliers' list holds | none |

The rows of the previous review for untouched statements stand as in that review, of `2461105`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, suppliers' summary (line 2416) | MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8, Layers 3–6 | yes | yes: projectors §1.1; realizations §§2.3–2.7; Layers 3–6 as titled | changed item only; the other suppliers of the line are unchanged words |
| Contract "MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8 and Layers 3–6" (lines 2466–2468) | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: tensor-compatible realizations (§2.3), cycle maps (§2.4), Betti, de Rham, étale (§§2.6–2.7) | changed |
| same | MotivesAndAlgebraicCycles §5.7, §§6.7–6.9, §6.10 | yes (§§6.7, 6.8, 6.9, 6.10 headings read; §6.9 marked point read) | yes | unchanged words |

- Source locators checked against the text: none; the diff adds no locator, the README flags none as unverified, and the seeded sample (the fixed-fibre projective map; residue coordinates and the small prime) lies in untouched text, checked in the review of `2461105`.
- Library declarations opened: none; `Suggested.lean` is identical to the merge base and to `2461105`.
- Cross-roadmap citations resolved: the rows above, in MotivesAndAlgebraicCycles at this head; that folder is unchanged between `2461105` and this head.
- Record: the merge base has 10 layers and the head keeps all with their titles; the one heading changed is the contract heading, to which no roadmap on main or in this pull request links.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`). No file outside the six named roadmap folders is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.
- Dependency check, in full: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`.
- Pull-request text against this head: the bullet for this roadmap holds (15 citations, contract and suppliers' list, no statement changed); the table's six headings exist at this head; the bullets for CrystallineCohomology §CR.3.6 ((1)–(3) over a PD scheme, (4) over W(k)) and EtaleDualityAndPerverseSheaves §1.4 (perfect field) agree with those sections; the two new suppliers of CrystallineCohomologyPartII are on main; the shared-folders line for this folder names the three open pull requests that change it and states the rebase rule. Only the title needs C01.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared. The change adds no object; three open pull requests also change this README (two conflict), and the description states that whichever merges second is rebased onto the first.

Source independence: changed passages only; 0 passages compared with 0 sources, since the three changed lines substitute a section range and carry no prose from a source. Largest share BF, about 26 of roughly 100 locators (Deligne about 24), as counted in the previous review. The diff adds, removes or reorders no layer, so contents were not compared.

Research link: Layers PS.0–PS.6 state Deligne's conjecture on critical values (Deligne), Beilinson's conjecture and the Tamagawa number conjectures of Bloch–Kato (1990) and Burns–Flach (2001), and prove Borel's theorem in the fundamental line; PS.9 is Brown's theorem on motivic multiple zeta values (B, 2011). Rests on the README's Summary and source list.

## Not verifiable

- BG, BK and Deligne (cited by locator without a readable text) and Tate-legal (waived) occur only in untouched text; none was read.
- The untouched targets, the seeded sample among them, were not audited again in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
