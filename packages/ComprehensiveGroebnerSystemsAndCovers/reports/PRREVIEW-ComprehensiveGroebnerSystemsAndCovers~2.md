# Review of ComprehensiveGroebnerSystemsAndCovers (pull request #6142 at f4d9a81)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 139 lines changed since 51d19a1, and no finding remains. The one earlier finding is repaired: Layer 4 now states certificates as finite mathematical data with soundness and existence theorems, and no program is planned. The new source locators, the new Check of §3.1, the tie-break of §3.3 and the certificate of the first worked example were verified or recomputed. There is one small correction (Layer 4's restriction to polynomial rings over a field is used by nothing) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Nothing in Layer 4 uses the restriction to a polynomial parameter ring over a field

§4.1 (line 257) opens "For a polynomial parameter ring over a field", and the scope paragraph (lines 314–315) owns certificates "over polynomial rings with field coefficients". With the decidable-equality hypothesis gone, no statement of §§4.1–4.2 uses this: the identification of `A[z]/(a, zs−1)` with `(A/a)[1/s̄]`, the equivalence "`(a,s)` is empty iff `1 ∈ (a, zs−1)`", the complement expansion of §1.2, Tau Ceti's Buchberger criterion for monic lists and GroebnerGeometry §§1.11–1.12 all hold over any commutative (for the finite lists, Noetherian) ring, and the charts of §2.2 that §4.2 certifies are built over such a ring. A reader would look for the step that needs the field and find none. Either state Layer 4 over a Noetherian `A`, with `k[u]` as the case of the worked example, or say in one clause why the layer is restricted.

## N01 — "Prove soundness and existence" in §4.1 does not say when a certificate exists

Lines 262 and 267–268: an equality certificate exists exactly when the two representatives are equal in the presentation, and an emptiness witness exactly when the condition is empty (for `D(a)` in `ℚ[a]` the ideal `(za−1)` is proper and there is none). Adding "whenever the equality holds" and "whenever the condition is empty" would say so.

## Previous findings

- R01 — repaired: §4.2 now ends "Prove that the charts and bases from §2.2 admit these certificates, using termination of monic division for S-pairs and the two-sided generation identities"; the implementation sentences, the decidable-equality hypothesis and "executable checker" are gone from §4.1, §4.2, the summary, the worked example and the scope paragraph.
- C01 — repaired: §§1.1, 2.2, 2.3, 3.1, 3.2, 3.3 carry locators into Wibmer and Montes–Wibmer, with the differences in generality stated; the reference entry says the Wibmer locators follow the preprint numbering.
- C02 — repaired: "For equal original monomials, the larger exponent of `t` gives the larger extended monomial."
- C03 — repaired: the module docstring names the §3.3 cover as stated in prose only, with the two missing carriers, and says what the §3.2 theorem states and where finiteness and uniqueness come from.
- N01 — repaired: the three pull-request links are replaced by a link to Mathlib's `MonomialOrder.div_set`.
- N02 — repaired: the four definitions have docstrings.
- N03 — repaired: §3.1 has the Check on `k[ε]/(ε²)`, `I = (εx)`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 new paragraph (fibres over the unreduced base) | `A → A/Nil(A) → κ(p)` | residue fields agree and the extension of `I` factors; Wibmer, "Preliminaries and notation", states the same equality of fibre ideals | holds | none |
| §2.2 comparison with Wibmer, Theorem 11 | his recursion step | his step removes the sets `Z_ij,gen ∩ (…)` for all components `j` of `C_i` at once; the README removes one chart in one component | comparison accurate | none |
| §3.1 new Check | `A = k[ε]/(ε²)`, `I = (εx)` | fibre over `(ε)`: image `0`; every element of `I` has coefficients in `(ε)`, `1 ∉ (ε)`, so no monic element; leading-term ideal of `I` contains `εx ≠ 0`, so the empty set is no basis | holds | none |
| §3.3 extended order | `1` vs `t`; `x^α t^i`, `x^α t^j` of equal degree | `t > 1`, so `0` is least and the order is a monomial order; equal degree and equal `α` force `i = j`, so the tie-break never acts inside a homogeneous polynomial | holds | none |
| §4.1 equality and emptiness certificates | `V(a) ∩ D(a)` and `D(a)` in `ℚ[a]`; `(a,s)` with `s̄` nilpotent | `1 = z·a − (za−1)`; `(za−1)` proper in `ℚ[a,z]`; `1 ∈ (a, zs−1)` iff `(A/a)[1/s̄] = 0` iff `s̄` nilpotent | holds; existence is conditional | N01, C01 |
| §4.2 branch certificates | chart `D(a)`, chart `V(a)` for `(ax+y)` | monic list, two-sided generation and S-pairs to zero give a Gröbner basis by Tau Ceti's criterion (unit leading coefficients); §1.12 specializes; `ax+y = a·(x+y/a)`, and `y = 1·y` on `ℚ[a]/(a)` | holds | C01 |
| Worked example 1 | coverage and disjointness for `D(a), V(a)` | both reduce to emptiness of `V(a) ∩ D(a)`, witnessed by `1 = za − (za−1)`; bases `{x+y/a}`, `{y}` | holds | none |
| Module docstring of `Suggested.lean` | names it cites | `MonomialOrder.IsReducedGroebnerBasis.eq` is in Tau Ceti `Groebner/Reduced.lean`; `exists_disjoint_system` and `homogeneous_fiberLeadingExponents_has_chart_bases` are declared in the file | accurate | none |

