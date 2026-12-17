# Review of FunctionFieldArithmeticPartII (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The one changed sentence, in §10.17, credits the quadratic idele character η_(F′/F) to FunctionFieldArithmetic §4.11 and its triviality on the image of O_(√R)× to §10.14; both sections exist on `main`, state what is credited with hypotheses that cover the use, and §10.14 does not rest on §10.17, so no cycle results. The head is the one the previous review read, which had no findings; there are none now. One small correction and two format notes remain, none blocking, two of the three about untouched text. Nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps inherited from `main` remain in the README

The README on `main` states five contracts as "must provide" gaps instead of as sections of its suppliers, so a reader cannot cite them by section. Three are under the SchemeAndStackFoundations contracts (lines 9496–9500): `gap:finite-diagonalizable-coarse` (used in §2.13), `gap:zero-dimensional-dm-residual-gerbes` (used in §5.23) and `gap:coherent-site-universe-lifts` (used in §2.9). One is under AlgebraicVectorBundles (`gap:invertible-sheaf-universe-lifts`, line 9514, used in §2.9) and one under EtaleCohomologyFoundations (`gap:normal-proper-hyperplane-covers`, line 9540, in the *Needs* of §8.0). This pull request did not write them. In a separate pull request, state each as a new section at the end of the named supplier layer (SchemeAndStackFoundations §1.23, §1.20, §1.18; AlgebraicVectorBundles L0A–L0B; EtaleCohomologyFoundations F.0.2) and cite it, or state it in this roadmap if it is special to it.

## N01 — The *Needs* line of §10.17 could name FunctionFieldArithmetic §4.11

The changed sentence cites FunctionFieldArithmetic §4.11, while the *Needs* line of §10.17 (line 9192) covers it only through the range "FunctionFieldArithmetic §§2–4". §10.14 lists §4.11 by number beside the same range; doing the same here would let a reader find the supplier of η from the *Needs* line alone.

## N02 — Untouched text: README locators carry line numbers of a text extraction

In about 460 places, including the source line of §10.17 (line 9190, "line 7880 — A.3.4 p. 525"), a citation carries a line number that a reader holding the published or arXiv text cannot resolve. Where I looked, the source's own number and printed page follow it; dropping the "line N" part, in a separate pull request, leaves a locator every reader can use.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §10.17 (changed): FunctionFieldArithmetic §4.11 gives η_(F′/F) on F×\A_F× | s²=t over 𝔽₃(t), R={0,∞}; principal idele t; constant cover | N(s)=−t, so η₀(t)=η₀(−1)=(−1/3)=−1; likewise η_∞(t)=−1; product (−1)(−1)=1. Constant cover excluded: X′ geometrically connected | holds |
| §10.17 (changed): η trivial on the image of O_(√R)×, by §10.14 | x=0 of that cover; residue ±1; R=∅ | image at 0 = units with residue in (𝔽₃×)²={1}: η₀=+1; residue −1 gives −1, not in image; off R unramified, trivial on O_x×; R=∅ ordinary units | holds |
| §10.14 (cited): unit character at x∈R is the residue quadratic character; Checks | F_x(√π), p odd; degree-two points t²−t−1, t²+1 over 𝔽₃ | N(a+b√π)=a²−πb², residue ā²; square-residue unit is a square (Hensel, 2 invertible). N_(𝔽₉/𝔽₃)(t)=t⁴=−1: nonsquare, inert; =1: square, split | holds |
| Build order §10.14 → §10.17 | the two *Needs* lines | §10.14: ClassicalArithmeticCompletion §1.14, FunctionFieldArithmetic §0.1, §§2–4, §4.11, §6.1, §10.9 (no §10.17). §10.17: §7.9, §6.1, FunctionFieldArithmetic §§2–4, §10.14 | acyclic |
| Source of §10.17 (YZ19 A.3.4, p. 525) | text at the locator (YZ19 line 7880–7901) | printed page 525: σ-eigensheaf decomposition, rank one, ramified exactly along R; η_(F′/F) on F×\A×/O×_√R by class field theory, F′=k(X′) | supports |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.17 | FunctionFieldArithmetic §4.11 (text) | yes, on `main` and at this head (`### 4.11 Hecke characters of a function field`, "The quadratic character") | yes: for a separable quadratic field E, η_(E/F):C_F→{±1}, trivial on Fˣ, +1 at split and −1 at inert places, unramified exactly off the ramified places | E=k(X′) is a field (X′ connected) and separable (p≠2); the residue description at R is not in §4.11 and is credited to §10.14 |
| §10.17 | FunctionFieldArithmetic §§2–4 (*Needs*) | yes: 2.1–2.3, 3.1–3.3, 4.1–4.11 | yes; the range contains §4.11 | unchanged by this pull request |

- Previous review (same head): no findings to check for repair; its C01, N01 and N02 stand as above.
- Source locators checked against the text: 1 (YZ19 A.3.4 and Proposition A.12, printed p. 525); venue read from the copy's first page, Annals of Mathematics 189 (2019), 393–526. No target of the seeded sample falls in the changed or affected text (§§10.13, 10.14, 10.17, 10.20, 10.22), and the README flags no locator as unverified.
- Cross-roadmap citations resolved: FunctionFieldArithmetic §4.11 and §§2–4; ClassicalArithmeticCompletion §1.14 (degree-n norm-residue symbol, used by §10.14 at n=2); ClassFieldTheory §7.2 (norm character of a quadratic étale algebra, used by §4.11). The consumer entry this pull request adds to FunctionFieldArithmetic names §4.11 for this roadmap's §10.14, consistent with the change.
- Affected untouched passages read: §10.13 (H and Q), §10.14 (states it does not assume §10.17), and the *Needs* of §§10.20 and 10.22, whose use of §10.17 is unchanged.
- Overlaps: #6714 carries the identical new sentence at its head; #5417 keeps the old sentence and merges cleanly. No cited id is dropped by an open pull request. Record against the merge base: 0 headings and 0 Lean declarations removed, no layer removed or retitled.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII (scope, against the changed sentence); nothing shared: the changed sentence concerns only the quadratic character, owned by FunctionFieldArithmetic §4.11.
- Dependency check: `depcheck: 39 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): three `declaration uses sorry` warnings (lines 89, 97, 107) and nothing else. All automatic checks passed; the note on a bare `import Mathlib` is not a remark. No change outside the folders the pull request names as its own.
- Pull request text: the description's row "the credit for the quadratic character in §10.17" matches the diff; no section, declaration or supplier is added or removed in this folder.

Source independence: changed passages only — 1 passage compared with 1 source (YZ19 A.3.4, p. 525), no wording shared beyond the notation η_(F′/F) and F×\A_F×; largest share TV17, 199 of the README's source-line locators (YZ19 next with 124); contents not compared (no layer added, removed or reordered).

Research link: §§10.14–10.22 are the ramified quadratic character and local-system inputs of Yun–Zhang (2019), Appendix A, Proposition A.12, used for their higher Gross–Zagier formula with ramification; rests on the README's Layer 10 sources and YZ19 A.3.4, read at its locator.

Scope: mainstream mathematics — Yun–Zhang, Shtukas and the Taylor expansion of L-functions (II), Annals of Mathematics 189 (2019), 393–526, venue read from the published copy's first page; the change corrects a credit and adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
