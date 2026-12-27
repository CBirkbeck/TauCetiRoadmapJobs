# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no mathematical finding remains in this incremental review of an unchanged folder, and the current title and description agree with its change from main. There are no small corrections; four earlier format notes on untouched text remain nonblocking. The earlier licence question remains for human reviewers.

## N01 — Untouched text: README §§8.4–8.5 cite the Conway-group layer under two names

In `TauCetiRoadmap/LevelOneAutomorphicFormsForClassicalGroups/README.md`, the needs at lines 2612 and 2660 say “Layer 8”, while the other citations say “P2-L”. One name throughout would read better; this is outside this pull request's changes.

## N02 — Untouched text: README §6.12's heading describes only five applications of its general criterion

The heading at line 2168 says “Böcherer's criterion in five cases”; the statement covers every permitted `n, g, ν`. If reworded in a separate change, keep the id and an anchor for the old heading.

## N03 — Untouched text: README §§4.13 and 4.17 have headings broader than their determined masses

At lines 1484 and 1563, the headings name masses through `SO₁₇` and `Sp₁₆`; the text explicitly leaves the larger masses undetermined. Headings distinguishing determined masses from conditional recovery would be clearer in a separate change.

## N04 — Untouched text: README §1.6 does not name its existing Tau Ceti implementations

After the first two items at lines 293–296, an *In Tau Ceti:* line could name `TauCeti.ModularForm.ClassicalWeightVector` and its `ofDoubledCoords`, `IsRegular` and `isRegular_iff_no_repeated_coordinates_except_central_zero` declarations in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`. Keep the mathematical statements; this is a separate change.

## Previous findings

The previous review at `26b4db1` had no findings or small corrections.

- N01 — not repaired: §§8.4–8.5 still use “Layer 8”, while the other citations use “P2-L”; untouched text, carried as N01.
- N02 — not repaired: §6.12 retains its five-case heading above the general criterion; untouched text, carried as N02.
- N03 — not repaired: §§4.13 and 4.17 retain their mass headings and explicit exclusions; untouched text, carried as N03.
- N04 — not repaired: §1.6 retains its statements without the implementation names; untouched text, carried as N04.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.8 pair root numbers, cited by the PR's supplier updates | Δ₁₁ × Δ₁₅; Δ₁₇ × 1 | First: ε(I₂₆ + I₄) = i²⁷i⁵ = 1, as claimed. Second: ε(I₁₇) = i¹⁸ = −1, as claimed. | Both agree | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

- Incremental change: 0 lines; base change: 10 insertions and 6 deletions in the README, with no headings, layers, targets, sources or Lean declarations added or removed.
- Sources reopened: CT20 §2.1, §2.2 and equation (2.3.3), including the tensor-product relation immediately following it; these support the computed witness. No seeded target changed.
- Supplier passages reopened: ModularityAndLanglandsExtensions §§3.4 and 3.17a, at this head; the analytic pole criterion and generic-transfer characterization agree with the two contract entries.
- Pinned declarations reopened: four in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`, lines 31, 65, 90 and 103, confirming N04.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Fresh dependency output: `depcheck: 156 roadmaps, 901 edges, 0 problem(s)`. Fresh section output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Fresh targeted build and `lake env lean` elaboration succeeded; only four `sorry` warnings, at lines 92, 135, 148 and 160. No signature changed, so the previous signature comparisons and one-tactic probes stand.
- PR text: “Keep the analytic pole criterion in §3.4 and state Arthur’s generic-transfer characterization in §3.17a” agrees with the head; the title describes a revision of citations. No supplier roadmap was added or dropped here, and the outside-path diff is empty after the authorized exclusions. `metadata.toml` retains `core = true`.
- Filed text: none found.

Overlap check: no incremental change or new ownership; the previous scope comparisons of SiegelModularForms, OrthogonalTamagawaAndLatticeMass and LocalLanglandsCorrespondenceForG2 stand. The current overlap data reports a clean merge with #6810 and no dropped cited id.

Source independence: changed passages only; 0 changed passages to compare, no new source material or reuse. CT20 remains the previously recorded largest source; the previous wording and arrangement checks stand because no layer was added, removed or reordered.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

Scope: mainstream mathematics — number theory (level-one automorphic forms). Headlines: Chenevier–Taïbi, Publ. Math. IHÉS 131 (2020), read in its HAL version, venue as the README gives it; Taïbi, Ann. Sci. ÉNS 50 (2017), verified on the Numdam copy; Chenevier–Lannes (arXiv; Springer, 2019). The change adds no section, target or source.

## Not verifiable

- The fingerprint report could not be made; classifications in the pull request's record were not checked.
- Arthur's Theorem 1.5.3 is not among the recorded texts; the unchanged supplier contracts were compared with their supplier sections, not with Arthur's book.
- Böcherer (1989), Theorem 5, behind untouched §6.12, has no recorded text; the previous limitation remains.

## Source issues

- none

## For the human reviewers

- **Licence.** Untouched §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the 1989 paper has no recorded text.
