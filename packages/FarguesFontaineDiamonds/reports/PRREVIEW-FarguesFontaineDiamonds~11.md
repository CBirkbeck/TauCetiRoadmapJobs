# Review of FarguesFontaineDiamonds (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `ff00df2`, so this round reads the pull request's title and description against this head and re-resolves the supplier sections the folder cites, three commits having changed other folders. The description's entry for this roadmap ("F1 → 5, F2 → 7, F4 → 13, F5 → 6") and its general sentences hold for the folder, and every cited section still exists with its subject. Accepted with no finding, no small correction and one format note carried from the previous review; nothing is left for a human to decide.

## N01 — F4.8's Mathlib item names two of the four declarations its route uses

The route takes injectivity from `AntilipschitzWith.injective` and uniform continuity from `norm_mul_le`; only "Algebraic suppliers" (lines 1088–1089) names them. The *Needs:* line of F4.8 (line 689) could list them beside `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`.

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: line 689 still lists only `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| F5.4 tensor compatibility, citing AdicCoefficientsAndComparisons §L0.3 | `Λ=ℤ_ℓ`, `A=B=ℤ/ℓ`; then `A=Λ`, `B=ℚ_ℓ/ℤ_ℓ` | `ℤ/ℓ⊗ᴸℤ/ℓ` has `H⁰=ℤ/ℓ`, `H⁻¹=Tor₁=ℤ/ℓ`, already `ℓ`-complete: the tensor must be derived; completion of `ℚ_ℓ/ℤ_ℓ` is `ℤ_ℓ[1]`, so completion is needed | Agrees with §L0.3's derived completed tensor | None |
| Scope sentence citing VectorBundlesAndIsocrystals §4.2 for the classification | `𝒪(−1)`, `𝒪`, `𝒪(1)`, `𝒪(1/2)` over `C` | `H⁰(𝒪(−1))=0`, `H¹(𝒪(−1))=C/ℚ_p≠0`, `H⁰(𝒪)=ℚ_p`, `End 𝒪(1/2)` the quaternion division algebra; §4.2 is "Classification and Hom/Ext calculations" | Citation names the section that states it | None |
| Description: "F1 → 5, F2 → 7, F4 → 13, F5 → 6" | headings of the README at this head | F1.1–F1.5 (5), F2.1–F2.7 (7), F4.1–F4.13 (13), F5.1–F5.6 (6); F0 and F3 undivided (4363 and 5410 characters at the merge base, under 8,000) | Agrees | None |
| Description: "A section comes after the ones it needs" | all 31 *Needs:* lines of F1, F2, F4, F5 | every own id cited is of an earlier section, none forward; e.g. F4.11 needs F2.2, F2.7, F4.1, F4.9, F4.10; F4.13 needs F2.1, F4.2, F4.11, F4.12 | Agrees | None |
| The roadmap as a record | README at the merge base against this head | 6 layers, same ids and titles; 61 lines each way: 31 headings, 28 *Needs:* lines, 2 citation lines (lines 1006, 1155) | Nothing removed or renumbered | None |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| F1.2 | DiamondsAndVStacks §D6.1 | yes, on main: "`Spd ℤ_p` and `Spd(A, A⁺)` by marked untilts" | yes | re-resolved |
| F1.3 | DiamondsAndVStacks §D6.2 | yes: "Descent of marked untilts along a v-cover" | yes | re-resolved |
| F1.4 | DiamondsAndVStacks §§D6.5, D6.3 | yes: étale-site comparison; `Spd(A, A⁺)` spatial | yes | re-resolved |
| F2.3, F2.4, F3 chart restriction | DiamondsAndVStacks §D6.4 | yes: gluing and the diamond of an analytic adic space | yes | re-resolved |
| F2.4, F2.7 | DiamondsAndVStacks §D6.5 | yes | yes | re-resolved |
| F5.4 | AdicCoefficientsAndComparisons §L0.3 | yes, at this head: "Completed tensor product and completed colimits" | yes | id given by this pull request |
| Supplier contracts, item 6 | AdicCoefficientsAndComparisons §§L0.1–L0.3 | yes, at this head: adic étale category, reconstruction, completed tensor | yes | id given by this pull request |
| Scope and ownership | VectorBundlesAndIsocrystals §4.2 | yes, at this head | yes | id given by this pull request |

- Changed passages since `ff00df2`: none in the folder; 26 files of other folders (25 READMEs, one `Suggested.lean`) and the fingerprint record changed, none of them a section this README cites (AdicCoefficientsAndComparisons and DiamondsAndVStacks are unchanged since `ff00df2`).
- Automatic checks: every check passed at this head; the one note, a bare `import Mathlib`, is form only and raises no remark.
- Dependency check, run again: `depcheck: 162 roadmaps, 1079 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, run again: `sections: 0 finding(s) against b25317fa05fd`; no CYCLE, UNRESOLVED or HELD line. The check of citation signs: `signs: 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FarguesFontaineDiamonds/Suggested.lean` exits with no output; the file (37 lines) declares nothing, so there is no binder comparison and no one-tactic probe.
- Source locators: none added or changed; the ten seeded targets are the bold label "API", which carries no locator and lies in no changed passage.
- The pull request's text against this head: 91 READMEs and 15 `Suggested.lean` files changed against the merge base, as stated; the record has 48 `strengthened` section entries and 85 bulk entries summing to 2421 sections, 2469 in 86 roadmaps, as stated; this folder's bulk entry is `editorial`, 7 sections. Nothing outside roadmap folders changes but the record. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read RelativeFarguesFontaine, DiamondEtaleCohomology, AInfCohomology; nothing shared. The fixed-field diamond comparison and untilt Cartier divisors stay with FarguesFontaineDiamonds F1–F4, discrete coefficients with DiamondEtaleCohomology. One other open pull request changes this folder and merges cleanly with this head; this pull request drops no id of the folder.

Source independence: changed passages only. No line of the folder changed since `ff00df2`, so 0 passages were compared with 0 sources; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: F1–F4 state Fargues–Scholze (2021), Propositions II.1.17–II.1.18: the curve's diamond is `(S×Spd ℚ_p)/φ^ℤ` and untilts are closed Cartier divisors, which that paper uses for `Div¹` and `Bun_G`. F5 specializes Scholze (2017), Propositions 14.15 and 26.2. Rests on the README's statements and its sources FS and ECD.

Scope: mainstream mathematics — arithmetic geometry. The product formula and untilts as Cartier divisors are in Scholze–Weinstein, Berkeley Lectures on p-adic Geometry, Annals of Mathematics Studies 207, Princeton University Press 2020 (Propositions 11.2.1, 11.3.1; title page read), beside the Fargues–Scholze preprint; no cited author matches the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report on them could not be made for this head, which conflicts with the branch it merges into, so the kinds the pull request's record under `goals/fingerprint-changes/` gives this folder's sections were not compared.

## Source issues

- none

## For the human reviewers

- none
