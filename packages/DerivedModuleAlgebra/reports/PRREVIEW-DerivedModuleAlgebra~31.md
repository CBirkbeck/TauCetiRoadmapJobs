# Review of DerivedModuleAlgebra (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 230 changed lines since `1345a6e`. Every statement, Check, route and locator of the four units added to Layer 3 (§§1.11–1.14) was checked, with the new consumer sentence and the two new references: the Checks were recomputed, the locators read in Yekutieli and Česnavičius–Scholze (both arXiv v3) and in Stacks Lemma 47.9.1, and the library names opened at the pins. There is no finding: the statements and Checks are correct and the locators match their sources. Five small corrections and one format note remain, none blocking: the layer guide stops at §1.9; the Česnavičius–Scholze locators of §§1.12–1.14 partly point to a neighbouring statement or to the quotient formula; §1.14 does not name Tau Ceti's Čech complex of localizations; §§1.12–1.13 name a derived limit valued in `D(A)` where Tot needs a strict model; and the description calls the layer "Layer 1". Nothing is left for a human to decide.

## C01 — The guide to the layers still ends Layer 3 at §1.9

A reader who uses "How to read the build" to find a result will not learn that Layer 3 now also holds limits of flat adic systems, hypercover descent and local cohomology. The sentence at line 64, "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, derived completeness and the completion reflector, simplicial-algebra completion and complete flatness", is the only description of the layer, and §§1.11–1.14 come after it. A supplier addition may add one line to a contents section before the first layer. For example: "§§1.11–1.14 give limits of flat adic systems over a weakly proregular ideal, descent of complete modules along hypercovers faithfully flat modulo the ideal, and local cohomology through dual Koszul complexes."

## C02 — The Česnavičius–Scholze locators of §§1.12–1.14 each point partly at a passage that supports another statement

§1.12 (line 2463) and §1.13 (line 2510) carry the same locator, "proof of Lemma 5.7.1 and square-zero step of Theorem 5.7.2, pp.78, 80". A reader who opens either one finds half of it about the other section:

- **p.78, proof of Lemma 5.7.1.** This descends a module that is flat modulo the Koszul quotients along an arc hypercover whose terms are not flat over `A`. That is §1.13.
- **p.80, square-zero step.** This descends an arbitrary connective complete module (the ideal of the extension) along a hypercover that is faithfully flat modulo the tuple. That is §1.12.

The locator of §1.14 (line 2578) has the same problem. On p.81 the proof of Theorem 5.7.2 computes `RΓ_J` as a colimit of `RHom(W(A)/J^n, −)` through Stacks Tag 0954. That is the quotient form, which §1.14 explicitly sets aside in favour of Koszul complexes.

The smallest repair: give §1.12 "square-zero step of the proof of Theorem 5.7.2, p.80" and §1.13 "proof of Lemma 5.7.1, p.78". In §1.14, say that the source uses the quotient form there and that the Koszul formula replaces it. Each of these locators is one the consumer roadmap already gives.

## C03 — §1.14 builds `C_b` by hand although Tau Ceti already has the extended Čech complex of localizations

An implementer of §1.14 would otherwise rebuild a complex the library already has. The module `TauCeti.Algebra.Module.LocalizedModule.Cech` defines the following for any module `M` and family `f`:

- the terms `TauCeti.cechLocalizationTerm` of `M → ∏_(|S|=1) M_(f_S) → ∏_(|S|=2) M_(f_S) → ⋯`;
- the augmentation `TauCeti.cechLocalizationAugmentation`;
- the differential `TauCeti.cechLocalizationDifferential`, with `TauCeti.cechLocalizationDifferential_comp_differential`;
- exactness when the `f_i` generate the unit ideal, `TauCeti.cechComplexLocalization_exact`. This is, at module level, the step of the route that makes `C_b ⊗_T T[1/b_i]` acyclic.

The Needs line of §1.14 (lines 2580–2583) would name these declarations, and the definition of `C_b` would say that its module form is that complex for `M = T`.

## C04 — §§1.12–1.13 take Tot of terms named by a functor valued in `D(A)`

The completed cosimplicial complex is described as "the derived limit over `n`" (lines 2448 and 2493), and both Needs lines name `TauCeti.ModuleTower.derivedLimit` (lines 2470 and 2517). At the pin that functor goes from `DerivedCategory (ModuleTower R)` to `DerivedCategory (ModuleCat R)`. Applied termwise it gives a cosimplicial diagram in `D(A)`, which has no product totalization. So an implementer following the Needs line cannot form `Tot((M ⊗^L_A B•)^∧_I)`.

