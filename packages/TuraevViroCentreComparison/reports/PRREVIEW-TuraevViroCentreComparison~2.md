# Review of TuraevViroCentreComparison (pull request #6718 at 930351e)
**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the surgery functor now has one owner, the presentation and completeness of enriched diagrams are targets of §1.1 with sources, and the Lean file has no `sorry`), and every formula recomputed agrees with Turaev–Virelizier and with the suppliers at their heads. There are two small corrections and two format notes, none blocking. One point is left to the human reviewers: Turaev's book could not be read, so its locators were not checked.

## C01 — `metadata.toml` lacks `core = true`

`TauCetiRoadmap/TuraevViroCentreComparison/metadata.toml` holds only `topic = "math.GT"`. The roadmap builds low-dimensional topology and tensor-category algebra, which are core areas (GeometricTopology and DiagrammaticCoherence on main both carry the key), and a core roadmap without the key is passed over by workers that choose their own work. Add the line `core = true` after the topic.

## C02 — In §3.1 the premise that the ribbon equivalence of centres "preserves the distinguished rank" follows from the others

The Morita-transport paragraph of §3.1 (line 368) asks for "a ribbon equivalence of their inherited centres that preserves the distinguished rank". By §0.1 the rank is `D = Δ₊(Z(C)) = Σ_a d_a² θ_a`, a Gauss sum, and a ribbon equivalence preserves dimensions and twists, hence Gauss sums; so `D_C = D_C′` is a consequence, not a further premise. As written an implementer carries a hypothesis no proof uses. The paragraph would read correctly as "a ribbon equivalence of their inherited centres (which preserves the rank, since `D = Δ₊`)"; the caution about braided-only equivalences in the next sentence stays as it is.

## N01 — §§2.1 and 2.2 use Dehn filling but name the geometry only in words

The needs line of §2.2 ends "geometric boundary gluing and finite sums", and §2.1 glues solid tori to link exteriors with no geometric citation. Both reach GeometricTopology §§1.3 and 5.2 only through §0.2. Naming `GeometricTopology §§1.3 and 5.2` on those two lines would let them be scheduled without reading §0.2's list.

## N02 — Two library names without their namespace

"From Mathlib and Tau Ceti" writes `Center` and `Center.forget`; the declarations are `CategoryTheory.Center` and `CategoryTheory.Center.forget`.

## Verified sound

Previous findings, at this head:

