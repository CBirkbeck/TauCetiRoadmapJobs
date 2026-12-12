# Review of HopfBraidingAndDoubles (pull request #5469 at 8a67ae1)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 227 changed lines since `d39b787`. Every formula the change adds for the finite-group double (basis, Hopf comparison, both monodromy tensors, ribbon data, block decomposition, the S and T matrices, the SL₂(ℤ) action on commuting pairs, the trace comparison and the class-equation bound) was recomputed and is correct, and every locator into [CGR] and [EGNO] was read at its place. Two findings remain: the last subsection plans a table enumeration with certificates and a checker rather than mathematics, and the four new sections name none of the suppliers they rely on. There are one small correction and two format notes; one question on scope is left for the human reviewers.

## R01 (P2) — The enumeration subsection specifies a search procedure and a certificate pipeline, not a mathematical statement

A roadmap states mathematics; a procedure to be executed, its filters and its certificates are outside it, and an implementer reading "Effective rank bound and complete finite-group enumeration" cannot tell which sentences are theorems to prove. From "Enumerate multiplication and inverse tables on Fin n" (line 422) to the end of the subsection the text describes a brute-force search over all tables of size up to `R^(2^(R−1))`, an "exact rank filter", "group-isomorphism deduplication", "compressed certificates", a "payload … accepted through a kernel-checked soundness theorem" (lines 455–456) and "exact cyclotomic checker suppliers" (line 453); line 361 likewise has "Exact finite linear/cyclotomic certificates consume these SAME matrices". The bound itself is sound: I recomputed `d_j ≤ (k−j+1)P_j` and the induction `d_j ≤ k^(2^(j−1))`, and for R = 1 and R = 4 it gives |G| ≤ 1 and |G| ≤ 65536, consistent with r(1) = 1 and r(C₂) = 4.

The smallest change keeps the first two paragraphs (the definition of r(G), the bound and its proof) and replaces the rest by the statements the procedure stands for: for each R ≥ 1 the isomorphism classes of finite groups with r(G) ≤ R form a finite set, each represented on a set of at most `B_R` elements; isomorphic groups have the same S and T up to the relabelling induced by the isomorphism, and the converse is not claimed; and the statement of [CGR] Theorem 2 with its locator, if it is to be a target. The sentences about tables on `Fin n`, filters, deduplication, certificates, checkers and external files go, here and at line 361.

## R02 (P2) — The new sections rely on results they attribute only to unnamed "suppliers" and "owners"

Each of the four new sections uses results of other roadmaps or of the library and names none of them, so an implementer cannot tell what is available and the supplier contracts do not list what the roadmap now consumes. The text has "Generic group algebra and matrix Morita results retain their suppliers" (line 309), "generic fusion and Verlinde constructions retain their existing owners" (lines 392–393), "existing double basis and matrix/group-algebra suppliers" (lines 395–396) and "Reuse generic finite-group, conjugacy/character and exact cyclotomic checker suppliers" (lines 452–453); none of the new sections has a needs line, and `## Exact supplier contracts` has no entry for any of this.

What I found at the pins and on `main`: the class equation is Mathlib's `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`); Maschke's theorem is the instance `IsSemisimpleModule k[G] V` of `Mathlib/RepresentationTheory/Maschke.lean`; character orthogonality is `FDRep.char_orthonormal` (`Mathlib/RepresentationTheory/Character.lean`); induction is `Representation.ind` (`Mathlib/RepresentationTheory/Induced.lean`); the categorical Verlinde formula is BraidedFusionAndModularData §2.2, which does not cite this roadmap, so the direction is sound. I found no declaration at the pinned Mathlib that the number of irreducible complex characters of a finite group equals its class number, which the rank formula `Σ_a |Irr(C_G(a))|` and the "character-count adapter" (lines 426–427) use, and no roadmap section named for the matrix-algebra Morita step. Give each new section a needs line that names these, add the roadmaps among them to the supplier contracts, and for the two inputs with no owner either cite the section that states them or state them here as targets.

## C01 — The "downstream Hopf-action section" of TensorGroupActionsAndEquivariantization is not on `main`

In the acceptance paragraph of "Same-carrier trace, twist and fusion comparison" (lines 398–400) the text says the block construction "does not depend back on its downstream Hopf-action section". TensorGroupActionsAndEquivariantization on `main` has §1.2 (simple objects and stabilizer cocycles), as cited, but no section on Hopf actions: the word "Hopf" does not occur in its README. Such a section exists only in an open revision of that roadmap, which neither this README nor the description names. Drop the clause, or say which roadmap and section is meant once it is on `main`.

## N01 — Process wording in the new sections

