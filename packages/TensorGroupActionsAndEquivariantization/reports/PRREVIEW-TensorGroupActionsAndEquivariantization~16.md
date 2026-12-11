# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 57475c0)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 102 changed lines since `ef114a9`. Checked: the new support clause of 3.2 against [DGNO] Proposition 4.56, the new Layer 4 section (its table, the regular-algebra paragraph, every citation of VertexOperatorAlgebrasAndTensorCategories), the changed supplier and reference entries, the dependency direction and the elaboration. Three findings: the new regular-algebra paragraph fixes the opposite left/right convention to the one 2.2, the worked example and [DGNO] use, while claiming to be the algebra of those constructions; the table plans again the comparison `S = S_00 H` that VertexOperatorAlgebrasAndTensorCategories §10.3 owns; and the first table row is a target whose source object is nowhere defined. Two small corrections and three format notes; one licence question is left for a human.

## R01 (P2) — The new regular-algebra paragraph swaps the two translation actions relative to 2.2, so "the regular algebra used in the tensor constructions" is not the one 2.1–2.2 use

An implementer now has two incompatible conventions for the same object. Section 2.2 (line 256) says right translations of Fun(G,k) induce the action on D_G, and the worked example (lines 419–421) builds T_g from `r_g(f)(x)=f(xg)`; that is the convention of [DGNO] §4.1.4 and §4.2.4, where left translations make A an object of Rep(G) and right translations act on it as an algebra in Rep(G) (DGNO lines 1609–1617, 1878–1887). The new paragraph (lines 373–376) fixes the reverse: `R_h` is the structural action and `L_g` the algebra action, and line 388 says "This is the regular algebra used in the tensor constructions". With R structural, the `r_g` of 2.2 is not a morphism of Rep(G) for non-abelian G: `(R_h r_g f)(x)=f(xhg)` and `(r_g R_h f)(x)=f(xgh)`, which differ on S₃ for g=(12), h=(123), f the indicator of a point. The identities of the paragraph are themselves correct (`R_gR_h=R_gh`, `L_gL_h=L_gh`, `Σ_g L_g f = (Σ_y f(y))·1`, constants are the R-invariants).

Smallest change: exchange the roles in the paragraph, structural action `L_g`, algebra action `R_h`, with `(Σ_h R_h)f = (Σ_y f(y))·1` (equally true: `Σ_h f(xh)=Σ_y f(y)`); or keep it and state the comparison instead of leaving it conditional: `f ↦ f∘inv` is an algebra automorphism with `inv* L_g = R_g inv*`, so it carries the pair (structure L, action R) of 2.2 to (structure R, action L). In the same paragraph the ambient category is written C (`Rep_ℂ(G)→Z(C)`), where 2.1 calls it D and reserves C for the category with the G-action.

## R02 (P2) — The table row "Analytic/categorical matrices" plans `S = S_00 H`, which VertexOperatorAlgebrasAndTensorCategories §10.3 already owns

Line 366 says "prove S=S_00 H for the actual categorical Hopf-link matrix H" under a section that calls its rows "mathematical targets". VertexOperatorAlgebrasAndTensorCategories §10.3 on main has this as its own target ("prove S_ab=S_00 H_ab in those conventions, with S_00≠0 from 10.0b"), under Huang's hypotheses, and BraidedFusionAndModularData ("Relation to VertexOperatorAlgebrasAndTensorCategories") records that roadmap as the owner of the normalized Hopf-link comparison. The row also drops the hypotheses: "the same finite irreducible family" is not Huang's theorem's hypothesis set (simple, `V_n=0` for n<0, `V_0=ℂ1`, `V′≅V`, complete reducibility of ℕ-gradable weak modules, C₂-cofiniteness). Two roadmaps would own one statement, one of them without its hypotheses.

Smallest change: in that row replace "prove … and identify …" by a citation: the comparison `S_ab=S_00 H_ab` and `S_00≠0` are those of VertexOperatorAlgebrasAndTensorCategories §§10.0b and 10.3 under that roadmap's ordinary headline hypotheses, and the twist is that of §10.2; keep the remark that the character T carries the extra scalar `exp(−2πi c/24)`.

