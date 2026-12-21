<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41041#issuecomment-7909567286 -->
Review (claude) of 360e71d

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources, none shared (longest run of common words: three); largest share OAI26lib, 16 of the plan's 18 target locators; its module list and the section sequence of OAI26TCD compared with the layers: independent, the order of the sections being forced by their needs lines (1.1 → 1.2 → 1.3; 0.1, 2.1 → 2.2 → 2.3 → 2.4; 4.1 → 4.2; 4.3 → 4.4 → 4.5; Layer 5 last).

**Research link:** Layers 1, 2 and 5 are the Kummer–Brauer reduction and the norm descent that OpenAI (2026), OAI26TCD Lemma 3.1, uses towards the Tate conjecture for divisors over finite fields, in the form of OAI26lib SurfaceStrongProof.lean; Kleiman (2005), Theorem 6.3 and Proposition 6.12, is the Picard-scheme background of Layer 0. Rests on the sources read and on the README's Scope section.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection's non-refereed status and research fit for its Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry. The inspected native scheme, cohomology, Picard and Tate-module carriers give its library starting point; the OpenAI sources are author-hosted formal mathematics, not refereed journal publications.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: I found no false statement, no missing hypothesis and no unsound dependency in the six layers, the conventions, the plan or the planned supplier section. Of the two findings of round 2, the elliptic-curve test is repaired; the other asked for addition files that a design cannot carry, and the repair's reasons for not writing them hold, the statement being written out in full and recorded in the plan for GroupSchemesOverABase Layer 4. There are four small corrections and two format notes, none blocking. Nothing was elaborated: a design has no Lean file.

Source independence: 11 passages compared with 3 sources, none shared (longest run of common words: three); largest share OAI26lib, 16 of the plan's 18 target locators; its module list and the section sequence of OAI26TCD compared with the layers: independent, the order of the sections being forced by their needs lines (1.1 → 1.2 → 1.3; 0.1, 2.1 → 2.2 → 2.3 → 2.4; 4.1 → 4.2; 4.3 → 4.4 → 4.5; Layer 5 last).

Research link: Layers 1, 2 and 5 are the Kummer–Brauer reduction and the norm descent that OpenAI (2026), OAI26TCD Lemma 3.1, uses towards the Tate conjecture for divisors over finite fields, in the form of OAI26lib SurfaceStrongProof.lean; Kleiman (2005), Theorem 6.3 and Proposition 6.12, is the Picard-scheme background of Layer 0. Rests on the sources read and on the README's Scope section.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection's non-refereed status and research fit for its Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry. The inspected native scheme, cohomology, Picard and Tate-module carriers give its library starting point; the OpenAI sources are author-hosted formal mathematics, not refereed journal publications.

## The findings of round 2

| finding | status | what the text now says, and how it was checked |
|---|---|---|
| F01 (P2), the multiplication theorem is an unwritten supplier addition | not repaired as asked; the repair's dispute holds, and it is not raised again | The README states the section in full under "From TauCetiRoadmap.GroupSchemesOverABase" ("§4.10 Multiplication by an invertible integer on a connected commutative group: the section this roadmap adds at the end of Layer 4"), and the plan's one supplier record now holds the complete unit, with supplier, layer and id. The README has no gap token and no contract wording. A design may change only its README, its plan and its manifest, so the addition files are the package stage's to write; the unit is reviewed below as part of this work. On main, Layer 4 of GroupSchemesOverABase ends with §4.9 and the README never writes "4.10", so the id is free. See C01 for what the package stage owes. |
| F02 (P2), the plan's elliptic-curve test lacks "non-torsion" | repaired | The plan's test of 0.1 now reads "has infinite order when P - Q is not torsion, yet is l^n-divisible for all n". Orders for P = Q, P − Q of order 2, P − Q non-torsion: 1, 2, ∞; the claim now covers only the third. No other unqualified order claim is in the README or the plan. |

