# Review of PadicLocalLanglandsForGL2QpPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `6efc72c`. The change replaces the declared gap on supercuspidal projectivity with coefficients in a field of characteristic zero by a citation of GL2AutomorphicRepresentationsAndTransfer R16.2.16, which this pull request adds. Its hypotheses (smooth, admissible, absolutely irreducible, supercuspidal, any smooth central character ζ, any field of characteristic zero) cover the use in §3.3, including the p = 7 example with ζ ≠ 1, and it gives both projectivity and injectivity, which the two splittings of the route need. There is no finding; there is one small correction on untouched text (source locators given as line numbers of a text extraction) and one format note, neither blocking, and nothing is left for the human reviewers.

## C01 — Untouched text: README, throughout: many source locators are line numbers of a text extraction, which a reader holding the published or arXiv version cannot find

A reader who wants to check "DLB17 line 943" (§3.1(b), line 402) or "CDN20 (lines 242–252)" (Conventions, line 33) has no way to locate the passage: these numbers belong to an extracted text file and match no printed page or numbered statement. The README has about 247 such "line N" or "lines N–M" locators, 57 of them in the form "<source> line N" with no theorem or page beside it. Where a theorem, remark or footnote number already stands next to the line number (for example "DLB17 Remarque 1.3(a) (line 159)", line 439), the line number can simply be dropped; elsewhere it would be replaced by the section, numbered statement or printed page. This is a matter for a separate pull request: the change under review adds no such locator.

## N01 — In §3.3's *Needs:* line (line 466) and Layer 3's Dependencies (line 474), R16.2.16 is a second entry for GL2AutomorphicRepresentationsAndTransfer, apart from "R16.1.8, R16.2.10 and R17.3"

Merging them into "GL2AutomorphicRepresentationsAndTransfer R16.1.8, R16.2.10, R16.2.16 and R17.3" would list each supplier once.

## Previous review

- C01 of the previous review (source correction E24 pointing at an argument §4.14 no longer makes): repaired on `main` before this pull request. E24 (line 1176) now ends "This roadmap does not use this step; §4.14 obtains the vanishing in dimension at least three from §§4.11 and 4.2."
- That review raised no finding. Its deferred items D01 and D02 belong to the roadmap's first pull request and lie in untouched text that this change does not affect; they are not reopened.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| §3.3, second input (changed): ζ-splitting from R16.2.16 | p = 7, ζ = ω quadratic on 𝔽₇^×, ω(7) = 1 | ζ ≠ 1 is in scope; R16.2.16 covers any smooth ζ | χ² on μ₆ has order dividing 3, ω on μ₆ has order 2: no twist reaches ζ = 1, so the ζ-general L-form is needed; R16.2.16 (line 588 of that README) quantifies over every smooth ζ | holds |
| §3.3 hypotheses against R16.2.16 | π = LL(M), L finite over ℚ_p | π smooth, admissible, supercuspidal; absolutely irreducible after enlarging L (Conventions, line 23) | R16.2.16 asks for smooth, admissible, absolutely irreducible, char L = 0, central character ζ; each holds for π | holds |
| §3.3 route uses of the splitting | DLB17 p. 64: Π(π,2)^(u⁺=0) ↠ π⊕2; footnote 52 (quotient to sub) | needs π projective in the fixed-ζ category | DLB17 lines 2617–2619 split a surjection onto π⊕2 (projectivity); lines 2726–2728 turn a quotient π⊕2 into a sub (projectivity); R16.2.16 gives projective and injective | holds |
| R16.2.16 contract (changed): characteristic zero | p = 2, 3 | averaging over ZK/Z needs char 0 | \|GL₂(𝔽_p)\| = (p²−1)(p²−p): 6 and 48, divisible by p, so averaging fails in characteristic p | hypothesis needed |
| R16.2.16 contract: supercuspidal | trivial character, ζ = 1 | not supercuspidal, not injective | Hom_G(Ind_B^G 1, 1) = (Ind_B^G δ_B)^G = 0 since δ_B(diag(p,1)) = p⁻¹ ≠ 1; inclusion of constants has no retraction | hypothesis needed |
| R16.2.16 contract: fixed ζ | π⊗ρ, ρ(g) = (1 v(det g); 0 1) | the category fixes ζ | v(det ϖI) = 2, so ϖI acts by ω(ϖ)(1 2; 0 1), not semisimple; the surjection onto π has no section | hypothesis needed |
| R16.2.16 contract against the supplier text | F = ℚ_p | contract states G = GL₂(ℚ_p) | supplier states every nonarchimedean F; contract is the specialisation; R16.2.10 names the L-coefficient form as the DLB input ("characteristic-zero L coefficients") | holds |
| Scope paragraph (changed): number of gaps | contracts at lines 1250, 1297, 1316 | "Three inputs are supplier gaps" | 3 `What … must provide` contracts remain; the §3.3 route still lists 4 inputs (4 bullets, lines 441–444) | holds |
| §3.3 affected locators | DLB17 Remarque 1.3(a); CDN23 Prop. 5.7, footnote 30 | central character not essential; CDN23 uses the general case | DLB17 lines 159–164; CDN23 lines 2438–2448: [23] assumes trivial central character, implicitly identifying M_dR with its dual | holds |
| Record against the merge base | 8 layers, all items | no id removed, retitled or reused | diff 6+/6−, headings 0 removed, 0 added; layers 0–7 unchanged | holds |
| Headline §4.14 (untouched, context) | V absolutely irreducible, dim 3 | multiplicity 0 | a supercuspidal sector needs a two-dimensional quotient V_(M,ℒ); an irreducible V of dimension 3 has none | holds |

