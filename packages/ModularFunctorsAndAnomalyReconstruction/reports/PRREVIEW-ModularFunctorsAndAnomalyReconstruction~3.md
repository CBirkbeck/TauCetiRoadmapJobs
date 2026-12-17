# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 108139c)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The genus normalisation `D^(−4g)` of §4.4 does not cancel the sewing factor that the roadmap's own conventions (and its §4.3) give, so the strict-compatibility target is false as written; the categorical input is claimed for every ribbon fusion category although it needs a nondegenerate S-matrix; and two objects (the anomaly-free graph-bordism functor, the semion category) are built here although another roadmap owns them. There are five small corrections and two format notes, none blocking. For the human reviewers: three of the four primary sources were read as arXiv preprints whose journal venues I could not confirm on a publisher's page.

## R01 (P1) — The normalisation `D^(−4g)` of §4.4 does not make sewing strict: with the roadmap's conventions a handle-creating sewing multiplies the pairing by `D·d_i⁻¹`, so the power must be `D^(−g)`

An implementer of §4.4 (line 406 on) is asked to prove strict sewing compatibility for a pairing normalised by `D^(−4g)`; that statement is false whenever `D³ ≠ 1`, for instance for the semion category of §3.4 (`D = √2`).

The computation, with the conventions of the README (`τ(S³) = D⁻¹`, surgery coefficient `D^(−m−1)κ^(−σ)`, §3.3; the sewing block is a summand inclusion after `h∘dot(q_i)`, §2.4). Take the sphere with two points labelled `i, i*` and `x = coev_i` (up to `q_i`). Its cylinder pairing is `τ` of `S³` with an `i`-coloured unknot: `D⁻¹·d_i`. Sewing the two points gives the torus and sends `x` to the `i`-th basis state. The torus pairing is `τ` of `S²×S¹` (one zero-framed surgery component, `m = 1`, `σ = 0`) with the two handle loops: `D⁻² · (D²/d_i) · d_i = 1`, using the encircling identity of ReshetikhinTuraevSurgeryInvariants §1.1. The ratio is `1 / (D⁻¹ d_i) = D·d_i⁻¹`, not `D⁴·d_i⁻¹`. The same factor `D d_i⁻¹λ_i` is what §4.3 (line 393) states for the Hermitian form, which is presented by the same closed manifold, so §4.3 and §4.4 disagree with each other. A normalisation by `D^(−g)` cancels it; `D^(−4g)` leaves `D⁻³` per handle (`2^(−3/2)` for the semion).

The source has the same inconsistency: Andersen–Petersen (37), in the proof of Theorem 13.0.1, gives `D·dim(i)⁻¹λ_i`, while Proposition 11.4.4, (28), Definition 14.0.2 and (44), (49) give `D⁴` and `D^(−4g)` (see Source issues). The smallest change: in §4.4 replace "by `D^(−4g)`" by "by `D^(−g)`" (or by "the power of `D` that cancels the same-component sewing factor of §4.1"), say that the source's exponent is corrected, and add the torus computation above as a Check, with the semion value as the control.

## R02 (P2) — The categorical input is claimed for every ribbon fusion category, but an invertible S-matrix and `Δ₊Δ₋ = D²` need nondegeneracy

Conventions (lines 47–49) say of the inputs, which include "an invertible categorical S matrix" and "units Δ± … with Δ+Δ−=D²": "These inputs are proved for ribbon fusion categories over an algebraically closed characteristic-zero field". §2.1 (line 173) repeats it: "Construct the split finite ribbon input of Conventions from a ribbon fusion category". For `Rep(ℤ/2)` over ℂ: `d = (1,1)`, `θ = (1,1)`, `S = [[1,1],[1,1]]` is singular, `Δ₊Δ₋ = 4 ≠ 2 = Σ d_i²`. For super vector spaces `θ = (1,−1)` and `Δ± = 0`, not units. BraidedFusionAndModularData §3.3, which §2.1 cites, states invertibility only when the unit is the only transparent simple class.

