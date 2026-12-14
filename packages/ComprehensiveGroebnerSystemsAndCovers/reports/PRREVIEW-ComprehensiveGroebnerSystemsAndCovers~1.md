# Review of ComprehensiveGroebnerSystemsAndCovers (pull request #6142 at 51d19a1)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding: Layer 4 and the scope paragraph ask for an executable checker to be implemented, which a roadmap does not plan; the soundness and existence statements about certificates around it are mathematics and can stay. The mathematics of Layers 1 to 3, the three Lean statements, the worked examples and the new GroebnerGeometry §1.12 were recomputed and no error was found. There are three small corrections (no statement carries a source locator, the tie-break direction of the extended order is not fixed, the Lean docstring does not name the headline it leaves out) and three format notes. Nothing is left for a human to decide beyond one licence remark.

## R01 (P2) — Layer 4 plans an executable checker, which is an implementation and not a mathematical target

A roadmap plans a mathematical library; an executable procedure and its program are outside it (GroebnerGeometry says the same of itself in its scope section: "Executable procedures, their programs and complexity bounds are outside this roadmap"). In §4.2 (lines 263–266) the text reads "Implement the checker with executable finite polynomial arithmetic and a decidable exponent comparator agreeing with the chosen monomial order. Prove its comparison and evaluation lemmas against `MvPolynomial`." The scope paragraph (lines 291–292) then owns "the executable checker", the summary (lines 20–21) says "Layer 4 checks finite certificates", the first worked example (line 273) asks to "check the two-branch system … through §4.2", and §4.1 (lines 231–233) asks to "verify them by finite coefficient arithmetic". An implementer cannot tell which of these is a theorem to prove and which is a program to write.

What is mathematics in Layer 4 is sound, and I recomputed it: a basic condition `(a,s)` is empty exactly when `1 ∈ (a, zs − 1)` in `A[z]`; disjointness and coverage reduce to finitely many such emptiness statements by the complement formula of §1.2; a monic list on a chart that generates the chart ideal and whose S-pairs reduce to zero is a Gröbner basis there (Tau Ceti's Buchberger criterion holds for unit leading coefficients over any commutative ring) and specializes by GroebnerGeometry §1.12; and the charts of §2.2 carry such data. The smallest repair keeps these as statements about certificates as finite mathematical data (soundness, and existence for the systems of §2.2) and removes the two sentences of §4.2 quoted above, the clause "and the executable checker uses polynomial parameter rings over fields with decidable equality" in the scope paragraph, and the decidable-equality hypothesis of §4.1, which no remaining statement uses; "checks" in the summary and "check … through §4.2" in the worked example would then read "certifies" or "has a certificate in the sense of §4.2". The pull request's description ("It also specifies a checker for explicit branch certificates") would follow.

## C01 — No statement of Layers 1 to 3 carries a source locator

The only locators are in the reference list ("especially §§1 and 3.1", "especially §1 and Definition 11"), so a reader cannot match a target to the result it generalizes or see where the hypotheses differ. The proofs sketched are the roadmap's own and I found them complete, so no result is unsupported; the locators I read are these, in the arXiv version of Wibmer (math/0608019v1, whose numbering I could not compare with the journal's) and the journal pages of Montes–Wibmer:

- §2.3, the definition: Wibmer, Definition 11; that a cover yields a comprehensive basis: the paragraph before Definition 12.
- §3.1: Wibmer, Definition 1 (parametric set), Theorem 2 (uniqueness, constant leading terms, monic), Theorem 3 (restriction to locally closed subsets), Definition 10 (Gröbner cover).
- §3.2: Wibmer, Theorem 12; Montes–Wibmer, Theorems 7 and 8, pp. 1397–1398.
- §3.3: Montes–Wibmer, Lemma 9, Proposition 10 and Definition 11, pp. 1398–1399; the Check is their remark after Definition 11.

