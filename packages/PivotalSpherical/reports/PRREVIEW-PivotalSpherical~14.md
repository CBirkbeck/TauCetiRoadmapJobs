# Review of PivotalSpherical (pull request #6759 at 833bfaf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `8cfa2e6`. The eight sentences added to 6.4 (braiding, pivotal structure, twist and ribbon property of the Deligne product, multiplicativity of squared norms and of the global dimension) were computed on examples and are true, but the braided Deligne product they construct is already a target of BraidedFusionAndModularData §0.2 on `main`, so the object has two owners: one finding (P2). Three small corrections and two format notes, none blocking; one point of process is left for a human.

## R01 (P2) — The braided Deligne product now has two owners: 6.4 here and BraidedFusionAndModularData §0.2 on `main`

An implementer of either roadmap would build the braiding on `C ⊠ D` without knowing the other plans it, and CubicBraidAlgebrasAndPathRigidity 5.2, which takes "the braiding" from 6.4, would not know which of the two it gets. The sentence added to 6.4 (line 247) reads "For braided factors, construct the braiding on simple pairs from the tensor product of their braiding morphisms … and prove naturality and both hexagons". BraidedFusionAndModularData on `main` reads, in §0.2 (README lines 65–66), "Give the braided Deligne product and the induced braided functor from two centralizing braided images as explicit targets, not presumed APIs", and in its supplier contracts (lines 303–304) "The braided Deligne refinement … constructed in 0.2 and 1.2 here". For braided fusion `C` and `D` these are the same structure (the two carriers are compared in FiniteTensorAndExactModuleCategories §0.4). The pinned Tau Ceti has neither (`TauCeti/CategoryTheory/Linear/DeligneProduct/` holds the monoidal and rigid structures only).

This roadmap cannot cite BraidedFusionAndModularData, which consumes its 6.4 and Layer 11, so the owner has to be 6.4. The smallest change: keep the sentence, say in it that the braiding is built on the split semisimple model `Mat_ (C ⊗ₖ D)`, and in the same pull request make BraidedFusionAndModularData §0.2 cite PivotalSpherical §6.4 for the braiding of the product, keeping there the functor `C ⊠ C^revBraided → Z(C)`, the functor from two centralizing images and the transport to the finite product of FiniteTensorAndExactModuleCategories §0.4; the description then names that change.

## C01 — The *Needs:* line of 6.4 does not list what the added sentences use

"*Needs:* Layer 3; Mathlib `Mat_`" (lines 254–255) was written for the category and its monoidal structure. The new sentences also use the squared norm of 6.1, the global dimension of 6.2, Mathlib's `BraidedCategory`, and the pinned `TauCeti.PivotalCategory`, `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory` (the Layer 1 and Layer 10 contracts). Neither 6.1 (needs Layer 2) nor 6.2 (needs 6.1) uses 6.4, so listing them creates no cycle. Add them, so that an implementer sees that the squared-norm sentence waits for 6.1 and 6.2 while the rest of 6.4 does not.

## C02 — The squared-norm sentence does not say for which isomorphisms, or where the product is taken

"prove that the squared norm of a simple pair is the product of the two squared norms" (lines 250–251): the squared norm of 6.1 is a function of an isomorphism `a : X ≅ Xᘁᘁ` and takes values in `End(𝟙)` of the category at hand, so the two sides live in three different rings. What is meant, and is true: for fusion `C`, `D`, simple `X`, `Y` and `a : X ≅ Xᘁᘁ`, `b : Y ≅ Yᘁᘁ`, the squared norm of `a ⊠ b` is the product of those of `a` and `b` under `End(𝟙 ⊠ 𝟙) = End(𝟙) ⊗[k] End(𝟙) ≅ k`; hence `normGlobalDim (C ⊠ D) = normGlobalDim C · normGlobalDim D`. Writing it so would do. A Check that tells it from a sum: Fibonacci ⊠ Yang–Lee has squared norms `1, φ², φ⁻², 1` and global dimension `5 = (1 + φ²)(1 + φ⁻²)`.

## C03 — "on simple pairs" and "the additive/idempotent-complete envelope" do not match the definition four lines above

By the definition in the same section, `C ⊠ D` is `Mat_ (C ⊗ₖ D)`: the objects of `C ⊗ₖ D` are all pairs, and no idempotent completion is taken. A braiding given only on simple pairs is not yet a natural transformation on `C ⊗ₖ D`. The construction that fits the definition: on every pair, `β_(X,X') ⊗ β_(Y,Y')`, natural in each variable on pure tensors of morphisms, then entrywise on `Mat_`. Replace "simple pairs" by "pairs" and "the additive/idempotent-complete envelope" by "`Mat_`".

## N01 — The added statements carry no locator

No source is given for the braiding, the ribbon structure or the multiplicativity of the global dimension. I found no stated theorem for them in [EGNO] (the braiding `c ⊠ c` is used inside the proof of Theorem 8.10.7); a clause saying that they follow from the componentwise formulas, with no source needed, would tell a reader not to look for one.

## N02 — The last added sentence is an instruction with an undefined term, and the consumer list is not extended

