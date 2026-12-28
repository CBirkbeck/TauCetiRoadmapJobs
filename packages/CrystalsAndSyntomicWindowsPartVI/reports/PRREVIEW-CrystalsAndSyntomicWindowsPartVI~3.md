# Review of CrystalsAndSyntomicWindowsPartVI (pull request #9837 at bf1adea)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is an incremental re-review of the 125 lines changed since `9fd16aa`, together with the pull request's title and description. The four small corrections of the previous review are repaired: the Summary's account of the end-goal route, the third map of the local resolution, the supplier section ids, and the description's sentence on prerequisites. The title and description agree with this head. Two format notes remain, neither blocking, and one licence question is left for the human reviewers.

## N01 — The *Needs:* lines still name supplier sections by layer and title, or by roadmap alone

The *Needs:* lines of 1.1, 2.2, 2.4, 3.5 and 3.7 keep "SchemeAndStackFoundations Layer 2 (its section on …)" and "ReductiveGroupsPartII Layer RG2.3 (the section on Lang's theorem …)", and those of 1.1, 2.2, 2.3, 2.4, 3.6 and 3.7 still refer to "the sections of … that the Dependencies of this layer list for this section". The Conventions now say so and the Dependencies paragraphs give every id, so nothing is unowned. Once the suppliers are on main the ids could stand on the *Needs:* lines themselves.

## N02 — SchemeAndStackFoundations §§2.27 and 2.28 are the ids of RankGapsOnThickCrosses' additions only if it merges before two other open additions

The ids are right at the head of the pull request that adds RankGapsOnThickCrosses (§2.27 *Étale direct images along integral morphisms*, §2.28 *Godement cochains on the small étale site*). The open heads that add DivisorClassesOnSurfacesOverFiniteFieldsPartIII and TwistedBundlesAndHermitianPencilsPartV each put other sections under §2.27 (and §2.28) of the same layer. The merge order lists RankGapsOnThickCrosses first, so the later two renumber and the citations here hold. The Conventions name the two sections by title and adder as well (lines 97–101), which keeps them findable either way; nothing to change now.

## Previous findings

- none: the previous report had no findings (R). Its other remarks at this head:
- C01 — repaired: "The formal route to it passes through the statement that the formula follows once one primary part of `Ш` is finite, which DivisorClassesOnSurfacesOverFiniteFields also derives from the theorem of Kato and Trihan" (lines 5–8; the description follows).
- C02 — repaired: "the connection minus `x ↦ x − V·σ(x)`" (line 32).
- C03 — repaired: the Conventions, the Dependencies of Layers 1–3, the routes, the scope list and the contracts cite SchemeAndStackFoundations §§2.27, 2.28 and ReductiveGroupsPartII §RG2.3.11; the *Needs:* lines keep titles (N01).
- C04 — repaired: the description says "CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII are prerequisites as well and must reach main first".
- N01 — not repaired: written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, third map of the resolution (line 32) | (L6) of CrystalsAndSyntomicWindowsPartIV §3.4(e) | `∇(d q) = θq − Vσ(θq) = bot(θq)`, so `∇̄d̄q − bot̄θ̄q = 0`; with `V·σ` alone it was `θ̄q − 2Vσ(θ̄q)` | now a complex, agrees with 2.3(c), 2.4(e) | none |
| Summary, end-goal route (lines 5–10) | DivisorClassesOnSurfacesOverFiniteFields §10.7 at its open head | "Prove (a) and (c). (b) … is a named input"; (a) from Kato–Trihan | sentence true | none |
| 2.4(a), case `𝔾_aⁿ` of ReductiveGroupsPartII §RG2.3.11 | `n = 1`, `L = 1`, `R = 𝔽̄_p`; `R = 𝔽_p` | `𝔽̄_p`: `x − x^p = y` separable, solvable; `𝔽_p` (not strictly henselian): image `0`, misses `1`; differential of `L·x^(p)` is `p·x^(p−1) = 0` | cited section states the case with these hypotheses | none |
| 2.3(d), `ψ(y) = y − F(y^(p))` as the map of §RG2.3.11 | `L = F`, `G = 𝔾_a^(I_Lie)` | §RG2.3.11: `x ↦ x − L(x^(p))` onto `Rⁿ` for `R`-linear `L`; `F` is `H` on the Lie part, `S`-linear | same map | none |
| Contract "contains §RG2.3.7(a) as a case (after `x ↦ x⁻¹`)" | `R = 𝔽̄_q`, `f` the `q`-Frobenius | `Φ(x) = x·f(x)⁻¹`, so `Φ(x⁻¹) = x⁻¹·f(x)`, Lang's map; onto for one iff for the other | as §RG2.3.11 itself says | none |
| Description, "three-term window complex shifted by one" | 2.3(b), 3.6(d) | square's complex `T → T × B → B` in degrees `0, 1, 2`; `e : Hⁱ(X) → H^(i−1)` | agrees with the head | none |

