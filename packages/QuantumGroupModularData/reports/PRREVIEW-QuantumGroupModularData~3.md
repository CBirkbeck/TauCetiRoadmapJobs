# Review of QuantumGroupModularData (pull request #5349 at c1632ea)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired: the type-B symmetry rows and signs of §2.2 are now the ones the lattice `(l/2)Q∨ ∩ P` and the Weyl product give (recomputed here by hand), §3.1 consumes the supplier's X-labelled category, and §3.3 cites the pointed-centre statements that exist. There are five small corrections (two about what the suppliers of §4.1 actually state, one about the dimension hypothesis of §3.3) and three format notes, none blocking. Two points are left for the human reviewers.

## C01 — The split model `C_K` of §4.1 is the supplier's category over `k = ℚ(s)`, not a new construction

§4.1 (lines 286–289) says "First construct a finite split K-linear ribbon model C_K for K = ℚ(s) … Own this model and comparison", and the ownership paragraph lists "split field models" as owned here. An implementer would build a category the supplier already has: QuantumGroupsAtRootsOfUnity defines `Rep_q(G)`, its braiding and twist over any field containing `s` (its Layers 1–2), `C(G, q, s)` over every field (§9.2), and in characteristic zero under Sawin's bound gives the alcove labels, nonzero dimensions and fusion hypotheses (§§9.3–9.4); §9.1 already assumes endomorphism rings with residue field `k`, which is the splitness.

Smallest change: say that `C_K` is QuantumGroupsAtRootsOfUnity §§9.2–9.4 at `k = ℚ(s)`, and keep as owned here what the supplier does not state: the ribbon equivalence `C_K ⊗_K ℂ ≃ C`, with the comparison of tilting modules, negligible ideals and Hom spaces under scalar extension.

## C02 — §4.1 sends the root-of-unity scalar, the congruence level and the signed-permutation Galois identity to roadmaps that take them as hypotheses

§4.1 says "Consume the generic modular-data lift/congruence roadmap for those statements" (lines 277–279) and "ModularDataClassificationCertificates §2.1 supplies that arithmetic" (line 311). A reader concludes that somebody proves, for the quantum data, that `κ` has finite order, that the lifted representation has a level, and that `σ(sMat)·sMat⁻¹` is a signed permutation. Nobody does: ModularRepresentationCertificates §1.3 "consumes exact scalar-relation witnesses and root choices" and its §4.2 starts from an independently supplied finite-quotient representation; ModularDataClassificationCertificates §2.1 lists "congruence-kernel containment … signed-permutation Galois identities" as hypotheses of its lift predicate and says that the implication from a modular category to those clauses "is not supplied".

Smallest change: say in §4.1 that those two roadmaps supply the arithmetic under these hypotheses, and then either state the hypotheses for the quantum data as targets here (the phase of `τ⁺/Δ`; the signed permutation read off the Weyl sum, where `σₐ` multiplies `λ+ρ` by `a` and the affine Weyl group returns it to the alcove with a sign), or say that they are outside this roadmap and owned by no roadmap yet.

## C03 — The hypothesis "d_b = 1 for every transparent simple b" of §3.3 excludes the nonpointed centre that the next paragraph treats

§3.3 (lines 212–214) assumes a centre equivalent to `Rep(G)` with `d_b = 1` and `θ_b = 1` for every transparent simple `b`, and then (lines 225–227) discusses "a nonpointed centre". For nonabelian `G` the two cannot hold together: `Rep(S₃)` has a simple object of dimension 2. As written the target covers only abelian `G`.

Smallest change: either write the dimension condition as "d_b is the dimension of the corresponding representation (a positive integer)", which is the condition in Bruguières' criterion, or say that the target is the pointed case and drop the nonpointed sentence.

## C04 — The letter D names three things

D is the squared-length ratio (Conventions, line 35), the original braided category (§3.3, line 230, "inside the original braided category D") and the modularized quotient (§4.1, line 261, "For an ordinary modularization D"; §4.2, line 340). In §4.1 the phrase "the actual ℂ category D" reads, after §3.3, as the category before the quotient. Two other letters for the two categories would remove the ambiguity.

## C05 — The trivial-centre statement of §3.3 is a general fact about de-equivariantization and its neighbour is in the supplier

§3.3 (lines 229–233) derives, for any braided fusion category with `Rep(G)` equal to its transparent centre, that the de-equivariantization has trivial centre. TensorGroupActionsAndEquivariantization §3.2 states the adjacent result (nondegeneracy if and only if the grading is faithful and the neutral component is nondegenerate, from Proposition 4.56(i)–(ii) of the same paper) but not this one. The statement would sit more naturally at the end of that roadmap's Layer 3, cited from here; if it stays here, a sentence saying that it is the general statement and where it belongs would tell a later reader where to look.

