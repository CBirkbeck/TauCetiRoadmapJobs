<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31673#issuecomment-7642712003 -->
Review (claude) of b8a211e

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources (Gest, RC26a, HA), none shared; largest share Gest, about 66 of about 90 locators; contents compared with Gest Lectures VI–VIII: independent, the order of Layers 2–4 being forced by the dependency lines of §§3.5, 4.4 and 4.7.

**Research link:** The layers extend the algebra of Stefanich rings of Scholze–Stefanich (Scholze's 2026 lecture notes, Lectures VI–VIII), which Rodríguez Camargo (2025) uses for the two-level classes of his Cartier duality and which strengthens Gaitsgory's 1-affineness (2015); rests on the README and on Gest, RC26a and Gai15 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the four findings of the first review are repaired, and the passages the repair added (the pseudofunctor of §4.1, the comparison map of §4.3, the new §4.8, the citations of RationalAnalyticPrismatization §§0.1–0.4) hold on every instance I computed and at every locator I opened. There is no finding. There are six small corrections (a Check that needs "κ uncountable", a functor the every-κ definition of n-affine uses before it is introduced, two incomplete *Needs:* lines, an unnamed provider for `D(R)`, and the place of §4.8 at the package stage) and four format notes, none blocking.

## C01 — The second Check of §1.2 is true for uncountable κ only, and the section is marked "every regular κ"

A reader takes the Check under the section's marker, and at κ = ℵ₀ it says the opposite of what holds. The Check (lines 276–279) says that the limit of the `Gest(D(k[t]/t^j))` has first term `lim_j D(k[t]/t^j)` and that "the first term is not `D(k[[t]])`". Limits of Stefanich rings are formed in `Pr^L_κ` (the section's own statement), and PresentableNCategories §1.3 says that only κ-small limits for uncountable κ are computed on underlying ∞-categories; in general the limit is `Ind_κ` of the limit of the κ-compact objects. At κ = ℵ₀ that is `Ind(lim_j Perf(k[t]/t^j)) = Ind(Perf(k[[t]])) = D(k[[t]])`, so the formal completion would be 0-affine. Write "for κ uncountable" in the Check, as the Checks of §§0.4, 3.6 and 4.3 do; the Checks of §§2.2 and 3.2 that reuse the example stand in sections that already assume it.

## C02 — The definition of n-affine for every regular κ (§2.1) uses a functor that §0.3 introduces only for uncountable κ

§2.1 (line 417) calls B n-affine "when it lies in the essential image of `CAlg(A_{n+1}) → StRing_{A/}` (§0.3)" and is marked for every regular κ. In §0.3 the part marked for every regular κ gives the limit description and the left adjoints of the transition functors only; "the induced functor `CAlg(A_n) → StRing_{A/}` … left adjoint to `B ↦ (B/A)_{n−1}`" appears under "κ uncountable" (lines 163–165). The functor exists for every κ, as the left adjoint of the projection of the limit to `CAlg(A_n)`; only its full faithfulness and the description of `StRing_{A/}` as a colimit in `Pr^L_κ` need the cited proposition. One sentence in the every-κ part of §0.3 ("each projection `B ↦ (B/A)_{n−1}` has a left adjoint `CAlg(A_n) → StRing_{A/}`, compatible with the left adjoints of the transitions") makes the kept variant of §2.1 well defined at ℵ₀. I checked it on `A = Gest(V)`: there every transition is `R ↦ Mod_R(−)`, fully faithful for every κ by PresentableNCategories §4.1, and the functor sends S to `Gest(Mod_S(V))`, as the Checks of §2.1 use.

## C03 — The *Needs:* line of §4.5 lists §1.7 (b) only, and the route also uses §1.7 (c)

An implementer who reads "1.7 (b)" (line 758) builds the left adjoint of `1 → lim_i (B(i)/A)_m` and is then left without the second condition of n-suaveness. The proof of Gest Proposition 7.5 (p. 62, Gest lines 2368–2372) takes both halves of Lemma 7.6: the left adjoint of a map into a limit, which is §1.7 (b), and the right adjoint of the counit `colim_i (B(i)/A)^!_m → 1`, a map out of a colimit, which is §1.7 (c). Write "1.7 (b)–(c)".

## C04 — The route of §4.8 uses inputs that its *Needs:* line and its locators do not name

