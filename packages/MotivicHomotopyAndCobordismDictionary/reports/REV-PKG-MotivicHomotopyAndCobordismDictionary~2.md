<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35654#issuecomment-7757559931 -->
Review (claude) of ade4339

Verdict: accepted

**Source independence:** 10 passages compared with 10 sources (HA, Hoy15, SO12, Lev02, Voe02, BH21, PPR08, MV99, ARO20, Bac17), none shared beyond what the mathematics forces (the definition of a distinguished triangle in E0.9 and the generators of 12.1 can be written in one way only); largest share Lev02, 24 of the README's citations by key, next PPR08 with 19; contents compared with Lev02 (six sections): independent, as in the first round, since 0.1, 0.2 and 1.1 meet its §§1–3 in an order the needs lines force and nothing else of the roadmap is in it.

**Research link:** Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8 and 10 that of Du–Vishik (2025). It rests on the README's consumers section and on the texts of RSO24 and Vis24.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I have no finding. The one finding of the first round (the triangulated structure on the homotopy category of a stable ∞-category, used and supplied nowhere) is repaired by a new section E0.9 for EnhancedDerivedSheaves, which I checked against Higher Algebra and against Mathlib's classes at the pin, and the six small corrections and three format notes of that round are applied, save the one that no package can apply alone. The Lean file elaborates with `sorry` as its only warning and its one theorem is not padding. There is one small correction and one format note, neither blocking.

## Repairs of the first round, finding by finding

- **F01 (P2), repaired.** `additions/stable-triangulated-homotopy-category.md` adds "E0.9 The triangulated homotopy category of a stable quasicategory" with *stableHomotopyCategory_triangulated* ("hC is a Mathlib `CategoryTheory.Pretriangulated` category that satisfies the octahedral axiom, `CategoryTheory.IsTriangulated`") and *exactFunctor_triangulated*. The t-structure section now reads "with the triangulated structure of §E0.9 (*stableHomotopyCategory_triangulated*)" and needs §E0.9 in place of §E0.6. README 6.4 (iv) reads "triangulated, with shift Σ^(1,0) and the triangles of cofibre sequences (EnhancedDerivedSheaves §E0.9, *stableHomotopyCategory_triangulated*)"; 12.1 (i) reads "with the triangulated structure of 6.4 (iv)"; both needs lines, both Dependencies lists, the scope section and the supplier contracts name §E0.9. Tested on the instance that refuted the original: SH(S) is stable by 6.3 (i) and is no dg nerve; E0.9 asks only for stability, so `TStructure` can now be written on its homotopy category (the scratch statement below).
- **C01, settled as not actionable; restated once below as C01**, because a third id has joined the two it named.
- **C02, repaired.** The `[HA]` entry of the References now lists "Proposition 1.3.5.21 (p. 129)" and the six locators E0.9 cites.
- **C03, repaired.** The unit for MotivesAndAlgebraicCycles ends "which apply to Nisnevich sheaves with transfers by their §11.1, p.304", and "Assumed of §4.21" gains the same sentence.
- **C04, repaired.** The Check of 0.5 reads "a class of CH*(X) is numerically trivial exactly when its image in CH*(X)_F, for a field F of characteristic 0, is numerically trivial in the sense of MotivesAndAlgebraicCycles §0.5 … A torsion class is numerically trivial here and is zero in CH*(X)_F."
- **C05, repaired.** 0.1 cites "Vis19 Definition 2.1, p. 5, without its axiom (EXCI) of 0.4", and 0.4 says "Vishik's oriented cohomology theories … include (EXCI) … so a result of Vis19 or Vis24 applies to a theory of 0.1 only when it satisfies (EXCI)."
- **C06, repaired.** Conventions: "In Layers 3–8, 10.1 and 12, S is a Noetherian scheme of finite Krull dimension … In Layer 9, 10.2–10.3 and 12.4, S is moreover regular and separated".
- **N01, N02, N03, repaired.** "(EXCI) and Remark 2.2 (p. 6)"; "stated for ring maps out of ℤ[t₁, t₂, …], which over such R are the ring maps out of BP_*"; "Hoy15 Lemma 2.2, pp. 4–5, which allows essentially smooth f".

The repaired pattern (a structure on a homotopy category used without a supplier) was looked for in the rest of the package: 7.1 (ii) reaches long exact sequences through 6.4; 8.1, 11.1 (ii), 12.2 (iii) and 12.3 use only the ∞-categorical statements or the monoidal structure; the addition for MotivesAndAlgebraicCycles identifies a homotopy category through EnhancedDerivedSheaves §E1.3, which states that identification itself. No further instance.

## C01 — Three sections this package adds to EnhancedDerivedSheaves carry ids that the PresentableNCategories package also takes

