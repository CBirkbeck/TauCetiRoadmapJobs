# Review of ModularityAndLanglandsExtensionsPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `72435ad`. The change replaces five citations of the layer AutomorphicGaloisRepresentationsPartII AG2.6 (the proof sketches and *Needs:* lines of §§13.3 and 13.4, and the supplier contracts) by its sections §AG2.6.30 and §AG2.6.38; both sections exist on `main` and at this head under the quoted titles and state what §§13.3–13.4 use, the nt26 locators of the two sections were read again and are correct, `Suggested.lean` is unchanged and elaborates with `sorry` as the only warning, and the dependency check reports no upward or cyclic edge. There are no findings and two small corrections (one about untouched text), none blocking; nothing is left for a human to decide.

## C01 — Untouched text: two supplier contracts are still stated as gaps (§§6.9 and 12.3 and the supplier contracts)

The change does not touch these passages. The *Needs:* line of §12.3 (line 1303) cites GlobalGaloisDeformations §8.5 with `gap:tensor-taylor-wiles-primes`, the *Needs:* line of §6.9 (line 187) cites CompletedCohomologyAndLocalGlobalCompatibility §0.7 with `gap:drinfeld-steinberg-detection`, and the supplier contracts spell each out as what the supplier "must provide" (lines 2545 and 2688). No roadmap states either, so an implementer of the sections that rest on them has no supplier section to cite. The repair is to state the tensor Taylor–Wiles prime selection of nt26 §4 as a new section at the end of GlobalGaloisDeformations Layer G7, and the inputs of th24 Theorem 6.11 as a new section at the end of Layer 0 of CompletedCohomologyAndLocalGlobalCompatibility, and to cite them; or to state either here if it is special to this roadmap, as §§9.5–9.6 do for the symmetric-power case. This is for a separate pull request.

## C02 — Three citations still name the layer AG2.5 by the title of its section §AG2.5.3, which the description says no longer happens

The description's opening paragraph says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. The proof sketch of §11.6 (line 939), the *Needs:* line of §11.6 (lines 987–988) and the supplier contract (line 2631) each cite "AutomorphicGaloisRepresentationsPartII AG2.5" with the title "Caraiani’s full away-prime compatibility", which is the heading of §AG2.5.3 alone among the nineteen sections of that layer. The citations are not false, but a reader who trusts the description takes a layer citation here to mean that several sections are used. Writing `§AG2.5.3` in those three places makes the description true of this folder (the bare `AG2.5` in the Dependencies of Layer 11, line 1133, would then read better as `§AG2.5.3` too); alternatively the description gets an entry for this roadmap saying that these citations stay layer citations.

## Verified sound

