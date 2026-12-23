# Review of PivotalSpherical (pull request #6759 at fe5cf37)

**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `833bfaf`: accepted. The one finding of the previous review (two owners of the braided Deligne product) is repaired, since 6.4 now states that it owns the braiding on `Mat_ (C ⊗ₖ D)` and BraidedFusionAndModularData §0.2 consumes it; the three small corrections and two format notes are repaired too, and the rewritten statements and the new Check were recomputed and are true. One small correction and one format note, neither blocking; one point of process is left for a human.

## C01 — The parenthesis on the first *Needs:* line of 6.4 names a layer the README does not have and reads as a need for Layer 10

"*Needs:* … `TauCeti.RibbonCategory` (Layer 1 and Layer 10 contracts)" (README line 257). A *Needs:* paragraph is read as prerequisites only, sentence by sentence. The README has no heading `Layer 1` (its layers begin at Layer 2; "Layer 1" is only a label in the supplier contracts, line 858), and "Layer 10" there can be read as this roadmap's Layer 10, whose one section 10.1 (the spherical-to-ribbon converse) the componentwise structures of 6.4 do not use. No cycle arises (Layer 10 needs Layer 2 only), so nothing breaks, but an implementer could take 6.4 to wait for 10.1. The three declarations named on the line already say what is needed: dropping the parenthesis, or moving it after the paragraph as "these are the pivotal and the balanced/ribbon declarations of the supplier contracts", would do.

## N01 — The ownership sentence of 6.4 stands in the layer text

"This section owns the braiding on this model; consumers construct their centralizing-image functors and transport this structure" (line 251) is ownership bookkeeping between two targets. It is true and it is what settles the earlier double ownership; it would read more naturally as a bullet of `## Scope and ownership`, with 6.4 keeping the mathematics only.

## Previous findings

- R01 — repaired: 6.4 "This section owns the braiding on this model"; BraidedFusionAndModularData §0.2 now reads "Consume the braiding on the split semisimple Deligne model from PivotalSpherical §6.4, transport it to the finite Deligne product"; the description names both changes.
- C01 — repaired: two *Needs:* lines, the first with `BraidedCategory`, `TauCeti.PivotalCategory`, `TauCeti.BalancedCategory`, `TauCeti.RibbonCategory`, the second "Layer 3; 6.1, 6.2; Mathlib `Mat_`" (its parenthesis: C01 above).
- C02 — repaired: "For fusion `C`, `D`, simple `X`, `Y` and isomorphisms `a : X ≅ Xᘁᘁ`, `b : Y ≅ Yᘁᘁ` … the squared norm of the induced `a ⊠ b` is the product", with the identification of `End(𝟙 ⊠ 𝟙)` and the Fibonacci ⊠ Yang–Lee Check.
- C03 — repaired: "construct the braiding on every pair in `C ⊗ₖ D` … extend it linearly and entrywise to the split semisimple model `Mat_ (C ⊗ₖ D)`".
- N01 — repaired: "they are componentwise computations, not a separately cited product theorem", with [ENO] §2 for the squared-norm definition.
- N02 — repaired: the instruction is replaced by "Give identities computing the braiding, twist, evaluation and coevaluation on `X ⊠ Y` from those on `X` and `Y`"; `## Downstream consumers` names CubicBraidAlgebrasAndPathRigidity §5.2.

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 6.4 braiding on every pair, entrywise on `Mat_` | semion ⊠ semion at `s ⊠ s`; `Vec ⊠ D`; a non-simple pair `(X⊕X', Y)` | `β⊗β = i·i = −1`; `1 ⊗ β_D`; block matrix of `β_(X,·)⊗β_(Y,·)` | hexagons hold factorwise (`(−1)·(−1) = 1` on `(s⊠s)^⊗3` both ways); `β_D`; naturality is `k`-bilinear, so extends from pure tensors | True | None |
| 6.4 pivotal structure and twist componentwise; ribbon | semion ⊠ semion; pinned `BalancedCategory`, `RibbonCategory` | `θ_(s⊠s) = i·i = −1`; `θ_((s⊠s)⊗(s⊠s)) = θ_𝟙 = 1` | `(θ⊗θ)·β² = (−1)(−1)·(−1)² = 1`; `θ_(Xᘁ⊠Yᘁ) = (θ_X)ᘁ ⊠ (θ_Y)ᘁ` | Equal | None |
| 6.4 squared norm of `a ⊠ b` | Fib ⊠ Fib `τ⊠τ`; Fib ⊠ Yang–Lee `τ⊠τ'`; `Vec(C₂)⊠Vec(C₂)`; sum instead of product | `φ⁴ = 3φ+2`; `1`; `1`; wrong model gives `φ²+φ⁻² = 3` | `φ²·φ² = (φ+1)²= 3φ+2`; `φ²·φ⁻² = 1`; `1·1`; Check value `1` | Equal; sum excluded by the Check | None |
| 6.4 `normGlobalDim (C ⊠ D)` | Fib ⊠ Fib; Fib ⊠ Yang–Lee; `Vec(C₂)` in char 2 twice; `Vec ⊠ D` | `1+2φ²+φ⁴ = 5φ+5`; `2+φ²+φ⁻²`; `4 = 0`; `dim D` | `(2+φ)² = 5φ+5`; `(1+φ²)(1+φ⁻²)`; `0·0`; `1·dim D` | Equal | None |
| 6.4 Check, Fibonacci ⊠ Yang–Lee | `φ² = φ+1`, `φ⁻² = 2−φ` | norms `1·1, φ²·1, 1·φ⁻², φ²·φ⁻²` = `1, φ², φ⁻², 1`; sum `2+(φ+1)+(2−φ) = 5` | `(1+φ²)(1+φ⁻²) = 2+φ²+φ⁻² = 5`; Summary: Yang–Lee dimension `1+φ⁻²` | True, agrees with the Summary | None |
| 6.4 *Needs:* lines | section graph | 6.4 → 6.1, 6.2, Layer 3; 6.2 → 6.1 → Layer 2 | nothing among them needs 6.4 | No cycle | C01 (parenthesis) |

