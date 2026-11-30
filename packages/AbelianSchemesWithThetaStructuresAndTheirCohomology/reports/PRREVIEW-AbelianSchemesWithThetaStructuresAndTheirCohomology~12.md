# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 2ff7e36)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 66 lines changed since `1baa1ad`: the crystalline clause of the Summary, of 9.8 (*In standard terms*) and of 10.12 now places `P_w(φ^{f_w}) = 0` on `D_cris ⊗_L ℚ̄_ℓ` for a descent to a finite extension `L`, and 10.12 (b) takes the characteristic polynomial of `φ^{f_w}` on one component of it; in 7.3 the *Needs:* line moved below the remark on PELModuli §M2.12. The new statements and the new proof route of 10.12 (b) were recomputed and hold, and they agree with 10.11 (a), (b) and with the convention of GaloisRepresentationsOfUnitaryEigenforms §10.3. No finding, so this folder is accepted; no small correction and one format note (carried over), not blocking. For the humans: the scope of [ShortProof], as before.

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" alone on line 531, "this section give the / unitary data of" on lines 697–698, "is," alone on line 2225, and "`X_β` be the set of reflections" on line 2278

## Previous findings

The previous review, of `1baa1ad`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: the four ragged passages stand, now at lines 531, 697–698, 2225 and 2278 (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.12 (b): the component of `D_cris ⊗_L ℚ̄_ℓ` at `τ` has dimension `m`; the polynomial does not depend on `τ` | general `L`, `f_w`; `φ(ax) = σ(a)φ(x)` on `D_cris` | `dim_{E_{w,0}} D_cris = m[L:ℚ_ℓ]`, so `dim_L = m·f_w`; `a·φ(x) = τ(σ⁻¹a)φ(x)`: `φ` maps component `τ` onto `τ∘σ⁻¹`, bijectively, commuting with `φ^{f_w}`; `f_w` components, each `m` | holds | none |
| 10.12 (b): one component against the whole space | `E_w` unramified quadratic over `ℚ_ℓ`, `r = ℚ̄_ℓ(1)`, `L = ℚ_ℓ`, `m = 1`, `f_w = 2` | `D_cris = E_{w,0}·t⁻¹`, `φ² = ℓ⁻² = q_w⁻¹`; one component: `X − q_w⁻¹`, degree `1 = m`; whole space over `ℚ̄_ℓ`: `(X − q_w⁻¹)²`, degree `2`; geometric Frobenius on `ℚ_{ℓ′}(1)`: `q_w⁻¹` | holds; the whole-space reading is excluded by the degree | none |
| 10.12 route (b): independence of the descent | two descents `r_L`, `r_{L′}` of `r` | `(B_cris ⊗_{ℚ_ℓ} r)^{D_A} = D_cris(r_L) ⊗_L ℚ̄_ℓ`, as `ℚ̄_ℓ` is free over `L` with trivial action; the left side names no descent | holds | none |
| 10.12 route (b): Cayley–Hamilton step | `P_w` the characteristic polynomial on the component at one `τ` | the same polynomial on every component (row 1), so `P_w(φ^{f_w}) = 0` on each, hence on the direct sum; `deg P_w = a` forces `m = a` | holds | none |
| Summary, 9.8 (*In standard terms*), 10.12 (a): `P_w(φ^{f_w}) = 0` on `D_cris ⊗_L ℚ̄_ℓ` | read against 10.11 (a), (b) | 10.11 (b): the same space and operator; `P_w` has coefficients `ι_ℓθ(w, j) ∈ ℚ̄_ℓ`, which act on `D_cris ⊗_L ℚ̄_ℓ` and not on `D_cris` | agrees | none |
| 10.12 (b) against GaloisRepresentationsOfUnitaryEigenforms §10.3 | the convention for characteristic polynomials | §10.3: operators on the component of `D_st,L(r_A)` at any one embedding `L_0 → ℚ̄_ℓ`, of dimension `n`, `φ` permuting the components transitively; here the crystalline case over `E_{w,0}` | agrees | none |
| 7.3 (sampled): the remark and the *Needs:* line | PELModuli §M2.12 on main; [ShortProof] `Lib/Shimura/Deformation/TangentBound` | §M2.12 assumes `p > 2` unramified in `F`; the four declarations of the closing line are in the file (`drinfeld_lift` at line 170) | agrees; text unchanged, only reordered | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `1baa1ad`.

- Change since the previous review: 66 lines of `README.md` (46 insertions, 20 deletions) in the Summary, 7.3, 9.8 and 10.12; `Suggested.lean` unchanged; no layer or heading added, removed or renamed.
- Seeded sample: 7.3, 9.8 and 10.11 fall in or beside the changed passages and were checked (rows above); the other twelve sampled sections are untouched. Source locators checked this round: 2, both in [ShortProof] (`Lib/Shimura/Deformation/TangentBound`; `Lib/Shimura/Eigenspace`, `New.Variety.Model.exists_galois_rep` at line 689).
- Cross-roadmap citations resolved this round: 4. At this head: GaloisRepresentationsOfUnitaryEigenforms §10.3 (title and convention as cited), CrystallineRepresentationsAndKisinModules §§7.2–7.4 (as 10.11 uses them); on main: PELModuli §M2.12, PotentialAutomorphyInfrastructurePartII §3.6 (citation unchanged, re-wrapped).
- Pull request's text: title and the bullets on this roadmap read against the head; "crystallinity, the linear Frobenius and Hodge–Tate jumps stated in Fontaine's terms (10.11, 10.12)" and the supplier bullet still hold. The change adds a citation of §10.3 of GaloisRepresentationsOfUnitaryEigenforms, already a supplier through §§1.1, 1.3, as a convention only: nothing the description must state.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the file and the elaborated type of its one theorem are as in the previous review.
- Automatic checks: all passed in the worker's run. The four files changed outside the folder since `1baa1ad` are READMEs of sibling roadmaps of the family, the pull request's own; nothing outside the family changed.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared: the convention for characteristic polynomials on a component is owned by GaloisRepresentationsOfUnitaryEigenforms §10.3 and cited by 10.12 (b); local data and jumps by its §1.3.

Source independence: changed passages only. The changed passages (Summary, 9.8 *In standard terms*, 10.12) are particular to this roadmap and cite no source; 1 passage (the statement of 7.3 beside the header of [ShortProof] `Lib/Shimura/Deformation/TangentBound`) compared with 1 source, none shared; largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The description's statements about the 21 other folders were read only where they name this roadmap.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read here carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths that close every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was read only at the locators of 7.3 and 9.8; its other closing lines are untouched by the change, and none occurs in Layer 10.
