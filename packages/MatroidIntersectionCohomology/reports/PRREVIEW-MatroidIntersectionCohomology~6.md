# Review of MatroidIntersectionCohomology (pull request #5479 at 86f2ba9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The change since the previous review is two lines of the README, each adding the missing space after a comma in a supplier locator of the *Needs:* lines of §1.2 and §1.3, which repairs that review's one format note; no statement, hypothesis, source or Lean declaration changed, and the four supplier sections those two lines cite still exist on main and state what is used. There are no findings, no small corrections and no format notes; three points are left for the human reviewers.

## Previous findings

- N01 — repaired: "MatroidHodgeTheory §§1.3 (specialized ordinary pullback), 3.1 (degree)" in §1.2 and "MatroidHodgeTheory §§2.2 (ordinary HL/HR), 3.1 (normalized degree)" in §1.3; no locator of the README now lacks the space.

The previous review had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.2, ordinary pair: `psiOrd_F phiOrd_F(a) = x_F a` and `deg_M psiOrd_F = deg_(M/F) tensor deg_(M|F)` (the statement the changed *Needs:* line of §1.2 serves) | `U_(2,3)`, `F={1}`, `a=1` and `a=x_1` | `psi(1⊗1)=x_1`, `deg_M x_1 = 1 = 1·1`; `phi(x_1) = −1⊗α − β⊗1 = 0` (both factors rank 1, `A^1=0`), `x_1·x_1 = x_1·x_2 = 0` | both sides agree | none |
| §1.3, ordinary degree-`d−1` companion HL/HR consumed from MatroidHodgeTheory §2.2 with the degree of §3.1 (changed *Needs:* line of §1.3) | `U_(2,3)`, `r=1`, `q=0`, `ℓ = c·x_1` | `ℓ^1: A^0→A^1` is `1↦c·x_1`, an isomorphism over R iff `c≠0`; `(−1)^0 deg(ℓ) = c > 0` for an ample class | agrees with the supplier's statement for `0≤2q≤r` | none |

The diff changes no statement; the rows for all other statements stand as in the previous review, of `6dcb434`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 (changed *Needs:*) | MatroidHodgeTheory §1.3 | on main | yes: specialised Chow ring of the star of a ray, `A*(star(e_F)) ≅ A*(M|F,P|F)⊗A*(M/F)`, and the surjective graded pullback `p_e` | |
| 1.2 (changed *Needs:*) | MatroidHodgeTheory §3.1 | on main | yes: `deg: A^r(M)→Z` sending every maximal-flag monomial and `α^r` to 1, built without HL/HR | |
| 1.2 (changed *Needs:*) | MatroidZetaFunctions §2.2 | on main | yes: Chow ring of a loopless matroid on nonempty proper flats, with integral perfect pairings of top degree `r−1` | |
| 1.3 (changed *Needs:*) | MatroidHodgeTheory §2.2 | on main | yes: HL and HR for every strictly submodular class, all finite loopless matroids, `0≤2q≤r` | |
| 1.3 (changed *Needs:*) | MatroidHodgeTheory §3.1 | on main | yes: the normalised degree, as above | |
| 1.3 (changed *Needs:*) | MatroidZetaFunctions §2.2 | on main | yes: the perfect pairing, as above | |

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, `IsKL` and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 2 passages compared with 0 sources (two spacing changes in *Needs:* lines, neither carrying a source locator or source wording), none shared; largest share BHMPW as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 (the changed lines add or alter none; the *Sources:* lines of the seeded sections are unchanged since the review that read them).
- Library declarations opened: 0 (the change names none).
- Cross-roadmap citations resolved: 6 (table above), each read on main.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder; `Suggested.lean` and `metadata.toml` are unchanged.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings (five theorems), as before.
- Automatic checks: the text scanners report only the four brace places set aside below; the targeted build passes.
- Title and description read against the head: nothing contradicted (the roadmap is added; this round changes two spaces of the README; five unproved theorems; the open supplier is named).

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the earlier rounds; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 320–323); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
