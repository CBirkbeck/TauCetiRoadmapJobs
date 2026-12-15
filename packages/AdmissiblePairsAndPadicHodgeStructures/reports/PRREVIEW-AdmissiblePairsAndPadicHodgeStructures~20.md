# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 37ab830)

**Verdict:** accepted

**Summary.** An incremental re-review of the 88 lines changed since `58e8cbd`: the seven supplier gaps the README still declared are gone. Three now cite sections that exist and state what is used (ReductiveGroups §§3.6 and 3A.8, PadicHodgeTheory §4.7), §2.7 states the rigidified BKF equivalence itself with a route, §4.2 claims for `B_dR` only what its argument proves, and two inputs are plain hypotheses. There is no finding. One small correction (a leftover sentence about gaps) and two format notes do not block; one fact is put to the human reviewers.

## C01 — The supplier contracts still announce gaps "below", and there are none

The opening paragraph of "Exact supplier contracts" ends "Every gap below is an independent supplier obligation, not a hypothesis silently inferred from a fixed-type period cell." After this change no gap follows it, and the two inputs that remain unproved (the arbitrary-field full-rank de Rham criterion of the Conventions, the basic uniformization of §12.4) are, in the README's own words, hypotheses and not supplier obligations; a reader looks for obligations that are not there. The sentence could read: "The arbitrary-field full-rank de Rham criterion of the Conventions and the basic uniformization of §12.4 are hypotheses of the statements that name them, not supplier contracts."

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKI line 1925" under §2.7 and "HKII line 2577; HKI line 2167" under §3.3 stand beside theorem and printed-page locators and can be deleted; 122 lines of the README carry such a reference. The passages this change adds cite by section and theorem only.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description already says so.

## Questions for the author

- Carried from the review of `58e8cbd`, §12.3 being unchanged: "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction" — does S contain the cusps? The conclusion needs one de Rham classical point only, so "every" could read "a". The README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The review of `58e8cbd` had no finding (no R-numbered point). Its other remarks:

- C01 (description silent on this folder) — repaired: the description now has a paragraph "In AdmissiblePairsAndPadicHodgeStructures no layer is divided, and text is also rewritten", naming the dropped supplier, §12.3's proof and each closed gap.
- C02 (seven inherited gaps) — repaired: no `gap:` token and no "must provide" line remains; three cite supplier sections, §2.7 and §4.2 settle two here, two are hypotheses. A leftover sentence is C01 above.
- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §1.1: b basic iff Ad(b) isoclinic of slope 0, via `ker(Ad)=Z(G)` | `G_m`, b=p; `GL_2`, b=diag(p,1); `G_a⋊G_m`, b=(0,p); disconnected `G_m⋊ℤ/2` | `G_m`: Ad trivial, slope 0, ν central. `GL_2`: slopes 1,0,0,−1, ν not central. `ax+b`: slopes 0,±1 on Lie, centre trivial. Disconnected: ker Ad=`G_m`, centre `μ_2` | Agree; connectedness, which §3.6 assumes and §1.1 has, is needed |
| §3.3 with PadicHodgeTheory §4.7 | K=Q_p-breve, `Q_p(1)`; Q_p with unramified characters u, u^a, a irrational | Strict: image `Z_p×`, open in `G_m(Q_p)`. Non-strict: image of dimension 1 in closure `G_m²`, not open | Agree: §3.3 assumes K strict and passes to F′ otherwise; crystalline implies Hodge–Tate |
| §5.2: stabilizer of v in `G×G_m` is the graph of `chi^-1`; quotient quasi-affine | `G_m` on a line, v=1; `SL_2` on Q_p², v=e1, H=B, chi=a | `G_m`: stabilizer {(g,g^-1)}, quotient `G_m`=V∖0. `SL_2×G_m`: stabilizer {(b,a(b)^-1)}, quotient A²∖0, quasi-affine and not affine | Agree with ReductiveGroups 3A.8 (affineness not asserted) and with §5.2's Acceptance |
| §2.7: rigidified BKF modules up to isogeny ≃ (E1,E2,alpha,beta) | Rank one (Tate objects); E2=O⊕O(1); scalar c≠1 on the unit | Rank one: one slope step, beta unique, one rigidification. O⊕O(1): unipotent radical `Hom(O,O(1))=H⁰(O(1))≠0`, `Hom(O(1),O)=0`, so splittings form a nontrivial torsor. c≠1: not the identity on the graded, excluded on both sides | Agree; "deleting beta changes the category" holds |
| §4.2: for `B_dR`, evaluation on affinoid perfectoid S fully faithful on `Λ[1/Fil^1]` | S=Spa(C), Λ=`B_dR+`; infinite disjoint union of points | Spa(C): sections `B_dR=B_dR+[1/ξ]`, End=`B_dR` on both sides. Infinite union: `∏B_dR(C_i)≠(∏B_dR+(C_i))[1/ξ]` | Agree on affinoids (quasi-compact, sections commute with the filtered colimit); fails without quasi-compactness, which the text assumes; §4.4's V are `L1[1/Fil^1]` |
| Conventions: arbitrary-field full-rank de Rham criterion; §6.4 | L=Q_p, X a point, T=`Q_p(1)`; T not de Rham; L strict | `Q_p(1)`: E of rank 1, one filtration jump, lattice `T⊗B_dR+`. Not de Rham: E not of full rank, premise fails. L strict: Liu–Zhu §1 fixes k finite over Q_p, so Theorem 3.9 does not apply | A hypothesis, stated as one in §6.4, Layers 11–12 and the summary; consistent with §6.4's Acceptance |

