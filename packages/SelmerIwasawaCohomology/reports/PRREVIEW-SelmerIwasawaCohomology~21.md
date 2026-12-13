# Review of SelmerIwasawaCohomology (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `7dd32de`: eight *Needs* lines now name the Tau Ceti tower declarations instead of DerivedModuleAlgebra §1.T.1, one *Needs* item of §3.6 names its roadmap, and the closing `j_*` remark of §3.15 now points to §3.23. All seven declarations named exist at the pinned Tau Ceti and state what the sections use, and the two earlier corrections that were acted on are repaired. No statement is false or unsupported. Accepted, with four small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The tower facts are now cited in two ways, and the supplier contracts follow neither completely

A reader who goes from a *Needs* line to the contracts finds no entry for what it cites, and one who follows the remaining citations of DerivedModuleAlgebra §1.T.1 finds no section of that number.

The *Needs* lines of §§0.7–0.10, 2.20, 3.1 and 3.15 cite "Tau Ceti's module towers" with `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `TauCeti.ModuleTower.connecting`, `exact_limMap_connecting`, `exact_connecting_limOneMap` and the three `TauCeti.ComplexTower` Milnor theorems. `### From Tau Ceti` (from line 3234) lists none of them. Meanwhile proof routes (among them those of §§0.7, 0.8, 3.15 and 3.23), the *Needs* line of §3.23 (line 2381), four Dependencies paragraphs and `### From DerivedModuleAlgebra` (line 3306, "§1.T.1 supplies `lim` and `lim¹`, the Mittag–Leffler criterion, the six-term exact sequence and the Milnor sequence") still cite DerivedModuleAlgebra §1.T.1. DerivedModuleAlgebra on `main` has no heading 1.T.1; its Scope says that citations of §1.T.1 resolve to the Tau Ceti tower declarations, so nothing is broken, but the two forms stand side by side.

The smallest repair is one sentence in `### From Tau Ceti` naming the seven declarations (module `TauCeti/Algebra/Category/ModuleCat/Tower/`), and in `### From DerivedModuleAlgebra` the opening sentence reworded to say that the `lim`, `lim¹`, Mittag–Leffler, six-term and Milnor facts are Tau Ceti's, to which that roadmap's §1.T.1 citations resolve. The *Needs* line of §3.23 would take the same form as the other eight.

## C02 — Untouched text: §3.22 (i) (lines 2329–2341) re-proves a tensor comparison that the pinned Tau Ceti has

The pinned Tau Ceti has, in `TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/BaseChange.lean`, the coefficient map `TauCeti.completedGroupAlgebra.mapRingHom` and the isomorphism `TauCeti.completedGroupAlgebra.baseChangeEquiv : S ⊗[R] R[[Γ]] ≃ₐ[S] S[[Γ]]` for `S` finite and free over `R`. Citing both in (i) and in its *Needs* line would leave as the target the coordinate description, the compatibility with `ι` and `Tw_κ`, and the topology. No statement changes.

## C03 — Untouched text: the third Check of §3.22 (line 2339) shows that finiteness is needed, not freeness

The Check opens "Finite freeness is needed for the tensor comparison", and its example `R′ = ℤ_p⟦Y⟧` is not finite over `ℤ_p`. Freeness is not needed: for `R = ℤ_p⟦T⟧ → R′ = R/(T)`, `R′ ⊗_R R⟦X⟧ = ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧ = R′⟦X⟧`, although `R′` is finite and not free. "Finiteness is needed" would say what the Check shows.

## C04 — Untouched text: §4.30 passes `H²(F, ℤ_p(1))` to an inverse limit without citing §0.10, and the ClassFieldTheory contract credits Layer 5 with an invariant it states only at finite level

The route of §4.30 (line 3133) uses `lim_cor H²(F_m, ℤ_p(1)) ≅ ℤ_p` through the local invariant. §0.10 asks that every interchange of `H²` with an inverse limit cite it, and the *Needs* line of §4.30 (line 3143) omits §0.10. ClassFieldTheory Layer 5 gives the invariant on `Br F` and on `H²(F, μ_{p^m})`, nothing with `ℤ_p(1)` coefficients. The repair: add §0.10 to §4.30's *Needs* line, and write there "the local invariant on `Br F` and on `H²(F, μ_{p^m})`, which corestriction preserves".

