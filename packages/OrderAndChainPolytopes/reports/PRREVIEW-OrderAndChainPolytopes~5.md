# Review of OrderAndChainPolytopes (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `04537b0`. Accepted: the change moves the P-partition inputs of §2.1 from SymmetricFunctions §5.2 to LabelledPosetsAndRankSelection §§1.1–1.2 and 2.2, and each cited section exists at this head and states what §2.1 uses, including the restriction `n ≥ 1` of the generating function, which §2.1 handles by treating `n = 0` directly. The descent-series identity was recomputed on three posets and agrees with the supplier's formula after the shift `m ↦ m + 1`. No findings, no small corrections, one format note; nothing is left for a human to decide.

## N01 — In §2.1, "§1.2 there" and "§2.2 there" are section numbers this roadmap also has

In the body of 2.1 (lines 78 and 80) the supplier's sections are written "§1.2 there" and "§2.2 there", while this roadmap's own §1.2 is the transfer map and its own §2.2 the volume computation. The *Needs:* line is unambiguous; writing "LabelledPosetsAndRankSelection §1.2" and "LabelledPosetsAndRankSelection §2.2" in the body too would spare a reader, and any tool that reads a bare `§2.2` as this roadmap's, the second look.

## Previous findings

The previous review (of `72516ba`, before this roadmap merged) had no findings, no small corrections and no format notes; nothing was left to repair.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| opening paragraph | LabelledPosetsAndRankSelection §§1.1–1.2 and 2.2 | yes, at this head | yes | P-partitions (§1.1), decomposition over `LinExt P` (§1.2), order polynomial (§2.2) |
| Conventions | LabelledPosetsAndRankSelection §1.1 | yes | yes | §1.1: for natural γ the `(P, γ)`-partitions are the monotone maps `P → ℕ` |
| 2.1 | LabelledPosetsAndRankSelection §1.1 | yes | yes | the predicate, `LinExt P`, label words |
| 2.1 | LabelledPosetsAndRankSelection §1.2 | yes | yes | fundamental lemma: disjoint union over `LinExt P`, for injective γ |
| 2.1 | LabelledPosetsAndRankSelection §2.2 | yes | yes | for natural γ, `Ω(m) = Nat.card (P →o Fin m)`; for `p ≥ 1`, `(Σ Ω(m) x^m)(1 − x)^(p+1) = Σ_w x^(1+des)`; 2.1 treats `n = 0` apart |
| Ownership | LabelledPosetsAndRankSelection §§1.1–1.2 and 2.2 | yes | yes | as above |
| Ownership | SymmetricFunctions §§5.1–5.3 | yes, at this head | yes | QSym (§5.1), `K_(P,γ)` and its fundamental expansion (§5.2), Gessel's expansion (§5.3); no *Needs:* line cites it |

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.1 `L_O(P)(m) = L_C(P)(m) = Ω(P, m+1)` | 2-chain, `m = 0, 1` | `m=1`: order points `(0,0),(0,1),(1,1)`, chain points `(0,0),(1,0),(0,1)`, `C(3,2) = 3`; `m=0`: 1, 1, `Ω(P,1) = 1` | agrees | none |
| 2.1 series `Σ L_O(m) z^m = Σ_w z^des(w) / (1−z)^(n+1)` from the supplier's §2.2 | 2-chain; 2-antichain; `n = 0` | chain: `Σ C(m+2,2) z^m = 1/(1−z)³`, one word, des 0; antichain: `Σ (m+1)² z^m = (1+z)/(1−z)³`, words `01`, `10`; `n=0`: `1/(1−z)` both sides | agrees | none |
| The shift from the supplier's `Σ_(m≥0) Ω(m) x^m (1−x)^(p+1) = Σ_w x^(1+des)` | `p ≥ 1` and `p = 0` | `p ≥ 1`: `Ω(0) = 0`, dividing by `x` gives numerator `Σ_w x^des`; `p = 0`: supplier's identity fails (`1 ≠ x`), direct sum `1/(1−z)` | 2.1's case split is needed and right | none |
| Conventions: natural labelling, weakly increasing | 2-chain, natural γ | order-preserving bijection to `[n]` is strictly monotone; supplier's Check: `Ω(m) = C(m+1,2)`; here `Ω(P,m)` = maps to `[m]`: `C(m+1,2)` | agrees | none |
| Ownership: SymmetricFunctions §§5.1–5.3 "is not used here" | every *Needs:* line of the README | cited suppliers: LabelledPosetsAndRankSelection, TopologicalCombinatorics, ClassicalArithmeticCompletion | true | none |
| Fingerprint kind of 2.1 (`editorial`) | text at the merge base against this head | identity, hypotheses (`m ≥ 0`, any natural labelling) and conclusion identical; `n = 0` was already in scope ("including the dimension-zero case"); the fundamental theorem is still supplied, now by LabelledPosetsAndRankSelection §1.2 | editorial holds | none |

