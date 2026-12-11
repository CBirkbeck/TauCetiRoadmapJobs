# Review of DerivedModuleAlgebra (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 178 changed lines since `32c9f79`. The folder is byte-for-byte what the previous review read, so I recomputed the two new units independently rather than rely on it: §S.2 (homological edge morphisms and the five-term sequence) against §S.1, and §1.10 (completion of unbounded complexes with bounded torsion) against §§1.1–1.5, together with the two consumer sentences and the description. Every law, route and Check holds, the Tau Ceti inputs exist at the pin, and no other roadmap or pinned library states either unit. There are no findings. The previous review's small correction (the open #5313 adds the same theorem as §S.2 under the id §0.26) and its format note are both still open; neither blocks, and nothing is left for a human to decide.

## C01 — The open pull request #5313 still adds §S.2's theorem to this README as §0.26, and the description still does not say so

If both pull requests merge as they stand, this README states the homological edge morphisms and five-term sequence twice, and the new consumer sentence (lines 2924–2925: CohomologyOfGroups uses §S.2 "in its §§6.3, 6.4 and 6.7") names an id CohomologyOfGroups will not cite.

How I know, read again at today's heads:
- At #5313's head this README has "### 0.26 Homological edge morphisms and the five-term sequence" (its line 1177), with the same double complex, the same two edge morphisms and the same exact sequence.
- At that head CohomologyOfGroups cites "DerivedModuleAlgebra §0.26" in 6.4 (line 1406), 6.7 (line 1541) and its ownership paragraph (line 2222), and the token `homological-low-degree` is gone.
- At this head CohomologyOfGroups still carries the token in 6.3, 6.4 and 6.7 (lines 1385, 1405, 1540), and no roadmap on main or at an open head cites §S.2.

The description's table row "CohomologyOfGroups (§S.2, token kept)" and its sentence "They become citations once those have merged" (with #5313 among "those") therefore describe an outcome #5313 does not produce. The merge-order block does say that whichever of the two merges second is rebased on the first, but not that the two state the same theorem.

The smallest repair is in the description: let the row read "CohomologyOfGroups (§S.2; #5313 answers the same request with §0.26, and the second of the two to merge drops its own section and consumer sentence and cites the other's id)". If §S.2 is the one dropped, its clauses that §0.26 lacks are worth carrying over: the edge maps on classes, the image of `e_n` and kernel of `e′_n`, the degree-zero isomorphism, and the single-column and single-row Checks.

## N01 — The guide to the layers does not place §S.2 or §1.10

"How to read the build" names only §S.1 for the double complex (line 63) and gives Layer 3 as "Sections 1.1–1.9" (line 64). One added line after line 68 would place both, for example: "§S.2 gives the homological edge morphisms and five-term sequence of §S.1, and §1.10 the completion of unbounded complexes with bounded torsion."

## Verified sound

Previous review (of head `f451ded`): accepted with no findings, one small correction and one format note. C01 (the §0.26 duplicate): not repaired; the description's row is unchanged and #5313's head still has §0.26; it stands above. N01 (the guide): not repaired; lines 61–68 are unchanged; it stands above. `git diff f451ded 9998ec0` on the folder is empty.

The change: 178 insertions, 0 deletions, README only. No layer or item of the README at the merge base is removed, retitled or renumbered. The ids `S.2` and `1.10` do not occur in the README at `32c9f79` or on main (`2824601`); §S.2 closes the run of `S` units in Layer 1 and §1.10 follows §1.9 at the end of Layer 3. #5331 numbers its Layer 3 additions 1.11–1.14, so no id clashes.

