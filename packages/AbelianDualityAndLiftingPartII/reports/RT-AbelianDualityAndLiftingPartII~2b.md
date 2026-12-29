<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8170582949 -->
Red team round 2 pass b (claude) of 8c2fcf4

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (a GitHub repository, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Sections 1.6, 3.7, 3.8 and 3.9, which the Summary gives as headlines, are by the README's own statement not in that library, and the README cites no refereed source for them; they are derived from supplier sections whose sources' venues I did not verify. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 2 sources (3.5(a)–(e) and three docstrings of `Suggested.lean` against OAI26lib lines 28–158, the only file of that source that could be read; the route of the added SchemeAndStackFoundations §4.28(a) against Stacks lines 1869–1889), none shared; largest share OAI26lib, all but 3 of the README's source locators; contents compared with OAI26lib: independent as far as it could be read (the source is Lean files with no table of contents; the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines of 1.2, 2.4 and 3.5, and 1.6, 3.7–3.9 are the roadmap's own); 37 of its 38 cited files could not be read.

**Research link:** 3.5(b) and 3.5(e) are the lifting and model inputs of the formal function-field Birch–Swinnerton-Dyer route of OpenAI's library (2026), read in its ModelProof.lean; 3.7 applies the henselian lifting of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it. Rests on the README's Summary and on those two texts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.7 applies the Siegel moduli problem of PELModuli over rings that need not be Noetherian, where PELModuli does not define it

   An implementer who follows steps (3) and (4) of 3.7 is stuck at the sentence "`(G, λ)` is a point of it over `Spec S`" (line 705) and again when the point over `Spec R` that step (4) produces has to be read as a polarised abelian scheme. The statement of 3.7 says "Nothing here is Noetherian: `I` need not be finitely generated" (lines 685–686), and 3.8 applies 3.7 with only `R/I` Noetherian, so `R` is arbitrary there, in 3.9, and in `exists_lift_of_separatesTorsionOnFibres` and `exists_model_of_separatesTorsionOnFibres`, whose signatures carry `[IsNoetherianRing (R ⧸ I)]` and no hypothesis on `R`.

   How I know. PELModuli §M1.7 on main defines `M_H` as "the category fibred in groupoids over locally noetherian `S₀`-schemes", §M1.2 takes its PEL triples over a locally noetherian base, and §M2.4 represents `Isom_U(ξ, η)` "over a locally noetherian `S₀`-scheme `U`"; §M5.2 defines `A_(g,D,n)` as `M_(U(n))`. So the groupoid of polarised abelian schemes of type `D` over `Spec R` is, for a non-Noetherian `R`, not a value of the moduli problem that §§M2.8 and M5.2 prove algebraic and smooth, and SchemeAndStackFoundations §1.31 is applied to a 1-morphism `Spec R → A_(g,D,1)` whose meaning as an abelian scheme the route does not give. The cited sections exist; they do not state what is used at this generality. Instance: `R = ℤ_p[x₁, x₂, …]` completed `p`-adically, with `I = pR`, is a henselian pair with `R` and `R/I` not Noetherian (3.7), and the square-zero extension `R = 𝔽_p[t] ⊕ M` by a module `M` that is not finitely generated, with `I = M`, is a henselian pair with `R/I = 𝔽_p[t]` Noetherian and `R` not Noetherian (3.8).

   The theorem is true and the missing step is standard, so the repair is three sentences, not a hypothesis. In step (3), after the description of the stack: (i) `G`, `G^∨`, `λ` and `ker λ` are of finite presentation over `S`, so by SchemeAndStackFoundations §0.9 (*finite_presentation_limits*) `(G, λ)` is the base change of a polarised abelian scheme of the same dimension and type over a subring `S₁ ⊆ S` of finite type over `ℤ[1/d_g]`, which is Noetherian; this gives `Spec S → Spec S₁ → A_(g,D,1)`. In step (4), after the lift: (ii) the stack is of finite type over `ℤ[1/d_g]`, hence limit preserving (the limit-preservation step in the route of PELModuli §M2.8), so the 1-morphism `Spec R → A_(g,D,1)` factors through `Spec R₁` for a subring `R₁ ⊆ R` of finite type over `ℤ[1/d_g]`, over which it is a polarised abelian scheme `(H₁, μ₁)` in the sense of PELModuli §M1.7; put `(H, μ) = (H₁, μ₁) ⊗ R`. (iii) The 2-isomorphism over `Spec S` is an `S`-point of an Isom scheme that is finite over a Noetherian base (PELModuli §M2.4), so it is an isomorphism of polarised abelian schemes after enlarging `S₁`, hence over `S`. Add `SchemeAndStackFoundations §0.9` and `PELModuli §M1.7` to the `*Needs:*` line of 3.7 and to the sentence on 3.7 in the Layer 3 Dependencies. Tested on the instance: for `R` the `p`-adic completion of `ℤ_p[x₁, x₂, …]` and `G` an elliptic curve over `R/pR` with its principal polarisation, (i) gives a Weierstrass model over a finitely generated subring, (ii) a lift over a finitely generated subring of `R`, and `H` is its base change. Narrowing 3.7 to Noetherian `R` would not do: 3.8, 3.9 and the two Lean theorems are stated for arbitrary `R`.

