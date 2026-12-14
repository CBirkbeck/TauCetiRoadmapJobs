# Review of SelmerIwasawaCohomology (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `3d2f4bb`, with the pull request's title and description read against this head. The four small corrections of the previous review are repaired: §3.22 cites Tau Ceti's coefficient map and base-change isomorphism, its third Check says "finiteness", §4.30 cites §0.10 and credits ClassFieldTheory Layer 5 with the invariant it has, and the supplier contracts name the seven tower declarations. All nine declarations cited exist at the pinned Tau Ceti with the hypotheses the README gives, and the description states every change of this folder. Accepted, with no small correction and one format note carried over; nothing is left for a human to decide.

## N01 — The bookkeeping lists do not name what the new sections own or use

The list under "This roadmap owns" (from line 3215) names none of the objects of §§2.26–2.28, 3.23, 4.31 and 4.32, and `### From Mathlib` (line 3230) lacks `ContinuousCohomology.tateShafarevich`, which the *Needs* lines of §§2.12a and 2.27 cite. One clause in each list would do.

## Previous findings

- The previous review, of `3d2f4bb`, had no finding (no R01); its four small corrections and one format note are accounted for here.
- Earlier C01 (tower facts and the contracts) — repaired: `### From Tau Ceti` now names the seven tower declarations; `### From DerivedModuleAlgebra` says the facts "are Tau Ceti's … the citations of DerivedModuleAlgebra §1.T.1 here resolve to them"; §3.23's *Needs* line names them.
- Earlier C02 (§3.22 (i) and the pinned base change) — repaired: (i) cites `TauCeti.completedGroupAlgebra.mapRingHom` and says the isomorphism's "underlying `R′`-algebra isomorphism is Tau Ceti `TauCeti.completedGroupAlgebra.baseChangeEquiv`"; the *Needs* line lists both.
- Earlier C03 (§3.22 Check 3) — repaired: the Check opens "Finiteness is needed for the tensor comparison".
- Earlier C04 (§4.30 and §0.10) — repaired: the *Needs* line adds "§0.10 (Which inverse-limit hypotheses hold)" and "the local invariant on `Br F` and on `H²(F, μ_{p^m})`"; the ClassFieldTheory contract says the same.
- Earlier N01 (bookkeeping lists) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.22 (i), coefficient map through `mapRingHom` | level `U`; group element `γ` | `proj_mapRingHom`: at level `U` it is `MonoidAlgebra.mapRingHom (Γ/U) f`; `mapRingHom_of`: `γ ↦ γ`; any ring hom `f`, so a local `R → R′` is admitted | matches "induced on the finite quotients" | none |
| §3.22 (i), tensor comparison through `baseChangeEquiv` | `R′` finite free; `R = ℤ_p`, `R′ = ℤ_p⟦Y⟧` | declaration: `S ⊗[R] R[[Γ]] ≃ₐ[S] S[[Γ]]` under `[Module.Free R S] [Module.Finite R S]`, no topology; `Σ XⁿYⁿ` has infinite-rank coefficient matrix, outside the image | README claims only the underlying algebra isomorphism from the library; topology stays a target | none |
| §3.22 Check 3 | `ℤ_p⟦T⟧ → ℤ_p` (finite, not free); `ℤ_p → ℤ_p⟦Y⟧` (not finite) | `ℤ_p⟦T,X⟧/(T) = ℤ_p⟦X⟧`: comparison holds without freeness; fails without finiteness | "Finiteness is needed" is what the example shows | none |
| §4.30 route with §0.10 and Layer 5 | `F = ℚ_p` | `H²(ℚ_p, μ_{p^m}) = ℤ/p^m` (Layer 5: `H²(F, μ_n) ≃ ZMod n`), transitions onto, so `lim = ℤ_p`, `lim¹ = 0`; corestriction preserves invariants (`invMap_brCor`) | consistent; §0.10 now cited | none |
| Six-term sequence in `### From Tau Ceti` | levelwise `0 → A_n → B_n → C_n → 0` | `exact_limMap_connecting`: exact at `lim C`; `exact_connecting_limOneMap`: exact at `lim¹ A`; hypotheses levelwise injective, exact, surjective | as the contract says | none |
| Milnor sequence in `### From Tau Ceti` | `c.Rel i j`, cohomological `i = k−1`, `j = k`; tower `ℤ ←p ℤ` | `lim¹ H_i(C_n) → H_j(lim C) → lim H_j(C_n)`, injective, exact, onto, under shift onto in every degree; `lim¹(ℤ ←p ℤ) = ℤ_p/ℤ ≠ 0` | indexing `lim¹ H^{k−1}` → `H^k` correct; Mittag-Leffler needed | none |
| §3.23 *Needs* line | finite groups `H^r(X_{F′}, j_*(T/λ^n))` | finite towers are Mittag-Leffler, so `subsingleton_limOne_of_isMittagLeffler` gives `lim¹ = 0`, and the Milnor theorems give `H^r_Iw = lim H^r` | supports claim (a) | none |

