# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The one changed line ends the route of §8.16 with the sentence that the section follows no source; the folder's text is the same as at the head the previous review read. The sentence is true of the section, which cites no source key, and matches the wording of §§8.14 and 8.15. The description's row for this roadmap agrees with the head, and nothing outside the pull request's own folders changes. There are no findings, small corrections or format notes, and nothing is left for the human reviewers.

## Previous findings

- The previous review had no finding, small correction or format note. The format note of the review before it (§8.16 gave neither a source locator nor the sentence that it follows no source) stays repaired: the route paragraph of §8.16 (README, line 910) ends "The section follows no source: its statements and this route are derived here."

<details><summary>What was checked</summary>

All the automatic checks passed at this head, including the targeted build; their one note, on the `import Mathlib` header, is not a remark. `Suggested.lean`, which the change does not touch, elaborates with 16 `sorry` warnings and nothing else. The supply-direction check reported 0 problems. The merge-base README and the head differ only in that one sentence: no heading, layer, item or Lean declaration is removed, retitled or added. No target of the seeded sample falls in the changed passage and the README flags no locator as unverified, so no source locator was read for this change. The title and description were read against the head. Locators into the uncertified texts were not read; the change alters none of them.

</details>

## Verified sound

The diff changes no statement. The rows cover the statements of §8.16, whose route the changed line closes, and the description's claims about this folder.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.16 inclination lemma, linear saddle (first Check) | f(u,v) = (2u, v/2), D = {(s, 1+as) : abs(s) ≤ 1} | graphs g_n over abs(u) ≤ r inside f^n(D), g_n and Dg_n → 0 | u = 2^n s gives v = 2^(−n) + a4^(−n)u once 2^n ≥ r; sup ≤ 2^(−n) + abs(a)4^(−n)r → 0; g_n′ = a4^(−n) → 0 | holds |
| §8.16 inclination lemma, E^u_p = 0 | f(x) = x/2 on ℝ, p = 0, z = 1 | D = {z}; f^(kn)(z) → p | f^n(1) = 2^(−n) → 0 | holds |
| §8.16 transversality of D needed | same saddle, D′ = {0} × [1/2, 1] | no graph over abs(u) ≤ r without it | f^n(D′) = {0} × [2^(−n−1), 2^(−n)], projection to the unstable axis is {0} | hypothesis needed, as stated |
| §8.16 transitivity, second Check | field (sin x, −y(y + cos x)/(1+y²)) | derivatives diag(1,−1), diag(−1,1), diag(−1,−1/2); W^u(O₁) misses W^s(O₃) | ∂_y at (0,0): −1; at (π,0): +1; at (π,1): −(2y−1)/(1+y²) = −1/2; ∂_x of second component y sin x/(1+y²) = 0; on x = π the field is (y−y²)/(1+y²) > 0 on (0,1) | holds |
| The changed sentence, "follows no source" | §8.16, README lines 904–917 | no source locator in the section | 0 source keys; 2 Mathlib names, 3 Tau Ceti names, Layers 7.1, 7.6, 8.2, 8.8, 8.11 | true |
| Route input `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn` | statement at the pin, `TauCeti/Dynamics/LambdaLemma/Nonlinear.lean` | hypotheses as the route paraphrases them | `[CompleteSpace Eᵤ]`; axes preserved on the box; k < 1; ε and η bounds; 1 < m; m + ε(1+S) ≤ ‖B⁻¹‖⁻¹; kS + ε ≤ mS; 0 < ρ₀ ≤ r; eventual graphs, Lipschitz constants → 0 | matches |
| Description: "as §§8.10, 8.14 and 8.15 say of theirs" | README lines 817, 883, 895, 910 | four such sentences | §8.10 (its persistence item), §8.14, §8.15 and §8.16 each carry one | holds |
| Description: "Nothing here changes what a target states" | diff from `cb36662` | statements unchanged | 1 line changed, the route paragraph; statement paragraph, Checks and *Needs:* line identical | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.16 (changed route line) | no other roadmap; Mathlib `Relation.EqvGen`, `Equivalence.eqvGen_eq` | yes, `Mathlib/Logic/Relation.lean` | yes | `Equivalence.eqvGen_eq : EqvGen r = r` for an equivalence r |
| 8.16 | Tau Ceti `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn`, `TauCeti.exists_contDiffAt_graph_of_isInvertible` | yes, `TauCeti/Dynamics/LambdaLemma/Nonlinear.lean`, `TauCeti/Analysis/Calculus/InverseFunctionTheorem.lean` | yes | the linear λ-lemma of the first Check, `TauCeti.exists_graph_tendstoUniformlyOn_iteratedFDeriv`, is in `TauCeti/Dynamics/LambdaLemma.lean` |

- Source locators checked against the text: 0 (the changed line cites no source; no seeded target lies in it; no locator is flagged unverified).
- Library declarations opened at the pin: 5 (three Tau Ceti theorems, two Mathlib declarations).
- Record: merge base and head compared; 0 headings, layers or items removed or retitled, 0 Lean declarations changed; the diff stat outside the pull request's own folders is empty.
- Automatic checks: all passed. Elaboration: 16 `sorry` warnings, nothing else. Dependency check: `depcheck: 41 roadmaps, 144 edges, 0 problem(s)`.
- Signatures: `Suggested.lean` is unchanged since the merge base, so the elaborated types were not compared again with the README.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson; nothing shared with §8.16 (the homoclinic set of PeriodicPointsOfHyperbolicToralAutomorphisms §0.5 is the group of points asymptotic to 0 under a toral automorphism, a different object; neither of the others states an inclination lemma or the homoclinic relation). The one other open pull request on this folder is computed to merge cleanly with this one.
- Downstream use: not re-run; a review of the change, and no headline statement changes.

Source independence: changed passages only; 1 changed passage (one sentence) compared, citing no source, nothing shared; largest share BowenRuelle1975, 40 lines of the README naming it; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures on basic sets of Axiom A flows (Bowen–Ruelle 1975); Layer 5 is the uniqueness criterion of Climenhaga–Thompson (2016); the README's downstream consumers name Tsujii–Zhang (2023). Rests on the README and on BowenRuelle1975 as read.

Scope: mainstream mathematics — headline targets are stated in Bowen–Ruelle, Invent. Math. 29 (1975), Springer (venue read on the first page of the cached text), and, as the README gives them and unverified here, Bowen, LNM 470 (Springer), and Climenhaga–Thompson, Adv. Math. 303 (2016).

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them.
- The content of the other open pull request on this folder was not read; only the computed fact that the two merge cleanly was used.

## Source issues

- none

## For the human reviewers

- none
