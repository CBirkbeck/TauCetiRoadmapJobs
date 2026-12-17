# Review of FactorRigidity (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 161 changed lines since `3102341`. Checked: every declaration named on the new *In Tau Ceti* lines of 3.1, 3.2 and 4.1 and in the extended Tau Ceti supplier row exists at the pin with the statement the README gives it; every statement whose local name became prose keeps its statement and Checks; the two changed locators (Anantharaman–Popa, Definition 15.1.1, and condition (b) of Popa's (1.4.3)) agree with the texts; `Suggested.lean` elaborates with one `sorry` and its one theorem is not padding. Accepted with no finding, two small corrections and two format notes, none blocking. The weightiest remark (C01) is a claim that `main` already makes: the three II₁-factor theorems are said to be unstatable at the pins, but primeness of `L(F_n)` can be stated. Nothing is left for a human to decide.

## C01 — Primeness of `L(F_n)` is statable at the pins, so "cannot express the other three" and two docstring reasons are out of date

An implementer who trusts the module docstring will not write a headline that the pinned library can already state. The claim stands in the overview sentence this change rewrapped (README lines 19–20: "the libraries it is written against cannot express the other three") and in the `Suggested.lean` docstring, whose bullets for Layers 7 and 10 (lines 26 and 29–31) say the pins have "no group von Neumann algebra `L(Γ)` with its trace" and "no spatial tensor product of von Neumann algebras".

The pinned Tau Ceti has `TauCeti.groupVonNeumannAlgebra` and `TauCeti.groupVonNeumannTrace` (`TauCeti/Analysis/VonNeumannAlgebra/Group/Basic.lean`), `TauCeti.isFactor_groupVonNeumannAlgebra_freeGroup` (`Group/Factor.lean`), `VonNeumannAlgebra.spatialTensor` (`SpatialTensor.lean`), `VonNeumannAlgebra.IsFactor` and `VonNeumannAlgebra.IsFinite`. The primeness of 10.3, with "diffuse finite factor" written as an infinite-dimensional finite factor, elaborates against them with only the `sorry` warning:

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

The rest remains unstatable for reasons the pin does not refute: the fundamental group needs the amplification `M^t` for real `t`, Bernoulli rigidity a von Neumann crossed product, and solidity amenability of finite von Neumann algebras. The claim is `main`'s and the change only rewrapped its sentence, so it does not block. Either add the primeness statement (with its imports) and drop `L(Γ)` and the spatial tensor product from the docstring's reasons, or at least correct the two bullets and write "can express only the primeness half of the last".

## C02 — Untouched text: the *Needs* line of 4.1 (README line 441) lists §3.1 for the non-example, but the last Check uses §3.2

The last Check of 4.1 derives the failure for `ℤ²⋊SL₂(ℤ)` "by Layer 3.2", and the new *In Tau Ceti* line names `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`, which rests on Kazhdan–Margulis. The line reads "§3.1 (for the non-example)"; "§§3.1–3.2 (for the non-examples)" would be right.

## N01 — Three library names stand without their namespace

`HasHaagerupProperty G` in 4.1 (line 413) is now the library's `TauCeti.HasHaagerupProperty`, since the change removed the local definition; `isUnitary_iff_norm_map` in the *Needs* line of 3.1 (line 297) and in the Tau Ceti supplier row (line 1039) is `ContRepresentation.isUnitary_iff_norm_map` at the pin. Write them in full, or in prose.

## N02 — Untouched text: 1.1 (README line 90) has no Check of its normalisation

One that would pin it: on `L²(M)` with `ξ = 1̂`, `R_ξ` is the identity and `φ_ξ = id_M`.

## The previous review

The previous review read this same head and had no finding. Its C01, C02, N01 and N02 are not repaired (the head is unchanged) and are C01, C02, N01 and N02 above; none blocks.

## Verified sound

