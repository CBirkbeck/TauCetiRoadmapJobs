# Review of PadicLocalLanglandsForGL2QpPartII (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `6efc72c`. The change replaces the declared gap on supercuspidal projectivity with coefficients in a field of characteristic zero by a citation of GL2AutomorphicRepresentationsAndTransfer R16.2.16, a section this pull request adds; that section was read at this head, and its hypotheses and its conclusion (projective and injective, for every smooth central character) cover both uses of the splitting in §3.3, including the case ζ ≠ 1 that no twist reduces to ζ = 1. There is no finding. One small correction on untouched text and one format note remain from the previous review, neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README, throughout: source locators given as line numbers of a text extraction cannot be found by a reader holding the published or arXiv version

A reader who wants to check "CDN23 lines 2716–2745 and 2757–2769" (§5.4, line 799) cannot: the numbers count lines of an extracted text file and match no printed page or numbered statement. The README has 247 locators of the form "line N" or "lines N–M". Where a numbered statement already stands beside the line number, as in "DLB17 Remarque 1.3(a) (line 159)" (§3.3, line 439), the line number can simply be dropped; elsewhere the section, the numbered statement or the printed page would replace it. This is for a separate pull request: the change under review adds no such locator.

## N01 — In §3.3's *Needs:* line (line 466) and in the Dependencies of Layer 3 (line 474), R16.2.16 is a second entry for GL2AutomorphicRepresentationsAndTransfer, apart from "R16.1.8, R16.2.10 and R17.3"

"GL2AutomorphicRepresentationsAndTransfer R16.1.8, R16.2.10, R16.2.16 and R17.3" would list the supplier once.

## Previous review

- The previous review raised no finding. Its C01 (line-number locators, untouched text) and N01 (R16.2.16 listed apart from the other sections of its supplier) are not repaired: the folder is unchanged since the head that review read. Both are repeated above; neither blocks.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| §3.3 second input (changed): ζ-splitting from R16.2.16 | p = 7, ζ = ω quadratic on 𝔽₇^×, ω(7) = 1 | ζ ≠ 1 in scope; cited section must allow any ζ | characters of μ₆ form ℤ/6; squares form the subgroup of order 3; ω has order 2, so no twist gives ζ = 1; R16.2.16 quantifies over every smooth ζ | holds |
| §3.3 hypotheses against R16.2.16 | π = LL(M), L finite over ℚ_p | π smooth, admissible, absolutely irreducible, supercuspidal, central character ζ | R16.2.16 asks exactly these with char L = 0, for every nonarchimedean F; F = ℚ_p, L finite over ℚ_p named as included | holds |
| §3.3 route: the two uses of the splitting | DLB17 printed p. 64 and footnote 52 | needs splitting of a surjection onto π⊕2, and quotient-to-subobject | DLB17 lines 2617–2620: surjection onto π⊕2 splits (projectivity); lines 2726–2728: quotient π⊕2 becomes a subobject by projectivity; R16.2.16 gives projective and injective | holds |
| R16.2.16 contract (changed): characteristic zero | p = 2, 3 | contract assumes char L = 0 | (p²−1)(p²−p) = 6 at p = 2 and 48 at p = 3, each divisible by p, so averaging over ZK/Z fails in characteristic p | hypothesis needed |
| R16.2.16 contract: supercuspidal | trivial character, ζ = 1 | contract assumes supercuspidal | δ_B(diag(p,1)) = p⁻¹ ≠ 1, so functions on ℙ¹(ℚ_p) carry no invariant form; the constants have no retraction; not injective | hypothesis needed |
| R16.2.16 contract: fixed ζ | π⊗ρ, ρ(g) = (1 v(det g); 0 1) | category fixes ζ | v(det pI) = 2, so pI acts by ζ(p)·(1 2; 0 1), not a scalar; π⊗ρ → π has no section in the unrestricted category | hypothesis needed |
| Contract sentence "which R16.2.10 names as the input of the Drinfeld-tower application" | R16.2.10 at this head | names the L-coefficient form | R16.2.10: the application is F = ℚ_p with characteristic-zero L coefficients and scalar extension; statement itself complex only | holds |
| Scope paragraph (changed): "Three inputs are supplier gaps" | the contracts | 3 | 3 contracts remain (base §6.9, PadicHodgeTheory §4.4, CompletedCohomologyAndLocalGlobalCompatibility §6.4); §3.3 still lists 4 inputs in 4 bullets | holds |
| §3.3 affected locators | DLB17 Remarque 1.3(a); CDN23 Proposition 5.7, footnote 30 | central character not essential; CDN23 uses the general case | DLB17 lines 159–164 say so; CDN23 lines 2438–2448: the cited theorem assumes trivial central characters, identifying M_dR with its dual | holds |
| Record against the merge base | 8 layers | no id removed, retitled or reused | 6 insertions, 6 deletions, 0 headings removed or added; Layers 0–7 unchanged | holds |

