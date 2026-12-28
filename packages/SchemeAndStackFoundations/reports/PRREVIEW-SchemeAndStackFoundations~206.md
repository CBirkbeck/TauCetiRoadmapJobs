# Review of SchemeAndStackFoundations (pull request #7685 at 5e30586)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 341 changed lines since `703fe0c`. I recomputed every statement and Check of the seven supplier sections (§§0.33–0.35 at the end of Layer 0, §§2.27–2.30 at the end of Layer 2) on explicit instances, read the five Stacks tags they cite, opened the Tau Ceti and Mathlib declarations they name at the pins, confirmed that the text is word for word what the previous review read apart from the renumbering after the merge of `main`, and reran the dependency and section checks and the elaboration. The mathematics holds as written. One finding blocks: the merge commit rewrites two generated lists under `goals/`, which lie outside the pull request's folders and now conflict with `main`. There are also one small correction (the description's list of colliding pull requests misses one) and two format notes carried from the previous review. Nothing is left for a human to decide.

## R01 (P2) — The head changes `goals/GRH-items.md` and `goals/LMFDB-items.md`, two generated lists outside the pull request's roadmap folders, and conflicts with `main` in both

These two files are written by the repository's generator from the roadmaps on `main` (`goals/README.md`: each `goals/NAME-items.md` is produced by `.github/scripts/gen_goals.py`); a branch does not carry its own copy. The merge commit `5e30586` differs from both of its parents (`0b32a83` and `703fe0c`) in both files: it adds, for example, `AlgebraicModuliForArithmeticGeometry.1.8`–`1.10` and `SchemeAndStackFoundations.2.26`–`2.30` to the needs of existing entries (97 insertions, 72 deletions against the merge base). `main` has rewritten the same lines since, so a trial merge of this head into `main` reports a content conflict in exactly these two files, and the pull request cannot merge as it stands. The description does not mention the change.

The smallest repair: restore both files to their text on `main` (merge `main` and take its version of the two files, without regenerating them). The lists pick up the new sections when they are regenerated on `main` after the merge.

## C01 — The description counts six open pull requests that append sections at the end of the same layers; at their present heads there are seven

The description says "Six other open pull requests append differently titled sections at the end of the same layers" and names #4629, #7710, #8268, #8015, #8224 and #8864. ResolutionInPositiveCharacteristicPartVI (#9165) also adds a §0.32, "Idempotents of tensor products over a field and geometric connectedness", at the end of Layer 0, and a trial merge of its head with this one conflicts in this README at that place. The rule the paragraph states (the later to merge renumbers) covers it; would change "Six" to "Seven" and add #9165 to the sentence for Layer 0. The other entries of the paragraph agree with the heads I read (#7710 §§0.32–0.33 and 2.26; #8015 §2.26; #8224 §2.26; #8268 §§0.32, 2.26–2.27; #8864 §§2.26–2.28), and the account of the two merged pull requests agrees with `main` (§0.32 "Flat monomorphisms induce isomorphisms of local rings", §2.26 "The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group").

## N01 — `## Downstream consumers` still does not name RankGapsOnThickCrosses, which uses all seven new sections

For example: "RankGapsOnThickCrosses uses §§0.33–0.35 and 2.27–2.30: direct images, Frobenius on thickenings, Godement cochains on the étale site and Euler characteristics on thickenings."

## N02 — `GL_I(O_X)` in *etaleGodement_groups* (§2.28) is notation this README defines nowhere

It is the consumer's index-set notation. `GL_n(O_X)`, or "the general linear group on a finite index set `I`", reads without the consumer.

## Previous findings

The previous report (at `0eaa575`) had no findings; its small correction and format notes are accounted for here.