Part (a) regards a symmetric monoidal ∞-category as a commutative monoid of `Cat∞`; with the carrier of EnhancedDerivedSheaves §E5:abstract.1 (a coCartesian fibration over `N(Fin_*)`) that is straightening over `N(Fin_*)`, which EnhancedDerivedSheaves §E0.7 supplies and the *Needs:* line (lines 829–830) does not list. The involution of `Cat∞` that HA Remark 2.4.2.7 uses is built there from the homeomorphism `|K| ≅ |Kᵒᵖ|`; no roadmap or pinned declaration provides it as a functor of ∞-categories (Mathlib has `SSet.opFunctor` on simplicial sets only), so it is part of what (a) proves, and the section should say so. For (c), HA Remarks 5.2.5.8 and 5.2.5.10 rest on Construction 5.2.5.9, which is written for bitensored ∞-categories over the associative operad and the reversed monoidal structure; "whose construction applies over the commutative ∞-operad" (line 826) is right in substance but names no place. The statement that does carry over is HA Remark 5.2.2.25 (p. 830, for `E_k`-monoidal pairings, HA line 31463), applied to the duality pairing `C × C ×_C C_{/1} → C × C`, which is symmetric monoidal because the tensor product and `C_{/1} → C` are. Add EnhancedDerivedSheaves §E0.7 to the *Needs:* line and Remark 5.2.2.25 to the locators of (c). The statements (a)–(c) themselves are correct: see the table.

## C05 — §5.5 and the third headline are theorems about `D(R)`, and no cited section says that `D(R)` is a commutative algebra of `1Pr`

Everywhere else `D(k)` appears in Checks; §5.5 (lines 930–949) is a target whose statement begins "work over X = Gest(D(R))", with *Needs:* "§§1.3, 2.2, 5.2–5.4" only, and §6.3's Checks and the Summary use `D(R)` the same way. The clause has a provider, which the README does not name: PresentableNCategories §3.1 (Checks) states that `D(R)` lies in `CAlg(Pr^L_{ℵ₀})` for a commutative ring R, and its Layer 0 Examples that compactly generated ∞-categories are objects of every `Pr^L_κ`; the ∞-category itself is *enhancedDerived* of EnhancedDerivedSheaves. Cite them on the *Needs:* line of §5.5 and once in the Conventions, with the two facts the route of (a) takes for granted (invariants under a finite group of invertible order are exact, and `Fun(B^j(G), D(R)) ≃ D(R)` for j ≥ 2), or mark those as proved here.

## C06 — §4.8 belongs to a roadmap on main, so at the package stage it is an addition to that roadmap and not a section here

§§1.4, 1.7 and 4.1 are rightly stated here, PresentableNCategories being a pull request. EnhancedDerivedSheaves is on main, and §4.8 says of itself that its content "belong[s] with its Layer E5:abstract" (lines 808–809). When the package is written, the unit goes to the end of that layer (its last unit is E5:abstract.5, and no line of that README mentions an id E5:abstract.6) and §§4.2, 4.3, 4.5 and the Conventions cite it there; the plan's fourth entry then names EnhancedDerivedSheaves as its supplier. HabiroCohomologyFoundations on main asks EnhancedDerivedSheaves for a neighbouring statement (oplax functors through dual fibrations); the unit should be written so that the two do not become two definitions of "oplax symmetric monoidal": here it is "`Lᵒᵖ` is lax between the opposites".

## N01 — `Hom_M` denotes two objects in §§3.1, 4.1 and 4.2

In §4.1 `X^* = Hom_M(X, 1)` is the internal Hom of M, an object of M, while `Hom_M(X, Y) → Hom_M(Y^* ⊗ X, Y^* ⊗ Y)` two lines below is a map of objects of `(n−1)Pr`; §3.1 applies the second kind (`Hom_{A_{m+1}}(1, −)`) and §4.2 the first. A second symbol for the internal Hom of M would spare the reader the case distinction.

## N02 — In §1.5 the clause on `Mod_R(A_n)` needs n ≥ 1

The section is stated for n ≥ 0, and for n = 0 there is no `CAlg(A_0)`, `A_0` being a commutative monoid in anima.

## N03 — Two clauses listed under "cites by its parts" are not in the cited section

§4.3 (i) says the maps `g^*_m (B/A)^!_m → (B ⊗_A C/C)^!_m` are equivalences "of commutative coalgebras"; RationalAnalyticPrismatization §0.4 and Gest Proposition 6.18 (i) give an isomorphism in `C_{m+1}`. The stronger form follows from §4.8 (b); say that it is proved here, as §3.2 (ii) does for its relative algebras.

## N04 — The coalgebra of `Gest(D(k × k))` is written `k × k` in §4.2 and `k ⊕ k` in §4.8

