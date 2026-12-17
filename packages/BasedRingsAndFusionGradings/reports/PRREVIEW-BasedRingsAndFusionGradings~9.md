# Review of BasedRingsAndFusionGradings (pull request #6418 at 3afc548)

**Verdict:** accepted

**Summary.** Accepted: the 73 changed lines repair every point of the previous review (numbered Gelaki–Nikshych and Etingof–Ostrik locators, the sentence on the lower central series, the wording of 0.3, the docstring and Summary) and move the categorical cyclotomic character theorem out of 4.2 to BraidedFusionAndModularData §4.7, which removes this roadmap's citations of PivotalSpherical and BraidedFusionAndModularData; the remaining statements were recomputed and hold, and `Suggested.lean` elaborates. There is no finding. There are one small correction and one format note, none blocking, and one question for the author. Three points are left for the human reviewers.

## C01 — The Summary still says that PivotalSpherical supplies dimension comparisons, but nothing in the roadmap uses PivotalSpherical any more

In the second paragraph of the Summary (line 5): "PivotalSpherical supplies dimension comparisons." The only citations of PivotalSpherical were in the *Needs:* line and supplier contract of 4.2, for the cyclotomic character theorem; both left with that theorem, and no *Needs:* line or contract at this head names PivotalSpherical. A reader placing the roadmap is told of a supplier it does not have, and is not told where the cyclotomic theorem went.

Replacing the clause by the relation that now holds would be accurate, for instance: "BraidedFusionAndModularData §4.7 consumes §§4.1–4.2 for the categorical cyclotomic character theorem."

## N01 — The References no longer match what the sections cite

The EGNO entry (line 205) still lists §9.3, which was cited only for the removed theorem. The merged [GN] entry (line 206) lost the journal data the earlier entry had (Advances in Mathematics 217 (2008), 1053–1071, as the arXiv record gives it); one could keep both, saying that the numbering is that of arXiv v2. Etingof–Nikshych–Ostrik 2005 (line 208) is cited at no target, and now has no connection with the text since the cyclotomic theorem left.

## Questions for the author

- FusionArithmeticAndLifting §§2.2 and 2.5 list "BasedRingsAndFusionGradings §4.2" in their *Needs:* lines without saying what is used. If the cyclotomic character theorem was meant (it stood in 4.2 until this head), the citation should now be BraidedFusionAndModularData §4.7; if formal codegrees are meant, nothing changes. The two sections do not say which, so this could not be decided here.

## Previous findings