- The folder's diff read in full (README only); every passage that named the closed gap was checked: the §3.3 input bullet and *Needs:* line (lines 442, 466), the Dependencies of Layers 3 and 7 (lines 474, 1143), Scope and ownership (line 1211), the supplier contract (line 1309). The README no longer names `gap:cuspidal-projectivity-coefficients`; the three remaining gap slugs each keep their contract. The board's design plan still lists the closed slug among its gaps.
- Supplier resolved at this head: GL2AutomorphicRepresentationsAndTransfer R16.2.10 and R16.2.16 (statement, route, three Checks, *Needs:*), and its downstream entry naming this roadmap's §3.3. `main` has no R16.2.16; among the open pull requests only this one defines it. That README changed since the previously reviewed head only in backticks of an unrelated section.
- Source locators checked against the cached texts: 4 (DLB17 Remarque 1.3(a); DLB17 p. 64 splitting; DLB17 footnote 52; CDN23 Proposition 5.7 with footnote 30). Of the seeded sample no target lies in changed or affected text; §3.3 is the only layer section the change touches.
- Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. GL2AutomorphicRepresentationsAndTransfer is on `main` and earlier in the merge order (line 109 against 419).
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/PadicLocalLanglandsForGL2QpPartII/Suggested.lean` exits 0 with no message; the file declares nothing (its docstring names the headline theorems as not statable), the change does not touch it, so the `#check` comparison and the one-tactic probe are empty.
- Pull-request text against the head: gap declarations become citations of new units; R16.2.16 is in the GL2AutomorphicRepresentationsAndTransfer row (§§R16.2.14–R16.2.16); README files only; every cited roadmap on `main`. All agree with this folder's change; no supplier is added or dropped here.
- Downstream use: §3.3(i)–(iii), 8 clauses: M supercuspidal of level n → §0.1 and Conventions; π = LL(M) with ζ(p) = 1 → §0.4; global inputs (a), (b) → §3.1 with CompletedCohomologyAndLocalGlobalCompatibility §§2.7, 4.9, 6.4 and HilbertModularVarietiesAndShimuraCurves §§R18.4.25, R18.5.21; ζ-splitting → GL2AutomorphicRepresentationsAndTransfer R16.2.16; dictionary → §0.4; vanishing → §1.7; three period lines → gap:three-period-line-globalisation; Hyodo–Kato identification → ProetaleCohomologyOfPAdicCurvesAndTowers §7.4, HilbertModularVarietiesAndShimuraCurves §§R18.4.24a, R18.3.29.

Overlap check: read PadicLocalLanglandsForGL2Qp, ProetaleCohomologyOfPAdicCurvesAndTowers, LocallyAnalyticRepresentationsOfLocalGroups, CompletedCohomologyAndLocalGlobalCompatibility; the one object the change touches, supercuspidal projectivity in the fixed-central-character category with characteristic-zero coefficients, is owned by GL2AutomorphicRepresentationsAndTransfer R16.2.16 (SmoothRepresentationsOfLocalGroups SR.3a.1 is the complex form for compact representations, which R16.2.16 cites); nothing shared.

Source independence: changed passages only; 3 passages (the §3.3 input bullet, the R16.2.16 contract, the Scope sentence) compared with 2 sources (DLB17 p. 64 with footnote 52, CDN23 Proposition 5.7), none shared; largest share DLB17, 122 of 266 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.3 is the comparison of Dospinescu–Le Bras (2017, Théorème 1.2) freed from trivial central character, which Colmez–Dospinescu–Nizioł (2023, Proposition 5.7) use in general; the headline theorems are main results of Colmez–Dospinescu–Nizioł (2020, 2023). Rests on the README's References and the cached texts DLB17 and CDN23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
