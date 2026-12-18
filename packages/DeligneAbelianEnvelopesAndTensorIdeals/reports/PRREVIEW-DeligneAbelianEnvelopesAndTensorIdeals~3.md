# Review of DeligneAbelianEnvelopesAndTensorIdeals (pull request #6828 at f617d64)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired and the repairs introduce no new finding. Deligne's Théorème 8.17 and Martin's projective-cover theorem are now stated targets whose hypotheses agree with the sources as read, §0.2 cites the section that owns the tilting-block quiver, and `Suggested.lean` no longer restates Mathlib. There are one small correction and two format notes, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The Temperley–Lieb comparison of §0.2 is supplied only when k contains a primitive cube root of unity, and the descent that covers the other fields is stated in §3.2

The Conventions now say that Layers 0–2 are stated over any field of characteristic zero, and §0.2 ends "Compare with non-semisimple Temperley–Lieb tilting blocks, preserving the endpoint and labels", with QuantumGroupsAtRootsOfUnity §10.9 on its *Needs:* line as the owner of the arrows and relations. That section takes "`q ∈ kˣ` … a root of unity with `q ≠ ±1`" and transports the block description to `Karoubi (Mat_ TL(k, −(q+q⁻¹)))`, so for k = ℚ it supplies nothing over k itself: the quantum parameter exists only over ℚ(ζ₃). The descent of the split quiver maps to k is a target of §3.2 (line 112), which needs §0.2. No stated result is affected (the loop-parameter category at δ = −1 and its Hom spaces are defined over ℚ, and §3.2 is the only user of the comparison), but an implementer of §0.2 over ℚ finds no supplier for its last sentence.

Smallest change: add to that sentence of §0.2 that, when k has no primitive cube root of unity, the comparison is made after the quadratic extension and descended as §3.2 specifies; or move the sentence to §3.2, where the descent is.

## N01 — The perfect-field criterion of §4.3 has no locator

"establish the sufficient perfect-field criterion for the external tensor-product hypothesis" (§4.3, line 150) is Deligne 1990, Proposition 5.17, to which his 8.1 refers; adding that number to the Source line makes the target findable. In the same paragraph, "it is an explicit target here until that supplier owns the theorem" describes a state of the repository; "it is stated here, and belongs with TannakianCategories §2.4" says the same timelessly.

## N02 — `HeartCarrier` is declared in `Suggested.lean` but not named in the README

§3.3 writes the object as "A_d=t_d.heart.FullSubcategory" without the name, so the one Lean declaration cannot be matched to prose. Name it in §3.3, or drop the abbreviation: it serves no stated headline, and Mathlib already writes `t.heart.FullSubcategory`.

## Previous findings

