# Review of ModularityAndLanglandsExtensionsPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The change narrows four citations of the layer AutomorphicGaloisRepresentationsPartII AG2.6 in §§13.3, 13.4 and the supplier contracts to its sections §AG2.6.30 (coefficient conjugation) and §AG2.6.38 (coefficient independence of tensor automorphy). Both sections exist on `main` with those titles and state what §§13.3–13.4 use, with hypotheses that cover the use; the nt26 locators of the two affected sections are correct; `Suggested.lean` is unchanged and elaborates with only `sorry` warnings; the dependency check reports no upward or cyclic edge. There are no findings; there are two small corrections, one about untouched text, and nothing is left for a human to decide.

## C01 — Untouched text: the README still states two supplier contracts as gaps (Layers 0, 9, 12 and the supplier contracts)

The README has stated these gaps since before this change, so they are not a defect of the change. Lines 187, 292, 436, 458, 480–481, 544, 1206, 1252 and 1387 cite four gaps, and the supplier contracts at lines 2493, 2502, 2510 and 2624 spell each one out as a contract another roadmap "must provide". An implementer of the sections that rest on them has nothing to cite. The open pull request #5289 replaces two of them with sections of their suppliers: gap:artinian-crystalline-quotients becomes FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43, and #5289's rewrite of the dyadic patching route drops gap:formal-torus-patching. The other two stay at its head. For gap:tensor-taylor-wiles-primes (lines 436, 480, 1252, 2493), the repair is to state the Taylor–Wiles selection as a new section at the end of GlobalGaloisDeformations Layer G7 and cite it. For gap:drinfeld-steinberg-detection (lines 187, 2624), the repair is to state the inputs of th24 Theorem 6.11 as a new section at the end of CompletedCohomologyAndLocalGlobalCompatibility Layer 0, after §0.7, and cite it. This belongs in a separate pull request.

## C02 — The proof sketch of §13.3 still cites coefficient conjugation as the whole layer AG2.6, while its *Needs:* line now names §AG2.6.30

