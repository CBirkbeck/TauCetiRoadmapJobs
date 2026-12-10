# Review of LefschetzPencilsAndVanishingCycles (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 332 changed lines since `88b1f7a`. I checked the six supplier sections the change adds (0.13 log blow-ups, 0.16 functoriality of the equivariant log resolution, 1.11 the semisimple trace under proper push-forward, 1.13 tame monodromy at a point, 3.10 fibrations of a surface over a finite field, 6.7 the affine Lefschetz bound over a trait) and every added list line. I computed every Check, read each source locator in its text, resolved every supplier citation and library name at the pins, and ran the dependency check and the elaboration. No finding. There are four small corrections, one of them about untouched text: 1.11 should cite Haines–Ngô 2002 rather than a recollection of it, two Checks of 6.7 need `n ≥ 2`, two old pin headings are stale, and the description's account of skipped ids is incomplete. There is also one format note, and one question for the author on the generality of 6.7. Nothing is left for the human reviewers to decide.

## C01 — 1.11 cites a recollection of the push-forward formula; the statement with its proof is Haines–Ngô 2002, §3.1, Proposition 10

Someone who opens the cited place to see how the theorem is proved finds a one-sentence recollection. Pappas–Zhu §9.d.1 (arXiv v4, p. 75, display (9.8)) states that the semisimple trace commutes with `f^*` and `f_!`, says only that this "is known", and refers to Haines–Ngô for details. §9.d.2, also in the locator, is about the centrality of `τ^{ss} RΨ_μ` in the parahoric Hecke algebra, not about push-forward. Haines–Ngô (arXiv math/0103047, §3.1, Proposition 10(2)) states the formula of 1.11 for every morphism of finite-type schemes over the finite residue field, with `Rf_!`. Its proof uses an admissible filtration, the abutment filtration of the spectral sequence and the Grothendieck–Lefschetz formula, which matches the *Needs:* of 1.11 (1.10 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3). The README already lists Haines–Ngô 2002 and cites its §3.1 in 1.10. A repair, at README line 1396, would be: "(Haines–Ngô 2002, §3.1, Proposition 10; recalled in Pappas–Zhu, §9.d.1, (9.8), p. 75.)"

## C02 — The first two Checks of 6.7 assert nonvanishing that fails for `n = 1`

6.7 lets `n` be any integer invertible on `S`. For `n = 1` the sheaf `ℤ/n` is zero, so `j_*F` and `R^1j_*F` (first Check, line 3572) and `R^1f_*F` (second Check, line 3575) all vanish and `δ_Y(F) = −∞`. The bound still holds, but the stated values do not. Adding "for `n ≥ 2`" to both Checks repairs them, as EtaleDualityAndPerverseSheavesPartII §5.5 does in its Check on the same trait example.

## C03 — Untouched text: README, `## Exact supplier contracts`, the two pin headings (lines 4637 and 4670)

The headings read `From Mathlib (pinned at 1b1ccf4…)` and `From Tau Ceti (pinned at 2fd255d…)`. The repository pins Mathlib at `9a422c5` and Tau Ceti at `f98bd9c`, and the lines this change adds under these headings correctly say so. A reader therefore sees two pins for each library. A separate pull request would update the two headings.

## C04 — The description's account of skipped identifiers does not cover this folder's gaps

The description says that "a number that already occurs in the same README inside a source locator, or as a retired section that other roadmaps still cite, was skipped". This README skips 0.11, 0.12, 0.14 and 0.15 (and 3.9). Those numbers occur only in citations of other roadmaps' sections: EtaleCohomologyFoundations §§0.7–0.11, SchemeAndStackFoundations §§0.12–0.14 and §0.15, and a supplier's §§3.8–3.9. No roadmap cites any of them as a retired section of this roadmap. As written, the sentence suggests this roadmap retired sections it never had. Adding "or in a citation of another roadmap's section" would make it accurate.

## N01 — The layers' Dependencies lists do not name what the new sections need

The supplier lists at the end name every new citation, but the layer Dependencies do not. Layer LPV.0 (line 854) omits StableReduction §§2.8 and 4.1 and SchemeAndStackFoundations §1.1. Layer LPV.1 (line 1476) omits InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and the four Tau Ceti Kummer declarations. Layer LPV.3 (line 2638) omits SchemeAndStackFoundations §4.13, and Layer LPV.6 (line 3586) omits EtaleCohomologyFoundations §F.0.1. Each would take a sentence at the end of its paragraph.

## Questions for the author

