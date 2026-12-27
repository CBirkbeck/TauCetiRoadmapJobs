# Review of ProfiniteCohomologyPartII (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `3bb30fc`: one new bullet in `## Downstream consumers`, naming ResolutionInPositiveCharacteristicPartVI §1.1 as the user of §1.7. The bullet is true against that section at this head and repairs the one small correction of the previous review; the pull request's title and description agree with the folder's change. Accepted with no finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

- The previous review had no finding. Its small correction C01 (the consumers list did not name the roadmap §1.7 serves) is repaired: "ResolutionInPositiveCharacteristicPartVI §1.1 (frames with entries in a subring through a distance) consumes 1.7, with the unit ball of an ultrametric normed ring with `‖1‖ ≤ 1` among the subrings it uses." The repair introduces no new problem.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| New consumer bullet: PartVI §1.1 consumes 1.7 | PartVI §1.1 at this head | its title is "Frames with entries in a subring through a distance"; its *Needs:* line cites ProfiniteCohomologyPartII §1.7 | bullet's title and section id | agree | none |
| Bullet: the unit ball of an ultrametric normed ring with `‖1‖ ≤ 1` is a subring (so an `S` of 1.7) | `‖a‖, ‖b‖ ≤ 1` | `‖a+b‖ ≤ max = 1`, `‖ab‖ ≤ ‖a‖‖b‖ ≤ 1`, `‖−a‖ = ‖a‖`, `‖1‖ ≤ 1` | closed under `+`, `·`, `−`, contains `1` | subring; `S·S ⊆ S` holds | none |
| Same, negative controls | `ℝ` with `|·|` (not ultrametric); `2|·|_p` on `ℚ_p` (`‖1‖ = 2`) | `1 + 1 = 2`, `|2| = 2 > 1`; `‖1‖ = 2 > 1` | ball not closed under `+`; ball lacks `1` | both hypotheses of the bullet are the ones needed for "subring" | none |
| §1.7 as cited by the bullet (statement untouched) | `S = 2ℤ`, `d = 2`, `g = h = e₀₁(2)e₁₂(2)` | `(gh)₀₂ = 4 + 4 + 2·2 = 12` | `12 − 8 = 4 ∈ 2ℤ` | true | none |

The rows for the untouched statements stand as in the previous review, of `3bb30fc`.

- Filed text: none found.
- Change since `3bb30fc`: 3 insertions in `README.md` (one list item at the end of `## Downstream consumers`), no deletion, no statement, section, target or source added; `Suggested.lean` unchanged. Against the merge base `8afd7be`: 30 insertions, no deletion, one heading added (§1.7), no layer removed or retitled. Nothing changes outside the folders the pull request names as its own.
- Cross-roadmap citations resolved (1): ResolutionInPositiveCharacteristicPartVI §1.1 exists at this head under the title the bullet gives, cites ProfiniteCohomologyPartII §1.7 on its *Needs:* line, and names the unit ball of an ultrametric normed ring with `‖1‖ ≤ 1` as such a subring. The changed passage is a consumers entry, not a *Needs:* clause, so no supplier-citation table is owed; a consumers entry creates no supplier edge.
- Automatic checks, rerun at this head: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`; `sections: 0 finding(s) against 8afd7be9a1db`; `lake env lean` on `Suggested.lean` exits 0 with 8 `sorry` warnings and no other message. The worker's own run reports every check passed.
- Fingerprints: no unit of the folder changes fingerprint.
- Seeded sample: 1.7 is the only sampled target the changed text cites; it cites no source, and its statement is unchanged since the head the previous review read. No other sampled target lies in or depends on the changed passage.
- Pull request text: the title names the roadmap the pull request adds; the description lists this folder among the supplier additions ("a new section at the end of a layer in each"), says "ProfiniteCohomologyPartII also gains one entry in its downstream consumers, naming 1.1 of this roadmap as the user of its new §1.7" and "Nothing else in those folders changes". All three hold at this head for this folder.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups (on main); nothing shared. The other open pull request that changes this roadmap merges cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 1 passage (the consumers bullet) compared with 1 source, HW §2, none shared; the bullet cites no source. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019; Duke 2023) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion. The added §1.7 extends to multiplicatively closed `S` the filtration HW §2 (p. 4) describes for `S = 0`. Rests on the README's Summary and References and on HW §2.

Scope: mainstream mathematics — headline targets carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), 177–190. The change adds a supporting Layer 1 lemma extending HW §2's superdiagonal filtration; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Dwyer, Theorem 2.4, is cited by its locator alone (settled as uncertified); the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