The description says that citations naming a single section's title or object now name that section. In §13.3, the sentence that uses coefficient conjugation (lines 1592–1593, "with coefficient conjugation (AutomorphicGaloisRepresentationsPartII AG2.6)") still cites the layer, while the section's own *Needs:* line (line 1618) now cites §AG2.6.30 for the same input. The layer citation is not wrong, since it covers every section. Writing `§AG2.6.30` at line 1593 would make the proof sketch match its *Needs:* line and the description.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| AutomorphicGaloisRepresentationsPartII §AG2.6.30 as used in §13.3 (line 1618) | σ = id; `K_π = ℚ`; RAESDC σ, σ′ over totally real `F` | id: `r_{π,ι} ≅ r_{π,ι}`. `K_π = ℚ`: `σπ ≅ π`, so `r_{π,ι} ≅ r_{π,σ⁻¹ι}` for every σ. Supplier hypothesis "RAESDC, totally real `F`" matches §13.3's setting | covers use |
| §AG2.6.30 as used in §13.4 (line 1669) | `δ ∈ I_{w/l}`, lift `δ̃ ∈ I_{ℚ_l}` | `r_{δγπ,ι_l} ≅ δ̃ r_{γπ,ι_l}`: second clause of §AG2.6.30. Residual reps agree since `δ̃` fixes `𝔽̄_l` (nt26 p. 43, via Lemma 5.2) | covers use |
| §AG2.6.38 as used in §13.4 (lines 1643, 1669) | `r = 1` (`Sym⁰` trivial); `r = 2`; general `r` | r=1: tensor is `r_{δγπ}`, true for every `j`. General: `π_1 = δγπ` RAESDC, `σ = Sym^{r−1}σ′` RAESDC (`SP_r`), tensor strongly irreducible (nt26 Lemma 2.2), automorphic at `ι_l` (§12.7) ⇒ automorphic at `ι` | covers use |
| Supplier contract, line 2564 | parenthesis "untwisted tensors of two RAESDC factors" against §AG2.6.38 | supplier: `π_1`, `σ` RAESDC over totally real `F`, tensor irreducible and automorphic for one `(ℓ, ι)`; the contract names the first two conditions, and §13.4 meets the third | consistent |
| §13.3 (sample; locators) | nt26 Lemma 5.6, Lemma 5.7, the place `v_1` | Lemma 5.6: p. 40 ✓. Lemma 5.7: statement pp. 40–41, proof to p. 42 ✓. `v_1` by Chebotarev: p. 42 ✓ | correct |
| §13.3 Checks | `t = 13`; weights | `103 = 8·13 − 1 ≡ −1` ✓; `53 ≡ 1` ✓. `{0,1}+{0,2} = {0,1,2,3}` is regular; `{0,1}+{0,1}` repeats 1 ✓ | true |
| §13.4 (sample; locators) | nt26 Lemma 5.8, its proof, the choice of `x`, `y` | statement p. 42, proof pp. 43–44 ✓. Choice of `x`, `y` with `l^{a₁} > 4r`: p. 44 ✓. README's `q − 1 ≥ 4r` ⟺ `q > 4r` for integers | correct |
| §13.4 Check, `r = 4`, `q = 17`, `x = 2` | forbidden set `±2^i`, `|i| ≤ 3`; `y = 3` | `ord(2) = 8 > 6`. Set `{1,2,4,8,9,13,15,16}`, 8 elements ✓. `y^{±1}x^{3,1,−1,−3}` = `7,6,10,11,14,12,3,5`, all distinct ✓ | true |
| §13.4 Check, slots swapped | `r = 4`, `q = 43`, `ord x = 7`, `ord y = 3` | `y³ = 1`, so `x y³ = x = x y^{−3}`, a repeated eigenvalue ✓. `y ∉ {±x^i}` since those have order dividing 7 or 14 ✓ | true |
| Headline §14.4, `symPowerEulerProduct_levelOne_entire` (unchanged) | `n = 1`, `f = Δ`, `k = 12`; `n = 0` | `(1−αx)(1−βx) = 1 − τ(p)x + p^{11}x²`. Region `Re s > 13/2 = (k+1)/2` ✓. `n = 0` gives `ζ(s)`, which has a pole; excluded by `1 ≤ n` | consistent |
| Headline §14.5, `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (unchanged) | `N = 11`, `k = 2`, non-CM; `k = 1` | `n = 1`: `Re s > 3/2`. Removing the factor at 11 multiplies by a polynomial in `11^{−s}`, so stays entire ✓. `k = 1` excluded by `2 ≤ k` | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §13.3 *Needs:* (line 1618) | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes, on main and at this head (heading "AG2.6.30 Complex and local coefficient conjugation") | yes | supplier source nt26 Lemma 5.2, p. 38, checked |
| §13.4 proof sketch (line 1643) | AutomorphicGaloisRepresentationsPartII §AG2.6.38 | yes ("AG2.6.38 Coefficient independence of tensor automorphy") | yes | nt26 proof of Lemma 5.8, p. 43 (reduction to one prime) |
| §13.4 *Needs:* (line 1669) | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes | yes | conjugation by `δ̃ ∈ I_{ℚ_l}` |
| §13.4 *Needs:* (line 1669) | AutomorphicGaloisRepresentationsPartII §AG2.6.38 | yes | yes | return from `ι_l` to `ι` |
| Supplier contracts (line 2564) | AutomorphicGaloisRepresentationsPartII §§AG2.6.30, AG2.6.38 | yes | yes | titles match the supplier's headings verbatim |
| §13.3 *Needs:* (line 1614) | ModularityAndLanglandsExtensions §2.1 | yes, on main ("Potential diagonalizability and its criteria"); this pull request does not change it | yes | PD for crystalline representations over unramified `K/ℚ_ℓ` with weights in `[a, a+ℓ−2]`; weights `{0, 2}` at unramified `t > 5` fit |
| §13.3 *Needs:* (line 1614) | ModularityAndLanglandsExtensions §2.16 | yes ("Potentially diagonalizable polarized lifting", BLGGT Thm 4.2.1) | yes | imaginary CM base, `ζ_ℓ ∉ F`, `r̄` irreducible on `G_{F(ζ_ℓ)}`: the irreducibility over `F(ζ_t)` that §13.3 secures |
| §13.3 *Needs:* (line 1614) | ModularityAndLanglandsExtensions §2.25 | yes ("Lifts with potentially diagonalizable local conditions", BLGGT Thm 4.3.1) | yes | `r̄ : G_{E⁺} → 𝒢_2` with `E⁺ = F`; prescribed PD local lifts above `t`, at `v_1` and elsewhere; no residual automorphy needed |
| §13.3 *Needs:* (line 1615) | GL2AutomorphicRepresentationsAndTransfer §R16.3.7 | yes ("Tamely dihedral representations of prime order") | yes | odd prime `ℓ` with `q ≡ −1 mod ℓ`: matches `t` odd and `q_{v_1} ≡ −1 mod t` |
| §13.3 *Needs:* (line 1617) | GL2AutomorphicRepresentationsAndTransfer §§R17.4.13, R17.4.16 | yes (Gelbart–Jacquet adjoint lift; quadratic automorphic induction) | yes | non-trivial self-twist ⇔ `π = AI_{E/F}θ`: the CM predicate of this README's Conventions |
| §13.3 *Needs:* (line 1615) | PotentialAutomorphyInfrastructurePartII Layer 0, §0.9 | yes, heading "Soluble base change and descent of polarized automorphy" as quoted; this pull request does not change it | yes | `M/F` soluble, `M` CM, `r` irreducible on `G_M` ⇒ automorphy descends; here `M = E`, quadratic CM over totally real `F` |
| §13.3 *Needs:* (line 1616) | AutomorphicGaloisRepresentations §7.4 | yes ("Dimitrov's residual large image"); this pull request does not change it | yes | residual image ⊇ `SL₂(𝔽_q)` outside finitely many characteristics, regular non-CM Hilbert forms: the choice of `t` |
| §13.3 *Needs:* (line 1619) | ArithmeticGaloisRepresentations §4.4 | yes ("Dickson's classification") | yes | standard projective images `PSL₂`/`PGL₂(𝔽_q)`. Coinciding fields conjugate up to Frobenius twist is stated in §4.3, which the line does not list (untouched) |
| §13.3 *Needs:* (line 1619) | ArithmeticGaloisRepresentations §7.6 | yes ("Zariski closures, strong irreducibility, projective lifting") | partly | its Goursat is over algebraically closed `Ω`; finite `PSL₂(𝔽_q)` products are §4.3 (Goursat for `S^r`, kernel-field trichotomy); untouched citation |
| §13.3 *Needs:* (line 1619) | ArithmeticGaloisRepresentations §7.8 | yes ("Clebsch–Gordan in characteristic `p`") | yes | `Sym^a` absolutely irreducible for `SL₂(𝔽)` when `a ≤ p − 1`: gives `Sym^{r−1}` for `r < t` |
| §13.3 *Needs:* (line 1620) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.11 | yes ("Fontaine–Laffaille residual types: the reduction determines the weights") | yes | unramified `K`, weights in an interval of length `< p − 1`; its own example: adjoints of weights `{−1,0,1}`, `{−2,0,2}` |
| §13.3 *Needs:* (line 1620) | Chebotarev Layer 10 (completed roadmap, on main) | yes ("Dirichlet-density Chebotarev") | yes | density `#C/#G` over every number field, finite exceptional sets allowed: `v_1` with prescribed Frobenius class |
| §13.4 *Needs:* (line 1671) | ClassFieldTheory Layer 13 | yes ("norm theorems and class fields") | partly | Hilbert class field = largest unramified abelian extension. The non-abelian statement is Mathlib `NumberField.exists_not_isUnramifiedIn`, from the cited `abs_discr_gt_two`; untouched |

