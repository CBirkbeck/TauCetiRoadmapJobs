<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40292#issuecomment-7888951546 -->
Review (claude) of ab7f0fa

Verdict: needs_changes

**Source independence:** 8 passages compared with 1 source (1.1–1.3 against the first paragraph of the proof of Lemma 1.3; the route of 2.2 and the symmetrisation route against its second and third paragraphs; 1.4 against the sentence after Theorem 1.1; the Conventions on Selmer groups against Definition 1.2; 3.2(a)–(c) against Corollary 1.8 and its proof; 3.2(d) and the change-of-level route against Corollary 30.1 and its proof; the last-step paragraph against the proof of Theorem 1.1), none copied; the longest shared run is about eight words in 3.2(d) (OAI26TSF line 30010), which the mathematics forces; largest share OAI26TSF, 18 of 30 locators; contents compared with OAI26TSF: independent (its thirty sections are the tensor-geometric argument; Layers 1–3 draw on its §1.2, one corollary of §1 and two pages of §30).

**Research link:** the headline targets are the reduction (Lemma 1.3) and the descent corollaries (Corollaries 1.8 and 30.1) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), around the conjecture of Tate and Shafarevich as stated there; rests on OAI26TSF and the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI preprint, whose Lean library (openai/math, guide lean/docs/386.md, ShaAV/Finiteness.lean) carries finiteness of Ш, its reduction and the Selmer corank statement; this meets the published-mathematics and personal-mathematics tests. Field: number theory. Fit: built on Tau Ceti's abelian varieties and Mathlib's Ш.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planned section "Passage from finite abelian Selmer groups to p^∞" of SelmerIwasawaCohomology rests on HeightsRationalPointsAndObstructions §1.7, and that roadmap consumes SelmerIwasawaCohomology

   Written into SelmerIwasawaCohomology as drafted, the section makes two roadmaps on main cite each other, and the supplier cites a roadmap that stands after it in the merge order. The draft (in the supplier contracts, under "Sections this roadmap adds") states (c) "with r the rank of A(K) … `Sel_{p^∞}(A/K) ≅ (ℚ_p/ℤ_p)^{r+s} ⊕ F`", (d) with `(A(K)/A(K)_tors) ⊗ ℤ_p` and (e) with "the corank … is r" and `V_p Sel_{p^∞}(A/K) ≅ A(K) ⊗ ℚ_p`, and its route says "Mordell–Weil (HeightsRationalPointsAndObstructions §1.7) gives `A(K) ⊗ ℚ_p/ℤ_p ≅ (ℚ_p/ℤ_p)^r`". These statements do need finite generation: for a group such as ℚ the tensor with ℚ_p/ℤ_p is zero while the rank is one. But on main HeightsRationalPointsAndObstructions is a consumer of SelmerIwasawaCohomology: its §1.0a needs "SelmerIwasawaCohomology §2.12a for the number-field point, kernel and conjugation interfaces", its §§1.3–1.5 apply §2.12a's carriers, descent sequence and finiteness, and §1.7 is built on those through §1.6. SelmerIwasawaCohomology names HeightsRationalPointsAndObstructions only as a consumer (its paragraph "HeightsRationalPointsAndObstructions §§1.0a–1.5 and 3.17a–3.17d consume the abelian Kummer/Sha carriers"), and §2.12a says in so many words "No Mordell–Weil theorem is needed for these adapters". The merge order has SelmerIwasawaCohomology before HeightsRationalPointsAndObstructions. The third planned section (field automorphisms) inherits the problem through its last clause, "the isomorphism `V_p Sel_{p^∞}(A/K) ≅ A(K) ⊗ ℚ_p` intertwines the actions".

   The smallest change keeps the supplier section free of the Mordell–Weil theorem and lets this roadmap, whose 3.2 already needs HeightsRationalPointsAndObstructions §1.7, supply it. In the supplier section: keep (a) and (b); in (c)–(e) let r be the ℤ_p-corank of `D = A(K) ⊗ ℚ_p/ℤ_p`, which is divisible for every abelian group A(K) (so the sequence still splits) and of finite corank because `D[p]` is a quotient of `A(K)/pA(K)`, which embeds in the finite `Sel_p(A/K)` of §2.12a; write `T_p D` and `V_p D` where the draft writes `(A(K)/A(K)_tors) ⊗ ℤ_p` and `A(K) ⊗ ℚ_p`; delete the citation of §1.7 from the route; make the same replacement in the last clause of the field-automorphism section. In this roadmap, 3.2 then adds one line to its route: by HeightsRationalPointsAndObstructions §1.7, A(K) is finitely generated, so `D ≅ (ℚ_p/ℤ_p)^{rank A(K)}`, `T_p D ≅ (A(K)/A(K)_tors) ⊗ ℤ_p` and `V_p D ≅ A(K) ⊗ ℚ_p`, naturally in A and K. The statements of 3.2(a)–(d) are unchanged. Tested on the instance: with this wording the supplier section cites §§2.11 and 2.12a, the change-of-level section and Tau Ceti only, and no section of SelmerIwasawaCohomology names HeightsRationalPointsAndObstructions as a need. (The alternative, stating (c)–(e) in a section of Layer 3 here, is equally sound.) The plan's record for this addition changes with it.