The repair changed two passages: the route and Checks of the planned §4.10 (README contract bullet and plan record) and the one plan test. Both are in the adversarial table. The repaired pattern (an example true only under an unstated condition) was looked for in every Check and plan test; the two places that came close are sound: the plan's test of 1.3 writes "an Enriques surface with l = 2" without the characteristic, but ℓ invertible already forces characteristic ≠ 2; the Check of 2.3 on `P¹ × P¹` gives degree −1 for `a − b` on a fibre, which holds for the fibre of class `a` (it is +1 on the other ruling) and the conclusion drawn is the same either way.

## C01 — The needs line of 0.1 cites a whole layer and a description until the planned §4.10 exists

An implementer scheduling 0.1 from its needs line (lines 152–155) finds "GroupSchemesOverABase Layer 4 (the section on multiplication by an invertible integer that this roadmap adds at its end)", which is a layer where one section is used, with a remark inside the needs paragraph. This is forced today: the section check resolves needs lines against main, where Layer 4 ends at §4.9. It is the package stage's first task: write the unit of the plan's supplier record as the addition for GroupSchemesOverABase (end of Layer 4, id 4.10), record it, and change the needs line to "GroupSchemesOverABase §§4.6 and 4.10". The route of 0.1, Layer 0's Dependencies, the Scope section and the contract bullet already cite §4.10 by id.

## C02 — Kleiman's Theorem 6.3 does not state that Pic^τ is of finite type

In the route of 0.1 (lines 132–134) the parenthesis "KLE05, Theorem 6.3, pp. 52–53, for X projective" follows the clause "which is of finite type". Theorem 6.3 (KLE05 lines 2498–2515) is the equivalence of τ-equivalence, numerical equivalence and boundedness for projective X, which supports the first half of the sentence (the numerically trivial classes are the points of Pic^τ). The finite-type statement is Proposition 6.12, printed p. 57 (KLE05 line 2724), with Remark 6.14 on the same page for complete X. No result rests on the slip, since AlgebraicModuliForArithmeticGeometryPartII §2.5 supplies both halves. Add "and Proposition 6.12, p. 57" to the parenthesis, to the References entry and to the manifest's locator.

## C03 — The Chern class of 1.1 is the supplier's only on quasi-compact quasi-separated schemes

Section 1.1 (lines 188–189) defines `c₁` for every scheme as the Kummer boundary composed with `hilbert90`, and adds "it is EtaleCohomologyFoundations §0.9's Kummer Chern class". That supplier section provides the class "for `n>0` invertible on a qcqs scheme `X`", while this roadmap uses `c₁` on schemes that are not quasi-compact (the disjoint union of countably many projective lines in the Checks of 1.3). The definition given here is complete without the supplier, so nothing breaks; the sentence should read "on a quasi-compact quasi-separated scheme it agrees with EtaleCohomologyFoundations §0.9's Kummer Chern class".

## C04 — Two roadmaps are described in the present tense that have no text yet

The Scope section says that DivisorClassesOnSurfacesOverFiniteFields "identifies" its predicate with the Tate predicate (lines 899–901) and that the cochain-gerbe classes "are stated on the cochain model of RankGapsOnThickCrosses" (lines 903–905). Neither roadmap is on main or in an open pull request; on the board each is a package with an intake text only, and no README of either can be read. A reader who follows the pointer finds nothing. Neither is cited as a supplier and no statement depends on them. Say "planned", as the same section already does for Parts II to V ("is planned to identify", "are planned on the cochain model of").

## N01 — The alias of section ids is never used and resembles the clause labels

Conventions, lines 114–115: "§1(a) is §1.1" is used nowhere in the README, and it reads like the clause labels that are used (§1.1(a), §2.3(c)). Would the author drop the paragraph, or say that it serves the lettering of the continuations only?

## N02 — A locator in the References that the text never cites

References, line 1028: "Definitions 3.2–3.3, p. 19" of OAI26TCD (banded gerbes and pointings, which do exist there) are cited by no section and are absent from the manifest's locator. Remove them or cite them where the Scope section speaks of gerbes.

## Verified sound