- R01 (two owners of the surgery functor, no source): repaired. §0.2 now opens "Use the ordinary ribbon-graph bordism category and surgery functor of ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4"; the scope section gives that roadmap the functor and its descent; [Tu] locators are given to the page. The supplier's §3.4 states the descent at κ = 1 and its scope leaves "its specific TV/centre equivalence" here.
- R02 (completeness of diagram moves missing): repaired. §1.1 now has "Prove that two enriched link diagrams present isotopic framed oriented links precisely when a finite sequence of Ω₁,…,Ω₈ and their inverses … relates them", the presentation statement, and the coupon-graph version with a general-position route; T93 Theorem 7.1 (p. 156) states the graph version.
- R03 (`sorry` in a definition): repaired. `imageEquiv` has the `submoduleMap`/`ofEq` body; the file elaborates with no warning.
- C01, C02, N01, N02, N03: repaired (no pull-request numbers or hashes in the README; §3.1 cites ReshetikhinTuraevSurgeryInvariants §§1.2, 2.1 and owns Deligne multiplicativity; formulas in Unicode; namespace `TauCetiRoadmap.TuraevViroCentreComparison`; References give locators only).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `Δ₊ = Δ₋ = D`, `dim Z(C) = D²` | toric code; `Rep(S₃)` | 1+1+1−1 = 2 = D, dim Z = 4; D = 1+1+4 = 6, dim Z = 36. TV Theorem 10.3 (TV line 1953) states both | holds | none |
| 0.1 averaging projector, image `Hom_Z(A,B)`; Check on `Vec(S₃)` | `Vec`; `Vec(S₃)`, A = 𝟙, B = ℋ | Vec: π = id. S₃: commuting pairs 6·3 = 18; conjugation orbits 3+2+3 = 8 = simples of Z(C) | holds; TV Lemma 10.2 | none |
| 0.1 `Uℋ ≅ ⊕ i*⊗j*⊗i⊗j` | dimension | Σ dᵢ²dⱼ² = D² = Σ_a d_a² | consistent with TV (23) as used in §15 | none |
| 0.2 κ = 1 and descent; genus model | κ with rank D; g = 0, 1 | Δ₊/D = D/Δ₋ = 1; g = 0: dim 1; g = 1: card J. Supplier handle factors `X_a⊗X_a*` against `a*⊗a` here: adapter is a stated target | holds; TV §15 before Lemma 15.1 | none |
| 0.2 filling generation | route | each summand `Hom_Z(𝟙, a₁*⊗a₁⊗…)` realised by a handlebody with one coupon; tensor products for disconnected Σ | route closes; TV §13.6 asserts it from [Tu] IV | none |
| 1.1 pre-twist conventions | Ω₁, Ω₄ in TV and T93 | TV §12.2: Ω₁ −1, Ω₄ +½; T93 §7d (p. 155): Ω₁ −1, Ω₄ −½. README records both and asks for the adapter | holds | none |
| 1.1 state sum, parity, trivial components, `TV(S³,L) = D⁻¹F_Z(L)` | empty L; unknot framing f | D⁻¹; D⁻¹θ_a^f d_a; `2n_a + Σε_x` even (TV Lemma 12.2); TV §12.4, (17) | holds | none |
| 1.2 `(κt)p(κt)⁻¹ = π`, κ = ∏ d(jᵣ) | block (i,j)→(k,l) | p: d_i d_j/D; π: d_i d_l/D; conjugation multiplies by d_l/d_j: equal; without κ unequal unless d_l = d_j | holds; TV (25) | none |
| 2.1 `w = D⁻¹ Σ d_a y_a`; pairing `D⁻¹S(b,a)` | glue to S¹×S²; +1 unknot | D⁻²Σd_a² = 1; D⁻²Σd_a²θ_a = D⁻²Δ₊ = D⁻¹ | holds; TV Lemma 13.3 | none |
| 2.2 `TV_C(M,K) = D^(−N−1) Σ ∏d F_Z(K∪L) = τ_Z(M,K)` | N = 0; N = 1, framing 0, ±1; supplier formula | D⁻¹F_Z(K); 1; D⁻¹; supplier `D^(−m−1)κ^(−(e₊−e₋))F(L(Ω))` at κ = 1 is the same | holds; TV (18) | none |
| 2.2 calibration and Check | S³, S¹×S², S³#S³; `Rep(S₃)`; rank −D | D⁻¹; 1; D·D⁻¹·D⁻¹ = D⁻¹; 1/6; −1/6 | true and discriminating | none |
| 3.1 comparison criterion | the linear-relations step | β_τ(Σ) = τ(Σ) by nondegeneracy and duality; dim β_TV = dim τ(Σ) = dim TV(Σ) forces span = TV(Σ), radical 0; then naturality by gluing, monoidality since product fillings span | route closes; TV §13.6 | none |
| 3.1 `TV_C(M) = τ_C(M)τ_C(−M)`, rank r, r² = D | product rank; κ; S³ | r·r = D; κ_C·κ_C⁻¹ = 1; Δ₊Δ₋ = D; r⁻¹·r⁻¹ = D⁻¹ | holds; TV Introduction (TV line 79–83) | none |
| 3.1 transport along a ribbon equivalence of centres | rank premise | D = Δ₊(Z(C)) is a ribbon invariant, so the rank premise is implied | true, premise redundant | C02 |
| `imageEquiv`, `imageEquiv_apply` | elaboration | real body; `rfl` proof; marked a sanity check in its docstring | no `sorry`; no headline statable | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4, 11.1–11.5 | yes (main) | yes | 11.2 is the scalar `dim C · id`; 11.5 the ribbon centre |
| 0.1 | BraidedFusionAndModularData §§2.3, 3.3 | yes (main) | yes | 2.3 factorizable over k, modular over ℂ; 3.3 the S-criterion over k; assembly over k is §0.1's target |
| 0.2 | TuraevViroStateSum §2.1 | yes (open) | yes | PL bordism category without graphs |
| 0.2 | ModularFunctorsAndAnomalyReconstruction §§2.2–2.3, 3.1–3.4 | yes (open) | yes | handle modules, relative graph surgery, functor, descent at κ = 1 |
| 0.2 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1 | yes (open) | yes | 2.1: `τ(S³) = D⁻¹`, weight-zero formula |
| 0.2 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | |
| 0.2 | GeometricTopology §§1.1, 1.3, 5.2, 11.2–11.3 | yes (main) | yes | |
| 1.1 | TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3 | yes (open) | yes | skeleton calculus; diagram completeness is now this section's target |
| 1.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | 7.1 has framed tangles with coupons and the coupon-turn relation |
| 1.1 | PivotalSpherical §§2.1, 3.1–3.4 | yes (main) | yes | |
| 1.2 | TuraevViroStateSum §§0.1, 2.1–2.3 | yes (open) | yes | cylinder projector with outgoing factor |
| 1.2 | PivotalSpherical §§3.1–3.4 | yes (main) | yes | |
| 2.1 | BraidedFusionAndModularData §§2.1, 3.3 | yes (main) | yes | |
| 2.1 | ReshetikhinTuraevSurgeryInvariants §§0.2, 1.1 | yes (open) | yes | |
| 2.2 | ReshetikhinTuraevSurgeryInvariants §§0.2, 1.2, 2.1 | yes (open) | yes | relative surgery theorem for links; coupons via §0.2 |
| 2.2 | TuraevViroStateSum §§2.1–2.3 | yes (open) | yes | |
| 3.1 | ReshetikhinTuraevSurgeryInvariants §§1.2, 2.1 | yes (open) | yes | mirror statement and τ normalization |
| 3.1 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 3.1 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | |
| 3.1 | PivotalSpherical §6.4 | yes (main) | yes | Deligne product |

