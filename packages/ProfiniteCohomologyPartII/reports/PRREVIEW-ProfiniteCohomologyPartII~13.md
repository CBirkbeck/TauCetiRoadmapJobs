# Review of ProfiniteCohomologyPartII (pull request #5319 at 6addf30)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `35182ab` (0 lines), so this round read the pull request's title and description against this head. Accepted, with no finding: every sentence of the description about this folder agrees with the head (the two closed declarations, the added supplier SchemeAndStackFoundations §§2.11 and 2.15, DGAInfinity §8.5 with its sign and its `n ≥ 2`, the generated `STATUS.md` left as found). No small correction, no format note, and nothing left for a human to decide.

## Previous findings

- The previous report (of `35182ab`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| Description: §8.5's value is the negative of this roadmap's (0.4) | `n = 2`, cocycles `a₁, a₂` of degree one | DGAInfinity §8.5: corner `Σ_{0<m<2} δ_{0m}δ_{m2} = a₁a₂` | README 0.3 (witness and Check for `n = 2`): the product is `−α₀ ∪ α₁` | opposite signs, as the description and 0.4 say | none |
| Description: the use in 0.4 needs only the invariance | `n = 2`, `a′_i = a_i + du_i` | `a′₁a′₂ − a₁a₂ = du₁·a₂ + a₁·du₂ + du₁·du₂` | `d(u₁a₂ − a₁u₂ + u₁du₂)`, using `d(a₁u₂) = −a₁du₂` | a coboundary under either sign; holds | none |
| Description: §8.5 assumes `n ≥ 2`; the case `n = 1` is an empty sum | `n = 1` | §8.5: stated for `n ≥ 2` only | README 0.4: "for `n = 1` every value is the empty sum `0`"; the Check of 0.3 agrees | consistent | none |
| Description: the characteristic-`p` vanishing is cited from SchemeAndStackFoundations §§2.11, 2.15 | `K = 𝔽_p((t))` | §2.11 at `X = Spec K`: `H^q(X_ét, ℤ/p) = 0`, `q ≥ 2` | §2.15: `H²((Spec K)_ét, ℤ/p) ≅ H²_cont(G_K, ℤ/p)` | `H²(K, ℤ/p) = 0`; 7.4 cites both | none |
| Description's counts, as far as this folder enters them | the pull request's diff against `main` | title: 15 = 6 citations + 3 stated by the consumer + 6 of QWittVectors; "5 consumer roadmaps", "Ten README files" | diff: 10 README files in 10 folders; this folder closes 2 declarations (one new unit, one pair of sections of `main`) | agree | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `35182ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | DGAInfinity §8.5 | yes, in this pull request's DGAInfinity (a supplier addition, the last unit of Layer 8) | yes: `V(a) = V(a + du)` for `n ≥ 2`, any DG algebra over a commutative ring, integer coefficients only | DGAInfinity's consumer list names §0.4 of this roadmap |
| 7.4 | SchemeAndStackFoundations §2.11 | yes, on `main` | yes: `H^q(X_ét, ℤ/p) = 0` for `q ≥ 2`, `X` affine of characteristic `p` | README of that roadmap identical to `main` at this head |
| 7.4 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: étale cohomology of `Spec K` against continuous Galois cohomology | its own needs are ProfiniteCohomology Layers 9–10: no cycle with this roadmap |

- Change in the folder since `35182ab`: none (0 lines). Against `main`: `README.md` only, 36 insertions and 22 deletions, one heading added (`### From TauCetiRoadmap.SchemeAndStackFoundations`), no layer removed or retitled, no Lean declaration changed; `STATUS.md`, `Suggested.lean` and the other files are those of `main`.
- Pull request text read against this head, sentence by sentence for this folder: the title; "Citations in 5 consumer roadmaps" with this roadmap's citation of SchemeAndStackFoundations §§2.11 and 2.15 for the declaration made against ProfiniteCohomology (the added supplier is stated); the DGAInfinity §8.5 row of the table of new units; "Ten README files"; the note on the sign and on `n ≥ 2`; "Left as found" (`STATUS.md` names the DGAInfinity declaration once, in its line on 0.1–0.2, and is unchanged from `main`); "Every cited roadmap is on `main`". All agree. No section or declaration of this folder is removed or renumbered, and the text claims none. The description is cut in its shared-folders list before this folder's line; that line is outside this check.
- Gap wording in the folder's `README.md` and `Suggested.lean`: none (`gap:`, "must provide", "to be provided" searched).
- Source locators checked: none new; no passage changed, so no target of the seeded sample falls in changed text.
- Cross-roadmap citations resolved: 3 (table above), at `main` and at this head; DGAInfinity §8.5 and SchemeAndStackFoundations §§2.11 and 2.15 opened and read at this head.
- Elaboration: `lake env lean` on `Suggested.lean` exits with 8 `sorry` warnings and nothing else; the file is unchanged, and its 17 elaborated signatures show no lost binder.
- Automatic checks: the worker's all pass on this head. Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes 14 files, all in its ten roadmap folders.
- Overlaps: one other open pull request changes this folder, and the two heads merge cleanly; no cited id is dropped or defined only by an open revision.

Overlap check: read ProfiniteCohomology (main), ArithmeticGaloisDuality (main), InverseGaloisAndArithmeticFundamentalGroups (main); none of them defines Massey products, unitriangular quotients or Bogomolov multipliers; the Harpaz–Wittenberg material they hold (ArithmeticGaloisDuality §R02.1.4, InverseGaloisAndArithmeticFundamentalGroups §§IG.4.1–IG.4.2) is theirs and cited here by section. The characteristic-`p` vanishing is owned by SchemeAndStackFoundations §§2.11 and 2.15, the gauge invariance by DGAInfinity §8.5.

Source independence: changed passages only; none changed since `35182ab`, so 0 passages compared; largest share HW, 38 of 42 parenthesised locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion, Layer 4 rests on Michailov (2013) and Moravec (2012). Rests on the README's Summary and References and on HW §7.

## Not verifiable

- Dwyer, Theorem 2.4: settled as cited by its locator alone; nothing changed bears on it.
- Koch, *Galois theory of p-extensions*, Theorem 9.1: not read; the README cites it only through HW's own citation.

Automatic checks set aside as false positives: a rerun of the checks without the list of the pull request's own folders reports the changes to its nine other roadmap folders as changes outside this folder; they are the pull request's own, each with a review of its own.

## Source issues

- **Misprint** in HW at proof of Proposition 5.3, p. 19: the source says that in the easy case every homomorphism to `U/Z` lifts to `Z`; it should be lifts to `U`; affects nothing.

## For the human reviewers

- none