Adversarial pass (homological `d_r` of bidegree `(−r, r−1)`; `F_p Tot_n = ⊕_(i≤p) C_(i,n−i)`):

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §S.2 ends of the filtration | `p = −1`, `p = n` | empty sum, so `F_(−1)H_n = 0`; all of `Tot_n`, so `F_nH_n = H_n` | True | none |
| §S.2 no `d_r` at the edges, `r ≥ 2` | leaving `(0,n)`; entering `(n,0)` | target column `−r < 0`; source `(n+r, 1−r)`, row `< 0` | True | none |
| §S.2 image of `e_n`, kernel of `e′_n` | `E^∞_(0,n) = F_0/F_(−1)`, `E^∞_(n,0) = F_n/F_(n−1)` | image `F_0H_n`; kernel `F_(n−1)H_n` | True | none |
| §S.2 degree 0 | `(0,0)` | `d_2` in from `(2,−1) = 0`, none out: `E² = E^∞ = F_0H_0 = H_0`; `e_0 e′_0 = id` | True | none |
| §S.2 `e_n` on classes | column `C_(0,•) → Tot C` | `E²_(0,n) = coker(E¹_(1,n) → E¹_(0,n))`, a quotient of `H_n(C_(0,•))`; `d_h = 0` on column 0, so a chain map | True | none |
| §S.2 `e′_n` on classes | `Tot_n → C_(n,0) → H_0(C_(n,•))` | `(n−1,0)` part of `Dx` is `d_h x_(n,0) ± d_v x_(n−1,1)`; second term dies in `H_0`; chain map | True | none |
| §S.2 five-term exactness | `(2,0)`, `(0,1)`, `(1,0)` | `E^∞_(2,0) = ker d_2` (`d_3` lands in column `−1`); `E^∞_(0,1) = coker d_2` (`d_3` from `(3,−1)`); `E^∞_(1,0) = E²` | Exact at all four places | none |
| §S.2, non-split `H₁` over `ℤ` | `e (0,1)`, `y (0,2)`, `b (1,0)`, `x (1,1)`; `d_v y = 2e`, `d_v x = 2b`, `d_h x = −e` | `E²_(0,1) = E²_(1,0) = ℤ/2`, `E²_(2,0) = 0`; `H₁ = ℤ²/⟨2e, −e−2b⟩ = ℤ/4`: `0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` | Exact | none |
| §S.2 Check, single column | `C_(p,q) = 0`, `p > 0` | `E²_(1,0) = E²_(2,0) = 0`; `e_1 : H_1(C_(0,•)) ≅ H₁(Tot)` | True | none |
| §S.2 Check, single row | `C_(p,q) = 0`, `q > 0` | `H_0^v(C) = C_(•,0) = Tot C`; `e′_n = id` | True | none |
| §S.2 Check, `d_2` needed | `a (2,0)`, `b (1,1)`, `c (1,0)`, `e (0,1)`; `a ↦ c`, `b ↦ c`, `b ↦ e` | column 1 acyclic; `E² = R` at `(2,0)`, `(0,1)`, `0` at `(1,0)`; `Tot` acyclic: `0 → R → R → 0 → 0 → 0` | `d_2` iso; with `0` not exact at `E²_(2,0)` | none |
| §1.10 Koszul unit | `f = 1`; `f = 0` | `K(1)` acyclic, `Rlim = 0 = Λ_(1)M`; `K(0) = A ⊕ A[1]`, zero transitions on `A[1]`, `Rlim = M` | True | none |
| §1.10 degreewise law, kernel tower | `M⊗K(f^n) → M/f^nM` | kernel terms `M^(j+1) ⊕ f^nM^j`; quotient by `M[f^n][1]` is the cone of `id` on `f^nM`, acyclic; transitions `f`, zero after `c_i` steps per degree | `1 − shift` bijective degreewise; `Rlim = 0` | none |
| §1.10 degreewise law, instance | `ℤ`, `f = p`, `M = [ℤ --p→ ℤ]` | `M^∧ = [ℤ_p --p→ ℤ_p] ≃ F_p[0] = Λ_p(F_p[0])` | True | none |
| §1.10 cohomology law | `0 → H^i/f^n → H^i(M⊗K(f^n)) → H^(i+1)[f^n] → 0` | `lim` of right term `0` (bound on `H^(i+1)`): `lim = H^i(M)^∧`; `lim¹ H^(i−1)(M⊗K) = 0` (surjective left, bound on `H^i`) | True; agrees with StacksMA Lemma 15.95.6 | none |
| §1.10 torsion law | `T = N[f^∞]`, `f^cT = 0` | `0 → T → N^∧ → (N/T)^∧ → 0`; `(N/T)^∧` `f`-torsion-free (`fx_(n+1) ∈ f^(n+1)Q ⇒ x_n = 0`); `H^(−1)` of `N^∧ ⊗ K(g)` is `N^∧[g] = 0`; `N^∧/g = (N/g)^∧` | True | none |
| §1.10 two parameters | `ℤ[q]`, `f = q−1`, `g = p`, `M = ℤ[q][0]` | conditions hold (`c = 0`); `(ℤ[q]^∧_f)^∧_p = ℤ_p[[q−1]] = Λ_(p,q−1)ℤ[q]`; `H^j(M)^∧_f` `g`-torsion-free, so bound `0` for `g` | True | none |
| §1.10 Check 1 | `N = ℤ[1/p]/ℤ` | `N^∧_p = 0`; Koszul `H^(−1) = N[p^n] ≅ ℤ/p^n`, surjective `×p`, `H^0 = 0`: `Λ_p(N[0]) = ℤ_p[1]` | True; StacksMA Example 15.95.5 | none |
| §1.10 Check 2 | same, `i = −1` | `H^(−1)(M) = 0`, `H^0 = N` unbounded; `H^(−1)(Λ) = ℤ_p ≠ 0^∧` | hypothesis on `H^(i+1)` needed | none |
| §1.10 Check 3 | `M^i = ℤ/p^i`, `i ≥ 1`, `d = 0` | bounds `c_i = i`, none uniform; cohomology killed by `p^i`, so complete; `M^∧ = M = Λ_pM` | True | none |
| §1.10 Check 4 | `f = 1`; `f = 0` | `N/1^nN = 0`; at `f = 0`, `c = 1` works (`c = 0` fails for `n ≥ 1`), `N/0 = N` | True | none |
| §1.10 Check 5 | `ℤ[q]/(q²−1)`, `f = q−1`, `g = 2` | `N = {(a,b) : a ≡ b (2)}`, `f = (0,−2)`; torsion `{(a,0) : 2 ∣ a}`, `f`-killed; `f^nN = 0 × 2^nℤ`; `N^∧ = {(a,β) ∈ ℤ×ℤ₂}`, index 2; `|N^∧/2| = 4 = |𝔽₂[f]/(f²)|` | True | none |
| Consumer sentences (lines 2924–2926) | CohomologyOfGroups, QWittVectors at this head | token in 6.3, 6.4, 6.7 with its contract on §S.1; QWittVectors §9.5 *Needs* cites §1.10 (line 1197) | True at this head | C01 |

