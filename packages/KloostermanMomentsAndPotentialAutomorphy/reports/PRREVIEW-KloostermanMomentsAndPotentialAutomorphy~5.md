# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a7c9b7b`. The change repoints four citations of the de Rham semistabilization theorem from "NoncommutativeAndEquivariantIwasawa §F.6 (stage 3)" to "§F.6.3"; I checked that §F.6.3 exists at this head with that theorem at a generality containing the one consumed, that the other sections of the pull request's folders this roadmap cites keep their ids and the statements used, and the slope argument of §11.2 that the citation serves, with its FSY locators. No finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Contract "NoncommutativeAndEquivariantIwasawa §F.6.3: de Rham iff potentially semistable, `K/ℚ_p` finite, every `p`, arbitrary weights" | supplier §F.6.3 at this head; `ℚ₂(1)`; a ramified finite-order character; `χ_cyc^s`, `s ∈ ℤ_p∖ℤ` | supplier: every complete discretely valued mixed-characteristic `K` with perfect residue field, `p = 2` included; instances: true/true, true/true (not semistable over `K`), false/false (Sen weight `s`) | holds; consumed case is contained in the supplier's |
| §11.2 slope theorem, sentence "de Rham at `2` (§9.1), hence potentially semistable (§F.6.3)" | `k = 5`, `p = 2`, `M₅(2;T) = 1 − 4T + 64T²` | `v₂(4) = 2`, `v₂(64) = 6`: Newton slopes `2, 4`; Hodge slopes `2, …, k − 1 = 2, 4`; Newton on Hodge | holds |
| §11.2 Corollary, `p^{n(n−1)}` divides `c_n` (its *Needs* line is changed) | `k = 5`, `p = 2`, slopes `0, 2, 4` after restoring `1 − T` | polygon through `(1,0), (2,2), (3,6)`; `n(n−1) = 0, 2, 6`; `Z₅ = (1−T)(1−4T+64T²)`: `v₂(c₁) = v₂(5) = 0`, `v₂(c₂) = v₂(68) = 2`, `v₂(c₃) = 6` | holds |
| §11.2 first theorem, locator FSY Lemma 5.40, p. 58 | source text | filtration with pure graded Weil–Deligne representation gives purity and equal `L`- and `ε`-factors, `ℓ ≠ p`; README states the same hypotheses | holds |
| §11.2 slope theorem and Corollary, locators FSY Remark 5.41, p. 59; Corollary 5.27 and Remark 5.28, pp. 51–52 | source text | Remark 5.41: `M_k(p;T)` divides for all `p` if `k` odd, `p ≠ 2` if `k` even; recovers 5.27 including `p = 2`, `k` odd. Corollary 5.27: odd `p` | holds |
| Scope line "§F.6.3 (potential semistability of de Rham representations)" and "PadicHodgeTheory §5.3 consumes the same theorem" | PadicHodgeTheory §5.3 at this head | §5.3 imports the de Rham composite of §F.6.4 and names the supplier's theorem with "(§F.6.3)" | holds |

- Previous review (it read another pull request's head of this folder): no finding. Its one small correction concerned the words "boundary decomposition theorem of Wan93"; they do not occur in this head's README, so nothing carries over.
- Merge base against head: 12 layers at both; no heading, layer, item or Lean declaration removed, added or renamed; the four changed lines differ only in the section id of one supplier citation (and drop the words "stage 3").
- Source locators checked against the text: 4, all in §11.2 (the one target of the seeded sample that falls in changed text): FSY Lemma 5.40 (FSY line 2629, printed p. 58), Remark 5.41 (line 2660, p. 59), Corollary 5.27 (line 2294, p. 51), Remark 5.28 (line 2312, pp. 51–52).
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §F.6.3 (heading "Embedded differential lattice and semistabilization", with the theorem); PadicHodgeTheory §3.2 and §5.3 (headings present; the pull request's edits there change citations and add the finite-residue qualifier for the Weil parameter, exactness and restriction of `D_pst` are kept); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3 (untouched by the pull request); PadicDifferentialEquationsAndRigidCohomology §§RD.6.52a, RD.6.53, RD.6.94–RD.6.98, RD.7.20–RD.7.22 (headings present; the pull request's hunks there fall outside these sections).
- Library declarations: none in the diff; `Suggested.lean` is unchanged since the merge base, so the one-tactic probe and the binder comparison were not repeated. The cited theorem name is not declared in the pinned Tau Ceti; it is a supplier's proposed name.
- Elaboration: `lake env lean` on `Suggested.lean`: five "declaration uses `sorry`" warnings, nothing else. Automatic checks: all passed; the only note is the bare `import Mathlib`.
- Dependency check: `depcheck: 36 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The supplier is on `main` and earlier in the merge order.
- The pull request's text: nothing in the title or description is contradicted by this folder at this head; the folder gains or loses no section, headline or supplier. Changes outside the pull request's own folders: none. Two other open pull requests change this roadmap; one merges cleanly with this head, the other conflicts only in files of other folders.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change (the semistabilization theorem is owned by NoncommutativeAndEquivariantIwasawa §F.6.3 and only cited here).

Source independence: changed passages only; 4 passages compared with 1 source (the changed sentences of §11.2, its *Needs* line, the scope line and the contract, against FSY Remark 5.41 and Corollary 5.27), none shared: the changed text is a section id; largest share FSY, unchanged; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap proves Fresán–Sabbah–Yu's (2018) theorems on the motives and `L`-functions of symmetric power moments of Kloosterman sums, with functional equations through Patrikis–Taylor potential automorphy; Yun (2013) is a further source. The changed citation is Berger's theorem that de Rham representations are potentially semistable, used for FSY Remark 5.41. README summary and FSY.

## Not verifiable

- Berger's paper behind NoncommutativeAndEquivariantIwasawa §F.6.3 (Theorem 5.10 to Corollary 5.22) is that roadmap's source, not in this roadmap's manifest; it was not opened here. The supplier's statement was read, not its source.

## Source issues

- none

## For the human reviewers

- none
