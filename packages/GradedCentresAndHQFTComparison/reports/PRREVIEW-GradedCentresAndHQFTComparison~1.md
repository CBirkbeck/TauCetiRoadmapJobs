# Review of GradedCentresAndHQFTComparison (pull request #6725 at 56fc70a)

**Verdict:** needs changes

**Summary.** Needs changes: two findings. The surgery graph HQFT of 3.2, on which the whole comparison of Layer 4 rests, is cited to two places that both hand its construction to a book outside the references, and its non-degeneracy, which 4.2 uses, is not a target; and the state-sum HQFT of a spherical G-fusion category for finite G is constructed both in 3.3 and in the open roadmap CrossedModuleHomotopyStateSums. Every formula, degree and normalisation I recomputed or read at its locator is right, including the three corrections the README makes to its sources. There are five small corrections and three format notes, none blocking; nothing is left for a human beyond the note on the unread books.

## R01 (P2) — The surgery graph HQFT of 3.2 is cited to sources that do not construct it, and its non-degeneracy, which 4.2 needs, is not a target

Section 3.2 asks an implementer to "construct the graph HQFT on 3.1's cobordisms, using the source surface Hom-space formula and the actual gluing maps", with sources [II] §§11–13 and [III] §8.2. Neither contains the construction. [II] §13.3 says the extension of the closed invariant to an HQFT is given in Turaev's book *Homotopy Quantum Field Theory*, Chapter VII, for the strict G-modular categories of that book, and that the same method applies; it then gives formula (63), which is the isomorphism type of the module of a closed surface and nothing more. [III] §8.2 says that the methods of that book and of [II] yield a non-degenerate graph HQFT extending τ_B, and records formulas (8) and (9). So the README has no definition of τ_B(Σ) as a module (only its isomorphism class), no definition of the map of a G-cobordism with a coloured graph, and no locator where either is found; "the actual gluing maps" refers to nothing a reader can open.

The same gap reaches 4.2. The proof of [III] Theorem 8.2 (§12) reduces the isomorphism to (a) and (b) because τ_(Z_G(C)) is non-degenerate, quoting §8.2 for it. The README's 4.2 speaks of "a nondegenerate functor" and "the source nondegenerate graph-cobordism pairings", but no section states as a target that the surgery graph HQFT is non-degenerate (its surface modules are spanned by the vectors of graph-coloured fillings).

The smallest change, in 3.2: say what τ_B(Σ) and the cobordism maps are (for instance through standard handlebodies with coloured graphs and surgery presentations of cobordisms, as the open TuraevViroCentreComparison §0.2 does for G = {e}), add non-degeneracy as a stated target, and give the primary locator, Turaev's book Chapter VII, as [II] §13.3 does, noting that it treats strict crossings so the non-strict case is proved here. I could not read that book, so I do not vouch for its numbering.

## R02 (P2) — For finite G the state-sum HQFT of a spherical G-fusion category has two owners: 3.3 here and CrossedModuleHomotopyStateSums §§1.2, 2.2, 3.1