- Source locators checked against the text: 19 in TV (Lemma 10.2, Theorem 10.3, §11.1, Theorems 11.1–11.2, Lemma 11.3, Corollary 11.5, §12.2 with Figure 9's pre-twists, §12.3, Lemma 12.2, §12.4, Theorem 12.3, Lemma 12.4 and (17), Lemmas 13.1–13.3, (18), §13.6, Lemma 15.1 with (25), Introduction); 3 in T93 (§7c presentation p. 153, §7d pre-twists p. 155, Theorem 7.1 p. 156); 1 in EGNO (§8.27.9, pp. 271–272); 0 found wrong.
- Library declarations opened at the pin: `CategoryTheory.Center`, `CategoryTheory.Center.forget` (Mathlib/CategoryTheory/Monoidal/Center.lean), `CategoryTheory.Limits.end_` (Mathlib/CategoryTheory/Limits/Shapes/End.lean), `TauCeti.RibbonCategory` (TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean); no 3-bordism, framed-link or ribbon-graph carrier at the pins.
- Cross-roadmap citations resolved: 20 (table above); 0 missing.
- Dependency check: `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`, the three open suppliers read at their heads (TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction, ReshetikhinTuraevSurgeryInvariants).
- Elaboration: `Suggested.lean` elaborates with no error and no warning; both elaborated types compared with §1.2, no binder lost. Automatic checks: all passed. No change outside the folder.
- Downstream use: `TV_C ≅ τ_Z` as symmetric monoidal functors on graph bordisms (TV Theorem 11.2), 8 clauses: spherical fusion C over k → Tau Ceti and PivotalSpherical; ribbon modular centre → PivotalSpherical §11.5, BraidedFusionAndModularData §§2.3, 3.3, §0.1; Δ± = D → §0.1; graph bordism category → §0.2 on ModularFunctorsAndAnomalyReconstruction §3.1 and TuraevViroStateSum §2.1; `τ_Z` → ModularFunctorsAndAnomalyReconstruction §§3.2–3.4 via §0.2; `TV_C` on graphs with isotopy invariance → §1.1; equal dimensions → §1.2; closed equality and criterion → §§2.2, 3.1. Not statable in Lean at the pins (no bordism carrier); the module docstring says so.
- Downstream use: `TV_C(M) = τ_Z(M)` for closed M (TV Theorem 11.1), 4 clauses: `TV_C(M)` → TuraevViroStateSum §1.2; `τ_Z(M)` → ReshetikhinTuraevSurgeryInvariants §2.1; torus basis and canonical vector → §§1.2, 2.1; surgery formula → §2.2.

Filed text: none found.

Overlap check: read ModularFunctorsAndAnomalyReconstruction, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, GradedCentresAndHQFTComparison, BraidedFusionAndModularData, DiagrammaticCoherence; the surgery functor on ribbon-graph bordisms is owned by ModularFunctorsAndAnomalyReconstruction and cited here; the centre Gauss value, decorated state sums and the comparison are owned here; GradedCentresAndHQFTComparison cites §3.1 as a consumer; nothing shared.

Source independence: 12 passages compared with 3 sources (TV: Lemma 10.2, Theorem 10.3, §11.1, §12.2, §12.4, Lemma 12.4, §13.2, Lemma 13.3, §13.6, Lemma 15.1; T93 §7c–7d; EGNO §8.27.9), none shared; largest share TV, about two thirds of the locators; contents compared with TV: independent (Layer 0 draws on §§10, 11.1, 14; §1.1 on §12; §1.2 on §15; Layer 2 on §§13.1–13.5; Layer 3 on §13.6, in the order the needs lines force). [Tu] could not be read.

Research link: The headline is Turaev–Virelizier's theorem (arXiv:1006.3501, Theorems 11.1–11.2, 2010/2013) that the state-sum TQFT of a spherical fusion category is the Reshetikhin–Turaev TQFT of its centre, resting on Müger's modularity of the centre; EGNO (2015) §8.27.9 records it. Rests on the sources read and the README.

Scope: mainstream mathematics — the comparison is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §8.27.9 (read in the authors' copy); its proof is the arXiv preprint 1006.3501; diagram moves in Turaev, Publ. Math. IHÉS 77 (1993) (read on Numdam); surgery TQFT in Turaev, de Gruyter 2010 (publisher's DOI page resolved, text not read). No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [Tu] Turaev, *Quantum Invariants of Knots and 3-Manifolds* (de Gruyter 2010): no legal copy found (publisher page only). Its locators III.3.1–3.7, IV.1.4, IV.1.8–1.9, IV.2.1.3, IV.6.6, IV.9.2.1, IX.3.1 and IX.8.2 were checked only against what TV (§§11.1, 12.2, 13.6, 15) and T93 (§7) say of the same results.
- The pictures of TV Figure 9 and T93 Figures 14–16 are not in the text extraction; the pre-twist changes were read from the surrounding prose.

## Source issues

- **Misprint** in TV at Lemma 15.1, proof, printed page 64: the source says the centre Hom space is the image of an "involutive" endomorphism π; it should be idempotent, as Lemma 10.2 states; affects nothing.

## For the human reviewers

- Not tested: Turaev's 2010 book, cited for the comparison criterion (III.3), handle modules and nondegeneracy (IV) and enriched diagrams (IX), could not be read; its locators in §§0.2, 1.1 and 3.1 are unchecked against its text.
- Scope: the README restricts to characteristic zero (Conventions) while TV Theorems 11.1–11.2 hold over any algebraically closed field with `dim C ≠ 0`; the README states this and attributes it to the suppliers' hypotheses.
- The README's last line and the module docstring of `Suggested.lean` carry a credit to AI tools, and the docstring an author e-mail address.