## N01 — The bookkeeping lists do not name what the new sections own or use

The list under "This roadmap owns" (from line 3215) names none of the objects of §§2.26–2.28, 3.23, 4.31 and 4.32, and `### From Mathlib` lacks `ContinuousCohomology.tateShafarevich`, which §§2.12a and 2.27 cite.

## Previous findings

- The previous review, of `7dd32de`, had no finding (no R01); its five small corrections and one format note are accounted for here.
- Earlier C01 (description and #3403) — repaired: the description now says #3403 "also adds §§2.12b and 3.15a to SelmerIwasawaCohomology … whichever merges second cites the other's sections for what they already state".
- Earlier C02 (§3.15 remark against §3.23) — repaired: line 2188 ends "is asserted here; §3.23 gives it in every degree".
- Earlier C03 (§3.22 (i) and `baseChangeEquiv`) — not repaired: C02 above.
- Earlier C04 (§3.22 Check 3) — not repaired: C03 above.
- Earlier C05 (§4.30 and §0.10) — not repaired: C04 above.
- Earlier N01 (bookkeeping lists) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.7 `lim¹ μ_{p^m}(K) = 0` through `subsingleton_limOne_of_isMittagLeffler` | `K = ℚ`, `p` odd; `K ⊇ μ_{p^∞}` | `μ_{p^m}(ℚ) = 1`: images stabilise at 1; all `μ_{p^m}`: `ζ ↦ ζ^p` onto; both Mittag-Leffler, `lim¹ = 0` | holds; declaration takes `ℕᵒᵖ ⥤ ModuleCat R`, any ring | none |
| Negative control for the same declaration | tower `ℤ ←p ℤ ←p …` | images `p^k ℤ` do not stabilise; `lim = 0`, `lim¹ = ℤ_p/ℤ ≠ 0` (Tau Ceti's `Tower/Padic.lean` proves the hypothesis cannot be dropped) | hypothesis needed | none |
| §0.8 Milnor sequence through the three `ComplexTower` theorems | cochains `C(G_K, μ_{p^m})` | `μ_{p^{m+1}} → μ_{p^m}` onto and coefficients finite ⇒ cochain transitions onto ⇒ termwise shift onto, the theorems' hypothesis `hC`; `i → j` with `c.Rel i j`: `lim¹ H⁰ → H¹ → lim H¹` | hypotheses met | none |
| §2.20 six-term sequence through `connecting` and its two exactness theorems | levelwise `0 → A_n → B_n → C_n → 0` | hypotheses `hf`, `hfg`, `hg` are levelwise injective, exact, surjective; exactness at `lim C` and at `lim¹ A` | matches the cited target | none |
| §3.15 last `j_*` remark against §3.23 | `Σ = ∅`; `Σ ≠ ∅` | §3.23: `RΓ(X, j_*M_U) ≅ Fib(C(G_{F,S}, M) → ⊕_Σ Cone(infl_v))` in every degree; remark now defers to it | consistent | none |
| §3.6 *Needs* item | ProfiniteCohomology Layers 7, 10 | Layer 7 "coinduced modules and Shapiro's lemma", Layer 10 "continuous cohomology in all degrees" | resolves | none |
| §3.22 Check 3 (untouched) | `ℤ_p⟦T⟧ → ℤ_p` | `ℤ_p⟦T, X⟧/(T) = ℤ_p⟦X⟧`: finite, not free, comparison holds | wording | C03 |
| §4.30 route (untouched) | `F = ℚ_p` | `H²(ℚ_p, ℤ_p(1)) = lim Br[p^m] = ℤ_p` needs §0.10 | citation | C04 |

The rows for the untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.6 | ProfiniteCohomology Layer 7 | yes, `main` | yes: closed-subgroup coinduction | — |
| §3.6 | ProfiniteCohomology Layer 10 | yes, `main` | yes: all-degree continuous cohomology and Shapiro | the roadmap's name was missing before |
| §0.8 | PerfectoidTowers §P9.0 | yes, `main` | yes | item unchanged on a changed line |
| §0.9 | HeightsAndUnits §4.2; ArithmeticGaloisDuality §§R02.3.0c, R02.3.3 | yes, `main` | yes | items unchanged on a changed line |
| §3.1, §3.15 | ArithmeticGaloisDuality §§R02.1.2, R02.3.1, R02.3.3, R02.4.4; PerfectoidTowers §P9.0; NoncommutativeAndEquivariantIwasawa §F.4; IntegralIwasawaTheory §§10.0, 10.2; SchemeAndStackFoundations §§1.1, 2.1, 2.2, 2.11, 2.15 | yes, `main` | yes, as the previous review resolved them | items unchanged on changed lines |
| §3.1 | ProfiniteCohomology Layer 7; ProfiniteCohomology Layer 10 | yes, `main` (§7.2 Shapiro's lemma with its corestriction compatibility; §10.4 all-degree Shapiro) | yes: finite-level Shapiro with corestriction transitions | items unchanged on a changed line |
| §3.6 | ArithmeticGaloisDuality §R02.2.3 | yes, `main` (*Restriction and corestriction descent for finite index*: `cor ∘ res = n` for open `U` of index `n`) | yes: descent for the semilocal module | item unchanged on a changed line |
| §3.15 | LocalFieldsRamification Layer 4 | yes, `main`, under `Completed/` (the tame quotient: inertia, wild inertia, the tame character `I_K/P_K ≃ Ẑ^{(p')}(1)`) | yes: tame quotient of `I_v` | item unchanged on a changed line |
| §3.15 | ProfiniteCohomology Layer 11 | yes, `main` (§11.5 `cd_p H ≤ cd_p G` for closed `H`; §11.6 `cd_p Ẑ = 1`) | yes: `cd_p(I_v) = 1` at `v ∤ p`, the tame quotient being a closed subgroup of `Ẑ` and wild inertia prime to `p` | item unchanged on a changed line |
| §§0.7–0.10, 2.20, 3.1, 3.15 | Tau Ceti module towers (seven declarations) | yes, at the pin | yes | C01 on the contracts |

- Changed passages: nine lines replaced by nine; eight *Needs* lines and one remark. No statement, heading, layer or Lean declaration changes.
- Library declarations opened at the pinned Tau Ceti, seven: `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` (`Tower/MittagLeffler/Basic.lean`), `TauCeti.ModuleTower.connecting`, `exact_limMap_connecting`, `exact_connecting_limOneMap` (`Tower/Exact.lean`), `TauCeti.ComplexTower.limOneToHomology_injective`, `exact_limOneToHomology_homologyToLim`, `homologyToLim_surjective` (`Tower/Milnor/Basic.lean`), all under `TauCeti/Algebra/Category/ModuleCat/`.
- Source locators: the change adds none, and no target of the seeded sample has a changed statement (§0.9 and §3.15 change only in a *Needs* line and a closing remark).
- Cross-roadmap citations resolved on `main`: the rows above; DerivedModuleAlgebra's Scope sentence on §1.T.1 was read for C01.
- The description was read at its live text against this head: the new-units row for this folder (§§2.26–2.28, §3.23, §4.31, §4.32), the sentence on #3403 and the 186-line change against `main` agree with the head.
- Record: no layer or item of the README at the merge base is removed, retitled or renumbered; six headings added, as before.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`. Automatic checks: all passed. `Suggested.lean` is unchanged since `7dd32de`; elaborated with `lake env lean`, six `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjecturesPartII as the previous review did; the change adds no object, so ownership is as there: ArithmeticGaloisDuality supplies cochains and duality, EulerSystemsAndKolyvaginSystems §8.31 is discrete control, the Kato `j_*` complex is consumed by the main-conjecture roadmaps; the only shared objects are those of open pull request #3403 in this roadmap, which the description now orders.

Source independence: changed passages only; the nine changed lines are citation lists and one sentence of the roadmap's own, with no source locator, so no passage was set beside a source; the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013); §3.23 is Kato's (2004) `j_*` Iwasawa cohomology with its specialization; §§2.26–2.28 and 4.31–4.32 serve the p-converse theorems of Skinner (2020) and Castella–Grossi–Lee–Skinner through RankOneConverse and RankZeroOneBSDPartII. Rests on the README's references and those consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
