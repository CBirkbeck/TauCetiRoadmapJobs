# Review of DerivedModuleAlgebra (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 230 changed lines since `1345a6e`. The four units added to Layer 3 (§§1.11–1.14), the new consumer sentence and the two new references were checked in full: every statement and Check was recomputed, the route of §1.13 was followed degree by degree, §1.12 was derived independently by dévissage, the locators were read in Yekutieli (arXiv v3), Česnavičius–Scholze (arXiv v3) and Stacks Lemma 47.9.1, and the library names were opened at the pins. The head is the one the previous review read, which had no finding to repair; this review finds none either. Five small corrections and one format note remain, none blocking: the layer guide stops at §1.9; the Česnavičius–Scholze locators of §§1.12–1.14 are shared between sections they support differently; §1.14 does not name Tau Ceti's Čech complex of localizations; §§1.12–1.13 name a derived limit valued in `D(A)` where the totalization needs a strict model; the description puts the sections in "Layer 1". Nothing is left for a human to decide.

## C01 — The guide to the layers still ends Layer 3 at §1.9

A reader who uses "How to read the build" to find a result is not told that Layer 3 now holds limits of flat adic systems, hypercover descent of complete modules and local cohomology. The only description of the layer is the sentence at line 64, "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, derived completeness and the completion reflector, simplicial-algebra completion and complete flatness", and §§1.11–1.14 follow §1.9 in the same layer. One added line would do, for example: "§§1.11–1.14 give limits of flat adic systems over a weakly proregular ideal, descent of complete modules along hypercovers that are faithfully flat modulo the ideal, and local cohomology through dual Koszul complexes."

## C02 — The Česnavičius–Scholze locators of §§1.12–1.14 each point partly at a passage about another statement

§1.12 (line 2463) and §1.13 (line 2510) carry the same line, "proof of Lemma 5.7.1 and square-zero step of Theorem 5.7.2, pp.78, 80", so a reader who opens either half finds the other section's statement.

- On p.78 the proof of Lemma 5.7.1 descends a module that is flat modulo the Koszul quotients along an arc hypercover whose terms are not assumed flat, from `A ≅ Rlim A•`. That is the hypothesis and conclusion of §1.13.
- On p.80 the square-zero step descends a connective complete module along a hypercover that is faithfully flat modulo the tuple. That is §1.12. The source's display there has the uncompleted tensor product; §1.12 states the completed form (correctly: its own second Check shows why), so "rests on [CS24]" would say that the completed form is the one the source's argument gives.
- On p.81 the proof of Theorem 5.7.2 computes `RΓ_J` as a colimit of `RHom(W(A)/J^n, −)` through Stacks Tag 0954. That is the quotient form which §1.14 sets aside in its third clause; the source does not write the Koszul formula there.

The smallest repair: §1.12 keeps "square-zero step of the proof of Theorem 5.7.2, p.80", §1.13 keeps "proof of Lemma 5.7.1, p.78", and §1.14 says that the source uses the quotient form at p.81 and that the Koszul formula stands in for it without weak proregularity.

## C03 — §1.14 describes `C_b` from scratch although Tau Ceti has the extended Čech complex of localizations

An implementer of §1.14 would rebuild a complex the pinned library has. The module `TauCeti.Algebra.Module.LocalizedModule.Cech` defines, for a module `M` and a family `f`, the terms `TauCeti.cechLocalizationTerm` (the products of `M_(f_S)` over subsets of a given size), the augmentation `TauCeti.cechLocalizationAugmentation` from `M`, and proves `TauCeti.cechComplexLocalization_exact` when the `f_i` generate the unit ideal, which is the module form of the step "every `C_b ⊗_T T[1/b_i]` is contractible" in the route. The Needs line (lines 2580–2583) names only Mathlib's `Localization.Away` and `DerivedCategory`. It would name these declarations, and the definition of `C_b` would say that for `M = T` it is that complex.

## C04 — §§1.12–1.13 totalize terms named by a functor valued in the derived category

