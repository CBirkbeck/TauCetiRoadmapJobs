# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The one changed line ends the route of §8.16 with the sentence that the section follows no source. That repairs the one format note of the previous review. The sentence is true of the section, which cites no source key, and it uses the same wording as §§8.14 and 8.15. The description's row for this roadmap agrees with the head, and no file outside the pull request's own folders changes. There are no findings, small corrections or format notes, and nothing is left for the human reviewers.

## Previous findings

- N01 (Untouched text: §8.16 gives neither a source locator nor the sentence that it follows no source): repaired. The route paragraph of §8.16 (README, line 910) now ends "The section follows no source: its statements and this route are derived here." This is the first of the two repairs the note offered. "Its statements" covers both of the section's claims (the inclination lemma and transitivity), and "this route" is the paragraph that opens with "Route".

<details><summary>What was checked</summary>

All the automatic checks passed at this head, including the targeted build. Their one note, on the `import Mathlib` header, is not a remark. `Suggested.lean`, which the change does not touch, elaborates with 16 `sorry` warnings and no other warning or error. The supply-direction check reported 0 problems. The merge-base README and the head differ only in that sentence: no heading, layer, item or Lean declaration is removed, retitled or added. No target of the seeded sample falls in the changed passage, and the README flags no locator as unverified, so no source locator was read for this change. The title and description were read against the head; the row for this roadmap and the sentence "Nothing here changes what a target states" hold for this folder. Locators into the uncertified texts were not read, and the change alters none of them.

</details>

## Verified sound

The diff changes no statement. The rows below cover the statements of §8.16, the section whose route the changed line closes, and the description's claims about this folder.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.16 inclination lemma, linear saddle (first Check) | f(u,v) = (2u, v/2), φ(u,v) = (v,u), D = {(s, 1+as) : abs(s) ≤ 1} | graphs g_n over abs(u) ≤ r inside f^n(D), with g_n → 0 and Dg_n → 0 | u = 2^n s gives v = 2^(−n) + a4^(−n)u for 2^n ≥ r; sup ≤ 2^(−n) + abs(a)4^(−n)r → 0, g_n′ = a4^(−n) → 0 | holds |
| §8.16 inclination lemma, case E^u_p = 0 | f(x) = x/2 on ℝ, p = 0, z = 1 | D = {z}, one-point graphs, f^(kn)(z) → p | f^n(1) = 2^(−n) → 0; the graph over the ball of {0} is the point (2^(−n), 0) | holds |
| §8.16 transversality of D (hypothesis needed) | same saddle, D′ = {(0,v) : 1/2 ≤ v ≤ 1}, tangent to W^s(0) | without transversality, no graph over abs(u) ≤ r | f^n(D′) = {0} × [2^(−n−1), 2^(−n)]; its projection on the unstable axis is {0}, so there is no graph for r > 0 | hypothesis needed, as stated |
| §8.16 transitivity, transversality of the first intersection needed (second Check) | field (sin x, −y(y + cos x)/(1+y²)) | derivatives at O₁, O₂, O₃; does W^u(O₁) meet W^s(O₃)? | diag(1,−1) at (0,0); diag(−1,1) at (π,0); diag(−1,−1/2) at (π,1); y = 0 and x = π invariant; W^u(O₁) ⊂ {y = 0}, so W^u(O₁) ∩ W^s(O₃) = ∅ | holds; transversality cannot be dropped |
| §8.16 transitivity, positive instance (via the Check of §8.11) | cat map A = (2 1; 1 1): 0 and a period-2 orbit | related orbits, so transitivity is consistent | A² − I = (4 3; 3 1), det = −5: five fixed points of A², namely 0 and two 2-cycles; eigenlines meet transversally | holds |
| The changed sentence: "follows no source" | §8.16, README lines 904–917 | no source locator in the section | 0 source keys; cites 2 Mathlib names, 3 Tau Ceti names and Layers 7.1, 7.6, 8.2, 8.8, 8.11 | true |
| Route input `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn` | statement at the pin, `TauCeti/Dynamics/LambdaLemma/Nonlinear.lean` | hypotheses and conclusion as the route paraphrases them | `[CompleteSpace Eᵤ]`, axes, k < 1, ε and η slabs, m > 1, m + ε(1+S) ≤ ‖B⁻¹‖⁻¹, kS + ε ≤ mS, ρ₀ ∈ (0, r]; conclusion: eventual graphs, Lipschitz constants → 0, uniform → 0 | matches |
| Description: "§8.16 says that it follows no source, as §§8.10, 8.14 and 8.15 say of theirs" | README lines 817, 883, 895, 910 | four such sentences | §8.10 (of its persistence item), §8.14, §8.15 and now §8.16 each have one | holds |
| Description: "Nothing here changes what a target states" | diff from the merge base `cb36662` | statement paragraphs unchanged | 1 line changed, the route paragraph (line 910); statement paragraph (line 906), Checks and *Needs:* line unchanged | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.16 (changed route line) | no other roadmap; Mathlib `Relation.EqvGen`, `Equivalence.eqvGen_eq` | yes, `Mathlib/Logic/Relation.lean` | yes | the *Needs:* line names only Mathlib, Tau Ceti and this roadmap's own Layers 7.1, 7.6, 8.2, 8.8, 8.11 |
| 8.16 | Tau Ceti `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn`, `TauCeti.exists_contDiffAt_graph_of_isInvertible` | yes, `TauCeti/Dynamics/LambdaLemma/Nonlinear.lean`, `TauCeti/Analysis/Calculus/InverseFunctionTheorem.lean` | yes | the linear λ-lemma `TauCeti.exists_graph_tendstoUniformlyOn_iteratedFDeriv` of the first Check is in `TauCeti/Dynamics/LambdaLemma.lean` |

