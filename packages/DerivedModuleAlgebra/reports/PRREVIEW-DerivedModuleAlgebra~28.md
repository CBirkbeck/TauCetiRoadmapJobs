# Review of DerivedModuleAlgebra (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 178 changed lines since `32c9f79`. I checked the two new units against §§S.1 and 1.1–1.4: §S.2 (homological edge morphisms and the five-term sequence) and §1.10 (completion of unbounded complexes with bounded torsion). I also checked the two consumer sentences and the description. Both units are true as stated: every law, route and Check was recomputed. Their Tau Ceti inputs exist at the pin, nothing in the pinned libraries or another roadmap already states them, and §1.10 covers everything QWittVectors §9.5 takes from it. There are no findings. One small correction is left: the open #5313 adds the same theorem as §S.2 to this README, as §0.26, and points CohomologyOfGroups at it. There is one format note, and nothing is left for a human to decide.

## C01 — The open pull request #5313 adds §S.2's theorem to this README as §0.26 and points CohomologyOfGroups at it, so merging both states it twice

If both pull requests merge as they stand, this README states the homological edge morphisms and five-term sequence twice, as §S.2 and as §0.26. The new consumer sentence would then say CohomologyOfGroups uses §S.2 "in its §§6.3, 6.4 and 6.7", although CohomologyOfGroups would cite §0.26.

How I know:
- At #5313's head, this README has "### 0.26 Homological edge morphisms and the five-term sequence" (its line 1177). It has the same hypotheses, the same two edge morphisms and the same exact sequence `H₂(Tot C) → E²_(2,0) → E²_(0,1) → H₁(Tot C) → E²_(1,0) → 0`.
- At that head, CohomologyOfGroups cites "DerivedModuleAlgebra §0.26" in 6.4, 6.7, its ownership paragraph and its supplier contracts. Its token `homological-low-degree` is gone.
- No roadmap, on main or at any open head, cites §S.2.

This pull request's description says the opposite will happen: the table row "CohomologyOfGroups (§S.2, token kept)" and the sentence "They become citations once those have merged", where #5313 is among "those".

Whichever of the two merges second should drop its own section and its consumer sentence, and cite the other's id.
- If §S.2 goes, its extra clauses would be worth carrying into §0.26: the edge maps on classes, the image of `e_n` and the kernel of `e′_n`, the degree-zero isomorphism, and the single-column and single-row Checks.
- In the description, the row would read "CohomologyOfGroups (§S.2; #5313 answers the same request with §0.26, and the second of the two to merge drops its section)".

## N01 — The guide to the layers does not place §S.2 or §1.10

The guide under "How to read the build" names only §S.1 for the double complex (line 63) and gives Layer 3 as "Sections 1.1–1.9" (line 64). So a reader of the guide does not learn of either new unit. Old lines stay as they are under the rules for additions, but one added line after line 68 would place both. For example: "§S.2 gives the homological edge morphisms and five-term sequence of §S.1, and §1.10 the completion of unbounded complexes with bounded torsion."

## Verified sound

Previous review: the last review of this folder was of #5313. It accepted with no findings, so there is nothing to check as repaired. Its C02 was the same duplicate seen from #5313's side, and it stands here as C01.

The change: 178 insertions and 0 deletions. No layer or item of the README at the merge base is removed, retitled or renumbered, and `Suggested.lean` is unchanged. The ids are free: neither `S.2` nor `1.10` appears anywhere in the README at `32c9f79`. §S.2 ends the run of `S` units in Layer 1, and §1.10 follows §1.9 at the end of Layer 3. The open #5331 numbers its Layer 3 additions from §1.11, so the ids do not clash.

