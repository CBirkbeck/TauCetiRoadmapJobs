# Review of DeligneAbelianEnvelopesAndTensorIdeals (pull request #6828 at 8a1a990)

**Verdict:** needs changes

**Summary.** Needs changes: four findings, all P2. The statements of Layers 0–4 agree with Comes–Ostrik at every locator read, but two inputs the proofs rest on have no owner: Deligne's internal reconstruction theorem (1990, Théorème 8.17), on which the dichotomy of §4.4 turns, and Martin's Loewy structure of the projective covers of partition algebras, on which the block equivalence of §0.2 turns for d ≥ 1; §0.2 also compares with a Temperley–Lieb block quiver that its cited sections do not state, and `Suggested.lean` contains only three facts Mathlib already proves. There are five small corrections and one format note, none blocking; nothing is left for a human to decide beyond the routine scope confirmation.

## R01 (P2) — The dichotomy of §4.4 rests on Deligne's Théorème 8.17, which neither this roadmap nor TannakianCategories states

An implementer of §4.4 reaches "Prove functorial internal reconstruction identifies the subquotient-generated category associated to B with Rep(S_I,ε)" and finds nothing to apply. Comes–Ostrik prove Theorem 5.7 (both branches) and Proposition 5.4 from Deligne 1990, Théorème 8.17 (p. 183): for tensor categories T₁, T₂ over k with finite-length objects and finite-dimensional Homs, T₂ ⊗ T₂ again tensorial (automatic for k perfect), and an exact tensor functor η : T₁ → T₂, the category T₁ is equivalent to the objects of T₂ with an action of η(π(T₁)) from which the action of π(T₂) is deduced through the map π(T₂) → η(π(T₁)) of (8.15.2). The *Needs:* line of §4.4 cites TannakianCategories §§2.2 and 2.4. Its §2.2 is Théorème 1.12 (fiber functors over an affine scheme, groupoid representations) and its §2.4 constructs π(C), its action, and the comparison (8.13.1) with a fiber functor; the functoriality map (8.15.2) and Théorème 8.17 appear nowhere in that README, on main or at the head of its open revision. The same holds for "internal modules": TannakianCategories §4.1, cited in §4.3 and in the contracts, treats modules over an ordinary finite-dimensional commutative k-algebra A acting on objects of C, not representations of an affine group scheme of Ind(T) nor modules over an algebra object, so it supplies nothing §4.3 uses.

Smallest change: state Théorème 8.17 and the map (8.15.2) as a target with those hypotheses and that locator, either as a new section at the end of Layer 2 of TannakianCategories in this pull request (it is a statement any text on the fundamental group would make) cited from §4.4, or in §4.3 here with a sentence saying it belongs with TannakianCategories §2.4; and drop §4.1 from the *Needs:* line of §4.3 and from the contract sentence, or say what is taken from it.

## R02 (P2) — The block equivalence of §0.2 for d ≥ 1 uses Martin's Loewy structure of projective covers, which is given no statement and no source

Every later layer uses the quiver description of every infinite block (the t-structure of §3.2 is transported block by block), but §0.2 proves it by computation only at d = 0. For d ≥ 1 it says "Construct general-d block equivalences using partition-algebra projective covers and Loewy structure. Build the required projective-cover and radical calculations here". In the source (Comes–Ostrik 2011, §6.3 and Theorem 6.10) this step is exactly Martin 1996, Proposition 9: for the Young diagrams λ⁽⁰⁾ ⊂ λ⁽¹⁾ ⊂ … of an infinite block and m large, the projective cover P⁽⁰⁾ of the simple module E⁽⁰⁾ of the partition algebra FP_m(d) is uniserial with layers E⁽⁰⁾, E⁽¹⁾, and P⁽ⁿ⁾ for n > 0 has layers E⁽ⁿ⁾; E⁽ⁿ⁻¹⁾ ⊕ E⁽ⁿ⁺¹⁾; E⁽ⁿ⁾. Comes–Ostrik call it a deep result (Remark 6.11), and their alternative route is the conjecture the README rightly excludes. The README neither states this structure theorem nor cites Martin, so the hardest input of Layer 0 is a target with no hypotheses, no conclusion and no locator, and nobody can tell what "build here" commits the roadmap to.

