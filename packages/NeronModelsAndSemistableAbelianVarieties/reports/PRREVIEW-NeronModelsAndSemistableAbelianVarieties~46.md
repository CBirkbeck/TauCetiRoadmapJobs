# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8589 at fc80de9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ee1648f`. The change is one supplier addition, §3.15 at the end of Layer 3. Over every field it gives a pointed curve section `u : C → X` with `u^*` injective on `H¹(O)`, and finiteness of the induced map `Pic⁰_{X/F} → Pic⁰_{C/F}`. Its statement, its three routes and its Checks are correct, and every supplier section and library declaration it cites exists and states what is used. There is no finding. Two small corrections do not block: the number SchemeAndStackFoundations §4.26 is taken first by two pull requests that merge before this one, and Layer 3's Dependencies, the supplier contracts and the consumers list do not record the new suppliers and consumer. There are no format notes, and nothing is left for a human to decide.

## C01 — The number SchemeAndStackFoundations §4.26, which §3.15 cites three times, is claimed by two pull requests that merge before this one

After those pull requests merge, the three citations would point a reader to an unrelated section. At the heads of #7915 and #8268, SchemeAndStackFoundations §4.26 is "The embedding of a blow-up by generators of its centre" and "Deformation with fixed determinant" (#7690 adds a third §4.26). The description's merge order for that folder puts #7915 and #8268 before this pull request. By the rule for two adders of one id, the second to merge renumbers its addition and its citations. When this pull request is rebased, the Bertini section it adds to SchemeAndStackFoundations takes the next free number. The citations of it in §3.15 must follow that number: "§4.26 (p)" in the route of (a) (line 1654), "§4.26 (p′)" in the route of (a′) (line 1662), and "4.26" on the *Needs:* line (line 1677).

## C02 — Layer 3's Dependencies, the supplier contracts and the consumers list do not record what §3.15 uses or who uses it

A reader who learns Layer 3's suppliers from its `### Dependencies` (line 1704) or from `## Exact supplier contracts` (line 4614) does not learn of these suppliers:

- AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.13, and GroupSchemesOverABase §4.6: neither roadmap is mentioned outside §3.15;
- SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 and the new Bertini section, of which the `### From SchemeAndStackFoundations` contract (line 4768) lists none;
- AlgebraicModuliForArithmeticGeometry §§7.3 and 7.6.1a;
- the two library declarations.

`## Downstream consumers` (line 4211) does not name DivisorClassesOnSurfacesOverFiniteFieldsPartII, which cites §3.15 (a) for its §3.7 and §3.15 (a′) for its §3.9. §3.15's own *Needs:* line is complete, so no statement is affected and scheduling is not. The repair would add:

- one sentence at the end of Layer 3's Dependencies paragraph naming these sections;
- a `### From` subsection in the supplier contracts for the two roadmaps not yet listed;
- a sentence in the SchemeAndStackFoundations subsection;
- a consumer bullet naming §3.15 (a) and (a′).

## Previous findings

