# Review of CohomologyOfFunctorsOnTestRings (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 338 changed lines since `c5393aa`. Accepted with no finding: the new derivations in the comparison layer hold against the supplier sections they cite (EtaleCohomologyFoundations §§F.2.1, F.2.2, 0.9; PadicComparisonForFunctorCohomology §§2.1, 5.1) and on degenerate cases. These are 8.5 (d), (e) from proper base change, 8.6 (c) from smooth base change, and 8.8 (c), (e) from the projective bundle formula and the tilted theory. They do not pass through 4.3, 5.2, 5.5 or 5.6 (b), and they fit their one consumer, AbelianSchemesWithThetaStructuresAndTheirCohomology 10.10 (c); the comparison of `ℙ^d` moved into 8.4 is sound. There is one small correction (the description leaves out several changes to this folder) and two format notes (one on untouched text), none blocking. Two facts are left for the human reviewers: the description is written for a later head, and [ShortProof] holds the largest share of the source locators.

## C01 — The description lists only the four new derivations among this folder's changes

The description names this roadmap once: "A derivation that needs an identification made only in a layer "Comparison with the standard theory" is stated there, … CohomologyOfFunctorsOnTestRings 8.5 (d), (e), 8.6 (c), 8.8 (e)". The folder's change does more than that. A reader comparing with `main` meets these changes without warning:

- The headings of 3.4 and 8.3 are retitled, and the object is renamed "the `ℓ`-adic cohomology on test rings" (overview, 3.4, 3.5, 8.3).
- 8.8 (c) now states its hypotheses on `A`, and its route proves `π*(1)·η ≠ 0` from the tilted theory (5.4 (c)) instead of from 5.5 (c).
- The comparison of the functor `ℙ^d` of 7.2 with `ℙ^d_k` moves from 8.8 (a) to 8.4.
- 8.2 (c) cites 2.3 (d) and no longer lists 5.6.
- 1.4 (a) gains a paragraph on why properness is defined for functors.

A sentence such as the following would cover them: "In CohomologyOfFunctorsOnTestRings, 3.4 and 8.3 are retitled (the `ℓ`-adic cohomology on test rings); 8.8 (c) takes the non-vanishing of `η` from the tilted theory of 5.4 (c), so that 8.8 (e) does not depend on 5.5; the comparison of `ℙ^d` moves from 8.8 (a) to 8.4; 8.2 no longer needs 5.6; and 1.4 (a) explains why properness is a condition on functors."

## N01 — Two new routes re-derive facts about valuation rings of algebraically closed fields that suppliers on `main` state

The route of 8.5 (d) (i) (lines 1842–1846) proves that `Γ(Spec D, −)` is the stalk at the closed point. ArcTopologyAndDescent §6.1 states this for torsion sheaves on an aic valuation domain. The route of 8.6 (c) (lines 1928–1930) re-argues that `A_𝔭` is henselian. ClassicalAdicEtaleCohomology §6.1 states that a valuation ring whose fraction field is algebraically closed is strictly henselian. Both routes could cite those sections and keep only the steps particular to them.

## N02 — Untouched text: the route of 8.1 (a) re-argues the same henselianity

At README 8.1, lines 1647–1649, the route proves that `A_𝔭` is henselian from the splitting of monic polynomials. ClassicalAdicEtaleCohomology §6.1 states it, and ArcTopologyAndDescent §6.1 uses it from there. The previous review of this folder raised the same point (its N01). This is for a separate pull request.

## Previous findings

The previous review of this folder had no finding and one format note.