- In 6.7 (lines 3554 and 3565), does Illusie 2003, Théorème 2.4, really allow a trait that is neither henselian nor excellent, and an `X` that is not quasi-excellent? ILO XV, Remarque 1.1.3 (p. 219) recalls the theorem for schemes of finite type over "a trait", without further conditions. But the only place ILO uses it, §3.3.2 (p. 224), works over the trait of §3.1.3, the spectrum of a Cohen ring, which is complete and therefore excellent. I could not read Illusie 2003 legally: its DOI leads only to the publisher's paywall. If the source assumes an excellent or henselian trait, the two sentences should go. The consumer's reduction in EtaleDualityAndPerverseSheavesPartII §5.5 follows ILO XV §3.3.2 and so needs only that case.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.13 monoidal blow-up `B_J` | `P = ℕ²`, `J = (x, y)` | `P_1 = ⟨(1,0), (−1,1)⟩ ≅ ℕ²`, chart `k[x, y/x]`; two charts give `Bl_0 𝔸²` | agrees with Check 1 | none |
| 0.13 Check 4 (fine blow-up not fs) | `P = ⟨(2,0),(1,1),(0,2)⟩`, `J = ((2,0),(0,2))` | `P_1 = P + ℕ(−2,2)`; `(−1,1) = p + n(−2,2)` needs `2n ≥ 1` and `2n ≤ 1`: impossible; `2(−1,1) ∈ P_1`; `P_1^× = 0` | not saturated, not fs | none |
| 0.13 part 1, invertibility step | local generator `m = u·α(a_i)`, `α(a_i) = m·v` | `m = m·uv`, so `uv = 1` by integrality; `𝒥 = α(a_i)M_Y` | holds | none |
| 0.13 part 3, degenerate ideals | `I = ∅`, `I = M_X`, `X ≠ ∅` | ideal generated by `∅` is invertible only on empty `Y`, so `LogBl = ∅`; `M_X` already invertible, so the identity | holds; ILO calls `I = M_X` "empty" | none |
| 0.16 theorem and Check 1 (inertness) | `G = {±1}` on `𝔸²`, `λ : 1 → G`, identity | `H_0 = 1 → G_0 = ℤ/2` not iso; `f(1, 𝔸², ∅)` has centres over `∅`, so identity; `f(G, 𝔸², ∅) ≠ id` (not very tame) | inertness needed | none |
| 0.16 Check 2 (strict vs `Z_Y = φ⁻¹Z`) | `φ(x,y) = (x², xy, y²)` | `φ⁻¹(uw = 0) = {xy = 0}`; characteristic map `P ⊂ ℕ²`, index 2 in groups; `(x², xy, y²) = (x,y)²`, blow-up `Bl_0`; `φ` finite, not flat | holds | none |
| 0.16 corollary, inertness of restrictions | `y` a generization of `x`; points of `Spec O_{X,x}`, `Spec O^{sh}` | separatedness gives `G_y ⊆ G_x`; inertia in `G_x` is `G_x ∩ G_y = G_y` on both sides | holds | none |
| 1.11 Check 1 (seeded) | `ℙ¹ → s`, unipotent block with eigenvalues `a`, `qa` | left `(a+qa) + q(a+qa) = (q+1)(a+qa)`; right `#ℙ¹(𝔽_q)·(a+qa) = (q+1)(a+qa)` | equal | none |
| 1.11 Check 3 | `Spec k_2 → s`, `ℚ_ℓ` | stalk `ℚ_ℓ²`, Frobenius swaps: trace `0`; `X(k) = ∅`: sum `0` | equal | none |
| 1.11 against its source (seeded) | PZ §9.d.1 (9.8); HN §3.1 Prop. 10 | PZ: `f_!τ^{ss} = τ^{ss}f_!`, recalled without proof; HN: same formula with proof, any finite-type `f` | supported; primary source is HN | C01 |
| 1.13 main identity | `z(t̃) = uϖ^d`, `u^{1/n} ∈ O_L^{sh}` | `σ(z^{1/n})/z^{1/n} = t(σ)_n^d`; on a unipotent open subgroup `exp(d·t_ℓ(σ)N_∞)`, so `N = d·N_∞` | holds | none |
| 1.13 Checks 1 and 3 | `y² = x` on `𝔾_{m,R}`, `z = 1/x`; `x = ϖ^{−1}` | `ρ_∞ = χ` quadratic; `χ(t_2(σ))^d` trivial for all `σ` iff `d` even; `d = 1`: image `ρ_∞(μ̂′)` | holds | none |
| 3.10 first theorem | Poonen Thm 1.2 with `Z = {P}`, `T = k(P) ∖ {0}` | density `(1 − 1/#k(P))·ζ_U(3)^{−1} > 0`, so nonempty for `d ≫ 0`; `f(P) ≠ 0` gives `H_f ∩ X = H_f ∩ U` | holds | none |
| 3.10 second theorem, regularity step | generic point of `{z} × ℙ¹` | image of `f − τg` in `m/m²` is `df(z) − τ·dg(z) ≠ 0` (`df(z) ≠ 0`, `τ` transcendental); R1 + CM gives normal | holds | none |
| 3.10 Check 2 | `X = ℙ²`, `f = x_0`, `g = x_1` | base locus `[0:0:1]`; `Y = {x_0 = τx_1} = Bl_pt ℙ²`; generic fibre a line `≅ ℙ¹_{k(τ)}` | holds | none |
| 3.10 Check 3 | Poonen Thm 3.1, `n = 3`, `d = e` | a smooth surface in `ℙ³` meeting every `H_f`, `deg f ≤ e`, non-smoothly | matches p. 9 | none |
| 6.7 Check 1 | `j : η → S`, `ℤ/n` | `n ≥ 2`: `δ(j_*) = 1 = δ_Y`; `(R¹j_*)_s̄ = Hom(I, ℤ/n) ≠ 0`, `δ = 0 = 1 − 1`; `δ_S ≡ 0` would force `R¹j_* = 0`; `n = 1`: all zero | holds for `n ≥ 2` | C02 |
| 6.7 Check 2 | `𝔾_{m,S} → S`, `ℤ/n` | `δ_Y = 1 + 1 = 2`; `R¹f_* = ℤ/n(−1)` at `s` and `η`, `δ = 1 = 2 − 1`; `R²f_* = 0` | holds for `n ≥ 2` | C02 |
| 6.7 dimension functions and hypotheses | `f : Y → X` affine, finite type | `f^*δ_X = δ_Y` by additivity of transcendence degree; ILO XV §3.1.3 uses a Cohen-ring trait | non-excellent case unverified | question |
| `grothendieck_arithmeticMonodromy` (unchanged) | `K = 𝔽_p((t))`; residue field `ℂ` | `[𝔽_p(μ_{ℓ^n}) : 𝔽_p] = ord_{ℓ^n}(p) → ∞`, hypothesis holds; over `ℂ` the extension is trivial, excluded | consistent with 1.1 Checks | none |
| `monodromyFiltration_exists_unique` (unchanged) | `N e_1 = e_0` on `ℚ²`, `c = 0` | `M_{−1} = M_0 = ⟨e_0⟩`, `M_1 = V`; `N(M_2) = ⟨e_0⟩ = im N ∩ M_0`; `N(M_0) = 0 = M_{−2}` | holds | none |
| `evenClifford_center_etale_azumaya` (unchanged) | `Q = xy` over `𝔽_2` | `u = ef`, `u² = u`; centre `𝔽_2 × 𝔽_2`, étale of rank 2 | holds | none |
| `kazhdanMargulis` (unchanged) | `d = 2`, `δ ∈ {e_1, e_2}`, `c = 1` | transvections generate `SL_2(ℤ)`; closure `SL_2(ℤ_ℓ)`, open in `Sp_2(ℚ_ℓ) = SL_2(ℚ_ℓ)` | holds | none |
| `orthogonalMonodromy_open_or_finite` (unchanged) | `d = 1`, `B = 2xy`, `δ = 1` | `B(δ,δ) = 2`; reflection `x ↦ −x`; `H = {±1}` finite (Weyl group `A_1`) | finite branch | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | fine and saturated monoids, charts, extension through saturation |
| 0.13 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms, log fibre products, strict base change, fs saturation |
| 0.13 | SchemeAndStackFoundations §1.1 | yes | yes | descent of sheaves, to glue local factorizations |
| 0.13 | StableReduction §2.8 | yes | yes | effective descent of schemes with a relatively ample sheaf |
| 0.13 | StableReduction §4.1 | yes | yes | blow-up projective with `O(1)` the invertible ideal |
| 0.16 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms |
| 0.16 | SchemeAndStackFoundations §§0.12–0.13 | yes | yes | strict henselization; ind-étale algebras |
| 0.16 | SchemeAndStackFoundations §0.21 | yes | yes | regular maps preserve normality; localizations of quasi-excellent rings |
| 0.16 | StableReduction Layer 4 | yes | yes | blow-ups, flat base change |
| 1.11 | EtaleCohomologyFoundations §F.3 | yes | yes | proper constructibility and finiteness (rational coefficients through 0.8) |
| 1.11 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | rational trace formula for every power of Frobenius |
| 1.13 | EtaleCohomologyFoundations §F.3a | yes | yes | henselian traits, inertia, tame character |
| 1.13 | EtaleCohomologyFoundations §F.0.2 | yes | yes | étale fundamental groupoid, fibre transport |
| 1.13 | SchemeAndStackFoundations §§0.12–0.14 | yes | yes | henselization, strict local rings |
| 1.13 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | the classical Abhyankar lemma: tame covers of a strictly local `U` are quotients of Kummer covers |
| 3.10 | EtaleCohomologyFoundations §F.7 | yes | yes | weak Lefschetz for a smooth ample section, used in degree 0 |
| 3.10 | SchemeAndStackFoundations §§0.17–0.18 | yes | yes | Cohen–Macaulay schemes, Serre's conditions |
| 3.10 | SchemeAndStackFoundations §0.20 | yes | yes | Japanese/Nagata rings, finiteness of normalization |
| 3.10 | SchemeAndStackFoundations §4.13 | yes | yes | Serre's criterion; regular locus equals smooth locus over a perfect field |
| 3.10 | StableReduction §4.1 | yes | yes | blow-ups as projective morphisms |
| 3.10 | StableReduction §4.4 | yes | yes | normalized blow-ups resolve a normal proper model of a smooth curve over a DVR |
| 6.7 | EtaleCohomologyFoundations §F.0.1 | yes | yes | constructible étale sheaves |
| 6.7 | EtaleCohomologyFoundations §F.1 | yes | yes | direct images |