Smallest change: add to §0.2 the statement above as a named target (the layers of P⁽ⁿ⁾, the range of m, d ≠ 0), with the locator "Martin, *The structure of the partition algebras*, J. Algebra 183 (1996), Proposition 9, as used in Comes–Ostrik 2011, §6.3", and add Martin to the References. The other route that avoids Martin (Comes–Ostrik 2011, Proposition 6.6 reduces all blocks of a fixed d to one) still needs one block per d, so it does not remove the target.

## R03 (P2) — §0.2 compares with the quiver of a non-semisimple Temperley–Lieb block, which the sections on its *Needs:* line do not state

§0.2 ends "Compare with non-semisimple Temperley–Lieb tilting blocks, preserving the endpoint and labels", and §3.2 relies on that comparison. Its *Needs:* line gives TemperleyLieb §§7.1, 7.5 and QuantumGroupsAtRootsOfUnity §10.2. TemperleyLieb §7.5 is the semisimple quotient by the negligible ideal and §10.2 is the equivalence of the Karoubi envelope with tilting modules; neither describes the arrows and relations of a non-semisimple block (the word "block" in the TemperleyLieb README occurs only for diagram blocks and block matrices). The source itself only says the comparison "can be deduced" from Westbury (Comes–Ostrik 2011, Remark 6.5). The statement that is needed, the chain L₀, L₁, … of a tilting block with its neighbouring arrows and loop relations, is in the new QuantumGroupsAtRootsOfUnity §10.9 of this pull request, which §0.2 does not cite.

Smallest change: add QuantumGroupsAtRootsOfUnity §10.9 to the *Needs:* line of §0.2 (it does not depend on this roadmap, so no cycle arises) and to the sentence of the contracts that says where the Deligne/Temperley–Lieb equivalence is built.

## R04 (P2) — `Suggested.lean` states no headline and its three theorems are already in Mathlib at the pin

The acceptance test asks an implementer for nothing and tests nothing about this roadmap. `mem_heart_iff` is word for word `CategoryTheory.Triangulated.TStructure.mem_heart_iff` (`Mathlib/CategoryTheory/Triangulated/TStructure/Heart.lean`); `shift_le` and `shift_ge` are the structure fields `TStructure.le_shift` and `TStructure.ge_shift` with n' = n − a (`…/TStructure/Basic.lean`). On a copy of the file each `sorry` closes with one term (`exact t.mem_heart_iff X`, `exact t.le_shift n a (n - a) (by omega) X h`, likewise for `ge`), with no warning left. `HeartCarrier t` abbreviates `t.heart.FullSubcategory`, which Mathlib already uses (`hasHeartFullSubcategory`). None of the four mentions the Deligne category, Δ, an ideal or a tensor functor.

No headline is statable at the pins: neither Mathlib nor Tau Ceti has the partition category or its Karoubi envelope, and DeligneInterpolationCategories is not yet in the library. Smallest change: remove the three theorems (cite the Mathlib names in the contracts "From Mathlib and Tau Ceti" for the shift convention), and let the module docstring name the headlines and what each lacks: the ideal classification (§2.2), the t-structure and pre-Tannakian heart (§§3.2–3.3), the extension (§4.1) and the dichotomy (§4.4), all lacking the carrier D_d of DeligneInterpolationCategories §1.1, and the last also the fundamental group of TannakianCategories §2.4.

## C01 — The Conventions restrict to an algebraically closed field, while every source states the results over any field of characteristic zero

"k is algebraically closed of characteristic zero" is narrower than Comes–Ostrik 2013 (§1.1 and §2.1: a fixed field F of characteristic zero; §4.3.4 observes that a primitive cubic root ζ has ζ + ζ⁻¹ = −1 ∈ F for every F), Comes–Ostrik 2011 (§1) and Ostrik's Appendix B to Deligne 2007. The blocks, Δ and the ideal classification of Layers 0–2 use nothing beyond the fact that the symmetric groups split over ℚ. If the restriction is inherited from the suppliers (TemperleyLieb §7.5 and QuantumGroupsAtRootsOfUnity §10.8 assume closure), say so in the Conventions and state Layers 0–2 over any field of characteristic zero; or say that the general case is obtained by the base change the sources leave implicit and where it is proved.

