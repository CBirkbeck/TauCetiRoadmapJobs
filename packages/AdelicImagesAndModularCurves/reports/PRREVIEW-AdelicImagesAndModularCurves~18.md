# Review of AdelicImagesAndModularCurves (pull request #4629 at 279a23c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 158 changed lines since `72435ad`. Checked: the four supplier gaps of the README on `main`, now replaced by citations of EffectiveDiophantineMethods §§3.30–3.31 and KatoEulerSystems §7.9 and by the new section 7.4; every supplier citation of the changed text; the route of 7.4 step by step, with its tame-inertia claims computed; the two sampled targets the change touches (6.4, 7.2); the build; the description. The theorem of 7.4 is correctly stated and its group theory checks, but one step of its route applies Hermite–Minkowski and Raynaud's bound without the input that gives their hypotheses, and no cited section supplies it (one finding, P2). Three small corrections, no format note; nothing is left for a human to decide.

## R01 (P2) — The route of 7.4 applies Hermite–Minkowski and Raynaud's bound without the fact that gives their hypotheses, and cites no section for it

An implementer of 7.4 is stuck at two places. In the treatment of classes 2–4 (README line 2712) the route shows that the extension of degree at most two is "unramified above `ℓ`" and then says "These extensions lie among finitely many fields (FF R28.1.4)". FF R28.1.4 counts extensions of fixed degree unramified outside one fixed finite set `S`; a set that grows with `ℓ` gives nothing, and the route says nothing about the places not above `ℓ`. What is needed is that `K(A[ℓ])/K` is unramified outside `ℓ` and the places of bad reduction of `A`, so that the fields are unramified outside the bad places, a set independent of `ℓ`. Earlier (line 2704) the route applies FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32, a statement about finite flat group schemes over the valuation ring, to `A[ℓ]` at a place above `ℓ`; that needs `A[ℓ]` to be the generic fibre of a finite flat group scheme there.

Neither fact is in a section the *Needs:* line lists (7.2–7.3; FF R28.1.4, R28.6.7; §R07.1.32). ArithmeticGaloisRepresentations §6.1, which 7.2 reaches through "AGR §6", proves unramifiedness at good places only for elliptic curves. Both facts are one statement of a roadmap on `main`: AbelianSchemesAndArithmeticModuli §A3.2, for an abelian scheme `A/S`, "`A[n] = ker [n]` is finite locally free of rank `|n|^{2g}`, finite étale where `n` is invertible, and its formation commutes with arbitrary base change", applied to the abelian scheme over the ring of `S`-integers of `K`, `S` the bad places. (NeronModelsAndSemistableAbelianVarieties §5.1 states the unramified half in its second sentence.) This README cites neither roadmap.

The smallest change: in the route, say that `A` extends to an abelian scheme over the `S`-integers, that by AbelianSchemesAndArithmeticModuli §A3.2 `A[ℓ]` is finite flat at the places above `ℓ` outside `S` and unramified at the places outside `S` not above `ℓ`, and that the extensions of classes 2–4 are therefore unramified outside `S`; add that section to the *Needs:* line of 7.4, to Layer 7's Dependencies and to the supplier contracts.

## C01 — In 7.4, class 5: the digit bound alone does not exclude a constant progression

The route says (line 2714) that in class 5 "the inertia eigenvalues would form a geometric progression, which the digit bound excludes". For ratio different from 1 that is right: with exponents `m` of digits in `{0, 1}` modulo `ℓ^r − 1`, no four of them are in arithmetic progression with nonzero difference (computed for `ℓ = 5, 7, 11, 13`, `r ≤ 4`; in general `2δ ≡ δ'` with digits of `δ, δ'` in `{−1, 0, 1}` forces `δ = 0` when `ℓ ≥ 5`). Ratio 1, all four characters equal to one `χ`, satisfies the digit bound (`χ = 1`). It is excluded by the multiplier: `χ² = χ̄_ℓ` on inertia, that is `2m ≡ 1 + ℓ + … + ℓ^{r−1}`, which has no solution with digits in `{0, 1}` for `ℓ ≥ 5`. Add "and the multiplier `χ̄_ℓ` of 7.2" to that clause. The class 6 step uses the Weil pairing in the same way (the ratio of `χ` and `χ̄_ℓ χ⁻¹` has order at least `ℓ − 1`: computed minimum exactly `ℓ − 1`), and could say so.

