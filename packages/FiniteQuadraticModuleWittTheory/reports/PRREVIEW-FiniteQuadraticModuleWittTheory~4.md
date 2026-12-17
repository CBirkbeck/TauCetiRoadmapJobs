# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at c41bff4)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. `Suggested.lean` now exists, elaborates with `sorry` as its only warning, and states the comparison of anisotropic reductions, transitivity of Witt equivalence and the metabolic criterion on the native carriers; each was recomputed on small forms and none closes by one tactic. Both earlier small corrections are repaired. There are two new small corrections (two docstring locators, and stale head ids in the description) and two format notes, none blocking; one point is left for the human reviewers.

## C01 — Two docstrings of `Suggested.lean` cite a DGNO item that does not state what they attach to it

A reader who opens the source at the cited number finds another statement. The docstring of `WittEquivalent` (line 25) gives "DGNO Definition A.33" for the relation by isometric isotropic reductions; Definition A.33 only names the group `W`. The relation is defined in the sentence before Lemma A.32 (isomorphic anisotropic quotients), and the form the Lean definition uses, isomorphic quotients `H⊥/H`, is Lemma A.32 itself. The docstring of `wittEquivalent_iff_isMetabolic` (line 51) gives "DGNO Lemma A.35"; that lemma is the universal property, and only its proof contains one ingredient (the diagonal Lagrangians in `G⁻ ⊕ (H⊥/H)` and `G⁻ ⊕ G`). The source states the equivalence `A ∼ B ⇔ A ⊕ (−B)` metabolic nowhere as a numbered item.

The statement is true: it follows from §A.7.1 (the inverse of `[G]` is `[G⁻]`) and Remark A.34 (a class is zero exactly when its anisotropic quotient is trivial); for anisotropic `A`, `B` a Lagrangian `L` of `A ⊕ (−B)` meets both factors trivially, so `|L| = |A| = |B|` and `L` is the graph of an isometry. Would read correctly as "DGNO §A.7.1 and Lemma A.32" for the definition and "derived from DGNO §A.7.1, Remark A.34 and the proof of Lemma A.35" for the criterion.

## C02 — The description names earlier heads as the latest

The description opens "Latest review repair (head `3afc5483`)" and its last paragraph says "Head a584646c needs its own CI/review"; the head is `c41bff4`, two commits after the one that added this folder's `Suggested.lean`. What it says of this roadmap ("Native quadratic quotients and actual isometries give representative target signatures; the metric-group Witt group is constructed before proving the dictionary") does agree with the head. Drop the two head ids or replace them by the present one.

## N01 — "is declared yet" in §1.2 narrates a state of the text

Line 103, "neither the quotient type nor this map is declared yet": would be timeless as "the quotient type and this map are README targets, not declarations of `Suggested.lean`".

## N02 — The *Needs:* line of §2.2 omits §0.1

The new sentence of §2.2 builds the metric-group Witt group "by the same isotropic-reduction relation and orthogonal-sum operations as §§0.1–1.1", while the *Needs:* line (line 186) lists §§1.1–1.2 only.

## Previous findings

