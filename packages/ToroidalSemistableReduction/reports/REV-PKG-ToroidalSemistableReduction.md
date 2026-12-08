<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27973#issuecomment-7526659116 -->
Review (claude) of 2aa9cc9

Verdict: accepted
Conditional on the announced gaps: `canonical-refinement-without-intersection`, `saturated-log-morphisms`

**Source independence:** 16 passages compared with 8 sources (the definitions 1.1, 4.4, 5.1, 0.3; the statements 0.1, 3.2, 6.1, 6.4, 7.1, 7.3, 8.1, 8.2, 8.3, 8.4; the routes of 1.2 and 6.2), none shared beyond a formula or a list of hypotheses; largest share abramovich-karu2000, about 31 of about 95 locators; contents compared with abramovich-karu2000 (its §§1–8: toroidal morphisms, toroidalization, equidimensionality, Kawamata's trick, mild morphisms, Cartier covering, combinatorial restatement): independent, the roadmap puts the combinatorics first, base change and models over a discrete valuation ring in the middle and toroidalization last.

**Research link:** Layers 6 and 8 state the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014) and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case and Adiprasito–Liu–Temkin (2019, preprint) extend Karu's; rests on the README's sources and the texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route sentence that I computed or read against its source turned out false, `Suggested.lean` elaborates with `sorry` as its only warning, and the supplier direction is clean. The acceptance is conditional on the two declared supplier gaps (`canonical-refinement-without-intersection`, `saturated-log-morphisms`). There are three small corrections and one format note, none blocking. One scope question (the general semistable reduction theorem of the Adiprasito–Liu–Temkin preprint is named and not planned) is left to the human reviewers.

No findings.

## C01 — The chapter, theorem number and page of the Kempf–Knudsen–Mumford–Saint-Donat theorem in 1.2 are not what Karu records

