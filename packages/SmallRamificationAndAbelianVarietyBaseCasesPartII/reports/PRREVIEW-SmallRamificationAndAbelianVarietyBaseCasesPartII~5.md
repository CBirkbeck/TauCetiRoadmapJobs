# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #4880 at 8ee6911)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a7c9b7b`. The change replaces the declared Witt proper smooth comparison contract by a direct citation of PadicHodgeTheory §8.1, which this pull request extends to complete discretely valued fields with perfect residue field. §8.1 at this head states every clause the contract asked for: rational crystalline comparison for a proper smooth `W(k)`-scheme with `K=W(k)[1/p]`, `k=F̄_p` included, through the p-adic completion, compatible with the de Rham and Hodge–Tate comparisons. The needs line of §0.2, the Layer 0 dependency paragraph and the supplier contract now agree with it, with no cycle and no upward edge. Accepted with no findings, no small corrections and no format notes; one bookkeeping fact is left for the human reviewers.

## Verified sound

Previous findings: the previous review (of this folder in another pull request) raised no finding. Its two small corrections concern that pull request's text, which is not on this branch.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Supplier contract (line 622) ↔ PadicHodgeTheory §8.1 at this head | clause by clause: base field, model, comparison, completion, de Rham/Hodge–Tate | §8.1: `K` complete discretely valued, perfect `k`; `D_cris(Vⁱ)=Hⁱ_cris(𝔛_k/W(k))[1/p]`; third paragraph: algebraic model via completion, "every proper smooth `W(k)`-scheme … including `k=F̄_p`" | every clause of the former contract is stated |
| §0.2, crystallinity of the dual of `Hₘ` at 7 through §8.1 | `ℙ¹` over `W(F̄₇)`, `m=2` | `H²=ℚ₇(−1)`, `D_cris` rank 1 with `φ=7σ`, Hodge–Tate weight −1; dual weight +1, inside `[0,2]`; agrees with §8.1's own Check (`φ=p`, jump 1) | holds |
| §0.2, same | `y²=x³−x` at 7, `m=1` | discriminant 64 is a 7-adic unit, model over `W(F̄₇)`; 7≡3 mod 4, supersingular, slopes (1/2,1/2); `H¹` weights 0,−1, dual weights 0,1, inside `[0,1]` | holds |
| §0.2, degenerate | empty scheme; `Spec ℚ` | all `Hₘ=0`; `H⁰=ℚ₇`, weight 0, `φ=σ` | holds |
| §0.2 route: descent from `Frac W(F̄₇)` to `ℚ₇` | PadicHodgeTheory §3.5 at this head | §3.5: completed maximal unramified base change commutes with periods and detects admissibility; no scheme model descended | route input present |
| Changed needs line (83) and dependency paragraph (91) | every cited PadicHodgeTheory id at this head | §§0.1, 0.4, 3.2–3.5, 8.1 all present; this pull request removes or renames no heading of PadicHodgeTheory or PadicPeriodRings; in FiniteFlatGroups only R07.3.0's title changes (id kept, not cited here) | citations resolve |
| Untouched text that cites §8.1 (route of §0.2 line 73; Layer 3 dependencies line 507; scope line 586) | read against the new §8.1 | "comparison over Frac(W(F̄₇))" is now what §8.1 states directly; scope still assigns proper smooth comparison to PadicHodgeTheory §§0, 3, 8.1 | consistent |
| Seeded target 0.2, locator "Fontaine93, §2.1 and comparison footnote, printed pp. 4–5" | source read at the locator | §2.1 (Fontaine93 lines 141–151): the dual of `Hᵐ` for `m∈{1,2,3}` meets the Proposition's hypotheses; Weil conjectures give 0, or copies of `ℚ₇(−1)` for `m=2`; footnote line 154 is the comparison; page marker 6 is printed p. 5 | supports the statement |
| `lowDegreeHodgeVanishing` (headline, unchanged) | `ℙ¹` at (1,1); `ℙ²` at (2,2) | `h¹¹=1`, excluded by `i≠j`; `2+2=4>3`, excluded | unchanged, sound |
| `geometricK3_hasBadWittPrime` (headline, unchanged) | (i,j)=(2,0) | `2≠0`, `2+0≤3`: vanishing gives `h²⁰=0`; a K3 surface has `h²⁰=1` | contradiction as stated |

- Downstream use (changed citation only): crystallinity of `Vₘ` at 7 in §0.2, 4 clauses: model over `W(F̄₇)` → §0.1; crystalline comparison over `Frac W(F̄₇)` → PadicHodgeTheory §8.1; descent to `ℚ₇` → PadicHodgeTheory §3.5; weights in `[0,m]` with `HT(χ₇)=+1` → PadicHodgeTheory §8.1 (Hodge–Tate decomposition) and §3.3.
- Source locators checked against the text: 1 (Fontaine93 §2.1, printed pp. 4–5), the only seeded target in changed or affected text.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §§0.1, 0.4, 3.2, 3.3, 3.4, 3.5, 8.1 (7 ids). The slug `gap:witt-proper-smooth-comparison` occurs nowhere in the repository at this head (3 occurrences removed, all in this folder).
- Record kept: 0 headings, 0 layers and 0 Lean declarations removed, retitled or restated; `Suggested.lean` is unchanged, so the one-tactic probe was not repeated.
- Pull request text: "Four consumer gap markers are replaced by direct citations" matches the head: four slugs disappear (the Breuil ring, the completed semistable ring, the perfect-residue Barsotti–Tate realization, and this folder's Witt comparison). Nothing in the description contradicts this folder's change.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (lines 62, 76), nothing else.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeTheory; the one object shared with the change, the proper smooth crystalline comparison over Witt rings, is owned by PadicHodgeTheory §8.1 and cited here. The other open pull request that changes this folder merges cleanly with this one and touches different lines.
- Source independence: changed passages only. 3 changed passages compared with 1 source (Fontaine93 §2.1 and its footnote), none shared; largest share Fontaine93, 32 of 37 source mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of `hⁱʲ` for `i≠j`, `i+j≤3` on smooth proper schemes with good reduction everywhere (Fontaine93, Theorem 1); Layer 4 is the K3 consequence Schröer 2023 uses (Proposition 5.5) to exclude Enriques surfaces over ℤ. Rests on the README and Fontaine93, read.

## Not verifiable

- The locators inside PadicHodgeTheory §8.1 (Bhatt–Morrow–Scholze, Thm. 1.1(i), Prop. 13.21, Thm. 14.6(i)) were not opened here: they belong to that folder's own review. This review checked only that §8.1 states what this roadmap cites it for.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The board's design plan for this roadmap still lists `gap:witt-proper-smooth-comparison`. At this head the README no longer declares it and cites PadicHodgeTheory §8.1 instead.
- **Acceptance depends on the sibling folder.** The citation is supported only by §8.1 as this pull request rewrites it; on `main` §8.1 is stated for finite `K/ℚ_p`. PadicHodgeTheory has its own review in this pull request.