- The previous review of this folder had no finding, no small correction and no format note, so there was nothing to repair.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 3.15 (a), `d = 0` | `X = Spec F` | `C = P¹_F`, `u` constant, `y` any rational point; `H¹(X, O) = 0`, so injectivity holds trivially | — | holds |
| 3.15 (a), `X = P²`, `L = O(1)` | `m₀`, `n₀`, first section | `H⁰`, `H¹(P², O(−a)) = 0` for `a ≥ 1`, so `m₀ = 1`, `n₀ = 2`: smooth conic through `x`; `H¹(O(−2)) = 0` gives `H⁰(O_C) = F` | Check 1: lines through `x` satisfy the first clause | agree |
| 3.15 route of (a), passing `N(m₀)` down | `X = P³`, `L = O(1)`, `n = 2` | `Y` a quadric; `H¹(Y, O_Y(−a))` lies between `H¹(P³, O(−a)) = 0` and `H²(P³, O(−a−2)) = 0`; `C` a `(2,2)` curve of genus 1 | the route's long exact sequence | agree |
| 3.15 (a) with (b′), abelian surface | `X = E₁ × E₂`, `L = 3Θ`, `n = 2` | `L² = 18`; `C ∈ |2L|`, `C² = 72`, `K_X = 0`, `g(C) = 37`; `h¹(O_X) = 2` injects into 37; `H¹(X, L^(−a)) = 0`, so `m₀ = 1` | (b′): `E₁^∨ × E₂^∨ → Jac C` has injective tangent map, so finite kernel | agree |
| Check 2 (negative control) | `C = E₁ × {0}` | `u^*`: dim 2 → 1, 1-dimensional kernel; the map on `Pic⁰` is the projection, with kernel `{0} × E₂^∨` | the injectivity hypothesis of (b) fails, and so does the conclusion | agree |
| 3.15 (b′), non-reduced `Pic⁰` (char `p`) | `ker g` | tangent space of `ker g` is `ker u^* = 0`, so `ker g` is étale, closed in the proper `Pic⁰_X`, hence finite; reducedness never used | AlgebraicModuliForArithmeticGeometryPartII §2.13 (i) needs only `X` smooth with `H⁰ = k` | holds |
| 3.15 route of (b′), descent step | base change along `Pic⁰_{C,F̄} → Pic⁰_C` | fibre product is `Pic⁰_{X,F̄}` (GroupSchemesOverABase §4.6); `Spec F̄ → Spec F` affine, flat, surjective | Tau Ceti instance: finiteness descends along surjective, flat, quasi-compact maps | agree |
| 3.15 (a′), finite `F` | degrees per step | `n_j ≥ max(2, m₀)` chosen per step, as large as (p′) needs for `Y_j`; no uniform-degree clause claimed | Poonen 2004, Thm 3.3 and Remark 1, p. 10: smooth section through finitely many points, connected for `m ≥ 2` | agree |
| Check 3 | sections through `x` | sections of `L^n` vanishing at `x` form a hyperplane of `H⁰(X, L^n)` (`L^n` globally generated), so a general section misses `x` | SchemeAndStackFoundations' new section (p) uses only sections through `x` | agree |
| Cited number SchemeAndStackFoundations §4.26 (C01) | heads of #7915 and #8268 | this head: Bertini through a rational point | those heads: blow-up embedding; deformation with fixed determinant | collision; C01 |
| Layer 3 lists (C02) | search for the new suppliers and consumer | AlgebraicModuliForArithmeticGeometryPartII, GroupSchemesOverABase, DivisorClassesOnSurfacesOverFiniteFieldsPartII: 0 mentions outside §3.15 | §3.15 *Needs:* 12 roadmap sections, 2 declarations | C02 |
| Headline theorems (`Suggested.lean`) | file unchanged since the merge base | 5 declarations; `sorry` warnings at lines 68, 83, 112, 124 only | — | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.15 | SchemeAndStackFoundations §0.11 | yes | yes: `unramified_criteria` (unramified iff `Ω_{X/Y,x} = 0`; unramified implies locally quasi-finite) | |
| 3.15 | SchemeAndStackFoundations §2.3 | yes | yes: `exact_sequence` of `H¹` for sheaves of groups | units sequence of `X[ε]` |
| 3.15 | SchemeAndStackFoundations §2.6 | yes | yes: `ample_serre_vanishing`, flat base change of cohomology | |
| 3.15 | SchemeAndStackFoundations §2.11 | yes | yes: `hilbert90`, `Pic = H¹(𝔾_m)` | |
| 3.15 | SchemeAndStackFoundations §2.20 | yes | yes: `cm_serre_duality`, proper Cohen–Macaulay of pure dimension `d`, locally free `F` | |
| 3.15 | SchemeAndStackFoundations §4.6 | yes | yes: deformations of an invertible sheaf form a torsor under `H¹(X, O_X) ⊗ I` | |
| 3.15 | SchemeAndStackFoundations §4.26 | yes, added by this pull request | yes: (p) infinite `k`, `n ≥ 2`; (p′) finite `k`, every large `n` | number collides (C01) |
| 3.15 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes: `picard_infinitesimal_lifting`, lifts a torsor under `H¹(X₀, O) ⊗ I` | |
| 3.15 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes: `sectionPicardSplit`, `Pic_{X/B}(T) ≅ ker σ_T^*` | |
| 3.15 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes: `Pic_{X/k}` for proper `X`, compatible with field extension | |
| 3.15 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes, added by this pull request | yes: (i) `G⁰` proper for `X` smooth with `H⁰ = k` | |
| 3.15 | GroupSchemesOverABase §4.6 | yes | yes: `G⁰` open, quasi-compact, compatible with field extension | |