The rows of the previous review for the untouched statements stand as in the previous review, of `833bfaf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new bullet) | CubicBraidAlgebrasAndPathRigidity §5.2 | yes, at this head (added by this pull request) | a consumer, not a supplier: its *Needs:* reads "PivotalSpherical §§6.1, 6.2, 6.4" | the *Needs:* lines of the changed 6.4 cite no other roadmap |

- Source locators checked against the text: [ENO] §2 for the squared-norm definition (`eno` lines 154–180, §2.1); the [EGNO] locators of 6.4 are unchanged. Of the seeded sample only 6.4's neighbourhood changed; the fifteen sampled targets are untouched and unaffected.
- Library declarations opened at the pin: `TauCeti.PivotalCategory` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean`), `TauCeti.BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`); `TauCeti/CategoryTheory/Linear/DeligneProduct/` still has no braided, pivotal or balanced structure, so nothing is restated.
- Cross-roadmap: BraidedFusionAndModularData §0.2 and its supplier contract at this head (no remaining claim to construct the braiding of the product), CubicBraidAlgebrasAndPathRigidity §5.2 and its `From PivotalSpherical` contract at this head.
- Dependency check: `depcheck: 102 roadmaps, 439 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 20 `sorry` warnings, nothing else; the file is unchanged since `833bfaf`, no `set_option`. No change outside the pull request's three folders and its fingerprint record.
- Record against the README at the merge base: no layer, heading or declaration removed, retitled or added; 6.4 keeps its id and subject. Fingerprints: `PivotalSpherical.6.4` recorded `strengthened`, which is right (new braided, ribbon and squared-norm targets).
- Pull-request text: "Pivotal owns the braiding on the split semisimple Mat model and its componentwise pivotal/ribbon structures. Braided consumes that structure" and "Pivotal §6.4 is strengthened relative to main" agree with the head; nothing of this folder is left unstated.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData, OcneanuRigidity, PresentationsOfMonoidalCategories, DistinguishedObjectsAndQuasiHopfIntegrals; the braiding of the split semisimple Deligne product is owned by 6.4 here and consumed by BraidedFusionAndModularData §0.2 (single owner now); the finite product stays with FiniteTensorAndExactModuleCategories §0.4.

Source independence: changed passages only; 3 passages compared with 2 sources (egno §1.11 and §4.6, eno §2.1), none shared; largest share egno; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 6 is Etingof–Nikshych–Ostrik (2005, Theorem 2.3, Proposition 8.23) and Layer 10 Henriques–Penneys–Tener (2015, Proposition A.4); the product structures added to 6.4 feed the factorizability functor `C ⊠ C^rev → Z(C)` of Drinfeld–Gelaki–Nikshych–Ostrik (2010) planned in BraidedFusionAndModularData. README summary and `eno`, `hpt`, `egno`.

Scope: mainstream mathematics — tensor categories; headlines in Etingof–Nikshych–Ostrik, Ann. of Math. 162 (2005) 581–642 (journal page), Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys and Monographs 205 (2015, title page), Henriques–Penneys–Tener, Doc. Math. 21 (2016, arXiv journal reference); no source by the pull request's author; the change repairs a review.

## Filed text

Filed text: none found.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.
- The venue of [DGNO] (Selecta Math. 16, 2010, as the README gives it): the publisher's page asks for a sign-in; it carries no headline target and no changed passage.

## Source issues

- none

## For the human reviewers

- The pull request extends the existing unit 6.4 of a roadmap on `main` (README lines 246–269) with new targets for another roadmap's use, instead of adding a new unit at the end of Layer 6. Whether that form is acceptable is yours to decide.