## C02 — The locator of §0.1 points at the Temperley–Lieb section of the source

§0.1 gives "CO13 §2.3". In Comes–Ostrik 2013, §2.3 is the Temperley–Lieb category; the block criterion and the classification of blocks are §2.2.4, Theorem 2.6 and Proposition 2.7 (pp. 6–7). Replace §2.3 by §2.2.4.

## C03 — The Source lines cite TeX labels, which a reader of the arXiv PDF or the journal cannot find

Lines such as "CO13 labels `split`, `deft`, `vanish`, `blockbyblock`" name labels of the TeX source, not anything printed. The statements the sections make are these, in the arXiv numbering (v1 of 1304.3491, v2 of 0910.5695), each checked against the section's text: §0.1 Theorem 2.6, Proposition 2.7 (2013) and Theorem 5.3 (2011); §0.2 Lemmas 6.2–6.3, Theorems 6.4 and 6.10, Remark 6.5 (2011) and Proposition 2.9 (2013); §0.3 Proposition 2.1, Theorems 2.6 and 3.24 (2011) — the quotient equivalence is Theorem 3.24, which the line does not name; §1.1 Propositions 3.1, 3.2, 3.4, Definition 3.3 and (2.1) of 2011; §1.2 §3.3; §1.3 Definition 3.5, Proposition 3.6, Lemma 3.8, Propositions 3.9–3.10, Lemma 3.11; §2.1 Remark 2.5, Corollary 3.12; §2.2 Definition 3.13, Proposition 3.14, Theorem 3.15, Corollary 3.16; §3.1 Propositions 4.1, 4.4, 4.5 and §4.2; §3.2 Theorem 4.2, Corollary 4.6, §§4.3.3–4.3.4; §3.3 Corollaries 4.3, 4.7, Remark 4.8; §4.1 Proposition 5.1, Lemma 5.2; §4.2 Theorem 5.7(a), Corollary 3.16, Remark 5.3; §4.4 Theorems 1.2 and 5.7, Propositions 5.4–5.5, Corollary 5.8. Replace the labels by these numbers and drop the sentence of the Conventions that says labels refer to the TeX.

## C04 — Deligne 2007 is cited at the wrong places for §4.3, and its Appendix B is by Ostrik

§4.3 and the References give "§8.3 and Appendix B" of Deligne 2007 for the internal symmetric group and the compatible representations. There the group scheme S_I of automorphisms of I = Spec(T) and Rep(S_I) are §8.10, and ε : π → S_I with Rep(S_I, ε) is §8.20 (the universal property is Proposition 8.3; the embedding into the abelian category is Proposition 8.19). Appendix B, "by Victor Ostrik", proves that every object of Rep(S_I, ε) is a subquotient of a sum of tensor powers of T (Proposition B1); that is the statement §4.4 uses, and it should be credited to Ostrik there.

## C05 — §0.3 says "Construct" of a functor that DeligneInterpolationCategories §4.1 constructs

"Construct the full specialization D_d→Rep_k(S_d)" reads as a second construction of the functor that DeligneInterpolationCategories §4.1 builds from the permutation algebra and which this README's own scope paragraph leaves to that roadmap. Write "For the specialization of DeligneInterpolationCategories §4.1, prove fullness, that its kernel is the negligible ideal, and that the quotient is equivalent to Rep_k(S_d)".

## N01 — A Check would pin the sign convention of xₙ