**Supplier citations of the changed sections** (each cited roadmap read on `main`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | AmenableGroups Layers 1–3 | Layer 1 (means), §2.4 (discrete characterisation and change of topology), §3.5 (free group on two generators) | yes | agrees with the reworded contract row |
| 3.3 | CStarAlgebras Layer 4 | §4.1, Kadison–Schwarz for unital 2-positive maps | yes | subunital form through 4.2, as the line says |
| 3.4 | VonNeumannAlgebras Layers 8, 12 | bold label `V8.BernoulliArbitraryDiscrete` in Layer 8; Layer 12 ultraproducts and central sequences | yes | |
| 3.4 | OperatorAlgebraDynamics §D2 | D2, regular representation and amenability criterion | yes | |
| 3.4 | AmenableGroups Layer 5 | §§5.1–5.5, Følner sets and Følner's theorem | yes | |
| 3.4 | ClassicalErgodicTheory §0.9 | §0.9 Standard probability spaces | yes | |
| 8.1 | VonNeumannAlgebras Layer 2 | Layer 2: self-adjoint logarithm of a unitary, tensors | yes | |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 3.1 almost invariant vectors vs `ContRepresentation.HasAlmostInvariantVectors` | `H = 0`; `λ` on `ℓ²(ℤ)`, `ξ_n = n^(-1/2)1_[0,n)` | no unit vector: false both sides; `‖λ(1)ξ_n−ξ_n‖ = (2/n)^(1/2) → 0`: true | prose equals body `∀ F ε>0, ∃ ‖v‖=1, ∀ g∈F, ‖ρ g v−v‖<ε` |
| 3.1 relative (T) vs `Subgroup.RelativePropertyT` | `Λ = ⊥`; `Γ = Λ = ℤ`; finite `Γ` | true (any unit vector); false (regular representation, no invariant vector in `ℓ²(ℤ)`); true (mean of `ξ` has norm `> 1−ε`) | body: unitary, almost invariant ⇒ nonzero vector in invariants of the restriction to `Λ`; three reworded Checks true |
| 3.1 column action vs `TauCeti.slTwoAction` | `g = [[1,1],[0,1]]` | `slTwoAction_upper`: `(x,y) ↦ (x+ny, y)`; `(0,1) ↦ (1,1)`, `(1,0) ↦ (1,0)`; row form `(0,1) ↦ (0,1)` | Check true |
| 3.2 vs `TauCeti.relativePropertyT_inl_slTwo` | elaborated type; axioms | `SemidirectProduct.inl.range.RelativePropertyT`; `propext, Classical.choice, Quot.sound` only | proved at the pin |
| 3.2 Burger vs `Subgroup.relativePropertyT_inl_of_not_amenable` | `G = SL₂(ℤ)`; `G = ⊥`; topology | nonamenable: (T) holds; amenable: `(ℤ², ℤ²)` lacks (T); `DiscreteTopology ↥G` found by instance search | "for the discrete topology of `G`" correct |
| 3.2 second Check vs `not_relativePropertyT_inl_range_transvectionHom` | `i ≠ j` in `Fin 2` | `(0,1)` upper unipotent, `(1,0)` lower | "upper and the lower" correct |
| 3.3 bullet, Prop. 14.2.7 | `Λ = Γ = ℤ`; `ℤ² ≤ ℤ²⋊SL₂(ℤ)` | both sides fail; both sides hold (Example 14.2.8) | source states the equivalence (i) ⇔ (ii) |
| 3.4 locator Definition 15.1.1 | condition (i) vs the README's inequality | `max_F‖πξ−ξ‖ ≥ c‖ξ‖` ⇒ `‖ξ‖² ≤ c⁻²Σ`; `Σ ≤ \|F\|·max²` gives the converse | 15.1.1 defines gap as no weak containment; 15.1.4 is the spectral criterion, so the new locator is the right one |
| 4.1 positive definite vs kernel `PosSemidef` | `ℤ/2`: `φ = (1,−1)`; `φ = (1,2)` | `[[1,−1],[−1,1]]`: eigenvalues `0, 2`, sum `\|c₀−c₁\|²`; `[[1,2],[2,1]]`, `c = (1,−1)`: `−2` on both | agree |
| 4.1 `of_forall_finset_subset` paraphrase | Lean type | subgroups `H i` with the property, every finite `s ⊆ H i` for some `i` ⇒ `G` has it | faithful |
| 4.1 `not_hasHaagerupProperty_of_relativePropertyT_top` | finite `Γ`; infinite (T) group | finite: both hold, excluded by `[Infinite Γ]`; infinite: fails | "infinite group with property (T)" correct |
| 8.1 condition (b) of (1.4.3) | popa-strong-rigidity-i line 416 | source: weak closure of the span of `Nα₁(N)` is `Ñ`; README: span of `Mα_1(M)` weakly dense in `M̃` | same condition; (c) at line 417 matches the trace identity |
| Lean `hasHaagerupProperty_freeGroup` | `ι = Empty`; uncountable `ι`; one-tactic probes | trivial group, `φ = 1`; finite `S`, `FreeGroup S ↪ FreeGroup ι`, then the finite-subset criterion; `exact` library theorem fails (needs `Countable ι`), `simp` no progress, `infer_instance` not a class | true, not padding |
| Overview "Tau Ceti proves the first" | pin | both theorems of 3.2 at the pin; every-rank Haagerup absent (countable only) | true |
| Overview "cannot express the other three" | primeness probe | elaborates on `groupVonNeumannAlgebra`, `spatialTensor`, `IsFactor`, `IsFinite` with `sorry` only | out of date for primeness: C01 |

Downstream use: review of a change, not run in full. ExpanderGraphs (its 3.1-and-3.2 citations for property (T) and `(ℤ²⋊SL₂(ℤ), ℤ²)`) and AmenableTracesOnCStarAlgebras (§2.2, untouched) still resolve; ExpanderGraphs writes `RelativePropertyT (⊤ : Subgroup Γ)`, which 3.1 still names through `Subgroup.RelativePropertyT`.

- Source locators checked against the text: 10 (Anantharaman–Popa Def. 14.1.1, Prop. 14.1.2, Prop. 14.2.7, Ex. 14.2.8, Def. 15.1.1, Rem. 15.1.2, Cor. 15.1.4, Def. 16.1.1, Ex. 16.1.2; Popa, Strong rigidity I, (1.4.3)(a)–(c)). Sampled targets 3.2, 3.3, 4.1 and 8.1 fall in changed passages; the other sampled targets are untouched and unaffected.
- Library declarations opened at the pin: 19, each by `#check` or `#print` in a scratch file (the eleven names of the new *In Tau Ceti* lines, `ContRepresentation.isUnitary_iff_norm_map`, `TauCeti.Amenable`, `Matrix.SpecialLinearGroup.transvectionHom`, `TauCeti.slTwoAction_upper`, and the four von Neumann carriers of C01); every module of the Tau Ceti row exists.
- Cross-roadmap citations resolved: the 7 rows above and the 2 consumers.
- Record audit: 10 layers at the merge base and at the head, no heading removed or added, no item removed; five local names became prose with their statements kept; the two proved theorems left `Suggested.lean` and the README keeps their statements with the declarations named.
- Pull request text: the FactorRigidity row of the description and the sentence on the one conflicting table row agree with the diff (the AmenableGroups row reworded, `main`'s ClassicalErgodicTheory row kept); the description names the other pull request that changes this folder. Nothing changes outside the ten roadmap folders of the pull request.
- Overlap check: read Subfactors, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras and ExpanderGraphs; relative property (T) and the Haagerup property of groups are owned here and consumed by ExpanderGraphs, `TauCeti.Amenable` is the library's; nothing shared.
- Dependency check: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks all passed (the bare `import Mathlib` is form only). `lake env lean` on `Suggested.lean`: one `declaration uses 'sorry'` (line 45), nothing else; elaborated type `∀ ι, TauCeti.HasHaagerupProperty (FreeGroup ι)`; no `set_option`, no sorry'd data.

Source independence: changed passages only; 7 changed passages (the 3.1 definitions and first bullet, the 3.2 statement, the 3.3 bullet, the 3.4 sentence, the 4.1 definition, the 8.1 sentence) compared with 2 sources (anantharaman-popa-ii1, popa-strong-rigidity-i), none shared beyond formulas and the short definition of relative property (T); largest share Anantharaman–Popa; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7 and 9 are Popa's computation of the fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, 2006), resting on Gaboriau's cost (2000); Layer 10 is solidity and primeness of `L(F_n)` (Anantharaman–Popa, Chapter 19). Rests on the README's references and the texts read.

Scope: mainstream mathematics — Popa, Strong rigidity I, Invent. Math. 165 (2006) 369–408, and Gaboriau, Invent. Math. 139 (2000) 41–98, verified by the previous review from their Crossref records; Popa, Strong rigidity II, Invent. Math. 165 (2006), as the README states. The change adds no section, target or source.

## Not verifiable

- Popa, Strong rigidity I was read in arXiv v13; its numbering (1.4.3) was not compared with the published Invent. Math. version, which is paywalled.
- Anantharaman–Popa was read as the draft on Popa's own page; printed pages are those of the draft.

Automatic checks set aside as false positives: the lead that `V8.BernoulliArbitraryDiscrete` (3.4) is a Lean name found nowhere; it is a bold label of the VonNeumannAlgebras README, not a declaration.

## Source issues

- **Misprint** in anantharaman-popa-ii1 at Examples 16.1.2, p. 273: the source says condition (b) of conditional negative definiteness asks the double sum over real coefficients summing to zero to equal 0; it should be `≤ 0`; affects nothing.

## For the human reviewers

- none