PresentableNCategories, an open pull request and a package on the board, adds "Compact objects and the complete Segal presentation of Cat∞" as `E0.9`, "The internal Hom of PrL" as `E5:presentability.7` and "Spectra as an idempotent algebra of PrL" as `E5:presentability.8`; this package adds the triangulated homotopy category, the smash product of pointed objects and generated t-structures under the same three ids. The subjects differ, so nothing is stated twice, and on main each id is the next free one of its layer (the last units there are E0.8 and E5:presentability.6, and the supplier's README mentions none of the three). The second to merge renumbers its addition and its citations: here 6.4, 12.1, 3.3, 11.1, 12.2–12.3, the Dependencies of Layers 3, 6, 11 and 12, the scope section, the supplier contracts and the needs line of the t-structure unit.

## N01 — The equality SH(k)^veff = SH(k)^eff ∩ SH(k)_(≥0) of 12.3 is the Remark after Bachmann's Proposition 4, not the proposition

Proposition 4 gives the generators of the effective connective part and the t-exactness; the equality with the intersection is drawn in the Remark that follows it (Bac17 lines 411–413). "Bac17 Proposition 4 and the Remark after it" would send a reader to the sentence.

## Questions for the author

- The two questions of the first round stand as questions (whether 2.1 (i) would sit better in BordismFormalGroups; the generated t-structures and the triangulated homotopy category that StableInfinityCategories states on its own carriers in an open pull request outside those whose files I was given). I raise nothing: EnhancedDerivedSheaves is on main and is the earlier owner.

## Verified sound

**Elaboration.** `lake env lean` on `packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean`, run from the content repository: one message, `declaration uses sorry` at line 57. The file is unchanged since the first round: no `set_option`, no sorried data, two `TauCeti.*` imports. The elaborated type of `heightIdeal_eq_span_arakiCoeff` carries `hp`, the units hypothesis, `[F.IsComm]` and p-typicality, and equals README 2.1 (i).

**One-tactic probe** (the file's one sorried theorem, on a scratch copy): `rfl`, `simp`, `infer_instance`, `exact F.heightIdeal_eq_span hp n`, `simp [FormalGroup.heightIdeal_eq_span]` and `aesop` each fail. Not padding.

**Headline theorems** (from the Summary): the formal group law of an oriented theory (not statable, named in the module docstring with the missing carriers); Brown–Peterson height ideals (stated); the stable motivic homotopy category (not statable, named); KGL and KQ (not statable, named). None statable is absent, none is forced through a stand-in. The one backticked name of the roadmap's own is declared.

**Library declarations opened at the pin for the new section.** Mathlib `SSet.HomotopyCategory` (`Mathlib/AlgebraicTopology/SimplicialSet/HomotopyCat.lean`, an abbreviation for the homotopy category of the 2-truncation); `CategoryTheory.Pretriangulated` (`Mathlib/CategoryTheory/Triangulated/Pretriangulated.lean`, a class over `[HasZeroObject]`, `[HasShift C ℤ]`, `[Preadditive]` and additive shift functors, with the field `contractible_distinguished`); `CategoryTheory.IsTriangulated` (`.../Triangulated/Triangulated.lean`); `CategoryTheory.Functor.IsTriangulated` (`.../Triangulated/Functor.lean`); `CategoryTheory.Pretriangulated.Triangle.rotate`; `CategoryTheory.Triangulated.TStructure` with `le_shift : a + n' = n → le n X → le n' (X⟦a⟧)` and `ge_one_le : ge 1 ≤ ge 0`; Tau Ceti `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`, a class on quasicategories). Neither library has a `Pretriangulated` instance on the homotopy category of a stable quasicategory, so E0.9 restates nothing.

**Scratch statement for the downstream use** (elaborates; it shows the instance arguments the t-structure needs, which are exactly what E0.9's "Provide" line lists, the additivity of the shift functors included):

```lean
import Mathlib.CategoryTheory.Triangulated.TStructure.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
open CategoryTheory
variable (C : SSet) [Preadditive C.HomotopyCategory] [Limits.HasZeroObject C.HomotopyCategory]
  [HasShift C.HomotopyCategory ℤ] [∀ n : ℤ, (shiftFunctor C.HomotopyCategory n).Additive]
  [Pretriangulated C.HomotopyCategory]
#check (Triangulated.TStructure C.HomotopyCategory)
```

**Dependency check.** Output: `depcheck: 36 roadmaps, 141 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

**The new addition E0.9.** Placement: E0.8 is the last unit of Layer E0 on main, and the supplier's README does not mention `E0.9`. Form: a `###` heading with bold-labelled statements, italic proposed names, a "Provide" line, Checks, a proof route and a needs line, as E0.8 and E0.6 have. It belongs to the layer of stability (it rests on §E0.4 alone), holds for every stable quasicategory, is not shaped by SH(S), carries no record line, no gap and no hidden text. Its sources are locators the README's `[HA]` entry gives, and each says what the unit says: Lemma 1.1.2.9 (HA line 889, p. 24: additivity, with the coproduct as the cofibre of the zero map out of the desuspension in its proof, p. 25); Lemma 1.1.2.10 (line 910, p. 25: transposition negates the class); Definition 1.1.2.11 (line 955, p. 26: two pushout squares, the third map through the outer rectangle); Theorem 1.1.2.14 and Remark 1.1.2.15 (lines 1008–1013, p. 27); Proposition 1.1.4.1 (line 1309, p. 33). The clause on exact functors has no source line and its derivation is in the statement (zero objects and pushout squares are preserved, hence the suspension square and the defining diagram of a triangle). The other three additions are as the first round found them, apart from the two repaired sentences.

**Sources: the seeded sample** (15 targets; locators the first round recorded with line numbers were re-read only where the text changed).

- 0.3: Lev02 Examples 1.1 (line 42, p. 58) and 2.4 (lines 85–87, p. 59): CH*, K₀[β, β⁻¹] with β of degree −1, c₁(L) = (1 − L^∨)β⁻¹, F = u + v − βuv. Holds.
- 0.4: Vis19 (EXCI) p. 6, Definition 2.4 p. 7; the repaired sentence agrees with Vis19 lines 179–181. Holds.
- 1.2: Lev02 §5 (lines 273–282, p. 63): Ω*(X) ⊗_𝕃 R for a formal group law over R; Theorem 3.6 (lines 97–109, p. 59): the universal oriented theory and the localisation sequence, in characteristic 0; Theorem 5.13 (line 283, p. 63). Vis24 §3.1 (line 213) speaks of free theories. Holds.
- 2.1: Vis24 §3.2; BordismFormalGroups §1.5 holds the theory of p-typical laws with both recursions. Holds.
- 3.1: BH21 Proposition A.2 (line 5236, pp. 103–104: squares with U open, V étale, an isomorphism over the reduced complement, and the empty cover) and the paragraph after it (line 5260: Voevodsky's descent criterion); MV99 §3.1 Proposition 1.4 (line 1802) for sheaves of sets. Holds.
- 4.3: PPR08 §2.1 (lines 310–329, pp. 8–9: n-planes in the product of n copies of an affine space, transitions by a zero last coordinate); MV99 §4 Propositions 3.7 and 3.8 (lines 3231–3236, printed p. 138; 3.8 over a regular base). Holds.
- 6.2: Hov01 Definition 3.1, PPR09K Definitions A.28–A.29 and Theorem A.30, as recorded in the first round. Holds.
- 6.3: Rob15 Definition 5.10 and Corollary 5.11, BH21 §4.1, as recorded. Holds.
- 7.1: Hoy15 §2 (line 168, p. 4): the Nisnevich sheaf associated with U ↦ [Σ^(p,q)Σ^∞U₊, E]. Holds.
- 7.3: RSO24 §1, as recorded. Holds.
- 10.1: PPR08 Definition 2.1.1 (line 378, p. 10); SO12 Theorem 5.7 (line 711, p. 22). Holds.
- 10.3: PW18 and Sch17, as recorded. Holds.
- 11.1 and 11.2: Rob15, HA, CD19 (11.2.16, Definition 11.2.17), as recorded; CD19 §11.1, p. 304, for the repaired sentence. Holds.
- 12.2: Voe02 (the published version, whose pages are 371–379): slices on p. 371 (lines 27–30), SH^eff as the smallest triangulated subcategory containing suspension spectra and closed under sums on p. 372 (line 80); Bac17 §3 Proposition 4 (line 344). Holds.
- Also read for 12.1, 12.3 and 12.4: Hoy15 §2.1 (lines 180–187), Lemmas 2.1–2.2 (lines 195–200, pp. 4–5); SO12 Definition 5.5 (line 688, p. 21), Lemma 5.6 (line 697, p. 22); ARO20 Definition 2.1 (line 114, p. 3), Remark 2.2 (line 119, p. 4), (1.6) (line 111, p. 3); Bac17 lines 411–413 (N01).
- All cited works are in the manifest, each under one key; no locator was flagged by the author as unverified.

**Adversarial table** (the passages the repair added or changed, the sampled targets and the headline theorems; values computed on each side).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| E0.9: Hom(X, Y) ≅ π₂ Map(Ω²X, Y), biproduct as cofib(0: ΩX → Y) | X = Σ²Ω²X; Y = 0 | π₀ Map(Σ²Ω²X, Y) = π₀ Ω² Map(Ω²X, Y) = π₂. Y = 0: cofib(ΩX → 0) = ΣΩX ≃ X = X ⊕ 0 | holds | none |
| E0.9 Check: stability is needed | N(Mod_ℤ), 2: ℤ → ℤ | Σ = pushout of 0 ← A → 0 = 0; a monomorphism in a triangulated category splits, and 2 does not (ℤ/2 ≠ 0 and ℤ has no summand of index 2) | holds | none |
| E0.9 Check: (3, ι, −δ) is not distinguished | complexes of abelian groups, C(3) = [ℤ →3 ℤ] in degrees −1, 0 | chain maps C(3) → ℤ[1]: m ∈ ℤ, null-homotopic for m ∈ 3ℤ, so ℤ/3. End(C(3)): pairs (a, a) modulo (3s, 3s), so ℤ/3, units ±1. An isomorphism (ε, ε, c) has cι = ει, so c = ε; the third square asks εδ = −εδ, 2δ = 0, false in ℤ/3 | holds | none |
| E0.9: rotation sign | HA (TR2) against Mathlib `Triangle.rotate` | both (g, h, −f[1]) | agree | none |
| E0.9 Check: contractible triangle | X → X → 0 | Z = pushout(0′ ← X → X) = 0′, W = pushout(0 ← X → 0′) = ΣX, third map 0: Mathlib's `contractible_distinguished` | holds | none |
| E0.9: exact functors | identity; C → Δ[0]; f* | identity commutes trivially; the zero functor preserves pushouts and lands in the zero category; f* is a left adjoint, so preserves finite colimits | holds | none |
| 6.4 (iv), 12.1 (i) | S = ∅; 𝟙, Σ^(±1,0)𝟙 | SH(∅) = 0. `le_shift` with a = 1: 𝟙 ∈ le 0 gives Σ𝟙 ∈ le (−1); a = −1 gives Σ⁻¹𝟙 ∈ le 1; SH_(≤−1) = ge 1 | holds | none |
| 12.1 Check: the homological reading fails | Σ^(−1,0)𝟙 over a field | it lies in `le 1`, which that reading calls SH_(≥1) ⊆ SH_(≥0); but π_(−1,0)(Σ^(−1,0)𝟙) = π_(0,0)𝟙 ≠ 0 with s − w = −1 | holds | none |
| 0.5 Check (repaired) | Spec k; a torsion point and a non-torsion point on an elliptic curve | Spec k: ⟨a, b⟩ = ab, only 0 trivial on both sides. [p] − [o], n-torsion: pairs to 0 in ℤ, zero in CH_ℚ. [q] − [o]: degree 0, numerically trivial on both sides, nonzero on both | holds | none |
| 0.3: K₀[β, β⁻¹] | degrees; ℙ¹; a torsor under a rank-r bundle | f_*(xβⁱ) = f_*(x)β^(i−d): degree −i + d. π_*c₁(O(1)) = (χ(O) − χ(O(−1)))β⁻¹β = 1 − 0 = 1. D = ℙ(rank r) has basis 1, …, ξ^(r−1), pushed to ξ, …, ξ^r in the basis 1, …, ξ^r of P; quotient free on 1 | holds | none |
| 0.4 (i), Check | Z nonreduced; Z = ∅ | smooth V → Z factors through Z_red; 0 → A(X) → A(U) → 0 exact, so j* bijective | holds | none |
| 1.2 | ψ: 𝕃 → 0; ψ additive; (PB) | zero ring: A = 0. Additive: [ℙ¹] = −ψ(a₁₁) = 0. A free 𝕃-module tensored with R is free on the same basis | holds | none |
| 2.1 (i) (`heightIdeal_eq_span_arakiCoeff`) | n = 0, 1; p = 2, n = 3 | ⊥ = span ∅; span{p} both sides; [2](x) = 2x + v₁x² + 2v₁²x³ + (v₂ + 4v₁³)x⁴ + …, and (2, v₁, v₂ + 4v₁³) = (2, v₁, v₂) | holds | none |
| 2.1 (iii), Checks | K(p, m); v_i ↦ 0 for i ≥ 1 | p-series v_m x^(p^m): coefficients below p^m all 0, below p^(m+1) the unit v_m. Araki: pℓ_n = p^(pⁿ)ℓ_n, so ℓ_n = 0 for n ≥ 1 | holds | none |
| 3.1 Checks | p(s) = s² + 2s over ℚ; constant presheaf on two points | p′ = 2s + 2 vanishes only at −1, removed; p⁻¹(0) = {0, −2}, −2 removed. Constant: 2 ×₂ 2 = 2 on every square, F(∅) = 2 ≠ ∗ | holds | none |
| 3.1 (i) | an étale U → X with U not separated | refine by affine opens W ⊆ U: W → S is separated and quasi-compact (W affine, S Noetherian), and residue fields at lifted points are unchanged | holds | none |
| 4.3 conventions | Gr(0, 0) → Gr(1, 2); Gr(1, 1)² → Gr(2, 3) and Gr(2, 4); base point | new coordinate last: kernels ⟨e₂⟩ and ⟨e₁⟩; first: ⟨e₂⟩ both ways. Blocks: ⟨e₃⟩ and ⟨e₂⟩; runs: ⟨e₃, e₄⟩ both ways. e₁ ↦ 1, e₂ ↦ 0 is [1 : 0]. Gr(n, rn) → Gr(n, (r+1)n) is n maps i_N | holds | none |
| 6.2 (ii), Check | X ∈ G; truncated suspension prespectrum | Map(F_n X, E) = Map(X, E_n), Map(F_(n+1)(A ∧ X), E) = Map(X, Ω_A E_(n+1)). Truncated: Map = Map(A^∧m ∧ X, E_m) = Map(X, E₀); level 0 is ∗ against X ≠ ∗ | holds | none |
| 6.3 | (p, q) = (2, 1), (1, 1), (1, 0); S = ∅ | T; S⁻¹ ∧ T ≃ 𝔾_m; S¹. H•(∅) is a point, SH(∅) = 0 | holds | none |
| 7.1 (i), (iii) | shift by (a, b) | [Σ^(p,q)𝟙, Σ^(a,b)E] = π_(p−a,q−b)E; [Σ^∞S^(a,b) ∧ X₊, Σ^(p+a,q+b)E] = E^(p,q)(X); [𝟙, Σ^(p,q)E] = π_(−p,−q)E | holds | none |
| 7.3 (i) | M = {1}; powers of 2; m_i = μ₁ ⋯ μ_i | identity; ℤ[1/2]; μ_k divides m_j for j ≥ k, and every m_i ∈ M so nothing else is inverted | holds | none |
| 10.1 (i) | level m of the zigzag | T^∧(m−n) ∧ E_n for n ≤ m, ∗ beyond, identities backward: colimit E_m | holds | none |
| 10.3 | bonding maps; (p, q) with q ≥ 0 | u^(n+1)β x = (uβ)(uⁿx). [Σ^∞X₊, S^(p−2q) ∧ T^q ∧ KQ] = π_(2q−p)KO^[q](X) | holds | none |
| 11.2 (iv) | reduced motive of ℙ^N | Hom(R(i)[2i], R(1)[2 + s]) = reduced H^(s−i+1)(𝔾_m^∧(i−1), R) = 0 for i ≥ 2; H̃^(2,1)(ℙ^N) = End(R(1)[2]) = R; lim¹ term Hom(R, R[−1]) = 0 | holds | none |
| 12.2 (i)–(iii), Checks | Σ^(2,1)Σ^∞X₊; effective E, q ≤ 0 | = Σ^(1,0)Σ^∞(𝔾_m ∧ X₊), a summand of Σ^(1,0)Σ^∞(𝔾_m × X)₊. SH^eff ⊆ Σ^(2q,q)SH^eff for q ≤ 0, so f_q E = E; E ∈ Σ^(2q+2,q+1)SH^eff has f_(q+1)E = f_q E = E, s_q E = 0 | holds | none |
| 12.3 cited Check | E ∈ SH^eff ∩ SH_(≥0) over a perfect field | π_i(E)₀ = 0 for i < 0, so E is in Bachmann's effective connective part, which his Proposition 4 (2) generates by the Σ^∞X₊ ∧ Sⁿ, n ≥ 0 | holds | N01 |

**Supplier citations** (every section of the README that cites another roadmap, and the four additions; each cited section opened in the roadmap on main, or in the package's additions).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicVectorBundles §4.2 | yes | yes | relative Spec as a right adjoint (`nonempty_adjunction_relativeSpecQcqs`); needs unchanged |
| 0.2 | BordismFormalGroups §1.2 | yes | yes | the Lazard ring and its universality |
| 0.2 | BordismFormalGroups §1.3 | yes | yes | invariant differential, logarithm and exponential |
| 0.3 | SchemeAndStackFoundations §5.1 | yes | yes | rational equivalence and Chow groups |
| 0.3 | SchemeAndStackFoundations §5.2 | yes | yes | proper push-forward, flat pullback, localisation sequence |
| 0.3 | SchemeAndStackFoundations §5.3 | yes | yes | first Chern class |
| 0.3 | SchemeAndStackFoundations §5.4 | yes | yes | projective bundles and Chern classes |
| 0.3 | SchemeAndStackFoundations §5.5 | yes | yes | refined Gysin maps |
| 0.3 | SchemeAndStackFoundations §5.6 | yes | yes | intersection products on smooth varieties |
| 0.3 | SchemeAndStackFoundations §5.7 | yes | yes | K₀, G₀ and the K-theoretic push-forward |
| 0.3 | SchemeAndStackFoundations §5.13 | yes | yes | `chow_affine_bundle` |
| 0.3 | SchemeKTheoryOperations §5.2 | yes | yes | regular K-theory, homotopy invariance on regular Noetherian schemes |
| 0.3 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence over Noetherian X |
| 0.5 | MotivesAndAlgebraicCycles §0.5 | yes | yes | numerical relations on Chow groups with coefficients in a field of characteristic 0 |
| 1.1 | SchemeAndStackFoundations §5.2 | yes | yes | push-forward and pullback of cycles |
| 1.1 | SchemeAndStackFoundations §5.3 | yes | yes | first Chern class operator |
| 2.1 | BordismFormalGroups §1.5 | yes | yes | the algebraic theory of p-typical laws, Hazewinkel's and Araki's recursions |
| 2.1 | BordismFormalGroups §5.1 | yes | yes | I_n = (p, v₁, …, v_(n−1)) |
| 3.1 | SchemeAndStackFoundations §2.12 | yes | yes | Nisnevich coverings and the topology |
| 3.1 | SchemeAndStackFoundations §2.13 | yes | yes | `ElementaryDistinguishedSquare` and the sheaf criterion |
| 3.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* |
| 3.1 | SchemeKTheoryOperations §4.12 | yes | yes | the square criterion for spectrum presheaves; cited as the same argument, not consumed |
| 3.2 | GeneralizedCohomology §2.11 | yes | yes | Day convolution on space-valued presheaves by left Kan extension, with its universal property |
| 3.2 | EnhancedDerivedSheaves §E0.3 | yes | yes | localizations and functor quasicategories |
| 3.2 | EnhancedDerivedSheaves §E0.8 | yes | yes | *presheaf_isPresentable*, *isPresentable_iff_accessibleLocalization* |
| 3.2 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* |
| 3.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization*, *adjointFunctorTheorem* |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | tensor-compatible localization |
| 3.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| 3.2 | SchemeKTheoryOperations §6.9 | yes | yes | the pointed A¹-homotopy category over a regular Noetherian separated base; a Check only |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | in the addition | yes | *pointedObjects*, *plusAdjunction*, *smashProduct* |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor* |
| 3.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | Zariski squares as elementary distinguished squares |
| 4.2 | AlgebraicVectorBundles §4.2 | yes | yes | relative Spec as a right adjoint |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes (`hilbert_quot_schemes`) |
| 4.3 | SchemeKTheoryOperations §6.9 | yes | yes | the infinite Grassmannian over a regular base; comparison in a Check |
| 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | truncations of sheaves of spaces |
| 6.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit_right* |
| 6.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* |
| 6.1 | EnhancedDerivedSheaves §E0.3 | yes | yes | functor quasicategories |
| 6.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization*, *localization_mapEquiv* |
| 6.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *spectra*, *presentable_limit_right* |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, *tensorInversionUniversal*, *presentableTensor* |
| 6.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability |
| 6.4 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | *stableHomotopyCategory_triangulated* |
| 6.4 | EnhancedDerivedSheaves §E3.3 | yes | yes | *exact_preservesColimits_iff_coproducts* |
| 6.4 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *stableMonoidal_homotopyCategory*, now for the monoidal structure only |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects*, *IsCompactlyGenerated* |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, *presentable_limit_right*, *spectra* |
| 7.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization* |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *operadicAlgebras*, *commutativeAlgebras* |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *stableMonoidal_homotopyCategory* |
| 9.1 | SchemeKTheoryOperations §1.6 | yes | yes | the resolution property and global vector-bundle representatives |
| 9.1 | SchemeKTheoryOperations §2.1 | yes | yes | K(X) = K(Perf(X)) |
| 9.1 | SchemeKTheoryOperations §4.12 | yes | yes | descent on elementary distinguished squares for spectrum presheaves |
| 9.1 | SchemeKTheoryOperations §5.2 | yes | yes | homotopy invariance on regular Noetherian schemes |
| 9.1 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence, basis O, O(−1) |
| 9.1 | SchemeKTheoryOperations §6.9 | yes | yes | Morel–Voevodsky representability by ℤ × Gr; a Check only |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | coherent nerves and `Spaces` |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes | yes | GW₀ and W₀ of exact categories with duality |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes | yes | dg categories with weak equivalences and duality; the Grothendieck–Witt spectrum and its localization |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | 6.10.1 the triangle GW^[r] → K → GW^[r+1]; 6.10.2 the U/V equivalence and GW^[r+4] ≃ GW^[r], both with 2 invertible, as 9.2 assumes |
| 9.2 | SchemeKTheoryOperations §1.6 | yes | yes | resolution property |
| 9.2 | SchemeKTheoryOperations §4.2 | yes | yes | the Nisnevich site and excision |
| 9.2 | SchemeKTheoryOperations §5.2 | yes | yes | homotopy invariance of K on regular schemes |
| 9.2 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2 | yes | yes | flavoured GW spectra of a ring; affine comparison only |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.5 | yes | yes | shifted GW^[n](R), with GW^[0] symmetric and GW^[2] skew; a Check |
| 9.2 | QuadraticFormInvariants §4A | yes | yes | `TauCeti.WittGrothendieckRing` of a field |
| 10.2 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence |
| 10.2 | SchemeKTheoryOperations §6.9 | yes | yes | representability over a regular base; a Check only |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | periodicity GW^[r+4] ≃ GW^[r] |
| 10.3 | QuadraticFormInvariants §4A | yes | yes | the Witt–Grothendieck ring, in a Check |
| Layer 11, 11.1 | MotivesAndAlgebraicCycles §4.21 | in the addition | yes | the ∞-categorical DM_eff(k, R), M, change of coefficients, full faithfulness of − ⊗ R(1) |
| 11.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes | effective localization and the tensor structure |
| 11.1 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation |
| 11.1 | MotivesAndAlgebraicCycles §4.11 | yes | yes | the cyclic action condition for the Tate object over a perfect field |
| 11.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes | M(𝔾_m) ≃ R ⊕ R(1)[1] |
| 11.1 | GeneralizedCohomology §2.11 | yes | yes | Day convolution and its universal property |
| 11.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem*, *localization_mapEquiv* |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, *tensorInversionUniversal* |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | in the addition | yes | *smashProduct_universal* |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | monoidal localizations and relative adjunctions |
| 11.2 | MotivesAndAlgebraicCycles §4.4 | yes | yes | effective Tate complexes R(q) |
| 11.2 | MotivesAndAlgebraicCycles §4.6 | yes | yes | Nisnevich hypercohomology of local complexes |
| 11.2 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation |
| 11.2 | MotivesAndAlgebraicCycles §4.12 | yes | yes | motives of projective spaces |
| 11.2 | MotivesAndAlgebraicCycles §4.18 | yes | yes | the Chow bridge; a Check only |
| 11.2 | MotivesAndAlgebraicCycles §4.21 | in the addition | yes | change of coefficients |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| Layer 12, 12.1 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedTStructure* |
| 12.1 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | *exactFunctor_triangulated* |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedSubcategory_localizing* |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects*, *IsCompactlyGenerated* |
| 12.3 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedSubcategory* |
| 12.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *presentableCoreflector* |
| addition E0.9 | EnhancedDerivedSheaves §E0.2 | yes | yes | mapping spaces |
| addition E0.9 | EnhancedDerivedSheaves §E0.4 | yes | yes | *stable_fibre_cofibre*, *stable_suspension_loop*, *stable_exact_iff*; its Check on N(Mod_ℤ) |
| addition E0.9 | EnhancedDerivedSheaves §E0.6 | yes | yes | *dgNerve_shift_cone_comparison*, in a remark and a Check |
| addition E5:presentability.7 | EnhancedDerivedSheaves §§E0.3, E0.4, E3.2 | yes | yes | functor quasicategories, limits, *adjointFunctorTheorem* |
| addition E5:presentability.7 | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.3, E5:presentability.2 | yes | yes | *commutativeAlgebras*, monoidal localizations, *presentableTensor* |
| addition E5:presentability.8 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | replaces §E0.6 |
| addition E5:presentability.8 | EnhancedDerivedSheaves §§E0.4, E3.2, E5:presentability.2 | yes | yes | *presentableCoreflector*, *spectra* |
| addition 4.21 | MotivesAndAlgebraicCycles §§4.2, 4.3, 4.6, 4.9, 4.12 | yes | yes | unchanged; 4.20 is still the last unit of its Layer 4 |
| addition 4.21 | EnhancedDerivedSheaves §§E1.3, E3.2, E5:abstract.3, E5:presentability.1 | yes | yes | unchanged |

**Duplication audit.** Neither pinned library states the Lean theorem, a triangulated homotopy category of a stable quasicategory, a smash product on pointed objects of a presentable ∞-category, a generated t-structure or an ∞-categorical DM. Among the roadmaps on main, a search by object (SH(S), MGL, algebraic cobordism, oriented cohomology theories, the slice filtration, A¹-connectedness) finds no other owner; SchemeKTheoryOperations §6.9 keeps the regular-base forms, cited in Checks, and BordismFormalGroups keeps p-typical laws and I_n, cited in 2.1. No id this README cites is dropped by an open pull request, no other pull request changes this roadmap, and it is no second copy of a roadmap on main. The three shared ids are C01.

Overlap check: read BordismFormalGroups, EnhancedDerivedSheaves, MotivesAndAlgebraicCyclesPartII, QuasicoherentSheavesOnPrestacks; shared: the Lazard ring, p-typical laws and I_n (owner BordismFormalGroups, cited here); the triangulated homotopy category, pointed objects with the smash product and generated t-structures (owner EnhancedDerivedSheaves, through this package's additions); nothing shared with the other two.

**Completeness and form.** Every layer has its dependencies and every target its hypotheses and a locator or a derivation. No machine path, pull-request number, date or process word in the README, the Lean file, the manifest or the additions. The thirteen layers are named by their mathematics.

Downstream use: KGL^(2n,n)(X) ≅ K₀(X) for S regular, Noetherian, separated of finite Krull dimension, X ∈ Sm_S, n ∈ ℤ, 6 clauses: the base → Conventions and Layer 9; Sm_S → 3.1; SH(S) → 6.3 (EnhancedDerivedSheaves *tensorInversion*); KGL → 10.2 with 9.1; E^(p,q)(X) → 7.1; the isomorphism → 10.2 (i)–(ii).

Downstream use: π_(0,0)kq = GW(k) for a field k of characteristic not 2, 5 clauses: KQ → 10.3 with 9.2; the very effective cover → 12.3 (addition E5:presentability.8, EnhancedDerivedSheaves §E3.2); π_(p,q) → 7.1; GW(k) → Tau Ceti `TauCeti.WittGrothendieckRing`; the identification → 12.4 (i) and 10.3 (i).

Downstream use: the homotopy t-structure of SH(S) as a Mathlib `TStructure`, 4 clauses: the generators → 12.1; the connective part and truncations → addition E5:presentability.8; the indexing → 12.1 (i); the pretriangulated homotopy category of SH(S) → addition E0.9 through 6.4 (iv).

In Lean: the one statement statable at the pins is in the file; the others are named in the module docstring, and its reasons hold against the suppliers as they are now (EnhancedDerivedSheaves declares none of the missing carriers).

Source independence: 10 passages compared with 10 sources (HA, Hoy15, SO12, Lev02, Voe02, BH21, PPR08, MV99, ARO20, Bac17), none shared beyond what the mathematics forces (the definition of a distinguished triangle in E0.9 and the generators of 12.1 can be written in one way only); largest share Lev02, 24 of the README's citations by key, next PPR08 with 19; contents compared with Lev02 (six sections): independent, as in the first round, since 0.1, 0.2 and 1.1 meet its §§1–3 in an order the needs lines force and nothing else of the roadmap is in it.

Research link: Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8 and 10 that of Du–Vishik (2025). It rests on the README's consumers section and on the texts of RSO24 and Vis24.

## Not verifiable

- LM07 (Levine–Morel, *Algebraic Cobordism*): recorded as uncertified; its two locators were not read. Lev02 §3 and Vis19 p. 5 corroborate both.
- The unsampled locators of DI13, LP09, DV25, Fas25, LS25 and AHI25 were not read line by line in either round.
- Ownership against open pull requests was checked through the search of all open heads and by reading the closest roadmaps named above; StableInfinityCategories was not read beyond the lines the search returned.

Automatic checks set aside as false positives: the unresolved citation of MotivesAndAlgebraicCycles §4.21 is the unit this package adds to that roadmap; the report that only an open revision defines EnhancedDerivedSheaves §E0.9 reads another package's unit of the same id, while the citation is of this package's own addition (C01).

## Source issues

- **Misprint** in ARO20 at Remark 2.2, printed page 4: the source says the very effective cover of index q is the effective cover f₀ of the connective cover; it should be the very effective cover of index 0; affects nothing.

## For the human reviewers

- Scope: the Summary says no representability, universality or computation theorem is proved; the roadmap is definitions with checked examples, and its one Lean statement is a formal-group-law identity (`Suggested.lean` line 57).
- Scope: algebraic cobordism as an oriented theory, and Layers 1–2 built on it, are conditional on Levine–Morel's theorem in characteristic 0, which 1.1 and 1.2 (i) cite and do not prove.
- Not tested: LM07 is cited by locator without its text (manifest status uncertified).
- The package now adds four sections to two roadmaps on main; three of their ids are also taken by the PresentableNCategories package (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ade433930997e79ad647cb4deba4d7edc10fcb5d", "job": "REV-PKG-MotivicHomotopyAndCobordismDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