The second Check of §4.8 describes it as the coalgebra `k ⊕ k` with its counit and comultiplication; the third Check of §4.2 (line 703) would read better with the same symbol. §4.8 also stands after the three sections that need it; since it needs none of them the order is free.

## Questions for the author

- §0.3, every regular κ: the cited proof identifies the transition functors through `CAlg(nPr)_{A_n/} = CAlg(Mod_{A_n}(1Pr))`, which I checked is formal (PresentableNCategories §3.4). Is the equality of `StRing_{A/}` with the colimit in `Pr^L_κ` also meant for κ = ℵ₀? The text asserts it for uncountable κ only, which is what I could verify.
- The two questions of the first review (a route sentence for §1.4 beyond sets and `N = 1Pr`; a negative Check at κ = ℵ₀ for §§1.3–1.4) are still open. I checked §1.4 again by the argument that `Fun(K, Ani)` is self-dual in `Pr^L_κ` for κ-small K, so tensor and cotensor by it agree in every object of `2Pr`; I found no obstruction.

## Verified sound

**The repairs, finding by finding.**

- F01 (restated statements of RationalAnalyticPrismatization Layer 0): repaired. §2.2 now reads "Gest Proposition 6.6 (p. 51) is RationalAnalyticPrismatization §0.2, which this roadmap cites by the following parts"; §§0.3, 3.2, 3.4, 3.7, 4.3, 4.4, 4.7 are worded the same way; the Scope begins "RationalAnalyticPrismatization Layer 0 owns …" and lists what is kept as a variant ("for every regular κ") and what is owned outright; the Summary's headlines are now §§3.5/5.2, 4.5, 5.3–5.5 and 6.2. I compared each list of parts with `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` §§0.1–0.4 on main: every part is there (two added clauses: N03). The plan marks 2.2, 3.4, 3.7 and 4.7 as cited.
- F02 (comparison maps for suave maps): repaired. §4.3 now says the relative algebras of the base change are `Hom_{C_{m+1}}(g^*_m (B/A)^!_m, 1)` and the comparison map "is an equivalence when `(B/A)^!_m` is dualizable … and need not be one otherwise", with the Check on `ℕ_X`; §0.5's last sentence agrees. Recomputed below.
- F03 (dualizing adjunctions at non-dualizable objects): repaired. §4.1 states the pseudofunctor `X ↦ Hom_M(X, 1)` on the 1-cell opposite "for all objects X, Y, dualizable or not", and the second bullet of §4.2 uses it.
- F04 (coalgebra structure unowned): repaired. §4.8 states the opposite symmetric monoidal structure, the oplax left adjoint and the lax functor `Hom(−, 1)`; §§4.2, 4.3, 4.5 and the Conventions cite it; the contract of GeneralizedCohomology §2.11 no longer claims the oplax statement (remaining points: C04, C06).
- C01–C03, N01, N02 of the first review: applied (§4.4 split; §0.2 and the two Dependencies paragraphs; the fibres in §5.5 (a); "a proof may take another route"; "0-proper and not n-affine").

**The repaired patterns in the rest of the design.** Statements at a wider cardinal than the supplier's: every section marked "every regular κ" was recomputed at κ = ℵ₀ (C01, C02; the others hold, e.g. the Check of §0.5 because the insertion of `CAlg(1Pr)` is fully faithful and colimit-preserving for every κ). Comparison maps asserted to be equivalences: §§2.2 (ii), 3.2 (iii), 6.3 (a) use affine or prim base change only. Adjunctions dualized: §§4.2, 4.7, 6.2 use §4.1 at objects where it applies. Inputs named in prose only: C03–C05.

