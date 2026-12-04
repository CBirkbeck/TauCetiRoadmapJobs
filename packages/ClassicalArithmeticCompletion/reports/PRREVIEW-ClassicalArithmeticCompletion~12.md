# Review of ClassicalArithmeticCompletion (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `344f8b7`: §7.26 gains an API bullet identifying its `SL₁(D)` with the norm-one group of AdelicAlgebraicGroups AA.3.4 for a central division algebra, with AA.3.4 added to its *Needs:* line and to the supplier contract. The identification is correct as stated (both are reduced closed subgroups of `GL_n` in characteristic zero with the same geometric points), it creates no upward or cyclic supply, and the title and description describe this head. Accepted; no finding, no small correction, one format note. One question is left for the human reviewers.

## N01 — The comparison in §7.26 does not say that both sides use the same basis of D

In the new API bullet of §7.26 (line 14268), "left multiplication in an F-basis of D" gives a subgroup of `GL_n` that depends on the basis, so it is equal to AA.3.4's subgroup when the basis is the one AA.3.4's left regular `GL_n` is taken in, and conjugate to it by the change-of-basis matrix in `GL_n(F)` otherwise. Would read exactly as "in the F-basis of D in which AA.3.4 takes its left regular `GL_n`", or with `GL(D)` in place of `GL_n`.

## Previous findings

- C01 — repaired: the consumer row again reads "ClassicalArithmeticCompletion, §§7.26, 7.44" with "AA.3.4 the norm-one group `SL₁(D)`" supplied, as on `main`; the description's S17 row states the rewritten §7.26 clause and the new comparison.
- C02 — repaired: §7.26 now has "left multiplication in an F-basis of D embeds SL₁(D) in `GL_n`, n=d², as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4"; AA.3.4 is on its *Needs:* line and in the contract. N01 above is the one remark on the repair.

## Verified sound

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| §7.26 new bullet (:14268): left-regular image of `SL₁(D)` equals AA.3.4's `SL₁(D)` in `GL_n`, n = d² | d = 1: D = F, n = 1, both trivial (AA Check "D=F gives the identity group"). d = 2: n = 4, both of dimension 3, F̄-points `{L_x : det_{M_2} x = 1}`. | equal |
| Same bullet: "of determinant one in `M_d`, that is of reduced norm one" | x = diag(−1,1) in M₂: Nrd = −1, det of `L_x` on M₂ = (−1)² = 1; so the 4×4 determinant would admit it, the reduced norm excludes it, as AA.3.4's Check says. | convention agrees |
| Same bullet: "in characteristic zero they determine a reduced closed subgroup" | Char 0: every Hopf-ideal quotient is reduced, F perfect, so two closed subgroups with equal F̄-points have equal ideals. Char p control: `μ_p ⊂ G_m` and 1 have the same points, differ; F here is a number field. | hypothesis needed and in scope |
| Same bullet: closed embedding | `GL₁(D) → GL_n` has image the centraliser of right multiplications, closed; Nrd = 1 is one further equation. d = 2: 16 − 12 − 1 = 3. | holds |
| *Needs:* line (:14283) and contract (:16889–16891) against AA.3.4 at this head | AdelicAlgebraicGroups README :3045–3055: "Hopf-ideal quotient of the left regular `GL_n`", points "left multiplication by a unit whose determinant in `M_d` is one", characteristic zero. Section heading 3.4 at :2636. | resolve; contract says what AA.3.4 says |
| AdelicAlgebraicGroups consumer row (:5249) against §7.26 | Row: "constructs … itself, for every central simple `C`, as the kernel of the reduced norm, and identifies its `SL₁(D)` with AA.3.4's". §7.26 :14262, :14268 say both. | agree |
| Description against the diff with `main` | 18 READMEs and 3 `Suggested.lean`, 21 files; this folder 13 insertions, 5 deletions, 1 heading added (the contract, now naming AA.3.4), 0 Lean declarations changed; merge base `e4921d58`. | description agrees |

The rows of the previous reviews stand for the untouched statements, as in the review of `344f8b7`.

### Counts

- Source locators: the change adds none; 0 opened. No target of the seeded sample falls in the changed passages (the nearest, 7.11 and 7.13, are untouched).
- Library declarations opened at the pin: 0; the change cites none.
- Cross-roadmap citations resolved at this head: AdelicAlgebraicGroups AA.3.4 (heading :2636, construction :3045–3055, compactness bullet :2999), AA.1.2 and AA.4.2 as before.
- Supply direction: AdelicAlgebraicGroups is on `main` and earlier in the merge order; its README names this roadmap only in its consumer row. Dependency check, verbatim: `depcheck: 22 roadmaps, 101 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head.
- Elaboration: `lake env lean TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exits 0, 45 `sorry` warnings, 0 errors; the file is unchanged against `main`, so the signature comparison and the padding probe of the earlier reviews stand.
- Record and overlaps: 8 layers at the merge base, 0 removed, 0 retitled; no change outside the roadmap folders the pull request owns. #2772 also changes this README and merges cleanly. No cited id dropped, none defined only by an open revision.
- Title and description: every sentence about this folder and its consumer row checked against the head (the A1 and S17 rows, the opening paragraph's "adds one statement to a README", the file counts); none contradicted, no change of this folder left unstated.

Overlap check: read AnalyticNumberTheoryPartI, CharacterSumsOverFiniteFields and DiophantineApproximationAndTranscendence (open), EffectiveDiophantineMethods, ComputationalNumberTheory and ArithmeticDynamics (main) as in the earlier reviews, and AdelicAlgebraicGroups at this head; the strong-approximation predicate and the semisimple theorem are owned by AdelicAlgebraicGroups AA.4.2 and cited here; `SL₁(C)` for every central simple `C` is owned here (§7.26), `SL₁(D)` as a closed subgroup of the left regular `GL_n` with its compact quotients by AA.3.4, and §7.26 now identifies the two; the results-and-headings list is empty.

Source independence: changed passages only: 3 passages compared (the new bullet, the *Needs:* entry, the contract sentence) with 1 text, AdelicAlgebraicGroups AA.3.4, no source being cited by them; none shared beyond "Hopf-ideal quotient of the left regular `GL_n`" (6 words, a description of the cited object). Largest share: Johnston, *Notes on Galois Modules*, 65 of 959 bracketed locators; contents not compared, the diff adds, removes and reorders no layer.

Research link: Layer 7 reaches Taylor's 1981 proof of Fröhlich's conjecture for tame extensions; §7.44 applies strong approximation (Rapinchuk 2012; Jacobinski 1968) under Eichler's condition to its locally free class groups. Layer 4 reaches Bourgain–Gamburd–Sarnak (2016). Rests on the README's overview and references.

## Not verifiable

- None: the changed passages add no source locator.

## Source issues

- none

## For the human reviewers

- **Scope of the restatement.** `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` (lines 677, 690) still declares the predicate and the theorem that AdelicAlgebraicGroups' `Suggested.lean` (lines 350, 375) declares; the description leaves open whether they give way to AA.4.2's.
