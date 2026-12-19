# Review of BMWAlgebras (pull request #7188 at fee35e7)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: 5.1 now takes the dominance-ordered Murphy basis of the Hecke algebra from TypeAHeckeAlgebras §1.2, which is on main and states exactly that, with the same direction of the cell order, and no longer attributes it to the pinned lexicographic `murphyCellularBasis`. There is one format note, not blocking, and one question carried over. Nothing is left for a human to decide.

## N01 — Three Needs lines still cite another roadmap's section without the section sign

This head rewrote five Needs lines as `Roadmap §§…`; those of 2.3 (`GeometricTopology 4.6.1`, line 243), 7.3 (`QuantumEnvelopingAlgebras 5.3; QuantumGroupsAtRootsOfUnity 6.3`, line 468) and 8.1 (`QuantumEnvelopingAlgebras 3.3`, line 503) keep the bare form. Each names a single section, so no supplier edge is lost today; `§4.6.1`, `§5.3`, `§6.3`, `§3.3` would make them uniform with the rest.

## Questions for the author

- 5.1, line 368: is "At `q = 1`, `ζ = 1` this is the cellular basis of the Brauer algebra (Enyang–Goodman §6.3)" your comparison of their formulas (6.2) with §6.3.1? It looks right, but Enyang–Goodman do not state it and I did not compare the branching factors of their Theorem 5.7 term by term (carried over from the previous review; the sentence is unchanged).

## Previous findings

- R01 — repaired: "The route's Hecke input is Murphy's basis of `H_n(q)` with its cells ordered by dominance (Enyang–Goodman, Theorem 4.1), stated in TypeAHeckeAlgebras §1.2; the pinned `…murphyCellularBasis` orders them lexicographically … and does not give it."
- C01 (previous small correction) — repaired: the walled Brauer item now ends "their quantizations commute with `U_q(gl_N)`, not with `U_q(sp₂ₘ)` or `U_q(so_N)`"; the clause on subalgebras is gone.
- N01 (previous format note) — repaired: the References list Lehrer–Zhang, Enseign. Math. 63 (2017), 181–200, arXiv:1612.03998 (v1), §5.

The repair introduced no new problem: the docstring of `exists_cellularBasis` now claims only the reversal of Enyang–Goodman's order, the statement is unchanged, and the pinned `murphyCellularBasis` is dropped from the Needs line, the Scope table and the Tau Ceti contract consistently (it is named once, in 5.1, as what does not suffice).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 5.1 cell order against TypeAHeckeAlgebras §1.2 (`l = 0`) | `n = 2`, `H₂(q)` | `x_(2) = 1 + qT₁`; `q⁻¹x_(2) − q⁻¹ = T₁`, so `T₁·1 ≡ −q⁻¹·1` mod cell (2): (2) lies below (1,1); (2) dominates (1,1); 5.1: below `(0, μ)` are dominating partitions | agree | none |
| 5.1 `exists_cellularBasis`, order of `(Σₗ …)ᵒᵈ` | `n = 2`: cells `(0,(2))`, `(0,(1,1))`, `(1,∅)` | scoped `μ ≤ ν` iff `ν` dominates `μ`; lex then dual: `(1,∅)` lowest, then `(0,(2))`, then `(0,(1,1))`; README order gives the same chain | agree | none |
| 5.1 "lexicographic … a refinement of dominance, and does not give it" | `n = 6`: `(4,1,1)`, `(3,3)` | partial sums `4,5,6` and `3,6,6`: `4 > 3`, `5 < 6`, incomparable in dominance; lexicographically `(4,1,1) > (3,3)` | sentence true | none |
| Supplier contract "From TypeAHeckeAlgebras" | clauses against §1.2 on main | every commutative ring and unit `q` ✓; `TauCeti.CellularBasis` ✓; `∗` fixes every `Tᵢ` ✓; cells `λ ⊢ n` ✓; strictly below = strictly dominating ✓ | states what is used | none |
| Scope, orthogonal half: "the extra generator of Lehrer–Zhang's enhanced Brauer category (their §5)" | Definition 5.1 | one new generator `Δ_m : 0 → m` beside `I, U, A, X`, four relations; §5 is the section defining the category | holds | none |
| Scope, walled Brauer | `B_{r,s}(δ) ⊂ B_{r+s}(δ)` | remaining sentence claims only which quantum group the quantization commutes with (`U_q(gl_N)`) | holds | none |