- N01: not repaired. 8.1 (a) still reads "It is henselian, since a monic polynomial over `A_𝔭` splits into linear factors whose roots, being integral over the integrally closed `A_𝔭`, lie in it". This text is untouched and the change does not affect it, so it is raised again above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.5 (d) (i), closed fibre | `D` valuation ring of `ℚ̄`, `X = Spec D[x]/(x² − a)`; control `Spec D[1/π]` | `a ∈ 𝔪∖0`: `H⁰ = ℤ/ℓ` on `X` and on `Spec κ[x]/x²`; `a` unit: `(ℤ/ℓ)²` both; control: `ℤ/ℓ` against `0` | holds; properness needed |
| 8.5 (d) (ii), extension of algebraically closed fields | `ℙ¹`, an elliptic curve `E`, `ℚ̄ → ℂ` | `H²(ℙ¹) = ℤ/ℓ` both sides; `H¹(E) = (ℤ/ℓ)²` both sides | holds |
| 8.5 (d) (iii), open zero sets | `T = κ₁ × κ₂`, `X = Spec D`, `x = (1, 0)`; `T` rank-one valuation ring, `X = ℙ¹`, `x = c₁` | zero set `{𝔭₂}`, clopen; for `c₁` the zero set is `∅`; all of `Spec T` only for `x = 0` | holds |
| 8.5 (e), the closed subscheme `Z` | `d = 0`; `d = 1`, `I = 0`; `d = 1`, `I = (v)` on chart `(1, v)`, `(1)` on `(s, 1)` | `Z = Spec A/I_A`; `Z = ℙ¹_A`; on the overlap `(v)A[v^±] = (1)`, so the ideals glue to one section | consistent; holds |
| 8.6 (c), smooth base change | `Y = 𝔾_m` over `ℤ`, `A` over `p ≠ ℓ`; control `Y = Spec ℤ[x]/(x² − p)` | `H¹ = ℤ/ℓ` over `A` (`A^×` `ℓ`-divisible, `Pic = 0`) and over `Ω`; control `H⁰`: `ℤ/ℓ` against `(ℤ/ℓ)²` | holds; smoothness needed |
| 8.8 (c), `u` a unit | `A` valuation ring of `ℚ̄` over `p ≠ ℓ`; `N = 𝔪/ℓ♭𝔪` | `H²(ℙ¹_A) = H²(A) ⊕ H⁰(A)·c₁ = 0 ⊕ ℤ/ℓ`; `(ℓ♭)^{1/2} ∈ 𝔪∖ℓ♭𝔪`, so `N ≠ 0` | holds; non-zero in `ℤ/ℓ` means a unit |
| 8.8 (c), the step `η′·π*(y′) = π*(y′)·η_M` | diagram order of the Conventions | both sides lie in `Ext²(LC∘γ∘π, M∘π)`; both pull back to `y′` along `x ↦ x ⊗ ε` (5.1 (b)) | consistent |
| 8.8 (e), Leray–Hirsch at every `S` | `S = ℤ[h_c]`, `c = κ₁ × κ₂`; `S = 0` | ranks in degrees 0, 1, 2: `2, 0, 2` on `h_c × ℙ¹` and on `LC(c) ⊕ LC(c)·η`; `S = 0`: both zero | agrees |
| 8.4, Hodge cohomology of `ℙ^d` | `d = 0, 1` | `d = 1`: `H⁰(𝒪) = k`, `H¹(Ω¹) = k`, others `0`; `d = 0`: `k` in degree `0` | consistent with 8.4 |
| Layer 8 introduction: the derivations avoid 4.3, the 4.4 criterion, 5.2, 5.5, 5.6 (b) | *Needs:* closure of 8.5, 8.6, 8.8, 5.4, 5.3; PadicComparison §§1.1–1.3, 2.1, 3.1, 3.2, 5.1, 5.4, 6.1 | none lists 4.3, 5.2 or 5.5; 4.4 serves its definition, 5.6 only 5.6 (a); 8.2 now cites 2.3 (d) | non-circular |
| 1.4 (a), the paragraph on `W_z` | 4.1 at this head | `W_z` is the quotient of `h_T`; a field point comes from a local `O′ → K` through the residue field (4.1 (b)); proper (4.1 (a)) | agrees with 4.1 |