The strict homotopy limit `TauCeti.ModuleTower.homotopyLimitFunctor` (in the same file, and already listed in the supplier contracts) gives a strict cosimplicial complex, and its image in `D(A)` is the derived limit by `TauCeti.ModuleTower.derivedLimitFactors`. Would say "the homotopy limit of §1.1" in the two statements and name `homotopyLimitFunctor` in the two Needs lines.

## C05 — The description puts the new sections in Layer 1

The description says "DerivedModuleAlgebra Layer 1 goes from §1.9 to §1.11: §1.10 is used by the open #5319." In this README the sections numbered `1.x` form "Layer 3: derived limits, Hom and completion"; Layer 1 holds §§0.I.1–0.3. The sentence would read "DerivedModuleAlgebra Layer 3 goes from §1.9 to §1.11".

## N01 — The supplier contracts do not cover the new sections

The Tau Ceti module-tower row (line 3071) does not list `TauCeti.ModuleTower.IsAdicSystem` or `TauCeti.ModuleTower.IsAdicSystem.limQuotientEquiv`, both named in the Needs line of §1.11. The Mathlib completion row (line 3081) still lists "§§1.1–1.9, …". A sentence appended to each row would cover §§1.11–1.14.

## Questions for the author

- §1.9 asserts Čech descent for every derived p-complete `M`, but §1.12 leaves out complexes unbounded above. With `I`-completely flat terms, `M ⊗^L_A −` preserves the degrees of complexes with `I`-power-torsion cohomology. For a complex bounded below, each cohomology group of its totalization is computed by a finite partial totalization, which commutes with the colimit of its truncations. This suggests that the restriction can be dropped. Is it needed, or is it kept because the source states the step for connective modules? I did not write out the unbounded case in full.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §1.11 clauses 1–2 | `C = ℤ`, `J = (p)`, `M_n = ℤ/p^n` | limit `ℤ_p`; `ℤ_p/p^n = ℤ/p^n`; `ℤ_p` torsion-free, so `Tor_i(N, ℤ_p) = 0` for `i ≥ 1` | holds | none |
| §1.11 flatness of `M_n` needed | `M_n = ℤ/p` over `ℤ/p^n`, identity transitions | `ℤ/p ⊗ ℤ/p^n = ℤ/p`; `Tor₁^(ℤ/p²)(ℤ/p, ℤ/p) = ℤ/p`; limit `ℤ/p`, `Tor₁^ℤ(ℤ/p, ℤ/p) = ℤ/p ≠ 0` | Check correct | none |
| §1.11 degenerate sequences | empty sequence; sequence `(1)` | `J = 0`: `M′ = M₁`, clause 2 = flatness of `M₁` (hypothesis); `J = C`: every `M_n = 0` | holds | none |
| §1.11 weak proregularity Check | `C = ℤ_p ⋉ ℚ_p/ℤ_p`, `b = p` | `H^(−1)(K(p^n)) = T[p^n] ≅ ℤ/p^n`; composite `m → n` is `p^(m−n)`, onto `ℤ/p^n ≠ 0` | not weakly proregular, as stated | none |
| §1.11 clause 3 | derivation from clauses 1–2 | `C/J^n ⊗^L M = M/J^nM`; `Tor_i^(C/J^n)(N, M/J^nM) = Tor_i^C(N, M) = 0`: flat system, limit `M̂` (Y18 Thm 4.3) | valid | none |
| §1.11 Tau Ceti remark | `IsAdicSystem`: surjective, kernel `I^(n+1)M_(n+1)`; index shift by one | kernel of `M_(n+2) → M_(n+1)` is `J^(n+1)M_(n+2)`; `limQuotientEquiv` needs `IsPrecomplete`, finite `M₀` | matches the text | none |
| §1.12 (sampled) constant `B = A` | `L_m → A/I` | every `L_m = A/I`, isomorphism; Tot of constant `M`: differentials `0, id, 0, …`, cohomology `M` in degree 0 | holds | none |
| §1.12 faithfulness Check | `A = ℤ_p`, `B^j = ℚ_p` | `ℚ_p ⊗^L ℤ/p = 0` (flat); `L₀ = ℤ/p → 0` not faithful; completed terms 0, Tot `0 ≠ ℤ_p` | Check correct | none |
| §1.12 complete-flatness Check | `A = ℤ_p`, `B^j = ℤ/p` | mod `p` constant `ℤ/p`: hypercover; `H^(−1)(ℤ/p ⊗^L ℤ/p) = ℤ/p`; Tot `ℤ/p ≠ ℤ_p` | Check correct | none |
| §1.12 against source | CS24 p.80 square-zero step | `I`-complete flatness gives `π_i(B^j/^L f) = π_i(K(f)) ⊗ B^j/I`: flat, f.f. hypercover; connective = bounded above up to shift | supported (completed form) | C02 locator |
| §1.12 `L₁` formula | injective maps `[0] → [1]` | two objects, no arrows between them: coproduct `B⁰/I ⊗_(A/I) B⁰/I` | correct | none |
| §1.13 empty sequence Check | `I = 0`, `M = A^k` | hypothesis `A ≅ Tot(B•)`; `Tot(A^k ⊗ B•) = Tot(B•)^k = A^k`; filtered colimits by Lazard | holds | none |
| §1.13 non-flat Check | Čech nerve of `ℤ → ℤ × ℤ/p` | retraction `pr₁` gives extra codegeneracies; augmented complex contractible, also `⊗ K`; `ℤ × ℤ/p` not flat | hypothesis holds | none |
| §1.13 route | degrees, `r` generators | `X^j ∈ [−r, 0]`; fibre of `Tot → Tot_(≤m)` in degrees `≥ m+1−r`, `I`-power torsion; `M ⊗^L` keeps these degrees | valid | none |
| §1.13 discreteness corollary | `M` connective | Tot of cosimplicial modules lies in `D^(≥0)`; `M ∈ D^(≥0) ∩ D^(≤0)` | holds | none |
| §1.14 Check `b = 0` | `s = 1`, `T ≠ 0` | `C_0 = [T → 0] = T`; dual stages `[T -0→ T]`, transitions `id, 0`; colimit `T`; one stage `T ⊕ T[−1]` | Check correct | none |
| §1.14 Check `b = (1)` | `C_1 = [T -id→ T]` | acyclic; only `(1)`-torsion complexes are acyclic | correct | none |
| §1.14 Check `T = ℤ`, `b = p` | `N = ℤ` | `H¹(C_p) = ℤ[1/p]/ℤ`; colimit of `ℤ/p^n` under `·p`; `x ↦ x/p^n` compatible since `px/p^(n+1) = x/p^n` | correct | none |
| §1.14 base-change Check | `ℤ → ℤ/p`, `b′ = 0` | right side `ℤ/p[0]`; left `(ℤ[1/p]/ℤ)[−1] ⊗^L ℤ/p`: `Tor₁ = ℤ/p` in degree 0; underived 0 | correct | none |
| §1.14 dual Koszul, `s = 1` | dual of `K(b^n)` | `[T -b^n→ T]` in degrees `[0, 1]`; dual transitions `(id, ·b)`; colimit `[T → T[1/b]]` | matches | none |
| §1.14 independence of generators | `√(c) = √(b)` | same `I`-power-torsion subcategory; maps over `N` unique by the adjunction | true | C02, C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (new sentence) | FlatCohomologyOfHenselianAndCompleteRings §3.1 | yes, on main and at this head | yes: its Needs names §§1.11 and 1.13 | consumer mention |
| Downstream consumers (new sentence) | FlatCohomologyOfHenselianAndCompleteRings §3.2 | yes | yes: its Needs names §§1.12 and 1.14 | consumer mention |
| §1.12 (cited by) | PrismaticCohomologyPartIII §6.41 | yes, at this head | names §1.12 as the ordinary-ring case, not in its Needs | related, not a supplier edge |
| §§1.11–1.14 Needs | other roadmaps | none cited | n/a | only §§0.K.1–1.7 of this roadmap, Mathlib and Tau Ceti |