- Record: the README at `66d1f26` and at this head have the same 6 layers and the same headings; no item or Lean declaration is removed. The folder on current `main` is identical to the merge base.
- Source locators checked against the text: 7, all in nt26 (Lemma 5.2 with footnote 4, p. 38; Theorem 5.5, p. 40; Lemma 5.6, p. 40; Lemma 5.7, pp. 40–42; `v_1`, p. 42; Lemma 5.8 with proof, pp. 42–44; choice of `x`, `y`, p. 44). The sampled targets outside §§13.3–13.4 fall outside the change and were not re-checked.
- Cross-roadmap citations resolved: 6 citations of 2 sections of AutomorphicGaloisRepresentationsPartII, all on `main`. The supplier is earlier in the merge order and is unchanged by this pull request. Also resolved on main: the 15 other supplier citations of §§13.3–13.4 (table above), every cited section present.
- Library declarations opened: `NumberField.abs_discr_gt_two` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean); `NumberField.exists_not_isUnramifiedIn` (Mathlib/NumberTheory/NumberField/ExistsRamified.lean).
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses 'sorry'` warnings, for the two theorems.
- `#check @name` probe for all four declarations: every binder is present and agrees with README §§14.4–14.5. Nothing changed: the file is untouched by this pull request.
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`. Gate: every check passes except, in a separate run, the check against edits outside the roadmap's folder (set aside below). Inherited gaps: 4 (C01).
- Open pull requests: none drops §AG2.6.30 or §AG2.6.38. #5289 also changes this README, but in other lines and with no conflict in this folder; its conflict with this pull request is in AutomorphicCongruences. The description states the rebase order. #5417 leaves this README's text unchanged.
- Downstream use: §13.4's conclusion (an ι-ordinary RAESDC `Π` with `r_{Π,ι} ≅ φ_p(r_{π,ι}) ⊗ Sym^{r−1} r_{σ,ι}`) has 5 clauses: `σ`, `σ′`, `t`, `Γ_π` → §13.3; lifting at `ι_l` → §12.7; conjugation by `δ̃` → §AG2.6.30; return to `ι` → §AG2.6.38; `Γ_π` generated by inertia → Mathlib `NumberField.abs_discr_gt_two`, ClassFieldTheory Layer 13.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions (scope and ownership, on main). The change touches two objects, coefficient conjugation and coefficient independence of tensor automorphy. Both are owned by AutomorphicGaloisRepresentationsPartII §§AG2.6.30 and AG2.6.38, and none of the three states them. ModularityAndLanglandsExtensions §4.15 (one prime suffices for `SP_n`) is the analogous statement for symmetric powers, a different statement. Nothing shared.

Source independence: changed passages only. 4 changed lines compared with 1 source (nt26: Lemma 5.2, p. 38; proof of Lemma 5.8, pp. 43–44): none shared; the quoted titles are the supplier roadmap's headings. Largest share nt26, 50 of 96 locators tagged with a source key. Contents not compared: no layer added, removed or reordered.

Research link: the roadmap proves Newton–Thorne's symmetric power functoriality for Hilbert modular forms (nt26, 2026) and its consequences over ℚ (Newton–Thorne 2021, I and II), with Thorne's `p`-adic level raising (th24, 2024). §§13.3–13.4 are nt26 Lemmas 5.6–5.8. This rests on the README's summary and on nt26 §5.

## Not verifiable

- none

Automatic checks set aside as false positives: in a run of the checks on this head, the check that a pull request edits nothing outside its roadmap's folder flagged the 86 other roadmap folders this pull request changes. Each of them is a roadmap folder of this pull request with a review of its own, so none is an edit outside this roadmap's work, and the check was not given that list.

## Source issues

- **Misprint** in nt26 at the proof of Lemma 5.8, items (7)–(9), p. 44: the source states these hypotheses of Theorem 4.1 at the original embedding `ι`; it should be `ι_l`, the embedding fixed at the start of that proof; affects nothing.

## For the human reviewers

- none