Adversarial pass (homological bidegree of `d_r` is `(−r, r−1)`; increasing column filtration as in §S.1):

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §S.2 filtration ends | `F_p Tot_n = ⊕_(i≤p) C_(i,n−i)` | `p = −1`: empty, so `F_(−1)H_n = 0`; `p = n`: all of `Tot_n`, so `F_nH_n = H_n` | True | none |
| §S.2 no `d_r` leaves `(0,n)` or enters `(n,0)`, `r ≥ 2` | targets and sources | leaving `(0,n)`: column `−r`; entering `(n,0)`: row `1−r < 0`; `d¹` from `(n+1,0)` can be nonzero, so `r ≥ 2` is needed | True | none |
| §S.2 image and kernel of edge maps | `E^∞_(0,n) = F_0/F_(−1)`, `E^∞_(n,0) = F_n/F_(n−1)` | image of `e_n` is `F_0H_n`; kernel of `e′_n` is `F_(n−1)H_n` | True | none |
| §S.2 degree 0 | `(0,0)` | no `d_r`, `r ≥ 2`, in or out, so `E²_(0,0) = E^∞_(0,0) = H_0`; `e_0`, `e′_0` mutually inverse | True | none |
| §S.2 `e′_n` on classes | `Tot_n → C_(n,0) → H_0(C_(n,•))` | `(n−1,0)` component of `Dx` is `d_h x_(n,0) ± d_v x_(n−1,1)`; second term is a vertical boundary, so it is a chain map | True | none |
| §S.2 `E^∞` in degrees 1, 2 | `(1,0)`, `(2,0)`, `(0,1)` | `E^∞_(1,0) = E²`; `E^∞_(2,0) = ker d_2`; `E^∞_(0,1) = coker d_2` (only `d_2` from `(2,0)`) | True | none |
| §S.2 five-term, non-split `H₁` | over `ℤ`: `e (0,1)`, `y (0,2)`, `b (1,0)`, `x (1,1)`; `d_v y = 2e`, `d_v x = 2b`, `d_h x = −e` | `E²`: `ℤ/2` at `(0,1)`, `(1,0)`; `H₁ = ℤ²/⟨2e, −e−2b⟩ = ℤ/4`, `H₂ = 0`: `0→0→ℤ/2→ℤ/4→ℤ/2→0` | Exact | none |
| §S.2 Check, single column | `C_(p,q) = 0`, `p > 0` | `E²_(1,0) = E²_(2,0) = 0`, so `e_1 : H_1(C_(0,•)) ≅ H₁(Tot)` | True | none |
| §S.2 Check, single row | `C_(p,q) = 0`, `q > 0` | `H_0^v(C) = C_(•,0) = Tot C`; `e′_n` identity | True | none |
| §S.2 Check, `d_2` needed | §S.1 generators at `(2,0),(1,1),(1,0),(0,1)` | `D` matrix `[[1,1],[0,1]]`, `H_* = 0`; `E²` is `R` at `(2,0)`, `(0,1)`; sequence `0→R→R→0→0→0` | `d_2` iso; zero map fails at `E²_(2,0)` | none |
| §1.10 Koszul unit, `f = 1` and `f = 0` | `K(1)` acyclic; `K(0^n) = A ⊕ A[1]`, zero transitions | `Rlim = 0 = Λ_(1)M`; `Rlim = M = Λ_(0)M` | True | none |
| §1.10 Koszul unit, cokernel tower | `A[0] → K(f^n)` | cokernel `A[1]` with transitions `f`; after `⊗K(f)` transitions null-homotopic, `δ ≃ id`, `Rlim = 0` | True | none |
| §1.10 degreewise, kernel tower | `M⊗K(f^n) → M/f^nM` | kernel in degree `i` is `M^(i+1) ⊕ f^nM^i`, quasi-isomorphic to `M[f^n][1]`, transitions `f`, pro-zero after `c_i` steps | True | none |
| §1.10 degreewise, positive case | `ℤ`, `f = p`, `M = [ℤ --p→ ℤ]` in degrees `−1,0` | `M^∧ = [ℤ_p --p→ ℤ_p] ≃ F_p[0] = Λ_p(F_p)` | True | none |
| §1.10 Check 1 | `N = ℤ[1/p]/ℤ` | `N^∧_p = 0`; Koszul `H^−1 = N[p^n] ≅ ℤ/p^n`, surjective `×p`, so `Λ_p N = ℤ_p[1]` | True; agrees with Stacks Ex. 15.95.5 (`T_p N`) | none |
| §1.10 cohomology law | `H^i/f^n → H^i(M⊗K) → H^(i+1)[f^n]` | `lim = H^i(M)^∧`, needs `H^(i+1)` bounded; `lim¹ H^(i−1)(M⊗K) = 0`, needs `H^i` bounded | True | none |
| §1.10 Check 2 | `M = N[0]`, `i = −1` | `H^−1(M) = 0` bounded, `H^0 = N` unbounded; `H^−1(Λ) = ℤ_p ≠ 0` | Hypothesis on `H^(i+1)` necessary | none |
| §1.10 Check 3 | `M^i = ℤ/p^i`, `i ≥ 1`, zero differential | bounds `c_i = i`, no uniform bound; each term complete; `M` derived complete, so `M^∧ = M = Λ_pM` | True | none |
| §1.10 Check 4 | `f = 0` | `c = 1` works (`c = 0` fails at `n = 0`); `N^∧_0 = N`; `Λ_(0) = id` | True | none |
| §1.10 torsion law, route | `T → N → N/T` | `0 → T → N^∧ → (N/T)^∧ → 0`, `T^∧ = T`, `(N/T)^∧` `f`-torsion-free; `H^−1` of `Λ_f(N)⊗K(g)` is `N^∧[g] = 0` | True | none |
| §1.10 Check 5 | `ℤ[q]`, `f = q−1`, `g = 2`, `N = ℤ[q]/(q²−1)` | `N = {(a,b): a≡b (2)}`, `f = (0,−2)`; torsion `{(a,0): 2∣a}`; `N^∧ = {(a,β) ∈ ℤ×ℤ₂: a≡β (2)}`; `|N^∧/2| = 4 = |𝔽₂[f]/(f²)|` | True | none |
| §1.10 two parameters | `ℤ[q]`, `f = q−1`, `g = p`, `M = ℤ[q][0]` | three conditions hold; `(ℤ[q]^∧_f)^∧_p = ℤ_p[[q−1]] = Λ_(p,q−1)ℤ[q]` | True | none |
| §1.10 `Λ_(g,f) ≅ Λ_gΛ_f` | §1.2 generators criterion | `Λ_g` keeps `f`-completeness (cones and `Rlim`); for `(g,f)`-complete `N`, `Hom(Λ_gΛ_f M, N) = Hom(M, N)` | True | none |
| Consumer sentences (README:2924–2926) | CohomologyOfGroups and QWittVectors at this head | request token in 6.3, 6.4, 6.7 (README:1385, 1405, 1540); QWittVectors §9.5 *Needs* cites §1.10 (README:1197) | True | C01 |

