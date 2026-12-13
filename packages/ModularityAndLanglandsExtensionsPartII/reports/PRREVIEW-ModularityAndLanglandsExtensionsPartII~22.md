# Review of ModularityAndLanglandsExtensionsPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The change replaces four citations of the layer AutomorphicGaloisRepresentationsPartII AG2.6 (in the *Needs:* lines of §§13.3 and 13.4, the proof sketch of §13.4 and the supplier contracts) by its sections §AG2.6.30 and §AG2.6.38. Both sections exist on `main` and at this head under the quoted titles and state what §§13.3–13.4 use; the nt26 locators of the two affected sections were read again and are correct; `Suggested.lean` is unchanged and elaborates with `sorry` as the only warning; the dependency check reports no upward or cyclic edge. The folder is unchanged since the previous review, which had no findings. There are no findings and two small corrections (one about untouched text), none blocking; nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts are still stated as gaps (Layers 0, 9, 12 and the supplier contracts)

The change does not touch these passages. The README cites four gaps (lines 187, 292, 436, 458, 480–481, 544, 1206, 1252, 1387) and spells each out in the supplier contracts as something another roadmap "must provide" (lines 2493, 2502, 2510, 2624), so an implementer of the sections that rest on them has no supplier section to cite. At the head of the open pull request #5289 two of them are gone (gap:artinian-crystalline-quotients and gap:formal-torus-patching no longer occur in this README there); gap:tensor-taylor-wiles-primes and gap:drinfeld-steinberg-detection remain. For the first, the repair is to state the Taylor–Wiles prime selection of nt26 §4 as a new section at the end of GlobalGaloisDeformations Layer G7 and cite it; for the second, to state the inputs of th24 Theorem 6.11 as a new section at the end of Layer 0 of CompletedCohomologyAndLocalGlobalCompatibility and cite it. This is for a separate pull request.

## C02 — The proof sketch of §13.3 still cites coefficient conjugation by the whole layer AG2.6, while the section's *Needs:* line now names §AG2.6.30

The description says that citations naming a single section's object now name that section. In §13.3 the closing sentence of the proof sketch (lines 1592–1593, "with coefficient conjugation (AutomorphicGaloisRepresentationsPartII AG2.6)") cites the layer for exactly the input that the *Needs:* line of the same section (line 1618) now cites as §AG2.6.30. The layer citation is not false, but a reader matching the sketch against its *Needs:* line finds two different references for one input. Writing `§AG2.6.30` at line 1593 makes them agree. (The Dependencies of Layer 13, line 1942, cite the layer for both sections together and can stay.)

## Verified sound