In §1.1 the Möbius inversion could be taken over finer or over coarser partitions. A Check that tells them apart: x₁ = id, and x₂ = id₂ − μ with μ the one-part partition of the four points, so x₂² = id₂ − 2μ + μ∘μ = x₂ at every parameter because μ∘μ = μ erases no component.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 block criterion | d = 0; λ = ∅, (1), (1,1), (2) | μ: (0,−1,−2,…), (−1,0,−2,…), (−2,0,−1,−3,…) permutations of one another; (−2,1,−2,…) repeats −2, own block | agrees with CO13 Thm 2.6 and the d = 0 block L((1ⁿ)) of CO11 Thm 6.4 | C02 locator |
| 0.2 quiver relations | i = 0, 1 | End L₀ = k since β₀α₀ = 0; End L₁ = ⟨1, γ₁⟩, γ₁ = β₁α₁ = α₀β₀, γ₁² = 0; α₁α₀ = 0 gives Hom(L₀,L₂) = 0; α₁γ₁ = α₁α₀β₀ = 0 | agrees with CO11 Lemma 6.3, Thm 6.4 | R02, R03 |
| 0.3 quotient | d = 0, 1 | d = 0: X ↦ V₀ = 0, only 𝟙 survives, target Vect; infinite blocks = number of partitions of d: 1, 1 | agrees with CO11 Thm 3.24, CO13 Prop 2.7 | C03, C05 |
| 1.1 xₙ, Δₙ ≠ 0 | n = 1, 2; n = d + 1 | x₁ = id; x₂ = id − μ, x₂² = id − 2μ + μ = x₂; coefficient of id in xₙ is 1 so xₙ ≠ 0 at every t | idempotent, nonzero | N01 |
| 1.2 End_Δₙ(Δₙ) = k | n = 0, 1 | Hom(𝟙, Δ₀) = k; Hom(𝟙, Δ₁) = Hom(∅,[1]) of dimension 1 | consistent with unit of dimension 1 | none |
| 1.3 decomposition, dimensions | n = 0; d = 0 | n = 0: 𝟙 ⊗ X = Δ₁, dim t − 0 = t = dim X; d = 0: Δ = X, dim_D₀ = 0, relative dim Δ = 1, Δ⁺ = 0 − 1 = −1; rank of restriction (−1) + (d+1) = d | agrees with CO13 Lemma 3.8, Prop 3.9, Lemma 3.11 | none |
| 2.1 identity in every ideal | d = 0, ideal generated by id_X | contains id_X itself, nonzero | agrees with CO13 Cor 3.12 | none |
| 2.2 unique proper ideal (headline) | d = 0 | End X = ⟨id, ηε⟩: tr id = 0, tr ηε = εη = t = 0, so id_X negligible; tr id_𝟙 = 1, so ideal proper | agrees with CO13 Thm 3.15, Cor 3.16 | none |
| 3.1 aisle, shift convention | K = A[0], A[1], A ≠ 0 | A[1] sits in degree −1: n = 1 ≥ 0, in ≤0 and not in ≥0 since Δ ⊗ A ≠ 0; A[0] in both | agrees with CO13 §4.2 (A[n] in degree −n), Prop 4.4 | none |
| 3.2 loop convention | q primitive cubic root | q + q⁻¹ = −1; Q = −q gives −(Q + Q⁻¹) = −1; 1 + q² + q⁴ = 0 so two infinite blocks {0,4,6,…}, {1,3,7,…}, Steinberg weights 2, 5, 8 | both conventions give δ = −1; matches QuantumGroupsAtRootsOfUnity §10.2 δ = −[2] | none |
| 3.3 heart (headline) | 𝟙; Rep_k(S_d) | dim 𝟙 = 1 ≠ 0, so 𝟙 is L₀ of its block, not negligible, not projective; A_d contains Δ ≠ 0 killed by the quotient | agrees with CO13 Cor 4.7, Remark 4.8 | none |
| 4.1 extension (headline) | F = specialization; F = restriction to D₋₁ | specialization: F(Δ) = functions on injective (d+1)-tuples of d points = 0, excluded; restriction: F(Δ) ≠ 0, extension is Rep^ab | agrees with CO13 Prop 5.1, Cor 5.8; uniqueness holds since a heart object is H⁰ of its complex | none |
| 4.2 zero branch | kernel of F | contains id_Δ, omits id_𝟙 (F(𝟙) = 𝟙 ≠ 0), so equals the negligible ideal by 2.2; char 2 example ℤ/2 has projective of dimension 0 | agrees with CO13 Thm 5.7(a), Remark 5.3 | none |
| 4.3 Rep(S_I, ε) | T = Vect, B = k^d | π trivial, I = d points, S_I = S_d, category Rep_k(S_d) | agrees with Deligne 2007 §§8.10, 8.20 | R01, C04 |
| 4.4 dichotomy (headline) | d = 0, B = 0; B = X in A_d | B = 0: F(Δ) = F(X) = 0, S_I trivial, Vect = Rep(S₀); 8.17 needs T₂ ⊗ T₂ tensorial: holds, k perfect | agrees with CO13 Thm 1.2, 5.7; Deligne 1990 Thm 8.17 p. 183 | R01 |
| `Suggested.lean` | one-term probe of each `sorry` | all three close from Mathlib; elaborated types equal the Mathlib statements | padding and duplication | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DeligneInterpolationCategories §§1.1–1.2, 3.1 | yes (open new roadmap) | yes | envelope, trace, labels at every parameter |
| 0.2 | TemperleyLieb §§7.1, 7.5 | yes | no for the block quiver | R03 |
| 0.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes | no for the block quiver | R03; §10.9 has it |
| 0.3 | DeligneInterpolationCategories §4.1 | yes | yes | constructs the functor; C05 |
| 0.3, 2.2, 4.2 | TemperleyLieb §7.2 | yes | yes | tensor-ideal quotient, factorization, Karoubi of quotient |
| 1.1 | DeligneInterpolationCategories §§0.1, 1.1–1.2, 2.1 | yes | yes | partition category, universal property |
| 1.2 | DeligneInterpolationCategories §1.1; TemperleyLieb §§7.1, 8.1 | yes | yes | Karoubi monoidal structure and extension |
| 1.3 | DeligneInterpolationCategories §§2.1, 4.2 | yes | yes | universal property; restriction adjoining a unit summand |
| 2.1 | DeligneInterpolationCategories §3.1 | yes | yes | semisimplicity for t not a nonnegative integer |
| 3.1 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.1–1.2 | yes (this pull request) | yes | bounded category, tensor, splitting |
| 3.2 | QuantumGroupsAtRootsOfUnity §§10.8–10.9 | yes (this pull request) | yes | derived comparison, Hom-vanishing description |
| 3.2 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.2 | yes | yes | |
| 3.3 | BoundedTensorHomotopyCategories §1.1; EtaleDualityAndPerverseSheaves §2.1; QuantumGroupsAtRootsOfUnity §10.9 | yes | yes | abelian heart; finite length, projectives |
| 4.1 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.1, 1.3; EtaleDualityAndPerverseSheaves §2.1 | yes | yes | exact tensoring, detection, heart triangles |
| 4.3 | TannakianCategories §2.4 | yes | yes | π(C), its action, affine C-schemes |
| 4.3 | TannakianCategories §4.1 | yes | no | modules over an ordinary k-algebra; R01 |
| 4.4 | TannakianCategories §§2.2, 2.4 | yes | no for Théorème 8.17 and (8.15.2) | R01 |
| 4.4 | DeligneInterpolationCategories §§2.1, 4.2 | yes | yes | |

