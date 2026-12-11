# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at f2c3a28)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 186 changed lines since `ef114a9`. Checked: whether this head repairs the three findings, two small corrections and three format notes of the previous review (all three findings and both corrections are repaired in the README; the description is still out of step with the change); then the new support clause of 3.2 against [DGNO] Proposition 4.56, the two new sections of Layer 4 against [HKL] Theorem 3.2 with its proof, Remark 3.3 and Theorems 3.4–3.5, the averaging, multiplicity and regular-algebra identities by computation, every citation of VertexOperatorAlgebrasAndTensorCategories, the dependency direction and the elaboration. No finding remains: accepted, with two small corrections and two format notes, none blocking. One licence question is left for a human.

## C01 — The description calls the same-extension interface "existing"; on `main` there is none, and the description does not say what the change adds

The description opens "Refines the existing same-extension HKL interface with exact multiplicity and averaging conventions". The README on `main` has no such section: Layer 4 there is the two paragraphs on [HKL] Theorems 3.2/3.4/3.5 only. A reader of the description cannot tell that this pull request adds two sections to Layer 4 ("Canonical VOA correspondence and exact transport targets", "Same-extension field, grading and fixed-algebra comparisons"), adds to 3.2 the support subgroup of the grading with `D′ ∩ Rep(G) = Rep(G/H)` ([DGNO] Proposition 4.56(iv)), rewrites the supplier entry for VertexOperatorAlgebrasAndTensorCategories and adds two reference entries.

Text that would be right: "Revises the roadmap on main. Adds to 3.2 the support subgroup H of the grading and `D′ ∩ Rep(G) = Rep(G/H)`; adds two sections to Layer 4 (the transport targets along a specified equivalence, and the same-extension field, grading, fixed-algebra and regular-algebra comparisons); the supplier entry for VertexOperatorAlgebrasAndTensorCategories now names §§1.1, 1.6, 5.1–5.3 and Layers 8–10. No section is removed or renumbered; `Suggested.lean` is unchanged."

## C02 — "Nice", "StronglyRational" and "PseudoUnitary" are used in Layer 4 without a definition, so the comparison "match each field separately" cannot be stated for the first field

In the paragraph on the stronger extension record (lines 422–440) the target is to match, on the constructed extension, "Nice A, finite Γ, central-charge equality, fixed-VOA identification and an all-n graded multiplicity formula". The last four are defined by the three paragraphs before it. "Nice" is not defined in this README or in VertexOperatorAlgebrasAndTensorCategories, and neither are "StronglyRational" and "PseudoUnitary" (line 437); they are identifiers of the external Lean repository named in the references (its record does have exactly these five conjuncts: `Nice W ∧ Finite Γ ∧ W.centralCharge = V.centralCharge ∧ VOAIsomorphic V (orbifoldVOA Γ) ∧ ∀ n, …`). The README rightly says no preservation of these properties is claimed; a reader still cannot tell which properties are meant.

Smallest change: say in words what the predicate bundles (for instance: simple, of CFT type, self-contragredient, C₂-cofinite and rational, with whatever positivity condition "pseudo-unitary" stands for), or replace the three names by "the strong rationality and positivity conditions of that record, which this roadmap neither states nor derives".

## N01 — The new Layer 4 section describes the state of an external library and of the work, in a layer

"Refine the existing correspondence" (line 376), "The maintained HKLExtensionProperty" (422), "At the maintained pin … this qualification is not a source-wide absence claim" (427–436, eight declaration names of the external repository), "**Acceptance:** …" (442), "Keep the generic … DAG … unchanged" (445), "secondary proof provenance" (482). A reader a year on cannot place "existing", "maintained" or "selected"; the reference entry is the natural home for what that repository proves and assumes. One of the files so named, TannakianAlgebra, is missing from the reference entry's list of files (line 614).

## N02 — Three small points of wording in the new text