## R03 (P2) — The row "Structural/ribbon model" is a target whose source object the README never defines

The target (line 365) is "a specified tensor equivalence to the actual ordinary-module category", but the category it starts from is nowhere given: "structural or numerical model" (line 352), "the exact model hypotheses" (line 365), "numerical-datum realization" (line 368) and "niceness" (line 537) are not defined in this README, in VertexOperatorAlgebrasAndTensorCategories, or in the literature cited; they refer to constructions of the external Lean repository named in the references. A reader holding only the roadmap cannot write the statement: no source, no hypotheses, and so no way to decide whether the equivalence exists.

Smallest change: either define the model as mathematics (the data it is built from and its hypotheses, for instance which Zhu-algebra or modular data and which rigidity and duality assumptions) and state the equivalence with them; or drop the row as a target and keep its content as the boundary sentence already at lines 352–354 (a separately built category is not the module category until an equivalence preserving braiding, duals and pivotal structure is proved).

## C01 — The description calls the [DGNO] Proposition 4.56(iv) clause "restored" and the title calls the scope "preserved"; `main` never had it

The description says "the restored DGNO4.56(iv) support clause are retained". The README at the merge base cites Proposition 4.56(i)–(ii) only and has no support subgroup; this pull request adds the clause to 3.2 and adds one heading in Layer 4 ("Canonical VOA correspondence and exact transport targets"). Text that would be right: "Adds to 3.2 the support subgroup H of the grading and `D′ ∩ Rep(G) = Rep(G/H)` ([DGNO] Proposition 4.56(iv)); adds one section to Layer 4." The sentence "This validates the README submission, not the …" also appears twice.

## C02 — Layer 4 says formal fields "belong to" VertexOperatorAlgebrasAndTensorCategories, whose own scope gives them to AffineLieAlgebras

Line 333–336 lists "Formal fields, intertwining operators, analytic convergence, parallel transport" as belonging to VertexOperatorAlgebrasAndTensorCategories §§1.1/1.6, 5.1–5.3 and Layers 8–10. That roadmap's Scope and ownership says AffineLieAlgebras owns generic formal fields; the sections now cited (modules, intertwiners, graded traces, analytic transport, coherence, rigidity) do not state them. Drop "Formal fields" from the list, or say they reach Layer 4 through that roadmap's Layer 0.

## N01 — The reference entry links the supplier's README at a fixed commit

Line 526 links VertexOperatorAlgebrasAndTensorCategories through a commit-pinned URL; the section numbers it quotes will be read against a text that no longer changes with the roadmap. Name the roadmap and its sections, or link the path on main.

## N02 — Several new sentences describe the state of the work rather than the mathematics

"maintained Lean_VOA is secondary proof provenance" in the opening summary (line 25), "keep their existing ownership" (26), "remain owned here" (392), "are the remaining obligations" (398), "The roadmap on main is … not evidence that every target is already proved" (494). A reader a year on cannot place "remaining" or "existing"; the provenance entry in the references already carries the information.

## N03 — Spaces are missing after several labels in the new text