Rows for untouched statements stand as in the previous review, of `58e8cbd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1, Layer 1 Dependencies, contract | ReductiveGroups §3.6 | yes, at this head, `### 3.6 The kernel of the adjoint representation` | yes | connected affine finite type, characteristic zero, `ker(Ad)=Z(G)`; used over Q_p-breve |
| §3.3, Layer 3 Dependencies, contract | PadicHodgeTheory §4.7 | yes, at this head, `### 4.7 Open image over a field with algebraically closed residue field` | yes | Hodge–Tate representation, image open in the Q_p-points of its Zariski closure; G need not be connected |
| §5.2, Layer 5 Dependencies, contract | ReductiveGroups §3A.8 | yes, at this head, bold label 3A.8 | yes | smooth affine group over a field, scheme-theoretic vector stabilizer, quotient the orbit, quasi-affine |
| §2.7, Layer 2 Dependencies, contract | AInfCohomology §AI.2.1 | yes, on main and at this head | yes | structure theorem for finitely presented modules; gives a finite free module up to isogeny |
| §2.7 | AInfCohomology §AI.2.2 | yes | yes | BKF modules; "Crystalline-rigidified BKF modules" fixes the section `W(k)→A_inf` and the identity reduction, as §2.7 does |
| §2.7 | AInfCohomology §AI.2.3 | yes | yes | Fargues classification of finite free BKF modules by pairs (T,Ξ) |
| §2.7 | VectorBundlesAndIsocrystals §4.2, Geometric classification of vector bundles | yes, at this head | yes | classification on FF_C, used for E2 and its slope splitting |

- Source locators checked against the text: 4. HKI Theorem 5.1.6 on printed pp. 41–42 (HKI line 1925; its proof quotes the quadruple description from its reference [2]); HKII Definition 7.2.2 and Theorem 7.2.3, printed pp. 41–42 (HKII line 1904); LiuZhu Theorem 3.9, printed pp. 24–25 (LiuZhu line 1154), with k finite over Q_p (LiuZhu line 86); HKI Corollary 5.5.3's use in §3.3 unchanged.
- Seeded sample: 1.1, 2.7 and 6.4 fall in changed passages and were checked (rows above); the other twelve targets are untouched and stand as in earlier reviews.
- Cross-roadmap citations resolved: 7 (table above); the two "belongs with" sentences name layers that exist (PadicHodgeTheory Layer 7, PerfectoidShimuraVarieties Layer 3 "Hodge-type period maps and coefficients"; AInfCohomology Layer AI.2).
- Duplication: no other roadmap, on main or open, states the rigidified BKF equivalence, an observable-subgroup or vector-stabilizer quotient outside ReductiveGroups, or Serre's openness theorem outside PadicHodgeTheory §4.7.
- Against the merge base: 13 layers kept, none retitled; one supplier-contract heading removed (not a layer or item); `Suggested.lean` changes one docstring line and declares nothing.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 29 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; no declaration, so no one-tactic probe or `#check` comparison.
- Pull request text: title and the full description read against this head; its paragraph on this folder agrees with the head (VectorBundlesAndIsocrystals §§1.1, 2.1, 2.2, 4.1, 4.2, 6.1 are all cited; the supplier dropped, the two hypotheses and the narrowed §4.2 are stated). Changes outside the folder since `58e8cbd` are in PadicHodgeTheory and ReductiveGroups only, both the pull request's own.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object. The other open pull request changing this folder (#5417) merges cleanly.

Source independence: changed passages only; 3 passages (§2.7's statement and route, the Conventions paragraph on the de Rham criterion, §4.2's `B_dR` sentence) compared with 3 sources (HKI at Theorem 5.1.6, HKII at Theorem 7.2.3 and §2.3, LiuZhu at Theorem 3.9), none shared; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's tree-wide counts (48 unsectioned → 0, the unresolved and cycle counts) were not recomputed; no sentence about this folder depends on them.
- The reference HKI's proof of Theorem 5.1.6 relies on for the quadruple description (its [2], Theorem 3.19) was not read; §2.7 cites no locator in it and gives its own route, which was checked against the cited supplier sections.

## Source issues

- **Gap** in HKII at the proof of Theorem 7.2.3, printed p. 42: the source says de Rhamness over a p-adic field containing Q_p-breve follows from Liu–Zhu's Theorem 3.9(iv) at one classical point; it should supply that rigidity over such fields, since Liu–Zhu assume a finite extension of Q_p; affects the proof.

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