"Ord(V)" (line 353) is used once and not introduced (the sentence before calls it the ordinary V-module category). "Under the specified Schur/irredundancy hypotheses" (line 400) refers to hypotheses the text does not specify: `End(M_i)=ℂ` and the `M_i` pairwise non-isomorphic are presumably meant. The regular-algebra paragraph (line 450) is written for `Rep_ℂ(G)`, while 2.1–2.2, which it says it agrees with, are over k; its identities hold over any field and the normalised projection whenever |G| is invertible.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.2: support H normal, `D′∩Rep(G)=Rep(G/H)`; faithful iff intersection is Vec | D=Rep(G); D=Z(Vec_G); Z(Vec_G)⊠sVec | H={e}: Rep(G/H)=Rep(G)=D′. H=G: Vec. Third: H=G, intersection Vec, D′=sVec≠Vec | true; DGNO 4.56(iv), line 2605 | none |
| Layer 4: `m_z(u⊠_(P(z))v)=Y_A(u,z)v`, `m_z=T_γ ≫ m`, γ from z to 1 | HKL (3.13), (3.14) | (3.14): μ_z = μ∘T_γ, γ from z to 1 in the plane cut along the positive real line; (3.13) is z=1 | true, HKL lines 439, 457 | none |
| Layer 4: HKL 3.2 hypotheses; extra ones only for the unit | HKL Theorem 3.2, Remark 3.3 | six hypotheses as in the README; Remark 3.3: the five extra ones enter only in uniqueness of the unit | true, lines 334, 507 | none |
| Layer 4: `dim A_α=Σ m_i dim(M_i)_α`; `m_i=dim Hom(M_i,A)` only after aggregating | A=M⊕M with two labels, m=1,1 | dim Hom(M,A)=2, each label has m=1; aggregated m=2 | true; the caveat is needed | none |
| Layer 4: `Σ_g ρ(g)=\|ker ρ\| Σ_γ γ`, normalised averages agree | G=S₃, ρ=sign onto C₂; ρ trivial | \|ker\|=3: Σ_g=3(1+σ); (1/6)·3(1+σ)=(1/2)(1+σ). Trivial: \|G\|·1, average 1 | true | none |
| Layer 4: averaging image i(V) gives A^Γ=V | direct | image of the normalised average is the fixed subspace | true | none |
| Regular algebra: L structural, R algebra action, `(Σ_h R_h)f=(Σ_y f(y))·1`, haploid | direct; S₃ | `Σ_h f(xh)=Σ_y f(y)` for every x; `L_gR_h f(x)=f(g⁻¹xh)=R_hL_g f(x)`; L-invariants = constants | true; agrees with 2.2 and the worked example | none (previous R01 repaired) |
| Regular algebra: `I*L_g=R_gI*`, `I*R_g=L_gI*` | direct | `(I*L_gf)(x)=f(g⁻¹x⁻¹)=f((xg)⁻¹)=(R_gI*f)(x)`; `(I*R_gf)(x)=f(x⁻¹g)=(L_gI*f)(x)` | true | none |
| Table: `S_ab=S_00 H_ab`, `S_00≠0`, twist consumed from the supplier | supplier §§10.0b, 10.2, 10.3 and its summary | supplier states all three; its hypotheses (simple, `V_n=0` for n<0, `V_0=ℂ1`, `V′≅V`, complete reducibility, C₂) equal the row's six | true (previous R02 repaired) | none |
| Table: model transport along a specified E:B≃Ord(V) | read as data | B and E are inputs; no existence claimed | statable (previous R03 repaired) | none |
| Layer 4: the stronger record has five conjuncts and uses `dim Hom(A,X_i)` | external file TannakianInterface at the cited commit | Nice, finite Γ, central charge, fixed VOA, all-n formula with Hom(A,X_i); README compares with Hom(M_i,A) by Hom symmetry | accurate; "Nice" undefined here | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes | yes | centralizers, intersections, nondegeneracy (unchanged citation) |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes, on main | yes | ordinary modules and all-mode maps |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §1.6 | yes, on main | yes | ordinary intertwining operators |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§5.1–5.3 | yes, on main | yes | graded traces with `q^(L(0)−c/24)` |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories Layers 8–9 | yes, on main | yes | analytic transport, braided coherence |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories Layer 10, §10.0b | yes, on main | yes | `S_0d≠0` |
| Layer 4 | VertexOperatorAlgebrasAndTensorCategories §§10.2–10.3 | yes, on main | yes | twist; `S_ab=S_00 H_ab` consumed, not planned again |

- Previous review: R01 repaired (lines 450–472 now fix L structural, R algebra action, ambient D, and state the inversion comparison); R02 repaired (the row consumes §§10.0b, 10.2, 10.3 with the supplier's hypotheses); R03 repaired (B and E are data); C01 not repaired in substance (C01 above); C02 repaired ("Formal fields" dropped); N01 repaired (relative link); N02 partly (N01 above); N03 repaired.
- Source locators checked against the text: 7 ([DGNO] Proposition 4.56(i), (ii), (iv); [HKL] Theorem 3.2, equations (3.13)–(3.17), Remark 3.3, Theorems 3.4, 3.5). Of the seeded sample only 3.2 lies in the change.
- Cross-roadmap citations resolved: 7 (table above). The ids 1.1, 1.6, 5.1–5.3, 10.0b, 10.2, 10.3 are unheaded labels of the supplier on main with the content used; the open revision of that supplier keeps each with the same subject.
- Library declarations opened: none at the pins (the change names none; `Suggested.lean` is unchanged and declares nothing, so there is no one-tactic probe and no signature check). External repository at the cited commit: six files fetched, seven named declarations found.
- Record: 5 layers at the merge base, 5 at the head; nothing removed or retitled; two headings added. Nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream use: the HKL comparison of Layer 4, 5 clauses: ordinary modules and intertwiners → supplier §§1.1, 1.6; vertex tensor structure and transport → supplier Layers 8–9; haploid commutative algebra with trivial twist, local modules → 0.3; group action and fixed algebra → 0.1–0.2, 0.4; regular algebra → 2.1–2.2.
- Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData, and VertexOperatorAlgebrasAndTensorCategories on main and at its open revision; shared object: the comparison `S=S_00 H`, owner VertexOperatorAlgebrasAndTensorCategories §10.3, consumed here. The HKL extension correspondence is stated by no other roadmap on main nor by that revision. The other open pull request touching this folder merges cleanly with this one. QuantumGroupModularData was not among the heads available to read: ownership against it was not checked.

Source independence: changed passages only; 7 passages compared with 2 sources ([DGNO], [HKL]), none shared (longest common run four words, "is a normal subgroup"); largest share [EGNO], 11 of 29 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 2–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [DGNO], [HKL] as read.

## Not verifiable

- What "the selected MainTannakian consumers" of the external repository assume (line 433): that file was not among those read.
- The description's statements about a hosted build and about eleven hash-bound files: not checkable from the head.
- [EGNO] locators of 3.2 (Proposition 8.23.8, Theorem 8.24.3): in untouched lines, not reread for this change.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry (README line 622) speaks of "adapting code" from `jcguu95/Lean_VOA` (Apache 2.0, copyright Fedor K. Popov per the file headers); the description says no external code is adapted. Layer 4 names eight of its declarations.
