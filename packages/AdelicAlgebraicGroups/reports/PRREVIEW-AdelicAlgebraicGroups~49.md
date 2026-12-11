# Review of AdelicAlgebraicGroups (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 682 changed lines since `d2ef351`. Every added or changed passage was reviewed (the new sections 1.5a, 2.6, 3.4a, 4.1a, 4.2a and 4.5a, the replaced citation of 1.5, and the edited overview, dependency, scope, supplier and reference lines), with the source locators read at the text, every supplier citation resolved at this head, and the worked Checks recomputed. The verdict is accepted, with no finding: the statements, their conventions and their Checks agree with each other, with the sections they build on and with the sources that could be read. There is one small correction (the description names three of the six sections this roadmap gains) and no format note; nothing is left for the human reviewers.

## C01 — The description names three of the six sections this roadmap gains

The description presents this roadmap as "AdelicAlgebraicGroups (Tamagawa numbers of tori, strong approximation for any finite set of places, the mass)", which is 4.1a, 4.2a and 4.5a. The head also adds 1.5a (stabilizers of lattices are compact open, and every compact open subgroup stabilizes a family of local lattices), 2.6 (the measure of a top form on a smooth variety over a local field, the Tamagawa measure of `M ⋉ N`, invariant gauge forms and quotient measures on homogeneous spaces) and 3.4a (`τ(G_m) = 1`, `τ(M ⋉ N) = τ(M)`). Section 2.6 is the largest addition to the folder, and it is the one the family's OrbitMeasuresOnAdelicGroups now declares itself a corollary of, so a reader of the description cannot tell where that general statement lives.

Extending the parenthesis would make the text right, for example: "AdelicAlgebraicGroups (lattice stabilizers, §1.5a; measures of top forms, groups with a unipotent radical and homogeneous spaces, §2.6; the Tamagawa numbers of `G_m` and of groups with a unipotent radical, §3.4a; Tamagawa numbers of tori, §4.1a; strong approximation for any finite set of places, §4.2a; the mass, §4.5a)".

## Previous findings