- Downstream use: FlatCohomologyOfHenselianAndCompleteRings §3.1 (CS24 Lemma 5.7.1), 6 clauses. Perfectoid `A` complete → PerfectoidQuotients §§0.1, 0.4; arc hypercover by valuation products with `A ≅ Rlim A•` → ArcTopologyAndDescent §§11.2, 12.7, giving the hypothesis of §1.13; completely flat complete `M` → §1.7; descent `M ≅ Tot(completed)` and discreteness → §1.13; principal case with flat adic limits → §1.11; derived Nakayama → §1.3.
- Downstream use: FlatCohomologyOfHenselianAndCompleteRings §3.2 (CS24 Theorem 5.7.2), 3 clauses that touch this roadmap. `W(A) ≅ Tot W(A•)` for `J = (p, [a_i])` → §1.12, with `J`-complete flatness from flatness of the derived Koszul reductions; local cohomology as a colimit of RHom out of Koszul complexes → §1.14; descent of the square-zero ideal over an animated base → PrismaticCohomologyPartIII §6.41.
- Source locators checked against the text: 11. Y18 Theorem 1.8 (pp.5–6), Definition 3.2 (p.9), Theorem 4.3 (p.14), Theorem 5.9 (pp.16–17). CS24 end of §5.2.5 (p.55), Lemma 5.7.1 and its proof (p.78), statement of Theorem 5.7.2 (p.78), square-zero step (p.80), Tag 0954 step (p.81). StacksDual Lemmas 47.9.1 (Tag 0A6R) and 47.9.2 (p.14).
- Library declarations opened at the pins: 17. Tau Ceti `TauCeti.ModuleTower.IsAdicSystem`, `…limQuotientEquiv`, `…ker_limπ`, `TauCeti.ModuleTower.derivedLimit`, `…homotopyLimitFunctor`, `CochainComplex.IsKFlat`, `CochainComplex.exists_quasiIso_isKFlat_moduleCat`, `TauCeti.cechLocalizationTerm`, `TauCeti.cechComplexLocalization_exact`; Mathlib `AdicCompletion.isAdicComplete` and `AdicCompletion.pow_smul_top_eq_ker_eval` (both with `I.FG`), `AdicCompletion.eval_surjective`, `CategoryTheory.CosimplicialObject.Augmented`, `Module.FaithfullyFlat`, `CommAlgCat`, `CategoryTheory.Tor`, `localCohomology` (defined from `Ext(R/J^n, −)`).
- Cross-roadmap citations resolved: 4. FlatCohomologyOfHenselianAndCompleteRings §§3.1 and 3.2 Needs at this head; PrismaticCohomologyPartIII §6.41; the open revision that takes §1.10 of this README cites "DerivedModuleAlgebra §1.10", so the skipped number is in use there and no id is added twice.
- Record: merge base against head, 0 layers or items removed or retitled, 0 deletions in the folder; four units appended to Layer 3 after §1.9 and before its Examples; no section tag added, moved or removed.
- Automatic checks: all passed; the one note (bare `import Mathlib`) is about form. Nothing changed outside the five folders the pull request owns.
- Elaboration: `lake env lean` on `Suggested.lean` gave 33 `sorry` warnings and no other message. `Suggested.lean` is unchanged by the pull request and the headline theorems are unchanged, so no `#check` comparison was rerun.
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared with §§1.11–1.14 (EnhancedDerivedSheaves E2.6 is hypercover descent of sheaves in a replete topos, another object). Related, not shared: DeformationAndDerivedPatchingAlgebraPartII K0.1 owns the Noetherian Čech computation of Mathlib's `localCohomology` for modules (a consumer of this roadmap); PrismaticCohomologyPartIII §6.41, added by the same pull request, owns the animated generalization of §1.12 and names §1.12 as its ordinary case.