- Source locators checked against the text: 15 sections, 41 numbered statements in Comes–Ostrik 2013 (arXiv v1) and 2011 (arXiv v2), Deligne 1990 §§8.13–8.17, Deligne 2007 §§8.10, 8.20, Appendix B; 1 wrong (C02), 1 misplaced (C04).
- Library declarations opened: `TStructure` with `le_shift`, `ge_shift` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`), `heart`, `mem_heart_iff`, `hasHeartFullSubcategory` (`…/TStructure/Heart.lean`), `MonObj`, `IsCommMonObj`, `Karoubi`, `Ind`, `HomotopyCategory`; Tau Ceti `MorphismIdeal`, `MonoidalIdeal`, `MonoidalQuotient`, negligible morphisms in `TauCeti/CategoryTheory/Linear/CyclicTrace.lean`. No partition category at either pin.
- Cross-roadmap citations resolved: 18 rows above, 4 that do not state what is used.
- Dependency check: `depcheck: 42 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; the probe copy with the three one-term proofs elaborates with no warning. `#check`-level comparison of the four elaborated types: every binder is used, nothing dropped.
- Downstream use: dichotomy (CO13 Theorem 1.2), 8 clauses: T pre-Tannakian → Conventions; F symmetric → DeligneInterpolationCategories §§1.1, 2.1; B = F(X) with trace pairing → §2.1 there; S_I, ε, Rep(S_I, ε) → §4.3 with TannakianCategories §2.4; F(Δ) → §§1.1, 1.3; (Rep_k(S_d), specialization) → §0.3; (A_d, i) → §3.3; the equivalence of pairs → no provider (R01).
- Downstream use: ideal classification (CO13 Theorem 3.15), 4 clauses: D_d → DeligneInterpolationCategories §1.1; tensor ideal → Tau Ceti `MonoidalIdeal`; negligible ideal → Tau Ceti cyclic trace, TemperleyLieb §7.2; uniqueness → §§2.1–2.2 through §0.2, whose d ≥ 1 input is unstated (R02).
- Downstream use: extension (CO13 Proposition 5.1), 4 clauses: heart A_d → §3.3; F(Δ) ≠ 0 → §1.3; exactness and H⁰ → BoundedTensorHomotopyCategories §1.3, EtaleDualityAndPerverseSheaves §2.1; uniqueness → §4.1. Not statable in Lean at the pins (no carrier for D_d), so no trial statement could be written.