## N01 — Locators typed without spaces or pointing at the wrong layer

"Layer 2 or3" (line 283), "Layers1–2" (line 371); in §1.1 (line 66) "Layers 1–3 and 8–9, especially §0.4" names a section of Layer 0.

## N02 — Several `*Needs:*` items name a roadmap without its section

TensorGroupActionsAndEquivariantization in §3.3 (its §§2.1 and 3.2), ModularRepresentationCertificates in §4.1 (its §§1.3 and 4.2), QuantumEnvelopingAlgebras in §4.2 (its §3.2), the rank-one case of QuantumGroupsAtRootsOfUnity in §4.3 (its §10.1), PivotalSpherical in §2.3 (its §6.4). The `*Needs:*` line of §4.1 stands in the middle of the section and omits §1.2 and ModularDataClassificationCertificates §2.1, which the later paragraphs use.

## N03 — Wording

"Merge order" in the last section describes the build order of the layers; "pinned destination" in the module docstring of `Suggested.lean` means the pinned libraries; the docstring's title is not of the form "<title>: target signatures".

## Verified sound

Previous findings at this head: R01 repaired ("Bₙ: λn for every n", "Bₙ: λn when D does not divide ℓ and n is even", the two sign formulas and the two Checks, lines 120–165); R02 repaired ("consume QuantumGroupsAtRootsOfUnity §1.7's change of root datum and §§9.2–9.4's category", lines 183–196); R03 repaired ("ConcreteFusionCategories §§2.1–2.2 … requiring `B⊆rad(b_q)` and `q|_B=1`", lines 222–227); C01–C03 repaired (sections named; DGNO, Bruguières and Dong–Lin–Ng added; the docstring names what is not statable); N01, N03 repaired; N02 partly (N01 above).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: s, q, l, ℓ, L | A₁, ℓ = k+2 | s = exp(πi/(2ℓ)) has order 4ℓ = lL; s² = q; Sawin06 lines 218, 402–415 | agrees | none |
| Coproduct orientation | Sawin vs supplier | Sawin: `Δ(E)=E⊗K+1⊗E` (line 263); supplier: `E⊗1+K⊗E` | opposite legs, as stated | none |
| 1.1 `Sλμ = dλ χλ(Ψ(qtrμ))` | supplier 3.4 scalar | `dλ·Bλμ/Bλ₀ = Bλμ/B₀₀`; Sawin06 line 1214 | agrees | none |
| 1.2 Weyl sum, twist | A₁, a=b=1; twist of ω | `B_ab = 2i sin((a+1)(b+1)π/ℓ)`; `(ω,ω+2ρ)=3/2`, θ = s³ = supplier's Check | agrees | none |
| 1.3 identities after nondegeneracy | B₃, l=9 | row of 3λ₃ = unit row, no inverse; text excludes degenerate roots | consistent | none |
| 2.1 translation lattices | Bₙ, Cₙ, simply laced, F₄, G₂ | M = ℓQ∨ or ℓQ (Lemma 1); 4∣l gives (l/2)Q∨ = M for type B | agrees | none |
| 2.2 list, odd l | all types | (l/2)Q∨∩P / M: A odd n ℤ/2; B all n ℤ/2; C ℤ/2; D ℤ/2 or (ℤ/2)²; E₇ ℤ/2; E₆, E₈, F₄, G₂ trivial | list correct | none |
| 2.2 list, even l | B, C, F₄, G₂, simply laced | ℓQ∨∩P / ℓQ: B ℤ/2 iff n even (ℓ odd); C ℤ/2 (ℓ odd); others trivial | list correct | none |
| 2.2 type-B coordinates | odd l; l=2ℓ, ℓ odd | `(l/4)Dₙ∩P = lP ⊋ lℤⁿ`; `(ℓ/2)Dₙ∩P ⊋ ℓℤⁿ` iff (1,…,1)∈Dₙ iff n even | as stated | none |
| 2.2 image of unit | translate −l(½,…,½), reverse and negate | λ+ρ = (l/2−½,…,l/2−n+½), λ = (l−2n)λn; 2(λ+ρ)₁ = l−1 < l | in alcove | none |
| 2.2 signs, type B | n = 1…4 both branches | odd l: (−1)ⁿ·(−1)^(n(n−1)/2) = −,−,+,+; even l, n=2,4: −,+ | as stated | none |
| 2.2 signs, other types | A, C, D, E₇ | roots through the node: A ((n+1)/2)², D n(n−1)/2 (spin), 2(n−1) (vector), E₇ 27; C long root −1 | list correct | none |
| 2.2 Checks | B₃ l=9; B₂ l=10 | 8 alcove weights; d(3λ₃)=+1; B₂: labels 0, λ₂; d = 1·(−1/φ)/(1/φ) = −1; S=[[1,−1],[−1,1]] | true | none |
| 2.3 products | phases | s_c = s^(L/L_c) has order lL_c | compatible | none |
| 3.1 X-labelled category | PGL₂ ⊂ SL₂ | supplier 1.7: s = s′^(L′/L), L ∣ L′ | consumed | none |
| 3.2 transparency criterion | balancing on ν ⊂ λ⊗μ | double braiding = θν/(θλθμ) on the ν-summand | correct | none |
| 3.3 quotient centre | E = D′ in DGNO 4.56 | (iv): D′∩E = E forces H trivial; (i): C₁ = C; (iii): D′∨E = Rep(G) gives C₁′ = Vec | correct | C03, C04, C05 |
| 3.3 pointed recognition | invertible transparent g | θ_g = c_(g,g)·d_g, so d=θ=1 gives q(g)=1 | matches supplier 2.2 | none |
| 4.1 normalisation | κ³ = τ⁺/Δ | (sMat·κT)³ = τ⁺τ⁻S²/Δ⁴ = S²/Δ² | correct | none |
| 4.1 K-model, Galois | supplier 9.2; DLN Theorem II | category exists over ℚ(s); (ii)–(iv) are the Galois laws (DLN lines 129–137) | C01, C02 | C01, C02 |
| 4.2 integral models | R = ℤ[s,s⁻¹,B₀₀⁻¹] | Bλμ/B₀₀ ∈ R by the integer-exponent formula | correct | none |
| 4.3 A₁ formulas | k = 0, 1 | Δ² = ℓ/(2 sin²(π/ℓ)); k=1: sMat = (1/√2)[[1,1],[1,−1]]; bound 2ℓ−4 = 2k | agrees with supplier 10.1 | none |
| `normalizedS_square` | k = 0, 1 | (1)² = 1; ½[[2,0],[0,2]] = 1 | true; one tactic does not close | none |
| `verlinde` | k=1: (1,1,0), (1,1,1) | Σ S₁z² = 1 = N; ½(1−1) = 0, parity fails | true; one tactic does not close | none |
| `inverseTwist_order` | any a | θ^(4ℓ) = exp(2πi·a(a+2)) = 1 | true; one tactic does not close | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumGroupsAtRootsOfUnity Layers 1–3, 8–9, §§0.4, 2.3, 3.4 | yes | yes | Weyl dimension, twist `q^((λ,λ+2ρ))`, scalar `z_V` |
| 1.1 | BraidedFusionAndModularData §1.1 | yes | yes | unnormalised S, `S₀ᵢ = dᵢ` |
| 1.1 | PivotalSpherical Layer 10 | yes | yes | ribbon structure |
| 1.2 | QuantumGroupsAtRootsOfUnity §§0.4, 2.3, 3.4 | yes | yes | |
| 1.3 | BraidedFusionAndModularData §§2.1–2.2 | yes | yes | square identity, Verlinde |
| 2.1 | QuantumGroupsAtRootsOfUnity §§0.2–0.3 | yes | yes | `W ⋉ M_ℓ`, alcove |
| 2.2 | BraidedFusionAndModularData §1.2 | yes | yes | centre trivial iff S invertible |
| 2.3 | BraidedFusionAndModularData §0.2 | yes | yes | braided Deligne product is a target there |
| 2.3 | PivotalSpherical; FiniteTensorAndExactModuleCategories | yes, §6.4; §0.4 | yes | N02 |
| 3.1 | QuantumGroupsAtRootsOfUnity §§1.7, 9.2–9.4 | yes | yes | |
| 3.1 | BraidedFusionAndModularData Layer 0 | yes | yes | centralizers |
| 3.3 | TensorGroupActionsAndEquivariantization | yes, §§2.1, 3.2 | yes | ordinary braiding when the embedding lands in the centre |
| 3.3 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | `rad(b_q)`, isotropic `q|_B = 1` |
| 3.3 | BraidedFusionAndModularData §1.2 | yes | yes | |
| 4.1 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes | `τ⁺τ⁻ = dim`, `(ST)³ = τ⁻S²`, positivity |
| 4.1 | ModularRepresentationCertificates | yes, §§1.3, 4.2 | as interfaces with supplied witnesses | C02 |
| 4.1 | ModularDataClassificationCertificates §2.1 | yes | under its lift hypotheses | C02 |
| 4.2 | QuantumEnvelopingAlgebras integral specialization | yes, §3.2 | yes | |
| 4.3 | QuantumGroupsAtRootsOfUnity rank one | yes, §10.1 | yes | labels `0…ℓ−2`, truncated rule |