Both statements form each term of the completed cosimplicial complex as "the derived limit over `n`" (lines 2448 and 2493), and both Needs lines name `TauCeti.ModuleTower.derivedLimit`. At the pin that functor goes from `DerivedCategory (ModuleTower R)` to `DerivedCategory (ModuleCat R)`; applied termwise it yields a cosimplicial diagram in `D(A)`, which has no product totalization. The strict functor `TauCeti.ModuleTower.homotopyLimitFunctor` of the same file gives a cosimplicial complex, and `TauCeti.ModuleTower.derivedLimitFactors` identifies its image with the derived limit. The two statements would say "the homotopy limit of §1.1" and the two Needs lines would name `homotopyLimitFunctor`.

## C05 — The description puts the new sections in Layer 1

The description says "DerivedModuleAlgebra Layer 1 goes from §1.9 to §1.11: §1.10 is used by the open #5319." In this README the sections numbered `1.x` are "Layer 3: derived limits, Hom and completion"; Layer 1 holds §§0.I.1–0.3. The sentence would read "DerivedModuleAlgebra Layer 3 goes from §1.9 to §1.11".

## N01 — The supplier contracts do not mention what the new sections take

The Tau Ceti module-tower row of the table lists neither `TauCeti.ModuleTower.IsAdicSystem` nor `TauCeti.ModuleTower.IsAdicSystem.limQuotientEquiv` (Needs of §1.11), and the Mathlib completion row still reads "§§1.1–1.9, …" although §1.11 uses `AdicCompletion.isAdicComplete`, `AdicCompletion.pow_smul_top_eq_ker_eval` and `AdicCompletion.eval_surjective`. A sentence at the end of each row would cover §§1.11–1.14.

## Questions for the author