**Summary.** The two findings of the first round are repaired, and the three layers and the five planned supplier sections recompute soundly, but the design needs one more change. The planned section on the passage to p^∞, written for SelmerIwasawaCohomology, takes the Mordell–Weil theorem from HeightsRationalPointsAndObstructions §1.7, a roadmap that itself consumes SelmerIwasawaCohomology §2.12a, so the supplier would cite its own consumer (R01); this is the pattern of the first round's first finding, in another supplier. There are two small corrections and three format notes, none blocking.

## Repairs of the first round

- F01 (geometric simplicity had three owners; the draft unit cited a consumer of its supplier): **repaired**. The Conventions now read "This is the predicate of SatoTateGroups §8.3, which also proves that a geometrically simple variety is simple", and the planned unit is "at the end of Layer 8 … after §8.8" of SatoTateGroups, defines no predicate and cites only AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5 and A6.31, which Layer 8 of SatoTateGroups already consumes (its Dependencies name "AbelianSchemesAndArithmeticModuli A4–A6", and §8.2 needs §A3.2). AbelianSchemesAndArithmeticModuli does not name SatoTateGroups anywhere, so this addition cites downward.
- F02 (push-forward on Ш along arbitrary homomorphisms attributed to a section that has it only for isogenies): **repaired**. Section 1.2 now reads "Construct the induced map f_* … and prove that it carries Ш(A/k) into Ш(B/k)", with the route through `ContinuousCohomology.map` and `ContinuousCohomology.map_comp`; the contract for §2.12a reads "the compatibility of the points and the torsion kernels with homomorphisms; the local H¹ comparison, compatible with Kummer maps and isogenies".
- C01: **repaired** (`TauCeti.GroupScheme.baseChangePointMulEquiv`, found in `TauCeti/AlgebraicGeometry/GroupScheme/BaseChange.lean`).
- C02: **repaired** (no needs line cites a whole layer; the planned sections are named by title because they have no id yet).
- C03: **repaired** ("No roadmap of the repository … carries the manuscript's last step; it is outside this roadmap").
- C04: **repaired** ("its theorem is the conclusion of (b) for K = ℚ, asserted outright rather than from the period bound").
- C05: **repaired** ("Theorem 3.5 (p. 114), proved in §§3.2–3.3").
- C06 (title): marked not actionable in the package, with the reason that the title is the roadmap's name. The remark was an offer; the reason holds and it is settled.
- N01: **repaired** (3.1 now says which model of the Galois group each Ш is stated on and names `TauCeti.absoluteGaloisGroupRestrictEquiv`).

## C01 — The draft unit for SatoTateGroups ends with a citation that will not resolve there, of a source that does not prove (d)