Two differences are worth a clause where they apply: Wibmer assumes `A` reduced throughout (his preliminaries) and reduces to that case by passing to `A` modulo its nilradical, and Montes–Wibmer work over `K[a]` with points in the algebraic closure; the roadmap's statements over an arbitrary Noetherian `A` are its own generalization along Wibmer's lines.

## C02 — The extended order of §3.3 does not say which way the exponent of `t` breaks ties

In §3.3 (lines 199–200) the order "breaks ties by the exponent of `t`", and the next sentence asks to prove it is a monomial order. With the smaller exponent of `t` taken as larger, `t < 1` and the order is not a monomial order; with the larger exponent taken as larger it is (Montes–Wibmer, §1.1, use this one). On homogeneous polynomials the two agree, which is why nothing else in §3.3 depends on it. Say "the larger exponent of `t` is larger".

## C03 — The module docstring of `Suggested.lean` does not say which headline it leaves out

The summary's fourth headline, the Montes–Wibmer cover of an arbitrary ideal (§3.3), has no Lean statement, and the docstring says only that the file "sketches selected signatures". I agree it is not statable with simple definitions at the pins: Tau Ceti's `Ideal.homogenization` exists only for `Fin n`, and the tie-broken order on the enlarged variable set is itself a target of §3.3. The docstring should name this headline and these two missing carriers. It would also help to say that `homogeneous_fiberLeadingExponents_has_chart_bases` states local closedness and existence on charts only; the uniqueness of §3.2 then follows from Tau Ceti's `MonomialOrder.IsReducedGroebnerBasis.eq`, which holds over any commutative ring, and the finiteness from `exists_disjoint_system`.

## N01 — The reference list links three Mathlib pull requests by number

Lines 339–341. Pull-request numbers date the text; name the Mathlib files or declarations instead, or drop the links.

## N02 — Four definitions of `Suggested.lean` have no docstring

`BasicCondition.carrier`, `BasicCondition.coordinateRing`, `BasicCondition.coefficientMap` and `chartIdeal`.

## N03 — A Check would pin the reduced-structure convention