The previous review (of `c41bff4`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: "Source: [GN] Definitions 4.8, 4.10 and 4.12–4.13, Remark 4.9, Lemma 4.15 and Theorem 4.16, arXiv:math/0610726v2"; 3.5 "Proposition 5.1 and equation (12)"; 3.6 "Theorem 5.2"; 0.3 "[EO] §2, Propositions 2.1–2.2"; one [GN] entry, "§§4–5". (Journal data dropped: N01.)
- C02 — repaired: "For Rep(G), the ascending categorical series is Rep(G/L_n(G)) for the lower central series L_n(G), although the categorical sequence ascends."
- N01 — repaired: the process sentence is gone; 0.3 now says the interface "is weaker than the weak-based-ring definition of EGNO §3.8, which retains an involution and requires τ(b_i b_j)=d_i δ_(i,j*)".
- N02 — repaired: the docstring names "the component action and nilpotent divisibility targets of 3.5–3.6"; the Summary names the central-series comparison, the universal-grading action and module-square divisibility.
- N03 — repaired: blank lines separate Source and *Needs:* in 3.4–3.6; 1.2 has "*Needs:* §§0.3, 1.1"; 3.4 says "without a pseudo-unitarity assumption".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 new sentence: `ℤ[x]/(x²−2)` is a weak fusion ring in the sense of EGNO §3.8 with `d_x=2` | basis `1, x`, identity involution | `τ(1·1)=1`, `τ(1·x)=0`, `τ(x·x)=τ(2)=2`; coefficients `x·x=2·1+0·x ≥ 0`; unital, rank 2; `d=(1,2)` positive integers | true; EGNO §3.8 asks exactly `τ(b_i b_j)=d_i δ_(i,j*)`, finite rank, unital | none |
| 0.3 "weaker than" the §3.8 definition | a weak fusion ring as dual-positive data | `D=*` is a basis-permuting anti-involution; `N_(i,i*)^1=d_i>0` both sides; conversely no involutivity or vanishing off the dual is asked | true | none |
| 3.4 new sentence: for `Rep(G)` the ascending series is `Rep(G/L_n(G))` | `S₃`; `Q₈`; abelian `A` | `S₃`: `L_0=S₃, L_n=A₃`: `Vec ⊂ Rep(C₂)=C_pt` (dim 2), stationary, matches non-nilpotence; `Q₈`: `L_1=Z, L_2=1`: `Rep(C₂²)=C_pt` (dim 4), then all; `A`: `L_1=1`, `R_(1)=R` as the Check says | true (GN Example 4.14, with `L_0=G`) | none |
| 3.4 endpoint comparison "without a pseudo-unitarity assumption" | GN Theorem 4.16 | stated for a commutative based ring; proof uses Lemma 4.15 only | true | none |
| 4.2 as it now stands (formal codegrees only) | `ℤ[C₂]`, sign character; Fibonacci, both characters | `z=1−g` acts by 2 on sign, by 0 on trivial; Casimir `1·1+g·g=2=dim·f`; Fibonacci `z=1+φx ↦ 1+φ²=(5+√5)/2`, conjugate `(5−√5)/2>0`, both algebraic integers | true; *Needs:* §4.1 suffices (no categorical input left) | none |
| 1.2 *Needs:* §§0.3, 1.1 | dependency lines | 0.3 needs §§0.1, 1.1; 1.1 needs §0.1; 1.2 needs §§0.3, 1.1; 0.2 needs §§0.1, 0.3, 2.3 | no cycle | none |
| Summary: "upper/lower central-series comparison, universal-grading action, nilpotent module-square divisibility" | against 3.4, 3.5, 3.6 | 3.4 commutative fusion ring; 3.5 fusion ring with indecomposable based module; 3.6 nilpotent; Ising ratios 2, 2, 1 | the Summary claims what the layers state | none |

The rows for untouched statements stand as in the previous review, of `c41bff4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes | yes | simple representatives; duality as exact contravariant equivalence (unchanged since the previous review; the sibling folder's change since then only adds a comparison paragraph) |
| 0.3 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | simple-class basis and left/right dual conventions |

- Source locators checked against the text: Gelaki–Nikshych arXiv v2 Definitions 4.8, 4.10, 4.12, 4.13, Remark 4.9, Example 4.14, Lemma 4.15, Theorem 4.16, Proposition 5.1 with equation (12), Theorem 5.2 (GN lines 443–553); Etingof–Ostrik §§2.1–2.2 with Propositions 2.1–2.2 (EO lines 101–134); EGNO §3.8 (EGNO lines 3503–3521). All are where the README now says and support the statements.
- Cross-roadmap citations resolved: the rows above. Inward: BraidedFusionAndModularData §4.7 now states the cyclotomic theorem and cites §§4.1–4.2 here for semisimplicity, irreducible characters and formal codegrees, which 4.1–4.2 state; ModularDataClassificationCertificates cites §4.2 for formal-codegree integrality, still stated; FusionArithmeticAndLifting's contract lists §§3.5–3.6 and 4.1–4.2, all present. `cyclotomic_character_values` is declared once in the pull request, in the BraidedFusionAndModularData file.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (14 theorems; the one removed theorem is the only Lean change besides the docstring). No statement was changed, so the binder comparison and the one-tactic probe of the previous review stand. No sorry'd data, no `set_option`.
- Headlines: the cyclotomic character theorem is no longer a headline of this roadmap; it has one owner (BraidedFusionAndModularData §4.7) and the README here no longer names it. No statable headline of the remaining text is newly absent.
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. This roadmap no longer cites BraidedFusionAndModularData or PivotalSpherical, so the earlier mutual citation with BraidedFusionAndModularData is gone.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders. Pull request text: "16 based-ring targets" (16 sections at this head), §4.2 supplied to ModularDataClassificationCertificates for formal-codegree integrality, and "categorical cyclotomic characters use native carriers" (true of the pull request, now in the braided/modular folder) are not contradicted by the head; the roadmap is new, so no removal against the base is unstated.
- Overlap check: read PivotalSpherical, FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData, FusionArithmeticAndLifting, FusionCategoriesOverArbitraryFields; categorical cyclotomic characters → BraidedFusionAndModularData §4.7 (cites §§4.1–4.2 here); based-ring formal codegrees → this roadmap §4.2; ring-level central series and divisibility → this roadmap §§3.4–3.6; nothing owned twice.

Source independence: changed passages only; 5 passages compared with 3 sources (Gelaki–Nikshych, Etingof–Ostrik, EGNO), none shared beyond formulas and standard names; largest share EGNO, 10 of 16 section source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The journal version of Gelaki–Nikshych was not read; the numbering checked is that of arXiv v2, which the README now cites.
- The venue of Ostrik's paper was not confirmed from the publisher (the arXiv record carries no journal reference).

## Source issues

- **Misprint** in GN at equation (2), §2, printed page 4: the source says the pairing sums `m_j n_j` over an index written `i ∈ J`; it should be summed over `j ∈ J`; affects nothing.

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice); Etingof–Nikshych–Ostrik 2005 is listed in the References and cited at no target.
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in the previous review, but no refereed statement backs them; they are auxiliary, not headline targets.