## C02 — 6.4 no longer says, where it sums up, that the levels 16 and 18 rest on the descent data of ED §§3.30–3.31

The bullet for `N ∈ {16, 18}` (line 2336) says correctly that the point lists are consumed "under their arithmetic-data hypotheses": ED §3.30 and §3.31 each assume a datum `rank J(ℚ) ≤ 0` from supplied descent tables whose "correctness, coverage and geometric compatibility are explicit hypotheses". The two sentences that sum up, "Mazur's theorem over `ℚ` is therefore proved here from … ED §§3.30–3.31 at `N = 16, 18`" (line 2371) and "the route above proves the classification" (line 2383), and the docstring of `mazur_torsion`, which lost its paragraph on the conditional route, no longer carry it, so a reader of either takes the chain as closed. Add "given the two rank data of ED §§3.30–3.31" to the sentence at line 2383 (and, if wanted, one clause to the module docstring). The level 25 needs no such clause: KatoEulerSystems §7.9 has only its admissibility condition, which holds for almost all `p` when no constituent has CM.

## C03 — 7.4 uses Mitchell's list for `PGSp₄(𝔽_ℓ)`; 7.3 states it for `PSp₄(𝔽_ℓ)`

The route says (line 2706) that the image in `PGSp₄(𝔽_ℓ)` "lies in a maximal subgroup of one of the classes 1–6 of 7.3". 7.3 classifies the maximal subgroups of `PSp₄(𝔽_ℓ)`; the image `G` of Galois only normalises `G ∩ Sp₄(𝔽_ℓ)`, so the list for `PSp₄` does not by itself place `G` (when `G ∩ Sp₄` is trivial it lies in every class). The form used is the one Dieulefait 2002, §2.1 states after Mitchell's list, for subgroups of `PGSp₄(𝔽_ℓ)` with surjective multiplier, without proof. Say in 7.4 that this is the statement used (a subgroup of `PGSp₄(𝔽_ℓ)` not containing `PSp₄(𝔽_ℓ)` stabilises one of the configurations of classes 1–5 or normalises an exceptional group), so that it is a target and not read off 7.3.

## Previous findings

The previous review (of `f4a0a3a`) had no finding. Its one small correction, C01 (four supplier gaps inherited from `main`): repaired. `gap:x1-16-rational-points` and `gap:x1-18-rational-points` are now "EffectiveDiophantineMethods §3.30 and §3.31, under their arithmetic-data hypotheses"; `gap:nebentypus-rank-zero` is "KatoEulerSystems §7.9 (Kato's Corollary 14.3 at `K = ℚ`, `χ = 1`, for any nebentypus)"; `gap:abelian-surface-open-image` is the new section 7.4. No `gap:` token remains in the README or in `Suggested.lean`. R01 and C01–C03 above are about the text this repair wrote.