Source independence: changed passages only; 9 passages compared with 3 sources (Y18 Theorems 1.8, 4.3, 5.9; CS24 proof of Lemma 5.7.1, square-zero step p.80, p.81; StacksDual Lemma 47.9.1 and its proof; the routes of §§1.13 and 1.14), none shared beyond forced formulas; largest share StacksMA, 44 of 173 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§1.11–1.14 supply the module-theoretic inputs of Česnavičius–Scholze's adically faithfully flat descent for flat cohomology with supports (Purity for flat cohomology, 2023, Lemma 5.7.1 and Theorem 5.7.2). §1.11 is Yekutieli's adic flatness of limits of flat adic systems (2018). Rests on the README and CS24 §5.7.

## Not verifiable

- The seeded sample targets other than §1.12 (§§0.1, 0.2, 0.2.2, 0.5, 0.7, 0.12, 0.15, 0.16, 0.17, 1.2, 1.5, 1.7, 1.8, 1.9) are untouched text that the change does not affect. They were outside this review of the change. §§1.2–1.9 were read only as context for the new units.

## Source issues

- **Gap** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source derives `M ≅ Rlim_Δ(M ⊗^L_A A•)` from fpqc hyperdescent for modules, although `A → A•` is a faithfully flat hypercover only after derived reduction modulo the tuple; it should be the completed tensor product, which that hyperdescent gives on the Koszul reductions and in the limit, as in the proof of Lemma 5.7.1, p.78; affects nothing.

## For the human reviewers

- none