- Diff of the folder read in full (README only, 6 lines changed); every passage citing the closed gap was checked: §3.3 input bullet and *Needs:* (lines 442, 466), Layer 3 and Layer 7 Dependencies (lines 474, 1143), Scope (line 1211), contracts (line 1309). The README no longer names gap:cuspidal-projectivity-coefficients; Suggested.lean never did. The board's design plan still lists that slug among its four gaps.
- Supplier resolved at this head: GL2AutomorphicRepresentationsAndTransfer R16.2.10 (line 479) and R16.2.16 (line 586), with R16.2.16's downstream entry naming this roadmap's §3.3 (line 3333). No other open pull request defines an R16.2.16; main has none. SmoothRepresentationsOfLocalGroups SR.3a.1 (line 1936) is the complex, compact (not modulo centre) form, so it is not a second owner.
- Source locators checked against the cached texts: 4 (DLB17 Remarque 1.3(a), DLB17 p. 64 splitting and footnote 52, CDN23 Proposition 5.7 with footnote 30). The seeded sample falls in the change only at §3.3; the other sampled targets lie in untouched, unaffected text.
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line. GL2AutomorphicRepresentationsAndTransfer is on main and earlier in the merge order (position 109 against 419).
- Automatic checks: the worker's run passed all; a direct run here flags only the 36 other roadmap folders of this pull request as outside the folder (set aside below). Every changed file is a README inside the 37 folders the pull request owns.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no messages. The file declares nothing; the change does not touch it; `#check` comparison and one-tactic probe are empty.
- Pull-request text against the head: the generic description (gap declarations become citations of new units; R16.2.16 in the GL2AutomorphicRepresentationsAndTransfer row; README files only; every cited roadmap on main) agrees with this folder's change; no supplier is added or dropped here.
- Downstream use: §3.3(i)–(iii), 8 clauses: M supercuspidal in ΦNᵖ_n → §0.1 and Conventions; π = LL(M), ζ(p) = 1 → §0.4; inputs (a), (b) → §3.1 with CompletedCohomologyAndLocalGlobalCompatibility §§2.7, 4.9, 6.4 and HilbertModularVarietiesAndShimuraCurves §§R18.4.25, R18.5.21; ζ-splitting → GL2AutomorphicRepresentationsAndTransfer R16.2.16; dictionary → §0.4; vanishing → §1.7; three lines → gap:three-period-line-globalisation; Hyodo–Kato → ProetaleCohomologyOfPAdicCurvesAndTowers §7.4, HilbertModularVarietiesAndShimuraCurves §§R18.4.24a, R18.3.29.

Overlap check: read PadicLocalLanglandsForGL2Qp, ProetaleCohomologyOfPAdicCurvesAndTowers, LocallyAnalyticRepresentationsOfLocalGroups, CompletedCohomologyAndLocalGlobalCompatibility, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower; the one object the change touches, fixed-central-character supercuspidal projectivity with characteristic-zero coefficients, is owned by GL2AutomorphicRepresentationsAndTransfer R16.2.16 and stated nowhere else; nothing shared.

Source independence: changed passages only; 3 passages (the §3.3 input bullet, the R16.2.16 contract, the Scope sentence) compared with 2 sources (DLB17 p. 64, CDN23 Proposition 5.7), none shared; largest share DLB17, 122 of 266 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.3 is the comparison of Dospinescu–Le Bras (2017, Théorème 1.2) without trivial central character, used in the general case by Colmez–Dospinescu–Nizioł (2023, Proposition 5.7); §4.14 and §6.6 are main theorems of Colmez–Dospinescu–Nizioł (2020, 2023). Rests on the README's References and the cached texts DLB17 and CDN23.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, so that no unreviewed edit reaches another roadmap, flags the 36 other roadmap folders this pull request edits; each is the pull request's own and has a review of its own, so none is an edit outside its scope.

## Source issues

- none

## For the human reviewers

- none