Downstream use (the uses the new units serve):
- QWittVectors §9.5, 7 clauses:
  - unbounded `ℤ[q]`-complex → §1.10 with `A = ℤ[q]`;
  - three conditions on `M^i`, `H^i` → the torsion law with `f = q−1`, `g = p`;
  - degreewise completion represents `Λ_h` → the degreewise law;
  - the conditions are preserved → the torsion law and the last sentence of the two-parameter law;
  - `H^i(Λ_h M) ≅ Λ_h H^i(M)` → the cohomology law;
  - `H^i(Λ_(p,h)M) ≅ Λ_(p,h)H^i(M)` → the two-parameter law;
  - reduction mod `p`, units and naturality → the third clause of the torsion law, termwise and on cohomology, and "natural in maps of complexes".
- CohomologyOfGroups 6.7, 4 clauses:
  - first-quadrant chain double complex → its 6.3;
  - `E²_(p,q) = H_p(H_q(C))` → §S.1's homological form;
  - edge maps and exactness → §S.2;
  - naturality for 6.4 → §S.2's naturality bullet.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §S.2 | DerivedModuleAlgebra §S.1 | yes, README:879 | yes: homological filtration, `d_r` bidegree, `E^∞ ≅ F_p/F_(p−1)`, finiteness (README:915–925) | internal; cites no other roadmap |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes, README:573, 1860, 2019, 2059, 2137 | yes: triangulated `Rlim` and Milnor maps (1.1), closure and cohomology criterion (1.2), unit (1.3), Koszul tower (1.4) | internal; cites no other roadmap |