Read in full: the README (summary, conventions, 18 sections in 6 layers, Scope, supplier contracts, references), the plan (18 targets, 46 tests, one supplier record) and the manifest (3 entries). All 15 sampled targets were reviewed, and 2.1, 1.3 and 5.3 as well. No maintainer notes were supplied. The roadmap is new: no folder of this name is on main, no open pull request changes it, and it is no second copy. Principles: no shortcut restricted to a route (every prime ℓ invertible, ℓ = 2 and p = 2, 3 included; Layer 1 for every scheme), no roadmap planned again, supply in one direction, no copied passage, no algorithm, no Lean file and so no `sorry`d data and no `set_option`. The exclusion statement is a hypothesis wherever it is used and is asserted nowhere.

### Adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (iii), root data | Spec ℚ, n = 3; Spec ℝ, n = 2; two complex points, n = 3 | μ₃(ℚ) has 1 section against 3 of ℤ/3: none; 1 ↦ −1 unique, H²(ℝ, μ₂) → Br(ℝ)[2] has kernel Pic/2 = 0, so ℤ/2 ≅ ℤ/2; ratio (1, 2) ≠ (1, 1), (2, 2) | pass | none |
| Conventions (v), transition maps | Spec ℝ, ℓ = 2, n = 0, 1, 2 | levels 0, ℤ/2, ℤ/2 (Pic/2ⁿ = 0, Br[2ⁿ] = ℤ/2); transition = ×2 on Br[4] → Br[2] = 0; limit 0 = T₂Br(ℝ) | pass | none |
| 0.1, uniform m | elliptic E; Enriques, ℓ = 2; `P⁰`; Pic⁰ non-reduced (μ₂ in char 2) | E(k)/ℓⁿ = 0, m = 1; Pic = ℤ¹⁰ ⊕ ℤ/2, ω = (0, 1) ∉ 2Pic, 2ω = 0, m = 2, image of ω in lim Pic/2ⁿ = ℤ₂¹⁰ ⊕ ℤ/2 nonzero; Pic = 0; G⁰(k) = G⁰_red(k) trivial, divisible | pass | none |
| plan test of 0.1 (repaired) | P = Q; P − Q of order 2; non-torsion | orders 1, 2, ∞; ℓⁿ-th roots exist in all three | pass after the edit | none |
| planned §4.10, surjectivity | 𝔾_m, n = 2, char ≠ 2; 𝔾_a, n = p; constant ℤ/2, n = 2; μ_p over 𝔽_p, p ∤ n; n = −1; trivial group | image: all; {0} (n not invertible, excluded); {0} (not connected, excluded); all, since G_red = 1 and [n] is bijective on μ_p; all; all | pass | none |
| planned §4.10, étale and divisible | 𝔾_m with n invertible; 𝔾_m with n = p; 𝔾_m over ℝ, n = 2 | d[n] = n ≠ 0, étale; d[p] = 0, a homeomorphism, not étale, and not claimed; ℝ[t^±1] integral over ℝ[t^±2] so [2] is surjective on the space, while ℝ^×/(ℝ^×)² = {±1} | pass; the new Check separates "surjective morphism" from "divisible points" | none |
| planned §4.10, closed image | G_red → G_red/Ker[n] → G_red over k̄ | source of finite type (4.1), groups over a field separated (4.5), so the monomorphism is quasi-compact and `isClosedImmersion_of_mono` applies; open ∩ closed ∩ nonempty in connected G_red = all | pass | none |
| 1.1(a), (c) | `P¹`, n = ℓ, m = ℓ; Spec ℚ_p, n = 2; n = 1 | map of Kummer sequences (ζ ↦ ζ^m, u ↦ u^m, id): c₁ ↦ c₁, H²(𝔾_m)[mn] → [n] is ×m; (incl, id, u ↦ u^m): c₁(L) ↦ c₁(L^m) = m·c₁(L), trace 1 ↦ ℓ in ℤ/ℓ²; Br(ℚ_p)[2] = ℤ/2, Br/2 = 0; all three terms 0 | pass | none |
| 1.2(a) | `P¹`; Spec ℝ, ℓ = 2 | 0 → ℤ_ℓ → ℤ_ℓ → 0 → 0; 0 → 0 → 0 → 0 → 0; transitions of Pic/ℓⁿ surjective, so the right map of the limit is onto | pass | none |
| 1.2(b), strictness | route followed for general X; `P¹`, m = 0, 1, 2 | W_n = {w : incl(w) = x_{n+m}} is a coset of im δ_n; δ_n = τ ∘ δ_{n+1}, so W_{n+1} → W_n is onto; ℓᵐ·w_{n+m} = incl(τᵐ w_{n+m}) = incl(w_n) = x_{n+m}; on `P¹` kernels ℤ_ℓ, ℓℤ_ℓ, ℓ²ℤ_ℓ | pass for every scheme | none |
| 1.2(c) | Spec ℂ(t), i = 1 | H¹(μ_ℓⁿ) = K^×/ℓⁿ = ⊕_a ℤ/ℓⁿ (ℂ^× divisible); the limit contains ⊕_a ℤ_ℓ: not finitely generated | pass, the hypothesis is needed | none |
| 1.3 | Enriques, ℓ = 2; ⊔_ℕ `P¹`; E × E′ | Br = ℤ/2 so T₂ = 0, ker κ = S = H² with torsion; lim Pic/ℓⁿ = ∏ℤ_ℓ, a finite ℤ_ℓ-combination has coordinates in a finitely generated subgroup of ℤ_ℓ; rank 6 − (2 + rank Hom) | pass | none |
| 2.1 | `P¹`; `P¹ ⊔ P¹`; pointless real conic | tr c₁(O(1)) = 1; class (1, −1) ≠ 0 of total degree 0; degrees 2ℤ | pass | none |
| 2.2 | `P¹ × P¹`; Enriques, ℓ = 2; X = ∅; abelian surface, ρ < 6 | ua + vb on the two fibres gives v, u: zero iff u = v = 0; c₁(ω) ≠ 0 integrally, all curve degrees 0, rational class 0; Num = 0 = N; N^⊥ of dimension 6 − ρ > 0 vanishes on curves, so the restriction to N(X) is needed | pass | none |
| 2.3(c) | `P²`; `P¹ × P¹`; constant h | 1; matrix [[0,1],[1,0]], (a−b)(a+b) = 0, (a−b)·a = −1; h_*[C] = 0 and h^*y = 0; N ∩ N^⊥ = 0 from 2.2 and codim N^⊥ ≤ dim N give the sum without duality | pass | none |
| 2.4 | `P²`; E × E′ with Hom = 0, f = [2]; f constant (λ = 0) | W = 0 = V_ℓ; dim W = 4 = rank T_ℓ, [2]^* = 4 on both sides; f^*y = 0 = 0·y | pass; dimension ≥ 3 remark: (a) ⟺ dim A₁ = ρ, since W ∩ N = 0 always and dim W = b₂ − dim A₁ | none |
| 3.1 | X = Spec K; DVR; closed point of `P¹_ℝ` with residue field ℂ; flat monomorphism at a non-generic point | identity; Br(R) → Br(K); class of Br(ℝ) ↦ 0 in Br(ℂ) while a real point returns it; a flat local map to a field is faithfully flat, so injective, and it kills m_x, hence m_x = 0 | pass | none |
| 3.2 | dense open; blow-up; Spec ℂ → Spec ℝ | η_Y factors through g; kernel ℤ/2 with no open over which it is an isomorphism | pass | none |
| 4.1 | 𝔸¹; Spec k ⊔ Spec k with two models; `P¹` over an algebraic closure of 𝔽₂, μ₃; H⁰(Spec k, μ_ℓᵐ) | T ↦ T^{pⁿ} against c ↦ c^{pⁿ}, composite Φⁿ; F₁ = id against swap, equal for even n; F₁^* = 2, ν₁^* = 1, product 2 = p; F_n^* = id, ν_n^* = ζ ↦ ζ^{pⁿ}, and pⁿ·(ν_n^*)⁻¹ = id | pass; ν_n^* = (id × Spec σⁿ)^* is the arithmetic Frobenius under transport of structure | none |
| 4.2 | n = 0; `P²`; empty family; variant "F_n^* x = x" | ν₀ = id fixes all; T_ℓ = 0; joint injectivity into the empty product forces T_ℓ = 0; eigenvalues of F_n^* on H²(ℚ_ℓ(1)) have absolute value pⁿ ≠ 1 | pass | none |
| 4.3 | (`P¹`, {0, ∞}); (`P¹`, {0}); (X, X); (X, ∅) | H⁰ = 0, H¹ = coker(ℤ/m → (ℤ/m)²) = ℤ/m, H² ≅ ℤ/m; H¹ = 0; 0; π = id; f(Z′) ⊆ Z gives f⁻¹(U) ⊆ U′, so the map of extensions by zero goes the stated way, and the identity (`P¹`, {0}) → (`P¹`, {0, ∞}) induces ℤ/m → 0 | pass | none |
| 4.4 | `P²`, Z = ∅; Z = X; t = 0; B depending on t; b = 0 | curve-zero subgroup 0, B = 1; group 0; ℤ/1 trivial; b = ℓᵗ always kills; b = 0 always kills; ord β_ζ(uv) = ord(u·β_ζ(v)) = ord β_ζ(v) for a unit u | pass | none |
| 4.5 | Y = `P²`, g = id, D a line | H²(`P²`, D; ℤ/ℓᵗ) = 0 (H¹(D) = 0, H²(`P²`) → H²(D) bijective), B = 1 | pass as an instance; nothing asserts Excl | none |
| 5.1 | p = 2, n = 1; p = 3, n = 2; n = 0; Z = ∅; Z with a point component | on H¹(Z, ℚ_ℓ(1)): |eigenvalue| = pⁿ·p^{−n/2} = √2, 3 against pⁿ = 2, 9; at n = 0, 1 = 1 and the step fails; relative = absolute; H¹ and H² of a point are 0; B!·κ(πz) = 0 in a torsion-free module gives ℓ^{a+b}x = 0 | pass | none |
| 5.2 | ∅; Spec k; union of curves | T_ℓ = 0 in each case, Excl unused | pass | none |
| 5.3 | two points; non-split quadric; converse without semisimplicity, F = [[1,1],[0,1]] | H² = 0; invariants ℚ_ℓ(a + b), Σ_g g·a = a + b = c₁(pr^*Nm O(1,0)), division by 2 valid for every ℓ; invariant line of the quotient is not the image of an invariant vector | pass | none |