The rows for the untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.22 | PadicMeasuresIwasawaAlgebras §§4.4–4.5 | yes (§4.4 *The invariants μ and λ, projectors and components*; §4.5 *The Iwasawa coordinate and the initial Fitting ideal*) | yes: generator change and the completed coordinate | item unchanged on a changed line |
| §3.23 | ArithmeticGaloisDuality §R02.4.3, §R02.4.4, §D7.3 | yes, `main` (the two bold targets of §D7.3 are there) | yes | items unchanged on a changed line |
| §3.23 | SchemeAndStackFoundations §§2.2, 2.15 | yes, `main` (Leray and Čech; Gabber, fields, limits, Hochschild–Serre) | yes | items unchanged |
| §3.23 | DerivedModuleAlgebra §1.1 | yes, `main` (*Derived limits of towers*) | yes: `Rlim` preserves triangles | item unchanged |
| §3.23 | ProfiniteCohomology Layer 11 | yes, `main` (cohomological dimension) | yes | item unchanged |
| §3.23 | Tau Ceti module towers (four declarations) | yes, at the pin | yes | replaces DerivedModuleAlgebra §1.T.1 |
| §4.30 | ClassFieldTheory Layer 5 | yes, `main` (Brauer group, `H²(F, μ_n) ≃ ZMod n`, `invMap_brCor`) | yes, as now worded | wording corrected by this change |
| §4.30 | ClassFieldTheory Layer 6 | yes, `main` (`cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`, characteristic zero) | yes | item unchanged |
| `### From DerivedModuleAlgebra` | DerivedModuleAlgebra, Scope and ownership, on §1.T.1 | yes, `main`: "Citations of §1.T.1 … resolve to the Tau Ceti tower declarations" | yes | — |

- Changed passages: seven lines replaced and one paragraph added in `README.md`; no statement, heading, layer or Lean declaration changes.
- Library declarations opened at the pinned Tau Ceti, nine: `completedGroupAlgebra.mapRingHom`, `baseChangeEquiv` (`TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/BaseChange.lean`); `ModuleTower.subsingleton_limOne_of_isMittagLeffler` (`Tower/MittagLeffler/Basic.lean`); `ModuleTower.connecting`, `exact_limMap_connecting`, `exact_connecting_limOneMap` (`Tower/Exact.lean`); `ComplexTower.limOneToHomology_injective`, `exact_limOneToHomology_homologyToLim`, `homologyToLim_surjective` (`Tower/Milnor/Basic.lean`). Read in the source; the object file of the base-change module is not built here, so no `#check` probe ran.
- Source locators: the change adds none; the sampled §§3.22 and 4.30 change only in library citations, a Check's first word and *Needs* items, so no locator fell in a changed passage.
- Cross-roadmap citations resolved: the nine rows above.
- Title and description, read at the live text (38,911 characters) against this head: the new-units row (§§2.26–2.28, §3.23, §4.31, §4.32), "six of SelmerIwasawaCohomology" corrected sentences (§3.22 (i), its Check, its *Needs* line, §4.30's *Needs* line, the ClassFieldTheory and DerivedModuleAlgebra contracts), the note on §3.15, the seven tower declarations, and the sentence ordering #3403 all agree with the head; no Lean change of this folder is claimed and none exists.
- Record: against the merge base no layer or item is removed, retitled or renumbered; six headings added, as before.
- Dependency check: `depcheck: 25 roadmaps, 111 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks of this folder: all passed.
- `Suggested.lean` is unchanged; elaborated with `lake env lean`: six `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjecturesPartII as the previous review did; the change adds no object, so ownership is as there: ArithmeticGaloisDuality supplies cochains and duality, EulerSystemsAndKolyvaginSystems §8.31 is discrete control, the Kato `j_*` complex is consumed by the main-conjecture roadmaps; the only shared objects are those of open pull request #3403 in this roadmap, which the description orders.

Source independence: changed passages only; the changed lines are library and supplier citations, one word of a Check and two contract sentences of the roadmap's own, with no source locator, so no passage was set beside a source; the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013); §3.23 is Kato's (2004) `j_*` Iwasawa cohomology with its specialization; §§2.26–2.28 and 4.31–4.32 serve the p-converse theorems of Skinner (2020) and Castella–Grossi–Lee–Skinner through RankOneConverse and RankZeroOneBSDPartII. Rests on the README's references and those consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