"Provide the actual structure instances and pair-object comparison maps … so concrete products such as two Fibonacci factors can use these interfaces directly" (lines 252–254): "pair-object comparison maps" is not defined; presumably the identities computing the braiding, twist and duality maps on `X ⊠ Y` from those of `X` and `Y`, which could be said so. `## Downstream consumers` could name CubicBraidAlgebrasAndPathRigidity (6.1, 6.2, 6.4).

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 6.4 locators (sampled) | EGNO Def. 1.11.1, Prop. 1.11.2, §4.6 | `egno` lines 1224, 1232 under marker 32; line 3956 under marker 90 | printed pp. 15 and 73 (offset −17) | Agree | None |
| 6.4 braiding `β ⊠ β` | semion ⊠ semion, `s ⊠ s`; `Vec ⊠ D` | `i · i = −1` on `(s⊠s)⊗(s⊠s)`; `1 ⊗ β_D` | hexagons hold factorwise; `Vec ⊠ D ≃ D` braiding `β_D` | True | C03 (wording) |
| 6.4 twist componentwise is balanced | pinned `BalancedCategory.twist_tensor`; semion ⊠ semion | `θ_(s⊠s) = i·i = −1`; `θ_(𝟙) = (−1)(−1)·(ββ = 1) = 1` | `(θ⊗θ) ≫ β ≫ β` factorwise | Equal | None |
| 6.4 ribbon factors give ribbon product | pinned `RibbonCategory.twist_rightDual`, `rightDual_fst`, `rightDual_snd` | `θ_((X⊠Y)ᘁ) = θ_(Xᘁ) ⊠ θ_(Yᘁ)` | `(θ_X)ᘁ ⊠ (θ_Y)ᘁ = (θ_(X⊠Y))ᘁ` | Equal | None |
| 6.4 squared norm of a simple pair | Fib ⊠ Fib; Fib ⊠ Yang–Lee; `Vec(C₂) ⊠ Vec(C₂)`; non-simple `ℂ² ⊠ 𝟙` | `τ⊠τ`: `φ⁴`; `τ⊠τ'`: `φ²·φ⁻² = 1`; `1`; depends on `a` (6.1 example: `4` or `9/2`) | products `φ²·φ²`; `1`; `1·1`; statement restricted to simple pairs | Equal on simples | C02 |
| 6.4 global dimension multiplicative | Fib ⊠ Fib; Fib ⊠ Yang–Lee; `Vec(C₂)` in char 2 ⊠ `Vec(C₂)`; `Vec ⊠ D` | `1+2φ²+φ⁴ ≈ 13.09`; `2+φ²+φ⁻² = 5`; `4 = 0`; `dim D` | `(1+φ²)² ≈ 13.09`; `(1+φ²)(1+φ⁻²) = 5`; `0·0 = 0`; `1·dim D` | Equal | None |
| 6.4 against BraidedFusionAndModularData §0.2 | braided fusion `C`, `D` | braiding on `Mat_ (C ⊗ₖ D)` built here | "braided Deligne product … explicit targets" there | Same object, two owners | R01 |

- Previous review: accepted with no finding, correction or note outstanding; nothing to repair.
- Source locators checked against the text: 3 (EGNO Definition 1.11.1, Proposition 1.11.2, §4.6); of the seeded sample only 6.4 lies in changed text, the other fourteen targets are untouched and unaffected.
- Library declarations opened at the pin: `TauCeti.BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), the rigid structure of `TauCeti/CategoryTheory/Linear/DeligneProduct/Rigid.lean`; no braided, pivotal or balanced structure on the Deligne product at the pin.
- Cross-roadmap citations: the changed section cites no other roadmap, so there is no citation table; BraidedFusionAndModularData §0.2 and FiniteTensorAndExactModuleCategories §0.4 on `main`, and CubicBraidAlgebrasAndPathRigidity 5.2 at this head, were read as consumers of 6.4.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 20 `sorry` warnings, nothing else; the file is unchanged, no `set_option`, no sorried data. No file changed outside the two folders of the pull request.
- Record against the README at the merge base: no layer, heading or declaration removed, retitled or added; 6.4 keeps its id and subject.
- Pull-request text: the description's sentence on 6.4 ("componentwise ribbon Deligne products and squared-norm multiplication") agrees with the head. Headlines: the added statements are not among the README's four headline theorems and `Suggested.lean` states nothing of 6.4, as before.

Overlap check: read BraidedFusionAndModularData, OcneanuRigidity, PresentationsOfMonoidalCategories, DistinguishedObjectsAndQuasiHopfIntegrals (and FiniteTensorAndExactModuleCategories §0.4); the braided Deligne product is shared with BraidedFusionAndModularData §0.2 (R01: owner should be 6.4 here); the split semisimple product itself is owned here and the finite product by FiniteTensorAndExactModuleCategories §0.4, as before.

Source independence: changed passages only; the 8 added lines compared with 1 source (egno §1.11, §4.6 and the proof of Theorem 8.10.7), none shared; largest share egno; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 6 is Etingof–Nikshych–Ostrik (2005, Theorem 2.3, Proposition 8.23) and Layer 10 Henriques–Penneys–Tener (2015, Proposition A.4); the product structures added to 6.4 feed the factorizability functor `C ⊠ C^rev → Z(C)` of Drinfeld–Gelaki–Nikshych–Ostrik (2010) planned in BraidedFusionAndModularData. README summary and `eno`, `hpt`, `egno`.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- The pull request extends the existing unit 6.4 of a roadmap on `main` (README lines 246–254) with new targets for another roadmap's use, instead of adding a new unit at the end of Layer 6. Whether that form is acceptable is yours to decide.
