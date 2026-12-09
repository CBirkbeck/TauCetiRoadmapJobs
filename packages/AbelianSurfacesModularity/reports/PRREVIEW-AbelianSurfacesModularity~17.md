# Review of AbelianSurfacesModularity (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines of the README that changed since `ec19fa8`. All of them arrived with the merge of `main`: they replace two declared supplier gaps by citations of ArithmeticGaloisRepresentations §7.13 and LocalGaloisDeformationRings §2.31, and narrow a third by citing PotentialAutomorphyInfrastructurePartII §5.10. Each cited section exists, states what the README consumes from it, and fits the hypotheses of the sections that use it; the pull request's own change to this folder is the same 14 lines as before, and its title and description still agree with the head. Accepted; no finding, no small correction, one format note on untouched text (line-number locators), not blocking. One scope fact is left for the human reviewers.

## N01 — Untouched text: README, source parentheses throughout and the Mathlib contract, line-number locators

The source parentheses cite a line of a text extraction (for example "BCGP25 Theorem 9.5.5 and proof, §9.5, pp. 208–209, line 9671"), which a reader holding the arXiv version cannot resolve, and the Mathlib contract gives library line numbers after declaration names. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R); its one remark is accounted for here.

- N01 (line-number locators) — not repaired: untouched text, e.g. "BCGP25 Remark 5.2.8, §5.2.4, p. 119, line 5358"; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract for ArithmeticGaloisRepresentations §7.13: (a) with (c) for Γ = G_ℚ, Δ = G_(ℚ(ζ_(p^∞))) gives integral enormousness | p = 2 (§3.2), p = 3 (§6.1); source Cor. 7.1.4 (A1)–(A2) | p = 2: order-5 element of A₅(b) has eigenvalues ζ₅^j, j = 1..4, distinct, order prime to 2; §7.13 allows p = 2; (a)+(c) equal the source's first alternative | true | none |
| §7.13 criterion (b) "not used here" | p = 2 | interchanging element has characteristic polynomial f(X²), a square in characteristic 2: never four distinct eigenvalues; §§3.2, 6.1 cite (a), (c) only | consistent | none |
| Contract for LocalGaloisDeformationRings §2.31: no eigenvalue ratio q, ratio 1 included, forces q ≢ 1 mod p | p = 3, ℓ = q = 2, polynomial (X²±X+2)² (§6.6); p = 2 | roots of order 8; ratios 1, α^(±2) of orders 1, 4; q = 2 = −1 of order 2: no ratio equals q; 2 ≢ 1 mod 3. p = 2: q odd, hypothesis fails, section not used there | true | none |
| §6.6 (sampled), second route through §2.31 and Néron–Ogg–Shafarevich | BCGP25 Remark 9.5.6 | source: no ratio of two eigenvalues equals 2 = −1 mod 3, so no ramified lifts; README hypotheses (1)–(4) equal Theorem 9.5.5 (1)–(4) | true | none |
| §2.3 Needs and the contract sentence: the test of PotentialAutomorphyInfrastructurePartII §5.10 on ψ(c_v)J⁻¹ is the test on ψ(c_v)J | J of the Conventions, (0,S;−S,0) over characteristic 2; g = 1, 1+E₁₄, 1+E₁₄+E₂₃, 1+E₁₃+E₂₄ | J is the antidiagonal all-ones matrix, J² = 1; antidiagonals (0,0,0,0), (1,0,0,0), (1,1,0,0), (0,0,0,0): same values as the Checks of §2.3 and of §5.10 | true | none |
| Remaining contract with PotentialAutomorphyInfrastructurePartII: n + 1 + floor(n/2) involution classes | n = 2 | 2 + 1 + 1 = 4: identity and the three involution classes of Sp₄(𝔽₂) ≅ S₆, as §2.3 lists | true | none |

The rows for statements this round does not touch stand as in the previous review, of `ec19fa8`.

- Change since the previous review: 22 lines of the README (11 insertions, 11 deletions), all identical to the README on `main`; against `main` the folder's README differs by the same 14 lines as before (6 insertions, 8 deletions). No heading or layer removed, retitled or added; no Lean declaration changed.
- Cross-roadmap citations resolved at this head: ArithmeticGaloisRepresentations §7.13 (integral enormousness, criteria (a), (b), (c)); LocalGaloisDeformationRings §§2.2 and 2.31; PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 5.10. The first two READMEs are identical on `main` and at this head; the third differs from `main` in three lines elsewhere, and its §5.10 is on `main`.
- Source locators checked against the text: 4, all in BCGP25 — Definition 7.1.1 (printed p. 153, BCGP25 line 6927), Lemma 7.1.2 and Corollary 7.1.4 (p. 154, line 6973), Theorem 9.5.5 (pp. 208–209, line 9671), Remark 9.5.6 (p. 209, line 9700). Of the seeded sample only §6.6 falls in a changed passage.
- Gap contracts: 11 remain in the README, each with a named supplier; `gap:integral-enormity` and `gap:unramified-lift-rigidity` are gone and their content is cited from sections on `main`. The contract `gap:strong-odd-symplectic-criterion` says which part §5.10 provides and that it stands for the class count only.
- Pull request text against the head: 53 gap declarations of the merge base are gone, in 26 READMEs, none added; 37 README files and two Lean files changed, none outside the pull request's roadmap folders; the note "A gap closed by a deduction" describes §0.3 as it stands. The description is cut in the quoted copy; what follows the cut was not checked.
- Supplier order: `depcheck: 34 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier roadmap and drops none.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: the other open pull requests that conflict with this one do so in other folders; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Integral enormousness is owned by ArithmeticGaloisRepresentations §7.13, unramified-lift rigidity by LocalGaloisDeformationRings §2.31 and the diagonal test by PotentialAutomorphyInfrastructurePartII §5.10; each is cited, not planned here.

Source independence: changed passages only; 3 passages compared with 1 source (BCGP25 Definition 7.1.1, Corollary 7.1.4, Remark 9.5.6), none shared. Largest share: BCGP25, 171 of 202 source-key mentions as counted in the previous review. No layer added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, which the cited BCGP21 Lemma 2.9.1 covers and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 171 of 202 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