### Sources

No locator was flagged as unverified by the author. Read at the locator, in the cached texts of the manifest's versions:

- 0.1: KLE05 Remark 5.25, printed p. 51 (lines 2417–2420): X normal, integral and projective over an algebraically closed field, (Pic⁰)_red an abelian variety; as the README says. Theorem 6.3, printed pp. 52–53 (lines 2498–2515): X projective; see C02 for what it does and does not state.
- 1.1, 1.2: OAI26lib Kummer.lean (`c1_zero_iff`, `toBr_zero_iff`, `toBr_c1`, `toBr_lower`) and LimExact.lean (`exact_toUTower`, `toUTower_lim_surjective`, `strict`, `finite_Z_of_level`), Strict.lean (`Strict.extension`): stated for a scheme with the integer invertible, finiteness assumed in the same degree. The declarations exist under these names.
- 2.2, 2.3, 2.4: CurveDetection.lean (`curve_Q`, `separate`), SurfaceDecomposition.lean (`obstruction`, `orthogonal`): algebraically closed base, smooth projective, integral of dimension two for the decomposition. The README's wider forms are proved by its own routes, checked above.
- 3.1, 3.2: Generic.lean, class `Generic` (lines 21–27): torsion prime to the characteristic, X smooth and irreducible over an algebraically closed field, η flat and a monomorphism: exactly what the Check of 3.1 reports. Birational.lean exists for 3.2.
- 4.1, 4.2: FrobeniusGerm.lean (`highFrob`, `highFrob_absPower`, `highFrob_isFrob`), Strong.lean (`motion`, `motion_comm`, `StrongTate`, `.detect`, `.of_injective`, lines 30–72): the strong property quantifies "eventually in n" over fixed vectors of the semilinear lift, as 4.2 does.
- 4.3, 4.4, 4.5: CurveZero.lean (`CurveZero`, `pair`, lines 26–36) and Exclusion.lean (`absBr`, `Bound`, `Exclusion`, lines 29–51): B before t, the root datum and v; 0 < b ≤ B; root data on Spec k; integral smooth projective surfaces, a morphism that is an isomorphism over a nonempty open, a smooth integral closed curve; all as in the README.
- 5.1, 5.2: SurfaceStrongProof.lean (`strong_of_bound`, `surface_piece`), SurfaceStrong.lean (`SurfaceStrong`).
- 5.3 and the Scope section: OAI26TCD Lemma 3.1 and display (3.1), printed p. 18 (lines 928–965): the norm argument, the Kummer sequence for a surface, the Hodge index step; Theorem 3.11, printed p. 21 (lines 1105–1130): transition-matrix data, not a proof of the exclusion statement. The README's description is accurate.

