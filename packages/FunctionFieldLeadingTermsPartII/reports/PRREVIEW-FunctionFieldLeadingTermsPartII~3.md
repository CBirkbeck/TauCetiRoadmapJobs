# Review of FunctionFieldLeadingTermsPartII (pull request #9869 at 26b8165)
**Verdict:** accepted

**Summary.** Accepted: the 21 changed lines repair two of the previous review's small corrections correctly (the heading of HeightsRationalPointsAndObstructions §1.20 and the Mathlib equivalence for the Laurent-polynomial half of 1.4(a)), and no finding arises from them or from the pull request's title and description. There are two small corrections, neither blocking: one sentence of the supplier contracts that the repair of the added §6.16 left out of date, and the description's count of paths changed outside the folder. No format notes, and nothing is left for a human to decide.

## C01 — The contracts still say that the section on cohomology of henselian local rings is on the route of NeronModelsAndSemistableAbelianVarieties §6.16, which no longer uses it.

Under "From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII" (line 1521) the README lists, in SchemeAndStackFoundations Layer 2, "*Cohomology of henselian local rings with arbitrary coefficients* (on the same route)", the route being that of §6.16. At this head the route of §6.16 was rewritten: it now derives "trivial at `Spec κ(v)` if and only if trivial over `Spec O^h_v`" from the smoothness of the torsor and the lifting of a rational point (SchemeAndStackFoundations §§0.14 and 1.15), and its *Needs:* line no longer names that Layer 2 section. Nothing else in this roadmap uses it, so the contract names a section that no statement or route here consumes. Remove that clause from the contract, and the matching mention in Scope and ownership (line 1380); the entry for §§0.14 and 1.15 under SchemeAndStackFoundations already covers the route as it stands.

## C02 — The description's validation line gives 0 paths changed outside the folder, while the head changes two.

The sentence of the validation line that counts the paths changed outside the roadmap folder ("… has 0 path(s)") reads as if no other file were touched. The head adds 68 lines to `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md` (the new §6.16 with its dependency, contract and consumer entries, which the paragraph above describes accurately) and a new file `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-fea9b429.toml`, which the description does not mention. Accurate would be: "outside this folder the pull request changes only the supplier addition to NeronModelsAndSemistableAbelianVarieties and its fingerprint-change record". The title and the rest of the prose agree with the head: a new roadmap of three files, three Lean declarations, the supplier addition, the shared id 6.16 and which pull request renumbers.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `ccd0601`) had no finding; its four small corrections:

- C01 — not repaired: deferred (D01)
- C02 — repaired: "the section on the Néron–Tate pairing over the function field of a curve by Néron models" at lines 549, 664, 1373, 1508; the heading of §1.20 where it is added.
- C03 — repaired: the route of 1.4(a) cites `AddMonoidAlgebra.scalarTensorEquiv` with `AddMonoidAlgebra.scalarTensorEquiv_tmul`, also on the *Needs:* line and under "From Mathlib".
- C04 — not repaired: the description's validation line still gives "0 path(s)" changed outside the roadmap folder; written again as C02.

## Verified sound

**Adversarial table.** Values computed in this round, for the statements the change touches.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4(a), Laurent-polynomial half via `AddMonoidAlgebra.scalarTensorEquiv` | `p = 2`, `k = 𝔽_4 ∋ α`, `c = α`, `a = T + T⁻¹`; inverse on `αT` | `α ⊗ (T + T⁻¹) ↦ αT + αT⁻¹`; README map on `(T + T⁻¹) ⊗ α`: `αT + αT⁻¹`; inverse `αT ↦ α ⊗ T` | equal after exchanging factors, as the route says; `A ⊗[R] R[M] ≃ₐ[A] A[M]` with `M = ℤ` | none |
| 1.4(a), series half (unchanged, cited beside it) | `Σ c_i u^i`, `c_i` generating `𝔽_(p^(2^i))` | in `k_p((u))`, in no `L_p ⊗ 𝔽_(p^m)`; so no monoid-algebra argument applies to `L_p` | basis argument still needed and still written | none |
| 2.24, citation of HeightsRationalPointsAndObstructions §1.20 | `A = 0`; `E₀ × X` constant points | §1.20: pairing `0`; `s*𝒫` pulled back from `Spec k`, pairing `0`; 2.24 frame `c·T^i`: `i + (−i) = 0` | consistent; clauses (a), (e) present at 0cb9f20 | none |
| contract for the route of §6.16 | route at this head read | triviality at `κ(v)` ⇔ over `O^h_v` by smooth torsor and lifting (§§0.14, 1.15); Layer 2 henselian section not cited | contract sentence out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `ccd0601`.

