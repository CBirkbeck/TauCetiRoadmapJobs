# Review of BasedRingsAndFusionGradings (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and this round read the pull request's title and description against the head; every sentence about this roadmap agrees with it. `Suggested.lean` elaborates with `sorry` the only warning. There is no finding, no small correction and no format note. Three points are left for the human reviewers, as before.

## Previous findings

The previous review (of `8f5d515`) had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 formal codegrees (the description: §4.2 supplies formal-codegree integrality to ModularDataClassificationCertificates §3.3.5) | ℤ[C₂], sign character; ℤ[S₃], 2-dimensional E; Fibonacci, χ(x)=φ | C₂: z_E=1−g acts by 2 on sign, 0 on trivial. S₃: z_E=2e−c−c² acts by 6/2=3; Casimir 6=2·3. Fibonacci: z=1+φx acts by 1+φ²=(5+√5)/2 | true; all algebraic integers, positive; Casimir = dim(E)·f_E | none |
| 3.6 integer ratio FPdim(R_ad)/FPdim(b)² for nilpotent R (the description: FusionArithmeticAndLifting §0.4 transports §§3.5–3.6) | Ising; Fibonacci (not nilpotent) | Ising: R_ad={1,ψ}, FPdim 2; ratios 2/1, 2/1, 2/2. Fibonacci: (2+φ)/(1+φ)=3−φ≈1.38, check (3−φ)(1+φ)=2+φ | true; negative control fails as stated | none |
| 3.3 square-class grading (the description: BraidedFusionWittAndCores §4.3 consumes §3.3) | Ising; Fibonacci | Ising: dimensions 1,1,√2, total 4, classes n=1,2, group C₂, neutral part {1,ψ} integral. Fibonacci: total (5+√5)/2 ∉ ℤ, excluded | true | none |
| 0.3 control `ℤ[x]/(x²−2)` (the description: it separates dual-positive rings from the fusion regular-element and codegree formulas) | basis 1, x; D(x)=x; r=1+√2x | x·x=2·1, unit coefficient 2>0, ≠1; x·r=2√2+x, χ(x)r=√2+2x, unequal; r ↦ 1−2=−1 under x↦−√2 | true: the description's sentence and the Check agree | none |
| The description's "16 based-ring targets" | section headings of the README | 3+2+3+6+2 = 16 numbered sections (0.1–0.3, 1.1–1.2, 2.1–2.3, 3.1–3.6, 4.1–4.2) | agrees | none |

The rows for untouched statements stand as in the previous review, of `8f5d515`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) | no other roadmap | n/a | n/a | the folder has 0 changed lines since `8f5d515`; no changed section cites another roadmap |

- Folder: 0 changed lines since `8f5d515`; the files changed since are `TauCetiRoadmap/FusionArithmeticAndLifting/README.md` (two lines, neither citing this roadmap) and `TauCetiRoadmap/PivotalSpherical/README.md` (no mention of this roadmap), both the pull request's own folders with reviews of their own.
- Pull request text, each sentence about this folder resolved at the head: ModularDataClassificationCertificates §3.3.5 *Needs:* cites §4.2 here for algebraic integrality of formal codegrees; FusionArithmeticAndLifting §0.4 cites §§3.5–3.6 with [GN] Theorem 5.2 and Corollary 5.3; BraidedFusionWittAndCores §4.3 cites §3.3; BraidedFusionAndModularData §§4.4–4.7 cite §§1.2, 3.1–3.2, 3.4, 4.1–4.2; "regular-element functors require target-basis support" is 1.2; "based-ring inverses are distinguished from arbitrary units" is 1.2 and its Check. The roadmap is new on the base ("Adds roadmaps for based rings and gradings"), so nothing is removed or renumbered. The description (about 11,000 characters) was read whole.
- Inward citations of this roadmap at this head (22 lines in four sibling READMEs) all name sections that exist here.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean`: `sorry` the only warning; no sorry'd data, no `set_option`, ten module imports.
- Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; none set aside.
- Overlap check: read FusionCategoriesOverArbitraryFields, PivotalSpherical, TensorMoritaAndCentres, BraidedFusionAndModularData, FusionArithmeticAndLifting; categorical cyclotomic characters → BraidedFusionAndModularData §4.7; based-ring formal codegrees → this roadmap §4.2; nothing owned twice.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share EGNO, 10 of 16 section source lines; no layer added, removed or reordered, so the arrangement stands as in the earlier reviews: independent.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The description's "35 direct edges without cycles" counts the edges of the author's own check, which was not rerun; the dependency check run here reports no cycle.
- The journal version of Gelaki–Nikshych was not read; the numbering checked earlier is that of arXiv v2, which the README says it follows.
- The venue of Ostrik's paper was not confirmed from the publisher.

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.