- Source locators checked against the text: 2 (Stanley 1986, Theorem 4.1, printed p. 15, Stanley 1986 lines 226–238: `i(O(P),m) = i(C(P),m) = Ω(P,m+1)`; Gessel, equations (2.1)–(2.3), arXiv v1 pp. 2–3, lines 94–113: (2.3) is `Σ Ω(m) t^m = Σ t^(1+des)/(1−t)^(p+1)`).
- Library declarations: none touched; `Suggested.lean` is unchanged since the merge base. The pinned Tau Ceti has no `Combinatorics/PosetPolytope` directory, so no declaration of the file is proved at the pin.
- Cross-roadmap citations resolved at this head: 7 (table above); every citation of the README parses with its roadmap's name (27 read, none dropped).
- Record against the merge base: 2 layers and 6 sections, none removed, renumbered or retitled; 0 headings and 0 Lean declarations changed.
- Fingerprints: 8 units, all recorded `editorial`; 7 change only through the opening material and Conventions, 2.1 through its own text (row above).
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9`. Citation-sign check: `signs: 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings, nothing else. `metadata.toml` has `core = true`.
- Pull request text against this head: "OrderAndChainPolytopes: citations of the new roadmaps" and "No section is removed or renumbered" both hold for this folder.
- Overlap check: read LabelledPosetsAndRankSelection, SymmetricFunctions, EulerianPosetsAndCdIndex (at this head), UnimodularTriangulationsAndKnudsenMumfordWaterman (main), CombinatorialConvexPolytopes (open; it cites this roadmap's 1.1 and owns nothing of it); shared: `(P, γ)`-partitions, linear extensions and the order polynomial, owner LabelledPosetsAndRankSelection; `K_(P,γ)` and QSym, owner SymmetricFunctions; the polytopes and the lattice-point form of the order polynomial, owner this roadmap (LabelledPosetsAndRankSelection's scope section says the same).
- Downstream use: not repeated (a review of a change; no statement, target or Lean declaration added).

Source independence: changed passages only; 4 passages (opening paragraph, Conventions, 2.1, ownership) compared with 2 sources (Stanley 1986 p. 15, Gessel §2), none shared; largest share Stanley 1986, 12 of 13 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the targets are the theorems of Stanley, *Two poset polytopes* (1986): Ehrhart polynomials and volumes of the order and chain polytopes via the order polynomial of P-partition theory (Gessel's survey, 2015, §2). Rests on the README's references and both texts as read. LabelledPosetsAndRankSelection names this roadmap as a consumer.

Scope: mainstream mathematics — Stanley, *Two poset polytopes*, Discrete & Computational Geometry 1 (1986), 9–23, carries every headline target; venue read from the article's first page. Gessel's survey (arXiv:1506.03508) is background. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- **Gap** in Stanley 1986 at Definition 3.1, equation (7), printed p. 14: the source says the transfer at `x` is the least difference `f(x) − f(y)` over elements `y` covered by `x`, which is a minimum over the empty set at a minimal `x`; it should be `f(x)` there (adjoin a bottom element with value 0); affects nothing.

## For the human reviewers

- none