- Source locators checked against the text: 14 (Sawin06 §1 equation (2) line 395, coproduct line 263, L line 218, Lemmas 1–2 lines 424 and 454, Proposition 2 line 586, Table 1 line 1149, Propositions 6–7 lines 1172 and 1199, Theorems 5–6 lines 1132 and 1221; DGNO Proposition 4.56 line 2601; DLN Theorem II line 123); all at the cited places.
- Library: no tilting category or semisimplification of quantum-group modules in the pinned Tau Ceti (search for both words finds only unrelated files); `NumberField.RingOfIntegers` and `Localization.Away` are Mathlib names.
- Cross-roadmap citations resolved: 19 rows above, all found on main.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only; on a copy of the file `rfl` and `simp` with the definitions closed none of the three theorems; `#check` types equal the README statements, no binder lost.
- Automatic checks: all passed; the bare Mathlib import is noted and not raised.
- Downstream use: the Weyl-sum formula for `C(G, q, s)`, 4 clauses: category → QuantumGroupsAtRootsOfUnity 9.2; labels and `dλ ≠ 0` → its 9.3–9.4; trace S → BraidedFusionAndModularData §1.1; scalar and twist → QuantumGroupsAtRootsOfUnity 3.4 and 2.3. Not statable in Lean at the pins, as the docstring says.
- Downstream use: modularity for full P, 3 clauses: nondegeneracy → BraidedFusionAndModularData §1.2; lattices → §2.1 with QuantumGroupsAtRootsOfUnity 0.2; list of exceptions → §2.2. Ordinary modularization, 4 clauses: recognition → ConcreteFusionCategories §§2.1–2.2 or stated hypothesis; quotient → TensorGroupActionsAndEquivariantization §§2.1, 3.2; trivial centre → §3.3 with DGNO 4.56; fixed points → §3.3.