The rows of the previous review, of `a902f14`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | TypeAHeckeAlgebras §1.2 | yes (main) | yes | Murphy's basis cellular over every commutative ring and unit `q`, cells below `λ` = partitions dominating `λ`, `∗` fixes `Tᵢ` |
| 2.1 | DiagrammaticCoherence §§1.1, 1.5, 6.1 | yes | yes | sign added only; as resolved in the previous review |
| 2.1 | GeometricTopology §§4.2, 4.6.1 | yes | yes | sign added only |
| 6.1 | QuantumEnvelopingAlgebras §§1.1–1.2, 4.1 | yes | yes | sign added only |
| 6.1 | QuantumGroupsAtRootsOfUnity §§1.1, 2.2 | yes | yes | sign added only |
| 7.2 | QuantumEnvelopingAlgebras §§3.1, 4.1, 5.3 | yes | yes | sign added only |
| 7.2 | QuantumGroupsAtRootsOfUnity §§6.1–6.3 | yes | yes | sign added only |
| 7.4 | QuantumGroupsAtRootsOfUnity §§1.3–1.5, 6.1–6.4, 8.1–8.2 | yes | yes | sign added only |

- Source locators checked against the text this round: 1 (Lehrer–Zhang, arXiv v1, §5 and Definition 5.1, LehrerZhang2017 lines 288–318; abstract lines 9–15). Its venue was confirmed on Crossref (L'Enseignement Mathématique 63, pp. 181–200). The seeded sample falls in the changed passages only through the Needs lines of 2.1, 7.2 and 7.4, whose change is the section sign.
- Cross-roadmap citations resolved on main: TypeAHeckeAlgebras §1.2 read in full (statement, Needs, Checks); the folder is identical on main and in this branch. The other seven rows are format changes of citations resolved in the previous review.
- Library declarations: none newly cited; the pinned `murphyCellularBasis` (dual lexicographic order) was opened in the previous review.
- Automatic checks: every check passed. Dependency check: `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`, no UPWARD or CYCLE line. TypeAHeckeAlgebras is on main, so the new supplier is admissible; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (six theorems). The diff changes a docstring only; no signature changed.
- The pull request's text against this head: it names TypeAHeckeAlgebras §1.2 as a supplier with the reason, lists Lehrer–Zhang among the sources read, and its sentence on the walled Brauer algebras still holds. Nothing to correct.
- Ownership: the dominance-ordered Murphy basis has one owner (TypeAHeckeAlgebras §1.2) and is cited, not restated, here.

Overlap check: read SchurWeyl, SpidersAndWebs, CyclotomicHeckeAlgebras, QuantumTypeAWebs, TemperleyLieb as in the previous review, and TypeAHeckeAlgebras for this change; TypeAHeckeAlgebras owns Murphy's cellular basis of `H_n(q)` for the dominance order (§1.2), cited here; SchurWeyl owns §§9.1 and 9.3, cited; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (Lehrer–Zhang §5 and abstract) and with TypeAHeckeAlgebras §1.2; none shares more than a short mathematical statement. The largest share is Hu, about 45 of about 90 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again (independent, as in the previous review).

Research link: Layers 3, 5 and 7 are Morton–Wassermann's basis theorem, Enyang–Goodman's (2017) Murphy cellular basis and Hu's (2011) integral type C Schur–Weyl duality; Layer 8 recovers Dipper–Doty–Hu (2008) at `q = 1`. This line rests on the README's sources and on Hu §1 as read.

Scope: mainstream mathematics — the headline targets are stated in Enyang–Goodman, Algebr. Represent. Theory 20 (2017) 71–121 (Theorems 6.4, 6.15), and Hu, Represent. Theory 15 (2011) 1–62 (Theorems 1.4, 1.5, Corollary 1.6). Morton–Wassermann is an unpublished arXiv preprint whose basis theorem Enyang–Goodman restate as Theorem 6.4. Venues were verified on Crossref and arXiv. No cited author is the pull request's author.

## Not verifiable

- Enyang–Goodman, Theorem 4.1: not opened again this round; the new sentence of 5.1 cites it as the previous review read it (Murphy's basis, cellular for dominance).
- The items of the previous review stand (Kauffman 1990, Birman–Wenzl, Murakami, Lusztig 29.1.1 and 29.2, Oehms, Kashiwara, Du–Parshall–Scott, Dipper–Doty–Hu, Enyang 2004, Chari–Pressley, Hayashi, Murphy 1995, Xi 2000): not opened.

## Source issues

- none

## For the human reviewers

- none