- The previous report raised no finding. Its C01 (the description did not say that 1.5 changes its source) is repaired: the description's list of wrong statements on `main` now has the entry "**AdelicAlgebraicGroups §1.5.** … cited Borel (1963), §5.5, whose sufficient condition … fails for `GL_n`. It now cites Oesterlé (1984), Chapter I, Proposition 5.3 with its proof and Corollary 5.4".
- Its question on 4.1a (whether ClassFieldTheory layers 5 and 10 are needed beside 0 and 11) is not carried: Oesterlé IV 2.5 (oesterle lines 1506–1575) proves the duality from the idele-class formation and its fundamental class alone, and the pairing of IV 2.7 uses the sum of local invariants, which ClassFieldTheory Layer 11 states to be the invariant of the global class formation.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| 1.5 unimodularity (citation replaced) | `GL₂`; Borel subgroup | Oesterlé I 5.3: modulus `‖det Ad‖^{-1}`; `GL₂`: `det Ad = 1`; Borel: `a/d ≠ 1` | supported (oesterle 470–477); none |
| 1.5a *lattice-stabilizers* (a)–(c) | `GL₂/ℚ`, `U = gGL₂(ℤ̂)g^{-1}`, `g = diag(p,1)` | `g[[a,b],[c,d]]g^{-1} = [[a,pb],[c/p,d]]`: fixes `pℤ_p ⊕ ℤ_p`, not `ℤ_p²`; (c) sum over finite `U_v/(U_v ∩ Stab)` | true; Borel 2.1, 8.7 support it; none |
| 2.6 *top-form-measure* | `G_m`, `dT/T`; `ω ↦ 2ω` | `(1−p^{-1})`; factors `|2|_ℝ = 2`, `|2|_ℂ = 4`, `|2|_{ℚ₂} = 1/2` | agrees with AA.2.4; none |
| 2.6 *tamagawa-measure-unipotent-radical* | `B ⊂ SL₂`; affine group `(a,b)` | `a(t)n(u)a(t)^{-1} = n(t²u)`, `χ = t²`; `da·db/a²` right-translated by `a₀` scales by `a₀ = χ` in Mathlib's convention | modular character `|χ(m)|` agrees with AA.2.2, AA.3.1; none |
| 2.6 *homogeneous-gauge-measure* (i)–(ii) | `B → G_m`; `SL₂×G_m` on `𝔸²`; affine group on `𝔸¹`; `G_m ⋉ G_a²` with weights `(1,−1)`, `H` first `G_a` | left form `du∧dt/t³`, right `du∧dt/t`; `(1,s)^*dy₁∧dy₂ = s^{-2}`; `dy ↦ a·dy`; non-unimodular quotient still gets right Haar measure | Checks true; (ii) consistent when `G/H` is not unimodular; none |
| 2.6 *homogeneous-gauge-measure* (iii) | `GL₂ → PGL₂`, `H` scalars | `(1−q^{-1})(1−q^{-2})/(1−q^{-1}) = 1−q^{-2} = #PGL₂(k_v)q^{-3}`; `det ↦ t²`, cokernel `ℤ/2` | true; Oesterlé III 3.1–3.3 support it; none |
| 3.4a *tamagawa-multiplicative-group* | `ℚ`; `ℚ(i)` | `ℚ`: `μ¹ = 1 = κ`; `ℚ(i)`: `κ = 2π/(4·2) = π/4`, `μ¹ = 2π·(1/2)/4 = π/4`; `τ_{G_m} = κ^{-1}ν_T` | `τ = 1` both; normalizations agree with AA.0.4 and ANT II §5.3j; none |
| 3.4a *tamagawa-number-unipotent-radical* | `B ⊂ SL₂`; Heisenberg; affine group | `τ(B) = τ(G_m)·1 = 1`; `1·1`; `da·db/a² = (da/a)db′` in `(a,0)(1,b′)`, `(da/a)(db/a)` in `(1,b)(a,0)` | true; left translate is the right side; none |
| 4.1a *tamagawa-torus-ono* | `G_m`; `Res_{E/F}G_m` | `H¹(F,ℤ) = 0`, Ш trivial: `1/1`; Shapiro and Hilbert 90: `1/1` | agrees with 3.4a; Oesterlé IV 3.3 (line 1778); none |
| 4.1a *tamagawa-quadratic-norm-torus* | `ℚ(i)/ℚ` | `vol(ℝ) = π`; at 2: `(1/2)/(1/2) = 1`, index 2, so 2; odd `p`: `(1−η(p)/p)·λ_p = 1`; `(4/π)·π·2/4` | `τ = 2 = #H¹/#Ш = 2/1`; none |
| 4.2a *strong-approximation-any-places* | `D¹`, `S = {p}` split; `S = {∞}`; `S = ∅` | `SL₂(ℚ_p)` noncompact: dense; `D¹(ℝ)` compact: excluded; `G_∅` trivial, `G(F)` discrete | matches Rapinchuk Theorem 2.3 (line 565), any finite `S`; none |
| 4.5a *class-set-integration* | `GL₁/ℚ`, `U = ℤ̂^×`; norm-one torus; index-2 `U′` | one class, `Γ = {±1}`, mass `1/2`, volume `1·2/2 = 1`; `h/|μ(k)|`; `1 = 2·(1/2)` | agrees with *Volume of a level quotient* and *Fibre mass*; none |
| Scope: GeometryOfNumbers §3.3.4 as a case of 4.5a | `SO(q)` totally positive | §3.3.4: mass `= vol(G(K)\G(𝔸))/(vol(G(K_∞))vol(K_f))`; 4.5a with `A_G` trivial gives the same | sentence true; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 (citation changed, needs unchanged) | ReductiveGroupsPartII RG2.4 `Decomposition.modularCharacter_eq_one` | yes | yes | unchanged need |
| 2.5 *tamagawa-restriction-scalars* | AnalyticNumberTheoryPartI §2.18a | yes | yes | induction at every finite place, ramified included: `L_F(s, Ind σ) = L_M(s, σ)` for finite separable `M/F`; nonzero leading coefficient at `s = 1` of order `dim V^G` |
| 2.6 *top-form-measure* | ReductiveGroupsPartII RG2.0 *smooth-group-analytic-charts* | yes | yes | every nondiscrete locally compact `K` of characteristic zero; analytic change of variables stated |
| 2.6 *top-form-measure* | ReductiveGroups 3A.5d | yes | yes | charts of smooth `ℂ`-schemes |
| 2.6 *top-form-measure* | AnalyticNumberTheoryPartII §5.3f | yes | yes | `dx_v(𝒪_v) = 1` |
| 2.6 *tamagawa-measure-unipotent-radical* | ReductiveGroups Layer 6A, item 1 | yes | yes | Levi complements; filtration normal in `G` with vector-group quotients |
| 2.6 *homogeneous-gauge-measure* | ReductiveGroups Layer 3A and 3A.5f | yes | yes | orbit locally closed, smooth for reduced `G`; orbit projection smooth in characteristic zero |
| 2.6 *homogeneous-gauge-measure* | ReductiveGroupsPartII RG2.3 | yes | yes | RG2.3.7: Lang's theorem and surjective reduction of smooth models |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §§5.3h, 5.3j | yes | yes | Poisson summation for ideles acting by scalars; local zeta integrals holomorphic on `Re s > 0` |
| 3.4a *tamagawa-number-unipotent-radical* | AnalyticNumberTheoryPartII §§5.3h, 5.3k | yes | yes | `𝔸_F/F` of volume one; quotient measures compose in stages |
| 3.4a *tamagawa-number-unipotent-radical* | ReductiveGroups Layer 6A, item 1 | yes | yes | `U(k) → (U/U₁)(k)` onto |
| 4.1a *tamagawa-torus-ono* | ClassFieldTheory layers 0, 11 | yes | yes | Tate–Nakayama; global class formation with the sum of local invariants |
| 4.1a *tamagawa-quadratic-norm-torus* | ClassFieldTheory layer 13 | yes | yes | `cyclicHasseNorm` |
| 4.5a *class-set-integration* | AnalyticNumberTheoryPartII §5.3k | yes | yes | unfolding for a countable discrete subgroup |

