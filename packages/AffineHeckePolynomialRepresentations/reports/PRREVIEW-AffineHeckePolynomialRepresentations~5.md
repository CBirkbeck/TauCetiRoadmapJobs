# Review of AffineHeckePolynomialRepresentations (pull request #4804 at e35b285)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 10 lines changed since `e469814`, all in the README, and no finding was made. The small correction and the format note of the previous review are both repaired: section 2.2 now lists §2.1 (centrality of `Δ`) among its needs, which creates no cycle, the two sentences about the pinned library are timeless, and the credit has its heading and names Kato. There are no small corrections and no format notes. Macdonald's book still could not be read legally, so its locators remain unverified; that and the credit line are left to the human reviewers.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for here.

- C01 (2.2 uses §2.1 without listing it) — repaired: "*Needs:* §§1.2–1.3; §2.1 (centrality of Δ); native tensor products / scalar extension." Section 2.1 needs only §§1.1–1.3, so the new edge closes no cycle.
- N01 (credit without heading; two time-bound sentences) — repaired: "## Authorship and sources … the Macdonald textbook and Kato paper cited above"; "The SR.1.5 affine quotient is not a declaration of the pinned library"; "specify unproved targets".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 *Needs* line: `Δ = ∏_{j≠k}(1 − X_j/X_k)` central by §2.1 | N = 1, 2, 3 | N = 1: empty product, `Δ = 1`. N = 2: `(1−r)(1−r⁻¹)`, swapped by `s_1` to `(1−r⁻¹)(1−r)`. N = 3: six factors, permuted by `S_3`. | `Δ` is symmetric, so lies in the centre `K[X^{±1}]^{S_N}` of 2.1; the dependency 2.2 → 2.1 is real | none |
| 2.2 `1 − r_i` invertible after localizing | factor `(j,k) = (i,i+1)` of `Δ` | `Δ = (1 − r_i)·(remaining N(N−1) − 1 factors)`, all Laurent polynomials | `1 − r_i` divides `Δ` in the lattice subalgebra; a unit in the localization | none |
| Order of 2.1 and 2.2 | *Needs* lines of both | 2.1: §§1.1–1.3, SR.1.5 centre, Mathlib; 2.2: §§1.2–1.3, §2.1 | acyclic; 2.1 precedes 2.2 in the text | none |
| Ownership sentence on the SR.1.5 quotient | `Suggested.lean` declarations | nine declarations (four definitions, five theorems), all on `MvPolynomial`/`RatFunc`-style native carriers; none is the affine quotient | the sentence agrees with the file | none |

The rows for the untouched statements (the operator and its quadratic, cross and braid relations, the Laurent extension, the independence of `F`, the centre, the intertwiners, the criterion against Kato 1981, the five Lean theorems) stand as in the previous review, of `e469814`; the diff changes no statement and no line of `Suggested.lean`.

- Source locators checked against the text: none new; the diff adds no locator. The credit to Kato 1981 names the paper whose Theorems 2.1–2.2, p. 935, the previous review read.
- Cross-roadmap citations resolved: none changed; SR.1.5 (SmoothRepresentationsOfLocalGroups), TypeAHeckeAlgebras §1.1 and SmoothRepresentationsOfLocalGroupsPartII SRU.5.4 are cited as before.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Automatic checks: all passed.
- Pull request text: title and description read against this head; no sentence is contradicted (the revision changes the README only; 2.2 consumes 2.1; both sources credited; three files added).

Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, JackIntegralTransforms; nothing shared. SmoothRepresentationsOfLocalGroups SR.1.5 owns the generic affine algebra, Bernstein presentation and centre, TypeAHeckeAlgebras §1.1 the finite algebra, SmoothRepresentationsOfLocalGroupsPartII SRU.5.4 the p-adic irreducibility criteria; all three are on main and cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages (the *Needs* line of 2.2, the two ownership sentences, the credit line) compared with 1 source (Kato 1981), none shared, none restating a source; largest share Macdonald 2003, 7 of 9 locators, text and table of contents not readable; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The polynomial representation and intertwiners are the affine-Hecke input to Cherednik's double affine Hecke algebras and Macdonald polynomials (Macdonald 2003, Chapter 4) and rest on the Bernstein presentation (Lusztig 1989, through SmoothRepresentationsOfLocalGroups SR.1.5); DoubleAffineHeckeAlgebras consumes §§1.1–1.3. Rests on the README.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003): (4.2.10), p. 61, in 2.1, and the locators of 1.2, 1.3, 2.2 and the References: no legal copy was found (the publisher's page is paywalled); numbers, pages and content are unverified.
- The description's statements about the hosted build and the author's own check of Macdonald's locators: no evidence available here; the file was elaborated independently for this review.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald 2003, the source with the largest share of the locators (7 of 9), could not be read; the wording and arrangement checks were not made against it.
- Scope: the README's "Authorship and sources" section attributes the original drafting to a "sol 6.1-assisted" campaign with AI-assisted follow-up; the subject (affine Hecke algebras; Macdonald 2003, Kato 1981) is published, refereed mathematics.
- Licence: Kato 1981 was read in the University of Tokyo repository's scan (the DOI the README gives), which the project's records class as an institutional copy.