The open roadmap CrossedModuleHomotopyStateSums (pull request #6715) builds labelled skeletons, the four primary moves with their label rules, the closed state sum, the outgoing normalisation `D^v(σ₁) d(d₁)⁻¹`, cylinder projectors and the HQFT for a finite crossed module χ, and its §3.1 specialises to χ = (1 → G): its Summary says this "gives the state-sum HQFT associated with a spherical G-fusion category" and its scope says it covers that direction through χ = (1 → G). Section 3.3 here builds the same G-skeletons, moves, normalisation `D^(|A_out|)/dim(A_out)` and projectors for every discrete G. For finite G over a field these are one object planned twice, with no comparison between the two constructions stated in either text.

The README's one sentence on this, in the Sources paragraph of 3.3 (line 392), says the crossed-module construction "is a specialization; its finiteness hypotheses do not supply this arbitrary-G extension". The second half is right; the first is not what the two texts say: the crossed-module theory for general χ is not a special case of 3.3, and only its χ = (1 → G) case meets 3.3, at finite G.

The smallest change here: replace that sentence, and add a line under Scope and ownership, saying that 3.3 owns the K(G,1) state sum for arbitrary discrete G over a ring, that at finite G and field coefficients it is the HQFT that CrossedModuleHomotopyStateSums §3.1 reaches at χ = (1 → G), and which of the two texts states the identification (that §3.1 already has a comparison target with "ordinary spherical G-fusion categories", which can name 3.3 as its other side). The alternative is to consume its §§1.2 and 2.2 for finite G and build only the extension to infinite G here.

## C01 — The only declaration of `Suggested.lean` closes in one line and asks an implementer for nothing

`relativeCentreHom_comp` quantifies over three arbitrary families of isomorphisms with no naturality or tensor law, and its conclusion is algebra on its two hypotheses: on a copy of the file it is proved by `intro Y; simp [hg, reassoc_of% hf]`. It is the composition argument Mathlib already carries for `CategoryTheory.Center.Hom` (file `Mathlib/CategoryTheory/Monoidal/Center.lean`), written for a family indexed by a function `F : D → C`. If it is kept as a sanity check on the direction of the square of 0.2, say so in its docstring; if a statement about the relative centre is meant, the one 0.2 names is the comparison of the relative centre at D = C with `Center C`.

## C02 — The module docstring does not name the headline theorems or say which carriers they lack

The docstring says the graded components, crossing, coends and graph-HQFT comparison are "construction targets in the README", but not which theorems the roadmap is for nor why they are absent. They are: G-modularity of the relative centre of a spherical G-fusion category over an algebraically closed field with nonzero neutral dimension (2.1), and the monoidal natural isomorphism of the state-sum and surgery graph HQFTs (4.2). Neither is statable at the pins: neither library has a group-graded monoidal category with a crossing, a relative centre, or a category of G-surfaces and G-cobordisms (the pinned Tau Ceti has cobordisms of knots only, under `TauCeti/KnotTheory/Cobordism`). One sentence each in the docstring would do.

## C03 — Two targets of 2.1 are cited to places that assert them and take the proof from elsewhere

Section 2.1 asks for invertibility of the S-matrix of `Z(C_e)` when `dim(C_e) ≠ 0` "by the same averaging and coend pairings", and for `Δ₊ = Δ₋ = D`, with sources [GC] Theorem 5.1, Lemmas 5.2–5.4, §§6, 9 and [III] §2.8. In [GC] the modularity of the neutral centre is not proved by those lemmas: §5.5 takes it from Müger's Theorem 1.2 ([GC]'s reference [Mü]). In [III] §2.8 the equality of the Gauss sums with `dim(C_1)` is quoted from Theorem 5.4 of the authors' monograph. Lemmas 5.3–5.4 and §9 give semisimplicity of the relative centre, not non-degeneracy. Name those two results in the Sources line as the places the cited sources point to, or sketch how the averaging map yields the inverse of S, so that the route is more than a phrase.

## C04 — "The reference book" in 4.2 has no referent, and [EGNO] is listed but cited by no statement

