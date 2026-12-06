# Review of CohomologyOfFunctorsOnTestRings (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 338 changed lines since `c5393aa`. Accepted with no finding. The folder is the same as at the head the previous review read, and the derivations the change adds to the comparison layer were checked again against the supplier sections as they are now and on degenerate cases: 8.5 (d), (e) from proper base change, 8.6 (c) from smooth base change, 8.8 (c), (e) from the projective bundle formula and the tilted theory, and the comparison of `ℙ^d` moved into 8.4. There is one small correction (the description leaves out several changes to this folder) and two format notes (one on untouched text), none blocking. Two facts are left for the human reviewers.

## C01 — The description lists only the four new derivations among this folder's changes

The description names this roadmap once: "A derivation that needs an identification made only in a layer "Comparison with the standard theory" is stated there, … CohomologyOfFunctorsOnTestRings 8.5 (d), (e), 8.6 (c), 8.8 (e)". The folder's change does more, and a reader comparing with `main` meets the rest without warning:

- The headings of 3.4 and 8.3 are retitled, and the object is renamed "the `ℓ`-adic cohomology on test rings" (overview, 3.4, 3.5, 8.3).
- 8.8 (c) now states its hypotheses on `A`, and its route proves `π*(1)·η ≠ 0` from the tilted theory (5.4 (c)) instead of from 5.5 (c).
- The comparison of the functor `ℙ^d` of 7.2 with `ℙ^d_k` moves from 8.8 (a) to 8.4.
- 8.2 (c) cites 2.3 (d) and no longer lists 5.6.
- 1.4 (a) gains a paragraph on why properness is defined for functors.

A sentence such as the following would cover them: "In CohomologyOfFunctorsOnTestRings, 3.4 and 8.3 are retitled under the same numbers (the `ℓ`-adic cohomology on test rings); 8.8 (c) takes the non-vanishing of `η` from the tilted theory of 5.4 (c), so that 8.8 (e) does not depend on 5.5; the comparison of `ℙ^d` moves from 8.8 (a) to 8.4; 8.2 no longer needs 5.6; and 1.4 (a) explains why properness is a condition on functors."

## N01 — Two new routes re-derive facts about valuation rings of algebraically closed fields that suppliers on `main` state

The route of 8.5 (d) (i) (lines 1842–1846) proves that `Γ(Spec D, −)` is the stalk at the closed point; ArcTopologyAndDescent §6.1 states this for torsion sheaves on an aic valuation domain. The route of 8.6 (c) (lines 1928–1930) re-argues that `A_𝔭` is henselian; ClassicalAdicEtaleCohomology §6.1 states that a valuation ring whose fraction field is algebraically closed is strictly henselian. Both routes could cite those sections and keep only the steps particular to them.

## N02 — Untouched text: the route of 8.1 (a) re-argues the same henselianity

At README 8.1, lines 1647–1649, the route proves that `A_𝔭` is henselian from the splitting of monic polynomials; ClassicalAdicEtaleCohomology §6.1 states it, and ArcTopologyAndDescent §6.1 uses it from there. This is for a separate pull request.

## Previous findings

The previous review of this folder had no finding, one small correction and two format notes; the folder has not changed since the head it read.