Downstream use (the uses the new units serve):
- Downstream use: QWittVectors §9.5, 6 clauses: unbounded `ℤ[q]`-complex → §1.10 with `A = ℤ[q]`; three torsion conditions on terms and cohomology → torsion law with `f = q−1`, `g = p`; termwise completion represents `Λ_f` → degreewise law; `H^i(Λ_f M) ≅ H^i(M)^∧` → cohomology law; `(p, q−1)`-completion → two-parameter law; reduction mod `p` and naturality → third clause of the torsion law and "natural in maps of complexes".
- Downstream use: CohomologyOfGroups 6.7, 4 clauses: first-quadrant chain double complex → its 6.3; `E²_(p,q) = H_p(H_q(C))` → §S.1 homological form; edge maps and exactness → §S.2; naturality for 6.4 → §S.2's naturality bullet.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §S.2 | DerivedModuleAlgebra §S.1 | yes, line 879 | yes: increasing filtration, bidegree of `d_r`, `E^∞ ≅ F_p/F_(p−1)`, finiteness (lines 915–924) | internal; the unit cites no other roadmap |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes, lines 573, 1860, 2019, 2059, 2137 | yes: `Rlim` and Milnor sequences (1.1), closure and cohomology criterion (1.2), unit and universal property (1.3), Koszul tower (1.4) | internal; the unit cites no other roadmap |