**Supplier citations of the changed sections** (the *Needs:* lines of 1.4 and 2.24). Read at: CrystalsAndSyntomicWindows cb7d38b, Part VI bf1adea, Part VII 435acd9, FunctionFieldLeadingTerms 8ed44a0, DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3, AbelianDualityAndLifting 49522a4, AbelianDualityOnTori 63da615, NeronModelsAndHeights 5ba7b08, Part II 0cb9f20; SchemeAndStackFoundations on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (a), returning elements and the geometric rings |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a), (c) |
| 1.4 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 2.24 | NeronModelsAndHeights §2.2 | yes | yes | (a) |
| 2.24 | NeronModelsAndHeights §2.3 | yes | yes | (b), (c) |
| 2.24 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b), height |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 | yes | yes | §1.20 (a), (e); title now equals the heading |
| 2.24 | SchemeAndStackFoundations §3.4 | yes | yes | excision clause |
| 2.24 | AbelianDualityAndLifting §3.6 | yes | yes | (a), (d) row extensions |
| 2.24 | AbelianDualityOnTori §1.5 | yes | yes | (b) PID, (c) trivial Picard group |
| 2.24 | AbelianDualityOnTori §3.9 | yes | yes | (a) extensions at a point |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (g) ends of a family |

Overlap check: read AbelianDualityOnTori, FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVII, NeronModelsAndHeightsPartII (as in the previous review; the diff adds no section, target or owner); nothing shared.

- Previous points: 4 small corrections accounted for (2 repaired, 1 deferred, 1 written again); the repairs introduced no new problem in this folder.
- Library declarations opened at the pin: `MonoidAlgebra.scalarTensorEquiv`, `scalarTensorEquiv_tmul`, `scalarTensorEquiv_symm_single` with their `to_additive` forms `AddMonoidAlgebra.*` (Mathlib/RingTheory/TensorProduct/MonoidAlgebra.lean); `LaurentPolynomial R` is the abbreviation `AddMonoidAlgebra R ℤ` (Mathlib/Algebra/Polynomial/Laurent.lean).
- Cross-roadmap citations resolved: the 13 rows above; the heading of HeightsRationalPointsAndObstructions §1.20 at 0cb9f20; clause (d) of the added §6.16, unchanged since `ccd0601`.
- Automatic checks: all passed at this head. Rerun: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`; `sections: 0 finding(s)`; no supplier gap. Outside the folder the head changes only the supplier's README (68 added lines, no old line changed) and its fingerprint-change record; no unit of this folder changes fingerprint. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Elaboration: `Suggested.lean` is unchanged since `ccd0601` and gives one warning, `78:8: declaration uses sorry`; the three elaborated signatures keep `(p : ℕ) [Fact (Nat.Prime p)]`.
- Pull request text: title and description read against the head; one sentence wrong (C02). The summary block names the end goal and the chain as the README's Summary gives them (DivisorClassesOnSurfacesOverFiniteFields; Part III; Part IV through TransferToTheTorus); "weights `log_p q_v`", "Part IV restoring `(log p)^r`" and Lang's theorem for invertible matrices agree with lines 20, 1318 and 1401.
- Filed text: one paragraph of the changed passages compared (the route of 1.4(a), board issue 45411); departures: none. The other changed lines alter a cited title only.

Source independence: changed passages only; 1 passage (the added sentences of the route of 1.4(a)) compared with 1 source (OAI26lib, LaurentSeries/Tensor.lean, as read in the previous review), none shared; largest share OAI26lib, 21 of about 45 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the two packages and the height calibration are the arithmetic inputs of the function-field Birch–Swinnerton-Dyer argument of OpenAI (2026), OAI26TCD §13 with Lemma 13.7, formalised in OAI26lib; the added Néron localization is Milne (2006), Arithmetic Duality Theorems III 9.2 and II 5.5. Rests on the README's Provenance section and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and fit tests for OAI26lib (github.com/openai/math, commit 25d68c0, not refereed), which carries all four headlines (`Arithmetic`, `HeightCalibration`, `Depth.Package`, `units_sound`). Field: arithmetic geometry. No cited author (OpenAI; J. S. Milne) matches CBirkbeck. Lowest rung: Mathlib Laurent series.

## Not verifiable

- What FunctionFieldLeadingTermsPartIII takes from 3.12(b), 4.21(b) and 4.25 (Downstream consumers): that roadmap is a package on the board whose text was not among the files given; it is a consumer, and no statement here rests on it.
- The description's sentence on the number of review rounds before the port: a statement about process, not about the change.

## Source issues

- none

## For the human reviewers

- none
