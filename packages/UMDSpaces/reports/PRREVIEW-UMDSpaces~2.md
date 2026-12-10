# Review of UMDSpaces (pull request #4937 at 3f27307)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §4.2 now cites the pinned Tau Ceti theorems for Helly's finite criterion and the triangular James criterion, the two duplicate statements are gone from `Suggested.lean`, and the separated-hull criterion that remains is derived correctly from the cited theorem (I recomputed both directions). There are two format notes, neither blocking. Left for a human: the main source (*Analysis in Banach Spaces I*) and Osękowski's article could not be read, so their locators and wording remain unchecked against the text.

## N01 — Four statements name none of the roadmap's objects

Carried from the previous review, where it was offered and not required: `continuous_of_midpoint_concave`, `derivative_at_contact`, `unconditional_series` and `scalar_lower_from_concave` are statements of convex analysis and summability on free variables. They would sit more naturally in the README as steps of §§2.1 and 3.1 than in `Suggested.lean`.

## N02 — The Helly sentence of §4.2 has no consumer among the roadmap's targets

The fifth paragraph of §4.2 (line 108) opens "Use Tau Ceti's finite Helly criterion for simultaneous dual evaluations", but no target of the roadmap uses it and the `*Needs:*` line rightly omits it: at the pin it enters only inside the library's proof of the triangular criterion (`TauCeti/Analysis/Normed/Module/Dual/Reflexive/James.lean` imports `Dual/Helly.lean`). The sentence would read better as "Tau Ceti has …, used in its proof of the triangular criterion".

## Previous findings