### Library declarations opened at the pins

`Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` (`Mathlib/RingTheory/Filtration.lean`: noetherian local ring, finite module); `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`); `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib/AlgebraicGeometry/Sites/Etale.lean`); `AlgebraicGeometry.Etale`, `AlgebraicGeometry.Surjective` (`Mathlib/AlgebraicGeometry/Morphisms/Etale.lean`, `.../UnderlyingMap.lean`), named by the planned unit; `TauCeti.TateModule`, `TauCeti.TateModule.map_injective_of_injective`, `TauCeti.TateModule.instIsTorsionFreePadicInt` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`); `AlgebraicGeometry.Scheme.GmEtale`, `.muEtale` (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`); `AlgebraicGeometry.Scheme.frobenius`, `.frobenius_naturality` (`TauCeti/AlgebraicGeometry/Frobenius/Basic.lean`); `CategoryTheory.Sheaf.H.pullback` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`); `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`); `TauCeti.AlgebraicGeometry.LineBundleClass` (`TauCeti/AlgebraicGeometry/LineBundle/Class.lean`). All exist with the meaning the README gives them. The Tate module of H²(X, 𝔾_m), the ℓ-adic limit of H²(X, μ_ℓⁿ) and the relative groups are not in the pinned libraries.

### The planned supplier section

GroupSchemesOverABase is on main and not completed; Layer 4 is "groups over a field and their ranks", so a statement on multiplication by n on a connected commutative group over a field belongs there. The unit follows the form of the layer's last unit, §4.9: a `###` heading, "prove that", an inline needs line, a Checks list; it declares its own G, as the layer's opening text gives G a meaning only in 4.1–4.9. It is stated for every field, every invertible n and every connected commutative group locally of finite type, not for Picard schemes. It cites no source and derives its statement from §§4.1, 4.5 and 4.6, the derivation being its route. It carries no record line and no gap. A search of main and of the open pull requests for divisibility or surjectivity of [n] on a general connected commutative group found only elliptic curves and abelian schemes.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract bullet and planned §4.10 | GroupSchemesOverABase §4.1 | yes, main | yes | the quotient of a group of finite type by a closed subgroup is a scheme of finite type, faithfully flat quotient map, a group for a normal subgroup |
| contract bullet and planned §4.10 | GroupSchemesOverABase §4.5 | yes, main | yes | `exists_reduced_subgroup` over a perfect field (smooth, same space); `isClosedImmersion_of_mono` for a quasi-compact monomorphism of groups locally of finite type; `isSeparated_of_field` |
| contract bullet and planned §4.10 | GroupSchemesOverABase §4.6 | yes, main | yes | G⁰ open, quasi-compact, geometrically irreducible, compatible with field extension; so a connected G is of finite type and stays connected over k̄ |
| 0.1 | GroupSchemesOverABase §4.10 | planned by this design; absent on main, id free | yes, as written in the plan | C01 |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 2.1, 2.4, 2.5 | yes, main | yes | finite pullback law; numerical triviality on integral closed curves and its normalisation form; Num = Pic/Pic^τ; Pic(X) → Pic_{X/k}(k) with cokernel in Br(X^aff), zero over an algebraically closed field; Pic^τ of finite type with points the numerically trivial classes, X proper |
| 0.1, 1.1 | SchemeAndStackFoundations §§2.11, 2.22, 2.1 | yes, main | yes | `hilbert90` for every scheme; `brauer_kummer_sequence` for n invertible on X; `pullback_δ` |
| 0.1, 1.1 | EtaleCohomologyFoundations §0.9 | yes, main | yes, on qcqs schemes | trace of c₁(O(1)) on the projective line is +1; C03 |