- Downstream use: AdicCoefficientsAndComparisonsPartII `gap:log-blowup-universal-property`, 3 clauses: universal fine log blow-up → 0.13(1); fs saturation → 0.13(2); empty ideal empty, no modification claim → 0.13(3).
- Downstream use: AdicCoefficientsAndComparisonsPartII `gap:very-tame-local-quotient`, 3 clauses: normalized tower over `Z ∪ T` → 0.16(1); functoriality for strict inert maps → 0.16(2), log-strict and regular; three instances → 0.16 corollary.
- Downstream use: GeometricSatakeAndFusionPartII `gap:semisimple-proper-pushforward`, 3 clauses: proper `f` over finite `k` → 1.11; rational complex on `X ×_s η` → 0.2, 0.8; sum over fibre points with geometric Frobenius → 1.11.
- Downstream use: PotentialAutomorphyDworkMotivesPartII `gap:tame-point-specialization`, 3 clauses: tame lisse sheaf with monodromy at `∞` → 1.13 (CR.5:log-algebra.4); inertia through `t^d` → 1.13; operator `d·log T` → 1.13 with 1.2.
- Downstream use: LogicAndDefinabilityInNumberTheoryPartII `gap:finite-field-divisor-adapted-fibration`, 3 clauses: `X′ → X` birational, smooth projective → 3.10; `B = ℙ¹_k`, generic fibre smooth and geometrically integral → 3.10; `C` dominates `B` → 3.10.
- Downstream use: EtaleDualityAndPerverseSheavesPartII §5.5, 1 clause: trait affine bound → 6.7 (generality: the question above).
- Source locators read in the text: 10, in 4 sources. ILO14 (arXiv 1207.3648v1): VIII §§3.3.7–3.3.11 (pp. 107–108, line 4761), VIII Thm 5.6.1 (line 5863) and §5.3.6 (line 5593), XV Rem. 1.1.3 (p. 219, line 10337), XV §3.3.2 (p. 224, line 10552) and §3.1.3. Poonen 2004 (arXiv v1): Thm 1.2 (p. 2) and Thm 3.1 (p. 9). Pappas–Zhu v4: §9.d.1 (p. 75). Haines–Ngô (arXiv): §3.1, Prop. 10.
- Poonen Thm 3.1 (3.10, Check 3) is a locator neither README gave before this change. I read it in the source and it is correct, so I raise no remark.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `SemigroupIdeal` (Mathlib/Algebra/Group/Ideal.lean:32), `SemigroupIdeal.FG` (:115), `Algebra.trdeg` (Mathlib/RingTheory/AlgebraicIndependent/Basic.lean:48), `AlgebraicGeometry.Scheme.Hom.normalization` (Mathlib/AlgebraicGeometry/Normalization.lean:123). Tau Ceti: `TauCeti.FiniteEtaleScheme.kummerCover` (TauCeti/AlgebraicGeometry/FiniteEtale/Kummer.lean:129), `kummerMonodromy` (FiniteEtale/Galois/Kummer.lean:242), `kummerMonodromy_surjective` (:270), `TauCeti.tameKummerCharacter_eq_inertiaTameCharacter_zpow` (TauCeti/NumberTheory/LocalField/Tame/Character.lean:426, `IsNonarchimedeanLocalField K`), and `baseRingToGlobalSections_bijective_of_geometricallyIntegral` (TauCeti/AlgebraicGeometry/Geometrically/GlobalSections.lean:111), which supplies the `H⁰(X, O_X) = k` step of 3.10.
- Cross-roadmap citations resolved: 23 (table above) on main at `5f57983`, plus 5 consumer sections named in the added downstream lines (AdicCoefficientsAndComparisonsPartII §§4.2, 4.4; GeometricSatakeAndFusionPartII §§8.1–8.2; LogicAndDefinabilityInNumberTheoryPartII §5.4; PotentialAutomorphyDworkMotivesPartII §7.10; EtaleDualityAndPerverseSheavesPartII §5.5).
- Numbering and record: the change is 332 insertions and 0 deletions; no layer or item of the README at `88b1f7a` is removed or retitled. The new ids end their layers, and every skipped id (0.11, 0.12, 0.14, 0.15, 1.12, 3.7–3.9) occurs as a token in the base README. No change outside the pull request's folders.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of the unchanged `Suggested.lean`: exit 0 with 5 `sorry` warnings and nothing else. `#check @` of all 6 declarations in a copy of the file: no errors, and the types match the README statements of 1.1, 1.3–1.4, 2.2, 5.8 and 5.10.
- Seeded sample: only 0.16 and 1.11 lie in changed text, and both were checked above. The other 13 targets (0.5, 0.8, 1.1, 1.3, 1.6, 1.9, 2.1, 2.2, 2.3, 3.6, 5.5, 5.9, 6.5) lie in untouched text the change does not affect. The previous review, of the pull request that added this roadmap, left no open finding.

