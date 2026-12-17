# Review of FactorRigidity (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 161 changed lines since `3102341`. The new *In Tau Ceti* lines of 3.1, 3.2 and 4.1 and the extended Tau Ceti supplier row name declarations that exist at the pin and say what they say. Every statement whose name became prose keeps its statement and Checks. The two changed locators (Anantharaman–Popa, Definition 15.1.1, and condition (b) of Popa's (1.4.3)) are right against the texts. `Suggested.lean` elaborates with one `sorry` and is not padding. Accepted with no finding, two small corrections and two format notes, none blocking. The heaviest point (C01) is a claim that predates this pull request: it says the three II₁-factor theorems cannot be stated at the pins, but primeness of `L(F_n)` can be. Nothing is left for a human to decide.

## C01 — The claim that the pins cannot express the three II₁-factor theorems is out of date: primeness of `L(F_n)` is statable with no new definition

An implementer who believes the module docstring will not write a headline that the pinned library can already state. The claim appears in three places:

- the overview sentence this change rewrote (README lines 19–20): "the libraries it is written against cannot express the other three";
- the new opening of the `Suggested.lean` docstring (lines 12–14), which says the file states every headline that is statable at the pins and not proved there;
- the docstring bullets for Layers 7 and 10 (lines 26 and 29–31), which give as reasons that the pins have "no group von Neumann algebra `L(Γ)` with its trace" and "no spatial tensor product of von Neumann algebras".

The pinned Tau Ceti has all three of these carriers: `TauCeti.groupVonNeumannAlgebra` with its trace `TauCeti.groupVonNeumannTrace` (`TauCeti/Analysis/VonNeumannAlgebra/Group/Basic.lean`), the factor theorem `TauCeti.isFactor_groupVonNeumannAlgebra_freeGroup`, and `VonNeumannAlgebra.spatialTensor` (`TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`), alongside `VonNeumannAlgebra.IsFactor` and `VonNeumannAlgebra.IsFinite`. A scratch statement elaborates against these modules with only the `sorry` warning. It is primeness as 10.1 states it, with "diffuse" read as infinite-dimensional, which is equivalent for a finite factor:

```lean
theorem prime (α : Type) [Nontrivial α]
    [MeasurableSpace (FreeGroup α)] [DiscreteMeasurableSpace (FreeGroup α)]
    {E F : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]
    (M₁ : VonNeumannAlgebra E) (M₂ : VonNeumannAlgebra F)
    (h₁ : M₁.IsFactor) (h₂ : M₂.IsFactor) (f₁ : M₁.IsFinite) (f₂ : M₂.IsFinite)
    (d₁ : ¬ FiniteDimensional ℂ M₁) (d₂ : ¬ FiniteDimensional ℂ M₂) :
    IsEmpty (TauCeti.groupVonNeumannAlgebra (FreeGroup α) ≃⋆ₐ[ℂ]
      VonNeumannAlgebra.spatialTensor (M₁ : Set (E →L[ℂ] E)) (M₂ : Set (F →L[ℂ] F))) := sorry
```

Two of the three theorems are still not statable, for reasons the pin does not refute:

- `F(L(ℤ²⋊F_n)) = {1}` still lacks the amplification `M^t` for real `t`. The pin has only the integer matrix amplification `StarSubalgebra.piLpMatrix`.
- Bernoulli rigidity still lacks a von Neumann crossed product. The pin's crossed products are of C*-algebras.
- Solidity still lacks amenability of finite von Neumann algebras.

The same claim stands on `main`, and this change only rewrapped the sentence that carries it, so it does not block. Two repairs would work:

- Add the primeness statement to `Suggested.lean` with `sorry` (with its two imports), and drop `L(Γ)` and the spatial tensor product from the docstring's reasons.
- Or, at least, correct the reasons in the two bullets and soften "cannot express the other three" to "can express only the primeness half of the last".

## C02 — Untouched text: the *Needs* line of 4.1 lists §3.1 for the non-example, but the last Check uses §3.2

The last Check of 4.1 derives the failure for `ℤ²⋊SL₂(ℤ)` "by Layer 3.2". The new *In Tau Ceti* line names `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`, whose proof uses Kazhdan–Margulis. The *Needs* line (README line 441) reads "§3.1 (for the non-example)". Write "§§3.1–3.2 (for the non-examples)".

## N01 — Three library names appear without their namespace