**Summary.** Possibly out of scope: the general headlines 1.6 and 3.7–3.9 are in neither formal development and cite no refereed source. One finding (S01, P2): the route of 3.7, on which 3.8, 3.9 and two of the three theorems of `Suggested.lean` rest, applies the Siegel moduli problem of PELModuli over rings that are not Noetherian, where PELModuli does not define it. Two small corrections and one format note, none blocking. Every repair of round 1 is in place and none introduced an error. No statement of the README, of `Suggested.lean` or of the seven supplier units was found false.

Source independence: 9 passages compared with 2 sources (3.5(a)–(e) and three docstrings of `Suggested.lean` against OAI26lib lines 28–158, the only file of that source that could be read; the route of the added SchemeAndStackFoundations §4.28(a) against Stacks lines 1869–1889), none shared; largest share OAI26lib, all but 3 of the README's source locators; contents compared with OAI26lib: independent as far as it could be read (the source is Lean files with no table of contents; the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines of 1.2, 2.4 and 3.5, and 1.6, 3.7–3.9 are the roadmap's own); 37 of its 38 cited files could not be read.

Research link: 3.5(b) and 3.5(e) are the lifting and model inputs of the formal function-field Birch–Swinnerton-Dyer route of OpenAI's library (2026), read in its ModelProof.lean; 3.7 applies the henselian lifting of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it. Rests on the README's Summary and on those two texts.