The unit closes "(OAI26TSF, Lemma 1.3 and its proof, p. 3, with the correction of 2.2)". Inside SatoTateGroups "2.2" is that roadmap's own §2.2, a section of its layer on the Sato–Tate axioms, so a reader is sent to the wrong place; and a supplier's section should not point at its consumer. Moreover the source's proof decomposes over the ground field (OAI26TSF line 111) and so does not establish (d), as 2.2 of this README itself says. The unit derives (a)–(d) from the sections its route cites; drop the source line from the unit, or keep "Lemma 1.3, p. 3" for the statement only and leave the remark on the correction in 2.2 here.

## C02 — The route of 2.2 lists the implications still to prove and omits (ii) ⇒ (i)

Section 2.1 proves (i) ⇒ (ii) ⇒ (iii) ⇒ (iv) and (i) ⇒ (v), and the route of 2.2 says "By 2.1 it remains to prove (iii) ⇒ (ii), (iv) ⇒ (iii) and (v) ⇒ (i)". These give (ii) ⇔ (iii) ⇔ (iv) and (i) ⇔ (v), with (i) ⇒ (ii), but no arrow from the block (ii)–(iv) back to (i). The missing arrow is the other direction of 1.4 (finite exponent with finite Ш[n] gives finiteness), which 2.2 already lists among its needs. Write "(i) ⇔ (ii) by 1.4" in 2.1, or add "(ii) ⇒ (i) is 1.4" to the route.

## N01 — Section 1.1 can cite the index statement on Mathlib's model directly

The route compares Tau Ceti's `TauCeti.galoisSubgroup` (an open subgroup of the Galois group of the separable closure) with Mathlib's model by hand. The pinned Tau Ceti has, in `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/FiniteExtension.lean`, `TauCeti.isOpen_range_absoluteGaloisGroupExtend` and `TauCeti.index_range_absoluteGaloisGroupExtend`, which state openness and the index of the image of `absoluteGaloisGroupExtend` inside `Field.absoluteGaloisGroup K`; naming them would spare the implementer the transport.

## N02 — The Conventions write A(K̄) where SelmerIwasawaCohomology §2.12a writes A(Kˢ)

Over a number field the two fields coincide, and Mathlib's `Field.absoluteGaloisGroup` is the group of the algebraic closure, so nothing is wrong; one clause saying that the two notations name the same module in characteristic zero would stop a reader from looking for a second carrier.

## N03 — Loose ends in the references and the manifest

"Not planned here" cites Corollary 1.10 of OAI26TSF, which the References list does not carry (it is on p. 14, OAI26TSF line 689). The manifest's locator for OAI26TSF includes Theorem 7.2 (p. 128), which the README no longer cites, and two `version_note` fields say "record D2", a label no reader of the manifest can resolve.

## Questions for the author