- R01 — repaired: "Use Tau Ceti's finite Helly criterion … Tau Ceti's triangular James criterion characterizes nonreflexivity by unit-ball sequences"; both declarations are listed in the supplier contracts; `helly_finite` and `james_triangular` are no longer in `Suggested.lean`.
- C01 — repaired: the ten proved declarations now open their docstrings with "Worked deduction", and §3.2 carries the Check on `β₃(ℝ)=2` and the case `p ≥ 2`.
- N01 — repaired: the module docstring names the README results not stated in Lean (integer-time transforms, the strong, weak and Hardy forms of Stein's inequality, the bounds on `c(p,q)`); no line exceeds 100 characters.
- N02 — not repaired (it was offered, not required): the four free-variable statements stand; written again as N01 above.
- Question on Osękowski's Theorem 1.4 — answered in the text: "Osękowski defines βₚ using one deterministic scalar sign for each vector difference, shared by all N coordinates." I could not read the article to confirm it (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2 citation of Helly's criterion | library statement at the pin; `<` against `≤` | library: `‖x‖ < M+ε`, `0 ≤ M`, finite index type; `≤ M+ε/2 < M+ε` gives the book's form | README sentence true | none |
| §4.2 citation of the triangular criterion | library statement at the pin; normalization | library: `0<θ`, both unit balls, `i ≤ j ↦ θ`, `j<i ↦ 0`; `θ=u₀(x₀) ≤ 1`, so `θ/4 ≤ 1/4 < 1/2` with `xⱼ/4` | README sentence true | none |
| `james_separated_hulls`, forward | cut after `xₖ`, functional `uₖ₊₁` | `uₖ₊₁(xⱼ)=0` for `j ≤ k`, `=θ` for `j>k`; `‖uₖ₊₁‖ ≤ 1` gives `‖b−a‖ ≥ θ`; δ=θ | holds | none |
| `james_separated_hulls`, converse | reflexive space; common point z of closed tail hulls | y a finite combination with `‖y−z‖<δ/2`, indices ≤ k; z in closure of hull of `Ioi k`, so distance <δ | contradiction as claimed | none |
| `james_separated_hulls`, Lean form | `Iic k` against `Ioi k`; constant sequence | hulls of indices ≤ k and > k, as in the README; constant sequence: distance 0, excluded by `0<θ` | matches README | none |
| §3.2 Check (new) | p=3; p=2; p ≥ 2 | `pStar 3 − 1 = 2`; at p=2: α=1, `−Φ=(x+y)(y−x)=y²−x²`, left side `y²−x²`; `U=−αΦ ≥ yᵖ−(p−1)ᵖxᵖ` is the library inequality | true | none |
| §4.2 Osękowski bounds (reworded) | N=4, 5 at p=2 against the README's upper bound | √4=2 ≤ 2; `2+ln(5/4)=2.223 ≤ √5=2.236` | consistent; source not read | none |

The rows for the untouched statements stand as in the previous review, of `d105864`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | BanachValuedMartingales §4.1 and §6.1 | yes, on main | yes: §4.1 gives the backward a.e. limit and Lᵖ norm convergence for 1<p<∞; §6.1 the predictable operator transform with its tail coefficient | unchanged use; the change to 3.2 touches only a source locator |
| 4.2 | BanachSpaceTheory §2.3 | yes, on main | yes: reflexive iff the closed unit ball is weakly compact | used for the common point of the tail hulls |
| 4.2 | BochnerSpaces §3.2 | yes, on main | yes: density of simple functions in Lᵖ, 1 ≤ p < ∞ | unchanged use |
| 4.2 | BanachValuedMartingales §§7.1–7.2 | yes, on main | yes: martingale type and cotype with duality; sign contraction | unchanged use |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.exists_norm_lt_and_forall_apply_eq_iff` (`TauCeti/Analysis/Normed/Module/Dual/Helly.lean`), `TauCeti.not_surjective_inclusionInDoubleDual_iff_exists_seq_dual_triangular` (`TauCeti/Analysis/Normed/Module/Dual/Reflexive/James.lean`), `TauCeti.burkholderPhi`, `TauCeti.mul_burkholderPhi_le` (4). The two new links point at the pinned commit and at the lines of the two theorems.
- Source locators checked against the text: 0 (the one changed locator, Osękowski p. 1 and p. 4, could not be read).
- Cross-roadmap citations resolved on main: 4 (table above).
- Elaboration of `Suggested.lean`: exit 0, 65 warnings, all `declaration uses 'sorry'` (67 before, less the two removed statements); no `set_option`, no sorry'd data. The diff changes no statement other than removing two; the other Lean changes are line breaks and docstrings.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`. No change outside the roadmap folder.
- Pull request text: the title and description are not contradicted by this head; the change since the previous head removes no headline and adds no supplier roadmap.
- Overlap check: read BanachValuedMartingales, OperatorsOnBochnerSpaces, NoncommutativeIntegration; nothing shared. A search of main and the open roadmap pull requests for the separated-hull and triangular James criteria found no other owner.

Source independence: changed passages only; 3 passages compared with 0 sources read (the new text of §4.2 cites the pinned library and AiB I, which could not be read; it describes library statements in the roadmap's own words); largest share AiB I, 38 of 51 in-text locators; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The headline constants are Burkholder's (1984, 1988) sharp martingale transform and square function bounds; Layer 5 is McConnell's (1989) decoupling; Layer 6 is Qiu's (2012) iterated Lᵖ(Lᑫ) example. NoncommutativeIntegration §8.3 uses the classical UMD property. Rests on the README's references and the two sources read.

## Not verifiable

- Osękowski 2013, the definition on p. 1 and Theorems 1.1 and 1.4 on p. 4 (the reworded sentence of §4.2): the sources service found no PDF link on the journal's landing page.
- AiB I, Chapter 4, including 4.3.1–4.3.2 and errata p. 305 cited in the changed paragraph: paywalled, as in the previous review.
- The other texts listed in the previous review (AiB II, Osękowski 2012, Garling 1990, Veraar, McConnell 1989, Maurey–Pisier 1976, Burkholder 1984) were not tried again; the change does not touch their citations.

Automatic checks set aside as false positives: when run without the option that places a new roadmap after its last supplier, the dependency check reports that this roadmap is not yet in the merge order; with that option it reports no problem, and a roadmap not yet listed is expected for a new one.

## Source issues

- none

## For the human reviewers

- Not tested: AiB I (Springer, paywalled) carries 38 of 51 in-text locators; neither its text nor its table of contents was read, so wording and arrangement were not compared with it. The pull request description says the roadmap covers Chapter 4 of Volume I.
- Not tested: §4.2 (README line 102) now states that Osękowski's constant uses one sign per vector difference, with a locator to p. 1; the article could not be read to confirm it.
- Licence: the README links McConnell's article on the journal's own host (math.uni.wroc.pl) and Osękowski's on an EMIS mirror (maths.tcd.ie); the sources service classifies neither host.
- Licence: the README links three files of `github.com/elorist/UMD_Hilberttransform` (Apache-2.0, the pull request author's repository). In the two files opened in the previous review (`UMD.lean`, `DyadicLower.lean`) no declaration name coincides with one in `Suggested.lean`.