Overlap check: read BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, GenericQuantumGroupTensorCategories (scope sections on main; the open revisions were not opened); nothing shared: the first owns the generic identities, the second the generic quotient, the third excludes roots of unity, and QuantumGroupsAtRootsOfUnity's scope excludes modular data in favour of a separate roadmap.

Source independence: 7 passages compared with 3 sources, none shared beyond formulas and case lists; largest share Sawin06, 13 of 18 locators; contents compared with Sawin06 (six sections against four layers): independent.

Research link: Layers 1–2 are the modularity theorems of Sawin (2006) for quantum groups at all roots of unity; Layer 3 is Bruguières' modularization (2000) through Drinfeld–Gelaki–Nikshych–Ostrik, Proposition 4.56; §4.1 points to the Galois symmetry of Dong–Lin–Ng (2015). Rests on the README and the three texts read.

## Not verifiable

- The published version of Sawin (J. Knot Theory Ramifications 15): paywalled; only arXiv v2 was read.
- Bruguières, Math. Ann. 316: paywalled; the README uses it only as the original reference, and the numbered argument is the DGNO proposition, which was read.
- Etingof–Gelaki–Nikshych–Ostrik and Chari–Pressley: not opened; cited only through the suppliers.
- Ownership against the open revisions of the three closest roadmaps was not checked at their heads.

## Source issues

- **Error** in Sawin06 at §6 Table 1 and Proposition 6, p. 26: the source says Bₙ has the extra weight λn for even n when l is odd, and for odd n when l is even with D ∤ l′; it should be every n for odd l, and even n for even l with D ∤ l′; affects a stated result.
- **Error** in Sawin06 at §6 Theorem 6, p. 27: the source says the Bₙ cases of dimension −1 are n ≡ 2 mod 4 (l odd) and n ≡ 1 mod 4 (l even, l′ odd); it should be n ≡ 1 or 2 mod 4, and n ≡ 2 mod 4; affects a stated result.
- **Misprint** in Sawin06 at the Introduction, p. 3: the source says L is the index of the root lattice in the weight lattice; it should be the least integer clearing inner products of weights, as in §1, p. 5; affects nothing.

## For the human reviewers

- The type-B rows and signs of §2.2 differ from the one primary source (Sawin06, Table 1 and Theorem 6) and rest on computations by the author and by two reviews; no refereed source read here states them.
- The README opens with a paragraph naming the person who chose the scope, a GitHub handle and an AI drafting tool (lines 18–21).
