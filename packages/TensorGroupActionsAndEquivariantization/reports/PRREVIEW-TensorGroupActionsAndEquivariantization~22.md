# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at b841787)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 347 changed lines since `ef114a9`. Every formula of the two new sections was recomputed: the Hopf structure on the smash algebra and the equivalence `Rep_fd(H#k[G]) ≃ Rep_fd(H)^G` of 1.1a, and the crossed factor identities, the coherence η, the equivalence `Rep_fd(E) ≃ Rep_fd(N)^Q`, the change of section and the C₂⊂C₄ control of 1.1b; all hold, with the direction of η that the Conventions fix. The converse added to 3.2 and the locator of 1.1b were read in [DGNO] and [EGNO], and the six supplier citations of 1.1a resolve on main. No finding: accepted, with three small corrections and one format note, none blocking. One licence question is left for a human.

## C01 — The title and description do not say what the pull request changes against main

A reader of the pull request cannot tell that it revises a roadmap on main, which sections it adds, or which suppliers are new. The title names only "VOA/HKL transport and grading-support interfaces", while the largest additions are §§1.1a and 1.1b. The description says "The existing marked-image definition of E and DGNO Corollary4.31(i) comparison/converse remain intact", but against main these are additions of this pull request (main's 3.2 has neither E nor the corollary). It names HopfologicalAlgebra but not the other two new suppliers, and "native adapters remain UNRUN" refers to nothing in the folder.

Text that would be right: "Revises the roadmap on main; no section is removed or renumbered. Adds §1.1a (Hopf automorphism actions and the smash algebra) and §1.1b (finite normal extensions with nontrivial coherence); adds to §3.2 the grading support H, the full-centre corollary and its converse ([DGNO] Corollary 4.31(i)); adds to Layer 4 the sections on canonical VOA correspondence and on same-extension comparisons. New suppliers: HopfologicalAlgebra §§2.1, 3.1, QuantumGroups §8.5, HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2. README only; `Suggested.lean` is unchanged."

## C02 — The three new suppliers of 1.1a are named neither on its needs line nor in the supplier contracts

An implementer who reads the needs line of 1.1a (line 261) finds "the existing Hopf module tensor/dual suppliers above" and must search the body for which sections are meant; the section `## Exact supplier contracts` and the Summary list no Hopf supplier at all. The body cites HopfologicalAlgebra §3.1 and §2.1, QuantumGroups §8.5 and HopfBraidingAndDoubles §§0.1, 1.1, 2.2 (lines 219, 237, 252). The pivot `u v^-1` used on line 251 is stated in HopfBraidingAndDoubles §2.1 ("`g=u v⁻¹` is grouplike and implements `S²`"), which is not among the cited sections.

Name them item by item on the needs line (HopfologicalAlgebra §§2.1, 3.1; QuantumGroups §8.5; HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2) and add a `### From …` entry for them in the supplier contracts.

## C03 — Sections 1.1a and 1.1b work "over any field", but rest on 0.1 and 1.1, which the Conventions state over an algebraically closed field

Section 1.1a says "This basic specialization works over any field" (line 210) and 1.1b "The equivalence over any field uses no semisimplicity" (line 301); both need "0.1/1.1". The Conventions (line 35) say "General action and abelian-category constructions are over an algebraically closed field k". An implementer who builds 0.1 and the category C^G of 1.1 as the Conventions read cannot instantiate them at Rep_fd(N) over ℚ or 𝔽_p. The mathematics is not in doubt: the action, the category of equivariant objects and its tensor product use no property of k, and both equivalences were checked without one. Say in the Conventions (or in the two needs lines) that 0.1 and the abelian and tensor constructions of 1.1 are stated over an arbitrary field, algebraic closure entering with End_C(1)=k, FP dimensions and the fusion results.

## N01 — Wording of the new sections

Line 234 reads "and1#g" (a space is missing). The new sections use capitals for emphasis ("SAME", "EXISTING") and describe the state of the work rather than the mathematics: "the existing smash algebra" in the heading and text of 1.1a, "No second smash-product construction is added", "it is not a claim that a numbered EGNO theorem already states this whole comparison". The facts can be said timelessly: "the smash algebra of HopfologicalAlgebra §3.1", "[EGNO] §4.15 gives the action formalism; the comparison is proved here". The label "**Controls.**" stands where the house label is "**Checks.**".

## Previous findings

- The previous report (of `c98b15f`) had no finding; its two format notes are accounted for here.
- N01 (the corollary of 3.2 is one direction of [DGNO] Corollary 4.31(i)) — repaired: 3.2 now reads "Prove conversely that nondegeneracy of D_G implies D′=E, as in [DGNO] Corollary 4.31(i)", and the needs line cites the corollary.
- N02 (wording) — repaired: "Let E be the image of the marked Rep_k(G) embedding" introduces E; the reference entry now reads "Additional proof source", "These declarations at the cited commit", "No external code is adapted in this roadmap"; "the existing" left the regular-algebra paragraph and the examples of 3.2. The same kind of wording returns in the new 1.1a (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1a: `T_g T_l=T_(gl)` with `π_g(h)=π(φ_(g^-1)h)` | general g, l | action on T_g(T_l V) is π(φ_(l^-1)φ_(g^-1)h)=π(φ_((gl)^-1)h) | true | none |
| 1.1a: equivariance `u_g π(h)=π(φ_g(h))u_g` | H-linearity of u_g:T_g V→V | u_g π(φ_(g^-1)h)=π(h)u_g; substitute h→φ_g(h) | true, orientation as stated | none |
| 1.1a: antipode `S(h#g)=φ_(g^-1)(S_H h)#g^-1`, two products | general h, g | (h_1#g)(φ_(g^-1)S h_2#g^-1)=h_1 S h_2#e; (φ_(g^-1)S h_1#g^-1)(h_2#g)=φ_(g^-1)(S(h_1)h_2)#e; both ε(h)1#e | true | none |
| 1.1a: `(h#g)v=π(h)u_g v` is a module; controls | general; C₂ on k[C₃] by inversion; H=k, G=C_p, char p | π(h)u_g π(a)u_l=π(hφ_g(a))u_(gl); k[C₃]#k[C₂]=k[S₃], dim 6; k[C_p] not semisimple, equivalence holds | true | C03 |
| 1.1a: R invariant ⇒ same braiding; v not preserved by R-invariance | H=k[C₂×C₂], R=1⊗1, swap automorphism | (1#g)⊗(1#g) conjugates R to (φ_g⊗φ_g)R=R; u=1, ribbon v=a is sent to b≠a | true | C02 |
| 1.1b: `φ_qφ_r=Ad(c_qr)φ_(qr)`, cocycle identity | group words | s_q s_r=c_qr s_(qr); both sides of the cocycle identity equal s_q s_r s_t s_(qrt)^-1 | true | none |
| 1.1b: η=π(d_qr) is N-linear; triple coherence | group words | d_qr(s_q s_r)^-1 n s_q s_r=s_(qr)^-1 n s_(qr) d_qr; both composites s_(qrt)^-1 s_q s_r s_t | true | none |
| 1.1b: `u_q u_r=π(c_qr)u_(qr)` from Conventions' u_g T_g(u_h)=u_(gh)η | general | u_(qr)π(d_qr)=π(φ_(qr)d_qr)u_(qr)=π(c_qr)u_(qr); ρ(s_q)ρ(s_r)=ρ(c_qr)ρ(s_(qr)) | true, direction agrees with Conventions | none |
| 1.1b: `Rep_fd(E)≃Rep_fd(N)^Q`, product formula | general; N={e}; Q={e} | π(n)u_qπ(m)u_r=π(nφ_q(m)c_qr)u_(qr); N={e}: Rep(E)=Vec^E; Q={e}: identity | true; [EGNO] Exercise 4.15.3, line 4614, printed p. 86 | C03 |
| 1.1b: change of section | s′=b s | c′_qr=b_qφ_q(b_r)c_qr b_(qr)^-1; intertwiner x with x s_q^-1 b_q^-1 n b_q s_q=s_q^-1 n s_q x is φ_q^-1(b_q); u′_q=π(b_q)u_q | true | none |
| 1.1b: non-split control C₂⊂C₄ | s_q=a, π(a²)=−1 | φ trivial, c_(q,q)=d_(q,q)=a², u_q²=−1, u_q=±i; strict action would force u_q²=1 | true | none |
| 3.2: H normal, D′∩E=Rep(G/H); converse of the full-centre corollary | D=Rep(S₃)=E; Rep(C₂)⊂Rep(C₂×C₂) | D_G=Vec, H={1}, D′∩E=Rep(S₃); second: D_G=Rep(C₂) degenerate and D′≠E | true; [DGNO] Proposition 4.56(iv), line 2605; Corollary 4.31(i), line 2057 | none |
| Layer 4: `Σ_g ρ(g)=\|ker ρ\| Σ_(γ∈Γ) γ` | G=C₄ acting through C₂ | sum is 2(1+γ); normalised (1+γ)/2 on both sides | true | none |
| Layer 4: `m_z(u⊠v)=Y_A(u,z)v`, `m_z=T_γ ≫ m` | source read | [HKL] (3.13)–(3.14), lines 439, 457: μ_z=μ∘T_γ, first T_γ | agrees | none |
| Layer 4: m_i=dim Hom(M_i,A) under Schur and pairwise non-isomorphism | A=M₁²⊕M₂; A=M⊕M with two labels | 2 and 1; repeated label gives Hom dimension 2 against m=1, excluded by aggregation | true | none |
| Regular algebra: L, R laws, `(Σ_h R_h)f=(Σ_y f(y))·1`, `I*L_g=R_g I*` | G=C₂ over 𝔽₂ and ℚ; general | L_gL_h f(x)=f(h⁻¹g⁻¹x); Σ_h f(xh)=Σ_y f(y); (L_g f)(x⁻¹)=f((xg)⁻¹); 𝔽₂: no normalisation | true as conditioned | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SheafTheoreticSmithTheory §7.3 | yes, on main | yes | objects E with u_γ:γE→E, unit law and cocycle law through the action's composition isomorphism, morphisms commuting with every u_γ, for a discrete group acting coherently on an additive category; a finite G is covered, and its S₃ Check uses the ordered product |
| 1.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5 | yes, on main | yes | §0.1 projective generator and covers (enough projectives), §0.2 exact tensoring, §0.3 adjoints of exact functors, §0.5 regular element `R_C`, `FPdim(C)=Σ FPdim(S_i)FPdim(P_i)` and `FPdim(I(X))` for a surjective functor, as used for `FPdim(C^G)=|G|FPdim(C)` |
| 1.1a | HopfologicalAlgebra §3.1 | yes, on main | yes | smash product, universal property, compatible modules; its check `(1#g)(x#1)=−x#g` fixes the same multiplication convention |
| 1.1a | HopfologicalAlgebra §2.1 | yes, on main | yes | monoidal category of all H-modules, needs only a bialgebra |
| 1.1a | QuantumGroups §8.5 | yes, on main | yes | finite Hopf-module category of any Hopf algebra over a field, tensor and duals |
| 1.1a | HopfBraidingAndDoubles §0.1 | yes, on main | yes | tensor and rigid comparisons |
| 1.1a | HopfBraidingAndDoubles §1.1 | yes, on main | yes | R-matrix and braiding on modules |
| 1.1a | HopfBraidingAndDoubles §2.2 | yes, on main | partly | twist is the action of v⁻¹; the pivot u v⁻¹ is in its §2.1 (C02) |
| 1.1b | CohomologyOfGroups (named as not used) | yes, on main | n/a | cited only to say its abelian factor sets do not replace the crossed identities |
| 3.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, on main | yes | centralizers, nondegeneracy as C′≃Vec over algebraically closed characteristic-zero k |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§1.1, 1.6 | yes, on main (labels 1.1, 1.6) | yes | ordinary modules, intertwining operators |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§5.1–5.3, Layers 8–10 | yes, on main | yes | graded traces, analytic transport, coherence, ribbon data |
| Layer 4, table | VertexOperatorAlgebrasAndTensorCategories §§10.0b, 10.2, 10.3 | yes, on main (labels) | yes | S_00≠0, twist, S_ab=S_00 H_ab |

- Source locators checked against the text: 7 ([EGNO] Exercise 4.15.3 with its printed page 86 and Definition 4.15.1; [DGNO] Corollary 4.31(i), Proposition 4.56(i)–(iv); [HKL] (3.13)–(3.17), Remark 3.3, Theorems 3.4–3.5 located). Of the seeded sample, 1.1a, 1.1b, 1.1 (one added clause) and 3.2 lie in the change.
- Cross-roadmap citations resolved: 11 rows above, each on main; the open revision of VertexOperatorAlgebrasAndTensorCategories named in the description keeps the labels cited.
- Library declarations opened: none (the change names none). `Suggested.lean` is unchanged and declares nothing, so there is no one-tactic probe and no signature comparison; the new equivalences are not statable while no equivariantization carrier exists, which its docstring says.
- Record: 5 layers at the merge base, 5 at the head; 4 headings added, none removed or retitled; nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. None of the three new suppliers cites this roadmap.
- Duplication: no roadmap on main states a Hopf structure on `H#k[G]`, the equivalence with `Rep_fd(H)^G`, or `Rep(N)^(E/N)≃Rep(E)`; the smash algebra itself is cited from HopfologicalAlgebra §3.1, not restated.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (the last two hand equivariantization and coherent actions to this roadmap). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 3 sources ([EGNO], [DGNO], [HKL]), none shared (the exercise behind 1.1b is two sentences, the section about 120 lines of its own formulas); largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened this round (its wording changed, its claims did not).
- The description's statements about a hosted build and a "crossreview": not checkable from the head.
- [EGNO] §§5.2–5.3 and 8.11 behind the supplier sections of HopfBraidingAndDoubles: the supplier's own locators, not reread.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry (README lines 756–781) lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