**Sampled locators (15 targets) and the new ones, read in the texts.** 0.3: Proposition 6.2 and its proof, pp. 47–48 (Gest lines 1740–1784). 1.1: p. 47 (Gest lines 1717–1720), Remark 3.14, p. 28 (Gest line 964). 1.2: §6.2, p. 50 (Gest line 1826), proofs of 7.5 and 7.9, pp. 62, 65 (Gest lines 2365, 2488), §8.2, p. 66 (Gest line 2522). 1.3: §§8.3–8.5, p. 66 (Gest lines 2528–2551). 1.4: Theorem 3.4 and Example 3.5, p. 23 (Gest lines 742–778), for sets and `1Pr` as the README says. 1.5: Lemma 6.3, p. 49 (Gest line 1791), paragraph after Definition 6.5, p. 51 (Gest lines 1874–1877). 1.6: Proposition 6.4, p. 49 (Gest line 1808); the reductions by shifting, pp. 53, 55, 58 (Gest lines 1971, 2098, 2232). 1.7: Lemma 6.11, p. 54 (Gest line 2035), Lemma 7.6, pp. 62–63 (Gest line 2379). 4.1: p. 56 (Gest lines 2125–2132), p. 57 (Gest lines 2159–2176). 4.4: Definition 6.19, Proposition 6.20, p. 58 (Gest lines 2214–2220). 4.6: Lemma 6.22, p. 59 (Gest line 2252). 4.8: HA Remark 2.4.2.7, p. 294 (HA line 11127); Remark 5.2.2.19, p. 828 (HA line 31404); Remarks 5.2.5.8 and 5.2.5.10, pp. 860–861 (HA lines 32565, 32587); Corollary 7.3.2.7, p. 1292 (HA line 49482). 5.1: reformulation and Warning 6.8, p. 51 (Gest lines 1871, 1892), Gai15 Definition 1.3.7, p. 13 (Gai15 line 527). 5.4: §§8.3–8.4, p. 66. 6.1: RC26a §2.5.1, Definition 2.5.1 and Remark 2.5.2, p. 19 (RC26a lines 883–925). Also read: Definitions 6.9, 6.12, 6.16, Propositions 6.6, 6.10, 6.13, 6.14, 6.18, 6.21, 7.5, 8.1, Lemma 6.15, Corollaries 8.14–8.16 (p. 75), Mat16 Definition 3.18 (Mat16 line 933). All stand where cited with the hypotheses the README gives; the printed pages of Gest and HA equal the positions used. No locator in the design is flagged by its author as unverified.

**Library declarations opened at the pins.** Mathlib: `SSet.Quasicategory` (`Mathlib/AlgebraicTopology/Quasicategory/Basic.lean`), `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor.mapAdjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), `CategoryTheory.Pseudofunctor` (`Mathlib/CategoryTheory/Bicategory/Functor/Pseudofunctor.lean`), `Bicategory.Opposite.bicategory` (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`; its namespace is `Bicategory.Opposite` at the root, as the README writes, and its docstring says 2-cells keep their direction), `Cardinal.IsRegular` (`Mathlib/SetTheory/Cardinal/Regular.lean`). Tau Ceti: `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal` (a class on a map to the nerve of finite pointed sets), `SSet.SymmetricMonoidalFunctor` (`TauCeti/AlgebraicTopology/Quasicategory/SymmetricMonoidal.lean`), `TauCeti.Biequivalence`. All eleven exist. In the 1-cell opposite an adjunction `F ⊣ G` reads `G ⊣ F` (unit `𝟙 ⟶ F ≫ G` is `𝟙 ⟶ G.op ≫ F.op`), as §4.1 says. The README attributes no backticked name to itself.

**Dependency check.**

