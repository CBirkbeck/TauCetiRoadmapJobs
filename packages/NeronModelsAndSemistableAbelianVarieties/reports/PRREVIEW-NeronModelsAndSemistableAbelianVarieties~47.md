# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8589 at 6b03e1e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ee1648f`. The change is still the one supplier addition, §3.15 at the end of Layer 3, and this folder's text is the same as at the head the previous review read; what moved since is the supplier section AlgebraicModuliForArithmeticGeometryPartII §2.13, whose part (i) is now stated for geometrically normal `X` and still covers the smooth `X` that §3.15 uses. The statement, the three routes and the Checks of §3.15 were recomputed and every cited section and library declaration was resolved again at this head: there is no finding. The two small corrections of the previous review stand unrepaired and do not block; there are no format notes, and nothing is left for a human to decide.

## C01 — The number SchemeAndStackFoundations §4.26, which §3.15 cites three times, is taken by other open pull requests that merge before this one

Once one of them merges, the three citations would send a reader to an unrelated section. At the heads of #7915, #8268 and #7690, SchemeAndStackFoundations §4.26 is "The embedding of a blow-up by generators of its centre", "Deformation with fixed determinant" and "Ideal sheaves monomial along a strict normal crossings support"; the description's order for that folder puts #7915 and #8268 before this pull request, and says that the later one renumbers. The second to merge renumbers its addition and its citations: when this pull request is rebased and its Bertini section takes the next free number, the citations in §3.15 follow it: "§4.26 (p)" in the route of (a) (line 1654), "§4.26 (p′)" in the route of (a′) (line 1662), and "4.26" on the *Needs:* line (line 1677).

## C02 — Layer 3's Dependencies, the supplier contracts and the consumers list do not record what §3.15 uses or who uses it

A reader who takes Layer 3's suppliers from its `### Dependencies` (line 1704) or from `## Exact supplier contracts` (line 4614) does not learn of AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.13 or GroupSchemesOverABase §4.6 (neither roadmap is named outside §3.15), of SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 and the new Bertini section, of AlgebraicModuliForArithmeticGeometry §§7.3 and 7.6.1a, or of the two library declarations; and `## Downstream consumers` (line 4211) does not name DivisorClassesOnSurfacesOverFiniteFieldsPartII, which cites §3.15 (a) in its §3.7 and §3.15 (a′) in its §3.9. The *Needs:* line of §3.15 is complete, so no statement and no scheduling is affected.

The repair would add one sentence at the end of Layer 3's Dependencies paragraph naming these sections, a `### From` subsection in the supplier contracts for each of the two roadmaps not yet listed, a sentence in the SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry subsections, and a consumer sentence naming §3.15 (a) and (a′).

## Previous findings

- The previous review had no finding. Its two small corrections (C01, the shared number §4.26; C02, the unrecorded suppliers and consumer) are not repaired: the folder's text is unchanged since the head it read. Both are carried above.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 3.15 (a), `d = 0`, `d = 1` | `X = Spec F`; `X` a curve | `C = P¹_F`, `u` constant, `H¹(X, O) = 0`; `C = X`, `u = id` | Check 1 | holds |
| 3.15 (a), `X = P²`, `L = O(1)` | `m₀`, `n₀` | `Hⁱ(P², O(−a)) = 0` for `i < 2`, `a ≥ 1`: `m₀ = 1`, `n₀ = 2`; smooth conic through `x`, `H⁰(O_C) = F` | (p) of the Bertini section needs `n ≥ 2` | agree |
| 3.15 route of (a), `N(m₀)` passes down | `X = P³`, `n = 2` | `H¹(Y, O_Y(−a))` between `H¹(P³, O(−a)) = 0` and `H²(P³, O(−a−2)) = 0`; `C` a `(2,2)` curve, genus 1 | long exact sequence of the route; needs `i + 1 < d` | agree |
| 3.15 (a), `H¹` injective | `X = E₁ × E₂`, `L = 3Θ`, `n = 2` | `C² = 72`, `g(C) = 37`; kernel of `H¹(O_X) → H¹(O_C)` is the image of `H¹(X, L^(−2)) = 0`; 2 injects into 37 | (b′): `E₁^∨ × E₂^∨ → Jac C` has finite kernel | agree |
| Check 2 (negative control) | `C = E₁ × {0}` | `u^*`: dim 2 → 1; map on `Pic⁰` the projection, kernel `{0} × E₂^∨`, dimension 1 | injectivity fails and so does finiteness | agree |
| 3.15 (b′), `Pic⁰` non-reduced (char `p`) | `ker g` | tangent space of `ker g` is `ker u^* = 0`: `g` unramified at 0, quasi-finite and proper over `F̄`; reducedness unused | AlgebraicModuliForArithmeticGeometryPartII §2.13 (i) at this head: `X` geometrically normal, `H⁰ = k`; smooth geometrically connected projective `X` qualifies | holds |
| 3.15 (b′), descent step | base change along `Pic⁰_{C,F̄} → Pic⁰_C` | fibre product is `Pic⁰_{X,F̄}`; `Spec F̄ → Spec F` flat, surjective, quasi-compact | Tau Ceti instance for `IsFinite` in `TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean` | agree |
| 3.15 (a′), finite `F` | degrees per step | `n_j ≥ max(2, m₀)` per step, as large as (p′) needs; no uniform degree claimed | SchemeAndStackFoundations' Bertini section (p′): every sufficiently large `n` | agree |
| Check 3 | sections through `x` | sections of `L^n` vanishing at `x`: a hyperplane of `H⁰(X, L^n)`; a general section misses `x` | (p) uses only sections through `x` | agree |
| Number §4.26 (C01) | heads of #7915, #8268, #7690 | this head: Bertini through a rational point | blow-up embedding; fixed determinant; monomial ideal sheaves | collision; C01 |
| Layer 3 lists (C02) | search for the new suppliers and consumer | 0 mentions outside §3.15 (lines 1664, 1666, 1678 only) | *Needs:* of §3.15: 12 roadmap sections, 2 declarations | C02 |
| Headline theorems (`Suggested.lean`) | file unchanged since the merge base | 5 declarations; `sorry` warnings at lines 68, 83, 112, 124 only | — | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.15 | SchemeAndStackFoundations §0.11 | yes | yes: unramified criteria, unramified implies locally quasi-finite | |
| 3.15 | SchemeAndStackFoundations §2.3 | yes | yes: exact sequence of `H¹` of sheaves of groups | units sequence of `X[ε]` |
| 3.15 | SchemeAndStackFoundations §2.6 | yes | yes: `ample_serre_vanishing`, flat base change | |
| 3.15 | SchemeAndStackFoundations §2.11 | yes | yes: Hilbert 90, `Pic = H¹(𝔾_m)` | |
| 3.15 | SchemeAndStackFoundations §2.20 | yes | yes: Serre duality, proper Cohen–Macaulay of pure dimension `d` | |
| 3.15 | SchemeAndStackFoundations §4.6 | yes | yes: deformations of an invertible sheaf, torsor under `H¹(X, O_X) ⊗ I` | |
| 3.15 | SchemeAndStackFoundations §4.26 | yes, added by this pull request | yes: (p) infinite `k`, `n ≥ 2`; (p′) finite `k`, every large `n` | number shared (C01) |
| 3.15 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes: infinitesimal lifting, tangent space `H¹(X, O)` | |
| 3.15 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes: rigidified representatives, `Pic_{X/B}(T) ≅ ker σ_T^*` | |
| 3.15 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes: `Pic_{X/k}` for proper `X`, compatible with field extension | |
| 3.15 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes, added by this pull request | yes: (i) `G⁰` proper for geometrically normal `X` with `H⁰ = k` | restated since the previous review; still covers the use |
| 3.15 | GroupSchemesOverABase §4.6 | yes | yes: identity component open, quasi-compact, compatible with field extension | |