Overlap check: read DeligneInterpolationCategories, DeligneSkeinRecognitionAndDeformations, G2PolynomialRecognitionAndDeformations, SU2ModuleCategoriesAndFullCentreRealization, TannakianCategories, TemperleyLieb, SpidersAndWebs; the specialization functor D_d → Rep_k(S_d) is owned by DeligneInterpolationCategories §4.1 (C05); abelian envelopes are owned here (DeligneSkeinRecognitionAndDeformations attributes them to DeligneInterpolationCategories, whose scope does not claim them); nothing else shared. Ownership was checked against the open pull requests through the search of their heads.

Source independence: 20 passages compared with 4 sources (the 15 sampled sections, the definition of pre-Tannakian, the definition of negligible, the Check of 3.3, the description of Rep(S_I, ε), the Lean docstrings), none shared beyond formulas and lists of hypotheses; largest share Comes–Ostrik 2013, 47 of 58 locators; contents compared with it: independent (its §3 is split over Layers 1 and 2, its §3.2 follows §3.3 here, Layer 0 comes from the 2011 paper, §§4.2–4.3 have no counterpart section; the order Δ, ideals, t-structure, extension is forced by the *Needs:* lines of 2.1, 3.1 and 4.1).

Research link: Layers 2–4 are the main results of Comes–Ostrik (2013): the tensor-ideal classification and the universal property of Deligne's Rep^ab(S_d) conjectured by Deligne (2007, 8.21.2); Layer 0 is the block description of Comes–Ostrik (2011). Rests on the README and on both papers as read.

Scope: mainstream mathematics — Comes–Ostrik, Algebra & Number Theory 8 (2014) 473–496 (Crossref record); Comes–Ostrik, Adv. Math. 226 (2011) 1331–1377; Ostrik, Geom. Funct. Anal. 17 (2008); Deligne, Grothendieck Festschrift II, Birkhäuser 1990; Deligne, Tata Inst. 2007 (the last four from the 2013 paper's bibliography).

## Not verifiable

- The TeX label names in the Source lines (`CObl`, `green`, `mainly`, …): only the arXiv PDFs were read, which print numbers, not labels; the numbered statements they stand for were checked (C03).
- Martin 1996, Proposition 9, and Westbury 1995, §10: not opened; their content is taken from Comes–Ostrik 2011, §6.3 and Remark 6.5.
- Ostrik, arXiv:math/0509530, §2.5: fetched but cited only by the supplier sections of the other two folders of this pull request, not by a statement of this folder; not checked here.
- Deligne 1990 was read from an OCR of a scan; the statement of Théorème 8.17 is legible, its proof (8.26) was not checked.

## Source issues

- **Misprint** in Comes–Ostrik 2013 (arXiv:1304.3491v1) at §4.3.3, p. 16: the source says the Steinberg module is V with index l − 1, with l not defined there and l_q of §2.3 the least l with 1 + q² + … + q^(2l) = 0; it should be the index l_q (that is, the order of q² minus one), since for a primitive cubic root V₁ has dimension −1 ≠ 0 and is not projective; affects nothing.

## For the human reviewers

- none
