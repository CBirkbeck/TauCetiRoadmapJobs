# Review of G2TensorCategoryReconstruction (pull request #6762 at 50c7507)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. In §4.1 the twist of the rank-two braided models is given as `λ⁻²`, which is the inverse of the twist once `r₁=λ²`, `r_X=λ` are R-symbols in the convention of the roadmap the sentence cites. And `Suggested.lean` declares the small-level classifications not statable because the pins lack the Deligne product, which the pinned Tau Ceti has; the rank-two classification, the level `k=3`, can be stated against the pinned F-symbols today and is absent. All three findings of the previous review are repaired. There are three small corrections and one format note, none blocking, and two facts for the human reviewers.

## R01 (P2) — With `r₁=λ²`, `r_X=λ` read as R-symbols of PresentationsOfMonoidalCategories §4.1, the twist is `λ²`, not `λ⁻²`

Section 4.1 (lines 373–377) says: "write the R-symbols of PresentationsOfMonoidalCategories §4.1 as r₁=λ² and r_X=λ … The twist is λ⁻²." An implementer who builds the ribbon structure from these R-symbols with that twist gets a natural automorphism that is not balanced.

In that roadmap's Conventions the R-symbol is defined by `φ^{ab→c}_i = Σ_j R^{ab}_c[i,j] • ((β_ a b).hom ≫ φ^{ba→c}_j)`, and its §4.1 puts `R` into `(β_ X Y).inv`. So the braiding acts on the channel `c` of `X⊗X` by `(R^{XX}_c)⁻¹`: by `λ⁻¹` on `X` and `λ⁻²` on `1`. The balancing axiom of the pinned `TauCeti.BalancedCategory`, `θ_{X⊗Y} = (θ_X ⊗ θ_Y) ≫ β ≫ β`, composed with the fusion map `X⊗X → X`, gives `θ_X = θ_X²·λ⁻²`, so `θ_X = λ²`; the unit channel gives `θ_X²·λ⁻⁴ = 1`, consistent. With `θ_X = λ⁻²` the first equation would read `λ⁴ = 1`, false for a primitive tenth root. Witness: `λ = e^{3πi/5}` (`a = φ⁻¹`) has twist `e^{6πi/5} = e^{−4πi/5}` in this convention, where the README gives `e^{4πi/5}`. The hexagon conditions `λ²+aλ+1=0` and `λ⁴−λ³+λ²−λ+1=0` are closed under `λ ↦ λ⁻¹`, so the list of four braidings is unaffected (I checked the three independent entries of the forward hexagon with `F=[[a,1],[a,−a]]`: they give `λ⁵=−1`, `λ²+aλ+1=0` and the cyclotomic equation).

The smallest change: write "The twist is λ²" (equivalently `r_X²`), or say that `λ` and `λ²` are the braiding eigenvalues on the channels `X` and `1`, so that the R-symbols of that roadmap are `λ⁻¹` and `λ⁻²`, and keep `λ⁻²`. Either way a Check with the value at `λ = e^{3πi/5}` would pin the direction.

## R02 (P2) — The small-level classifications are called not statable for a reason that is false at the pin, and the classification at `k=3` is statable and absent

The module docstring of `Suggested.lean` (lines 21–22) says the classifications of Layer 4 "need the Deligne product of fusion categories, which the pins do not carry". The pinned Tau Ceti has it: `TauCeti.DeligneProduct`, with its universal property and split simple families of pairs (`TauCeti/CategoryTheory/Linear/DeligneProduct/Basic.lean`), and its monoidal structure with the strong monoidal inclusion of pairs (`TauCeti/CategoryTheory/Linear/DeligneProduct/Monoidal.lean`). What the pin lacks is the braiding on it, and the quantum quotients the levels `−1` and `6` compare with.

The level `k=3` needs none of that. Its classification is §4.1's theorem that the F-symbols for `X²=1+X` are, up to gauge, those with block `[[a,1],[a,−a]]`, `a²+a=1`. The file states the existence half and says of the converse only that it "is not stated here" (lines 70–72). The converse can be written against the same pinned `TauCeti.FSymbols`, through the gauge invariants §4.1 itself names (the diagonal `a, −a` and the product `a` of the off-diagonal entries). This elaborates in the file's namespace, with `sorry` the only warning:

```lean
theorem rankTwo_fSymbols_invariants (P : TauCeti.FSymbols F rankTwoRules) :
    ∃ a : F, a ^ 2 + a = 1 ∧
      (∀ (e : Fin 2) (i : Fin (rankTwoRules.N 1 1 e)) (j : Fin (rankTwoRules.N e 1 1))
        (k : Fin (rankTwoRules.N 1 1 e)) (l : Fin (rankTwoRules.N 1 e 1)),
        P.F 1 1 1 1 ⟨e, i, j⟩ ⟨e, k, l⟩ = rankTwoF a e e) ∧
      ∀ (i : Fin (rankTwoRules.N 1 1 0)) (j : Fin (rankTwoRules.N 0 1 1))
        (k l i' j' : Fin (rankTwoRules.N 1 1 1))
        (k' : Fin (rankTwoRules.N 1 1 0)) (l' : Fin (rankTwoRules.N 1 0 1)),
        P.F 1 1 1 1 ⟨0, i, j⟩ ⟨1, k, l⟩ * P.F 1 1 1 1 ⟨1, i', j'⟩ ⟨0, k', l'⟩ = a := by
  sorry
```

The smallest change: state the converse (in this form or the author's own; I elaborated the statement and did not prove it), and replace the docstring's sentence on Layer 4 by what is missing at the pin: the braiding on `TauCeti.DeligneProduct` for `k=−2`, and the even-label quantum quotients for `k=−1, 6`. Whether the tensor-category part of the `k=−2` classification is then also written against `TauCeti.DeligneProduct` is the author's to weigh; I did not test it.

## C01 — Two of the three locators of §0.2 into [G] are not about path algebras

Section 0.2 (line 124) cites "[G], Eqs. (1.9), (1.10), §2.1". Equation (1.9) is the restriction rule, which fits. Equation (1.10) is the decomposition of `V_λ ⊗ V_{Λ₂}`, and §2.1 defines the cubic quotients `K_n` of the braid group algebra, which is the cubic supplier's subject. The path idempotents, the path basis of `Hom(V_μ, V⊗ⁿ)` and the block form of the braid matrices are in [G] §1.8. Cite §1.8 with Eq. (1.9).

## C02 — [Gn] names the two fundamental weights in the opposite order, and the README does not say so

Section 5.2 cites [Gn] Theorem 3.G2 beside the automorphisms `Λ₁→Λ₂→3Λ₁→Λ₁` at `k=9` and `Λ₁↔2Λ₂`, `Λ₂↔4Λ₁` at `k=12`. In [Gn] §3.9 the level is `λ₀+2λ₁+λ₂`, so its `Λ₂` is the short weight, the `Λ₁` here: it prints `Λ₁↦3Λ₂↦Λ₂↦Λ₁` and `Λ₁↔4Λ₂`, `2Λ₁↔Λ₂`, and the weight singled out by its Proposition 4.1(g2) is its `Λ₂`. The two agree after the exchange (I checked both), but a reader comparing them sees a mismatch. Add the exchange to the [Gn] entry of the References, next to the remark that its level is `k/3`.

## C03 — The unmarked classification of the generic family needs the automorphism group of the generic ring, which §5.2 does not ask for

Section 5.2 determines the automorphism group "of the finite marked fusion ring at each level" and concludes that marked and unmarked classifications agree "for every level whose automorphism group is trivial". The generic family is not a level, so its unmarked criterion is left without the corresponding step. [G3] gives it in the proof of Theorem 6.9 (p. 37): an automorphism of the G₂ representation ring preserves classical dimensions, and the only simple objects of dimension 7 and 14 are the two fundamental ones. One sentence asking for that, with this locator, closes it.

## N01 — A library name without its namespace

The module docstring of `Suggested.lean` (line 25) writes `BraidGroup`; the declaration is `TauCeti.BraidGroup`, as the README writes it.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: label sets and range | `k=−5,−4,−3,0,3`, Kac–Walton | `{0}`; `{0,Λ₁}`, `V²=1`; empty; `{0}`; `{0,Λ₁}`, `V²=1+V` | as stated; [G] §1.5 fixes `k≥−2` | none |
| Conventions: channel eigenvalues | [G] Prop. 3.9; `(c_ν−24)/4` | source `q², −1, −q⁻⁶, q⁻¹²`; exponents `1, 0, −3, −6` | agree with `Q=q²` | none |
| Conventions: weights | pairings with `α₁∨, α₂∨` | `Λ₁`: `1, 0`; `Λ₂`: `0, 1`; `aΛ₁+bΛ₂=(a+b, b, −a−2b)` | correct; source prints `μᵢ≥0` only | none |
| 0.2 path algebras (sample) | [P] §§1.1–1.6; [G] (1.9), (1.10), §2.1, §1.8 | (1.9) restriction; (1.10) `⊗V_{Λ₂}`; §2.1 `K_n`; §1.8 path bases | statement supported; two locators off | C01 |
| 0.3 power categories (sample) | [P] §4.11; [G] §§6.2–6.3, Eq. (6.1), Lemma 6.3 | functor through idempotents, unit embeddings in powers 2 and 3 | supported | none |
| 1.1 quantum categories (sample) | Sawin's bound of the supplier for G₂ | `ℓ≥12` if `3∣ℓ`, `ℓ>6` otherwise; `k≥−2` gives `ℓ≥10` | all finite levels inside the bound | none |
| 1.2 channels and parameter (sample) | [G] Prop. 1.6, Thm 4.1, Eq. (1.7); [P] §3.3, Thm 3.3 | Thm 4.1(a): `q²` is 1 or not a root of unity; (b) primitive `(k+12)`-th root for `k≥1` | supported | none |
| 1.3 small-level rings (sample) | full rings at `k=−1, 3, 6, −2` against even-label SL₂ | all products agree under the three maps; determinants `−1, 1, −1` in the README's order; `0` at `k=−2` | true; [R] §3.2, proof of Thm 3.4(c) | none |
| 2.1 endpoint modules (sample) | [G] Lemma 1.5(a), §§3–4; [B] Thm 4.7 | dimension 8 for `k≥1`, `k≠3,6`; classification of simple `K₄` modules | supported | none |
| 2.3 path rigidity (sample) | [P] §4.1 assumptions (a)–(c), Thm 4.1, Remark 4.15; [G] Thm 6.1, Remark 6.2 | three assumptions as the README lists; root-of-unity case only a remark | supported | none |
| 3.1 tensor functor (sample) | [G] Eq. (6.1), Lemma 6.3, Thm 6.4; [P] §4.11 | present with the stated content | supported | none |
| 3.2 generic (headline, sample) | `Q=1`; [G3] Thm 6.6(a); [P] Thm 4.14 | `Q=1` gives eigenvalues `1,−1,−1,1`, so `c²=1` and the category is symmetric | non-symmetric excludes `Q=1` | none |
| 3.3 regular finite (headline, sample) | [G] v1 Thm 6.4(b); [G3] Thms 5.5, 6.6 | v1: `k≥−2`; v3: `k≥1`, `k=3,6` by Lemma 1.5 | README follows v3 | none |
| 4.1 rank two (sample) | `F=[[a,1],[a,−a]]`; hexagon; twist; Gauss sum | `F²=(a²+a)·1`; hexagon entries give `λ⁵=−1`, `λ²+aλ+1=0`, `Φ₁₀(λ)=0`; twist `λ²` in the cited convention; `θ+θ⁻¹=1−d²=−nd` | F-symbols, braidings, Gauss sign right; twist inverted | R01 |
| 4.2 `k=−2` (headline, sample) | dimensions; automorphism; quantum dimensions at `Q=e^{2πie/10}` | `(2+φ)²=5+5φ`; `(2+φ)(3−φ)=5`; `1, −0.618, −1, 1.618`, sum of squares `5`; one nontrivial automorphism `Λ₂↔2Λ₁` | agree; [D] Thm 3.13 | none |
| 4.3 rank-three extension (sample) | `λ=r⁻¹`, `z=q_B−q_B⁻¹` in the BMW supplier's relation `λ⁻¹−λ=z(δ−1)`; [T] §7.2, erratum | `δ=1+(r−r⁻¹)/(q_B−q_B⁻¹)`; (R1), (R2), (D) as quoted; errors 1, 2 and Remark 0.2 as described | agree | none |
| 4.4 levels `−1,0,3,6` (sample) | ranks | `5, 1, 2, 4` | agree | none |
| 5.1 graphs (sample) | [K] Thms 5.1, 5.3, 6.10; [G] Cor. 6.7; [S] §§2–3 | present; Cor. 6.7 stated for `k≥−2`, `q²≠±1` | supported, with the README's restriction | none |
| 5.2 marked criteria | [G3] Lemma 6.7 | hypothesis: no nontrivial automorphism; conclusion `q̃²=q^{±2}` from `1/(q+q⁻¹)²` | supported | C03 |
| 5.2 `3∣k` | `k=9, 12`; [Gn] Thm 3.G2 | order 3, `Λ₁→Λ₂→3Λ₁`; order 2, `Λ₁↔2Λ₂`, `Λ₂↔4Λ₁`; exponents `(28−48)/4≡16`, `(28−120)/4≡1`; `Q′∈{Q⁴,Q⁻⁵}`, `Q′=Q` | agree after the exchange of labels | C02 |
| 5.2 `3∤k`, `−2≤k≤30` | automorphism groups; `FPdim` | order 2 at `k=−2, 1, 2, 4` with the README's maps, trivial at the other 18 levels; for `5≤k≤30`: `V` alone has its FP dimension, `|FPdim Λ₂−FPdim 2Λ₁|≥5.69` | computation reproduced; route's two conditions hold in range | none |
| 5.2 `k=1, 2, 4` | `c_X`, exponent, dimension | `64, 72, 108`; `−25≡1 (13)`, `−29≡−1 (14)`, `−39≡9 (16)`; `0.5647, 1.1099, −0.0824`; classes `3` braided at `k=2`, `2` monoidal and `4` braided at `k=4` | as stated | none |
| 5.2 `k=−2` counts | two associator models, four braided models | `3` unordered, `4` ordered; `16` ordered, `10` unordered | as stated | none |
| 5.2 pivotal uniqueness | `TauCeti.monoidalAutCharacterEquiv` at the pin | hypotheses: abelian, linear over an algebraically closed field, `IsFiniteSemisimpleCategory`, finite-dimensional `End` of simples, simple unit; no finiteness of classes | README's description correct | none |
| `exists_rankTwo_fSymbols` | any field; characteristic 2 and 5 | `det = −(a²+a) = −1`; `a=2` in `𝔽₅`; pentagon is an identity over `ℤ[a]/(a²+a−1)` | true; not closed by `simp` or `infer_instance` | none |
| `rankTwoF_involutive` | any field | entries `a²+a, 0, 0, a²+a` | true; `simp`, `rfl`, `decide`, `simp [rankTwoF, ha]` do not close it; marked a sanity check | none |
| Layer 4 headline in Lean | pinned Tau Ceti | `TauCeti.DeligneProduct` with monoidal structure present; converse of §4.1 elaborates | docstring wrong, `k=3` statable | R02 |

Earlier findings at this head: R01 (no proof for the automorphism groups at `3∤k`) repaired — "For 3∤k no cited source determines the automorphism group … Prove as a target of this section, which no cited source proves", with a route and its two conditions; R02 (F-symbol model built twice) repaired — "They are consumed here and not constructed again; this section states what is special to rank two"; R03 (BMW algebra presented twice) repaired — "is BMWAlgebras §1.1, and is consumed here … This section defines only its quotient at these parameters". C01–C03 and N01 of that review are applied, and both questions are answered in §§4.4 and 5.2.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumGroupsAtRootsOfUnity §§0.1–0.4, 3.3, 9.5 | yes, main | yes | |
| 0.2 | CubicBraidAlgebrasAndPathRigidity §5.1 | yes, open head | yes | braid action, algebra map, two-step path spaces |
| 0.3 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | |
| 1.1 | QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5 | yes, main | yes | |
| 1.2 | CubicBraidAlgebrasAndPathRigidity §5.1 | yes, open head | yes | |
| 1.2 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 1.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 2.1 | CubicBraidAlgebrasAndPathRigidity §§2.1, 2.2, 4.1–4.3, 5.1 | yes, open head | yes | |
| 2.2 | CubicBraidAlgebrasAndPathRigidity §§3.1, 3.2, 5.1 | yes, open head | yes | |
| 2.3 | CubicBraidAlgebrasAndPathRigidity §§0.2, 3.2, 4.3 | yes, open head | yes | |
| 4.1 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.1 | PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2, 5.1, 5.2 | yes, main | yes | R-symbol direction: R01 |
| 4.1 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§0.2, 1.1, 3.1 | yes, main | yes | |
| 4.1 | BraidedFusionAndModularData §§2.3, 3.1, 3.3 | yes, main | yes | |
| 4.2 | CubicBraidAlgebrasAndPathRigidity §5.2 | yes, open head | yes | |
| 4.2 | BraidedFusionAndModularData §§0.1, 0.2, 3.4 | yes; §3.4 added by this pull request | yes | |
| 4.2 | PivotalSpherical §§6.1, 6.2, 6.4 | yes, main | §6.4: on main the product and its tensor structure; braiding, twist and norms on it only as #6759 revises the section | the description names that revision and lists #6759 as a prerequisite |
| 4.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.3 | PivotalSpherical §6.4 | yes, main | yes | product with `Rep(C₂)` |
| 4.3 | CubicBraidAlgebrasAndPathRigidity §0.1 | yes, open head | yes | |
| 4.3 | BMWAlgebras §1.1 | yes, open head | yes | `δ` as the ring `Λ` forces |
| 4.4 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.4 | TemperleyLieb §§7.5, 8.1 | yes, main | yes | |
| 5.1 | SpidersAndWebs §§7.1–7.3 | yes, main | yes | |
| 5.1 | G2PolynomialRecognitionAndDeformations §§0.1, 1.1, 1.2, 3.1 | yes, open head | yes | |

- Source locators checked against the text this round: 52, in [G] v1, [G3], [Gn], [P], [B], [D], [O], [R], [T] with its erratum, [K], [S]; all resolve; two do not fit their section (C01).
- Library declarations opened at the pin: `TauCeti.FSymbols`, `TauCeti.RSymbols` (TauCeti/CategoryTheory/Monoidal/FSymbols/Defs.lean), `TauCeti.FusionBasis.existsUnique_fSymbols` (…/FSymbols/Extraction.lean), `TauCeti.FSymbols.Model` (…/FSymbols/Model.lean), `TauCeti.DeligneProduct` (TauCeti/CategoryTheory/Linear/DeligneProduct/Basic.lean, Monoidal.lean), `TauCeti.BalancedCategory` (…/Braided/Balanced/Basic.lean), `TauCeti.monoidalAutCharacterEquiv` (…/Grading/Classification.lean), `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.BraidGroup`, `TauCeti.RibbonCategory`, `TauCeti.SimpleClasses`, `TauCeti.fusionCoeff`. No quantum group beyond `U_q(sl₂)` at the pin.
- Cross-roadmap citations resolved: 26 rows above, all found.
- Dependency check: `depcheck: 105 roadmaps, 472 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; the citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations were read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean`: `sorry` the only warning (two theorems). `#check` of the four declarations: `rankTwoF`, `rankTwoF_involutive` and `exists_rankTwo_fSymbols` keep `[Field F]`; nothing lost. No change outside the two folders of the pull request. Fingerprints: no unit of this folder changes.
- Downstream use: generic reconstruction (§3.2), 5 clauses: marked ring → §0.1; ribbon, non-symmetric → Conventions; `Q` not a root of unity → §1.2; native category → §1.1 with QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4; ribbon equivalence → §§2.3, 3.1. Regular finite reconstruction (§3.3), 5 clauses: finite marked ring, `k≥1`, `k≠3,6` → §0.1; primitive `(k+12)`-th root → §1.2; negligible quotient → §1.1 with QuantumGroupsAtRootsOfUnity §§9.2–9.5; braid generation → §§2.1, 2.2; equivalence → §§2.3, 3.1. Neither is statable at the pins (no `U_q(g₂)`), as the docstring says.
- Downstream use: small-level classification (Layer 4), 5 clauses: `k=0` → §4.4; `k=3` → §4.1 with PresentationsOfMonoidalCategories §§1.1–4.2, statable at the pins (R02); `k=−2` → §4.2 with BraidedFusionAndModularData §3.4 and the product of PivotalSpherical §6.4; `k=−1, 6` → §§4.3, 4.4 with BMWAlgebras §1.1; twist of the rank-two models → §4.1 (R01).

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, OcneanuRigidity, QuantumGroupModularData, and by object BMWAlgebras; braid action, path spaces and the `k=−2` example: CubicBraidAlgebrasAndPathRigidity, cited; model of F-symbols, extraction, R-symbols: PresentationsOfMonoidalCategories, cited; BMW presentation: BMWAlgebras, cited; rank-two classification and the G₂ reconstructions: this roadmap.

Source independence: 11 passages compared with 8 sources ([G], [G3], [Gn], [P], [O], [R], [T], [D]), none shared beyond formulas and standard names; largest share G with G3 (Martirosyan–Wenzl), 34 of 82 citations; contents compared with G: independent (its §2 is the cubic supplier's, its §§3–4 are one section here, Layer 4 and the automorphism analysis of §5.2 have no counterpart in v1; the order of Layers 0–3 is forced by the `*Needs:*` lines of §§2.1, 2.3, 3.1).

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996), Gannon (2002) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005), read from its erratum; Kuperberg, Comm. Math. Phys. 180 (1996), and Rowell, J. Pure Appl. Algebra 212 (2008), from the arXiv records; no cited work is the pull request author's.