For `A = k[ε]/(ε²)` and `I = (εx)` the single fibre ideal is zero. Over `A` itself the extended ideal `(εx)` contains no monic polynomial and is nonzero, so it has no reduced monic basis; over the reduced chart `k` the ideal is zero and the basis is empty. This is the case that separates the vanishing ideal used in §3.1 and in the Lean statement from an arbitrary defining ideal.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 field-valued specializations | `φ : A → K`, kernel `p`, `κ(p) → K` injective | `isGroebnerBasis_map_iff`, `isReducedGroebnerBasis_map_iff` need only injectivity; apply to field extensions | holds | none |
| §1.2 basic conditions; Check | `(a,s)` with `s̄` nilpotent; `V(s²) ∩ D(s)` | `Spec (A/a)[1/s̄] = ∅` iff ring zero iff `s̄` nilpotent; complement `V(s) ∪ ⋃ D(aᵢ)` | holds | none |
| §2.1 spreading out | `B` domain, `J` finitely generated; `B = k[a]`, `J = (ax+y)` | reduced basis over `L`: `{x + y/a}`, `s = a`, numerator `ax+y = a·(x+y/a)` | holds | none |
| §2.2 / `exists_disjoint_system` | zero ring; `σ` empty; `ℤ`, `(2x)`; `k[a]`, `(ax+y)` | `n = 0`; strata `V(I)` and refined complement; `D(2)`: `{x}`, `V(2)`: image `{0}` is a basis of `0` | holds | none |
| §2.3 / `exists_comprehensiveGroebnerBasis`; Check | `k[a,b]`, `(ax,bx)`; `k[ε]`, `(εx)` | fibres `(x)` off `V(a,b)`, `0` on it; `x`-coefficient of `g ∈ I` lies in `(a,b)`, cannot equal 1; `{εx} ↦ {0}` basis of `0` | holds | none |
| Zero in a specialized list | Tau Ceti `IsGroebnerBasis` | definition is `G ⊆ I ∧ span lt(I) = span lt(G)`; `0 ∈ G` allowed | consistent with "empty on a zero fibre" | none |
| §3.1 parametric reduced basis | restriction to chart `D(s) ∩ V(a)`; uniqueness | Wibmer Thm 5 with Thm 3 gives chart basis; reduced ring embeds in product of residue fields | holds | C01 |
| §3.2 / Lean theorem 3 | rank of top `j` rows; zero fibre; unit fibre; `k[ε]`, `(εx)` | rank top-`j` = `dim V − #`leading rows below `j` = `#` leading rows among first `j`; `G = ∅`, `{1}`; over `A`: no basis, over `k`: `∅` | holds | N03 |
| §3.2 distinguishing degrees | two realized sets `E ≠ E′` | an exponent of the symmetric difference has a degree in which they differ | holds | none |
| §3.3 extended order and dehomogenization | `x^α t^i`, `x^β t^j` of equal degree; `ax + t` at `a = 0` | equal degree and `α = β` force `i = j`; leading exponent projects; `t ↦ 1` gives `1` | holds with larger `t`-exponent larger | C02 |
| Worked example `(ax+1, bx+1)` | fibres at `D(a−b)`, `V(a−b) ∩ D(a)`, `V(a,b)`, generic point of `V(a−b)` | `a − b ∈ I`; unit, `(ax+1)`, unit, proper; `I^h = (ax+t, a−b)` since quotient `k[a,x]` is a domain; bases `{1}`, `{x+1/a}`, `{1}` | holds | none |
| Worked example `(ax+y)`, lex `x > y` | `D(a)`, `V(a)` | `{x + y/a}`, `{y}` | holds | R01 (wording) |
| §4.1 emptiness and coverage | `(a,s)` empty; complement distribution | `1 ∈ (a, zs−1)` iff `s̄` nilpotent mod `a`; each term `V(s_{i₁},…) ∩ D(∏ a_{ij})` is a basic condition | mathematics holds | R01 |
| §4.2 branch bases | monic list over a chart ring | Buchberger criterion at the pin needs unit leading coefficients only; §1.12 specializes | mathematics holds; implementation sentences are R01 | R01 |
| GroebnerGeometry §1.12 | `ℤ → 𝔽₂`, `{x+y}`; `2x+y`; `S = 0` excluded | image `{x+y}` reduced; leading exponent of `2x+y` drops to `y`; quotient free on standard monomials, remainder vanishes by independence | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GroebnerGeometry §1.12 | yes, added by this pull request at the end of Layer 1 | yes: monic and reduced bases and leading exponents along any map to a nontrivial ring | |
| §3.1 | GroebnerGeometry §1.12 | yes | yes | evaluation of chart bases in residue fields |
| §4.2 | GroebnerGeometry §§1.11–1.12 | yes (§1.11 on main) | yes: division chains for finite monic sets over a commutative ring, terminal remainder | |
| Supplier contracts | GroebnerGeometry §§1.11–1.12 | yes | yes | |