Counts:
- Source locators: the new units cite none; their routes are written out. Cross-read in StacksMA: Lemma 15.93.18 (Tag 0920, StacksMA line 12293), Example 15.95.5 (Tag 0BKG, line 12563) and Lemma 15.95.6 (Tag 0H32, line 12579); all three agree with §1.10 and with §1.4's locator.
- Library declarations opened at the Tau Ceti pin `f98bd9c`, all present in the namespaces the README gives: the four `HomologicalComplex₂.columnFiltration…` declarations (SpectralSequence/Bicomplex/Basic.lean, SecondPage.lean, Naturality.lean); `CategoryTheory.Abelian.SpectralObject.EInftyToAbutment`, `abutmentToEInfty` (SpectralObject/Edge.lean); `CochainComplex.homologyMap_comp_spectralSequencePageXToEInfty_EInftyToAbutment` (SpectralSequence/Filtered/Edge.lean); the two `TauCeti.derivedComplete_…` theorems (RingTheory/AdicCompletion/DerivedComplete.lean); `TauCeti.ModuleTower.derivedLimit`, `derivedLimitIsoLimComplex` (Tower/DerivedLimit.lean); `subsingleton_limOne_of_isMittagLeffler` (Tower/MittagLeffler/Basic.lean); the six-term sequence (Tower/Exact.lean).
- Duplication by object: Tau Ceti's five-term sequence (SpectralSequence/FirstQuadrant.lean) is cohomological only; neither pinned library has a termwise-completion or bounded-torsion comparison for unbounded complexes. §1.5's bounded-torsion headline is a different statement (torsion of `A`, on a K-flat model). Searching every roadmap on main and at the open heads finds the two statements only here and in #5313's §0.26 (C01).
- Cross-roadmap: read QWittVectors §9.5 and CohomologyOfGroups 6.3, 6.4, 6.7 at this head; DerivedModuleAlgebra and CohomologyOfGroups at #5313's head; DerivedModuleAlgebra at #5331's head (1.11–1.14, no shared object).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). The file is unchanged since the merge base, so no signature or padding question arises from the change.
- Automatic checks: all of the worker's pass. My own run passes every check on this folder; its one failing class is set aside below. Nothing changes outside the pull request's ten folders.
- Seeded sample: of the fifteen targets only 1.10 lies in the change, and it carries no source locator. 0.1, 0.2, 0.2.1, 0.2.2, 0.4, 0.9, 0.11, 0.16, 0.17, 1.1, 1.5, 1.6, 1.7 and 1.8 are untouched and unaffected; §§1.1, 1.4 and 1.5 were read as inputs of §1.10. The README flags no locator as unverified.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII (and CohomologyOfGroups, the consumer); none states the homological edge morphisms and five-term sequence or the completion of unbounded complexes with bounded torsion; the one shared object is §0.26 of this same roadmap in #5313, owner to be whichever merges first (C01).

Source independence: changed passages only; 7 passages (statement, route and Checks of §S.2; laws, routes and Checks of §1.10; the consumer sentences) compared with 1 source (StacksMA §§15.93 and 15.95, the nearest text; the units cite none), none shared beyond formulas and standard terms; largest share StacksMA, 45 of 211 bracketed citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner 2024, per that README), in the setting of Bhatt–Scholze 2019 derived completion; §S.2 supplies the Hochschild–Serre homological five-term sequence of CohomologyOfGroups 6.7 (Hochschild–Serre 1953). Rests on the READMEs and StacksMA §15.95.

## Not verifiable

- NSW (2.1.1), cited by the untouched §S.1 for the cohomological five-term sequence: the cached text is the book's landing page only. §S.2 does not cite it.
- IllusieCC is settled as uncertified; the change does not touch it.

Automatic checks set aside as false positives: my own run of the checks, made without the pull request's folder list, reported the changes in BelyiMaps, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors and SporadicOrders as changes outside the folder; they are folders of this same pull request, each with its own review.

## Source issues

- none

## For the human reviewers

- none