- R01 — repaired: `Suggested.lean` declares `WittEquivalent`, `maximal_isotropic_quotients_isometric`, `wittEquivalent_trans`, `wittEquivalent_iff_isMetabolic`; its docstring names the quotient type, the map to `ZMod 8` and §2.2 as not stated, with the missing carrier.
- C01 — repaired: §2.2 now defines "a finite abelian group A with Q:A→k× satisfying Q(−x)=Q(x) and with nondegenerate polar bicharacter" and builds its Witt group "independently … rather than defining it by transport along ε".
- C02 — repaired: "For nondegenerate A, the diagonal subgroup of A⊕(−A) is quadratic Lagrangian."
- N01 — repaired: "Construct the quotient (proposed name `FiniteQuadraticWittGroup`)"; §1.2 says it uses that proposed name.
- N02 — repaired: `Metabolic.lean` and `GaussSum.lean` are given with their full paths and the names with the namespace `TauCeti.FiniteQuadraticModule`.
- N03 — no longer applies: at the present open heads no second pull request adds the same section id to BraidedFusionAndModularData.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `WittEquivalent` (definition) | A=B=0; A=(ℤ/2, x²/4), B=0; A=(ℤ/2, x²/4)², B=0 | trivial quotients: true; q(1)=1/4≠0, orders 2≠1: false; q(1,1)=1/2, no isotropic vector, 4≠1: false | native `IsIsotropic` is `∀ x ∈ H, quadratic x = 0`, so the bilinear-isotropy variant (which would give true in the third) is excluded | none |
| `maximal_isotropic_quotients_isometric` | A=(ℤ/3, x²/3)⊕(ℤ/3, −x²/3) | isotropic vectors x²=y²: two maximal subgroups y=x, y=−x, each of order 3=√9; both quotients of order 1 | true; DGNO Lemma A.31 (DGNO line 3794) read with its proof | none |
| `wittEquivalent_trans` | A as above, B=0, C=(ℤ/2, x²/4)⊕(ℤ/2, −x²/4) | A∼B by y=x; B∼C by the diagonal, q(1,1)=0; A∼C by both, orders 1=1 | true; DGNO Lemmas A.31–A.32 | none |
| `wittEquivalent_iff_isMetabolic` | A=B=(ℤ/2, x²/4); A=(ℤ/2, x²/4), B=0; A=(ℤ/2, x²/4), B=(ℤ/2, 3x²/4) | true/true (diagonal q=1/4−1/4=0, 2²=4); false/false (order 2 not a square); false/false (1/4≠3/4; A⊕(−B) has q values 1/4, 1/4, 1/2) | true in both directions; in the third `A.prod B` without `neg` would be metabolic, so the sign is tested | C01 (locator only) |
| 0.1 Check, diagonal of A⊕(−A) | A nondegenerate; A=ℤ/2, q=0 | Δ⊥=Δ; resp. Δ⊥ of order 4 | true as now stated | none |
| 2.2 definition of a finite metric group | DGNO §2.11.1, Definitions 2.38, 2.40; ConcreteFusionCategories §2.1 | q(g⁻¹)=q(g), b bimultiplicative, nondegenerate; §2.1 has q(−a)=q(a), b_q a symmetric bicharacter | agrees with both; ℤ/2 with Q(n)=(−1)ⁿ is pre-metric, not metric (B trivial) | none |

The rows for the untouched statements stand as in the previous review, of `772865c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | IntegralLattices 1G/1H | yes, on main | yes: carriers, `primaryDecomposition`, native `gaussSign`; its scope table names this roadmap as successor | no reverse edge |
| 2.2 | ConcreteFusionCategories §2.1 | yes, on main | yes: pre-metric group `(A, q)`, q(−a)=q(a), bicharacter b_q | terminology only, as the scope section says |
| 2.2, Scope | BraidedFusionWittAndCores §3.2 | yes, in this pull request | consumer; its *Needs:* cite §§1.1, 2.1–2.2 here | not a supplier |

- Source locators checked against the text: 8 (DGNO §§2.11.1–2.11.3 with Definitions 2.38 and 2.40, Remark 2.37(i), §A.7.1, Lemmas A.31, A.32, A.35, Definition A.33, Remark A.34), all at the changed passages; two misattributed (C01).
- Library declarations opened at the pin: `IsIsotropic`, `IsLagrangian`, `neg`, `prod` (Quadratic/Basic.lean), `orthogonalQuotient` (Quadratic/Quotient.lean), `IsMetabolic` (Metabolic.lean), `FiniteBilinearModule.IsLagrangian` (H equal to its orthogonal complement). No Witt-equivalence, anisotropic or maximal-isotropic declaration for finite quadratic modules exists at the pin.
- Elaborated types of the 4 declarations compared with the README: all binders explicit, no section variables, nondegeneracy present on each theorem as §§0.1 and 1.1 state.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`, `aesop`) on the three theorems: none closes; no padding.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the pull request's own roadmap folders.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: 5 passages (the §2.2 definition and four docstrings) compared with 1 source (DGNO), none shared; largest share DGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 244) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