- An open revision of SelmerIwasawaCohomology (the one that adds RationalTwoTorsionTwoConverse) has a section 2.12b that uses `Sel_{p^∞}(A/K)` and its ℤ_p-corank for an abelian variety A without defining them. It does not own the object, so there is no second owner, but it would become a reader of the planned section. Is the planned definition (direct limit along the inclusions `A[p^m] ⊂ A[p^{m+1}]`) the one that revision intends? I could not tell from its text.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 kernel of restriction killed by [K : k] | K = k; Reichardt–Lind `2y² = x⁴ − 17` over ℚ(√2) | index 1, kernel 0; `Y = 2y` gives `Y² = 2x⁴ − 34`, at infinity `(Y/x²)² = 2`, so a point over ℚ(√2), class dies, order 2 divides the index 2; Jacobian `y² = x³ + 272x ≅ y² = x³ + 17x` | holds | N01 |
| 1.2 f_* on Ш for every homomorphism; kernel of φ_* killed by n | f = 0; f = id; projection A × B → A; φ = [n], ψ = id | 0_* = 0, kernel all of Ш, and ψ ∘ 0 = 0 ≠ [n]; id; pr₁ equivariant on `A(k̄) × B(k̄)` with no inverse isogeny needed; kernel Ш[n], bound attained | holds | none |
| 1.3 Ш(A × B) ≅ Ш(A) × Ш(B) | B = 0; A = B = E; exponents 2 and 3 | Ш(A); `#Ш(E×E)[2] = (#Ш(E)[2])²`, diagonal of order `#Ш(E)` is proper when Ш(E) ≠ 0; lcm 6, attained by a sum of elements of orders 2 and 3 | holds | none |
| 1.4 finite ⇔ finite exponent given finite G[n] | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | G[n] finite, no exponent, infinite; exponent 2 but G[2] infinite, hypothesis fails; G[n] = 0, no exponent, infinite; exponent 1, finite | both directions hold | none |
| 2.1 immediate implications | zero variety; F′ = F | not simple, so (iii)–(v) silent; (i) gives Ш(X/F) finite, contradicting a pair as in (v) | holds | C02 |
| 2.2 (iii) ⇒ (ii) | dim 0 (r = 0); E × E′ over ℚ, K = ℚ, n = 1 | bound `[K:k]·n·1`; bound lcm(e, e′) | holds | none |
| 2.2 (iv) ⇒ (iii), (v) ⇒ (i) | u : X_{F′} → Y, ψ ∘ u = [n]; infinite Ш(A/k) | bound `[F′:F]·n·e`; finite kernels (1.1, 1.2) keep the image infinite, a finite product of finite groups is finite so some factor is infinite, and stays infinite over every F′ by 1.1 | holds | none |
| 2.2 set of implications | arrows of 2.1 plus the three of the route | classes {(i), (v)} and {(ii), (iii), (iv)} with only (i) ⇒ (ii) between them | closed only with 1.4 | C02 |
| 2.2 Check, Weil restriction R of E over ℚ(i) | Hom(E, E^σ) = 0 over ℚ(i) | `End⁰(R_{ℚ(i)}) = End⁰(E) × End⁰(E^σ)`, conjugation swaps the factors, invariants `≅ End⁰(E)`, a field, so R is simple over ℚ; `R_{ℚ(i)} ≅ E × E^σ` is not simple | true | none |
| SatoTateGroups addition (a), (b), (c) | L = k; L = k̄; E and E/C; E × E′; dim 1; dim 0 | trivial; `AlgebraicClosure L` is an algebraic closure of k; both simple; both contain a 1-dimensional subvariety; subvarieties of a curve are 0 and E; dim 0 is not simple and (c) is silent | holds | none |
| SatoTateGroups addition (d) | A = 0; A = E; R as above; idempotent e_j | r = 0; r = 1; factors E, E^σ over ℚ(i) ⊆ K; `End⁰(B_j) = e_j End⁰(A_K) e_j = e_j End⁰(A_{k̄}) e_j = End⁰((B_j)_{k̄})`, a division algebra, and a non-simple variety has an idempotent other than 0, 1 by Poincaré reducibility | holds; consistent with §8.3's test over K | C01 |
| AbelianSchemesAndArithmeticModuli addition (symmetrisation) | E, `L₁ = O((P))`; general | `φ(a) ↔ −a`; `[−1]^*L₁ ⊗ L₁⁻¹ ↔ −2P`; x = P + T, `t_x^*L₁ = O((−T))`, symmetric; `[−1]^* t_x^* L₁ ≅ L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x) ≅ t_x^* L₁` | holds | none |
| 3.1 (a), (b) | `y² = x³ − x` over ℚ | `E(ℚ)/2` has 4 elements = `#Sel_2`, so Ш[2] = 0 and Ш[2^∞] = 0; dimension 1 gives geometric simplicity by (c) | holds | none |
| 3.2 (a)–(c) | Ш[p^∞] ≅ `(ℚ_p/ℤ_p)^s ⊕ F`, rank r, torsion T | `Sel ≅ (ℚ_p/ℤ_p)^{r+s} ⊕ F`; maximal divisible subgroup has corank r + s, the image has corank r, equal iff s = 0; then `T_p = ℤ_p^r`, T contributes nothing | holds | R01 on where Mordell–Weil enters |
| passage to p^∞ without finite generation | A(K) replaced by ℚ; by a group M with M/pM finite | `ℚ ⊗ ℚ_p/ℤ_p = 0` while the rank is 1; `(M ⊗ ℚ_p/ℤ_p)[p]` is a quotient of M/pM, so the corank is finite | (c)–(e) as drafted need Mordell–Weil; the corank form does not | R01 |
| 3.2 (d) and the change-of-level section | h = 1; m = 2 on `y² = x³ − x`; general | identity; Ш[2^∞] = 0, every h works; image = preimage of `h·Ш[mh] = (hШ)[m]`; zero iff h kills Ш[ℓ^∞] for each ℓ dividing m (a nonzero ℓ-primary torsion group has ℓ-torsion); with Ш finite that is divisibility by the exponent of the sum | holds | none |
| Conventions: direction of level maps | E(ℚ) = ℤP | P in E(ℚ)/2 goes to 2P in E(ℚ)/4, of order 2; colimit of `ℤ/p^m` along p is ℚ_p/ℤ_p | holds | none |
| Conventions: Galois action | `(i, 1 − i)` on `y² = x³ − x` | `i³ − i = −2i = (1 − i)²`; `(−i)³ + i = 2i = (1 + i)²` | holds | none |
| field-automorphism section | pair (`g ↦ σ̃⁻¹gσ̃`, `P ↦ σ̃P`) | `σ̃(σ̃⁻¹gσ̃ · Q) − σ̃Q = g(σ̃Q) − σ̃Q`, the Kummer cocycle of σP when nQ = P; K = k gives the identity | holds | R01 for its last clause |
| Downstream consumers, the last step | bounds quoted | `|δ_e| ≤ P⁻⁴` (Proposition 23.4(3)) against `δ_e ≥ c/P` (Theorem 29.1) gives `c ≤ P⁻³` with P → ∞ | as the source states it | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш over all places, restriction under finite extension, finite Ш[n] |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation and torsion |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | now only for Ш and finite Ш[n]; f_* is this roadmap's |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | additivity and linearity |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points, integer multiplication, functoriality under homomorphisms |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4, A6.41 | yes | yes | isogenies, [n], quotients, factorisation, isogeny factors |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | yes | yes | with 1.2 for the projections |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | finite Ш[n] |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture`; universe not fixed there |
| 2.1 | SatoTateGroups §8.3 | yes, main | yes | `IsGeomSimple`, characteristic zero, implies simple |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A6.4 | yes | yes | Mumford map, polarisations, simplicity |
| 2.2 | SatoTateGroups §§8.2, 8.3 | yes | yes | endomorphism field finite Galois, unchanged by isogeny |
| 2.2, 3.1 | SatoTateGroups, planned section at the end of Layer 8 | planned; last unit is §8.8 | recomputed above | C01 |
| 2.2 | AbelianSchemesAndArithmeticModuli, planned section at the end of Layer A3 | planned; last unit is §A3.13 | recomputed above | rests on §§A2.2, A2.3, A2.8, A2.10, A3.2, A3.11, each present |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison with EllipticCurves Layer 7 |
| 3.2 | SelmerIwasawaCohomology §§2.11, 2.12a | yes | yes | coranks; structure of Ш[p^∞] |
| 3.2 | SelmerIwasawaCohomology, three planned sections at the end of Layer 2 | planned; last unit is §2.28 | recomputed above | R01 for the second and third |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | Mordell–Weil; a legitimate need of this roadmap |
| planned Selmer section (p^∞) | HeightsRationalPointsAndObstructions §1.7 | yes | yes, but upward for the supplier | R01 |
| planned Selmer section (automorphisms) | ProfiniteCohomology §2.4; SelmerIwasawaCohomology §2.28(iii) | yes | yes | conjugation; rational ± decomposition |
| planned SatoTateGroups section | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5, A6.31 | yes | yes | downward for the supplier |
| Scope | RiemannHypothesisStatementsAndConsequences; EllipticCurves Layer 7; HeightsRationalPointsAndObstructions §§3.17a–3.17d; SelmerIwasawaCohomology §§2.12, 2.26, 4.29; ProfiniteCohomology §§6.2, 10.5 | yes | yes | deferrals only |