"Layers8–10", "Layer10", "Layers5/8–10", "Layer4", "Layer2", "of0.3", "of0.1–0.2", "of0.4", "label0", "HKL3.2/3.4/3.5", "commit30ad…", "Apache2.0".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.2: support H normal, `D′∩Rep(G)=Rep(G/H)` | D=Rep(G); D=Z(Vec_G); DGNO 4.56(iv) | D_G=Vec: H={e}, D′∩E=Rep(G)=Rep(G/{e}). D_G=Vec_G: H=G, D′=Vec=Rep(G/G) | true; matches DGNO line 2605 | none |
| 3.2: faithful iff intersection is Vec; not enough for nondegeneracy | D=Z(Vec_G)⊠sVec | grading faithful, D′∩E=Vec, D′=sVec≠Vec | true | none |
| 3.2: neutral component and nondegeneracy criterion (cited by the new clause) | DGNO 4.56(i),(ii) | C_1=E′_G; D nondegenerate iff C_1 nondegenerate and grading faithful | true, lines 2601–2603 | none |
| Regular algebra: `R_gR_h=R_gh`, `L_gL_h=L_gh`, commute | direct | `(R_gR_hf)(x)=f(xgh)`; `(L_gL_hf)(x)=f(h⁻¹g⁻¹x)`; both orders give `f(g⁻¹xh)` | true | none |
| Regular algebra: `(Σ_g L_g)f=(Σ_y f(y))·1`, haploid | direct | `Σ_g f(g⁻¹x)=Σ_y f(y)` for every x; R-invariants = constants, dimension 1 | true | none |
| Regular algebra is "the one used in the tensor constructions" | S₃, g=(12), h=(123), 2.2 and DGNO §4.1.4 | 2.2: structure L, action R; here structure R, action L; `r_g` not R-equivariant: `f(xhg)≠f(xgh)` | conflict | R01 |
| Table: `S=S_00 H`, twist `exp(2πi h_i)`, character T | supplier §§5.2, 10.0b, 10.2–10.3 | Z_W uses `q^(L(0)−c/24)`: T_ii=`exp(2πi(h_i−c/24))`; twist `exp(2πi h_i)`; ratio `exp(−2πi c/24)` | true; owned by supplier §10.3 | R02 |
| Table: structural/ribbon model equivalence | searched README, supplier, sources for a definition of the model | none found; source category and hypotheses absent | not statable | R03 |
| Layer 4: HKL 3.2 "own stated hypotheses above" | HKL Theorem 3.2 | simple; completely reducible; weights nonnegative real; W(0)≠0 iff vacuum; dim V(0)=1; vertex tensor structure assumed: six of six in the README | true, HKL lines 334–345 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes | yes | centralizers, intersections, transparent centre and nondegeneracy |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes | yes | ordinary modules and their maps |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §1.6 | yes | yes | ordinary intertwining operators |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§5.1–5.3 | yes | yes | graded traces with `L(0)−c/24`, SL₂(ℤ) matrices; formal fields are not there (C02) |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories Layers 8–9 | yes | yes | P(z) products, parallel transport, braided coherence |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories Layer 10, §10.0b | yes | yes | `S_0d≠0`, duality |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§10.2–10.3 | yes | yes | twist, and `S_ab=S_00 H_ab` as that roadmap's own target (R02) |

- Source locators checked against the text: 5 ([DGNO] Proposition 4.56(i), (ii), (iv); [DGNO] §4.1.4 and §4.2.4; [HKL] Theorem 3.2). Of the seeded sample only 3.2 lies in the change.
- Cross-roadmap citations resolved on main: 7 (table above).
- Library declarations opened: none; the change names no new declaration and `Suggested.lean` is unchanged (no declaration, so no one-tactic probe and no signature check).
- Record: 5 layers at the merge base, 5 at the head; no layer, section or item removed or retitled; one heading added.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: no error, no warning.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Downstream use: the HKL comparison of Layer 4, 4 clauses: V-module category and intertwiners → supplier §§1.1, 1.6; vertex tensor structure → supplier Layers 8–9; haploid commutative algebra with trivial twist, local modules → 0.3; group action transport → 0.1–0.2, 0.4.
- Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData, and VertexOperatorAlgebrasAndTensorCategories; shared object: the comparison `S=S_00 H`, owner VertexOperatorAlgebrasAndTensorCategories §10.3 (R02). The HKL extension correspondence is stated by no other roadmap on main. The open roadmaps closest in vocabulary (QuantumGroupModularData, PivotalSpherical revisions) were not among the heads available to read: ownership against them was not checked.

Source independence: changed passages only; 5 passages compared with 2 sources ([DGNO], [HKL]), none shared (longest common run four words, "is a normal subgroup"); largest share [EGNO], 11 of 29 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 2–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [DGNO], [HKL] as read.

## Not verifiable

- The claims of the reference entry about what the files of the external Lean repository prove or assume: the five named files exist at the cited commit, their contents were not read.
- [EGNO] locators of 3.2 (Proposition 8.23.8, Theorem 8.24.3): in untouched lines, not reread for this change.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the README (references, lines 529–540) names `jcguu95/Lean_VOA`, a fork of `Fedor-Popov/Lean_VOA` under Apache 2.0, as proof material to adapt, with attribution to Fedor K. Popov. Whether adapted code may enter under the project's licence is yours to decide.
