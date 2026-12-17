# Review of TuraevViroCentreComparison (pull request #6718 at 37baa51)

**Verdict:** needs changes

**Summary.** Needs changes, three findings. The surgery TQFT of §0.2 is built here and again, in general form, by the open roadmap ModularFunctorsAndAnomalyReconstruction, and its only source here recalls a book the README says was not read; §1.1 turns invariance under diagram moves into isotopy invariance without the completeness theorem for those moves, which nobody owns; and `Suggested.lean` defines its one construction by `sorry`. The formulas themselves (normalizations, the weighted intertwiner, the torus vector, the surgery identity) agree with Turaev–Virelizier and with each other on every instance computed. There are two small corrections and three format notes, and two points are left to the human reviewers.

## R01 (P2) — The surgery TQFT of §0.2 has two owners among the open roadmaps, and no source cited here proves it

§0.2 constructs the surgery functor on graph bordisms from surgery presentations with coupons, proves presentation independence and the functor laws, and derives the descent from weighted to ordinary bordisms from `Δ₊/D = Δ₋/D = 1`; the scope section claims "the anomaly-free centre surgery functor on graph bordisms". The open roadmap ModularFunctorsAndAnomalyReconstruction (pull request #6794) plans the same object for every modular category: its §2.3 is the relative ribbon-graph surgery calculus with coupons and parametrized boundary handlebodies, §§3.1–3.3 the cobordism maps and the symmetric monoidal functor, and §3.4 says "When κ=1, prove descent to the ordinary oriented ribbon-graph bordism category" and gives "the comparison interface for an anomaly-free categorical centre". Its scope hands this roadmap only "its specific TV/centre equivalence". An implementer therefore has two plans for one functor, and neither README cites the other for it.

The source line of §0.2 does not close this from the literature either. [TV] §11.1 recalls the construction in one paragraph and refers to [Tu]; §13.6 takes the graph extension and its nondegeneracy from "[Tu], Chapter IV"; the genus formula before Lemma 15.1 is "By [Tu, Chapter IV]". The References section says that book was not inspected and gives it no locator finer than "Chapters III–IV". So presentation independence, functoriality, the genus-g model and nondegeneracy have no locator into a text that proves them.

Smallest change: give the functor one owner. Either cite ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4 for the functor, its laws and the descent at κ = 1, keep in §0.2 what is special to the centre (κ = 1 from §0.1, the identification of the genus-g space with `Hom_Z(𝟙, ℋ^⊗g)`, the extension of the bordism category of TuraevViroStateSum §2.1 to graphs), and name that roadmap as a dependency in the description; or, if this roadmap is to merge first, keep §0.2 as the owner, give each of its four claims a theorem-level locator into a text that proves it, and say in the description that the other roadmap will cite §0.2 for the anomaly-free case.

## R02 (P2) — §1.1 obtains an isotopy invariant from invariance under diagram moves, but the completeness of those moves is neither a target nor supplied

§1.1 asks to "Prove invariance under the enriched-diagram local moves, relative skeleton moves and orientation/partition choices", and then builds the graph TQFT on the category of §0.2, whose morphisms are taken modulo colored ribbon isotopy. Invariance under moves gives an invariant of framed links only together with two facts the section does not state: every framed link (and every ribbon graph with coupons) in M is presented by an enriched diagram on a given skeleton, and two diagrams presenting isotopic framed links are related by the moves. [TV] §12.2 states both in two sentences and attributes the second to "[Tu]" (Chapter IX, the book the README says was not inspected); for coupons [TV] §13.6 only lists the additional moves. No cited section provides them: TuraevViroStateSum §0.2 is about moves of skeletons, with no link on them, and DiagrammaticCoherence §7.1 is completeness for framed tangle diagrams in the plane, not for diagrams on a 2-polyhedron in a 3-manifold. Without them `TV_C(M, L)` is a function of a diagram, and Lemma 12.4, the vectors `y_a` of §2.1 and the surgery identity of §2.2 all rest on it being a function of the pair.

Smallest change: add to §1.1 the two statements as targets (presentation of every framed link and coupon graph by an enriched diagram on a given s-skeleton; completeness of the eight moves and of the coupon moves for framed isotopy, with the moves that change the pre-twist by 1 and by ½ identified), with a locator into a text that proves them or a proof route from DiagrammaticCoherence §7.1 and general position on the regions and edges of the skeleton.

## R03 (P2) — `imageEquiv` in `Suggested.lean` is a definition whose body is `sorry`

`def imageEquiv … : LinearMap.range p ≃ₗ[k] LinearMap.range q := by sorry` (line 31) is data given by `sorry`, and `imageEquiv_apply` then states a property of that unspecified term. The construction has a two-line body on library carriers: `(T.submoduleMap (LinearMap.range p)).trans (LinearEquiv.ofEq _ _ h')`, where `h'` is `(range p).map T = range q`, proved by `rw [← LinearMap.range_comp, h, LinearMap.range_comp, LinearEquiv.range, Submodule.map_top]`. I elaborated this against the pinned Mathlib; with it `imageEquiv_apply` closes by `rfl`.

Smallest change: give `imageEquiv` that body. Once it has one, both declarations are statements about arbitrary vector spaces and maps that hold by unfolding, so they ask an implementer for nothing; mark `imageEquiv_apply` as a sanity check of the definition, or drop the pair and let the module docstring, which already says that the comparison of §3.1 is not statable without the carriers of §§0.1–1.1, stand alone. The pinned libraries have no 3-bordism category, framed-link carrier or surgery functor, so no headline is statable and a file that states nothing is correct.

## C01 — The description and the supplier contracts call three roadmaps on main "proposed"

The description says "#6418 supplies the relevant centre/modular section contracts. These remain proposed suppliers", and the supplier contracts say of BraidedFusionAndModularData "These are proposed #6418's sections, head ce8b216…". BraidedFusionAndModularData and TensorMoritaAndCentres are on main, already at this pull request's merge base, with the cited sections (§§0.2, 1.2, 2.1, 2.3, 3.3 and §§3.1–3.2). Text that would be right: "BraidedFusionAndModularData, TensorMoritaAndCentres and PivotalSpherical are on main; TuraevViroStateSum and ReshetikhinTuraevSurgeryInvariants are open and merge first."

## C02 — The needs line of §3.1 omits the supplier of `τ_C` for a modular C

The fourth paragraph of §3.1 states `TV_C(M) = τ_C(M) τ_C(−M)` for a modular C with rank r, `r² = D`. Here `τ_C` is the weight-zero invariant of a modular category with possibly nontrivial anomaly, which is ReshetikhinTuraevSurgeryInvariants §2.1, and the passage to `−M` is the mirror statement of its §1.2; the needs line (line 310) lists neither. Add "ReshetikhinTuraevSurgeryInvariants §§1.2, 2.1". Those sections do not state multiplicativity of the invariant over a Deligne product, so that step is part of this target; a clause saying so would help an implementer.

## N01 — Pull-request numbers and commit hashes in the supplier contracts

Lines 346, 351 and 358 name pull requests and head commits; a reader a year from now cannot resolve them. Cite the roadmaps by name and section only.

## N02 — TeX-style subscripts outside code spans, and the Lean namespace

Thirteen formulas write `_{…}` in running text or unfenced displays (for example `Σ_{i∈I} d_i²` in Conventions, the displays of §§0.1, 0.2, 1.1, 1.2, 2.1, 2.2); put them in code spans or indented code blocks. The Lean file's namespace is `TuraevViroCentreComparison`, where the house form is `TauCetiRoadmap.TuraevViroCentreComparison`.

## N03 — The References section narrates how the sources were read

"Selected actual HTML mathematical statements and proof excerpts were inspected" and "is not claimed independently inspected for this contribution" describe the preparation of the text, not the mathematics. The second fact matters (see R01 and R02) and belongs in the description.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 centre Gauss sums `Δ₊ = Δ₋ = D`, `dim Z(C) = D²` | `Vec_{ℤ/2}` (toric code, twists 1,1,1,−1); `Rep(S₃)` | Δ₊ = 1+1+1−1 = 2 = D, dim Z = 4 = 2²; D = 1+1+4 = 6, dim Z = 36. [TV] Theorem 10.3 states both | holds | none |
| 0.1 averaging projector, image `Hom_Z(A,B)` | `Vec_k`; `Vec_k(S₃)`, A = 𝟙, B = ℋ | Vec: π = id, ℋ = 𝟙. S₃: `Hom_C(𝟙,Uℋ)` has dim 6·3 = 18 (commuting pairs); rank π = 3+3+2 = 8 = number of simples of Z | holds; matches [TV] Lemma 10.2 | none |
| 0.1 `Uℋ ≅ ⊕ i*⊗j*⊗i⊗j` | dimension count | Σ dᵢ²dⱼ² = D²; Σ_a d_a² = dim Z = D² | consistent | none |
| 0.2 genus model `τ_Z(Σ_g) ≅ Hom_Z(𝟙, ℋ^⊗g)` | g = 0, g = 1, `Vec(S₃)` | g = 0: dim 1; g = 1: Σ_a dim Hom(𝟙,a*⊗a) = card J (= 8 for S₃), as [TV] proof of Lemma 13.3 uses | formula sound; ownership and source: R01 | R01 |
| 1.1 link state sum, `TV_C(S³,L) = D⁻¹F_Z(L)` | empty L; unknot of framing f | D⁻¹; D⁻¹θ_a^f d_a; parity 2n_a + Σε_x even as in [TV] Lemma 12.2 | formulas match (17), Lemma 12.4; move completeness: R02 | R02 |
| 1.2 `(κt) p (κt)⁻¹ = π`, κ = ∏ d_{j_r} | block (i,j)→(k,l) | p has factor d_i d_j/D, π has d_i d_l/D; conjugation by κ multiplies by d_l/d_j: equal. Without κ they differ unless d_l = d_j | holds; [TV] (25) | none |
| 2.1 `w = D⁻¹ Σ d_a y_a`, pairing `D⁻¹S_ba` | glue to S¹×S²; +1 unknot | D⁻²Σ d_a² = D⁻²·D² = 1 = TV(S¹×S²); D⁻²Σ d_a²θ_a = D⁻²Δ₊ = D⁻¹ = TV(S³) | holds; [TV] Lemma 13.3 | none |
| 2.2 `TV_C(M,K) = D^(−N−1) Σ ∏d_a F_Z(K∪L_a) = τ_Z(M,K)` | N = 0; N = 1 framing 0, ±1; supplier formula | D⁻¹F_Z(K); 1; D⁻¹. Supplier: D^(−m−1)κ^(−(e₊−e₋))F(L(Ω)) with κ = 1 gives the same | holds; [TV] (18) | none |
| 2.2 calibration | S³, S¹×S², M#N at M = N = S³; `Rep(S₃)`; rank −D | D⁻¹; 1; D·D⁻¹·D⁻¹ = D⁻¹ = TV(S³); 1/6; −1/6 | Checks true and discriminating | none |
| 3.1 comparison criterion | route | equal closed values give equal pairing matrices; rank = dim τ_Z(Σ) = dim TV_C(Σ), so TV filling vectors are a basis | route closes; [TV] §13.6 | none |
| 3.1 `TV_C(M) = τ_C(M)τ_C(−M)`, rank r, r² = D | sign of r; S³ | r^(−σ−N−1)·r^(σ−N−1) = D^(−N−1), independent of the sign; r⁻² = D⁻¹ | holds; [TV] Introduction | C02 |
| 3.1 Morita transport with ribbon and rank premise | against [TV] Cor. 11.5 | source assumes only a braided equivalence of centres; README assumes more | not an overclaim | none |
| `imageEquiv`, `imageEquiv_apply` | real body on a probe copy | body by `submoduleMap` and `ofEq` elaborates; `imageEquiv_apply` is `rfl` | sorry'd data | R03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4, 11.1–11.5 | yes (main) | yes | 11.2 gives the scalar `dim C · id`; 11.5 the ribbon centre |
| 0.1 | BraidedFusionAndModularData §§2.3, 3.3 | yes (main) | yes | 2.3 modular over ℂ, factorizable over k; 3.3 the S-criterion over k |
| 0.2 | TuraevViroStateSum §2.1 | yes (open) | yes | PL bordism category, no graphs |
| 0.2 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1 | yes (open) | yes | closed manifolds and links only; no bordism maps |
| 0.2 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | |
| 0.2 | GeometricTopology §§1.1, 1.3, 5.2, 11.2–11.3 | yes (main) | yes | 1.1, 1.3 are smooth; PL comparison through 11.2–11.3 |
| 1.1 | TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3 | yes (open) | partly | skeleton moves only; diagram moves are R02 |
| 1.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | partly | planar tangle completeness only; R02 |
| 1.1 | PivotalSpherical §§2.1, 3.1–3.4 | yes (main) | yes | |
| 1.2 | TuraevViroStateSum §§0.1, 2.1–2.3 | yes (open) | yes | cylinder projector and its normalization |
| 1.2 | PivotalSpherical §§3.1–3.4 | yes (main) | yes | |
| 2.1 | BraidedFusionAndModularData §§2.1, 3.3 | yes (main) | yes | |
| 2.1 | ReshetikhinTuraevSurgeryInvariants §§0.2, 1.1 | yes (open) | yes | |
| 2.2 | ReshetikhinTuraevSurgeryInvariants §§0.2, 1.2, 2.1 | yes (open) | yes | 2.1 formula agrees at κ = 1 |
| 2.2 | TuraevViroStateSum §§2.1–2.3 | yes (open) | yes | |
| 3.1 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | braided transport only, as the README says |
| 3.1 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | |
| 3.1 | PivotalSpherical §6.4 | yes (main) | yes | Deligne product |

- Source locators checked against the text: 21 in [TV] (Lemma 10.2, Theorem 10.3, §11.1, Theorems 11.1–11.2, Lemma 11.3, §11.2 with Corollary 11.5, §§12.2–12.6 with Lemmas 12.2, 12.4, Theorem 12.3, §§13.1–13.6 with Lemmas 13.1–13.3 and (18), §14.6 with (23), Lemma 15.1 with (25), the Introduction); 0 found wrong.
- Library declarations opened at the pin: `TauCeti.RibbonCategory` (TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean), `CategoryTheory.Center` (Mathlib/CategoryTheory/Monoidal/Center.lean); no 3-bordism category or framed-link carrier found (only knot cobordisms under TauCeti/KnotTheory/Cobordism).
- Cross-roadmap citations resolved: 18 (table above); 0 missing, 2 partial.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (two); `#check`-level comparison of the two elaborated types with §1.2 shows no lost binder.
- Automatic checks: three failed (TeX-style syntax, pull-request numbers, a sorry'd definition); all three are real and appear as N02, N01 and R03.
- Downstream use: `TV_C ≅ τ_Z` as symmetric monoidal functors on graph bordisms ([TV] Theorem 11.2), 8 clauses: spherical fusion C over k → Tau Ceti and PivotalSpherical; ribbon modular centre → PivotalSpherical §11.5, BraidedFusionAndModularData §§2.3, 3.3; Δ± = D → §0.1; graph bordism category → §0.2 on TuraevViroStateSum §2.1; `TV_C` on graphs → §1.1 (isotopy invariance lacks a provider, R02); `τ_Z` → §0.2 (two owners, R01); equal dimensions → §1.2; closed equality and criterion → §§2.2, 3.1.
- Downstream use: `TV_C(M) = τ_Z(M)` for closed M ([TV] Theorem 11.1), 4 clauses: `TV_C(M)` → TuraevViroStateSum §1.2; `τ_Z(M)` → ReshetikhinTuraevSurgeryInvariants §2.1; torus basis and vector → §§1.2, 2.1; surgery formula → §2.2.

Overlap check: read ModularFunctorsAndAnomalyReconstruction, GradedCentresAndHQFTComparison, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, BraidedFusionAndModularData, DiagrammaticCoherence; the anomaly-free surgery functor on ribbon-graph bordisms is shared with ModularFunctorsAndAnomalyReconstruction (R01, owner to be chosen); GradedCentresAndHQFTComparison cites §3.1 here as a consumer; nothing else shared.

Source independence: 9 passages compared with 1 source ([TV]: Lemma 10.2, Theorem 10.3, §11.1, §12.3, Lemma 12.2, §13.2, Lemma 13.3, §13.6, Lemma 15.1), none shared; largest share [TV], all but two of the locators; contents compared with [TV]: independent (Layer 0 draws on §§10, 11.1, 14; §1.1 on §12; §1.2 on §15; Layer 2 on §§13.1–13.5; Layer 3 on §13.6, an order forced by the needs lines). [Tu] and EGNO §8.27.9 were not read.

Research link: The headline is Turaev–Virelizier's theorem (arXiv:1006.3501, Theorems 11.1–11.2) that the state-sum TQFT of a spherical fusion category is the Reshetikhin–Turaev TQFT of its centre, resting on Müger's modularity of the centre; rests on the source read and the README.

## Not verifiable

- [Tu] Turaev, *Quantum Invariants of Knots and 3-Manifolds*, Chapters III, IV and IX: no legal copy; the surgery TQFT, its nondegeneracy, the comparison criterion and the diagram-move theorem were checked only as [TV] restates them.
- EGNO §8.27.9: cited for context only; not opened this round.
- The displayed formulas of [TV] (16), (17), (20)–(24) and the trivial-component formula of §12.4 are partly pictures; the text extraction keeps only their surroundings, which agree with the README.

## Source issues

- **Misprint** in TV at Lemma 15.1, proof, printed page 64: the source says the Hom space of the centre is the image of an "involutive" endomorphism π; it should be idempotent, as Lemma 10.2 states (π is a projector); affects nothing.

## For the human reviewers

- Scope: the README restricts to characteristic zero (Conventions, line 22) while [TV] Theorems 11.1–11.2 hold over any algebraically closed field with dim C ≠ 0; the cause is the characteristic-zero hypotheses of PivotalSpherical §§11.3–11.5 and BraidedFusionAndModularData §3.3.
- Not tested: [Tu], which [TV] relies on for the surgery TQFT and the diagram moves, could not be read; the README itself says it was not inspected.