The new text narrates a workflow: "native remains UNRUN" (line 402), "These targets remain UNRUN" (line 458), "no new native proof qualification is claimed" (line 294), "Source citation is not a native certification" (lines 447–448), the "**Acceptance:**" paragraphs, and capitals for emphasis ("SAME", "EXACTLY", "TWO", "AFTER"). A README states what is to be proved; these sentences can go without loss.

## N02 — Typography and an undefined symbol

Numbers are glued to the preceding word throughout the new text ("Proposition8.3.8", "printedp199", "equations2.12 and2.14", "printed12–14 equation2.25", "precisely33", "at most50"). The basis `e_E(x,g)` of the EGNO presentation (line 256) is used without being defined; one clause saying it is `δ_x·g` in `H ⊗ H*cop` would fix the map J.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `D_std` product, coproduct, antipode (line 250–252) | general G; antipode axiom on e(x,g) | `Σ_(ab=x) S(e(a,g))e(b,g) = [x=1]·1 = ε(e(x,g))·1` | holds | none |
| `R=Σ d_x⊗t_x` is an R-matrix in the README convention | h = t_g, h = d_y | `Δᵒᵖ(t_g)R = Σ d_y t_g⊗t_(yg) = RΔ(t_g)`; both sides `Σ_(ab=y) d_b⊗d_a t_b` for d_y; both leg identities | holds | none |
| J Hopf isomorphism, `(J⊗J)(R_E)=R₂₁⁻¹` | EGNO (7.46) on H = kG; `R_E=Σ g⊗δ_g` | (7.46) gives `g δ_y g⁻¹ = δ_(gyg⁻¹)`; image `Σ_g t_g⊗d_(g⁻¹)`; `R₂₁⁻¹ = Σ_x t_(x⁻¹)⊗d_x` | equal | none |
| Monodromy tensor and Drinfeld map for R (table row 1) | general | `R₂₁R = Σ e(xyx⁻¹,x)⊗e(x,y)`; `e*(a,b) ↦ e(aba⁻¹,a)`; inverse `(x,g)↦(g,g⁻¹xg)` | matches | none |
| Same for `R_rev` (table row 2) | general | `R⁻¹R₂₁⁻¹ = Σ e(x,y⁻¹)⊗e(x⁻¹yx,x⁻¹)`; image `e(b⁻¹,b⁻¹a⁻¹b)`; inverse `(x⁻¹g⁻¹x,x⁻¹)` | matches | none |
| `u=Σ d_x t_(x⁻¹)`, `v=u`, pivot 1, twist x; `u_rev=u⁻¹` | general | `S(t_x)d_x = e(x,x⁻¹)`; `S(u)=Σ e(x⁻¹,x)=u`; `uv⁻¹=1`; `Σ S(d_x)t_(x⁻¹)=Σ d_y t_y=u⁻¹` | holds | none |
| Block isomorphism `e(x,g)↦E_(x,y)⊗c` | any field; product, unit, inverse | `c a c⁻¹ = a`; `cc′ = t_x⁻¹gg′t_(y′)`; unit `Σ E_(x,x)⊗1`; inverse returns `g` | holds | none |
| Simples, dimensions | general | `Σ_a |K_a|² |C_G(a)| = |G| Σ_a |K_a| = |G|²` | holds | none |
| S, T formulas against [CGR] (2.12), (2.14) | vacuum row; G = C₃ | `S_0i = |K_b|ψ(1)/|G|`, `S_00=1/|G|`; C₃: `ζ₃⁻¹/3`, agreeing with CGR (3.1) | matches source | none |
| `F_i(x,y)=Tr(y|V_i[x])`, orthonormality | general | `y t_x⊗w = t_x⊗ρ(t_x⁻¹yt_x)w`; `⟨F_i,F_j⟩ = δ_ab |K_a||C_G(a)|δ_χψ/|G|` | holds | none |
| σ, τ have matrices S, T | general | `τF_i = (χ(a)/χ(1))F_i`; `⟨σF_j,F_i⟩` equals the sum (2.13) | holds | none |
| `p_B∘p_A=p_(AB)`; σ, τ as pullbacks | general A, B | first coordinate `x^(rr′+st′) y^(tr′+ut′)` on both sides; σ ↔ `[[0,−1],[1,0]]`, τ ↔ `[[1,1],[0,1]]` | holds; `S⁴=1`, `(ST)³=S²` | none |
| ord(T) = exp(G); entries in ℚ(ζ_m) | trivial G; general | `T^n=1` forces `a^n` trivial on every irreducible of `C_G(a)`; CGR Prop. 1(b) | holds | none |
| `S_CGR=Tr(M⁻¹)/|G|=conj Tr(M)/|G|` | general; C₃, i=(1,0), j=(0,1) | M acts by `y⊗x` on commuting grades; C₃: `Tr M/3 = ζ₃/3`, `S = ζ₃⁻¹/3` | holds | none |
| Fusion multiplicity `dim Hom_(C_G(c))(W_ρ,X_c)` | general | `C_G(c)` permutes the summands with `xy=c`; grade-c fibre of the tensor product | holds; CGR (2.15) | none |
| `r(G)≤R ⇒ |G|≤R^(2^(R−1))` | R = 1, 4; k = 1 | `d_1≤k`; `d_j≤(k−j+1)k^(2^(j−1)−1)≤k^(2^(j−1))`; R=1 gives 1, R=4 gives 65536 ≥ 2 | holds | R01 |
| Enumeration, filters, certificates (lines 421–459) | — | procedure, not a statement | — | R01 |
| 3.1 (affected: the EGNO presentation) | EGNO (7.46), (7.47), 7.14.5–7.14.8 | all on printed p. 165; factor `H*cop`, `dim D(H)=(dim H)²` | locators hold | none |
| 3.2 (affected: Drinfeld map convention) | EGNO Prop. 8.3.8 | printed p. 199; `R=Σ h_i⊗h_i*`, map `f↦(id⊗f)(R₂₁R)` | locators hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Same-carrier trace, twist and fusion comparison | TensorGroupActionsAndEquivariantization §1.2 | yes, on `main` | yes: simple equivariant objects by stabilizer and projective representations; cited as not consumed | its "Hopf-action section" is not on `main` (C01) |