Counts:
- **Source locators.** The new units cite no source; their routes are written out. As a cross-check I read StacksMA Lemma 15.93.18 (Tag 0920, p. 267), which supports §1.4's Koszul tower, and Example 15.95.5 (Tag 0BKG, p. 272) and Lemma 15.95.6 (Tag 0H32, pp. 273–274), which agree with §1.10's module and cohomology laws. I also read Wagner, arXiv 2410.23078v5, Lemma 4.25 (pp. 64–65), the special case QWittVectors asked for.
- **Library declarations opened (Tau Ceti, pin `f98bd9c`)**, all present under the namespaces the README gives:
  - `HomologicalComplex₂.columnFiltrationSpectralSequence` and `columnFiltrationAbutmentIso` (Bicomplex/Basic.lean), `columnFiltrationSpectralSequenceSecondPageXIso` (Bicomplex/SecondPage.lean), `columnFiltrationSpectralSequenceMap` (Bicomplex/Naturality.lean);
  - `CategoryTheory.Abelian.SpectralObject.EInftyToAbutment` and `abutmentToEInfty` (SpectralObject/Edge.lean), `CochainComplex.homologyMap_comp_spectralSequencePageXToEInfty_EInftyToAbutment` (Filtered/Edge.lean);
  - `TauCeti.derivedComplete_singleFunctor_of_pow_le_annihilator` and `TauCeti.derivedComplete_iff_isDerivedComplete_homology` (AdicCompletion/DerivedComplete.lean), `TauCeti.ModuleTower.derivedLimitIsoLimComplex` (Tower/DerivedLimit.lean), `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` (Tower/MittagLeffler/Basic.lean).
- **Duplication, by object.** Tau Ceti's five-term sequence (SpectralSequence/FirstQuadrant.lean, `Convergence.fiveTerm_exact`) is cohomological only. Neither Tau Ceti nor Mathlib has a derived completion of complexes or a bounded-torsion comparison. No roadmap, on main or at any open head, states either unit, except #5313's §0.26 (C01). DerivedDeRhamCohomology and PurityForFlatCohomology use only the module case, through §1.5.
- **Cross-roadmap checks.** Read at this head:
  - QWittVectors §9.5 and its DerivedModuleAlgebra contract;
  - CohomologyOfGroups 6.3, 6.4, 6.7 and its request.
  Read at their heads: DerivedModuleAlgebra and CohomologyOfGroups at #5313, and DerivedModuleAlgebra at #5331. None of the names the citation resolver could not find lies in the changed lines.
- **Dependency check:** `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0, with 33 "declaration uses `sorry`" warnings and no other message. The pins are Mathlib `9a422c5` and Tau Ceti `f98bd9c`. `Suggested.lean`, `lake-manifest.json` and `lean-toolchain` are unchanged since the merge base, so the signature and padding checks of earlier rounds stand. Nothing changes outside the pull request's ten folders.
- **Automatic checks.** The worker's checks all pass. My own gate run passes every check except the outside-folder one, set aside below.
- **Seeded sample.** 0.1, 0.3, 0.4, 0.5, 0.7, 0.9, 0.11, 0.12, 0.16, 0.25, 1.1, 1.1.1, 1.4, 1.6 and 1.8 lie in untouched, unaffected text. §§1.1 and 1.4 were read as inputs of §1.10; §1.4's locator (Lemma 15.93.18, Tag 0920, p. 267) is confirmed. The README flags no locator as unverified.

Overlap check: I read DerivedDeRhamCohomology (main and #4396), EnhancedDerivedSheaves (main and #3923), SpectralSequencesAndConvergence and SpectralSequencesAndConvergencePartII (main). None of them states the homological edge morphisms and five-term sequence, or the completion of unbounded complexes with bounded torsion. The one shared object is #5313's §0.26 in this same roadmap (C01); #5331 shares none.

Source independence: changed passages only. I compared 7 passages (the statement, route and Checks of §S.2; the five laws, routes and Checks of §1.10; the consumer sentences) with 3 sources: StacksMA §§15.93 and 15.95, StacksHom §12.25, and Wagner arXiv 2410.23078v5 Lemma 4.25. No wording is shared beyond formulas and standard terms. The largest share of locators is StacksMA, 45 of 196 bracketed citations. Contents were not compared, because no layer was added, removed or reordered.

Research link: §1.10 is the general form of Wagner's Lemma 4.25 (q-Witt vectors and q-Hodge complexes, 2024), which QWittVectors §9.5 uses for framed q-de Rham–Witt cohomology. §S.2 feeds the Hochschild–Serre five-term sequence of CohomologyOfGroups 6.7 (Hochschild–Serre 1953). This rests on the READMEs and on the cached Wagner text.

## Not verifiable

- NSW (2.1.1), which §S.1 cites for the cohomological five-term sequence: the cached text is the book's landing page only. §S.2 does not cite it.
- IllusieCC is recorded as uncertified, which settles it; the change does not touch it.

Automatic checks set aside as false positives: my gate run without the pull request's folder list reported changes outside the folder in BelyiMaps, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors and SporadicOrders. These are folders of this same pull request, each with its own review.

## Source issues

- none

## For the human reviewers

- none