```text
candidate: StefanichRings is not in the merge order yet; checked as if placed after PresentableNCategories (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 166 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The README holds no gap token and no contract of the "must provide" kind; the four statements the plan records for suppliers are §§1.4, 1.7, 4.1 (rightly here while PresentableNCategories is a pull request) and §4.8 (C06). Section by section the *Needs:* lines are acyclic (§1.1 needs §0.1 only; §0.2 and §0.3 need §1.1; §4.8 needs no section of Layer 4).

**Elaboration.** Not available in this lane, and the design has no Lean file; the Conventions say that no headline is statable at the pins, which agrees with what the pins hold (symmetric monoidal ∞-categories and bicategories, but no κ-compact objects, presentable ∞-categories or ∞-categories of commutative algebras).

**Adversarial table (changed and added passages, sampled targets, headlines).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.3, every κ | A = Gest(V), κ = ℵ₀; A initial | transitions `R ↦ Mod_R(−)` with right adjoint `End(1)`, fully faithful for every κ; initial ring gives `CAlg((n−1)Pr)`, the tower of PresentableNCategories §5.3 | true | C02 |
| 0.3 Check 2 | `Fun(Δ[1], D(R))` | `End(1) = lim_{Δ[1]} R = R`, first term ≠ `D(R)` | true, every κ | none |
| 0.5 Check | `k[x]`, `k[y]`; κ = ℵ₀ | pushout is the image of `D(k[x]) ⊗_{D(k)} D(k[y]) = D(k[x, y])`; `x + y` not a product `p(x)q(y)` | true, every κ | none |
| 1.1 | C = Ani, `1Pr`, `D(k)` | `(∗, Ani, 1Pr, …)`; `((Ani^κ)^≃, 1Pr, 2Pr, 3Pr, …)` since `Mod_{1Pr}(1Pr) = 2Pr`; `(k^×-monoid, D(k), …)` | true | none |
| 1.2 Check 2 | κ uncountable; κ = ℵ₀ | uncountable: `lim_j D(k[t]/t^j)`, kills `k((t))`; ℵ₀: `Ind(lim_j Perf(k[t]/t^j)) = D(k[[t]])` | true only for uncountable κ | C01 |
| 1.3 | K = `B(ℤ/2)` over `D(ℚ)`; K = ∗ | `Fun(B(ℤ/2), D(ℚ)) = D(ℚ)²`, `ℚ^{hℤ/2} = ℚ`; identity | true | none |
| 1.4 | N = `1Pr`, two points; N = Ani; L = ∅ | fold `⊣` diagonal, product not colimit-preserving; in Ani `∗ ⊔ ∗ ≠ ∗ × ∗`; `Fun(∅, N) = 0` | true for uncountable κ | none |
| 1.5 | n = 0; A = Gest(V), n = 1 | `Mod_{A_0}(Ani) → A_1` with `G(1) = A_0`; identity | true | N02 |
| 1.6 | n-prim under σ; C = Ani | σf asks levels m ≥ n + 1 of `A_{m+2}`, i.e. f at levels ≥ n + 2; `σ𝟙 = Gest(1Pr)` | true | none |
| 1.7 (a)–(c) | two points with `Ani`; `D(k[x_1..x_i])` | `F F^R(a) = a ⊔ a`; `F^R F = − ⊗ k[x_1, x_2, …]` | true | none |
| 3.2 (ii) index | n = 0, m = 0; n = 1 | the proof forms `(B/A)_m = colim` in `CAlg(A_{m+1})`, m ≥ n; the printed `CAlg(A_m)` has no meaning at m = 0 and at n = 1 would give level 0, where `F_0^R F_0 = colim F_i^R F_i` needs the adjoints of 0-primness | README's form is the right one | none |
| 3.5, 5.2 | f the diagonal of an (n + 1)-affine map | Δf (n + 1)-affine by §2.2; section's retraction the projection, a base change of f; `f ∘ g = id_B` reads "Y → X′ is a section" | true | none |
| 4.1 pseudofunctor | M = `1Pr`, `⊔ ⊣ Δ` on `Ani × Ani`; F = id; X = 0 | `Δ^* = fold`, `⊔^* = Δ`, so `G^* ⊣ F^*` is fold `⊣` Δ; fold has no left adjoint (`Map(L(∗), (∗, ∗)) = ∗ ≠ ∗ ⊔ ∗`); `0^* = 0`; `F^*` is κ-compact because `Hom_M(X, Y) → Hom_M(Y^*, X^*)` is a morphism of `(n−1)Pr` | true | N01 |
| 4.2 dual of the coalgebra | `D(k × k)` over `D(k)`; identity | `Map(V, Hom(f_♯1, 1)) = Map(f_♯ f^*V, 1) = Map(V, f_*1)`; `Hom(k ⊕ k, k) = k × k`; `Hom(1, 1) = 1` | true | N04 |
| 4.2 second bullet | counit c with right adjoint r | `c ⊣ r` gives `r^* ⊣ c^*`, and `c^*` is the unit `1 → (B/A)_m`: a left adjoint of the unit | true | none |
| 4.3 comparison map | `ℕ_X` over `D(ℚ)`, g to `D(ℚ[x])`, m = 0, 1; g = id | m = 0: `(∏_ℕ ℚ) ⊗ ℚ[x] → ∏_ℕ ℚ[x]` misses `(x^i)_i`; target `Hom(⊕_ℕ ℚ[x], ℚ[x])`; m = 1: `⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)` dualizable, equivalence; identity | true as restated | none |
| 4.4 | κ = ℵ₀ | definition only; Proposition 6.20 under "κ uncountable" | consistent | none |
| 4.5 | empty limit; `A × A` | `(∅/X)^!_m` initial; `1 ⊔ 1`, equal to `1 × 1` for m ≥ 1; counit `colim → 1` needs Lemma 7.6 (ii) | true | C03 |
| 4.6 | `D(k) → D(k × k)`; `D(k) → D(k[x])` | `⊕` preserves perfect complexes; restriction sends `k[x]` to `⊕_ℕ k`, and there is no left adjoint | true | none |
| 4.7 | `G_a` over k, m = 0, 1 | m = 1 two-sided adjoint; m = 0 no left adjoint; `(B/A)^!_m = f_{m♯}(1) = f_{m,*}(1)` dualizable for m ≥ n + 1 | true | none |
| 4.8 (a) | `(Ani, ×)` | opposite is cocartesian: every anima a coalgebra by its diagonal | true | C04 |
| 4.8 (b) | diagonal `D(k) → D(k)²`; F = id | `Lᵒᵖ` right adjoint of `Fᵒᵖ`; sum sends `(k, k)` to `k ⊕ k`, counit the fold, `e_i ↦ e_i ⊗ e_i` | true | none |
| 4.8 (c) | X = Y = `⊕_ℕ k`; X dualizable | `(∏k) ⊗ (∏k) → ∏_{ℕ×ℕ} k` has image the finite-rank matrices; `X^∨ ⊗ Hom(Y, 1) = Hom(X ⊗ Y, 1)` | lax, strong on dualizables | C04 |
| 5.3 (a), (c) | L two points, M = ∗; m = 0 | unit `1 → φ_*φ^*1` has left adjoint the counit of `φ_!` for m ≥ 1 (`A_{m+1} ∈ 2Pr`); at m = 0 `φ_!(1)` exists in `A_1`; over the initial ring 0-étale, not 0-prim | true | none |
| 5.4 | ℕ over `D(ℚ)`; two points over 𝟙; shift | `(∏ℚ)/(⊕ℚ)` killed by every `e_j`; `∗ × ∗ = ∗`; `(σA)_1 = A_2` κ-semiadditive | true | none |
| 5.5 (a)–(c) | G = ℤ/2, R = ℚ; R = 0; G = 0 | fibres `B^j(G)`, then ∅ or ∗, then ∗; invariants exact; `C_*(B^{j−1}G; R) = R`; induction through §5.2 at n − 1; point `→ ℕ_X` 1-affine by cancellation; degenerate cases are isomorphisms | true | C05 |
| 6.1 | X = `Spec_V V`; Y in `0Aff_V` | `O(X)_1 = D(X)`, `O(X)_2 = Mod_{D(X)}(Pr_V)`; essential image `CAlg(A_2)`, the 1-affine algebras; the functor preserves all limits of `1Aff_V`, in particular finite ones | true | none |
| 6.2 (c), (d) | `ℤ[T]` over ℤ; `Λ × Λ`; identity | 1-suave here = left adjoint at m = 2, counit at m = 2 by dualizability of `(B/A)^!_2`; RC26a's 1-étale is read with f itself, as its Remark 2.5.2 (1) uses; both sides: 0-prim, 1-étale, not 0-suave; 0-étale and 0-proper; all six | true | none |

**Supplier citations of the changed and added sections.** PresentableNCategories is read at the head of its open pull request; the others on main. RationalAnalyticPrismatization and AnalyticStacks also have an open revision; it keeps §§0.1–0.5 and §7.3 under their ids.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PresentableNCategories §§5.2–5.3 | yes | yes | existence, limit and sequence descriptions for every regular κ; names RationalAnalyticPrismatization as owner of `StRing` |
| 0.1 | RationalAnalyticPrismatization §0.1 | yes | yes | `StRing`, Gestalten, `O(X)_n` |
| 0.2 | GeneralizedCohomology §2.11 | yes | yes | relative right adjoint of a monoidal functor preserves inert edges |
| 0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| 0.2 | PresentableNCategories §§3.4, 5.1 | yes | yes | |
| 0.2 | RationalAnalyticPrismatization §0.1 | yes | yes | maps, right adjoints, `(B/A)_n` |
| 0.3 | RationalAnalyticPrismatization §0.1 | yes | yes | Proposition 6.2, with the colimit in `1Pr` |
| 0.3 | PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3, 6.3 | yes | yes | §4.1 fully faithful for every κ |
| 1.1 | PresentableNCategories §§0.2, 3.4, 5.1, 5.3 | yes | yes | `Map(Ani, C) ≃ (C^κ)^≃`; Check on the initial sequence |
| 1.1 | RationalAnalyticPrismatization §0.1 | yes | yes | laws of the initial ring and of Gest(C) |
| 1.2 | PresentableNCategories §§1.3, 3.3, 5.3 | yes | yes | §1.3: κ-small limits on underlying ∞-categories for uncountable κ only (C01) |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* |
| 1.2 | RationalAnalyticPrismatization §0.1 | yes | yes | law on levelwise limits |
| 1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes | yes | forgetful functors, independence of the level |
| 1.6 | RationalAnalyticPrismatization §0.1 | yes | yes | law on the n-fold shift |
| 2.1 | RationalAnalyticPrismatization §0.2 | yes | yes | definition |
| 2.1 (Check) | PresentableNCategories §5.2 | yes | yes | `Sp` not in the image |
| 2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | colimits, (i)–(iii), laws with retracts and limits |
| 3.1 | PresentableNCategories §§7.1–7.2, 7.4 | yes | yes | |
| 3.1 | RationalAnalyticPrismatization §0.3 | yes | yes | definition and its laws |
| 3.2 | RationalAnalyticPrismatization §0.3 | yes | yes | (i)–(iv); (ii) printed with `CAlg(A_m)`, as the README says |
| 3.3, 3.4 | RationalAnalyticPrismatization §0.3 | yes | yes | Definition 6.12, Proposition 6.13 (i)–(iv) |
| 3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes | yes | |
| 3.6 | EnhancedDerivedSheaves §§E5:presentability.4, E5:abstract.2 | yes | yes | *IsRigid*, *IsDualizablePresentable* |
| 3.7 | RationalAnalyticPrismatization §0.3 | yes | yes | the criterion, as a law |
| 3.7 (Check) | PresentableNCategories §§2.1, 3.3 | yes | yes | |
| 4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | §3.5 with C = D gives the internal Hom of C and maps of Homs along linear functors |
| 4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes | yes | |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 4.2, 4.3, 4.4, 4.7 | RationalAnalyticPrismatization §0.4 | yes | yes | Definitions 6.16, 6.19; Propositions 6.18, 6.20, 6.21; preservation of dualizable objects |
| 4.3 (Check) | PresentableNCategories §§1.5, 6.1 | yes | yes | κ-semiadditivity; `Ani^S` self-dual for `|S| < κ` |
| 4.7 | PresentableNCategories §8.2 | yes | yes | stated for 1-cells of `h₂M` |
| 4.8 | EnhancedDerivedSheaves §§E5:abstract.1–.2 | yes | yes | *OMonoidalCategory*, *laxMonoidalFunctors*, *commutativeAlgebras*; §E0.7 is used and not listed (C04) |
| 4.8 | GeneralizedCohomology §2.11 | yes | yes | applied to `Fᵒᵖ` |
| all of the above | RationalAnalyticPrismatization, the cardinal | yes | yes | its Conventions fix one uncountable regular κ and Layer 0 uses no property of it; the README says it uses the statements for every uncountable κ |

**Duplication.** Against Mathlib and Tau Ceti: nothing of this roadmap exists at the pins. Against roadmaps on main and the open ones: the coinciding statements are now cited from RationalAnalyticPrismatization; a search of all open roadmaps and main for Gest Lemma 6.15, Lemma 7.6, Proposition 7.5 and Proposition 8.1 (1) found no other statement of them; no roadmap states the opposite symmetric monoidal structure or oplax left adjoints (HabiroCohomologyFoundations records them as missing; AnalyticStacks uses cocommutative coalgebras without constructing the opposite structure). No open pull request changes this roadmap, drops an id it cites, or names it. Ownership against open pull requests was checked for the 39 whose files are available and, by search, for the others.

Overlap check: read PresentableNCategories, RationalAnalyticPrismatization, AnalyticStacks, EnhancedDerivedSheaves; `StRing`, Gestalten, relative algebras, Proposition 6.2, the five classes with their stability, the rigidity criterion and ambidexterity: owner RationalAnalyticPrismatization Layer 0 on main, cited here; existence of `StRing` for every κ, full faithfulness on dualizable objects, the ambidexterity criterion: owner PresentableNCategories §§5.3, 6.2, 8.2, cited; the two-level classes of `1Aff_V`: owner AnalyticStacks §7.3, cited; nothing else shared.

**Headline theorems.** Four, from the Summary: lowering the level of affineness (§§3.5, 5.2), limits of suave algebras (§4.5), Gestalten of anima (§§5.3–5.5), the two-level classes (§6.2). Each is made by its section with the same hypotheses. None is statable at the pins.

Downstream use: the diagonal of an (n + 1)-affine map with n-prim diagonal is n-affine (§5.2), 6 clauses: map of Gestalten → §0.1; (n + 1)-affine → §2.1; the diagonal → Conventions and §0.5; n-prim → §3.1; diagonal and projection (n + 1)-affine → §2.2 with RationalAnalyticPrismatization §0.2; the section lemma → §3.5 with §§1.6, 2.2 (i).

Downstream use: `B^{n+1}(G)` over `D(R)` is 0-proper and not n-affine (§5.5), 7 clauses: `D(R) ∈ CAlg(1Pr)` → PresentableNCategories §3.1 (Checks), not cited by the README (C05); Gest(C) → §1.1; constant Gestalten → §1.3; their fibre products → §5.3 (b); 0-prim criterion → §5.3 (d) with PresentableNCategories §7.4; lowering → §5.2; cancellation for (c) → §§2.2 (iii), 5.4.

Downstream use: the comparison with the two-level classes (§6.2), 5 clauses: `1Aff_V` and its embedding → §6.1 with PresentableNCategories §§3.4, 4.1; κ-presented → §0.4; the six classes there → AnalyticStacks §7.3; the classes here → §§3.1, 3.3, 4.2, 4.4; the two level-one conditions agree → §§4.1, 4.6, 4.7.

**Copyright and arrangement.** Twenty-four passages were put beside the sources at their locators: the statements of §§0.3, 1.5, 1.6, 1.7, 2.2, 3.2, 3.4, 3.5, 3.6–3.7, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 5.2, 5.4, 6.1 and 4.8 (a)–(c), and the prose of the routes of §§5.3 and 5.5, of the Conventions on indexing and of the discussion in §4.2. The lists of parts agree with the propositions in content and labels, as statements of a dozen to thirty words must; no sentence, list or proof plan of a source is reproduced, and the routes and every negative Check are the roadmap's own. Layers 2, 3 and 4 run in the order of §§6.3, 6.4 and 6.5–6.6 of the notes; the order is forced (§3.5 needs §§2.1–2.2, §4.4 needs §3.3, §4.7 needs §§3.1 and 3.3), and no layer has the scope of a section of the notes: Layer 1 gathers pp. 47–50, 54, 62–63 and 66, Layer 3 adds Lemma 6.15 and the comparison of rigidity, Layer 4 adds Proposition 7.5, Lemma 6.22 and the lemmas of §§4.1 and 4.8, Layers 5–6 have no counterpart. No table, figure or list is taken over.

Source independence: 24 passages compared with 3 sources (Gest, RC26a, HA), none shared; largest share Gest, about 66 of about 90 locators; contents compared with Gest Lectures VI–VIII: independent, the order of Layers 2–4 being forced by the dependency lines of §§3.5, 4.4 and 4.7.

Research link: The layers extend the algebra of Stefanich rings of Scholze–Stefanich (Scholze's 2026 lecture notes, Lectures VI–VIII), which Rodríguez Camargo (2025) uses for the two-level classes of his Cartier duality and which strengthens Gaitsgory's 1-affineness (2015); rests on the README and on Gest, RC26a and Gai15 as read.

## Not verifiable

- Elaboration: this lane does not elaborate, and the design has no Lean file.
- The published versions of Mat16 (Adv. Math. 291) and Gai15 (Contemp. Math. 643): only the arXiv versions were read; the README cites the arXiv numbering.
- Footnote 8 of RC26a Definition 2.5.1 and Ste23 were not reread this round; no statement of the design rests on them.
- The description of `StRing_{A/}` as a colimit in `Pr^L_κ` at κ = ℵ₀: the README does not assert it, and I could neither prove nor refute it (first question).

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be `B ↦ (B/A)_m` to `CAlg(A_{m+1})` for m ≥ n, as its proof computes; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor `Mod_{A_n}(1Pr) → A_{n+1}` for n ≥ 0; it should be `Mod_{A_n}(nPr)`, which for n = 0 is modules in anima over the monoid `A_0`; affects nothing.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the map to the (n + 1)-affine truncation is surjective by Corollary 8.14; it should assume that map eventually suave, which Corollary 8.14 requires and 8.1 (2) does not state; affects the proof.

## For the human reviewers

- Scope: about 66 of 90 locators are to Gest, unpublished lecture notes on an author's page (February 2026, no arXiv or journal version; `packages/StefanichRings/sources.toml`); RC26a is an arXiv preprint. I found no refereed source for the headline theorems.
- Ownership: `packages/StefanichRings/target.md` (line 124) says RationalAnalyticPrismatization Layer 0 "is replaced, not consumed"; the design now consumes it, main having priority. Whether ownership should move is yours to decide.
- Supplier text: `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` §0.3 repeats the misprint of Gest Proposition 6.10 (ii) (`CAlg(A_m)`); this design states the corrected form in §3.2 (ii).
- Licence: the notes and HA are read from their authors' own pages, which state no licence; the README cites them by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8a211e166d4c263ee1788ae0715365d9f6d6564", "job": "REV-DESIGN-StefanichRings~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