The rows of the previous review for untouched statements stand as in that review, of `9fd16aa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §2.28 (Layer 2, Godement section, on the *Needs:* line) | at the RankGapsOnThickCrosses head | yes: `etaleGodement_cohomology`, `etaleGodement_functorial` | N02 |
| 2.2 | SchemeAndStackFoundations §§2.11, 2.27 | §2.11 on main; §2.27 at the RankGapsOnThickCrosses head | yes: `finite_pushforward_exact`; `finite_pushforward_stalk` for finite `f` (a closed immersion here) | N02 |
| 2.3 | ReductiveGroupsPartII §RG2.3.11 (named in 2.3(d) as the home of `ψ`'s form) | at the CrystalsAndSyntomicWindowsPartII head | yes: the map `x ↦ x − L(x^(p))` | identification only |
| 2.4 | ReductiveGroupsPartII §RG2.3.11 (Layer RG2.3 on the *Needs:* line) | at the CrystalsAndSyntomicWindowsPartII head | yes: onto `Rⁿ` over strictly henselian `R` with `p = 0` | |
| 3.5 | SchemeAndStackFoundations §§2.10, 2.28 | §2.10 on main; §2.28 at the RankGapsOnThickCrosses head | yes | N02 |
| 3.7 | SchemeAndStackFoundations §§2.10, 2.11, 2.27 | as above | yes | N02 |

- Changed passages read: all 20 hunks of the README; `Suggested.lean` and `metadata.toml` unchanged since `9fd16aa`; no statement, target, section or source added.
- Cross-roadmap citations resolved for the change: 3 ids at 2 open heads (SchemeAndStackFoundations §§2.27, 2.28; ReductiveGroupsPartII §RG2.3.11), §§2.10, 2.11 and §RG2.3.10 on main, DivisorClassesOnSurfacesOverFiniteFields §10.7 at its head. Both adding pull requests are named in the description's merge-order paragraph.
- Automatic checks as run here: every check of the worker passed; dependency check `depcheck: 163 roadmaps, 1095 edges, 0 problem(s)`; section check `sections: 0 finding(s)`, reading DivisorClassesOnSurfacesOverFiniteFieldsPartIII at its open head; elaboration of `Suggested.lean` exits with seven `sorry` warnings (lines 158, 170, 177, 200, 217, 239, 316) and nothing else; no change outside the folder; no fingerprint change.
- Title and description against the head: adds a roadmap (README, `Suggested.lean`, `metadata.toml`: true); the end-goal chain, the four frame statements, the window (`j > 0`, degree 1, `Slot(j)`), the constant `a + 2b + 2`, the quantifier order, the list of Lean statements and of missing carriers, the prerequisites sentence and the validation counts each agree with the head; no sentence contradicted, no change left unstated.
- Filed text: one section's citations touched (the filed text of board issue 45406, §4 and its (d): "Part II §4, Addition 3"); departures: none. The citation follows that text to the id it has now, ReductiveGroupsPartII §RG2.3.11.
- Overlap check: read AbelianDualityOnToriPartII, AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVII, CrystalsAndSyntomicWindowsPartIV, FunctionFieldLeadingTerms (the lists on main were empty); the change moves no ownership; nothing shared beyond what the previous review recorded (pockets, frames and conditions owned here and cited by the others).
- `metadata.toml`: `topic = "math.AG"`, `core = true`, unchanged.

Source independence: changed passages only: 20 changed passages compared with 1 source (OAI26lib; the changes are supplier citations and one formula, with no source wording), none shared; largest share OAI26lib, 8 of 15 locator groups, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 3.7(e) is the formal library's replacement (OpenAI 2026, OAI26lib, docstring of the instance) for the syntomic comparison step of Kato and Trihan (Invent. Math. 153, 2003), whose theorem gives the rank and leading-coefficient formulas over global function fields once one primary part of `Ш` is finite; rests on README 3.7 and OAI26TCD §§1.1, 13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the publication, personal-mathematics and importance tests here. The comparison, resolution, window, frames and Euler lifts are carried by OAI26lib (github.com/openai/math, not refereed). The field is arithmetic geometry. No cited author or owner matches the pull request's author.

## Not verifiable

- AbelianDualityAndLiftingPartII is neither on main nor an open pull request; the change touches none of its citations.
- KT03, p. 541: paywalled and recorded as uncertified; not opened.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`) matches OAI26lib `SelmerComplexes/Frame.lean` field for field, and `EulerLift` follows the fields of `SyntomicCohomology/EulerLift.lean`; the repository is under Apache-2.0 (`lean/LICENSE`).