- C01 (the description names only the four derivations): not repaired. The description still names this roadmap only in the sentence quoted above; raised again as C01.
- N01 (8.5 (d) (i) and 8.6 (c) re-derive supplier facts): not repaired; the routes read as before ("is henselian, so the map to `κ(𝔭)` from the étale `A_𝔭`-algebra … lifts to `A_𝔭`"). Raised again as N01.
- N02 (untouched 8.1 (a)): the text is untouched; raised again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.5 (d) (i), closed fibre | `D` valuation ring of `ℚ̄`, `X = Spec D[x]/(x² − a)`; control `X = Spec D[1/π]` | `a ∈ 𝔪∖0`: `H⁰ = ℤ/ℓ` on `X` and on `Spec κ[x]/x²`; `a` unit, residue characteristic odd: `(ℤ/ℓ)²` both; control: `ℤ/ℓ` against `0` | holds; properness needed |
| 8.5 (d) (ii), extension of algebraically closed fields | `ℙ¹`, an elliptic curve `E`, `ℚ̄ → ℂ` | `H²(ℙ¹) = ℤ/ℓ` both sides; `H¹(E) = (ℤ/ℓ)²` both sides; no invertibility of `ℓ` used by §F.2.1 | holds |
| 8.5 (d) (iii), open zero sets | `T = κ₁ × κ₂`, `X = Spec D`, `x = (1, 0)`; `x = 0` | zero set `{𝔭₂}`, open and closed; `x = 0`: all of `Spec T`, and conversely all stalks zero forces `x = 0` | holds |
| 8.5 (e), the closed subscheme `Z` | `d = 0`; `d = 1`, `I = 0`; rows `(1, v)`, `(s, 1)` | `(1, v) = (1 + 0·v, v)`, `(s, 1) = (1 + (s − 1)·1, 1)`; on the overlap `(1, t) = t·(t⁻¹, 1)`, one point, one ideal; `d = 0`: `Z = Spec A/I_A` | consistent; holds |
| 8.6 (c), smooth base change | `Y = 𝔾_m` over `ℤ`, `A` over `p ≠ ℓ`; control `Y = Spec ℤ[x]/(x² − p)` | `H¹ = ℤ/ℓ` over `A` (`A^×` is `ℓ`-divisible, `Pic A[t^±] = 0`) and over `Ω`; control `H⁰`: `ℤ/ℓ` against `(ℤ/ℓ)²` | holds; smoothness needed |
| 8.6 (c), `Rg_*ℤ/ℓ = ℤ/ℓ` for `g : Spec Ω → Spec A` | `U = D(f)`, `f ≠ 0`; `U` étale affine | `D(f) ×_A Spec Ω = Spec Ω`, sections `ℤ/ℓ`; `U_Ω` a finite union of `Spec Ω`, `H^q = 0` for `q > 0` | holds |
| 8.8 (c), `u` a unit | `A` valuation ring of `ℚ̄` over `p ≠ ℓ`; `N = 𝔪/ℓ♭𝔪` | `H²(ℙ¹_A) = H²(A) ⊕ H⁰(A)·c₁ = 0 ⊕ ℤ/ℓ`; `(ℓ♭)^{1/2} ∈ 𝔪∖ℓ♭𝔪` (valuation `1/2 < 1`), so `N ≠ 0` | holds; non-zero in `ℤ/ℓ` is a unit |
| 8.8 (c) against 5.4 (c) | hypotheses on `A` | 5.4 (c): aic local domain, `ℓ ∈ A^×`, a map `A → ℂ_ℓ`; 8.8 (c) adds divisibility and injectivity, so 5.4 (c) applies | consistent |
| 8.8 (e), Leray–Hirsch at every `S` | `S = ℤ[h_c]`, `c = κ₁ × κ₂`; `S = 0` | ranks in degrees 0, 1, 2: `2, 0, 2` on `h_c × ℙ¹` and on `LC(c) ⊕ LC(c)·η`; `S = 0`: both zero | agrees |
| 8.4, Hodge cohomology of `ℙ^d` | `d = 0, 1` | `d = 1`: `H⁰(𝒪) = k`, `H¹(Ω¹) = k`, others `0`; `d = 0`: `k` in degree `0` | consistent with 8.4 |
| 4.3, *In standard terms* (changed sentence) | extension `S → T` of algebraically closed fields, `W` proper | proper base change (§F.2.1) at the geometric point `Spec T → Spec S` gives the invariance; §F.2.2 not needed | the new citation is right |
| Layer 8 introduction: the derivations avoid 4.3, the 4.4 criterion, 5.2, 5.5, 5.6 (b) | *Needs:* lines of 8.2, 8.5, 8.6, 8.8, 5.4 | none lists 4.3, 5.2 or 5.5; 8.5 lists 4.4 for its definition; 8.8 lists 5.6 for 5.6 (a) only; 8.2 no longer lists 5.6 | non-circular |
| 1.4 (a), the paragraph on `W_z` | 4.1 at this head | `W_z` is a quotient of `h_T`; a field point comes from a place and a map of residue fields (4.1 (b)); proper (4.1 (a)) | agrees with 4.1 |