- Source locators checked against the text: 0. The changed line cites no source, no seeded target lies in it, and the README flags no locator as unverified.
- Library declarations opened at the pin: 5 (three Tau Ceti theorems and two Mathlib declarations in `Mathlib/Logic/Relation.lean`).
- Record: merge base and head compared. 0 headings, layers or items were removed or retitled and 0 Lean declarations changed. The diff stat outside the pull request's own folders is empty.
- Automatic checks: all passed. Elaboration gave 16 `sorry` warnings, nothing else. Dependency check: `depcheck: 42 roadmaps, 153 edges, 0 problem(s)`.
- Signatures: the 9 leads for dropped binders are definitions that do not use the dropped instance: `MeasurableSpace` on the pressure, expansivity and specification predicates, `FiniteDimensional` on `hadamardPerronGraph` and `flowUnstableSubspace`. They are untouched, and no stated meaning changes.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms and PoincareBendixson; none states the inclination lemma or the homoclinic relation, so nothing is shared with §8.16. HeegaardFloer M.0a states a λ-lemma for hyperbolic zeros of vector fields, a different object, and is untouched by both. The one other open pull request on this folder (marking core roadmaps) is computed to merge cleanly with this one.
- Downstream use: not re-run. This is a review of the change, and no headline statement changes.

Source independence: changed passages only; 1 changed passage (one sentence) compared, which cites no source and shares nothing. Largest share BowenRuelle1975, with 46 of 136 source-key mentions in the README body. The arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures on basic sets of Axiom A flows (Bowen–Ruelle 1975). Layer 5 is the uniqueness criterion of Climenhaga–Thompson (2016). The README's downstream consumers name Tsujii–Zhang (2023) and Buzzi–Crovisier–Sarig (2022). This rests on the README and on BowenRuelle1975 as read.

Scope: mainstream mathematics — the headline targets are stated in Bowen–Ruelle, Invent. Math. 29 (1975), Springer (venue read on the first page of the cached text), and, as the README gives them and unverified here, in Bowen, LNM 470 (Springer), and Climenhaga–Thompson, Adv. Math. 303 (2016).

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read. The change alters no locator into them.
- The content of the other open pull request on this folder was not read; only the computed fact that the two merge cleanly was used.

## Source issues

- none

## For the human reviewers

- none