## Not verifiable

- The journal references of [Gn] (Adv. Math. 165), [O] and [D]: the texts read are the arXiv versions, which carry none; not checked at the publishers.
- The reference [14], Lemma 6.4, that [G3] cites for the braided autoequivalence at `k=12`: not opened; the README's target there was checked by the channel exponent and the dimension only.
- The exceptional tables of [B] behind Theorem 4.7 were not compared entry by entry.
- Whether the tensor-category part of the `k=−2` classification can be written against `TauCeti.DeligneProduct`: not elaborated.

Automatic checks set aside as false positives: the scan for leftover process markers matched the triple superscript of the F-symbol block `F^{XXX}_X` in §4.1, which is mathematics inside a code span.

## Source issues

- **Error** in G3 at the proof of Theorem 6.9, p. 37: the source says the fusion ring of type `G₂,k` has nontrivial automorphisms only for `k=9` and `k=12`; it should add `k=1, 2, 4`, each of order two, where the affine classification does not apply; affects a stated result.
- **Error** in G3 at Theorem 6.9, p. 36: the source says two parameters give monoidally equivalent categories only if equal or inverse, except at `k=9`; it should also except `k=4`, where the argument of its Lemma 6.8 gives `C(Q)≃C(−Q)`; affects a stated result.
- **Error** in G at Theorem 5.10 and Theorem 6.4(b), arXiv v1: the source says braid surjectivity and reconstruction hold for every type `G₂,k` with `k≥−2`; it should be `k≥1`, `k≠3,6`; affects a stated result; corrected in print at arXiv v3, Theorems 5.5 and 6.6.
- **Misprint** in G at §1.2, p. 3: the source says the dominant weights are the triples `(μ₁, μ₂, −μ₁−μ₂)` with `μᵢ≥0`; it should be `μ₁≥μ₂≥0`; affects nothing.
- **Misprint** in O at the proof of Theorem 2.1, p. 4: the source says the Gauss-sum identity is equivalent to `θ+θ⁻¹=nd`; it should be `θ+θ⁻¹=−nd`; affects nothing.
- **Error** in T at Lemma 4.4(b) and Corollary 4.9: the source states part (b) with `Θ` and the corollary for every `Θ`; it should be `Θ⁻¹`, and `Θ=±1` for the corollary; affects a stated result; corrected in print at the erratum appended to arXiv v3.

## For the human reviewers

- Section 5.2's statements at `3∤k` (automorphisms at `k=1, 2, 4`, the identification `C(Q)≃C(−Q)` at `k=4`, triviality for `k≥5`) are in no source and contradict [G3] Theorem 6.9; this review reproduced the computation for `−2≤k≤30` only.
- Both files carry an author line naming AI tools, the README's with an e-mail address (last line of the README, line 2 of `Suggested.lean`); whether roadmap files carry such a line is yours to decide.