- Downstream use: existence of a comprehensive Gröbner basis, 5 clauses: Noetherian `A`, finite `σ` → Lean binders; fibre ideal → `fiberIdeal`; Gröbner basis in each fibre → Tau Ceti `MonomialOrder.IsGroebnerBasis`; finite subset of `I` → `IsComprehensiveGroebnerBasis`; generates `I` → §2.3.
- Downstream use: homogeneous canonical cover, 6 clauses: homogeneous `I` → Mathlib `Ideal.IsHomogeneous`; leading-exponent class → `fiberLeadingExponents`; locally closed → Mathlib `IsLocallyClosed`, §3.2; reduced chart → `BasicCondition.coordinateRing` on `PrimeSpectrum.vanishingIdeal`; reduced basis → Tau Ceti `IsReducedGroebnerBasis`; uniqueness and gluing → §3.1, `IsReducedGroebnerBasis.eq`.
- Downstream use: Montes–Wibmer cover of an arbitrary ideal, 5 clauses: ideal homogenization → Tau Ceti `Ideal.homogenization` (`Fin n`) with renaming, §3.3; extended order → §3.3 target; strata → §3.2; dehomogenization → `TauCeti.dehomogenize`, `Ideal.map_dehomogenize_homogenization`; reduction on charts → `IsGroebnerBasis.exists_isReducedGroebnerBasis`, §3.1. Not in Lean (C03).
- Source locators checked against the text: 14 (Wibmer: preliminaries, Definitions 1, 10, 11, Theorems 2, 3, 5, 12, the paragraph before Definition 12; Montes–Wibmer: Theorems 7, 8, Lemma 9, Proposition 10, Definition 11).
- Library declarations opened at the pin: 17 (Tau Ceti `Groebner/Basic.lean` `IsGroebnerBasis`, `IsGroebnerBasis.mono`; `Groebner/Reduced.lean` `IsReducedGroebnerBasis`, `.eq`, `isReducedGroebnerBasis_empty`, `IsGroebnerBasis.exists_isReducedGroebnerBasis`, `exists_isReducedGroebnerBasis`; `Groebner/Map.lean` five named lemmas; `Groebner/Buchberger.lean` criterion; `Groebner/NormalForm.lean` `basisQuotient`; `Quotient/Basic.lean` `Ideal.tensorQuotientMvPolynomialEquiv`; `Homogenization.lean`, `Dehomogenization.lean`; `LinearAlgebra/Matrix/Rank.lean` two rank lemmas; Mathlib `Ideal.algebraMap_residueField_eq_zero`).
- Cross-roadmap citations resolved: 4, all to GroebnerGeometry at this head.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; `#check`-level comparison of the 12 elaborated types with the README found no lost binder (the three theorems carry `[IsNoetherianRing A] [Finite σ]` explicitly).
- One-tactic probe (`simp`, `rfl`, `infer_instance`) on a copy: none of the three theorems closes; a scratch example confirmed the empty set is a reduced basis of the chart ideal of the zero ideal.
- Duplication: no comprehensive system, parametric basis or fibre leading-exponent set in Mathlib or Tau Ceti at the pins; Tau Ceti `Ideal.eq_top_iff_forall_map_residueField_eq_top` is a neighbour, not a duplicate.
- Overlap check: read GroebnerGeometry (main and this head), GroebnerEliminationAndBezout, ZeroDimensionalIdeals, ToricIdealsAndMarkovBases (scope only); nothing shared. Monic base change is owned by GroebnerGeometry §1.12 and cited; GroebnerEliminationAndBezout's specialization concerns resultants.

Source independence: 6 passages compared with 2 sources (Wibmer 2007, Montes–Wibmer 2010), none shared beyond forced statements; largest share Wibmer and Montes–Wibmer equally, 2 of 4 locators each; contents compared with both: independent (Wibmer: parametric sets, lucky primes, covers; Montes–Wibmer: definition, representations, algorithms). Weispfenning 1992 could not be read.

Research link: Layer 2 is Weispfenning's comprehensive Gröbner bases (1992) over a Noetherian base; Layer 3 is Wibmer's parametric sets and Theorem 12 (2007) and the canonical cover of Montes–Wibmer (2010, Theorem 8 and Definition 11). Rests on the README's references and on the two texts read.

## Not verifiable

- Weispfenning, *Comprehensive Gröbner bases* (1992): the DOI resolves only to the publisher's paywalled page; no locator of the README depends on it beyond the reference entry.
- Whether the arXiv numbering of Wibmer's paper agrees with the journal version: only the arXiv version was read.
- The arXiv entry cited for the WuProver formalization and the Lean Zulip thread were not opened; no statement rests on them.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Licence.** The Montes–Wibmer text is linked at a co-author's page as the publisher's "author's personal copy" of the journal article (README, reference list); whether linking that copy is acceptable is a human's call.