Add the hypothesis in both places: "ribbon fusion categories with nondegenerate S-matrix (trivial transparent centre)". `Rep(ℤ/2)` would serve as a negative-control Check in §2.1.

## R03 (P2) — §3.4 promises a "comparison interface" for anomaly-free centres without stating it, and leaves the anomaly-free graph-bordism functor with two constructions

§3.3–§3.4 construct the weighted ribbon-graph TQFT of any modular category and its descent to ordinary graph bordisms when `κ = 1`. TuraevViroCentreComparison §0.2 (open, same author) constructs, for a centre `Z(C)`, the graph bordism category with coupons and "the anomaly-free centre surgery functor on graph bordisms", and lists it as owned in its scope section. For `κ = 1` and a centre these are the same functor, built twice. The only link is the sentence at line 337: "its actual surface states, sewing and cobordism maps can be compared with the centre construction", which names no map, no hypotheses and no target; the Needs line of §3.4 cites nothing of that roadmap.

Either state the comparison as a target of §3.4 (for a modular centre with `κ = 1`, a monoidal natural isomorphism between the descended functor of §3.4 and the functor of TuraevViroCentreComparison §0.2, compatible with graph bordism maps, citing that section in Needs and in the supplier contracts), or cut the sentence and say in Scope that the special case is constructed independently there and which roadmap is to consume the other.

## R04 (P2) — §6.1 constructs the semion braided category and proves its axioms, which ConcreteFusionCategories §§2.1–2.2 on main already owns

§6.1 (lines 564–568) says "Construct the semion example on the actual category Vec_(ℤ/2)^ω … Prove the pentagon, hexagon and ribbon axioms and identify dimensions (1,1) and the categorical S matrix". ConcreteFusionCategories §2.1 constructs the braided pointed category of an abelian 3-cocycle `(ω, c)` and classifies it by the pre-metric group `(A, q)`, `q(a) = c(a,a)`; §2.2 identifies the ribbon twist with `q` and computes the S-matrix `b_q` in the conventions of BraidedFusionAndModularData. The semion is `A = ℤ/2`, `q(s) = i`: `b_q(s,s) = q(0)/q(s)² = −1`, `S = [[1,1],[1,−1]]`, `θ = (1, i)`, as §6.1 wants.

Replace the construction by a citation: "the braided pointed category of `(ℤ/2, q(s) = i)` of ConcreteFusionCategories §§2.1–2.2", add those sections to the Needs line of §6.1 (which at present cites PivotalSpherical §8.1 only, with no owner for the braiding) and to the supplier contracts, and keep the computation of `κ` here.

## C01 — The six statements of `Suggested.lean` are scalar algebra on free variables and ask an implementer for nothing