- Source locators checked against the text: 11 ([CGR] (2.12), (2.13), (2.14), (2.15), (2.25), Proposition 1(b), Theorem 2 and the reduction to k(G) ≤ 9, (3.17), question (5) on printed p. 35; [EGNO] Proposition 8.3.8, Example 8.3.9, both printed p. 199), plus the six EGNO locators of §3.1.
- Library declarations opened at the pin: `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`), `FDRep.char_orthonormal` (`Mathlib/RepresentationTheory/Character.lean`), the Maschke instances (`Mathlib/RepresentationTheory/Maschke.lean`), `Representation.ind` (`Mathlib/RepresentationTheory/Induced.lean`).
- Cross-roadmap citations resolved: 1 in the changed text; BraidedFusionAndModularData §§2.2, 3.2, QuasiHopfAlgebrasAndTwists §4.2 and ModularDataClassificationCertificates §§2.1, 3.3 read for ownership.
- Record against the merge base: no layer or item removed, retitled or renumbered; 227 insertions, no deletion; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else. The file is unchanged by the pull request, so the one-tactic probe and the `#check` comparison were not repeated; the four elaborated signatures were read against the README and none has lost a binder. `RMat.antipode_sq`, reported as found nowhere in the libraries, is declared in `Suggested.lean`.
- Headline theorems (R-matrix and braiding dictionary, ribbon dictionary, double and centre equivalence) are untouched; the new sections refine the finite-group worked example and add no headline, so nothing new is owed in `Suggested.lean`. The downstream-use check belongs to a full review and was not run.
- Description read against the head: README-only change, six added sections, [CGR] Theorem 2 as quoted; no sentence contradicted.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData; QuasiHopfAlgebrasAndTwists §4.2 owns the twisted double `D^ω(G)` and compares `ω=1` with the ordinary double owned here; BraidedFusionAndModularData owns the general Verlinde formula and projective SL₂(ℤ) action, which the new text uses as an alternative route for this one family; ModularDataClassificationCertificates owns general level and cyclotomic reductions; nothing else shared.

Source independence: changed passages only; 9 passages compared with 2 sources ([CGR], [EGNO]), none shared beyond formulas the mathematics forces; largest share of the new locators [CGR], 9 of 11; no layer is added, removed or reordered, and the new sections (block decomposition, simples, function model, trace comparison, rank bound) do not follow the order of [CGR] §2.2: independent.

Research link: The new sections compute the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), on top of the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §§2.2, 3.3 as read.

## Not verifiable

- [Kassel]: not in the sources cache and not cited by the changed text; not opened.
- [CGR] reference [35] (Vera López and Vera López, Israel J. Math. 51 and 56), on which Theorem 2 rests: not read; the README cites it only through [CGR].

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, by its own product rule (4·8) and its formula 2n²+14 at n = 3; affects nothing.

## For the human reviewers

- Scope: the subsection "Effective rank bound and complete finite-group enumeration" (README lines 404–459) plans a table search with certificates; R01 asks for its removal. Whether such enumeration plans belong in roadmaps is a project decision.
- Licence: [CGR] is cited only as arXiv hep-th/0001158v2; its Theorem 2 has a sketched proof resting on external tables (its reference [35]), and its printed table has two misprints (above).