- Source locators read at the text: 22 (Oesterlé I 2.3–2.4, 3.6, 4.7, 5.3, 5.4, 5.9, 5.12, 5.14 (1)–(2), Introduction p. 13, II 1.3, III 3.1–3.2, 3.3, 5.3, IV 2.5, 2.7, 3.1, 3.2 with its proof, 3.3, A.1.4; Borel 2.1, 8.7; Rapinchuk Theorem 2.3; Loeffler 3.1.2, 3.1.6; Arthur (2.1)); all carry the cited number and printed page.
- Seeded sample: of the sampled sections, 1.5, 2.5, 3.4a and 4.2a fall in changed passages and are in the table; 0.4, 2.2 and 4.1 are cited by the new sections and were read where cited; the README flags no locator as unverified.
- Library declarations opened at the pins: 10 (`TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`, `TauCeti.SchemeAction.smooth_toOrbit_of_charZero`, `TauCeti.dedekindZeta_eulerProduct_hasProd`, `TauCeti.CommHopfAlgCat.geometricCharacterGroup` and its Galois action, `Submodule.IsLattice`, `ImplicitFunctionData.implicitFunction`, `NumberField.dedekindZeta_residue`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`, `groupCohomology.coindIso`, `groupCohomology.H1ofAutOnUnitsUnique`); all exist with the hypotheses used.
- Cross-roadmap citations resolved at this head: 14 (table above); internal item names cited by the new sections resolved: 17.
- Record: against the merge base no layer, heading or Lean declaration is removed or retitled; 6 headings added; the 36 deleted lines are reflowed or extended sentences, and the two statements of 1.5 are unchanged. `Suggested.lean` is identical to `main`'s, so the one-tactic probe and the signature comparison had nothing new to test.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier roadmap is added: ReductiveGroups, ReductiveGroupsPartII, AnalyticNumberTheoryPartII and ClassFieldTheory were suppliers on `main`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``.
- Title and description, read in full as they stand now: the entry for §1.5 and the sentence naming this roadmap are true of the head; the shared-folder order for this folder (#4172, this pull request, #4355, #4396, #5417, with #4856 unordered) covers every open pull request whose head conflicts here, the others being built on #4355 or #4396. One omission: C01. No file outside the roadmap folders the pull request owns is changed.

Overlap check: read OrbitMeasuresOnAdelicGroups, ReductiveGroupsPartII, GlobalFields and GeometryOfNumbersAndQuadraticArithmetic; top-form measures, the Tamagawa measure and number of `M ⋉ N` and `τ(G_m)`: owner AdelicAlgebraicGroups 2.6 and 3.4a (OrbitMeasuresOnAdelicGroups states its sections as corollaries); class-set integration and the mass: owner AdelicAlgebraicGroups 4.5a (GeometryOfNumbersAndQuadraticArithmetic §3.3.4 is the case `SO(q)`); analytic charts: owner ReductiveGroupsPartII RG2.0, cited.

Source independence: changed passages only: 22 passages compared with 5 sources (Oesterlé, Borel, Rapinchuk, Loeffler, Arthur), none shared; largest share Oesterlé, 17 of 32 locators in the added lines; no layer is added, removed or reordered, so the arrangement was not compared. Weil, Tate, Ono, Kneser and Gross could not be read.

Research link: 2.6, 3.4a and 4.1a are the Tamagawa measures and numbers of Weil (1961), Ono (1963) and Oesterlé (1984), with `τ(G_m) = 1` from Tate (1950); 4.2a is the Kneser–Platonov strong approximation theorem as in Rapinchuk (2014); 4.5a is the mass of Gross (1999). Rests on the README's citations and on Oesterlé and Rapinchuk as read.

## Not verifiable

- Tate, §§4.3–4.4 (3.4a): not among the texts held for this roadmap; the statement cited (the volume of the norm-one idele classes and the residue of the zeta integral) was recomputed for `ℚ` and `ℚ(i)` instead.
- Weil, Chapter II, §§2.2 and 2.4 (2.6): not among the texts held; the same statements are supported at nonarchimedean places and for normal subgroups by Oesterlé I 2.3–2.4 and III 3.1–3.3, which were read.
- Ono (4.1a) and Kneser (4.2a): not among the texts held; each is cited beside a locator that was read (Oesterlé IV 3.3; Rapinchuk Theorem 2.3).
- Gross, Proposition 1.4 (4.5a): recorded as cited by locator alone; Loeffler, Proposition 3.1.2, which quotes it, was read.
- Platonov–Rapinchuk, §7.4 (4.2a), and Platonov–Rapinchuk–Rapinchuk, Theorem 3.71 (2.6): not among the texts held; Rapinchuk, p. 11, points to the same §7.4 for the reduction.
- The counts the description gives for the whole pull request (49 roadmaps, 196 sections) were not recounted.

## Source issues

- none

## For the human reviewers

- none