In 1.2 (line 271) the locator "Chapter III, Theorem 4.1, p. 161" is followed by "as recorded by Karu §1.1, printed p. 113". A reader who opens Karu at p. 113 finds only the sentence that the one-dimensional case of the combinatorial conjecture is the theorem of that book, with no chapter, number or page (karu2000 lines 115–116; the polytope form is Karu's Theorem 1.2 on p. 112, also without a locator). The chapter and theorem number are printed by T. Saito before Lemma 2.5 (saito2004 line 547), and the page 161 by Abramovich–Rojas in the reduction of their Theorem 0.6 (abramovich-rojas1998 line 209). The smallest change: "…Theorem 4.1, p. 161, as cited by T. Saito before Lemma 2.5 and by Abramovich–Rojas in the proof of Theorem 0.6; Karu, the paragraph after Conjecture 1.5, printed p. 113, for the reduction of the one-dimensional case to it". The similar phrase in 2.2 (lines 369–370) is about the weakly semistable statement, which Karu does record there (karu2000 line 117), and needs no change.

## C02 — In 8.1 the integrality of X is attributed to §2.3 of Abramovich–Karu, which normalizes X and does not address it

The parenthesis "X integral, as its proof assumes, §2.3" (line 1176) sends the reader to a paragraph that replaces X by its normalization and blows up Z (abramovich-karu2000 lines 368–369); nothing there says X is irreducible. What makes the hypothesis part of the source's statement is its terminology section: a modification is a proper birational morphism of irreducible varieties (§0.10, line 148), and Theorem 2.1 concludes with modifications `m_X`, `m_B`. Write "X integral, as the word modification presupposes there, §0.10". The Check with `P¹ ⊔ {x₀}` is correct and stays.

## C03 — Two dependency lines omit a section the text uses directly

The route of 6.4 ends "X′ is regular with reduced fibre over o′ of strict normal crossings support by 6.1 and 5.1" (line 1038), and its `*Needs:*` line (line 1009) lists 4.4, 5.2, 6.1, 6.3 but not 5.1. Likewise the Dependencies of Layer 6 (line 1065) read "Layers 3–5", while 6.1 needs 1.2 and 1.3 by its own `*Needs:*` line (line 922). Add 5.1 to the first and Layer 1 to the second, so that an implementer reading only the dependency lines is not surprised.

## N01 — One docstring line of `Suggested.lean` is 101 characters long

Line 50 of the module docstring ("cone complexes with integral structure, …") exceeds 100 characters by one; rewrap it.

## Adversarial table

Values computed by me; "L" is the left or stated side, "R" the computed side.

| Statement | Instance | Computed | Result |
|---|---|---|---|
| 0.1 (i)⇔(ii)⇔(iii) | `ℕ²→ℕ²`, `e₁↦(1,0)`, `e₂↦(1,1)` | ray `(1,0)^*` has values 1, 1: (ii) fails; `k[x,y]→k[x,v]`, `y↦xv`: `x, xv` not a regular sequence, not flat | agree |
| 0.1 | `ℕ²→ℤ`, both `↦1` (P a group, no rays) | (ii) vacuous; Kato's criterion solved with `a₃=e₂+c`, `a₄=e₁+c`, `b=−θ(a₃)`: integral; ring map not flat, consistent since the flatness clause assumes P sharp | agree |
| 0.1 | `P=ℕ⊕ℤ/2`, `e₁↦(1,0)`, `e₂↦(1,1)` | ray positive on both; `θ(e₁)+(0,1)=θ(e₂)+0` forces `a₄=0`, `a₃=e₂−e₁∉ℕ²`: not integral | agree |
| 0.1 | `ℕ²→ℕ`, `e₁↦1`, `e₂↦0` | (ii) holds; `ℕ→0` is integral (quotient by a subgroup), so θ is; the injectivity clause excludes it (`t₂=0`) | agree |
| 0.2 (i)⇔(ii) | A₁ monoid `⟨a,b,c∣a+b=2c⟩`, `θ(1)=c` and `θ(1)=a` | values (1,1): fibre `k[a,b]/(ab)` reduced; values (2,0): fibre `k[b,c]/(c²)` not reduced | agree |
| 0.3 route | general: `v(nx)=v(p)+a_i` | `n·m_i−a_i=min v(p)≥0`, `v(x−θ(m))=v(x)−m_i≥0`; Check `⟨x,s∣2x=2s⟩`: `2(x−s)=0` in the pushout, `x−s` not in it | agree |
| 1.1 ray criterion | quadrant, `N^(2)`, target `(ℝ≥0,2ℤ)` | generators `(2,0),(0,2)`, `ℓ=2`; det 4, index 2: multiplicity 2 | weakly semistable, not semistable, as stated |
| 1.1 Check (Abramovich–Karu §8.2) | `ℤ⁴+ℤ·½(1,1,1,1)→ℤ²` | image of `½(1,1,1,1)` is `(1,1)`; lattice onto ℤ²; index 2 | agree |
| 1.2 Check | quadrant, `ℓ=a+2b`, m=2 | `N^(4)` index 4; `(4,0),(0,2)` det 8; star at `(2,1)` (`ℓ=4`): dets 4 and 4 = index | regular in `N^(4)`, as stated |
| 2.2 | `ℓ=a+2b` | `m=2`, induced lattice `2ℤ×ℤ`, `(2,0),(0,1)↦2,2` | semistable, as stated |
| 2.3 Check | cones `⟨w,e₁,e₂,e₂+e₄⟩`, `⟨w,e₁,e₁+e₄,e₂+e₄⟩` | determinants ±½ = covolume; facet count per half 2+2+1+1 = 6, total 12 | agree |
| 3.1 Check | `x²=s²`, 2 invertible | pushout group `ℤ⊕ℤ/2`, `R=ℕ⊕ℤ/2`, `R/R^×=ℕ`; two lines | agree |
| 3.2 count | `t=x³`, `t=2x³` along `t=s³`; `t=x²y` along `t=s²` | `ℚ[τ]/(τ³−1)`: 2 points, `∣T∣=3`; `ℚ(ζ₃)[τ]/(τ³−2)`: 1 point; `(2,1,−2)` primitive, `T=0`, fibre `κ[w]/(w²)`, 1 point | within "at least one, at most ∣T∣"; agree |
| 3.2 Check | `t=x^a` along `t↦t^d`, `lcm(a)∣d` | torsion of `ℤ^{r+1}/ℤ(a,−d)` has order `gcd(a,d)=gcd(a)` | agree with casalaina-martin2013 Remark 3.5 |
| 3.3 Checks | `s^p=x(1+x)`, `p≥3`; `s₂²=y²+x` on `x=0` | `d(x+x²)=0` at `x=−½`, equation `(s−a)^p−(x+½)²`: singular; `s₂=±y`: two cells | agree |
| 4.2 | `x²y`, `t₁=x₁x₂,t₂=x₃x₄`, blow-up chart | ray `e₁` multiplicity 2 / all values 0 or 1 / cone `⟨e₁,e₁+e₂⟩` not a cell | agree with 0.1, 0.2 |
| 4.4 definition | b generic point; `x²`; `(x,xv)`; `y²−x²(x+1)` | `m=0,l=0`: only regularity; `u·x²`: one factor in `𝔪²` or two associates; two blocks give two associates of x; prime element in `𝔪²` | all four as stated |
| 4.4 fibres over a curve | X a component inside the fibre | `f^♯(t)=0` is no product of independent `y_j` in a domain; fibre not a divisor | both sides fail together |
| 5.1 characterization | `R[x]/(x²−π)`; `X=U=Spec R`; `𝔽_p(t)`, `y(x^p−t)=π` | regular, flat, smooth generic fibre, special fibre `x²=0`; chart would invert π on U; component `x^p=t` not smooth over κ | the added hypotheses are each needed |
| 5.3 | `xy=π²`, `x²=π` | A₁ monoid (multiplicity 2); ray value 2 | not semistable, as stated |
| 5.4 Checks | `x²y=π`; `x^p=p` | cokernel `ℤ²/ℤ(2,1)≅ℤ`; cokernel `ℤ/p` | agree |
| 6.1 | `x²y=π`, `e(R′/R)=2` | `N^(2)=ℤ×2ℤ`, generators `(1,0),(0,2)` at height 2; `xw=ϖ`, `y=w²` | semistable, as stated |
| 6.2 Check | `y²=π` | `c₀=2`; `y²=s²` splits: two copies of `Spec R′` | agree |
| 6.4 choice of B′ | `y²=t` with `s^{e′}=t`, with `s²=t(t−1)` | e′ even: splits; e′ odd: `y=u^{e′}`, `s=u²`, fibre `u²=0`; second: `w²=y²−1`, `s=wy` uniformizer | agree |
| 6.4 Check (Reeve) | cone over an empty non-unimodular tetrahedron at height 1 | Gorenstein terminal quotient, the vertex is a log canonical centre of (X, fibre); a model with reduced snc fibre would need four strict transforms meeting at a point with no exceptional divisor through it, impossible on a ℚ-factorial X | a cover is needed, as stated |
| 7.3 Check | `P(1,1,2)×P²`, one H per component | `e=(2,−1)`, `e′=(0,−1)`; lattice `{b≡c≡d mod 2}` index 4; generators det −8: multiplicity 2 | agree |
| 8.1 Check | `P¹⊔{x₀}→P¹` | an isolated point of the interior over a boundary point would need a local map `ℕ→0`; over the interior it is not flat | agree |
| 8.2 Check | S a field, trivial log structure | geometric fibre log regular, hence normal, hence reduced | agree |
| 8.4, 8.5 Checks | relative dimension 0 and 1; B a point | blocks of total size `≤m`, resp. `≤m+1`; `m=0` gives resolution in dimension ≤ 3 | agree |
| `semistableReduction_curve` | π the identity; `I=0`; fibre over o empty | `l=1`, `π^♯(t)=t`; blow-up of 0 is empty, not integral; excluded by surjectivity | not vacuous, no junk case |
| `semistableReduction_relDim_le_three` | second form of the modification | W lies in `g(X′)`, irreducible, with generic point in the integral generic fibre, so in P; g birational onto P | the two forms of 8.5 agree |

## Verified sound

- **Sources, sampled targets** (all 15, each read at its locator): 0.1 (Abramovich–Karu, Lemma 4.1 and Remark 4.2, abramovich-karu2000 lines 449–461); 1.1 (Definition 8.1, lines 924–931; Karu, Definition 1.4, printed p. 113; Adiprasito–Liu–Temkin, Definition 2.2); 3.1 (T. Saito, Lemma 2.8 (1), saito2004 lines 642–646; Illusie–Temkin, the recollection after Theorem 3.7); 3.2 (Lemma 5.3 and Proposition 5.9 (ii); Karu, Definition 1.4, operation 2; T. Saito §2.2); 4.2 (Lemmas 4.1, 5.2 and the proof of Proposition 4.4); 4.4 (Karu, Conjecture 1.3, printed p. 112; Abramovich–Karu §0.3); 5.3 (T. Saito, Lemmas 1.7, 2.7, Definition 2.2); 6.1 (T. Saito, Theorems 1.8 and 2.9, with the finite separable hypothesis the README says it drops); 6.2 (Kollár–Nicaise–Xu, paragraph 16); 6.4 (Casalaina-Martin, Theorem 3.1, printed p. 78; Karu, Theorem 1.1, printed p. 111); 7.3 (Proposition 7.1, Lemmas 7.2, 7.3, Definition 0.4, Proposition 6.5); 8.1 (Theorem 2.1; Abramovich–Denef–Karu, Theorem 1.1 (1)–(3)); 8.2 (Illusie–Temkin, Theorem 3.7, §3.3.3, Remarks 3.7.1, 3.10.1 (ii)); 8.3 (Theorem 3.10, Remark 3.3.4 (i)); 8.4 (Theorem 0.3; Casalaina-Martin, Theorem 9.1, printed p. 106). Also read: Karu, Theorem 1.6, Lemmas 2.1–2.2, Example 5.1; Kawamata, Theorem 17, printed p. 262; Illusie–Temkin §3.6.1–3.6.6; Stacks, Tag 00R4. No locator the author flagged as unverified remains other than the three uncertified works below.
- **Elaboration**: `Suggested.lean` elaborates at the pins; the only warnings are the two `sorry`s. No `set_option`, no sorry'd data, no `lemma`. The three elaborated types were compared with README 4.4, 6.4 and 8.5: every hypothesis is an explicit binder, none was lost.
- **Padding probe**: both theorems tried with `simp`, `rfl`, `infer_instance`, `trivial`; none closes. Nothing is padding.
- **Headline theorems**: 6.4 and 8.5 are stated; 6.1, 8.3 (no log structures at the pins: no file of the pinned Mathlib or Tau Ceti defines one), 6.2, 6.3 (the only projectivity at the pins is `AlgebraicGeometry.Scheme.IsProjectiveOver`, over an affine base, in `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver.lean`), 8.4 and 2.2–2.3 are named in the module docstring with the missing carrier; the reasons hold at the pins.
- **Library names** (34: 32 elaborated at the pins with `#check`, 2 read in the file): Mathlib `AlgebraicGeometry.Scheme.Hom.normalization` (`AlgebraicGeometry/Normalization.lean`), `IsDedekindDomain.exists_forall_sub_mem_ideal`, `IsIntegralClosure.isDedekindDomain`, `IsIntegralClosure.finite`, `AlgebraicGeometry.GeometricallyIntegral`, `AlgebraicGeometry.Scheme.Hom.fiberToSpecResidueField`, `AlgebraicGeometry.morphismRestrict`, `IsLocalRing.CotangentSpace`, `Ideal.toCotangent`, `ringKrullDim`, `topologicalKrullDim`, the morphism classes; Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AlgebraicGeometry.IsModification`, `TauCeti.specialFiberι`, `TauCeti.genericFiber` (`TauCeti/AlgebraicGeometry/Fibers.lean`), `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `.blowupToBase`, `.isPullback_blowupMap_of_flat`, `.isIso_blowupToBase_restrict_of_disjoint_support`, `AlgebraicGeometry.Scheme.IsProjectiveOver`. All exist. The three backticked names of the roadmap's own are declared in `Suggested.lean`.
- **Cross-roadmap citations resolved** (every cited section exists where cited): ToroidalEmbeddings §§0.1, 2.1–2.3, 3.1–3.5, 4.1, 5.2–5.4, 6.1, 7.1–7.3, 8.1, 8.3, 9.1–9.3 (the accepted package on the board; its Checks on the A₁ monoid, the nodal cubic and `x²y` are there); ConeComplexesAndSubdivisions §§0.1–4.4, 5.1, 8.1–8.2, 9.1–9.3, 10.1, 11.1–11.2 at its open head; CrystallineCohomology CR.5:log-algebra.1–4 with the items *Fine monoids*, *Saturated monoids*, *Log charts*, *Exact*, *Integral*, *Kummer morphisms*, *Log fiber products*, *Kato chart criterion*, *Base change of logarithmic morphisms*, *Log smoothness over log regular schemes*; AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, 0.5, 0.8, 0.9, 4.1, 4.5, 4.8, 6.1, 6.2; SchemeAndStackFoundations §§0.21, 4.12, 4.13, 4.17, 4.20 with `Formal.DeJong.IsSVariety`, `SemistableConditions`, `IsStrictlySemistable`, `IsStrictSemistablePair`, `Formal.SNCData`, `Formal.IsStrictNormalCrossings` in its `Suggested.lean`, the ramification index without completeness and the Check on `V(x−y)`; ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 5.6, 7.7; AbhyankarLemma §0.2 (with the `ℤ_(3)[√3]` Check); LocalUniformization §3.2 (composites of blow-ups) at its open head; StableReduction §§2.5, 4.1 and Layers 7–8; TropicalAndBerkovichArithmetic §2.10; NeronModelsAndSemistableAbelianVarieties §§3.1, 3.10.
- **Supplier order**: the dependency check reports `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order; none is on the list of roadmaps never to be cited.
- **Declared gaps** (2, both with the same slug in the plan and in the README, each with a named supplier and section): `canonical-refinement-without-intersection` is precise and minimal (ConeComplexesAndSubdivisions Layer 10 does state the intersection property as its standing hypothesis); `saturated-log-morphisms` asks for nothing a roadmap provides (CrystallineCohomology CR.5:log-algebra.2 has no saturated morphisms; PrismaticCohomologyPartIV uses the notion in a hypothesis and defines it nowhere).
- **Duplication audit**: no Mathlib or Tau Ceti declaration states either theorem or the coordinate predicate. No roadmap on main or open states weak semistable reduction, Kawamata covers, the lattice dictionary or the coordinate form. Toroidalization is cited from AdicCoefficientsAndComparisonsPartII §6.1 and only its classical forms are stated; strict semistability is cited from SchemeAndStackFoundations §4.20 and compared; the vertical half-line case is cited from ConeComplexesAndSubdivisions §11.2 and extended. No id cited here is dropped by an open pull request, and no other open pull request changes this roadmap.
- Overlap check: read ConeComplexesAndSubdivisions, NormalizedLinksAndModelFunctions, ToricWeakFactorization, WeightedBlowUps, AdicCoefficientsAndComparisonsPartII, LefschetzPencilsAndVanishingCycles, SchemeAndStackFoundations; shared objects and owners: semistable subdivisions over the half-line, vertical case — ConeComplexesAndSubdivisions §11.2 (1.2 here extends it); toroidalization — AdicCoefficientsAndComparisonsPartII §6.1; strict semistability — SchemeAndStackFoundations §4.20; cone complexes of strict normal crossings pairs — ToroidalEmbeddings and NormalizedLinksAndModelFunctions, not this roadmap. Nothing has two owners.
- Downstream use: the theorem of Kempf–Knudsen–Mumford–Saint-Donat (README Summary and 6.4), 7 clauses: nonsingular curve over k → `IsIntegral`, `TauCeti.AlgebraicGeometry.IsRegular`, Mathlib morphism classes, `topologicalKrullDim`; smooth off o → `AlgebraicGeometry.Smooth` of `morphismRestrict`; finite cover with one point over o → `AlgebraicGeometry.IsFinite`; blow-up supported over o′ → `IdealSheafData.blowup`, `.support`; X′ integral and regular → the same classes; reduced snc fibre → `HasSemistableCoordinatesAt` (4.4, fibres over a curve); strict semistability of the localization → 5.2 with SchemeAndStackFoundations §4.20 (README only).
- Downstream use: Karu's theorem (8.5), 6 clauses: projective varieties → `Scheme.IsProjectiveOver`, `IsIntegral`; geometrically integral generic fibre → `GeometricallyIntegral` of `fiberToSpecResidueField`; relative dimension → `topologicalKrullDim`; projective alteration → surjective, finite over a nonempty open; modification of the proper transform → isomorphism over a nonempty open with surjective composite (equivalence proved in 8.5); semistable → `HasSemistableCoordinatesAt` at every point.
- Downstream use: weak semistable reduction (8.3), 5 clauses: quasi-excellent ℚ-scheme, maximally dominating → SchemeAndStackFoundations §0.21, AdicCoefficientsAndComparisonsPartII §0.2; alteration, proper transform, pseudo-projective → §§0.3, 0.5; log smooth → CrystallineCohomology CR.5:log-algebra.3; integral with reduced fibres over a regular base → 4.1; toroidal boundary → ToroidalEmbeddings §2.2 with 3.1. Not statable at the pins, as the docstring says.
- **Copyright**: wording, arrangement and reuse checked; the result is the next line.
- Source independence: 16 passages compared with 8 sources (the definitions 1.1, 4.4, 5.1, 0.3; the statements 0.1, 3.2, 6.1, 6.4, 7.1, 7.3, 8.1, 8.2, 8.3, 8.4; the routes of 1.2 and 6.2), none shared beyond a formula or a list of hypotheses; largest share abramovich-karu2000, about 31 of about 95 locators; contents compared with abramovich-karu2000 (its §§1–8: toroidal morphisms, toroidalization, equidimensionality, Kawamata's trick, mild morphisms, Cartier covering, combinatorial restatement): independent, the roadmap puts the combinatorics first, base change and models over a discrete valuation ring in the middle and toroidalization last.
- Research link: Layers 6 and 8 state the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014) and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case and Adiprasito–Liu–Temkin (2019, preprint) extend Karu's; rests on the README's sources and the texts read.

## Not verifiable

- `kkms1973` (uncertified): the theorem on p. 53, Chapter II Lemmas 1–2 (pp. 102–103), Chapter III Example 2.3 and Theorem 4.1 (p. 161) and Chapter IV §3 were checked only as other texts print them (Casalaina-Martin, T. Saito, Abramovich–Rojas, Kollár–Nicaise–Xu); "Chapter II" for the two lemmas is printed by none of the texts I read.
- `tsuji2019`, `yoshioka1995` (uncertified): cited for attribution through Illusie–Temkin and T. Saito; not opened.
- Abramovich–Karu and T. Saito were read in the preprint versions the manifest records; the published numbering was not compared.
- The Tau Ceti module holding `TauCeti.specialFiberι` and `TauCeti.genericFiber` has no object file at the pin, so these two names were read in the source file and not elaborated.
- The Check of 6.4 on Reeve's tetrahedra was verified by my own argument (in the table), not against a source.
- Automatic checks set aside as false positives: the report that ToroidalEmbeddings exists nowhere (it is an accepted package on the board, earlier in the merge order), and the six `Formal.…` names reported as found nowhere (they are declarations of SchemeAndStackFoundations' `Suggested.lean` on main, cited as a supplier's).

## Source issues

- **Error** in saito2004 at the paragraph after Definition 1.6: the source says that over a perfect residue field semistability is equivalent to regularity, flatness, a normal crossings boundary and a smooth generic fibre with relative normal crossings; it should also require a reduced special fibre, as `x² = π` shows; affects nothing.

## For the human reviewers

- Scope: 2.3 and 8.5 stop at relative dimension three (Karu 2000). The preprint `alt2019` (Theorems 2.7, 4.5, 4.7) claims the general case; the README names it as "not a target" (Scope, line 1413), and ConeComplexesAndSubdivisions leaves that statement to this roadmap.
- Licence: `casalaina-martin2013` was read from an operator-held copy of the whole proceedings volume, and `saito2004` and `abramovich-karu2000` from preprints; the manifest records both facts.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2aa9cc94342845cbed86a2eab2c17fecc40b0bd6", "job": "REV-PKG-ToroidalSemistableReduction", "model": "fable", "worker": "chris-x29"} -->