None of them mentions a surface, a category construction or a functor of the roadmap. On a copy of the file, `signedSignature_neg` closes by `simp [signedSignature]` (Mathlib's `sigPos_neg`, `sigNeg_neg`; the `FiniteDimensional` hypothesis is not used), `weightedScalar_add` by `simp [weightedScalar, zpow_add, mul_assoc]`, `handleFactor_zero` by `simp [handleFactor]`, `sewingGauge_strict` by `simp [sewingGauge, hroot]`, and `sewingGauge_dual` in two lines of commutative-group algebra. The module docstring is right that the headline theorems (the functor of §2.5, the TQFT of §3.3, the determination theorem of §5.5) are not statable at the pins; then nothing need stand in their place. Would you mark these as sanity checks of the scalar conventions, or move them to the README as Checks of §§3.2, 3.3 and 4.2?

## C02 — `FusionLabelCharacter.mul` is a definition whose two proof fields are `sorry`

The data field is real, so no data is admitted, but a definition that carries `sorry` taints everything stated about it later. Both fields close at the pin: `dual_mul := fun i => by rw [mul_mul_mul_comm, χ.dual_mul, ψ.dual_mul, mul_one]`, and `triple_mul` by rewriting the product as `(χ i · χ j · χ l) · (ψ i · ψ j · ψ l)` with `ac_rfl` and the two hypotheses. Fill them in.

## C03 — Sources are cited by the labels of their TeX files, which a reader of the arXiv PDF or the journal cannot find

"AxiomsMF", "Main′", "CODTp", "weightunion", "tmtghi" and the like appear nowhere in the rendered papers. The statements I checked sit at: Andersen–Ueno §2 (Definitions 2.3–2.11, axioms MF1–MF5), Theorem 1.1, Theorem 1.2, Lemma 3.1 and Theorem 3.1, Definition 4.1, Propositions 5.1 and 5.2, Theorem 6.1; Andersen–Petersen Definition 4.1.1, Definition 5.1.1 and Lemmas 5.1.1–5.1.2, Theorem 5.3.1, §7.2–7.3, Definition 9.0.1 and Theorem 9.0.1, Definition 11.0.2 and Theorem 11.2.1, Definition 12.0.1 and Theorem 13.0.1, Theorem 15.0.1, Theorem 15.1.1, Definitions 1.0.1–1.0.2 and Theorem 16.0.2; Bakalov–Kirillov Theorems 4.9, 4.24, 5.1 and relations (4.14), (4.19); Gilmer–Masbaum §2, (1), (2), Lemma 2.2, (15). Give these numbers at the Source lines (the labels may stay beside them).

## C04 — Mathlib has no collar theorem; GeometricTopology §1.1 owns smooth collars

"From Mathlib and Tau Ceti" (line 635) lists "collars" among what is reused from the libraries. At the pin, Mathlib mentions collars only in the module docstring of `Mathlib/Geometry/Manifold/Bordism.lean`, and Tau Ceti has only private helpers in `KnotTheory/Slice/Concordance.lean`. Cite GeometricTopology §1.1 for collars instead. The same paragraph's "quadratic forms and their sigPos/sigNeg" is right, with the names at the root level (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`).

## C05 — In §4.4, ν counts marked points, not labels

"ν counts self-dual labels whose duality sign is −1" (line 412): the sign `(−1)^ν` of Andersen–Petersen Theorem 15.0.1 uses the number of marked points of the surface carrying a symplectic label (Definition 15.0.2). A surface with two points of the same symplectic label has `ν = 2` and sign `+1`; counting labels would give `−1`.

## N01 — Two sentences narrate the change rather than the mathematics

"These sections are added with this roadmap" (line 603) and "not assumptions outsourced to contributors" (line 584) will read oddly once merged; the first could become "GeometricTopology §§1.7.3–1.7.4 and §9.3.1".

## N02 — Form of the Lean file

The module docstring is titled "suggested signatures" and calls the declarations "prototypes" and "aids"; the house form is "<title>: target signatures" with the list of headline theorems not statable at the pins and what each lacks. None of the eleven Lean names occurs in the README.

## Questions for the author

- §5.2 says the pair is annihilated "by inverse sewing". Andersen–Ueno normalise the annihilating form by `α_μ(Z(B)ζ₁(μ†,μ,0)) = S_{0,μ}/S_{0,0}` (before Definition 4.1), which changes the curve operator by a scalar per label and hence the matrix `C` and the `c_i` of §5.3. Which normalisation is meant? I could not decide from the text whether §5.3's "C … determined by genus-zero data" refers to the source's `C`.
- Andersen–Petersen Proposition 14.0.9 gives `⟨ω(i), ζ(i)⟩ = k_i⁻¹ dim(i)`; from their (13) I get an extra `D⁻¹` on the sphere. If the roadmap's §4.4 relies on that value, is it with or without `D⁻¹`? I could not check Turaev's book, which the source defers to.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 composition law | all Lagrangians equal; comparison with Gilmer–Masbaum (2) | `−μ((gf)L,gL,L) = +μ(L,gL,(gf)L)`; equal triple gives 0 | matches Andersen–Ueno Def. 2.5 and GeometricTopology §1.7.4 | none |
| 0.2 Check (annulus) | S² with two points | H₁(annulus) rank 1, capped rank 0 | true; source's "isomorphism on homology" is wrong | source issue |
| 1.1 sphere axioms | λ = 0, λ ≠ 0, μ = λ†, μ ≠ λ† | K, 0, K, 0 | matches AU MF3–MF5, AP (7)–(8) | none |
| Conventions κ, τ(S³) | Vec; semion `d=(1,1)`, `θ=(1,i)` | Vec: κ=1; semion: Δ₊=1+i, Δ₋=1−i, Δ₊Δ₋=2=D², κ=(1+i)/√2, \|κ\|=1 | consistent with AP (13): Δ^σ D^(−σ−m−1) = D^(−m−1)κ^(−σ) | none |
| 2.1 input from ribbon fusion | Rep(ℤ/2), sVec, semion | S singular, Δ₊Δ₋=4≠2; Δ±=0; semion S invertible | false without nondegeneracy | R02 |
| 2.2 Ψ(t) | g=0 no marks; torus | Hom(𝟙,𝟙)=K; ⊕_a Hom(𝟙, X_a⊗X_a*) rank \|I\| | matches AP §7.2.1 | none |
| 2.4 sewing block order | — | Turaev splitting ∘ h ∘ dot(q_i) | matches AP §5.2 and (19) | none |
| 2.5 transition map, Z([f],s) | f = g | exponent −μ(f*L_std, L, f*L_std) = 0; Z = κ^s H | matches AP §7.3.1, Def. 5.1.1 | none |
| 3.2 handle factor | g=0; g=1 | D; d_a | matches AP §7.2.2 (η = D^(1−g) dim) ; Lean `handleFactor_zero` = D | none |
| 3.3 closed formula | S³ weight 0; M_L with weight σ(L) | D⁻¹; κ^σ·D^(−m−1)κ^(−σ)F = D^(−m−1)F | consistent with Gilmer–Masbaum Lemma 2.2 | none |
| 4.2 gauge | γ_iγ_(i*) with dual involutive | ((α_iα_(i*))² f_i f_(i*))⁻¹ = 1; α_iα_(i*)=f_i⁻¹ ⇒ γ_i=1 | matches AP Thm 9.0.1 proof; Lean agrees | none |
| 4.3 sewing weights | sphere(i,i*) → torus | D⁻¹d_i → 1, ratio D d_i⁻¹ | matches AP (37), (38) | none |
| 4.4 genus normalisation | torus; semion | needed power D^(−g); D^(−4g) leaves D⁻³ = 2^(−3/2) | false as written | R01 |
| 4.4 s_i and u_i = s_i w_i | one sewing | s_i s_(i*) · u u*/(w w*) · d_i⁻¹ = 1 | label part consistent with AP (52), (57) | none |
| 4.5 character | trivial character; no symplectic labels | identity is a fundamental symplectic character | matches AP Defs 1.0.1–1.0.2, Thm 16.0.2 | none |
| 5.1 moves and relations | — | moves M, A, D, F, S; simple connectivity | AU §3; Bakalov–Kirillov Thms 4.24, 5.1 | none |
| 5.4 relations | (ST)³=S² | S = T⁻¹ST⁻¹S⁻¹T⁻¹ ⇔ TSTST = S ⇔ (ST)³ = S²; S⁴ = T_α⁻¹ | AU §6; BK (4.19) | none |
| 5.4 formula | index match | i→a, j→b, k→r; F̃ = (BR²⊗id)F(id⊗BR); d_μ is the Dehn-twist scalar | matches AU Thm 1.2 | none |
| 5.5 determination | — | statement sharpens AU Thm 1.1, no duality or unitarity assumed (AU §3) | supported | none |
| 6.1 Verlinde dimension | g=0, 1; semion g=2 | Σ d_i²/D² = 1; \|I\|; 2·(1/√2)^(−2) = 4 | true | none |
| 6.1 semion data | (ℤ/2, q(s)=i) | b_q(s,s) = −1, S = [[1,1],[1,−1]], θ_s = i | true, owned elsewhere | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 0.2, 1.2, 2.2, 2.4, 5.1, 5.2 | GeometricTopology §1.7.3 | yes (added by this pull request) | yes | marked groupoid, blow-up, sewing, Lagrangian `q*⁻¹(n*L)` |
| 0.1, 2.3, 3.1 | GeometricTopology §1.7.4 | yes (added) | yes | weighted cobordisms, mapping-cylinder law |
| 5.2, 5.3 | GeometricTopology §1.7.2 | yes (main) | yes | Dehn twists, mapping class groups |
| 2.2, 2.3 | GeometricTopology §9.1 | yes (main) | yes | handlebodies |
| 1.3, 2.4, 5.1, 5.4 | GeometricTopology §9.3.1 | yes (added) | yes | marking complex, relations, simple connectivity |
| 0.1 | CotangentLagrangian §2.5 | yes (added by this pull request, in SymplecticGeometry) | yes | Maslov signature, four-term identity |
| 2.4 | CotangentLagrangian §2.5 | yes (added by this pull request, in SymplecticGeometry) | yes | Maslov signature, four-term identity |
| 3.3 | CotangentLagrangian §2.5 | yes (added by this pull request, in SymplecticGeometry) | yes | Maslov signature, four-term identity |
| 5.1 | CotangentLagrangian §2.5 | yes (added by this pull request, in SymplecticGeometry) | yes | Maslov signature, four-term identity |
| 2.1, 2.2, 3.2, 4.1 | PivotalSpherical §§2.1, 3.1–3.4, 10.1 | yes (main) | yes | 8.2–8.3 (pointed categories) are cited by 2.1 but used only by 6.1 |
| 6.1 | PivotalSpherical §8.1 | yes (main) | partly | no braiding there: R04 |
| 2.1, 6.1 | BraidedFusionAndModularData §§1.1, 2.1, 2.2, 3.3 | yes (main) | yes, for nondegenerate S only | R02 |
| 2.1, 2.3, 3.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | coupons are generators of its signatures |
| 2.3, 3.2, 3.3 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1, 2.1 | yes (open, new roadmap) | yes | τ, κ, decorated-pair surgery; its scope excludes modular functors |

- Source locators checked against the text: 34 (Andersen–Ueno 11, Andersen–Petersen 15, Bakalov–Kirillov 4, Gilmer–Masbaum 4), all sampled sections 0.1–6.1 covered; one disagreement (R01).
- Library declarations opened at the pin: `sigPos`, `sigNeg`, `sigPos_neg`, `sigNeg_neg` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `groupCohomology.IsCocycle₂` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`), `Mathlib/Geometry/Manifold/Bordism.lean`; no modular functor or Maslov form in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 11 groups, all found.
- Dependency check: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`; no change outside the three folders the pull request owns.
- Elaboration of `Suggested.lean`: `sorry` warnings only (six). `#check`-level comparison of the eleven elaborated types with the README: no lost binder. One-tactic probe on a copy: four theorems close by `simp`, the other two declarations in two or three lines.
- Pull-request text: 25 sections, four supplier sections and the dependency on ReshetikhinTuraevSurgeryInvariants agree with the head; nothing contradicted.
- Downstream use: existence of the modular functor of a modular category (§2.5), 7 clauses: surface category → 0.1 with GeometricTopology §1.7.3 and CotangentLagrangian §2.5; sewing → 0.2; axioms → 1.1; input → 2.1 (hypothesis missing, R02); states → 2.2; sewing maps → 2.4; κ → Conventions with BraidedFusionAndModularData §3.3.
- Downstream use: genus-zero determination over ℂ (§5.5), 5 clauses: modular functor → 1.1; genus-zero data and its isomorphisms → 1.3; natural equivalence → 1.2; S maps → 5.4; decompositions and coherence → 5.1 with GeometricTopology §9.3.1. Downstream use: `Z(M,n,Γ) = κ^n τ(M,Γ)` (§3.3), 3 clauses: τ → ReshetikhinTuraevSurgeryInvariants §2.1 and 2.3; weights → GeometricTopology §1.7.4; κ → Conventions. None is statable in Lean at the pins (no surface or bordism carrier).

Overlap check: read ReshetikhinTuraevSurgeryInvariants, TuraevViroCentreComparison, GradedCentresAndHQFTComparison, TuraevViroStateSum, DiagrammaticCoherence, ModularCategoryCongruenceAndGalois, ConcreteFusionCategories; the anomaly-free graph-bordism surgery functor is owned by TuraevViroCentreComparison §0.2 and built again here (R03); the semion braided category is owned by ConcreteFusionCategories §§2.1–2.2 (R04); nothing else shared.

Source independence: 12 passages compared with 4 sources, none shared (longest common run under ten words, formulas aside); largest share Andersen–Petersen, 13 of 28 Source-line locators; contents compared with Andersen–Petersen (§§3–18): independent (its order is surfaces, axioms, construction, TQFT review, proofs, quasi-isomorphism, duality, unitarity, scaling; the README places the TQFT in its own layer and adds reconstruction from another source).

Research link: Layers 2–4 are the construction of Andersen–Petersen (2016, arXiv 1602.04907) of Walker modular functors from modular categories after Turaev; Layer 5 is Andersen–Ueno's determination by genus-zero data (arXiv math/0611087), used in their identification of conformal-field-theory and Reshetikhin–Turaev modular functors. Rests on the sources read.

Scope: mainstream mathematics — Gilmer–Masbaum, Forum Math. 25 (2013), verified from the arXiv journal reference. Andersen–Ueno, Andersen–Petersen and Bakalov–Kirillov were read as arXiv preprints; their journal venues are not listed there and were not verified; the notions (modular functors, RT TQFT) are those of Turaev's de Gruyter monograph, which the sources cite.

## Not verifiable

- Turaev, *Quantum invariants of knots and 3-manifolds* (de Gruyter): not read (no legal copy); the sources defer to it for the Hermitian form, the splitting axiom and λ(M). R01 rests on Andersen–Petersen (13) and the encircling identity instead.
- Etingof–Gelaki–Nikshych–Ostrik §8.27.9: cited as motivation only; not opened this round.
- The correspondence between the TeX labels in the README and the theorem numbers: the labels are not visible in the rendered texts; matched by content.

## Source issues

- **Error** in Andersen–Petersen (arXiv 1602.04907v2) at Proposition 11.4.4, (28), Definition 14.0.2, (44) and (49): the source says same-component gluing scales the pairings by `D⁴ dim(i)⁻¹`, normalised by `D^(−4g)`; it should be `D dim(i)⁻¹` and `D^(−g)`, as its own (37) and (13) give; affects a stated result.
- **Error** in Andersen–Petersen at §5.1, before Definition 5.1.1: the source says the map collapsing the blown-up circles is an isomorphism on first homology; it should be a surjection with kernel spanned by boundary classes (annulus to sphere); affects nothing.
- **Misprint** in Andersen–Petersen at §14, before Proposition 14.0.10: the source prints an author's working note about corrected formulas in the running text; it should be removed; affects nothing.

## For the human reviewers

- Venues: three of the four primary sources (Andersen–Ueno, Andersen–Petersen, Bakalov–Kirillov) carry no journal reference on arXiv; I did not confirm their published versions on a publisher's page.
- The README cites the sources by arXiv version and TeX label and says "No PDF or image was viewed" in the description; the published numbering was not compared with the preprints.