The pull request's title and description, read against this head: the paragraph on this roadmap ("no layer is divided, and text is also rewritten … two docstrings of its `Suggested.lean` drop their sentences on the gaps") agrees with the change: the removed subsection and scope exclusion, the new §7.4, the new suppliers KatoEulerSystems and FiniteFlatGroupsAndIntegralPadicHodgeTheory are all named. No sentence is contradicted by this folder. The description as quoted is cut inside a later paragraph; what follows the cut was not read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4 statement (`⊇ Sp₄(𝔽_ℓ)` for almost all `ℓ`) | `ℓ = 2`, `deg f = 5`; `A = E × E'` | image `≤ S₅`, index 6 in `Sp₄(𝔽₂)`; `A[ℓ]` reducible for every `ℓ` | exceptions and `End = ℤ` both needed; statement keeps both | none |
| 7.4 first step (FF R28.6.7 with `End_L(A) = ℤ`) | commutant of `ℤ_ℓ` in `End(T_ℓ)` | `M₄(ℤ_ℓ)`; mod `ℓ` the span of `G_L` is `M₄(𝔽_ℓ)`, dimension 16 | absolutely irreducible (Burnside) | none |
| 7.4 classes 2–4: swap element has eigenvalues stable under `−1` | `ℓ = 5, 7, 11, 13`, `r ≤ 4`; control `ℓ = 3`, `r = 1` | exponents `m`, `m + (ℓ^r−1)/2` both with digits in `{0,1}`: none; at `ℓ = 3`: `m = 0`, `1` | excluded for `ℓ ≥ 5`; `ℓ ≥ 5` needed | none |
| 7.4 classes 2–4: finitely many fields | FF R28.1.4 hypothesis | needs fixed `S`; route gives "unramified above `ℓ`" only | hypothesis not supplied | R01 |
| 7.4 class 5 | same `ℓ`, `r` | nonconstant 4-term progressions: 0; constant ones allowed by digits; `2m ≡ e`: no solution | needs the multiplier for ratio 1 | C01 |
| 7.4 class 6 | same `ℓ`, `r` | minimum order of `χ̄_ℓ χ⁻²`: 4, 6, 10, 12 `= ℓ − 1`; exceptional images have element orders `≤ 12` | excluded for `ℓ > 13` | C01 (clause offered) |
| 7.2 finiteness from 7.4 | `G ⊇ Sp₄(𝔽_ℓ)`, `ν(G) = 𝔽_ℓˣ` | `|G| = (ℓ−1)·|Sp₄(𝔽_ℓ)| = |GSp₄(𝔽_ℓ)|` | `G` is everything | none |
| 6.4, `N = 16` (ED §3.30) | curve `v² = u(u²+1)(1+2u−u²)` mod 3 | `f(0)=0`, `f(1)≡1`, `f(2)≡1`, `∞`: 1+2+2+1 = 6 points; six listed points | every residue point is a listed point | C02 (wording) |
| 6.4, `N = 18` (ED §3.31) | sextic mod 5 | `g(0)=1`, `g(1)≡3`, `g(2)≡2`, `g(3)≡3`, `g(4)≡1`, `∞±`: 2+2+2 = 6 | agrees with the six listed points | C02 (wording) |
| 6.4, `N = 25` (KatoEulerSystems §7.9) | newforms of level 25, character of order 5 | genus of `X_{{±1,±7}}(25)` is 4 = 4 characters × dimension 1, `S₂(Γ₀(25)) = 0`; no imaginary quadratic discriminant divides 25 | one orbit, `A_f` of dimension 4, no CM: §7.9 applies | none |
| Serre 1986, Théorème 3 (sample 7.2; locator of 7.4) | hypothesis (ii) | `n = 2` is listed; conclusion `G_{K,ℓ} = GSp(T_ℓ, e_ℓ)` for large `ℓ`, printed p. 97 | supports 7.4 by reduction mod `ℓ` | none |
| Mazur 1977, Theorem (8) (sample 6.4; docstring of `mazur_torsion`) | page | previous page foot prints 34 | p. 35 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §3.30 | yes | yes: `C₁₆(ℚ)` is the six listed points, under a rank datum | same curve as 6.4's model target |
| 6.4 | EffectiveDiophantineMethods §3.31 | yes | yes: `C₁₈(ℚ)` is the six listed points, under a rank datum | same sextic |
| 6.4 | EffectiveDiophantineMethods §3.21 | yes | yes: a datum of `rank A ≤ r` from §3.23 | names the sense of "descent datum" |
| 6.4 | KatoEulerSystems §7.9 | yes | yes: `A(K)^(χ)` finite when `L(A, χ, 1) ≠ 0`, any nebentypus, admissible `p` | admissibility holds for almost all `p` without CM |
| 6.4 | EllipticCurveModularityPartII §§5.0b, 6.0d, 6.0e | yes | yes | wording unchanged |
| 6.4 | ModularCurvesPartII §§5.17, 8.2, 9.3 | yes | yes: §5.17 (c) compares `Y_{K₁(N)}` with ModularCurves' `Y_μ(N)`; §8.2 gives `ℚ(X₀(N)) = ℚ(j(q), j(q^N))`; §9.3 the Fricke involution on `X₀(N)_K` | citation unchanged by this change; used at `N = 21` for `W₂₁` |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4 | yes | only with a fixed `S` | R01 |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.6.7 | yes | yes: the image generates the commutant of `End_K(A) ⊗ ℤ_l` for almost all `l` | applied over `K` and over `L` |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes, part (iii) with `e = 1`, for a finite flat group scheme | the finite flat model is R01 |
| 7.4 | ArithmeticGaloisRepresentations §§7.11–7.14 | yes | ownership pointer only | "Big images for `GSp₄`" to "Big subgroups" |
| 3.4, Layer 3 Dependencies, contracts | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | as in the previous review |

- Source locators checked: 3 (Serre 1986 Théorème 3, `serre1986` line 61, printed p. 97; Dieulefait 2002 §2.1, `dieulefait2002` lines 73–95, with §§3.4–3.7, lines 297–374, read for the route; Mazur 1977 Theorem (8), `mazur1977` line 112). The other thirteen sampled targets lie in text the change neither touches nor affects; the README flags no locator as unverified.
- Cross-roadmap citations resolved: 11 (table above); AbelianSchemesAndArithmeticModuli §A3.2 and NeronModelsAndSemistableAbelianVarieties §5.1 opened for R01.
- Record: the merge-base README has 8 layers and the head keeps all 8 with their titles; one heading added (7.4), one removed (the list of supplier gaps, a subsection of the supplier contracts and no layer or item); no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line. KatoEulerSystems names this roadmap once, in its scope, as the owner of surjectivity over number fields, and takes nothing from it; FiniteFlatGroupsAndIntegralPadicHodgeTheory, FaltingsFinitenessAndIsogenyTheorems and EffectiveDiophantineMethods do not name it.
- Automatic checks: every check passed; the bare `import Mathlib` note is about form.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses 'sorry'` warnings, no other warning, no error. The change to the file is two docstrings; no statement changed, so the one-tactic probe and the `#check` comparison were not run again.
- Downstream use: finiteness of `nonmaximalPrimes A`, 5 clauses: principally polarised surface and `A[ℓ]` with its pairing → 7.2; `End(A_{K̄}) = ℤ` → hypothesis; `⊇ Sp₄(𝔽_ℓ)` for almost all `ℓ` → 7.4; surjective multiplier → 7.2; the fixed ramification set and the finite flat model inside 7.4 → no provider cited (R01). Not statable in Lean: the module docstring names the missing carrier (the Jacobian of a genus-two curve with its `ℓ`-torsion and Weil pairing).
- Duplication: no other roadmap on `main` states the large-image theorem for abelian surfaces; ArithmeticGaloisRepresentations §§7.9–7.14 take large images as hypotheses. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, BianchiModularForms, ArithmeticGaloisRepresentations, EllipticCurveModularityPartII. Owners unchanged by this change: gonality and models of `X_H` — CanonicalModelsAndGonality; congruence subgroups as open subgroups of `GL₂(Ẑ)` — this roadmap; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4. New in this change: the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4, which says it belongs in ArithmeticGaloisRepresentations Layer 7, where nothing states it.

Source independence: changed passages only. 5 passages of 7.4 compared with 2 sources (`dieulefait2002` §§2.1, 3.4, 3.6, 3.7; `serre1986` §2.3), none shared: the route's steps are argued differently from Dieulefait's and in other words. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list in C03 was read in Dieulefait 2002, §2.1 only.

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