- Source locators checked in the text: Stacks Project, Tag 095S (§59.91; Theorem 59.91.11, tag 095T, stacks-etale-cohomology line 8827: `f` proper, any `g`, torsion sheaves); Tag 0EYQ (§59.89; Theorem 59.89.2, tag 0EYU, line 8188: `f` smooth, `g` quasi-compact and quasi-separated, torsion of orders invertible on the base); Bhatt–Mathew, Proposition 5.2, Lemma 5.3 and Theorem 5.4 (BM21 lines 1535, 1556, 1560). Each supports the use made of it.
- [ShortProof] pointers: all 38 pointer paragraphs of the README (246 declaration names) resolve to declarations in the named files of `lsernau/grh-lean` at `72fead1`, among them those of the sampled 1.3, 1.4, 2.2, 2.5, 2.7, 3.3, 3.4, 4.1, 4.4, 5.4, 7.2, 7.4. The sampled 8.1, 8.5, 8.8 carry no pointer; their locators are the Stacks tags and supplier sections above.
- Cross-roadmap citations resolved on `main`: EtaleCohomologyFoundations §§F.1, F.2.1 (geometric-stalk form, no invertibility hypothesis), F.2.2, F.3, F.4.2, F.4.4, 0.9; SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15; ArcTopologyAndDescent §§0.1, 3.10, 6.1; ClassicalAdicEtaleCohomology §6.1; PrismaticCohomology §2.0; IndexTheory §8.3; ComplexComparisonPartII §C1.9; ComplexKahlerGeometry §§2.4, 2.5. At this head: PadicComparisonForFunctorCohomology §§1.1, 1.3, 2.1, 3.1, 3.2, 4.1–4.3, 5.1, 5.4, 6.1, 6.3, 6.5. This README cites no section of CrystallineRepresentationsAndKisinModules.
- Library at the pin: neither `IsDerivedComplete` nor `IsAbsolutelyIntegrallyClosed` occurs in the pinned Mathlib or Tau Ceti, which agrees with the untouched notes of 3.4 and "What the library already provides". The change names no new library declaration.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` is silent. The file is unchanged and declares nothing (its docstring names the five headlines and what each lacks), so no one-tactic probe and no `#check` comparison applies; the statements the change adds concern étale cohomology of schemes and of test rings, not statable at the pins.
- Downstream use: AbelianSchemesWithThetaStructuresAndTheirCohomology cites §8.5 (d) (i) and §8.6 for the bijectivity of restriction to the closed fibre and of pull-back to `Ω`, 4 clauses: `A` an aic valuation ring with `ℓ ∈ A^×` → hypotheses of 8.5 (d) (i); `Y ×_R Spec A` proper over `A` → 8.5 (d) (i) with `D = A`; pull-back to `Ω` for smooth quasi-compact quasi-separated `Y` → 8.6 (c); étale cohomology of both sides → 8.2.
- Overlap check: read PadicComparisonForFunctorCohomology (this head), ArcTopologyAndDescent and AbelianSchemesWithThetaStructuresAndTheirCohomology, and EtaleCohomologyFoundations and ClassicalAdicEtaleCohomology on `main`. Proper and smooth base change: owned by EtaleCohomologyFoundations §§F.2.1, F.2.2, cited and specialised in 8.5 (d), 8.6 (c). Strict henselianity of valuation rings of algebraically closed fields: owned by ClassicalAdicEtaleCohomology §6.1 (N01, N02). `Vⁿ` as `ℓ`-adic étale cohomology: owned here (8.3), consumed by PadicComparisonForFunctorCohomology Layer 8. Nothing else shared.

Source independence: changed passages only. 7 passages compared with 3 sources: the statements and routes of 8.5 (d) and 8.6 (c) and the Origins of 8.5 and 8.6 against Stacks Theorems 095T and 0EYU, and the route of 8.6 (c) against Bhatt–Mathew Lemma 5.3; nothing shared beyond the standard hypotheses. The routes of 8.8 (c), (e), 8.4 and 1.4 (a) cite no source text. Largest share: [ShortProof], 38 pointer paragraphs, more than any other source. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 identifies this cohomology with torsion étale cohomology through v-descent (Bhatt–Mathew 2021, Proposition 5.2, Theorem 5.4) and derives 4.3 and 5.6 (b) for schemes from proper and smooth base change (SGA 4 XII, XVI; Stacks §§59.89, 59.91), which the ShortGRH route uses for Galois representations. Rests on the README's statement of purpose and on BM21 §5.

## Not verifiable

- SGA 4, Exposé XII, 5.1 and Exposés XV 2.1, XVI 1.2 (Origins of 8.5 and 8.6): no legal copy in the sources cache (Lecture Notes in Mathematics 305 is paywalled). The content was checked in Stacks Tags 095S and 0EYQ.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators is [ShortProof], a public formal-proof repository (folder `grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; its pointers were checked, its wording was not compared this round.
- The description says Layer 7 of CrystallineRepresentationsAndKisinModules "keeps all six sections and 29 statements"; at this head that README has Layers 1–6 only, and `TauCetiRoadmap/ShortGRH/README.md` line 247 says it "has no such layer". This folder cites none of it.