## Verified sound

- Dependency check, output: `candidate: TorsorPointsAndPairingIncrementsForTateShafarevichClasses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)`; `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. No UPWARD or CYCLE line for this roadmap. The check reads this README's own needs lines; the citation of R01 sits inside a planned supplier section and is found by reading.
- Section check, output: `sections: 0 finding(s) against d1df11c05f29 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- All five suppliers are roadmaps on main: SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions, ProfiniteCohomology.
- Sources, the sampled targets 1.1–1.4, 2.1, 2.2, 3.1, 3.2, read again in OAI26TSF: Theorem 1.1 and the sentence on finite Ш[n] (p. 1, lines 21–24); §1.1 inputs (p. 2, lines 86–89); Definition 1.2 and (1.1) (p. 2, lines 93–99); Lemma 1.3 and its proof (p. 3, lines 102–124, running head "3"); Corollary 1.8 (p. 14, lines 663–667); Proposition 2.24 (p. 40); Theorem 21.3 and Definition 21.4 (p. 517); Definition 23.1 (p. 532); Proposition 23.4 (p. 534, line 26711); Theorem 29.1 (p. 595, line 29765); proof of Theorem 1.1 (pp. 599–600, lines 29984–30001); Corollary 30.1 and the proof of Corollary 1.8 (p. 600, lines 30007–30028); Corollary 30.2 (p. 600); §30.2 (p. 601). 15 locators opened, all hold. The README's remark that the source decomposes over the ground field is accurate (line 111).
- Library declarations opened at the pins (23): Mathlib `ContinuousCohomology.tateShafarevich`, `tateShafarevich_eq_ker_pi`, `mem_tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`), `ContinuousCohomology.map`, `map_comp` (`…/ContCohomology/Functoriality.lean`), `AddMonoid.ExponentExists` (`Mathlib/GroupTheory/Exponent.lean`); Tau Ceti `TauCeti.GroupScheme.baseChangePointMulEquiv`, `TauCeti.AbsoluteGaloisGroup`, `absoluteGaloisGroupRestrictEquiv`, `galoisSubgroup`, `galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupExtend`, `index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits`, `explicitConj1_eq_id_of_mem`, `TateModule`, `TateModule.exact_map`, `WeierstrassCurve.sha`, `sha_eq_shafarevichTateGroup`, `mem_sha_iff`, `finite_torsionBy_sha`, `toAbelianVariety`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`, and `AbelianVariety.baseChange`, `prod`, `trivial`, `mulBy`, `IsIsogeny`, `dim`. All exist under the names the README gives.
- Duplication audit by object. Geometric simplicity: owned by SatoTateGroups §8.3, now cited. Invariance under extension and isogeny and the splitting over the endomorphism field: not stated in SatoTateGroups Layer 8 (§8.3 has only the test `IsGeomSimple A ↔ IsSimple (A.baseChange K)`) nor found elsewhere. Abelian `Sel_{p^∞}` as a defined object, the change-of-level maps and the action of field automorphisms: SelmerIwasawaCohomology has the elliptic case (§§2.12, 2.26) and uses a conjugation action in §2.28 without defining it; no other owner on main or at the open heads searched. No open head adds a section 2.29–2.31 to SelmerIwasawaCohomology, A3.14 to AbelianSchemesAndArithmeticModuli or 8.9 to SatoTateGroups.
- Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, SelmerIwasawaCohomology (main and both open revisions), NeronModelsAndSemistableAbelianVarieties, RationalTwoTorsionTwoConverse, CyclicCoverDescent, AbelianVarietiesOverFiniteFields; shared object: geometric simplicity, owner SatoTateGroups §8.3 in characteristic zero and AbelianVarietiesOverFiniteFields §5.3 over finite fields, cited and not restated here; nothing else shared.
- Downstream use: the equivalence of 2.2, 7 clauses: number fields in one universe → Mathlib `NumberField`; abelian variety and base change → Tau Ceti `AbelianVariety`, `AbelianVariety.baseChange`; Ш(A/k) → SelmerIwasawaCohomology §2.12a; finite exponent → Mathlib `AddMonoid.ExponentExists`; geometrically simple → SatoTateGroups §8.3; symmetric ample L with φ_L an isomorphism → AbelianSchemesAndArithmeticModuli §§A2.3, A2.5; finite extension F′ → Conventions.
- Downstream use: 3.1(b), 4 clauses: W elliptic → Mathlib `WeierstrassCurve.IsElliptic`; Ш(W/K) → Tau Ceti `WeierstrassCurve.sha`; comparison with Ш(E_W/K) → SelmerIwasawaCohomology §2.12a with `TauCeti.absoluteGaloisGroupRestrictEquiv`; period bound → 2.1(iii).
- Downstream use: 3.2, 7 clauses: `Sel_{p^∞}(A/K)`, the Kummer map and the level maps → the planned sections of SelmerIwasawaCohomology Layer 2; automorphism action → the third planned section; corank → SelmerIwasawaCohomology §2.11; rank → HeightsRationalPointsAndObstructions §1.7; Tate module → Tau Ceti `TauCeti.TateModule`; finiteness of Ш → 2.2; structure of Ш[p^∞] → SelmerIwasawaCohomology §2.12a. Every clause has a provider; R01 concerns which roadmap states the step that uses the rank.
- Headline theorems (four, from the Summary): exponent bounds (1.1–1.3), the reduction (2.2), elliptic curves (3.1), Selmer groups at p^∞ (3.2). There is no `Suggested.lean` at the design stage, so no elaboration and no padding probe; this lane does not elaborate.
- Principles: no route-specific shortcut (every number field, every prime including 2, real places included), no re-planned roadmap, no algorithm, no machine path in the three files, no gap token in the README. The organisation is the roadmap's own: the layers are forced by the needs lines (2.2 needs 1.1–1.4, 3.2 needs 2.2).
- Source independence: 8 passages compared with 1 source (1.1–1.3 against the first paragraph of the proof of Lemma 1.3; the route of 2.2 and the symmetrisation route against its second and third paragraphs; 1.4 against the sentence after Theorem 1.1; the Conventions on Selmer groups against Definition 1.2; 3.2(a)–(c) against Corollary 1.8 and its proof; 3.2(d) and the change-of-level route against Corollary 30.1 and its proof; the last-step paragraph against the proof of Theorem 1.1), none copied; the longest shared run is about eight words in 3.2(d) (OAI26TSF line 30010), which the mathematics forces; largest share OAI26TSF, 18 of 30 locators; contents compared with OAI26TSF: independent (its thirty sections are the tensor-geometric argument; Layers 1–3 draw on its §1.2, one corollary of §1 and two pages of §30).
- Research link: the headline targets are the reduction (Lemma 1.3) and the descent corollaries (Corollaries 1.8 and 30.1) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), around the conjecture of Tate and Shafarevich as stated there; rests on OAI26TSF and the README's Summary.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI preprint, whose Lean library (openai/math, guide lean/docs/386.md, ShaAV/Finiteness.lean) carries finiteness of Ш, its reduction and the Selmer corank statement; this meets the published-mathematics and personal-mathematics tests. Field: number theory. Fit: built on Tau Ceti's abelian varieties and Mathlib's Ш.

## Not verifiable

- The files of OAI26lib beyond ShaAV/Finiteness.lean were not opened this round; the README cites them only under "Not planned here" and no statement rests on them.
- The universe in which HeightsRationalPointsAndObstructions §6.5 states `ShaFinitenessConjecture` is not fixed by its text, so "(i) is that predicate" in 2.1 holds up to the universe.
- Ownership against open pull requests was checked through the search over their heads, not by reading each of them.
- Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in OAI26TSF at Lemma 1.3, proof, p. 3: the source decomposes the counterexample into simple factors over the ground field and then treats a factor as geometrically simple; it should decompose over a finite extension over which all geometric endomorphisms are defined; affects the proof.

## For the human reviewers

- Licence: OAI26CC's two statement files carry an Apache-2.0 header of another project (manifest `version_note`); the README cites them by path and declaration only and takes no declaration from them.
- Scope: every headline locator is into one unrefereed, machine-written preprint (OAI26TSF) and its Lean library; the `Scope:` line applies maintainers' decision 1 as the first round did.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab7f0fa6e80ab2e6d9391ab32292a84f708c32d1", "job": "REV-DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