Line 446 says no lemma "is assumed from the reference book". The only book in References is [EGNO], which no section cites. The book that [III] actually leans on is the Turaev–Virelizier monograph *Monoidal Categories and Topological Field Theory* ([III]'s reference [TV5]): the proof of Theorem 10.1, formulas (12), (13) and (16), and the comparison lemma used in §12 are each obtained there "by repeating" a proof of that monograph (its Theorems 15.7, 16.1, 16.2, §17.4 and Lemma 17.2, as [III] numbers them). Since 3.3, 4.1 and 4.2 make all five into targets proved here, add the monograph to References with those numbers and name it at line 446; and either cite [EGNO] §§8.24, 8.27.4, 8.27.9 where they are used or drop the entry.

## C05 — The second control of 1.1 needs the grading group to be trivial

"In Vec_(C₂), with V the sum of both homogeneous lines" (line 182) cannot be read with Vec_(C₂) graded by C₂: V would not be homogeneous and φ_V is not defined. With G trivial, C = C_e = Vec_(C₂) and A the unit with the sign half-braiding, the stated values are right: I get `2π = [[1,−1],[−1,1]]` on the diagonal block and coefficient −1 for Γ on the odd line. Say that the control is the ungraded case G = {e} and that "odd" refers to the internal C₂-degree.

## N01 — Three slips of wording

Conventions, line 57: "v*:V*⊗V→1" should read `v_V`, the name used from 1.1 on. Section 2.1, line 232: "indecomposable morphisms are zero or invertible" should be morphisms between indecomposable objects (in a category where monomorphisms split, [GC] Lemma 9.1). Section 4.1: the vectors [J] are defined for all J in Z_α(C) and form a basis for J in a representative set J_α of its simple objects.

## N02 — The locator of the corrected sentence of [GC] in 1.2

The inclusion `F_α(C_β) ⊂ Z_β(C)` is not the last sentence before Lemma 10.3; it is the sentence following the display that defines `F_α(X) = (Z_α(X), σ^α_X)` in §10.1, before the paragraph that names the α-free functor.

## N03 — Form of the Lean file

The namespace is `GradedCentresAndHQFTComparison` rather than `TauCetiRoadmap.GradedCentresAndHQFTComparison`, the docstring title is not of the form "…: target signatures", and the README does not mention the declaration by name.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 graded carrier, non-singular, G-fusion | [GC] §§3.1, 4.1, 5.3; [I] §4.2, Lemma 4.1; [III] §2.6 | conditions (a)–(d) match; non-singular = pure, split idempotents, invertible left dimension per degree; `Σ_{i∈I_g} dim_l dim_r = dim(C_1)` for every g | agrees | none |
| 0.2 relative centre, morphisms, D = C, D = {1} | [GC] §4.2 eq. (17); Mathlib `Center.Hom.comm` | README square `(id⊗f)σ = ρ(f⊗id)`; Mathlib `f ▷ U ≫ β' = β ≫ U ◁ f`: same direction. D = {1}: σ₁ = id forced, naturality in End(1) = purity | agrees | C01 |
| 1.1 π, γ, Γ, Γ⁻¹, δ, tensorator, unit | Hilbert V = ℂ², A = 𝟙; Vec_(C₂), G trivial, sign half-braiding | `2π = [[1,1],[1,1]]`, pq = 1, Γ = id, `Γ⁻¹` without `d_V⁻¹` gives 2; sign case `2π = [[1,−1],[−1,1]]`, Γ coefficient −1 | agrees | C05 |
| 1.1 δ^(U,V) as written (b̃_U, Γ⁻¹, p^U) against [GC] display | algebra with Lemma 4.7(b) and `p^U = d_U⁻¹ (v_U⊗id)(id⊗Γ^U)` | README composite `= d_U⁻¹ · d_U · δ = δ`; direction φ_V → φ_U as in the display and Lemma 4.7(b) | agrees; 4.6(a) misprinted | none |
| 1.1 left and reversal adapters | T_g = φ_(g⁻¹); TensorGroupActionsAndEquivariantization §3.1 | `T_gT_h ≅ φ_((gh)⁻¹) = T_gh`; `T_g(C_h) ⊂ C_(ghg⁻¹)`; `τ⁻¹_(T_gY,X): X⊗Y → T_gY⊗X`; on C^rev degree `(|Y||X|)⁻¹ = |X|⁻¹|Y|⁻¹` | agrees with supplier's left convention | none |
| 1.2 Z_g, F_g, degrees, σ from module action | [GC] §§8.3–8.4, Lemma 8.4(b), §10.1, Thm 10.4 | `Z_g(C_h) ⊂ C_(g⁻¹hg)`; `Z_gZ_h → Z_hg` (V⊗Y ∈ C_hg); `σ_Y = (id⊗r)∂`; `UF_g = Z_g` so `F_g(C_h) ⊂ Z_(g⁻¹hg)` | agrees; source inclusion wrong as README says | N02 |
| 2.1 relative semisimplicity, G-modularity, Gauss sums | [GC] Thm 5.1, Lemma 5.4 ("not necessarily full"); Vec; Vec_(C₂); Vec_(C₃) | Δ± = 1 = D; toric code twists 1,1,1,−1: Δ± = 2 = D; `Σ_{a,b∈ℤ/3} ω^(ab) = 3 = D`; dim Z = D² = 1, 4, 9 | agrees | C03 |
| 2.2 H → G examples | S₃ → C₂; ℤ → ℤ; char 3; [GC] §§3.5, 5.6 | D = 3, dim Z_e = 9, total 9+9 = 18, `|G|·18 = 36 = dim Z(Vec_(S₃))`; D = 0 in char 3; `σ_(k[k])` sends M_h to M_(k⁻¹hk) as §3.5 requires | agrees; §5.6 subscript misprinted | none |
| 3.1 G-surfaces, tracks, coloured graphs | [III] §§3–7 headings and §§8.1; [II] §§5–10 headings | pointed closed oriented surfaces with classes of maps to K(G,1); relation `∏[α_i,β_i]∏μ_i^(ε_i) = 1`, `[α,β] = α⁻¹β⁻¹αβ` | agrees | none |
| 3.2 closed surgery invariant | [II] §12.3, Thm 13.1, Remarks 13.2; S³; S¹×S² | `τ = Δ₋^σ r^(−σ−n−1) F`; anomaly-free: `r^(−n−1)ΣΠdim·F` = [III] (9); τ(S³) = D⁻¹; τ(S¹×S²) = D⁻²·D² = 1 | agrees | none |
| 3.2 surgery graph HQFT | [II] §13.3; [III] §8.2 | both defer the construction to a book; only (63)/(8) given | unsupported | R01 |
| 3.3 state sum, gluing, projectors, S³ formula | [I] Thms 7.1, 8.2, 8.4, §8.4, Lemma 8.3; [III] (11), (12) | weights `(dim c(r))^χ`, `D^(−|P|)`; outgoing `D^(|A₁|)/dim(A₁)` (`|P| = |P₀|+|P₁|−|A₁|`, χ drops by 1 per edge); `p(A₁,A₂)p(A₀,A₁) = p(A₀,A₂)`; `|S³| = D⁻¹` both ways | agrees; Lemma 8.3 misprints M | R02 |
| 4.1 handle object, torus vector | [GC] Thm A.1; [III] (13), (15), (16), §11.2 | degree of `i*⊗j*⊗i⊗j` and of `(φ_αJ)*⊗J`: `α⁻¹β⁻¹αβ`; `Z_α(j)*⊗j = ⊕ i*⊗j*⊗i⊗j`; `w_α = D⁻¹Σ dim(J)[J]`; torus loops (α,1) | agrees | N01 |
| 4.2 comparison | [III] Thms 1.1–1.2, 8.1–8.2, Cor 8.3–8.5, §12 | `Z_L(w⊗…⊗w) = Σ Π(dim J_q/D)·D⁻¹F = D^(−n−1)ΣΠdim·F` = (9) | agrees; non-degeneracy unsourced | R01, C04 |
| `relativeCentreHom_comp` | one-tactic probe on a copy | closes with `intro Y; simp [hg, reassoc_of% hf]`; elaborated type keeps `[Category C] [MonoidalCategory C]` | padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorGroupActionsAndEquivariantization §3.1 | yes, main | yes | finite G, left crossing; README says so |
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4, 6.1–6.2 | yes, main | yes | scalar traces over a ring, split simple families, squared-norm dimension |
| 0.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | finite centre and comparison with the half-braiding category |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | yes, main | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §§0.1, 3.1 | yes, main | yes | `η_(g,h): T_gT_h → T_gh`; `c_(X,Y): X⊗Y → T_g(Y)⊗X` |
| 1.2 | PivotalSpherical §§3.1–3.4, 11.1–11.2 | yes, main | yes | induction functor and averaging for the full centre |
| 2.1 | PivotalSpherical §§3.1–3.4, 11.1–11.5 | yes, main | yes | §§11.3, 11.5 are characteristic zero; README keeps that |
| 2.1 | BraidedFusionAndModularData §§1.2, 2.1, 2.3, 3.1 | yes, main | yes | S-matrix, `S² = dim·E`, modular centre (char 0, ℂ), Gauss sums |
| 2.2 | ConcreteFusionCategories §§0.1–0.2 | yes, main | yes | graded carriers Vec_G^ω and tensor functors |
| 2.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1b, 3.1 | yes, main | yes | §1.1b: section formulas `c_qr`, `d_qr` for finite normal extensions |
| 3.1 | DiagrammaticCoherence §§1.1–1.4, 6.1, 7.1, 8.1–8.2 | yes, main | yes | headings and opening statements read |
| 3.1 | GeometricTopology §§1.1, 1.3, 1.5, 1.7, 5.1–5.2, 11.2–11.3 | yes, main | yes | headings read: collars, gluing, tubular neighbourhoods, surfaces, link exteriors, Dehn filling, triangulations |
| 3.2 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1 | yes, open (#6675) | yes | closed invariant only; its scope excludes state spaces and gluing, as the README says |
| 3.2 | BraidedFusionAndModularData §3.1 | yes, main | yes | |
| 3.3 | TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3 | yes, open (#6681) | yes | ungraded skeletons, moves, gluing, projectors |
| 4.2 | TuraevViroCentreComparison §3.1 | yes, open (#6718) | yes | comparison criterion and TV ≅ τ_Z at G = {e} |

- Source locators checked against the text: 46 (in [GC] 19, [I] 8, [II] 6, [III] 13).
- Library declarations opened at the pin: `CategoryTheory.HalfBraiding`, `CategoryTheory.Center`, `Center.Hom` (Mathlib/CategoryTheory/Monoidal/Center.lean); `CategoryTheory.Limits.coend` (Mathlib/CategoryTheory/Limits/Shapes/End.lean); no graded monoidal, crossed or HQFT carrier in either library.
- Cross-roadmap citations resolved: 16 rows above, 10 roadmaps (7 on main, 3 at open heads).
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: `sorry` the only warning. `#check @relativeCentreHom_comp` compared with 0.2: nothing lost.
- Pull-request text read against the head: eleven sections, one declaration, three open suppliers named; nothing contradicted.
- Downstream use: G-modularity of Z_G(C) (Summary; [GC] Theorem 5.1), 5 clauses: spherical G-fusion C → 0.1; algebraically closed field, `dim(C_e) ≠ 0` → Conventions; Z_G(C) with crossing and braiding → 0.2, 1.1; G-ribbon and G-fusion → 2.1; neutral S-matrix invertible → 2.1 (source of the proof: C03).
- Downstream use: `|·|_C ≅ τ_(Z_G(C))` as graph HQFTs (Summary; [III] Theorem 8.2), 6 clauses: category of coloured G-cobordisms → 3.1; state-sum graph HQFT → 3.3; surgery graph HQFT as a functor → 3.2, no construction given (R01); its non-degeneracy → no provider (R01); surface isomorphisms → 4.1; closed equality and comparison lemma → 4.2.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionAndModularData; the finite-G state-sum HQFT is shared with CrossedModuleHomotopyStateSums (R02, no single owner yet); the ungraded centre surgery functor stays with TuraevViroCentreComparison §0.2 and the general weighted TQFT with ModularFunctorsAndAnomalyReconstruction, both of which name this roadmap as owner of the graded comparison; relative centres, crossings and graded coends have no other owner.

Source independence: 14 passages compared with 4 sources, none shared (the README states constructions as instructions in its own order of composition; the formulas are forced); largest share [III], 12 of 32 citations, then [GC] 11; contents compared with [III] and [GC]: independent (coends precede modularity here, examples are gathered in 2.2, and Layers 3–4 interleave [I], [II] and [III]).

Research link: Layers 0–2 are the graded centre and its modularity from Turaev–Virelizier 2012 ([GC] Theorems 4.1, 5.1); Layers 3–4 are the state-sum and surgery HQFTs of Turaev–Virelizier 2012 and 2013 and their comparison (2019, [III] Theorems 1.1–1.2), which for G = {1} is the Turaev–Viro/Reshetikhin–Turaev comparison; rests on the sources read.

## Not verifiable

- Turaev, *Homotopy Quantum Field Theory*, Chapter VII (the construction of the surgery HQFT that [II] §13.3 and [III] §8.2 point to): a published book, no legal copy sought beyond its citation; this is the subject of R01.
- Turaev–Virelizier, *Monoidal Categories and Topological Field Theory* (Theorems 5.4, 15.7, 16.1, 16.2, §17.4, Lemma 17.2 as [III] cites them): not read; the README makes these targets, so no statement depends on its numbering.
- Müger's Theorem 1.2, quoted by [GC] §5.5: not opened.
- [EGNO] §§8.24, 8.27.4, 8.27.9: not opened, since no statement cites them.
- The tensorator and unit diagrams of [GC] Lemma 4.3 are figures; the text extraction does not show them. The README's composites were checked on the Hilbert-space instance only (tensorator 1, unit 1).

## Source issues

- **Misprint** in GC (arXiv:1208.5696v1) at Lemma 4.6(a), printed p. 16: the source says δ^(U,V) is a monoidal natural isomorphism from φ_U to φ_V; it should be from φ_V to φ_U, as in the display defining it and in Lemma 4.7(b); affects nothing.
- **Misprint** in GC (arXiv:1208.5696v1) at §5.6, printed p. 28: the source defines the right action of k in K through the half-braiding at the object k[s(α)]; it should be the half-braiding at k[k], which lies in the neutral component; affects nothing.
- **Error** in GC (arXiv:1208.5696v1) at §10.1, printed p. 44: the source says the α-free functor sends C_β into Z_β(C); it should be Z_(α⁻¹βα)(C), since its underlying functor is Z_α and Z_α(C_β) ⊂ C_(α⁻¹βα); affects nothing.
- **Misprint** in I (arXiv:1202.6292v2) at Lemma 8.3, printed pp. 19–20: the source writes the glued manifold M in both factors on the right of the gluing identity; it should be M₁ in the first factor and M₀ in the second; affects nothing.

## For the human reviewers

- Not tested: two books the sources defer to (Turaev's *Homotopy Quantum Field Theory*, Chapter VII; the Turaev–Virelizier monograph) were not read; [III] proves its Theorem 10.1 and formulas (12), (13), (16) only by reference to the monograph.
- Scope: the README cites arXiv first versions of four Turaev–Virelizier papers; [III]'s reference list gives journal publication for [I], [II] and [GC]; I did not check whether [III] itself is published.
