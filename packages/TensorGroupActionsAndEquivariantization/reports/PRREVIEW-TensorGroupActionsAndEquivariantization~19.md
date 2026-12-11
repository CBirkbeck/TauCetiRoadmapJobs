# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at c98b15f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 111 lines changed since `f2c3a28`. The new corollary of 3.2 (if the marked Rep_k(G) is the whole transparent centre D′, then D_G is a nondegenerate braided fusion category) is true and its route through [DGNO] Proposition 4.56(i), (iii), (iv) was read in the source and checked on five instances; the rewording of Layer 4 and of the reference entry repairs both small corrections of the previous review, and the description now describes the change. No finding: accepted, with two format notes, none blocking. One licence question is left for a human.

## N01 — The new corollary of 3.2 is one direction of a stated result of [DGNO], which the text does not cite

[DGNO] Corollary 4.31(i) states, for a braided fusion D over E=Rep(G) (that is, E⊆D′), that the de-equivariantization is nondegenerate if and only if D′=E. The paragraph added to 3.2 (lines 311–327) proves the "if" direction through Proposition 4.56 and shows by the example Rep_k(G)⊂Rep_k(G×K) that the equality cannot be dropped. Adding "[DGNO] Corollary 4.31(i)" to the needs line would give a reader the direct locator; the text could then also state the converse, which the same corollary supplies.

## N02 — Wording in the changed passages

In 3.2 (line 311) "E" is used without being introduced: say "E, the image of the marked embedding". The reference entry for the external Lean repository (lines 630–655) still describes the state of the work: "maintained source", "Secondary proof provenance", "These read declarations", "in this roadmap amendment", "If code is later adapted"; so do "the existing finite-dimensional representation carrier" (line 469) and "the existing de-equivariantization … constructions" (line 334). A reader a year on cannot place these; the facts they carry (what that repository proves at the named commit, and that the constructions are those of 2.1–2.2) can be said without them.

## Previous findings

- The previous report (of `f2c3a28`) had no finding R01, R02, …; its small corrections and format notes are accounted for here.
- C01 — repaired: the description now opens "Revises the roadmap on main. Adds to §3.2 the grading support H …", names the two new sections of Layer 4, the supplier sections, and says no section is removed and `Suggested.lean` is unchanged.
- C02 — repaired: Layer 4 now reads "specified strong rationality and positivity conditions on A … This roadmap neither states nor derives those extra predicates"; the undefined identifiers are gone from the layer.
- N01 — partly repaired: the declaration names and "maintained"/"Acceptance" wording left Layer 4 for the reference entry, which now lists TannakianAlgebra; residue is N02 above.
- N02 — repaired: Ord(V) is introduced, the Schur hypotheses are "End(M_i)=ℂ and pairwise non-isomorphism of the simple M_i", and the regular algebra is over a field k with |G| invertible only for the normalised projection.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.2 new: E=D′ ⇒ D_G nondegenerate braided fusion | G={1}; D=Rep(S₃), G=S₃; D=C₀⊠Rep(G) | D_G=D with D′=Vec; D_G=Vec (FPdim 6/6=1); D_G=C₀, C₀′=Vec | true; DGNO Cor. 4.31(i), line 2057; 4.56(iii) and proof, lines 2604, 2622 | N01 |
| 3.2 new: D′∩E=E=Rep(G/H) forces H={1} | G=S₃, H=A₃ and H=S₃ | Rep(S₃/A₃) has 2 simples, Rep(S₃/S₃) has 1, Rep(S₃) has 3; equality only for H={1} (regular representation faithful) | true; DGNO 4.56(iv), line 2605 | none |
| 3.2 new: neutral component via 4.56(i), E central ⇒ E′=D | D=C₀⊠Rep(G) | E′=D, C₁=E′_G=D_G=C₀, whole quotient neutral | true; line 2601 | none |
| 3.2 new: equality needed; Rep(G)⊂Rep(G×K) | G=C₂, K=C₂ | D′=Rep(C₂×C₂)≠E; D_G=Rep(C₂), transparent centre Rep(C₂)≠Vec; support H={1} since E⊆D′ | true (negative control) | none |
| 3.2 new: "trivial support is not a faithful grading", against the older iff of 3.2 | D=Rep(S₃) | D degenerate, grading not faithful, (D_G)_e=Vec nondegenerate: 4.56(ii) gives "D nondegenerate" false on both sides | consistent | none |
| Layer 4: m_i=dim Hom(M_i,A) under Schur and pairwise non-isomorphism | A=M₁²⊕M₂; A=M⊕M with two labels | dim Hom(M₁,A)=2=m₁, dim Hom(M₂,A)=1=m₂; two labels: Hom dimension 2 against m=1 each, excluded by the hypothesis | true | none |
| Regular algebra over k: `(Σ_h R_h)f=(Σ_y f(y))·1`, haploid, projection when \|G\| invertible | G=C₂ over 𝔽₂ and over ℚ | 𝔽₂: sum is (f(e)+f(g))·1, L-invariants are the constants (dim 1), \|G\|=0 so no normalisation; ℚ: half the sum is the idempotent onto constants | true as conditioned | none |

