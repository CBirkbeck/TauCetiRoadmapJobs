# Review of HabiroRings (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The only changed line is the *Needs:* paragraph of §2.7. It now cites EnhancedDerivedSheaves §E5:spectra-comparison.2 for `symmetricSpectra_equiv_spectra` instead of the whole layer. That section exists at this head (this pull request creates it) and states what §2.7 uses, and §2.7's own locators in [Q] Appendix B and [HA] check out. The previous review's one finding, the name of the power-series triviality theorem, is repaired. Accepted, with one small correction and no format notes, none of them blocking. Nothing is left for a human to decide.

## C01 — §2.7 uses the comparison of Eilenberg–Mac Lane modules with the derived category, but its narrowed *Needs:* line no longer names the section that owns it

The *Needs:* paragraph of §2.7 (README line 399) now names only EnhancedDerivedSheaves §E5:spectra-comparison.2, so a reader or tool following section ids from §2.7 no longer reaches §E5:spectra-comparison.1, which the replaced layer citation covered. §2.7 uses that section directly. It says that "the comparison with derived modules over an Eilenberg–Mac Lane ring is symmetric monoidal". One of its API bullets works "under `Mod_{HZ[q±1]}≃D(Z[q±1])`". It also cites [HA] Theorem 7.1.2.13 for this. All of these are the statement and the locator of §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`, EnhancedDerivedSheaves README line 1912).

§E5:spectra-comparison.2 reaches it only through the italic name *moduleSpectra_equiv_derived* in its own *Needs:*, not by its id. No stated result becomes false: the statement of .2 composes through .1, and §2.7's supplier contract (line 1212) still lists both names. The fix would be to add "EnhancedDerivedSheaves §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`)" beside the .2 item in §2.7's *Needs:* line.

## Previous findings

- R01 (rename the theorem concluding `Nonempty (… ≃ₗ …)`): repaired. `Suggested.lean` line 165 declares `nonempty_linearEquiv_powerSeries_of_fiber`, and the API bullet of §6.5 (README line 1055) uses the same name. The elaborated type is unchanged: `[Module.Invertible (PowerSeries R) P]`, then `Nonempty ((P ⧸ Ideal.span {PowerSeries.X} • ⊤) ≃ₗ[PowerSeries R] R) → Nonempty (P ≃ₗ[PowerSeries R] PowerSeries R)`.

## Verified sound