Scope: POSSIBLY OUT OF SCOPE — field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (a GitHub repository, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Sections 1.6, 3.7, 3.8 and 3.9, which the Summary gives as headlines, are by the README's own statement not in that library, and the README cites no refereed source for them; they are derived from supplier sections whose sources' venues I did not verify. No cited author matches the pull request's author.

## Earlier findings, checked at this head

Round 1 had no finding (no R item) in either pass. Its small corrections and notes, one by one:

| round 1 item | state at this head | witness |
|---|---|---|
| pass a C01 (docstring of the (H1) theorem) | repaired | `Suggested.lean`, the docstring before the theorem at line 108: "The formal library OAI26lib proves the corresponding statement for its own groups and line classes, in universe `0`, given four named classes; for the Tau Ceti objects stated here it follows from README 3.8." Agrees with OAI26lib lines 42–44, 85 and 87 (rings in `Type`; the classes `RigidTheory`, `AVLower`, `Hilbert`, `DualTheory`). |
| pass a C02 = pass b C04 (2.3 and AlgebraicModuliForArithmeticGeometry §8.4) | repaired | the `*Needs:*` line of 2.3 (line 444) and the Layer 2 Dependencies (line 578) both list `AlgebraicModuliForArithmeticGeometry §8.4`; the section is on main and gives the tangent space as `Hom(I_C, O_C)`. |
| pass a C03 (consumer entry omits 2.3(a)) | repaired | Downstream consumers, lines 836–841: "the additive cocycles, vector extensions with coordinates and universality of 1.2(a)–(c) with the Comparison of 1.2, the existence 1.2(e), the henselian surjections of 2.3(a), 3.5(d)". |
| pass a C04 = pass b C02 (Status of 1.1) | repaired | lines 204–207: "(c), (d), the statements (ii) on weak completions and the statements (iii) and (iv) on dagger-finite rings, the last three for every `p ∈ ℕ`, are proved in the formal library with no class argument"; this is the filed status of section 1. |
| pass a N01 = pass b C06 (shared ids of the added units) | no edit asked; still holds | N01 below. |
| pass a N02 = pass b C03 (`*Needs:*` lines name the added sections by layer and title) | not repaired; disputed, and the reason holds | the lines are unchanged (209–213, 327–332, 360–361, 441–445, 560–565, 671–676). The repair's reason is that an id of a unit not yet in its supplier cannot be resolved on a `*Needs:*` line, and that four of the ids are also taken by other open changes. The routes, the Dependencies paragraphs and the supplier contracts carry the ids, so no edge is lost. I do not raise it again. |
| pass a N03 (bare section signs) | repaired | 1.2, Comparison, lines 293–299: "the bijection of AbelianSchemesAndArithmeticModuli §A4.2", "By AbelianSchemesAndArithmeticModuli §A4.2 (naturality, base change)"; 1.6, line 346; 3.7 step (1), line 695. |
| pass a N04 ("merge order") | repaired | line 862: "It leaves to the named roadmaps:"; line 937: "The first part of this pair." The words "merge order" no longer occur. |
| pass a N05 (remarks in 3.5 pointing to 3.8 and 3.9) | not changed; disputed | the two sentences are remarks, no `*Needs:*` line carries them, and the section check reports no cycle. A matter of form; not raised again. |
| pass b C01 ((BC) in the list of headlines not statable) | repaired | `Suggested.lean` line 44: "README 1.6 and the class (UV) of 1.2". |
| pass b C05 (degree in the Check of 3.8) | repaired | lines 759–761: "the polarisation `φ_L = [1 + pn]` has degree `d = χ(L) = 1 + pn` (its kernel `E[1 + pn]` has rank `(1 + pn)²`)". Recomputed at `p = 3`, `n = 1`: `d = 4`, rank `16`, `gcd(4, 3) = 1`. |
| pass b N01 (`H¹(L³)`) | repaired | line 549: `H¹(E, L)³ = 0`. |
| pass b N02 (line 15) | repaired | the paragraph of lines 13–16 is rewrapped. |
| pass b, question on PELModuli §M5.2 at `g = 0` | answered in the text | 3.7 step (3), line 705: "for `g = 0` it is the base `A_(0,∅,1) = Spec ℤ` of PELModuli §M5.2"; §M5.2 defines `A_(0,∅,n)` over `ℤ[1/n]` "with `n = 1` giving the base". |

No repair introduced an error: each changed sentence was recomputed (rows of the adversarial pass marked "r1").

## C01 — In the Check of 1.2 on the linearity clause, the constant `a` of `ψ(t) = tᵖ − at` is not said to be the Frobenius eigenvalue

The Check (lines 312–316) says that AbelianSchemesAndArithmeticModuli §A4.2 gives `h : E(C) → 𝔾_a` restricting to `ψ(t) = tᵖ − at` on the kernel, without saying what `a` is. For an arbitrary `a ∈ 𝔽_p` there is no such `h`: the pushout of the class `c` of `E(C)` along `ψ` is `Fr(c) − a·c`, which is zero only when `a` is the scalar by which Frobenius acts on the line `H¹(C, O_C)`. That is how the last Check of §A4.2 introduces `a`. Add "where Frobenius acts on `H¹(C, O_C)` by `a`".

## C02 — The Example of Layer 2 says the Weierstrass embedding is full "when `p ≠ 3`", though it is full for every `p`

The Example (lines 569–570) gets fullness from 2.4(d2) with `L = O(3·0)`, whose hypothesis `K(L)[p] = E[3][p] = 0` needs `p ≠ 3`. A reader takes `p = 3` to be an exception. It is not: the Euler sequence gives `H¹(E, L)³ → H¹(E, i^*T_ℙ) → H²(E, O) = 0` with `H¹(E, L) = 0` (degree `3 > 0`), so `H¹(E, i^*T_ℙ) = 0` and the map of the definition of fullness is onto in every characteristic. The sentence is true as written; say "by (d2) when `p ≠ 3`, and for every `p` because `H¹(E, i^*T_ℙ) = 0`", or use a surface, where (d2) has content.

## N01 — Six ids of the added units are also taken by another open change; the second to merge renumbers its addition and its citations

AbelianSchemesAndArithmeticModuli §A1.10 (also added, with another subject, by the open pull request that adds AbelianDualityAndLifting, which merges first); AdicSpacesPartIV §F1.19 (CrystalsAndSyntomicWindowsPartIII); SchemeAndStackFoundations §§1.35, 4.27, 4.28 and 5.14 (other open pull requests and board packages). The ids are the next free ones on main today (last units 1.34, 4.26, 5.13, A1.9, F1.18, RD.3.55).

## Adversarial pass

The seven declarations of `Suggested.lean` first, then the README targets, then the seven units. "r1" marks a sentence changed by the last repair.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `translationDifference` (def; context: `S`, `G : Over S`, `[GrpObj G]`, `L`, `X`, `x z`) | `z = 1`; elliptic curve, `L = O(0)` | `z = 1`: `(x·1)^*L / x^*L = 1`. Elliptic: `δ_x(z) − δ_0(z) = P(x, φ_L z)`, nonzero for `z ≠ 0`, `x` universal | the README's `δ_x(z)`, written multiplicatively | none |
| `SeparatesTorsion` (def; `p : ℕ` explicit) | `p = 0`; `p = 1`; `G` trivial; `E`, `L = O(m·0)` | `p = 0`: `z^0 = 1` always, so the condition is `K(L) = 0`. `p = 1`: `z = 1` forced, always true. `E`: true iff `E[m][p] = 0`; `m = 3`, `p = 2`: `E[gcd(3,2)] = 0`, true; `m = p`: false | equals `K(L)[p] = 0` for abelian varieties (both directions recomputed with `x` universal, `y = 0`) | none |
| `SeparatesTorsionOnFibres` (def; `K : Type u`, `a : Spec K ⟶ S`) | `S` empty; `S = Spec 𝔽₂[t]`, `p = 6` | empty: vacuous. `p = 6`: on a fibre, `K[6] = 0` iff `K[2] = 0` and `K[3] = 0` | README 3.5(a); residue fields of `S` lie in `Type u`, so no fibre is lost | none |
| `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` (theorem; `[IsNoetherianRing R]`, `[IsDomain S]`, `[IsPrincipalIdealRing S]`, `hπ`, `[HenselianRing R (ker π)]`, `hp`, `hpS`, `[IsProjective]`) | `S` a field; `G` of dimension `0`; `p` composite | field: the fibre is `G`. Dimension `0`: `H = Spec R`. `p = 6`, `S = 𝔽₂[t]`: hypotheses consistent | README 3.5(b) for the Tau Ceti objects; follows from 3.8 (`IsProjective` gives a relatively ample class, a principal ideal domain is Noetherian) | none (docstring r1, checked) |
| `exists_lift_of_separatesTorsionOnFibres` (theorem; `I`, `[HenselianRing R I]`, `[IsNoetherianRing (R ⧸ I)]`, `hp`, `hpI`, `hG`) | `I = ⊤`; `p = 1`; `R` not Noetherian | `I = ⊤`: `⊤ ≤ jacobson` forces `R = 0`, statement empty. `p = 1`: `R/I = 0`, same. `R` not Noetherian: admitted by the signature | true; its route passes through 3.7, see S01 | S01 |
| `abelianSchemeOver` (instance; type mentions `S`, `B` only) | — | body `⟨B.toOver.hom⟩`; no instance of this type exists in the pinned Tau Ceti AbelianScheme files | needed for the `R`-module structure on `H¹` (`cohomologyBaseModule`) | none |
| `exists_model_of_separatesTorsionOnFibres` (theorem; `hp`, `[HenselianRing R (span {p})]`, `[IsNoetherianRing (R ⧸ span {p})]`, `hfree` over `M : Type u`, `hA`, `hD`, `hP`) | `R = ℤ_p`; `k = 𝔽_p × 𝔽_p`; `R = 0` | `ℤ_p`, `A = D = E`: `B` an abelian surface, `H¹ ≅ ℤ_p²`. `k = 𝔽_p × 𝔽_p`: `𝔽_p × 0` projective not free, `hfree` fails, as it should (rank may jump). `R = 0`: empty base, free | README 3.9 word for word; freeness over `R` recomputed (lifted basis, Nakayama, `Q = pQ`) | S01 (through 3.8) |
| 1.1(a)(i) | `C = A`; `p = 0`; `p = 1`; zero ring | `C = A`: every sequence has linear growth (`s = {1}`), so weak completeness is completeness with separatedness. `p = 0`: `x₀` is the sum. `p = 1`: `⋂ A = A`, only `0` | true | none |
| 1.1(a)(iv) | `T = ℤ_p`, `s = {0, …, p−1}`; `p = 0` | digits: every `t` is the sum of a sequence in `s`; `ℤ[X_b]† → ℤ_p` onto. `p = 0`: `T = s` finite, `ℤ[X_b] → T` onto | true | none |
| 1.1(a)(v) | `p = 0`; `R′ = ℤ[t]`, `p` prime | `p = 0`: `R′† = R′`, identity flat. `ℤ[t] → ℤ_p⟨t⟩† → ℤ_p⟨t⟩`: completion flat over `ℤ[t]`, faithfully flat over the middle ring, so the first map is flat | true | none |
| 1.1 Checks | `ℤ` at `p = 2`; `ℤ_(p)` | `Σ_(n odd) 2ⁿ = 2/(1 − 4) = −2/3 ∉ ℤ`; `Σ p^(k²)` has non-periodic digits, irrational | true | none |
| 1.1(b), (d) | `ℤ_p → 𝔽_p` with `p²`; `ℤ[√−5]` | `p ∉ p²ℤ_p` maps to `0`: not a reduction at `p²`. `(2, 1 + √−5)`: projective, not principal | true | none |
| 1.2(a) | `φ = ψ = id`; Conventions Check on `Spec ℤ` | `c(x, id) = 2c(x, id)`, so `0`; `c_t(x, ℤ → ℚ) = 1 − 0 = 1`, `φ_*(x, 0) = (x, 1) = (x, t_ℚ)` | sign as stated | none |
| 1.2(c), Check on linearity | elliptic `C/𝔽_p` | pushout along `ψ = tᵖ − at`: `Fr(c) − a·c`, zero iff `a` is the Frobenius scalar; then `ψ(rv) − rψ(v) = (rᵖ − r)vᵖ ≠ 0` for `r ∉ 𝔽_p` | true for that `a` only | C01 |
| 1.2(d) (BC), route | `K = [R →(t) R]` over `k[t]`, `i = 0`; `i < 0` | cokernel of `Hⁱ(K) ⊗ M → Hⁱ(K ⊗ M)` is `Tor₁(W, M)` (recomputed from the two short exact sequences); `W = R/(t)`, `Tor₁(W, κ(0)) = k = H⁰(K ⊗ κ(0))`. `i < 0`: `n = 0` | route and Check agree | none |
| 1.2(e), (UV) | `R` a field; `R = ℤ_p` | `ω_(A^∨)` free of rank `n` in both; `u` an isomorphism | follows from the Comparison | none |
| 1.2 Comparison | `A = Spec K`; non-injective and non-surjective `λ ↦ [λ_*E]` | `n = 0`: `0 → 0` bijective. Not injective: the zero cocycle has two splittings. Not surjective: a cocycle with no splitting | "universal iff `u` an isomorphism" holds in both directions | none |
| 1.6 | `K = 0`; `K = k × k` with dimensions `1`, `2`; `K = ℤ_p` | `K = 0`: `H¹ = 0` free, vacuous. `k × k`: `H¹ = k × k²` not free, no `n`. `ℤ_p`: free | iff as stated | none |
| 2.3(a) | `ℤ_(5) → 𝔽_5`; `ℤ → 𝔽_5` | `T² + 1` étale over `ℤ_(5)` (discriminant `−4`), root `2` mod `5`, none in `ℚ`; `5 ∉ Jac(ℤ) = 0` | Check true | none |
| 2.3(b), (c) | `k[x]/(x³) → k[x]/(x²)`; `X = Y ⊗ S`; a general kernel killed by the maximal ideal | `ε = x²`, `x·x² = 0`. `X′ = Y`. Filtering the kernel by lines gives small extensions with `r ∘ q ∘ b = a ∘ p`, so unobstructedness gives the lifting condition of the added §4.28(a) | (Hilb) is a case of §4.28(b) | none |
| 2.4(a) | `g = 1`; `V` of dimension 2 | `H² = 0`, `o = 0` trivially. `e₁ ∧ e₂ ↦ e₁ ⊗ e₂ − e₂ ⊗ e₁ ≠ 0` in every characteristic; supports of basis elements are disjoint, so `∧^d V → V ⊗ ∧^(d−1)V` is injective | primitive classes of degree `≥ 2` vanish | none |
| 2.4(b) | `Y = ℙ²_(ℤ_p)`, `G = E` | non-smooth locus closed, misses `V(p)`, empty by (J) | route holds | C02 on the Example |
| 2.4(c), (c1), (c2) | `E = A = D`; `L = H = O(0)`, `p = 2`, `3` | `δ_x(z) − δ_0(z) = P(a, z₂) + P(z₁, d)` (expanded, the term `P(z₁, z₂)` cancels). `L + pH = O((p + 1)·0)`: `E[gcd(p, p + 1)] = 0`; `L + H` at `p = 2`: `E[2] ≠ 0` | true; negative control as stated | none |
| 2.4(d1), (d2) | plane cubic, `p ≠ 3`; `p = 3`; `char k = 0` | `p ≠ 3`: `β` a bijection of lines. `p = 3`: hypothesis fails, conclusion still holds (`H¹(i^*T_ℙ) = 0`). `char 0`: only `p = 0` has `p = 0` in `k`, then `K(L) = 0` | true | C02 |
| 3.5(b), (c) | `p = 6`, `S = 𝔽₂[t]`; exactness after `⊗ k` | `K[6] = 0` iff `K[2] = K[3] = 0`; `O(3·0)` fails, `O(0)` passes. A complex of finite projectives exact in positive degrees splits there (descending induction from the top degree) | true; agrees with OAI26lib lines 51–106 | none |
| 3.5(d) | `ℤ_(5)`; `p = 0`; `p = 1` | `ℤ_(5)`: reduction at `5`, not henselian, not weakly complete. `p = 0`: kernel in the nilradical, henselian. `p = 1`: `R = 0` | true; OAI26lib lines 129–136 | none |
| 3.5(e), (Mod) | `R = ℤ_p`; `R = ℤ_p⟨t⟩†`, `k = 𝔽_p[t]` | `R` a domain: `x = pᵃx′`, `y = pᵇy′`, `x′y′ = 0` contradicts `k` a domain. `r ∘ i = pr₁ ∘ c⁻¹ ∘ c ∘ inl = id` | true; OAI26lib lines 141–158 | none |
| 3.7 | `g = 0`; `y² = x³ + x` over `𝔽_5`; non-Noetherian `R` | `g = 0`: `Spec ℤ`, `H = Spec R` (r1). Discriminants `−64` and `−16·679 = −10864`, units at `5`; `j = 1728` and `6912/679`. Non-Noetherian `R`: the moduli problem is not defined there | statement true; route incomplete | S01 |
| 3.8 | `E/𝔽_3`, `P = H₀ = O(0)`, `n = 1`; `P = O(p·0)`; `p = 1` | `d = 4`, kernel rank `16`, prime to `3` (r1). `K(P)[p] = E[p] ≠ 0`. Step (3): `K[ℓ] = 0` gives `K = K[m]`, étale, order `N` killed by `m`, so `ℓ ∤ N` | true; route through 3.7 | S01 |
| 3.9 | `ℤ_p`; `ℤ_p[[x, y]]`; `p = 0` | `H¹(B, O_B) ≅ ℤ_p²`; `k = 𝔽_p[[x, y]]` local, projectives free. `p = 0`: `B = A × D` satisfies the conclusion | true; route through 3.8 | S01 |
| unit A1.10 (AbelianSchemesAndArithmeticModuli) | `I = 0`; `Spec k → Spec k[ε]`; `m(u, v) = u + v + c` | (I) fails without flatness. Shifted law: unit `−c`, both associativity composites `u + v + w + 2c`. (1): the difference of two lifts is a map `π^*ω → π^*M`, zero along `e`. (2)(a): `ε ∘ pr₁ = ε ∘ pr₂` from (1) over `T = X` on the diagonal | true | none |
| unit 4.27 (SchemeAndStackFoundations) | origin of `𝔸¹` over `k[ε]`; `U = Y_A` | lifts `(x − aε)`, a torsor under `k`; `N = 0`, one lift | true | none |
| unit 4.28 | point of `ℙ¹_k`; `X₀ = Y₀` | `H¹(N) = 0`, `ℙ¹` smooth at it; lift `Y`. Stacks Lemma 37.12.1 (4) is the criterion with residue field fixed (Stacks line 1888) | true | none |
| unit 5.14 | `ℙ¹`, point `[1 : x]`; `ι` a singleton | `(1 + εs₀, x + εs₁) ↦ x + ε(s₁ − xs₀)`, kernel `(1, x)`; `ℙ = Spec ℤ`, `O_X ≅ L` | true | none |
| unit F1.19 (AdicSpacesPartIV) | `p = 0`, `1`; (c) at `p = 0` | `A† = A`; zero ring. (c): `0` a nonzerodivisor forces `R = 0`, then `k = 0` is no domain: vacuous | true | none |
| unit RD.3.56 (PadicDifferentialEquationsAndRigidCohomology) | `n = 1` | `f = p[(b₀ + b₁) + (1 + pb₁)U + pU²]`, `u₀ = −c`, `u₁ = dc − c²` of degree `2 ≤ 3`; general `n`: `d = Σ i·bᵢ`, `g` divisible as claimed | true; matches the hypothesis of `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` (`1 ≤ n`, coefficients in `I`, root `a` with `a − 1 ∈ I`) | none |
| unit 1.35 | `μ_p` in characteristic `p` | `sᵖ − 1 = (s − 1)ᵖ`, not smooth | true | none |

## Supplier citations

Every section of the README is new, so every citation of a `*Needs:*` line is listed; main is `0497947`, AbelianDualityAndLifting is read at its open head `323d26a`, DivisorClassesOnSurfacesOverFiniteFields at `a9f7fc6`, its Part II at `b7db0ce`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | points over ring-valued points |
| 1.1 | AdicSpacesPartIV §F1.5 | yes | yes | `S†` over a complete discrete valuation ring |
| 1.1 | AdicSpacesPartIV Layer F1 (the added section, §F1.19) | unit of this package | yes | (a), (b), (c) as used in (ii), (iii) and the Comparison |
| 1.1 | AbelianDualityAndLifting §1.1 | yes | yes | commutative groups, Cartesian arrows |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 1.2 | JacobianChallenge §C.2 | yes | yes | bounded complex over an affine base; Grauert on a reduced base |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | yes | yes | torsors, torsor classes, vanishing on affines, *quasiCoherent_topology_comparison* |
| 1.2 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit of this package | yes | |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes | yes | §A4.2: unique `u` and homomorphism of extensions, `Lie(A^∨) ≅ R¹π_*O_A`; §A4.4(1): local freeness and base change |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes | yes | §1.2 (b) is the lower bound |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4 | yes | yes | |
| 1.6 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit of this package | yes | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | its definition of a projective morphism |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | yes | yes | §4.2 has small extensions in `C_Λ` |
| 2.3 | SchemeAndStackFoundations Layer 4 (the added §§4.27 and 4.28) | units of this package | yes | |
| 2.3 | AlgebraicModuliForArithmeticGeometry §8.4 | yes | yes | r1 |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | yes | yes | `φ_(L⊗M) = φ_L + φ_M`; `K(L) = ker φ_L` |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 (the added §A1.10) | unit of this package | yes | |
| 2.4 | SchemeAndStackFoundations Layer 4 (§§4.27, 4.28), Layer 5 (§5.14) | units of this package | yes | |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes | yes | (existence), (pair), (swap), (polar); the polarisation equation is the one (c2) expands |
| 3.5 | JacobianChallenge §C.2 | yes | yes | |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes | yes | *henselian_pair_permanence*, *ample_serre_vanishing* (proper over a Noetherian ring) |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | *amplePowersAndFixedTwists*, proper over a Noetherian base |
| 3.5 | AdicSpacesPartIV Layer F1 (§F1.19); PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (§RD.3.56) | units of this package | yes | |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | yes | yes | §1.31: arbitrary henselian pair, smooth stack with quasi-affine diagonal |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | yes | yes | degree `d(s)` with kernel of rank `d(s)²`; `M³` relatively very ample |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8 and M5.2 | yes | **no, at this generality** | the moduli problem is defined over locally noetherian test schemes (§M1.7): S01 |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 | yes | yes | *Polarization.ofAmple* |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4 | yes | yes | |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | |
| A1.10 (unit) | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | yes; the last two are units of this package | yes | *invariant_differentials*; torsors of lifts |
| A1.10 (unit) | JacobianChallenge §C.2; EllipticSurfacesAndUniruledness §0.4 | yes | yes | semicontinuity; coherent Künneth. EllipticSurfacesAndUniruledness is on main and does not cite AbelianSchemesAndArithmeticModuli, so no cycle |
| RD.3.56 (unit) | AdicSpacesPartIV §F1.19; SchemeAndStackFoundations §0.14 | unit of this package; yes | yes | the root characterisation of §0.14 |

The units 1.35, 4.27, 4.28, 5.14 and F1.19 cite sections of their own roadmap only (§§0.3, 0.14, 1.15, 1.31, 2.6, 4.1, 4.2, 4.6, 4.14, 5.4; §F1.5), all found.

## Mechanical checks

Dependency check:

```text
depcheck: 168 roadmaps, 1155 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 323d26a); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Questions for the author

- none

## Verified sound

- Declarations read: 7 of 7 in `Suggested.lean`, each against its recorded elaborated type; no section binder is lost (the file has no `variable` line), and `IsNoetherianRing R`, `0 < p`, the `HenselianRing` instances and `hfree` stand where the README puts them. No `set_option`, no `lemma`, no sorry'd data; three `sorry` theorems.
- Headlines: the four of the Summary. 3.8 and 3.9 are stated; (H1) of 3.5(b) is stated; 1.6 with (UV), 3.5(c), 3.5(e) with (Mod) and 3.7 are named in the module docstring with the missing carrier, and the pins indeed have no dual abelian scheme, no polarisation of an abelian scheme and no vector extension of one. No stand-in, no padding: the three definitions and the instance are needed to state the theorems.
- Targets read: 1.1 (a)–(d) with (i)–(v), 1.2 (a)–(e) with the Comparison, 1.6, 2.3 (a)–(c), 2.4 (a)–(d2), 3.5 (a)–(e), 3.7, 3.8, 3.9, and the seven units; 36 rows of the adversarial pass above.
- Checks tested: the 39 Check bullets and the 6 Example bullets of the README, each recomputed; all true; C01 and C02 concern their wording.
- Locators verified: Stacks Lemma 37.12.1 (02HX) part (4) in the text; OAI26lib ModelProof.lean for `FiberSep`, `of_embedding`, `of_separates`, `lifts_product`, `hensel`, `model_pair` and the instance of `ModelExists`, with their class arguments and the two exported declarations.
- Library declarations opened at the pins: 22 (`HenselianRing`, `AdicCompletion.flat_of_isNoetherian`, `Module.free_of_finite_type_torsion_free`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `Module.Flat.projective_of_finitePresentation`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`; `TauCeti.AlgebraicGeometry.AbelianScheme`, `IsProjective`, `LineBundleClass.IsRelativelyAmple`, `cohomologyBaseModule`, `TauCeti.Dagger.weakCompletion`, `TauCeti.Dagger.IsWeaklyCompleteFG`, `AdicCompletion.faithfullyFlat_of_le_jacobson`, the four henselian lemmas with `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, `regularVectorSection`, `mumfordPicardMap`, `baseChangeFunctor_map_injective_of_isIso_app`); each exists with the hypotheses the text gives it.
- Sibling citations checked: 36 rows above, over 11 roadmaps; one does not cover the use (S01).
- Ownership: no roadmap on main or among the 170 open heads states linear growth over a subring, the cocycle form, separation of `p`-torsion, or lifting of abelian schemes along henselian pairs; no `Suggested.lean` there declares a name of this file. The board's packages were checked by name only.
- Policy: `git diff --stat` shows only the package folder (README, `Suggested.lean`, `additions.json`, `additions/`, `metadata.toml`, `sources.toml`, reports); no gap token and no "must provide" in the README or the units; every `gaps` entry of the design has its record in `additions.json`.
- Filed text: 5 sections compared, with Additions 1–7; departures: none (the tangent-space clause of Addition 3 is carried as the citation of AlgebraicModuliForArithmeticGeometry §8.4; the unit clause of section 1 as the citation of AdicSpacesPartIV §F1.19(a); 1.6 and 3.7–3.9 are additions beyond the filed text, board issue 45397).

## Not verifiable

- The 37 files of OAI26lib other than InfinitesimalLifting/ModelProof.lean: not in the sources cache. The declaration names and statuses the References give for 1.1, 1.2, 2.3 and 2.4 are unchecked; they agree with the filed text.
- Stacks Lemma 35.23.29 (02VL) and Remark 99.7.9 (0CZU): the Descent and Quot chapters are not in the cached text.
- Elaboration: no Lean was run in this pass. The unit's declaration `AbelianScheme.eq_of_restrict_jacobson` was read, not elaborated.
- FunctionFieldLeadingTermsPartIII is a board package whose README is not in this checkout; its consumer entry was not checked.
- The books inside the supplier sections (Lan, Faltings–Chai, Bouthier–Česnavičius): this roadmap cites the sections, not the books.

## Source issues

- none

## For the human reviewers

- Scope: 1.6, 3.7, 3.8 and 3.9 are not in OAI26lib (README, last lines of its entry under References) and have no refereed source in the README; their routes rest on AbelianSchemesAndArithmeticModuli §A4.2, PELModuli §M5.2 and SchemeAndStackFoundations §1.31.
- Licence: OAI26lib is Apache-2.0 with an unfilled copyright line (filed text, board issue 45397, licence field); `sources.toml` records it as `author-page`.
- Reuse: `SeparatesTorsionOnFibres` and the (H1) theorem of `Suggested.lean` have the statement shape of `FiberSep` and `of_separates` in github.com/openai/math, lean/OAI, InfinitesimalLifting/ModelProof.lean; names, binders and carriers differ.
- Not tested: OAI26lib has the largest share of the locators and only one of its 38 cited files could be read; wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c2fcf4ef9497ee0844f5c5891ac39d385d1ea34", "job": "RT-AbelianDualityAndLiftingPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x71"} -->