The rows for the untouched statements stand as in the previous review, of `51d19a1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | GroebnerGeometry §1.12 | yes, at this head | yes: monic and reduced bases, leading exponents and standard monomials along any map to a nontrivial ring | |
| §4.2 | GroebnerGeometry §1.11 | yes | yes: division chains for a finite set of monic polynomials over a commutative ring, terminal remainder | |
| §4.2 | GroebnerGeometry §1.12 | yes | yes | field specialization of the chart basis |

- Source locators checked against the text: 13. Wibmer (arXiv:math/0608019v1, Wibmer07 lines 24–38, 82–100, 317, 326, 344, 351, 855, 877, 885–895, 942–957, 1158): Introduction, Preliminaries, Definitions 1, 3, 10, 11, Theorems 2, 3, 11 (proof), 12, the paragraph before Definition 12. Montes–Wibmer (journal text): Theorems 7–8 on printed pp. 1397–1398, Lemma 9 and Proposition 10 on p. 1398, Definition 11 on p. 1399; its DOI is the one now linked.
- Library declarations opened at the pin: 2 (Mathlib `MonomialOrder.div_set` in `Mathlib/RingTheory/MvPolynomial/Groebner.lean`; Tau Ceti `MonomialOrder.IsReducedGroebnerBasis.eq` in `TauCeti/RingTheory/MvPolynomial/Groebner/Reduced.lean`).
- Cross-roadmap citations resolved: 3, all to GroebnerGeometry at this head.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the change adds docstrings only, so the 12 elaborated types are those compared in the previous review.
- Pull request text: the description now says the roadmap "proves soundness and existence results for finite certificates", which agrees with Layer 4 at this head; "all ten sections" is right; nothing outside the two roadmap folders changes.
- Overlap check: read GroebnerGeometry (this head: scope paragraph, §§1.11–1.12), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main), GroebnerEliminationAndBezout (as in the previous review); nothing shared. Monic base change is owned by GroebnerGeometry §1.12 and cited; no other roadmap, open or on main, mentions comprehensive systems or Gröbner covers.

Source independence: changed passages only; 7 passages compared with 2 sources (Wibmer 2007 preprint, Montes–Wibmer 2010), none shared; largest share Wibmer, 11 of 17 locators; the diff adds, removes or reorders no layer, so the contents comparison stands as in the previous review: independent. Weispfenning 1992 could not be read.

Research link: Layer 2 is Weispfenning's comprehensive Gröbner bases (1992) over a Noetherian base; Layer 3 is Wibmer's parametric sets and Theorem 12 (2007) and the canonical cover of Montes–Wibmer (2010, Theorem 8 and Definition 11). Rests on the README's references and on the two texts read.

## Not verifiable

- Weispfenning, *Comprehensive Gröbner bases* (1992): paywalled; the README gives no locator into it beyond the reference entry.
- Whether the journal numbering of Wibmer's paper agrees with the preprint: only the preprint was read, and the README now says its locators follow the preprint.
- The arXiv entry cited for the WuProver formalization and the Lean Zulip thread were not opened; no statement rests on them.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