- R01 — repaired: §4.3 states (8.15.2) and Théorème 8.17 as a target with the hypotheses of Deligne 1990 (finite length, finite-dimensional Homs, T₂⊠T₂ tensorial, η exact); §4.1 of TannakianCategories is dropped from the *Needs:* line and the contracts.
- R02 — repaired: §0.2 states Martin's Loewy structure (P⁽⁰⁾ uniserial E⁽⁰⁾, E⁽¹⁾ for m≥|λ⁽¹⁾|; P⁽ⁱ⁾ with layers E⁽ⁱ⁾; E⁽ⁱ⁻¹⁾⊕E⁽ⁱ⁺¹⁾; E⁽ⁱ⁾ for m≥|λ⁽ⁱ⁺¹⁾|, d≥1) with the locator Martin 1996, Proposition 9; Martin is in the References.
- R03 — repaired: the *Needs:* line of §0.2 reads "QuantumGroupsAtRootsOfUnity §§10.2, 10.9" and the contracts name §10.9 as owner of the arrows and relations; §10.9 at this head states them. See C01 for the fields it covers.
- R04 — repaired: the three theorems are removed, the contracts cite `TStructure.mem_heart_iff`, `le_shift`, `ge_shift`, and the module docstring names the four headlines and the carriers each lacks.
- C01 (previous) — repaired: the Conventions take any field of characteristic zero; the cubic root enters in §3.2 after a finite extension, with descent a target. The remaining gap of ordering is this report's C01.
- C02 — repaired: §0.1 cites "CO13 §2.2.4, Theorem 2.6 and Proposition 2.7".
- C03 — repaired: every Source line gives printed numbers of the arXiv versions named in the Conventions; no TeX label remains.
- C04 — repaired: §4.3 cites Deligne 2007 §§8.10, 8.20, Propositions 8.3, 8.19; §4.4 and the References credit Proposition B1 to Ostrik.
- C05 — repaired: §0.3 opens "Consume DeligneInterpolationCategories §4.1 for the full specialization…", and that section states the kernel identification and the quotient equivalence.
- N01 (previous) — repaired: the Check of §1.1 gives x₁ = id and x₂ = id₂ − μ.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 Martin's Loewy theorem against the quiver | multiplicities [P⁽ⁿ'⁾ : E⁽ⁿ⁾] = dim Hom(P⁽ⁿ⁾, P⁽ⁿ'⁾) for n, n' ≤ 2 | End P⁽⁰⁾: 1 = dim k; End P⁽¹⁾: 2 = dim k[γ]/(γ²); neighbours 1; Hom(P⁽⁰⁾, P⁽²⁾): 0 | agrees with the Hom bases of §0.2 and CO11 §6.3 ranges m≥|λ⁽¹⁾|, m≥|λ⁽ⁿ⁺¹⁾| | none |
| 0.2 comparison over k | k = ℚ; ℓ = 3, n₀ = 0 in QuantumGroupsAtRootsOfUnity §10.9 | weights 0, 4, 6, 10; dim T(4) = 5 + 1 = 6; q ∉ ℚ, δ = −1 ∈ ℚ | quiver owned by §10.9 for q ∈ k only | C01 |
| 0.3 consumed quotient | d = 0 | permutation object ↦ 0, only 𝟙 survives; DeligneInterpolationCategories §4.1 gives kernel N and quotient ≃ Rep_k(S_n) | provider states what is used | none |
| 1.1 Check | n = 1, 2 | x₁ = id; coarser partitions of the identity on 2 points: only μ, so x₂ = id − μ; μ∘μ = μ, x₂² = id − 2μ + μ = x₂ | true; excludes the finer-partition direction (which would give id) | none |
| 3.2 loop convention and descent | k = ℚ, q primitive cubic in ℚ(ζ₃) | q + q⁻¹ = −1; Q = −q: −(Q + Q⁻¹) = q + q⁻¹ = −1; order of Q² = 3 | both sides −1, parameter in k | none |
| 4.3 Théorème 8.17 | T₁ = Vect, T₂ = T, η the unit functor | η(π(Vect)) trivial, so objects of T with trivial π(T)-action: multiples of 𝟙 = Vect | equivalence holds; hypotheses equal Deligne 1990, 8.17 with 8.1 | N01 |
| 4.4 dichotomy (cites 4.3) | d = 0, B = 0 | F(Δ) = F(X) = 0, S_I trivial, Rep(S_I, ε) = Vect = Rep_k(S₀); k perfect so 8.17 applies | consistent | none |
| `Suggested.lean` | elaboration; `HeartCarrier` | no warning, no `sorry`; elaborated type keeps all six instance binders | sound | N02 |

The rows for untouched statements stand as in the previous review, of `8a1a990`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | TemperleyLieb §§7.1, 7.5 | yes (main) | yes | envelope, root-of-unity quotient |
| 0.2 | QuantumGroupsAtRootsOfUnity §§10.2, 10.9 | yes (this pull request) | yes, for q ∈ k | C01 |
| 0.3 | DeligneInterpolationCategories §4.1 | yes (open new roadmap) | yes | specialization, kernel N, quotient equivalence |
| 0.3 | TemperleyLieb §7.2 | yes (main) | yes | tensor-ideal quotient |
| 1.1 | DeligneInterpolationCategories §§0.1, 1.1–1.2, 2.1 | yes | yes | unchanged |
| 3.2 | QuantumGroupsAtRootsOfUnity §§10.8–10.9 | yes | yes | derived comparison over any field; Hom-vanishing description |
| 3.2 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.2 | yes (this pull request) | yes | bounded carrier, triangles, splitting |
| 4.3 | TannakianCategories §2.4 | yes (main) | yes | π(C), its action, affine C-schemes |
| 4.4 | TannakianCategories §§2.2, 2.4 | yes (main) | yes | Théorème 8.17 now from §4.3 here |
| 4.4 | DeligneInterpolationCategories §§2.1, 4.2 | yes | yes | unchanged |
| 1.2 | DeligneInterpolationCategories §1.1 | yes | yes | unchanged |
| 1.2 | TemperleyLieb §§7.1, 8.1 | yes (main) | yes | monoidal `Karoubi` envelope; strong monoidal extension along `Mat_` and `Karoubi`, linear when the functor is |
| 2.2 | TemperleyLieb §7.2 | yes (main) | yes | tensor ideals of a monoidal preadditive category, zero detection in the quotient, extension of ideals along `Karoubi` |
| 3.1 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.1–1.2 | yes (this pull request) | yes | bounded carrier, triangles, signed tensor product, splitting |
| 3.3 | BoundedTensorHomotopyCategories §1.1 | yes (this pull request) | yes | signed tensor product and reversed-degree duals on bounded complexes |
| 3.3 | EtaleDualityAndPerverseSheaves §2.1 | yes (main) | yes | heart of any t-structure on a triangulated category is abelian; short exact sequences are the distinguished triangles; no boundedness assumed |
| 3.3 | QuantumGroupsAtRootsOfUnity §10.9 | yes (this pull request) | yes, for q ∈ k | finite length of block hearts, enough projectives, generation by subquotients of powers of the standard object; C01 for the field |
| 4.1 | BoundedTensorHomotopyCategories §§0.1–0.2, 1.1, 1.3 | yes (this pull request) | yes | exact tensoring, cohomology of K⊗Y, nonzero-object detection under simple unit |
| 4.1 | EtaleDualityAndPerverseSheaves §2.1 | yes (main) | yes | heart triangles as short exact sequences, used for exactness of the extension |
| 4.2 | TemperleyLieb §7.2 | yes (main) | yes | factorization through the quotient by a tensor ideal with its monoidal structure (`TauCeti.MorphismIdeal.lift`) |

- Source locators checked against the text: CO11 §6.3 with Theorem 6.10 and Remark 6.11 (CO11 lines 1800–1840), Proposition 2.1, Theorems 2.6, 3.24, 5.3, Lemmas 6.2–6.3, Theorem 6.4, Remark 6.5; 38 numbered statements of CO13; Deligne 1990, 8.1, 5.17, 8.15, 8.17; Deligne 2007, 8.3, 8.10, 8.19, 8.20, B1; Ostrik math/0509530 §§2.4–2.5, Proposition 2.7. None wrong.
- Library declarations opened: none new; the Mathlib names cited in the contracts were opened in the previous review.
- Cross-roadmap citations resolved: 20 rows above, all found.
- Dependency check: `depcheck: 44 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with no message at all.
- The pull request's title and description agree with this head (any characteristic-zero field, Loewy inputs, three restatements removed, QuantumGroupsAtRootsOfUnity revised with its numbering kept).
- No change outside the three roadmap folders the pull request owns.

Overlap check: read DeligneInterpolationCategories, DeligneSkeinRecognitionAndDeformations, G2PolynomialRecognitionAndDeformations, SU2ModuleCategoriesAndFullCentreRealization, TannakianCategories, TemperleyLieb, SpidersAndWebs (as in the previous review; DeligneInterpolationCategories §4.1 and TannakianCategories §2.4 read again at their present heads); the specialization functor and its quotient equivalence are owned by DeligneInterpolationCategories §4.1 and now consumed; the tilting-block quiver is owned by QuantumGroupsAtRootsOfUnity §10.9; Deligne's Théorème 8.17 is stated here, no other roadmap states it; nothing else shared.

Source independence: changed passages only; 9 passages compared with 4 sources (§0.2 Martin paragraph, §0.3, the Check of 1.1, §3.2 descent paragraph, §4.3 reconstruction paragraph, the Conventions, two contract paragraphs, the module docstring), none shared beyond formulas and lists of hypotheses; largest share Comes–Ostrik 2013; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: Layers 2–4 are the main results of Comes–Ostrik (2013): the tensor-ideal classification and the universal property of Deligne's Rep^ab(S_d) conjectured by Deligne (2007, 8.21.2); Layer 0 is the block description of Comes–Ostrik (2011). Rests on the README and on both papers as read.

Scope: mainstream mathematics — Comes–Ostrik, Algebra & Number Theory 8 (2014) 473–496 (Crossref record); Comes–Ostrik, Adv. Math. 226 (2011) 1331–1377; Ostrik, Geom. Funct. Anal. 17 (2008); Deligne, Grothendieck Festschrift II, Birkhäuser 1990; Deligne, Tata Inst. 2007 (the last four from the 2013 paper's bibliography).

## Not verifiable

- Martin 1996, Proposition 9: not opened; the statement and the ranges of m are taken from Comes–Ostrik 2011, §6.3, which quotes it.
- Deligne 1990 was read from an OCR of a scan; the statements of 8.1, 8.15, 8.17 and 5.17 are legible, the proof (8.26) was not checked.

## Source issues

- none

## For the human reviewers

- none