- Source locators checked: none in the change (§3.15 cites no source and derives its statements visibly from its *Needs:*). The seeded sample (1.3, 1.7, 2.1, 2.8, 3.7, 3.9a, 4.7, 4.10, 4.11, 5.0a, 5.1, 5.6, 6.0, 6.4a, 6.4d) falls in no changed or affected passage.
- Library declarations opened at the pins: 2. Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`); Tau Ceti `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact` (`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean`).
- Cross-roadmap citations resolved: 12 sections in four roadmaps (table above), at this head; the one whose text changed since the previous review is AlgebraicModuliForArithmeticGeometryPartII §2.13.
- Addition rules: no gap wording, "must provide" or HTML comment in the added lines; no record line; no old line changed; §3.15 follows §3.14 and precedes `### Examples`; the numbering of the existing units is untouched; no Lean declaration added; no list line added.
- Automatic checks: all passed (the note on the bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: `sorry` warnings only.
- Dependency check: `depcheck: 140 roadmaps, 703 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`.
- Duplication and record: 6 layers at the merge base, none removed, retitled or added; no fingerprint of a unit of this folder changes. No roadmap, Mathlib file or Tau Ceti file states (a), (a′) or (b′); nearest are 3.10 here and LefschetzPencilsAndVanishingCyclesPartII §2.4.
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.7 and §3.9 through §3.15 (a) and (a′), 5 clauses: field `F` infinite (resp. arbitrary) → hypothesis of (a) (resp. (a′)); `X` smooth projective geometrically connected with `x ∈ X(F)` → standing hypothesis of §3.15; curve `C`, `y ∈ C(F)`, `u` with `u(y) = x` → §3.15 (a), (a′) via SchemeAndStackFoundations §4.26 (p), (p′); `u^*` injective on `H¹(O)` → §3.15 (a) via SchemeAndStackFoundations §§2.6, 2.20; finiteness of `Pic⁰_X → Pic⁰_C` → §3.15 (b′).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli and ArithmeticGaloisRepresentations; nothing shared: none owns curve sections through a point with injective `H¹(O)` or finiteness of the restriction of `Pic⁰`. No open pull request drops an id this README cites. #6719 conflicts textually with this head and adds no §3.15; the description's rule that the second to merge rebases covers it. #6810 and #8864 merge cleanly.

Source independence: changed passages only. §3.15 cites no source and holds no source wording; 1 passage compared with 1 source (Poonen 2004, Theorems 1.2 and 3.3, as the supplier's section cites it), none shared. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.15 is the curve-section step behind 3.10's quotient-of-a-Jacobian lemma (Milne, *Jacobian Varieties*, Theorem 10.1, as the README cites it); its finite-field form rests on Poonen 2004. The consumer uses it toward finiteness of Ш and Birch–Swinnerton-Dyer over global function fields. The line rests on this README and the consumer's README.

Scope: mainstream mathematics — the change adds §3.15, a curve-section result stated in Poonen, Ann. of Math. (2) 160 (2004), 1099–1127, Theorems 3.3 and 3.7 (venue verified from the arXiv record's journal reference), and in Milne, *Jacobian Varieties* (Springer, 1986), §10, as the README cites it (not opened). No cited author is the pull request's author.

## Not verifiable

- Milne, *Jacobian Varieties*, Theorem 10.1: not opened in this round. §3.15 does not cite it; it bears only on the `Research link:` and `Scope:` lines, which say so.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