- C01 — partly repaired: the description now accounts for the two pull requests that merged ("Two pull requests that appended sections at the end of the same layers of SchemeAndStackFoundations merged first") and lists six open ones with their ids; #9165 is missing (C01 above).
- N01 — not repaired: `## Downstream consumers` has no sentence for RankGapsOnThickCrosses (N01 above).
- N02 — not repaired: "for instance `GL_I(O_X)` or `𝔾_m`" (N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| text against the head the previous review read | word comparison of the 341 added lines at `0eaa575` and at this head | 13 differing tokens, all ids: 0.32→0.33, 0.33→0.34, 0.34→0.35, 2.26→2.27, 2.27→2.28, 2.28→2.29, 2.29→2.30; none left pointing at `main`'s §0.32 or §2.26 | renumbering complete | none |
| §0.33 *pushforward_fibre* | `Spec ℤ[t] → Spec ℤ`, `M = O`, `y = (2)` | `ℤ[t] ⊗ 𝔽₂ = 𝔽₂[t] = Γ(Spec 𝔽₂[t], O)` | holds | none |
| §0.33 *affineProjectionFormula* | `G = ℤ/2` on `Spec ℤ`; `j : 𝔸² ∖ 0 → 𝔸²`, `G = O/(x)` | `𝔽₂[t]` both sides; `k[y] → k[y, y⁻¹]` misses `y⁻¹` | holds for affine `f`; affineness needed | none |
| §0.33 *rank_pushforward* | `t ↦ t^p`, `m = 2`; `Spec ℂ → Spec ℝ`, `m = 1` | `2p`; `2`; fibre artinian of dimension `r`, rank-`m` projective free, `r·m` | holds | none |
| §0.33 *finiteFlatDualizing* | `A = k[s,t]/(s,t)²`; `k[t]/(t²)`; `f = id` | socle `(s,t)` of dimension 2, so `A^∨` needs 2 generators (`s·s* = 1* = t·t*`); `t*` generates; `O_X` | holds | none |
| §0.34 diagonal (sampled) | `t ↦ t^p`; `Spec k ⊔ Spec k → Spec k` | `k[t,u]/((u−t)^p)`, `(u−t)^{p−1} ≠ 0`; diagonal 2 of 4 points, not surjective | holds; universal injectivity needed | none |
| §0.34 section consequence | `Spec k → Spec k[ε]/(ε²)`; pull-back of `Δ` along `(j∘p, id)` | ideal `(ε)`, square zero, lengths 1 and 2; locus `{x : j p x = x} = j(S)` | holds | none |
| §0.35(a), (b) | `ℙ¹`, `p = 2`; `𝔸¹`, `x = t`, `m = 1, 2`; `e = 0` | `O(2)`; `V(t^p)`, `V(t^{2p})`; identity | holds | none |
| §0.35(c), (e) | `𝔸¹` at 0, `k` perfect; `k = 𝔽₂(s)` | `k[t]/(t^p)`, dimension `p`; `[k : k²]·2 = 4`, basis `1, s, t, st` | holds; perfectness needed | none |
| §2.27 *integral_pushforward_exact* | Stacks 04C2 parts (1), (4) | surjections kept on sets and abelian sheaves; exact, so `R^q f_* = 0` for `q > 0` | holds | none |
| §2.27 *integral_geometricLifts*, *finite_pushforward_stalk* | `Spec ℂ → Spec ℝ`; `k(t^{1/3})/k`, `k = 𝔽₃(t)^sep` | 2 lifts, stalk `ℤ²`; field `k`: 0 lifts against stalk `ℤ`; field `k̄`: 1 lift, `ℤ` | holds for algebraically closed fields | none |
| §2.27 *integral_universallyInjective_pushforward* | Stacks 04FZ; `Spec k ⊔ Spec k → Spec k` | fully faithful with the stated image; counit `ℤ² → ℤ` not an isomorphism | holds | none |
| §2.28 resolution, cohomology | `Spec k` separably closed, system `{id}`, `ℤ` | differentials `0, id, 0, …`; `H⁰ = ℤ`, higher groups 0 | holds | none |
| §2.28 *etaleGodement_acyclic* | étale `U → X` | `Γ(U, p_*A) = ∏_{lifts} A`; product of exact complexes on every `U` exact, so exact as sheaves; products of injectives injective | holds | none |
| §2.28 *etaleGodement_groups* | `g = d⁰h·(d¹h)⁻¹`; abelian `𝒢` | `d⁰g·d²g = d⁰d⁰h·(d¹d¹h)⁻¹ = d¹g`; reduces to `d⁰g − d¹g + d²g = 0` | holds | N02 |
| §2.28 *etaleGodement_pointSystem*, Check 4 | one point per residue field, `f : Spec k(t^{1/3}) → Spec k` | `f ∘ q ∉ P′`; unit `−1` at `id` pulls back to `1` | holds; functoriality rightly excluded | none |
| §2.29 *thickDivisor_filtration* | `ℙ²`, a line, `n = 2` | `1 + 0 = 1 = χ(O) − χ(O(−2)) = 1 − 0`; wrong sign gives `1 + 2 = 3` | holds | none |
| §2.29 *eulerChar_nilpotentIdeal* | `k[ε]/(ε²)`; `I = 0` | `2 = 1 + 1`; `χ = χ` | holds | none |
| §2.30(a) | `A → I → B`, cokernel `C` on dimension `< e`; `ℙ¹`, `O(−2) → O` | `H^{e+1}(K) = 0`, `H^e(C) = 0`, so onto; `k → 0` onto | holds | none |
| §2.30(b), (c) | `ℙ¹`, `O(−2) ⊂ O`; `ℙ²`, `I_p ⊂ O`; `O → O(1)` | `1 − (−1) = 2`; `1 − 0 = 1`; `1 ≤ 2` | holds | none |
| placement and ids | Layers 0 and 2 on `main` | last units §0.32 and §2.26, then `### Examples`; 341 insertions, 0 deletions | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.33 | §§0.2, 0.4 (own) | yes | yes: `relativeSpec_modulesEquiv`; quasi-coherence of direct images | no other roadmap cited |
| §0.34 | §§0.23, 0.33 (own) | yes | yes: thickenings; base change for affine `f` | |
| §0.35 | §§0.29, 0.33 (own) | yes | yes: `iterateFrobenius_appTop_apply`, `finrank_relativeFrobenius_of_smoothOfRelativeDimension` | |
| §2.27 | §§2.1, 2.2, 2.11 (own) | yes | yes: direct images, Leray, `finite_pushforward_exact` | |
| §2.28 | §§0.12, 2.1, 2.5, 2.15, 2.27 (own) | yes | yes | |
| §2.29 | §§2.5, 2.6 (own) | yes | yes | |
| §2.30 | §§2.5, 2.6 (own) | yes | yes: `noetherianSpace_vanishing` | |

- Source locators: 5 checked against the Stacks book text by tag: Definition 59.29.1 (03PO, stacks-project line 229458), Lemma 59.33.1 (04HX, line 229950), Lemma 59.43.5 (04C2, line 230811), Proposition 59.47.1 (04FZ, line 231111), Proposition 59.55.2 (03QP, line 231733). Each supports its statement.
- Library declarations opened at the pins: 20 in Tau Ceti (among them `tensorPushforwardHom` in `AlgebraicGeometry/Modules/Pullback/Basic.lean`, `isIso_tensorPushforwardHom` and `pushforwardTensorPullbackIso` in `VectorBundle/ProjectionFormula.lean`, `isFiniteLocallyFree_pushforward` and `rank_pushforward_unit_apply` in `VectorBundle/Pushforward.lean`, `shortExact_mulSequence` in `IdealSheaf/MulSequence.lean`, `GeometricPoint.ofPoint` in `Sites/Etale/GeometricPoint.lean`, `NatTrans.resolution` in `CategoryTheory/Abelian/FunctorialResolution.lean`) and 5 in Mathlib (`universallyInjective_eq_diagonal`, `pointSmallEtale`, `isConservative_pointSmallEtale`, `skyscraperSheafAdjunction`, `Scheme.Hom.finrank`). All exist under the names given.
- Duplication by object at the pins and on `main`: Tau Ceti's Godement construction is topological only; no affine projection formula for quasi-coherent coefficients, no general rank formula for `f_*M`, no integral direct-image statements; `main`'s new §0.32 and §2.26 are on other subjects.
- Seeded sample: §0.33 and §0.34 lie in the change and have rows above (neither carries a source locator; §0.34's Mathlib criterion was opened). The other 13 sampled targets are untouched text the change does not affect.
- Consumer citations after the renumbering: no citation of SchemeAndStackFoundations §0.32 or §2.26 remains in RankGapsOnThickCrosses, AlgebraicModuliForArithmeticGeometry or HeightsRationalPointsAndObstructions.
- Record: no layer or item removed or retitled; no existing line of the folder changes; `Suggested.lean` untouched.
- Automatic checks, rerun: `depcheck: 156 roadmaps, 1041 edges, 0 problem(s)`; `sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD block)`. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and `sorry` warnings only. Outside the pull request's folders and record file the head changes two files (R01).
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the lists by vocabulary; the list by results is empty); nothing shared by the added sections. The new ids §§0.33, 0.34, 2.27, 2.28 are also taken by other open pull requests on other subjects: the second to merge renumbers its addition and its citations (C01).

Source independence: 7 passages compared with 1 source (Stacks chapter 59 at the five tags, and two further passages of §§2.27–2.28 beside the same text), changed passages only, none shared; largest share stacks-project, 5 of 5 locators of the change; arrangement not compared, no layer added, removed or reordered.

Research link: the sections are scheme and étale foundations (integral direct images, Godement resolutions, Frobenius on thickenings) that RankGapsOnThickCrosses uses for its cochain model of twisted bundles, which through a proposed continuation serves Tate's conjecture for divisors on surfaces over finite fields; rests on the consumer's README and this README's Summary.

Scope: mainstream mathematics — standard scheme theory and étale cohomology; Stacks tags 03PO, 04HX, 04C2, 04FZ, 03QP read in the Stacks project book, which follows EGA and SGA 4 (Springer LNM 269, 270, 305, 1972–73); no statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given by the pull request's fingerprint-change record: no fingerprint report could be made, because the head conflicts with the branch it merges into (R01), so there is no merge to check.
- #4629's sections of this README (§§0.32–0.34, as the description says): its head was not available to read; the description's entry for it is taken as written.

## Source issues

- none

## For the human reviewers

- none