| Statement | Instances tried | Left / constructed value | Right / required value | Result / change |
|---|---|---|---|---|
| §2.7 `L_HM=RHom_ℛ(fib(ℛ→ℛ_r),M)` (sampled; its *Needs:* changed) | M=0; M=ℛ_r; M=ℛ/(q−1) | 0; `ℛ_r⊗fib(ℛ→ℛ_r)=fib(ℛ_r→ℛ_r⊗ℛ_r)=0`, so L_Hℛ_r=0; π_*(ℛ/(q−1)) killed by q−1 | Checks of §2.7: L_H0≃0, L_HT≃0, η_{ℛ/(q−1)} an equivalence; [Q] B.2(d): complete homotopy groups give completeness | Pass |
| §2.7 `L_H(Hℤ[q^{±1}])≃H(Habiro)` | n=1, 2 | ℤ[q]/P_1 rank 1, ℤ[q]/P_2 rank 3 (deg(1−q)(1−q²)=3); P_n has unit constant and leading terms, so quotients finite free | surjective transitions, lim¹=0, derived limit = ordinary limit = Habiro ring | Pass |
| §2.7 restriction along ℛ→Hℤ[q^{±1}] only lax monoidal | M=N=Hℤ[q^{±1}] | ℛ-relative tensor `(Hℤ∧Hℤ)[q^{±1}]`, π₂=𝔽₂[q^{±1}] | HR-relative tensor Hℤ[q^{±1}], π₂=0 | Pass: not strong monoidal, as stated |
| §2.7 Ext sequence for π_k RHom(T,M) | M=Hℤ[q^{±1}], k=0, −1 | RHom(T,M)=fib(M→L_HM): π₀=0, π₋₁=H/ℤ[q^{±1}]≠0 (ΣP_n not Laurent) | Hom(R_r,ℤ[q^{±1}])=0 (no element divisible by every P_n); Ext¹(R_r,ℤ[q^{±1}])≅H/ℤ[q^{±1}] | Pass; both ends agree |
| cited EnhancedDerivedSheaves §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`) | R=ℤ, M=N=ℤ/p | π_*(Hℤ/p∧_{Hℤ}Hℤ/p): π₀=ℤ/p, π₁=ℤ/p, rest 0 | Tor₀^ℤ=ℤ/p, Tor₁^ℤ=ker(p on ℤ/p)=ℤ/p; cochain degrees 0, −1 | Pass; agrees with the section's own Check |
| §2.7 citation of .2 rather than .1 (C01) | which section states Mod_HR(Sp)≃D(R) | .2: concrete HR-modules ≃ Mod_HR(Sp) ≃ D∞(R) through *moduleSpectra_equiv_derived*, relative tensor kept | .1: Mod_HR(Sp)≃D(R), HA 7.1.2.13, the locator §2.7 gives | Supported; .1 not named by id (C01) |
| §6.5 `nonempty_linearEquiv_powerSeries_of_fiber` (previous R01) | R=ℤ, P=ℤ[[X]]; R=0 | P/XP≅ℤ; zero module | P≅ℤ[[X]] holds; trivial for R=0 | Pass; name repaired |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (README line 1926) | yes: symmetric monoidal `DK(SpΣ,W_st)≃Sp`, concrete HR ↦ `eilenbergMacLane R`, HR-modules ≃ D∞(R) with relative tensor and internal Hom, every commutative R | the changed item; C01 for .1 |
| §2.7 | EnhancedDerivedSheaves §E5:abstract | yes (line 1437; .2 module objects, .3 monoidal localization) | yes | untouched item |
| §2.7 | EnhancedDerivedSheaves Layer E3 | yes (line 1087; E3.2 localizations and adjoints) | yes | untouched item |
| §2.7 | BordismFormalGroups §F6.5 | yes (line 3216) | yes: monoidal enhancements | untouched item |
| §2.7 | GeneralizedCohomology §§G2.1–G2.7 | yes (lines 420–795) | yes: symmetric spectra, sphere, concrete HR | untouched item |
| §2.7 | DerivedModuleAlgebra §§1.1–1.5 | yes (lines 1821–2116) | yes: derived tower limits and completion | untouched item |
| §2.7 | HabiroCohomologyFoundations §0.1 | yes (line 83) | yes: reflection, limit formulas over divisibility and factorials, cyclotomic detection | untouched item |
| §2.7 | HabiroCyclotomicCompletions §1.4 | yes (line 497) | yes: P_N, its recursion and divisibility | untouched item |

- Source locators checked (§2.7, the only sampled target in the changed text): [Q] B.1–B.5 (Q line 3545–3639, printed pp.77–79). These cover the idempotent S_R, completeness as killing it, the fibre `Σ⁻¹colim S[q±1]/(q;q)_n` with transitions 1−q^{n+1}, the Ext sequence and B.2(d), B.3, B.4, and they support §2.7 as written. [HA] Proposition 2.2.1.9 (HA line 7363, printed p.197) and Theorem 7.1.2.13 (HA line 46530, printed p.1212) also check out. The Q extraction puts page breaks inside display brackets, so printed numbers were read from the footers.
- Cross-roadmap citations resolved at this head: 8 (table above). EnhancedDerivedSheaves headings differ from the merge base only by the split of E5:spectra-comparison into .1 and .2. SolidAnalyticRings, VStackSheavesAndLisseCategories and RefinedTraceMethods, also revised by this pull request and cited here, keep every heading, so no other HabiroRings citation is affected.
- Automatic checks: the worker's checks all passed. A rerun of the gate gives 0 on every counter except the count of changes outside the folder, 86. Those 86 are the other roadmap folders this pull request revises: all 87 changed files are READMEs of folders the pull request owns, and there is nothing else.
- Dependency check (`--movable`): `depcheck: 34 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `TauCetiRoadmap/HabiroRings/Suggested.lean` gives seven `sorry` warnings (lines 37, 51, 95, 106, 133, 144, 165) and nothing else. The file is unchanged since 66d1f26. Its 15 elaborated signatures show no lost binder.
- Headline theorems in `Suggested.lean` (unchanged): `exists_lift`, `mapUnique`, `free_resolution`, `laurent_regular`, `height_one`, `etale_localization_away_of_prime_dvd`, `nonempty_linearEquiv_powerSeries_of_fiber`. The docstring names those not statable at the pins (relative ring and Taylor equalizer, GSWZ comparison, K₃ lines, spectral and solid statements). The change touches none of them.
- Record: the README at the merge base and at this head both have 8 layers. No layer, heading or item is removed, retitled or renumbered, and only one *Needs:* line changed.
- Pull request text: the description says only *Needs:* paragraphs and single-object citations change, and that 87 READMEs change against main. Both agree with this folder's one-line change and with the diff.

Overlap check: read HabiroCohomologyFoundations, HabiroCohomologyFoundationsPartII, SolidAnalyticRings, QWittVectors; nothing shared. The changed line cites EnhancedDerivedSheaves for the spectra comparison it owns and restates none of it. SolidAnalyticRings (README lines 779, 795) assigns the Habiro factorial tower and §§2.6–2.12 to HabiroRings. The other roadmaps cite HabiroRings sections as consumers or suppliers. The other open pull request on this folder, a metadata pull request, merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 2 sources (Q, HA), none shared (the added text is a dependency clause naming a supplier section); largest share Q, 57 of 113 bracketed locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap builds Wagner's relative Habiro ring and its spectral completion ([Q], 2025, Appendix B, read here). It compares that ring with the Habiro ring of a number field of Garoufalidis, Scholze, Wheeler and Zagier ([G], 2024), including the K₃-indexed lines. This rests on the README summary and on [Q].

## Not verifiable

- The description's tree-wide counts (unsectioned layers, unresolved citations, cycles) concern the whole repository, not this folder; not checked.
- The seeded-sample targets other than §2.7 lie in untouched text the change does not affect; this review of the change did not re-verify them.

## Source issues

- **Misprint** in Q at the proofs of Lemma B.2 and Lemma B.3, printed pp.77–78: the source misspells "Postnikov" (filtration) and "Nakayama" (lemma); they should read Postnikov and Nakayama; affects nothing.

## For the human reviewers

- none