- Source locators checked: Stacks Project, Tag 095S (§59.91, the proper base change theorem, Theorem 095T); Tag 0EYQ (§59.89, smooth base change, Theorem 0EYU: `f` smooth, `g` qcqs, torsion invertible on the base); Bhatt–Mathew, Proposition 5.2 and Theorem 5.4 (pp. 37–38). Each supports the use made of it here.
- Cross-roadmap citations resolved: EtaleCohomologyFoundations §F.2.1 (geometric-stalk form, no invertibility hypothesis), §F.2.2, §0.9 (projective bundle formula on qcqs schemes with `n` invertible); SchemeAndStackFoundations §§0.9, 0.14; PadicComparisonForFunctorCohomology Conventions (`p♭`), §§1.1, 2.1 (c), 5.1 (b); ArcTopologyAndDescent §6.1; ClassicalAdicEtaleCohomology §6.1.
- Library at the pin: Tau Ceti `2fd255d` has neither `IsDerivedComplete` nor `IsAbsolutelyIntegrallyClosed`, which agrees with the untouched notes of 3.4 and "What the library already provides". The change names no new Mathlib declaration.
- Automatic checks: all passed on this head. A run against `main` lists only the files of the family's other folders and its index, which belong to this pull request. Dependency check: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0. The file is unchanged (37 lines, no declaration), so no one-tactic probe and no `#check` comparison applies. The new statements concern étale cohomology of schemes or test rings, which are not statable at the pins, as the module docstring says.
- Downstream use: AbelianSchemesWithThetaStructuresAndTheirCohomology 10.10 (c), bijectivity of restriction to the closed fibre and of pull-back to `Ω` on `Hⁿ(−, ℤ/ℓ^m)` for `Y` proper and smooth over a Noetherian `R`. It has 5 clauses:
  - `A` an aic valuation ring with `ℓ ∈ A^×` → the hypotheses of 8.5 (d) (i);
  - `Y ×_R Spec A` proper over `A` → 8.5 (d) (i) with `D = A`;
  - the closed-fibre bijection for `ℤ/ℓ` → 8.5 (d) (i);
  - pull-back to `Ω` for smooth qcqs `Y` → 8.6 (c);
  - the step to `ℤ/ℓ^m` → EtaleCohomologyFoundations §F.1 and the five lemma.
- Overlap check: read PadicComparisonForFunctorCohomology (this head), ArcTopologyAndDescent, ClassicalAdicEtaleCohomology, and EtaleCohomologyFoundations and SchemeAndStackFoundations (`main`; their open revisions drop no id cited here). What is shared:
  - proper and smooth base change: EtaleCohomologyFoundations §§F.2.1, F.2.2 own them, and 8.5 (d) and 8.6 (c) cite them and specialise them to valuation rings of `Ω` and test rings;
  - strict henselianity of valuation rings of algebraically closed fields: ClassicalAdicEtaleCohomology §6.1 owns it (N01, N02);
  - `Vⁿ` as `ℓ`-adic étale cohomology: owned here (8.3) and consumed by PadicComparisonForFunctorCohomology Layer 8.

  Nothing else is shared.

Source independence: changed passages only. 8 passages compared with 2 sources: the statements and routes of 8.5 (d) and 8.6 (c), the Origins of 8.5 and 8.6, the route of 8.2 (c) and the paragraph of 4.3, against Stacks §§59.89 and 59.91 (Theorems 0EYU and 095T, Lemmas 0DDF and 0DDG) and Bhatt–Mathew §5. Nothing is shared beyond the standard lists of hypotheses. The routes of 8.8 (c), (e), 8.4 and 1.4 (a) cite no source. Largest share: [ShortProof], 39 of about 85 locators counted by source. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 identifies this cohomology with torsion étale cohomology through v-descent (Bhatt–Mathew 2021, Proposition 5.2, Theorem 5.4) and derives 4.3 and 5.6 (b) for schemes from proper and smooth base change (SGA 4 XII, XVI; Stacks §§59.89, 59.91), used by the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- SGA 4, Exposé XII, 5.1 and Exposés XV 2.1, XVI 1.2 (Origins of 8.5 and 8.6): the sources service finds only the publisher's paywalled page (Lecture Notes in Mathematics 305). The content is corroborated by Stacks Tags 095S and 0EYQ; Tag 095S itself names SGA 4 XII 5.1 as the proof it follows.
- The description names `67bfd4d`, two commits after the head reviewed here. Those commits do not change this folder (empty diff). Their effect on other folders was not reviewed here.

Automatic checks set aside as false positives: a run of the checks against `main` reports the changed files of the other ShortGRH folders and of the family index as changes outside this folder; they belong to the same pull request.

## Source issues

- none

## For the human reviewers

- The description is written for `67bfd4d`, two commits after the reviewed head `8ccf5b3`. The two commits touch other folders of the family and not this one (git diff empty for this folder).
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (folder `grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text. It was not reopened this round.