- Source locators checked: none in the change (§3.15 cites no source and derives its statements visibly from its *Needs:*). The seeded sample (2.1, 3.1, 3.11, 4.8, 4.14, 4.15, 5.0a, 5.1a, 5.3, 5.3g, 6.4, 6.5, 6.8, 6.12, 6.15) falls in no changed or affected passage. Poonen 2004, Theorems 3.1, 3.3 (with Remark 1) and 3.7, pp. 9–11, were read to place (a′) in the literature.
- Library declarations opened at the pins: 2. Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`); Tau Ceti `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact` (`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean`).
- Cross-roadmap citations resolved: 12 sections in four roadmaps, all on `main` (table above). Two of the sections are added by this pull request.
- Addition rules: no gap wording, "must provide" or HTML comment in the added lines; no record line; no old line changed; §3.15 follows §3.14 and precedes `### Examples`; the numbering of existing units is untouched; no Lean declaration was added.
- Automatic checks: all passed (the note on the bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: `sorry` warnings only.
- Dependency check: `depcheck: 118 roadmaps, 544 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`.
- Duplication: no roadmap on `main` or at an open head, no Mathlib file and no Tau Ceti file states (a), (a′) or (b′). Nearest: LefschetzPencilsAndVanishingCyclesPartII §2.4 (an affine same-field curve, no `H¹` clause); AbelianSchemesAndArithmeticModuli A6.35 (the subvariety a curve generates); 3.10 here (an isogeny `Jac(C) → A × B`).
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.7 and §3.9 through §3.15 (a) and (a′), 5 clauses: field `F` infinite (resp. arbitrary) → hypothesis of (a) (resp. (a′)); `X` smooth projective geometrically connected with `x ∈ X(F)` → standing hypothesis of §3.15; a smooth projective geometrically connected curve `C`, `y ∈ C(F)` and `u` with `u(y) = x` → §3.15 (a), (a′), via SchemeAndStackFoundations §4.26 (p), (p′); `u^*` injective on `H¹(O)` → §3.15 (a), via SchemeAndStackFoundations §§2.6, 2.20; finiteness on the representing groups → re-proved in the consumer's §3.7, with §3.15 (b′) as the Picard-scheme case.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli and ArithmeticGaloisRepresentations (the three closest lists), plus JacobianChallenge and LefschetzPencilsAndVanishingCyclesPartII for the objects of §3.15. None owns curve sections through a point with injective `H¹(O)` or finiteness of the restriction of `Pic⁰`, so §3.15 has one owner. No open pull request drops an id this README cites. #6719 conflicts textually with this head. Its copy of this README is older (it lacks 6.15) and adds no §3.15, and the description's rule that the second to merge rebases covers it. #6810 merges cleanly.

Source independence: changed passages only. §3.15 holds no source wording: it cites no source, and its routes were set beside Poonen 2004 (Theorems 3.3 and 3.7), sharing no run of words beyond formulas. 1 passage compared with 1 source, none shared. No layer was added, removed or reordered, so the contents were not compared.

Research link: §3.15 is the curve-section step behind 3.10's quotient-of-a-Jacobian lemma (Milne, *Jacobian Varieties*, Theorem 10.1, as the README cites it). Its finite-field form is Poonen 2004, Theorems 3.3 and 3.7. The consumer uses it toward finiteness of Ш and Birch–Swinnerton-Dyer over global function fields. The line rests on this README, the consumer's README and Poonen's text.

Scope: mainstream mathematics — the change adds §3.15, a curve-section result stated in Poonen, Ann. of Math. (2) 160 (2004), 1099–1127, Theorems 3.3 and 3.7 (venue verified from the arXiv record's journal reference), and in Milne, *Jacobian Varieties* (Springer, 1986), §10, as the README cites it (not opened). No cited author is the pull request's author.

## Not verifiable

- Milne, *Jacobian Varieties*, Theorem 10.1 and its proof: the fetch from the author's page timed out. §3.15 does not cite it; it was to be the infinite-field half of the literature check, which rests on Poonen 2004 and the visible route instead.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