The library names are `HasHaagerupProperty G` in 4.1 (line 413), and `isUnitary_iff_norm_map` in the *Needs* line of 3.1 (line 297) and the Tau Ceti supplier row (line 1039). Since this change removed the local definition, the first is `TauCeti.HasHaagerupProperty`. The pinned name of the second is `ContRepresentation.isUnitary_iff_norm_map`. Write them in full, or in prose, so that each reads as the library declaration it is.

## N02 — Untouched text: 1.1 still has no Check of its normalisation

This was carried by the two previous reviews. One Check that would pin the normalisation: on `L²(M)` with `ξ = 1̂`, `R_ξ` is the identity and `φ_ξ = id_M`.

## The previous review

The previous review (of the same FactorRigidity changes on the part pull request) had no finding.

- **Its C01** (that pull request's description omitted a merge conflict): superseded. The description here is a new one and is accurate for this folder.
- **Its C02** (the relative property (T) theorems proved at the pin): repaired.
  - 3.1 has "*In Tau Ceti:* `ContRepresentation.HasAlmostInvariantVectors`, `Subgroup.RelativePropertyT`, `TauCeti.slTwoAction`".
  - 3.2 names `TauCeti.relativePropertyT_inl_slTwo`, `Subgroup.relativePropertyT_inl_of_not_amenable` and `TauCeti.not_relativePropertyT_inl_range_transvectionHom`.
  - 4.1 names the two Haagerup non-examples.
  - The Tau Ceti row names their modules.
  - Both theorems have left `Suggested.lean`, and the README keeps their statements.
- **Its N01**: not repaired. It is N01 above.
- **Its N02**: not repaired, in untouched text. It is N02 above.

## Verified sound

**Supplier citations of the changed sections** (all on `main` at `7b4b437`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | AmenableGroups Layers 1–3 | Layer 1 (means, `TauCeti.Amenable`), §2.4 (discrete characterisation), §3.5 (`F₂`) | yes | matches the reworded contract row |
| 3.3 | CStarAlgebras Layer 4 | §4.1, Kadison–Schwarz for unital 2-positive maps | yes | subunital form via 4.2, as written |
| 3.4 | VonNeumannAlgebras Layers 8, 12 | `V8.BernoulliArbitraryDiscrete` (a bold label of that README); Layer 12 ultraproducts, central sequences | yes | |
| 3.4 | OperatorAlgebraDynamics §D2 | D2, regular representations and amenability | yes | |
| 3.4 | AmenableGroups Layer 5 | §§5.1–5.5, Følner sets and Følner's theorem | yes | |
| 3.4 | ClassicalErgodicTheory §0.9 | standard probability spaces | yes | |
| 8.1 | VonNeumannAlgebras Layer 2 | self-adjoint logarithm of a unitary, spatial tensor product | yes | |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 3.1 almost invariant vectors ↔ `ContRepresentation.HasAlmostInvariantVectors` | `H = 0`; `λ` on `ℓ²(ℤ)`, `ξ_n = n^(-1/2)1_[0,n)` | no unit vector, false on both sides; `‖λ(1)ξ_n−ξ_n‖ = (2/n)^(1/2) → 0`, true | prose = Lean body (`∀ F ε>0, ∃ ‖v‖=1, ∀ g∈F, ‖ρ g v−v‖<ε`) |
| 3.1 relative (T) ↔ `Subgroup.RelativePropertyT` | `Λ = ⊥`; `Γ = ℤ`, `Λ = ⊤`; finite `Γ` | true (`relativePropertyT_bot`); false (regular representation); true (`relativePropertyT_top_of_finite`, mean of `ξ` within `ε<1`) | agrees with the three reworded Checks |
| 3.1 column action ↔ `TauCeti.slTwoAction` | `g = [[1,1],[0,1]]` | `slTwoAction_upper`: `(x,y) ↦ (x+y, y)`, so `(0,1)↦(1,1)`, `(1,0)↦(1,0)`; row form gives `(0,1)↦(0,1)`, `(1,0)↦(1,1)` | Check true |
| 3.2 Kazhdan–Margulis ↔ `TauCeti.relativePropertyT_inl_slTwo` | elaborated type | `(inl (φ := slTwoAction)).range.RelativePropertyT.{u}`, every `u` | matches |
| 3.2 Burger ↔ `Subgroup.relativePropertyT_inl_of_not_amenable` | `G = SL₂(ℤ)`; `G = ⊥`; topology on `G` | nonamenable, (T) holds; amenable, pair `(ℤ²,ℤ²)` lacks (T); `DiscreteTopology G` found by `infer_instance` | "discrete topology of `G`" correct |
| 3.2 second Check ↔ `not_relativePropertyT_inl_range_transvectionHom` | `(i,j) = (0,1)`, `c = 5` | `transvectionHom` gives `[[1,5],[0,1]]` (checked in Lean); `(1,0)` gives lower | "upper and lower unipotent" correct |
| 3.2 discrete amenability ↔ `TauCeti.Amenable` | discrete `G` | `TauCeti.Amenable`: left-invariant mean on `UCB G`; `UCB G = ℓ∞(G)` when discrete | third Check true |
| 3.3 bullet, Prop. 14.2.7 | `Λ = Γ = ℤ`; `ℤ² ≤ ℤ²⋊SL₂(ℤ)` | `ℤ` and `L(ℤ)` both lack (T) (3.3 Check 2); pair and inclusion both rigid (3.3 Check 3) | consistent; locator states the iff |
| 3.4 locator Definition 15.1.1 | inequality vs (i) of the definition | `max_F‖πξ−ξ‖ ≥ c‖ξ‖` gives `‖ξ‖² ≤ c⁻²Σ`; `Σ ≤ \|F\|max²` gives the converse | right: 15.1.1 defines gap as no weak containment; Cor. 15.1.4 is the spectral criterion |
| 4.1 positive definite ↔ kernel `PosSemidef` | `ℤ/2`: `φ = (1,−1)`; `φ = (1,2)` | kernel `[[1,−1],[−1,1]]` eigenvalues `0,2`, sum `\|c₀−c₁\|² ≥ 0`; `[[1,2],[2,1]]`, `c=(1,−1)` gives `−2` on both | agree (Hermitian part forced over `ℂ`) |
| 4.1 `of_forall_finset_subset` paraphrase | Lean type | family `H i` with the property, every finite `s ⊆ H i` for some `i` ⇒ `G` has it | paraphrase faithful |
| 4.1 `not_hasHaagerupProperty_of_relativePropertyT_top` | finite `Γ`; `SL₃(ℤ)` | finite: (T) and Haagerup both hold, excluded by `[Infinite Γ]`; infinite (T) group fails | "infinite group with property (T)" correct |
| 8.1 condition (b) of (1.4.3) | Popa I line 416 | source: weak closure of span of `Nα₁(N)` is `Ñ`; README: span of `Mα_1(M)` weakly dense in `M̃` | same condition |
| Lean `hasHaagerupProperty_freeGroup` (every rank) | `ι = Empty`; `ι = ℝ`; one-tactic probes | trivial group, `φ = 1`; finite `S ⊂ ℝ`, injective `FreeGroup S → FreeGroup ℝ`, then `of_forall_finset_subset`; `exact` countable fails (`Countable ι`), `simp` no progress, `infer_instance` not a class | true; not padding |
| Overview "Tau Ceti proves the first" | pin | Burger and Kazhdan–Margulis at the pin; every-rank Haagerup absent (only `[Countable ι]`) | true |
| Overview "cannot express the other three", docstring reasons | primeness probe at the pin | statement on `groupVonNeumannAlgebra`, `spatialTensor`, `IsFactor`, `IsFinite` elaborates with `sorry` only | out of date for primeness: C01 |

Downstream use: review of a change, so not run in full. The one consumer of the changed sections is ExpanderGraphs (its 8.2 uses FactorRigidity 3.1 and 3.2 for `(ℤ²⋊SL₂(ℤ), ℤ²)`). It still resolves: 3.2 keeps the statement and names `TauCeti.relativePropertyT_inl_slTwo`. No roadmap names the eight Lean declarations removed from `Suggested.lean`.

- **Source locators checked against the text:** 10 in the changed passages.
  - Anantharaman–Popa: Def. 14.1.1 and Prop. 14.1.2 (p. 241); Prop. 14.2.7 and Ex. 14.2.8 (p. 245); Def. 15.1.1 (pp. 257–258); Rem. 15.1.2 (p. 258); Cor. 15.1.4 (p. 259); Def. 16.1.1 and Ex. 16.1.2 (p. 273).
  - Popa, Strong rigidity I: (1.4.3) (a)–(c).
  - Seeded-sample targets 3.1, 3.3, 3.4, 4.1 and 8.1 fall in changed passages. The other sampled targets are untouched and unaffected.
- **Library declarations opened at the pin:** 22 (`TauCeti/GroupTheory/PropertyT/{Basic,SpecialLinear}.lean`, `TauCeti/GroupTheory/HaagerupProperty/{Basic,FreeGroup,DirectedUnion,PropertyT}.lean`, `TauCeti/RepresentationTheory/Continuous/AlmostInvariant.lean`, `TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/{Action,Transvection}.lean`, `TauCeti/GroupTheory/Amenable/Basic.lean`, `TauCeti/Analysis/VonNeumannAlgebra/{Group/Basic,Group/Factor,SpatialTensor,MatrixAmplification,Factor,Finite}.lean`, Mathlib `Matrix.PosSemidef`). Every name on the new *In Tau Ceti* lines elaborates (`#check`); every module in the Tau Ceti row exists.
- **Cross-roadmap citations resolved:** 7 rows above, plus ExpanderGraphs' citation of 3.1–3.2.
- **Record audit:**
  - Merge base and head have the same 10 layers and 65 headings, 150 bullets and 26 Checks blocks; no section tag is changed.
  - No item was removed. The names `HasAlmostInvariantVectors`, `RelativePropertyT`, `slTwoAction`, `IsAmenableDiscrete` and `IsPositiveDefinite` became prose with the statements kept.
  - The two proved theorems left `Suggested.lean` as the record rule asks.
- **Pull request text against the head:**
  - The FactorRigidity row of the description agrees with the change.
  - This head's FactorRigidity `Suggested.lean` equals the part pull request's. Its README differs from the part's only by the ClassicalErgodicTheory lines `main` gained, including the added table row next to the reworded AmenableGroups row, as the description says.
  - The FactorRigidity commit is the twelfth of twelve.
- **Overlap check:** read Subfactors, VonNeumannAlgebras and AmenableTracesOnCStarAlgebras, and ExpanderGraphs, the only other roadmap on `main` or in an open pull request that names relative property (T) or the Haagerup property.
  - Property (T) and the Haagerup property of groups are owned here (Layers 3–4) and consumed by ExpanderGraphs.
  - `TauCeti.Amenable` is the library's, consumed by AmenableGroups, AmenableTracesOnCStarAlgebras and this roadmap.
  - Nothing is shared. The other open pull request changing this folder (the part pull request) is superseded by this one; the third, which touches core-roadmap marks, merges cleanly.
- **Dependency check:** `depcheck: 42 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Nothing changes outside the pull request's ten roadmap folders.
- **Automatic checks and elaboration:**
  - The automatic checks all passed; the bare `import Mathlib` is form only.
  - `lake env lean` on `Suggested.lean` gives one `declaration uses 'sorry'` (line 45) and nothing else.
  - The elaborated type is `∀ ι, TauCeti.HasHaagerupProperty (FreeGroup ι)`.
  - There is no `set_option` and no sorry'd data.

Source independence: changed passages only. 7 changed passages (the 3.1 definitions and first bullet, the 3.2 statement, the 3.3 bullet, the 3.4 sentence, the 4.1 definition, the 8.1 sentence) were compared with 2 sources (anantharaman-popa-ii1, popa-strong-rigidity-i). Nothing is shared beyond formulas and the dozen-word definition of relative property (T). The largest share is Anantharaman–Popa, 35 of about 52 source citations by name. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 7 and 9 are Popa's computation of the fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, 2006), resting on Gaboriau's cost (2000); Layer 10 is solidity and primeness of `L(F_n)` (Anantharaman–Popa, Chapter 19). This rests on the README's references and the texts read.

Scope: mainstream mathematics — Popa, Strong rigidity I, Invent. Math. 165 (2006) 369–408, and Gaboriau, Invent. Math. 139 (2000) 41–98, verified from their Crossref records; Popa, Strong rigidity II, Invent. Math. 165 (2006), as the README states. The change adds no section, target or source.

## Not verifiable

- Popa, Strong rigidity I was read in arXiv v13 (2005). Its equation numbering (1.4.3) was not compared with the published Invent. Math. version, which is paywalled.
- Anantharaman–Popa was read as the draft on Popa's own page. It is not a published book, so printed pages are those of the draft.

Automatic checks set aside as false positives: the citation scanner's lead that `V8.BernoulliArbitraryDiscrete` (3.4, line 366) is a Lean name found nowhere; it is a bold label of the VonNeumannAlgebras README, not a declaration.

## Source issues

- **Misprint** in anantharaman-popa-ii1 at Examples 16.1.2, p. 273: the source says condition (b) of conditional negative definiteness requires the double sum `Σ cᵢcⱼψ(gᵢ⁻¹gⱼ)` over coefficients summing to zero to equal 0; it should be `≤ 0`; affects nothing.

## For the human reviewers

- none