The other supplier citations are unchanged since round 2, whose table resolved each of them on main; I opened again those my own pass leaned on: AlgebraicModuliForArithmeticGeometryPartII §§1.2, 2.8, 2.12; SchemeAndStackFoundations §§2.16, 5.1, 0.29; PurityForFlatCohomology §§7.4, 7.9(b); EtaleCohomologyFoundations §§0.11, F.6 (the Gysin morphism for local complete intersection morphisms covers a curve mapping to a smooth projective scheme), F.10.2 (geometric Frobenius acts on μ_ℓⁿ by q⁻¹, as 4.1 uses); EtaleDualityAndPerverseSheaves §1.3; DeligneWeightsAndPurity §§0.12, 1.7; MotivesAndAlgebraicCycles §7.2; WeilConjectures §7.12. Each exists on main and states what is used.

### Order of supply

Every supplier is on main. The dependency check gave:

```text
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 230 edges, 0 problem(s)
```

and the section check:

```text
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. All 18 sections have a needs line, and each route's inputs are on it. No roadmap of the list that may not be cited as a supplier is cited.

### Duplication and ownership

By object, on main and at the heads of the open pull requests: no roadmap states the Tate module of H²(X, 𝔾_m) or of the Brauer group of a scheme, the ℓ-adic limit of the Kummer sequence, the vanishing of Chern classes of numerically trivial line bundles, curve-zero classes or the strong property. "Frobenius germ" occurs once elsewhere, in PadicDifferentialEquationsAndRigidCohomology §RD.1.69, for a different object (a Frobenius on a punctured disc); there is no shared declaration. What suppliers own is cited and not restated: the finite-level Kummer sequence (SchemeAndStackFoundations §2.22), H²(C, 𝔾_m) = 0 (§2.16), injectivity at the generic point (PurityForFlatCohomology §7.9), Pic^τ and Num (AlgebraicModuliForArithmeticGeometryPartII), the Tate predicate (MotivesAndAlgebraicCycles §7.2); WeilConjectures §7.12 has the finite-field case of 2.2(b), which the Check of 2.2 names. No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read MinimalModelProgramDictionary, AlgebraicModuliForArithmeticGeometryPartII, DonaldsonThomasTheoryDictionary, EtaleDualityAndPerverseSheaves, PurityForFlatCohomology, DynamicalDegreesOfRationalMaps; shared objects and owners: Pic^τ, Num(X) and numerical triviality, AlgebraicModuliForArithmeticGeometryPartII (cited by the others and by this roadmap); the divisor cycle class, EtaleDualityAndPerverseSheaves; injectivity of H²(X, 𝔾_m) at the generic point, PurityForFlatCohomology; nothing owned twice.

### Headlines, downstream use, completeness

The four headline bullets of the summary are 1.2(a) with 1.3(a)–(b); 2.2 with 2.4; 5.1; 5.3. Each is stated in its layer with the same hypotheses. A design has no `Suggested.lean`: there is nothing to probe for padding and no headline to look for in Lean; this lane does not elaborate, and no elaboration is claimed. Every theorem has its hypotheses in the sentence and a locator in the plan; every layer ends with its dependencies; every Check was evaluated and each one separates the stated object from a named wrong variant (the opposite sign of the boundary, the colimit instead of the limit, n = 0, a bound depending on t, the eigenvalue 1 instead of pⁿ). The layers are named by their mathematics, and none follows a source's chapter.

Downstream use: divisor classes are detected on curves and Brauer eigenvectors lift (summary, 2.2 and 2.4), 6 clauses: X proper over an algebraically closed k, ℓ ≠ char k → Conventions (ii); Num(X) free of finite rank → AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2; factorisation of c₁ through Num → 0.1 with the planned GroupSchemesOverABase §4.10; injectivity and the ρ curves → 2.2; complement W(X) and the isomorphism with V_ℓ → 1.3(c), 2.3(c), 2.4(a); eigenvector for an arbitrary endomorphism and λ → 2.4(c) with 1.2(d).

Downstream use: the bound gives the strong property (5.1), 7 clauses: k algebraic closure of 𝔽_p and n sufficiently divisible → 4.1; X a surface → Conventions (ii); Z smooth of dimension at most one, possibly empty → 4.3 and the route of 5.1; relative groups and π → 4.3 with EtaleCohomologyFoundations §0.7 and SchemeAndStackFoundations §2.11; curve-zero eigenclasses and B chosen before t → 4.4; weights of H¹ of the boundary → DeligneWeightsAndPurity §§0.12, 1.7 with EtaleCohomologyFoundations §F.10.2; conclusion → 4.2.

Downstream use: the strong property gives the Tate conjecture for divisors, and the exclusion statement gives it in dimension at most two (5.3), 6 clauses: F finite, X₀ smooth projective, ℓ ≠ p → 5.3; H²(X, ℚ_ℓ(1)) with its Galois action → Conventions (v), MotivesAndAlgebraicCycles §2.7, EtaleCohomologyFoundations §F.4.2; invariant classes die in V_ℓ → 4.1, 4.2, 1.2(d); kernel of κ_ℚ is N(X) → 1.3(c); descent and norm of line bundles → SchemeAndStackFoundations §§2.15, 3.5 and AlgebraicModuliForArithmeticGeometryPartII §2.8; Excl(p) for dimension at most two → 4.5, 5.2.

### Copyright

Compared with the sources at their locators: the route of 0.1 with KLE05 Remark 5.25, Theorem 6.3 and Proposition 6.12; the integral-lift step of 5.1 with OAI26TCD lines 961–963 (three common words, "a further power"); the norm step of 5.3 with lines 934–937 (two, "Dividing by"); the Scope paragraph with lines 939–955; the quantifier sentence of 4.4 and the statement of 4.5 with the docstrings and signatures of Exclusion.lean; the Check of 3.1 with Generic.lean; the last Check of 4.1 with Strong.lean; the definition of curve-zero with CurveZero.lean. The README's prose is its own throughout; what agrees is forced by the mathematics (the order of quantifiers of the bound, the hypotheses of the exclusion statement). No table, figure, list of examples or data is taken over. OAI26lib is a set of Lean modules without a table of contents; the layers regroup them (Layer 1 draws on four modules, Layer 4 on four from three folders) and add what no module has (Layer 0, 4.1's germs through models, 4.3's long exact sequence, 5.3). OAI26TCD's sequence (rank tests, twisted bundles, crosses, the geometric construction) is not the roadmap's.

## Not verifiable

- Lean: no elaboration, no `#check` pass and no one-tactic probe; a design has no `Suggested.lean`.
- The book edition of KLE05 (the manifest records that only arXiv v1 was read, and cites its numbering).
- The texts of DivisorClassesOnSurfacesOverFiniteFields, RankGapsOnThickCrosses and Parts II to V: none has a README that can be read (C04); none is a supplier.
- Ownership against open pull requests was checked through the search over their heads; the pull-request author's identity was not supplied, so the comparison of authors with the owners of the cited sources was not made (the sources' authors are OpenAI and S. L. Kleiman).

Automatic checks set aside as false positives: the one unresolved citation the resolver lists, GroupSchemesOverABase §4.10, is the section this design plans to add, not a broken citation.

## Source issues

- none

## For the human reviewers

- Licence: the plan proposes the Lean name `Exclusion` for 4.5, the name of the class in OAI26lib, SurfaceTate/Exclusion.lean (openai/math; the manifest's version note records Apache-2.0). No Lean file exists yet; a later `Suggested.lean` should be compared with that file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "360e71d92202048dd05ccd6fbf69980152e6365e", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencils~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
