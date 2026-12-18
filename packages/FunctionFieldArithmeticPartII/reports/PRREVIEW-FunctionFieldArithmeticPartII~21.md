# Review of FunctionFieldArithmeticPartII (pull request #7026 at f86d71a)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in this folder since `4bedce6`, whose review had no findings; this round read the pull request's title and description against the head and found nothing in them that the head contradicts or that they leave unstated about this folder. One small correction and two format notes are carried over from the previous review, none blocking, two of the three about text this pull request did not write. Nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps inherited from `main` remain in the README

The README on `main` states five contracts as "must provide" gaps instead of as sections of its suppliers, so a reader cannot cite them by section. Three are under the SchemeAndStackFoundations contracts (lines 9496–9500): `gap:finite-diagonalizable-coarse` (used in §2.13), `gap:zero-dimensional-dm-residual-gerbes` (used in §5.23) and `gap:coherent-site-universe-lifts` (used in §2.9). One is under AlgebraicVectorBundles (`gap:invertible-sheaf-universe-lifts`, line 9514, used in §2.9) and one under EtaleCohomologyFoundations (`gap:normal-proper-hyperplane-covers`, line 9540, in the *Needs* of §8.0). This pull request did not write them. In a separate pull request, state each as a new section at the end of the named supplier layer (SchemeAndStackFoundations §1.23, §1.20, §1.18; AlgebraicVectorBundles L0A–L0B; EtaleCohomologyFoundations F.0.2) and cite it, or state it in this roadmap if it is special to it.

## N01 — The *Needs* line of §10.17 could name FunctionFieldArithmetic §4.11

The sentence this pull request changes cites FunctionFieldArithmetic §4.11, while the *Needs* line of §10.17 (line 9192) covers it only through the range "FunctionFieldArithmetic §§2–4". §10.14 lists §4.11 by number beside the same range; doing the same here would let a reader find the supplier of η from the *Needs* line alone.

## N02 — Untouched text: README locators carry line numbers of a text extraction

In several hundred places, including the source line of §10.17 (line 9190, "line 7880 — A.3.4 p. 525"), a citation carries a line number that a reader holding the published or arXiv text cannot resolve. Where I looked, the source's own number and printed page follow it; dropping the "line N" part, in a separate pull request, leaves a locator every reader can use.

## Previous findings

- none: the review of `4bedce6` had no finding (R01, …). Its C01, N01 and N02 concern text that has not changed and are written again above.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §10.17 (cited by the description's row; unchanged since `4bedce6`): η_(F′/F) is trivial on F× and, by §10.14, on the image of O_(√R)× | s²=t(t−1) over 𝔽₅(t), R={0,1}; principal ideles t and t−2; units at 0 | ∞: leading coefficient 1, split. Idele t: t=N(s)·(−1/(t−1)), residue 1 at 0, so η₀=+1; η₁=+1; product 1. Idele t−2: η₀: residue 3, nonsquare, −1; η₁: residue 4, +1; place t=2: s²≡2 nonsquare, inert, uniformiser, −1; product 1. Unit of residue 3 at 0 is outside the root-unit image | holds |
| §10.17 Checks: Frobenius trace +1 at split, −1 at inert points | same cover, t=3 and t=2 | t=3: s²=3·2=1, square, split, +1; t=2: s²=2, nonsquare, inert, −1 | holds |

The rows of the previous review for the other statements stand as in that review, of `4bedce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.17 | FunctionFieldArithmetic §4.11 (text) | yes, at this head (`### 4.11 Hecke characters of a function field`, "The quadratic character") | yes: η_(E/F) as the product of local norm characters for a quadratic étale F-algebra, trivial on F× | unchanged since `4bedce6` |
| §10.17 | FunctionFieldArithmetic §§2–4 (*Needs*) | yes | yes; the range contains §4.11 | unchanged |

- Change since `4bedce6`: the folder's two files are byte-identical (empty diff); the six later commits of the branch touch AnalyticNumberTheoryPartI, ArithmeticGaloisRepresentations, ClassFieldTheory, FactorRigidity and NeronModelsAndSemistableAbelianVarieties only, each a folder of this pull request with a review of its own. None of them changes FunctionFieldArithmetic §4.11 or a section this roadmap cites from those folders.
- Title and description against the head: the branch has eighteen commits over `main`, the first twelve the cherry-picked repairs (as the description says) and six further repairs, each with its own paragraph in the description. Its table row for this folder ("*Downstream consumers*; the credit for the quadratic character in §10.17") is the whole change against `main`: one sentence of §10.17 here (2 lines) and the consumer entry of FunctionFieldArithmetic (5 lines). "The 10 changed READMEs" is the count at the head. No section, declaration or supplier of this folder is added or removed, and the description claims none. The head of #6714 carries this folder's README identically and conflicts with this head only in the ClassFieldTheory README, as the description states.
- Seeded sample: no target of the sample falls in changed text (there is none); no locator is flagged unverified. Source locators opened this round: 0.
- Dependency check: `depcheck: 42 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: three `declaration uses sorry` warnings (lines 89, 97, 107) and nothing else.
- Automatic checks: all passed on this head; the note on a bare `import Mathlib` is not a remark.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII (as in the previous review; no text changed since); nothing shared.

Source independence: changed passages only — 0 passages compared (the folder did not change); largest share TV17, 199 of the README's source-line locators (YZ19 next with 124); contents not compared (no layer added, removed or reordered).

Research link: §§10.14–10.22 are the ramified quadratic character and local-system inputs of Yun–Zhang (2019), Appendix A, Proposition A.12, used for their higher Gross–Zagier formula with ramification; rests on the README's Layer 10 sources and YZ19 A.3.4, read at its locator.

Scope: mainstream mathematics — Yun–Zhang, Shtukas and the Taylor expansion of L-functions (II), Annals of Mathematics 189 (2019), 393–526, venue read from the published copy's first page; the change corrects a credit and adds no section, target or source.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that guards against changes outside the roadmap's folder, run again on the whole branch, named the files of the nine other roadmap folders this pull request revises; they are the pull request's own folders, each reviewed separately, and nothing else outside the folder is changed.

## Source issues

- none

## For the human reviewers

- none