Rows for untouched statements stand as in the previous review, of `f2c3a28`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | BraidedFusionAndModularData §0.1 | yes, on main | yes | D′, symmetry of centralization, reversal of inclusions, the transparent centre |
| 3.2 | BraidedFusionAndModularData §0.2 | yes, on main | yes | central functor and comparison with C′ (unchanged use) |
| 3.2 | BraidedFusionAndModularData §1.2 | yes, on main | yes | nondegeneracy as C′≃Vec_k over algebraically closed characteristic-zero k, the hypothesis the new paragraph states |
| Layer 4, canonical correspondence | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes, on main (label 1.1) | yes | ordinary modules; Ord(V) now names this category |
| Layer 4, canonical correspondence | VertexOperatorAlgebrasAndTensorCategories §1.6 | yes, on main | yes | ordinary intertwining operators |
| Layer 4, canonical correspondence | VertexOperatorAlgebrasAndTensorCategories Layers 8–9, Layer 10 | yes, on main | yes | analytic transport, braided coherence, duality and ribbon data |
| Layer 4, table | VertexOperatorAlgebrasAndTensorCategories §§10.0b, 10.2, 10.3 | yes, on main | yes | `S_00≠0`, twist, `S_ab=S_00 H_ab` (lines unchanged) |

- Source locators checked against the text: 5 ([DGNO] Proposition 4.56(i), (iii), (iv), the last line of its proof, Corollary 4.31(i)). Of the seeded sample only 3.2 lies in the change.
- Cross-roadmap citations resolved: 7 rows above, each on main; the open revision of VertexOperatorAlgebrasAndTensorCategories that the description names keeps these ids.
- Library declarations opened: none (the change names none; `Suggested.lean` is unchanged and declares nothing, so there is no one-tactic probe and no signature comparison).
- Record: 5 layers at the merge base, 5 at the head; no heading removed or retitled; nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description read against this head; no sentence contradicted, no change left unstated.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (the nondegeneracy of the quotient by the full transparent centre is stated by no other roadmap on main; FusionExtensionsAndBrauerPicard hands de-equivariantization to this roadmap). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 2 sources ([DGNO], [HKL]), none shared (longest common run two words); largest share [EGNO], 11 of 29 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 2–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository (moved there from Layer 4, same claims): not reopened this round; the previous review read six of its files and did not read the MainTannakian consumers.
- The description's statement about a hosted build: not checkable from the head.
- [EGNO] locators of 3.2 (Proposition 8.23.8, Theorem 8.24.3): in untouched lines, not reread for this change.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry (README lines 630–655) lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as proof material and names six files and five declarations; README and description now both say no code is adapted.