Previous review (at `e08abbd`): no findings. Its C01 (gaps inherited from `main`, untouched text) is not repaired by this pull request; two of the four it listed are closed on `main` since, and the remaining two are C01 above. Its C02 is repaired: the closing sentence of the proof sketch of §13.3 now reads "with coefficient conjugation (AutomorphicGaloisRepresentationsPartII §AG2.6.30)" (lines 1643–1644), agreeing with the *Needs:* line of the section.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §AG2.6.30 as cited in §13.3 (lines 1644, 1669) | `σ = id`; `K_π = ℚ`; RAESDC over totally real `F` | `id`: `r_{π,ι} ≅ r_{π,ι}`; `K_π = ℚ`: `σπ ≅ π`; supplier's hypothesis (RAESDC, `F` totally real) is §13.3's setting | covers use |
| §AG2.6.30 as cited in §13.4 (line 1720) | `δ ∈ I_{w/l}`, lift `δ̃ ∈ I_{ℚ_l}` | supplier's second clause: `σ_ℓ(r_{π,ι}) ≅ r_{σπ,ι}` for `σ = ισ_ℓι⁻¹`; source: `r_{δγπ,ι_l} ≅ δ̃ r_{γπ,ι_l}` (nt26 line 1999, Lemma 5.2) | covers use |
| §AG2.6.38 as cited in §13.4 (lines 1694, 1720) | `r = 1`; general `r` | `r = 1`: tensor is `r_{δγπ}`, automorphic for every embedding; general: both factors RAESDC, tensor irreducible and automorphic at `ι_l` ⇒ at `ι`; source reduces to one prime (nt26 lines 1994–1996) | covers use |
| Supplier contract (line 2628) | parenthesis "untwisted tensors of two RAESDC factors" against §AG2.6.38 | supplier: `π_1`, `σ` RAESDC over totally real `F`, irreducibility and automorphy for one `(ℓ, ι)` as hypotheses; same restriction | consistent |
| §13.3 locators | nt26 Lemmas 5.6, 5.7, place `v_1` | Lemma 5.6 printed p. 40 (line 1875); Lemma 5.7 from p. 40 (line 1887), proof ends p. 42 (line 1971); `q_{v_1} ≡ −1 mod t`, ratio −1, p. 42 (lines 1943–1944) | correct |
| §13.3 Check, `t = 13` | 103, 53 | `103 = 7·13 + 12 ≡ −1`; `53 = 4·13 + 1 ≡ 1`; `{0,1}+{0,2} = {0,1,2,3}` distinct, `{0,1}+{0,1} = {0,1,1,2}` repeats 1 | true |
| §13.4 (sampled) locators | nt26 Lemma 5.8, its proof, choice of `x`, `y` | statement p. 42 (line 1975); end of Theorem 5.5 pp. 42–43; proof pp. 43–44 (lines 1994–2050); `y` avoiding `±x^i`, since `l^{a₁} > 4r`, p. 44 (line 2040) | correct |
| §13.4 Check, `r = 4`, `q = 17`, `x = 2`, `y = 3` | `±2^i`, `|i| ≤ 3` | powers `1,2,4,8,9,13,15`; negatives `16,15,13,9,8,4,2`; union 8 elements; `3·{8,2,9,15} = 7,6,10,11`; `6·{8,2,9,15} = 14,12,3,5` | true |
| §13.4 Check, slots swapped, `q = 43` | `ord x = 7`, `ord y = 3` | 7 and 3 divide 42; `y³ = 1 = y^{−3}` so `x y³ = x y^{−3}`; `±x^i` have order 1, 2, 7 or 14, never 3 | true |
| §AG2.5.3 as cited by layer in §11.6 (C02) | heading against quoted title | AG2.5 has sections AG2.5.1–AG2.5.19; only AG2.5.3 is titled "Caraiani’s full away-prime compatibility"; it states the full Weil–Deligne comparison at `v ∤ ℓ` for CM `L` | citation true, layer-level |
| Headline §14.4 `symPowerEulerProduct_levelOne_entire` (unchanged) | `n = 1`, `k = 12`; `n = 0` | half-plane `n(k−1)/2 + 1 = 13/2`; `n = 0` excluded by `1 ≤ n` | consistent |
| Headline §14.5 `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (unchanged) | `k = 2`, `n = 1` | half-plane `Re s > 3/2`; elaborated binders as in the README | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §13.3 proof sketch and *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes, "AG2.6.30 Complex and local coefficient conjugation"; supplier README identical on `main` and at this head | yes | supplier source nt26 Lemma 5.2, p. 38, read |
| §13.4 proof sketch and *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.38 | yes, "AG2.6.38 Coefficient independence of tensor automorphy" | yes | initial automorphy and irreducibility are hypotheses there; §12.7 and nt26 hypothesis (9) supply them |
| §13.4 *Needs:* | AutomorphicGaloisRepresentationsPartII §AG2.6.30 | yes | yes | conjugation by `δ̃` |
| Supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.6.30, AG2.6.38 | yes | yes | quoted titles equal the supplier's headings |
| §13.3 *Needs:* | ModularityAndLanglandsExtensions §§2.1, 2.16, 2.25 | yes (potential diagonalizability and criteria; BLGGT Theorem 4.2.1; Theorem 4.3.1) | yes | §2.16: imaginary CM `F`, `ζ_ℓ ∉ F`, residual irreducibility over `F(ζ_ℓ)`; headings unchanged by this pull request |
| §13.3 *Needs:* | GL2AutomorphicRepresentationsAndTransfer §R16.3.7 | yes ("Tamely dihedral representations of prime order") | yes | |
| §13.3 *Needs:* | GL2AutomorphicRepresentationsAndTransfer §§R17.4.13, R17.4.16 | yes (Gelbart–Jacquet adjoint lift; quadratic automorphic induction) | yes | CM predicate of the Conventions |
| §13.3 *Needs:* | PotentialAutomorphyInfrastructurePartII Layer 0 | yes, §0.9 with the quoted title | yes | layer citation by one section's title, unchanged from `main` |
| §13.3 *Needs:* | AutomorphicGaloisRepresentations §7.4 | yes ("Dimitrov's residual large image") | yes | |
| §13.3 *Needs:* | ArithmeticGaloisRepresentations §§4.4, 7.6, 7.8 | yes (Dickson; Zariski closures, strong irreducibility, projective lifting; Clebsch–Gordan in characteristic `p`) | yes | untouched citations |
| §13.3 *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.11 | yes ("Fontaine–Laffaille residual types: the reduction determines the weights") | yes | |
| §13.3 *Needs:* | Chebotarev Layer 10 (completed) | yes ("Dirichlet-density Chebotarev") | yes | |
| §13.4 *Needs:* | ClassFieldTheory Layer 13 | yes ("norm theorems and class fields") | yes | the non-abelian input is Mathlib `NumberField.abs_discr_gt_two`, also listed |

- Record: 6 layers at the merge base and at this head, same ids and titles; 0 headings and 0 Lean declarations removed or added; the 5 changed lines change citations only.
- Source locators checked against the text: 7, all in nt26 (Lemma 5.2 p. 38; Theorem 5.5 p. 40; Lemma 5.6 p. 40; Lemma 5.7 pp. 40–42; `v_1` p. 42; Lemma 5.8 pp. 42–44; choice of `x`, `y` p. 44); running heads read on pp. 42, 43, 44 agree with the page markers. Of the seeded sample only §13.4 lies in changed text; the other sampled targets are untouched and unaffected and were not re-read.
- Cross-roadmap citations resolved: the 5 changed citations (2 sections of one supplier) and the 13 further citations of the two *Needs:* lines, all present at this head.
- Library declarations opened: `NumberField.abs_discr_gt_two` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean): `1 < finrank ℚ K → 2 < |discr K|`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses sorry` warnings (the two theorems) and nothing else; the elaborated types of the 4 declarations were compared with §§14.4–14.5, all binders present.
- Dependency check: `depcheck: 24 roadmaps, 125 edges, 0 problem(s)`. Automatic checks: all pass; 2 gaps inherited from `main` (C01).
- Open pull requests: none drops §AG2.6.30 or §AG2.6.38; the one other open pull request that changes this README merges cleanly with this head. No file outside the roadmap folders is changed. Pull request text: no heading, layer or declaration of this folder is removed, and the description's general sentence on section citations covers the change; the one place the folder does not bear it out is C02.
- Downstream use: §13.4's conclusion (ι-ordinary RAESDC `Π` with `r_{Π,ι} ≅ φ_p(r_{π,ι}) ⊗ Sym^{r−1} r_{σ,ι}`), 5 clauses: `σ`, `σ′`, `t`, `Γ_π` → §13.3; lifting at `ι_l` → §12.7; conjugation by `δ̃` → AutomorphicGaloisRepresentationsPartII §AG2.6.30; return to `ι` → §AG2.6.38; `Γ_π` generated by inertia → Mathlib `NumberField.abs_discr_gt_two`.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the two objects the change touches (coefficient conjugation, coefficient independence of tensor automorphy) are owned by AutomorphicGaloisRepresentationsPartII §§AG2.6.30 and AG2.6.38 and this roadmap only cites them; nothing shared.

Source independence: changed passages only; 5 changed passages compared with 1 source (nt26, Lemma 5.2 and the proof of Lemma 5.8), none shared (the quoted titles are the supplier roadmap's headings); largest share nt26; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Newton–Thorne's symmetric power functoriality for Hilbert modular forms (nt26, 2026) and for holomorphic newforms over ℚ (Newton–Thorne 2021, I and II), with Thorne's level raising (th24, 2024); §§13.3–13.4 are nt26 Lemmas 5.6–5.8. Rests on the README's summary and nt26 §5.

## Not verifiable

- none

## Source issues

- **Misprint** in nt26 at the proof of Lemma 5.8, items (7)–(9), p. 44: the source states these hypotheses of Theorem 4.1 at the original embedding `ι`; it should be `ι_l`, the embedding fixed at the start of that proof; affects nothing.

## For the human reviewers

- none
