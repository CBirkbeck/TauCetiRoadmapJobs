# Review of ArithmeticGaloisDuality (pull request #7247 at 1bef910)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `cf4f0f8`, and the PR title and description accurately describe its additions and supplier changes. No blocking findings or small corrections; one previous format note remains. The earlier limitation on checking Neukirch–Schmidt–Wingberg remains for human reviewers.

## N01 — The tower comparison names still omit their namespace.

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4738–4739, 4761, 7805–7806 and 8048, prefix `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` with `TauCeti.CompactCoefficients`. Their declarations at the pin are in `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`, lines 144, 209 and 233.

## Previous findings

The previous report had no open blocking findings. Its two recorded repairs remain unchanged:

- R01 — repaired: §R02.4.4a, lines 3655–3658, still assumes `𝓜 ⊆ 𝓛_S` throughout; the ramified-at-7 counterexample remains a Check.
- R02 — repaired: §R02.3.1a, lines 1662–1669, still restricts unconditional decomposition-group continuity to finite `T` and includes the splitting condition at `∗` in the definition.
- N01 — not repaired: the three tower comparison names still lack `TauCeti.CompactCoefficients`; retained as N01 above, form only.

<details><summary>What was checked</summary>

Incremental re-review of 0 changed lines since `cf4f0f8`. The title and description distinguish the new StableSetsOfPrimes roadmap from additions to this existing roadmap, name all three added sections and the new ProfiniteCohomology Layer 14 supplier, and accurately describe the two repaired hypotheses and the localization-defect specialization. No layer or Lean declaration is removed. The page-locator fingerprint classification is editorial. No files beyond the three declared roadmap folders and the PR's fingerprint record are changed.

The worker's supplied checks passed. The independent gate rerun reported only four edits as exceeding the permitted review scope, all in the two explicitly included sibling roadmap folders; these are set aside below. The dependency and section checks passed. The targeted build succeeded; direct Lean elaboration produced exactly 12 `sorry` warnings and no errors. The build also emitted a Mathlib module-header advisory, which does not warrant a remark under the review rules.

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| §R02.4.5c, localization defect, cited in the PR description | `T = ∅`, arbitrary admissible `K, S, A` | Empty local product is `0`; localization cokernel and its dual are `0` | `S ∖ T = S`; both Sha groups coincide, so their quotient is `0` | Exact sequence is `0 → Ш → Ш → 0 → 0` | None |

The rows for untouched statements stand as in the previous review, of `cf4f0f8`.

- Changes checked: 0 folder lines since `cf4f0f8`; against the merge base, 3 section headings added, 0 removed, all 8 layer ids and titles retained, and 0 Lean declarations changed.
- PR text: all 3 ArithmeticGaloisDuality addition bullets, its supplier entry and the all-place specialization checked against the head; no correction needed.
- Source locators: 0 newly checked; no added or changed target intersects the seeded sample, so its earlier review stands.
- Library declarations opened: 3 tower adapters in `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`, lines 144, 209 and 233; enclosing namespaces at lines 68, 70 and 88.
- Cross-roadmap references: ProfiniteCohomology §14.1 remains unchanged; StableSetsOfPrimes §§3.2, 4.1, 4.2 and 4.3 still cite the three additions as the description states.
- Fingerprints: the sole existing unit classified in this folder, D7.6a, changes only `p. 56` to `pp. 56–57`; `editorial` agrees with the actual change and the recorded classification.
- Dependency output: `depcheck: 55 roadmaps, 197 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 504d03eb8278 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: targeted build and direct elaboration passed; direct elaboration gave 12 `sorry` warnings only; signatures and library pins are unchanged, so signature and one-tactic probes were not repeated.

Overlap check: the previous audit of SelmerIwasawaCohomology, ArithmeticGaloisRepresentations and NoncommutativeAndEquivariantIwasawa is retained; their main overviews were reread. Arithmetic duality remains owned here, Selmer constructions by SelmerIwasawaCohomology, decomposition/inertia groups by ArithmeticGaloisRepresentations, and noncommutative Iwasawa constructions by NoncommutativeAndEquivariantIwasawa. No ownership changes occur in this folder.

Source independence: changed passages only; 0 changed passages and 0 source comparisons. No section or layer is added, removed or reordered since `cf4f0f8`, so the arrangement comparison was not repeated. The previous source-access limitation remains.

Research link: the three sections are the tools of Neukirch–Schmidt–Wingberg (2008), Chapters IX–X, behind Riemann's existence theorem and `cd_p G_S = 2`, which Ivanov (2016) extends to stable sets of primes; rests on the README's sections and on StableSetsOfPrimes §§3.2, 4.1–4.3 in this pull request.

Scope: mainstream mathematics — the three added sections state results of Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, Springer Grundlehren 323, 2nd ed. 2008 (publisher and series read on the book's page kept by one of its authors); none is the pull request author's own, and no manuscript of the author is cited.

## Not verifiable

- Neukirch–Schmidt–Wingberg, Defs. 10.1.8, 10.1.9 and 10.4.1, Thm. 10.4.2, Cors. 10.4.4 and 10.4.8, Lemmas 10.4.6 and 9.2.2: the previous review found the publisher's copy paywalled and no legal copy; this unchanged limitation was not reopened.
- Ownership and conflicts against the open heads #3027, #7290, #3403 and #6712 were not rechecked: their checkouts are absent from the supplied open-head list; the unchanged-folder audit is retained.

Automatic checks set aside as false positives: the restriction on edits beyond the declared PR scope incorrectly flags the ProfiniteCohomology README and the StableSetsOfPrimes README, Lean signatures and metadata; both roadmaps are explicitly included in this PR and have separate reviews.

## Source issues

- none

## For the human reviewers

- Not tested: every locator the pull request adds to this folder is to Neukirch–Schmidt–Wingberg, whose text could not be read; wording and locators of §§R02.3.1a, R02.4.4a and R02.4.5c (`README.md` lines 1647–1690, 3649–3691, 3965–3989) were not compared with the book.