Overlap check: read EtaleDualityAndPerverseSheaves, EtaleCohomologyFoundations and EtaleDualityAndPerverseSheavesPartII (the results-and-headings list is empty), plus the open ToroidalEmbeddings and the consumers. Two objects are shared. The trait affine Lefschetz theorem is owned here (§6.7); EtaleDualityAndPerverseSheavesPartII owns the quasi-excellent form (§5.6) and cites §6.7. Log blow-ups are owned here (§§0.10, 0.13); ToroidalEmbeddings (open) defers to this roadmap. No other roadmap, Mathlib or Tau Ceti states the semisimple push-forward, the point specialization of tame monodromy or the finite-field fibration.

Source independence: changed passages only; 9 passages compared with 4 sources (ILO14 VIII and XV, Poonen 2004, Pappas–Zhu, Haines–Ngô). Nothing is shared beyond forced terms and formulas; the longest shared run is 5 words ("a fine log scheme (X, M_X)"). Arrangement not compared, since no layer was added, removed or reordered.

Research link: the roadmap is the nearby-cycle and Lefschetz-pencil theory of SGA 7 and Deligne's Weil II (1980), with Gabber's duality and perversity theorems (Illusie 1994). The added 1.11 is Haines–Ngô's (2002) semisimple-trace dictionary, which Pappas–Zhu (2013) use for Kottwitz's conjecture. This rests on the README's summary and sources and on the texts I read.

## Not verifiable

- Illusie 2003, *Perversité et variation*, Théorème 2.4: the DOI resolves only to the Springer paywall (uncertified). The hypotheses of 6.7 on the trait were checked only against ILO XV's recollection.
- The claim in the new Pappas–Zhu reference line that §9 of arXiv v4 corresponds to §10 of the published article: the published version is behind a paywall. The line repeats the GeometricSatakeAndFusionPartII reference.

## Source issues

- **Misprint** in ILO14 at VIII §3.3.8, p. 107: the source says "log blow us"; it should be "log blow ups"; affects nothing.
- **Misprint** in ILO14 at VIII §3.3.10, p. 108: the source writes the morphism `f : (Y, M_Y → (X, M_X)` without its closing parenthesis; it should be `f : (Y, M_Y) → (X, M_X)`; affects nothing.

## For the human reviewers

- none