Previous review (at 233ef48): no findings. Its C01 (inherited gaps, untouched text) and C02 (line 1593) are not repaired: the folder is identical at this head; both are repeated above.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| AutomorphicGaloisRepresentationsPartII §AG2.6.30 as cited in §13.3 (line 1618) | σ = id; `K_π = ℚ`; RAESDC over totally real `F` | id: `r_{π,ι} ≅ r_{π,ι}`. `K_π = ℚ`: `σπ ≅ π`, so `r_{π,ι} ≅ r_{π,σ⁻¹ι}`. Supplier hypothesis (RAESDC, `F` totally real) is §13.3's setting | covers use |
| §AG2.6.30 as cited in §13.4 (line 1669) | `δ ∈ I_{w/l}`, lift `δ̃ ∈ I_{ℚ_l}` | supplier's second clause gives `σ_ℓ(r_{π,ι}) ≅ r_{σπ,ι}`; source: `r_{δγπ,ι_l} ≅ δ̃ r_{γπ,ι_l}` (nt26 line 1999, by Lemma 5.2) | covers use |
| §AG2.6.38 as cited in §13.4 (lines 1643, 1669) | `r = 1`; general `r` | `r = 1`: tensor is `r_{δγπ}`, automorphic at every `j`. General: `π_1 = δγπ`, `σ = Sym^{r−1}σ′` RAESDC, tensor irreducible and automorphic at `ι_l` ⇒ at `ι`; source reduces to one prime (nt26 lines 1994–1996) | covers use |
| Supplier contract (line 2564) | parenthesis "untwisted tensors of two RAESDC factors" against §AG2.6.38 | supplier: `π_1`, `σ` RAESDC over totally real `F`, irreducible and automorphic for one `(ℓ, ι)`; the contract's restriction is the supplier's | consistent |
| §13.3 locators (sample) | nt26 Lemmas 5.6, 5.7, place `v_1` | Lemma 5.6 on printed p. 40 (line 1875); Lemma 5.7 from p. 40 (line 1887); `v_1` with `q_{v_1} ≡ −1 mod t`, ratio −1 on p. 42 (lines 1943–1944) | correct |
| §13.3 Check, `t = 13` | 103, 53 | `103 = 8·13 − 1 ≡ −1`; `53 = 4·13 + 1 ≡ 1`; `{0,1}+{0,2} = {0,1,2,3}` distinct, `{0,1}+{0,1} = {0,1,1,2}` repeats 1 | true |
| §13.4 locators (sample) | nt26 Lemma 5.8, its proof, choice of `x`, `y` | statement p. 42 (line 1975); proof pp. 43–44 (line 1994 on); `y` avoiding `±x^i`, "possible since `l^{a₁} > 4r`" p. 44 (line 2040) | correct |
| §13.4 Check, `r = 4`, `q = 17`, `x = 2`, `y = 3` | `±2^i` for `i` from −3 to 3 | powers `1,2,4,8,9,13,15`; negatives `16,15,13,9,8,4,2`; union has 8 elements. `3·{8,2,9,15} = 7,6,10,11`; `6·{8,2,9,15} = 14,12,3,5`: 8 distinct | true |
| §13.4 Check, slots swapped, `q = 43` | `ord x = 7`, `ord y = 3` | 7 and 3 divide 42; `y³ = 1` so `x y³ = x y^{−3}`; `±x^i` have order 1, 2, 7 or 14, never 3 | true |
| Headline §14.4 `symPowerEulerProduct_levelOne_entire` (unchanged) | `n = 1`, `k = 12`; `n = 0` | half-plane `n(k−1)/2 + 1 = 13/2`; `n = 0` would give `ζ`, excluded by `1 ≤ n` | consistent |
| Headline §14.5 `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (unchanged) | `N = 11`, `k = 2`, `n = 1`; `k = 1` | half-plane `Re s > 3/2`; product over `p ∤ N` only; `k = 1` excluded by `2 ≤ k` | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §13.3 *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes, "AG2.6.30 Complex and local coefficient conjugation"; folder identical on `main` and at this head | yes | supplier source nt26 Lemma 5.2, p. 38, read |
| §13.4 proof sketch and *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.38 | yes, "AG2.6.38 Coefficient independence of tensor automorphy" | yes | initial automorphy and irreducibility are hypotheses there; §12.7 supplies them |
| §13.4 *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes | yes | conjugation by `δ̃` |
| Supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.6.30, AG2.6.38 | yes | yes | titles equal the supplier's headings |
| §13.3 *Needs:* | ModularityAndLanglandsExtensions §2.1 | yes ("Potential diagonalizability and its criteria") | yes | definition and criteria of PD |
| §13.3 *Needs:* | ModularityAndLanglandsExtensions §2.16 | yes (BLGGT Thm 4.2.1) | yes | imaginary CM `F`, `ζ_ℓ ∉ F`, `r̄` irreducible on `G_{F(ζ_ℓ)}` |
| §13.3 *Needs:* | ModularityAndLanglandsExtensions §2.25 | yes (BLGGT Thm 4.3.1) | yes | prescribed PD local lifts; no residual automorphy needed |
| §13.3 *Needs:* | GL2AutomorphicRepresentationsAndTransfer §R16.3.7 | yes ("Tamely dihedral representations of prime order") | yes | odd `ℓ`, `q ≡ −1 mod ℓ` |
| §13.3 *Needs:* | GL2AutomorphicRepresentationsAndTransfer §§R17.4.13, R17.4.16 | yes (adjoint lift; quadratic automorphic induction) | yes | self-twist ⇔ `π = AI_{E/F}θ` |
| §13.3 *Needs:* | PotentialAutomorphyInfrastructurePartII Layer 0 (§0.9) | yes, heading as quoted | yes | `M/F` soluble, `M` CM, `r` irreducible on `G_M` |
| §13.3 *Needs:* | AutomorphicGaloisRepresentations §7.4 | yes ("Dimitrov's residual large image") | yes | image ⊇ `SL₂(𝔽_q)` outside finitely many characteristics |
| §13.3 *Needs:* | ArithmeticGaloisRepresentations §§4.4, 7.6, 7.8 | yes (Dickson; Zariski closures, strong irreducibility; Clebsch–Gordan in characteristic `p`) | yes | untouched citations; headings and opening statements read |
| §13.3 *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.11 | yes | yes | unramified `K`, weights in an interval of length `≤ p − 2` |
| §13.3 *Needs:* | Chebotarev Layer 10 (completed) | yes ("Dirichlet-density Chebotarev") | yes | place with prescribed Frobenius class |
| §13.4 *Needs:* | ClassFieldTheory Layer 13 | yes ("norm theorems and class fields") | yes | untouched citation; the non-abelian input is Mathlib `NumberField.abs_discr_gt_two`, also listed |

- Record: 6 layers at the merge base and at this head, same ids and titles; 0 headings and 0 Lean declarations removed or added.
- Source locators checked against the text: 7, all in nt26 (Lemma 5.2 p. 38; Theorem 5.5 p. 40; Lemma 5.6 p. 40; Lemma 5.7 p. 40; `v_1` p. 42; Lemma 5.8 pp. 42–44; choice of `x`, `y` p. 44). Page markers of the extraction equal the printed pages (running heads read on pp. 38, 42, 43, 44). Sampled targets outside §§13.3–13.4 lie outside the change and were not re-read.
- Cross-roadmap citations resolved: the 4 changed citations (2 sections of one supplier) and 15 further sections cited by the *Needs:* lines of §§13.3–13.4, all present at this head.
- Library declarations opened: `NumberField.abs_discr_gt_two` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean).
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses sorry` warnings (the two theorems) and nothing else. Elaborated types of the 4 declarations compared with §§14.4–14.5: all binders present; the file is unchanged by this pull request.
- Dependency check: `depcheck: 29 roadmaps, 146 edges, 0 problem(s)`. Automatic checks: all pass except the one set aside below; 4 inherited gaps (C01).
- Open pull requests: none drops §AG2.6.30 or §AG2.6.38 (both headings present at the head of #5289). #5289 changes other lines of this README (its hunks do not meet lines 1593–1669 or 2564); the description states that whichever merges second is rebased. Pull request text: "against `main` it changes 87 READMEs" agrees with the head (87 files, all READMEs); the one sentence the folder does not fully bear out is C02.
- Downstream use: §13.4's conclusion (ι-ordinary RAESDC `Π` with `r_{Π,ι} ≅ φ_p(r_{π,ι}) ⊗ Sym^{r−1} r_{σ,ι}`), 5 clauses: `σ`, `σ′`, `t`, `Γ_π` → §13.3; lifting at `ι_l` → §12.7; conjugation by `δ̃` → AutomorphicGaloisRepresentationsPartII §AG2.6.30; return to `ι` → §AG2.6.38; `Γ_π` generated by inertia → Mathlib `NumberField.abs_discr_gt_two`.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the two objects the change touches (coefficient conjugation, coefficient independence of tensor automorphy) are owned by AutomorphicGaloisRepresentationsPartII §§AG2.6.30 and AG2.6.38 and this roadmap only cites them; nothing shared.

Source independence: changed passages only; 4 changed passages compared with 1 source (nt26, Lemma 5.2 and the proof of Lemma 5.8), none shared (the quoted titles are the supplier roadmap's headings); largest share nt26; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Newton–Thorne's symmetric power functoriality for Hilbert modular forms (nt26, 2026) and for holomorphic newforms over ℚ (Newton–Thorne 2021, I and II), with Thorne's level raising (th24, 2024); §§13.3–13.4 are nt26 Lemmas 5.6–5.8. Rests on the README's summary and nt26 §5.

## Not verifiable

- none

Automatic checks set aside as false positives: a run of the checks on this head reports the 86 other roadmap folders this pull request changes as edits outside the roadmap's folder. Each is a roadmap folder of this pull request with its own review, so none is an edit outside the work under review.

## Source issues

- **Misprint** in nt26 at the proof of Lemma 5.8, items (7)–(8), p. 44: the source states these hypotheses of Theorem 4.1 at the original embedding `ι`; it should be `ι_l`, the embedding fixed at the start of that proof; affects nothing.

## For the human reviewers

- none