- §1.12 excludes objects unbounded above. With `I`-completely flat terms, `M ⊗^L_A B^j` keeps the degrees of every complex with `I`-power-torsion cohomology, so the bounded-above case follows from the bounded case by the limit of the truncations `τ^(≥−k)`, and the bounded-below case by the colimit of the `τ^(≤k)` (the fibre of the totalization over degree `≤ k` lies in degrees `> k`). Combining the two seems to give every derived `I`-complete `M`. Is the restriction needed, or kept because the source states the step for connective modules? I did not write out the unbounded case in full.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §1.11 clauses 1–2 (sampled) | `C = ℤ`, `J = (p)`, `M_n = ℤ/p^n` | limit `ℤ_p`; `ℤ_p/p^n = ℤ/p^n`; torsion-free so `Tor_i(N, ℤ_p) = 0`, `i ≥ 1` | holds | none |
| §1.11 flatness of `M_n` needed | `M_n = ℤ/p` over `ℤ/p^n`, identity maps | `ℤ/p ⊗ ℤ/p^n = ℤ/p`; not flat for `n ≥ 2`; limit `ℤ/p`; `Tor₁^ℤ(ℤ/p, ℤ/p) = ℤ/p ≠ 0` | Check correct | none |
| §1.11 degenerate sequences | empty; `(1)` | `J = 0`: `M′ ≅ M₁`, clause 2 is flatness of `M₁`; `J = C`: `C/J^n = 0`, `M_n = 0`, `K(1)` acyclic | holds | none |
| §1.11 weak proregularity Check | `C = ℤ_p ⋉ ℚ_p/ℤ_p`, `b = p` | `p^n(a, t) = 0` iff `a = 0`, `t ∈ T[p^n] ≅ ℤ/p^n`; map `m → n` is `p^(m−n)`, onto `ℤ/p^n ≠ 0` | not weakly proregular | none |
| §1.11 clause 3 | derivation from clauses 1–2 | `C/J^n ⊗^L M = M/J^nM`; `Tor_i^(C/J^n)(N, M/J^nM) = Tor_i^C(N, M) = 0`; flat system with limit `M̂` | valid; agrees with Y18 Thm 4.3 | none |
| §1.11 Tau Ceti remark | `IsAdicSystem` at the pin | kernel of `M_(k+2) → M_(k+1)` is `J^(k+1)M_(k+2)`: its `ker_transition` after the shift; `limQuotientEquiv` under `IsPrecomplete`, finite bottom term | matches | N01 |
| §1.12 statement | dévissage on `N = M ⊗ K(f^n)` | `N′` killed by `I`: `N′ ⊗^L B^j = N′ ⊗ B^j/I`, exact by flat hyperdescent; extensions; colimits; `τ^(≥−k)` limit | true as stated | C02, C04 |
| §1.12 constant `B = A` | `L_m`, Tot | `L_m = A/I` (constant initial diagram), isomorphism; Tot of constant `M`: differentials `0, id, 0, …`, `H⁰ = M` | holds | none |
| §1.12 faithfulness Check | `A = ℤ_p`, `B^j = ℚ_p` | `ℚ_p ⊗^L ℤ/p = 0`; `L₀ = ℤ/p → 0` not faithful; completed terms 0; Tot `0 ≠ ℤ_p` | Check correct | none |
| §1.12 complete-flatness Check | `A = ℤ_p`, `B^j = ℤ/p` | mod `p` constant `ℤ/p`; `H^(−1)(ℤ/p ⊗^L ℤ/p) = ℤ/p`; Tot `ℤ/p ≠ ℤ_p` | Check correct | none |
| §1.12 `L₁` | injections `[0] → [1]` | two objects, only identities: coproduct `B⁰/I ⊗_(A/I) B⁰/I`; `L₀` empty colimit `A/I` | correct | none |
| §1.13 route (sampled) | degrees, `r` generators | `X^j ∈ [−r, 0]`; tail fibre in degrees `≥ m+1−r`, `f_i^n` null-homotopic on it; `M ⊗^L` keeps degrees | valid | C02, C04 |
| §1.13 empty sequence Check | `I = 0`, `M` flat | hypothesis `A ≅ Tot(B•)`; `Tot(A^k ⊗ B•) = A^k`; Lazard colimit commutes with the cochain complex | holds | none |
| §1.13 sequence `(1)` | `I = A` | `B^j ⊗ K(1)` acyclic, Tot acyclic: hypothesis for all `B•`; complete objects `0` | holds | none |
| §1.13 non-flat Check | Čech nerve of `A → A × A/I` | retraction `pr₁` contracts the augmented complex, also after `⊗ K`; `A/I` not flat in general | hypothesis holds | none |
| §1.13 discreteness | `M` connective | cochain complex of a cosimplicial module in `D^(≥0)`; `M ∈ D^(≤0) ∩ D^(≥0)` | holds | none |
| §1.14 dual Koszul, `s = 1` | dual of `[T -b^n→ T]` | degrees `[0, 1]`; transitions `(id, ·b)`; colimit `[T → T[1/b]]` via `y ↦ y/b^n` | matches | none |
| §1.14 Check `b = 0` | `T ≠ 0` | `C_0 = T`; stages `[T -0→ T]`, transitions `(id, 0)`; colimit `T`; one stage `T ⊕ T[−1]` | Check correct | none |
| §1.14 Check `T = ℤ`, `b = p` | `N = ℤ` | `H¹ = ℤ[1/p]/ℤ`; `ℤ/p^n` under `·p`; `px/p^(n+1) = x/p^n` | Check correct | none |
| §1.14 base-change Check | `ℤ → ℤ/p`, `b′ = 0` | right `ℤ/p[0]`; left `Tor₁(ℤ[1/p]/ℤ, ℤ/p) = ℤ/p` in degree `−1 + 1 = 0`; `Tor₀ = 0` | Check correct | none |
| §1.14 adjunction | route | fibre of `C_b ⊗ N → N`: pieces `N ⊗ T[1/b_S]`, `S ≠ ∅`; `Hom(L, X) = Hom(L ⊗^L T[1/b_i], X) = 0` | valid; Stacks 47.9.1 | C02, C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (new sentence) | FlatCohomologyOfHenselianAndCompleteRings §3.1 | yes, at this head | yes: its Needs names §§1.11 and 1.13 | consumer mention |
| Downstream consumers (new sentence) | FlatCohomologyOfHenselianAndCompleteRings §3.2 | yes, at this head | yes: its Needs names §§1.12 and 1.14 | consumer mention |
| §§1.11–1.14 Needs | other roadmaps | none cited | n/a | only §§0.K.1–1.7 of this roadmap, Mathlib and Tau Ceti |

- Downstream use: FlatCohomologyOfHenselianAndCompleteRings §3.1 (CS24 Lemma 5.7.1), 4 clauses touching this roadmap: hypothesis `A ≅ Rlim A•` on Koszul reductions → §1.13; completely flat complete `M` → §1.7; descent and discreteness → §1.13; principal case, limit of flat reductions → §1.11.
- Source locators checked against the text: 9. Y18 Definition 1.1 (p.5), Theorem 1.8 (pp.5–6), Definition 3.2 and Theorem 3.3 (pp.9–10), Theorem 4.3 (p.14), Theorem 5.9 (pp.16–17); CS24 Lemma 5.7.1 with proof (p.78), square-zero step (p.80, CS24 line 3352), Tag 0954 step (p.81, CS24 line 3404); StacksDual Lemma 47.9.1 (Tag 0A6R, p.14). Each new locator is one the consumer roadmap's contracts on `main` already gave.
- Library declarations opened at the pins: 13. Tau Ceti `TauCeti.ModuleTower.IsAdicSystem`, `…IsAdicSystem.limQuotientEquiv` (`Tower/AdicSystem`), `TauCeti.ModuleTower.derivedLimit`, `…homotopyLimitFunctor`, `…derivedLimitFactors` (`Tower/DerivedLimit`), `TauCeti.cechLocalizationTerm`, `TauCeti.cechComplexLocalization_exact`; Mathlib `AdicCompletion.isAdicComplete` and `AdicCompletion.pow_smul_top_eq_ker_eval` (both under `I.FG`), `AdicCompletion.eval_surjective`, `CategoryTheory.CosimplicialObject.Augmented`, `CommAlgCat`, `localCohomology` (colimit of Ext out of quotients).
- Cross-roadmap citations resolved: 3 (the two consumer sections and PrismaticCohomologyPartIII §6.41, which names §1.12 as its ordinary-ring case). The open revision that adds §1.10 to this README adds no §1.11–§1.14; the other open revision adds §0.26 only.
- Record: merge base against head, 0 layers or items removed or retitled, 0 lines deleted; four units appended to Layer 3 after §1.9 and before its Examples; no section tag added, moved or removed; no record line, gap or contract in the added text.
- Automatic checks: all passed; one note about a bare `import Mathlib`, form only. Nothing changed outside the five folders the pull request owns.
- Elaboration: `lake env lean` on `Suggested.lean` gave 33 `sorry` warnings and no other message. The file is unchanged by the pull request, so no headline and no signature changed.
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared with §§1.11–1.14. Related and not shared: SchemeAndStackFoundations §2.7 owns sheaf cohomology with supports and the Noetherian comparison for Mathlib's `localCohomology`; DeformationAndDerivedPatchingAlgebraPartII K0.1 owns the Noetherian module-level Čech computation; PrismaticCohomologyPartIII §6.41, added by this pull request, owns the animated form of §1.12. The two other open pull requests that change this README add other ids; the description states that whichever merges second is rebased.

Source independence: changed passages only; 9 passages compared with 3 sources (Y18 Theorems 1.8, 4.3, 5.9; CS24 pp.78, 80, 81; StacksDual Lemma 47.9.1 with its proof; the routes of §§1.13 and 1.14), none shared beyond forced formulas; largest share StacksMA, 24 of the 56 locators that directly follow a source key; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§1.11–1.14 are the module-theoretic inputs of Česnavičius–Scholze's adically faithfully flat descent for flat cohomology with supports (Purity for flat cohomology, arXiv v3 2023, Lemma 5.7.1 and Theorem 5.7.2); §1.11 is Yekutieli's adic flatness of limits of flat adic systems (2018). Rests on the README and on CS24 §5.7 as read.

## Not verifiable

- The seeded sample targets §§0.2, 0.3, 0.4, 0.11, 0.12, 0.13, 0.15, 0.16, 0.17, 1.1.1, 1.3, 1.7 and 1.9 are untouched text the change does not affect; they lie outside this review of the change. §§1.3, 1.4, 1.5, 1.7 and 1.9 were read as context for the new units only.
- Ownership against the open pull requests was checked by search of their heads and by reading the two open revisions of this README; the other open folders were not read in full.

## Source issues

- **Misprint** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source says a derived complete module is the limit over the hypercover of its plain derived tensor products with the terms; it should be the completed derived tensor products, as in the proof of Lemma 5.7.1, p.78; affects nothing.

## For the human reviewers

- none
