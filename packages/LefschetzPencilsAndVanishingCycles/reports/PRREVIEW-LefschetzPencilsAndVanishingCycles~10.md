# Review of LefschetzPencilsAndVanishingCycles (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 332 changed lines since `88b1f7a`. I checked the six added sections (0.13, 0.16, 1.11, 1.13, 3.10, 6.7) and every added list line: each Check and proof step was recomputed, each source locator read in its text (except Illusie 2003, which is paywalled), each supplier citation and library name resolved on main and at the pins, and the dependency check and the elaboration run. No finding. The folder is unchanged since the previous review, which had no finding either, so its four small corrections and one format note stand and are repeated below: 1.11 cites a recollection instead of Haines–Ngô's Proposition 10, two Checks of 6.7 need `n ≥ 2`, two old pin headings are stale (untouched text), and the description's account of skipped identifiers does not cover this folder. One question for the author on the generality of 6.7 remains; nothing is left for the human reviewers to decide.

## C01 — 1.11 cites a recollection of the push-forward formula; the statement with its proof is Haines–Ngô 2002, §3.1, Proposition 10

A reader who opens the cited place to see why the theorem holds finds one sentence. Pappas–Zhu §9.d.1 (arXiv v4, p. 75, display (9.8)) says that the semisimple trace is compatible with `f^*` and `f_!`, introduces it with "it is known", and refers to Haines–Ngô for details; §9.d.2, also in the locator, is about the centrality of `τ^{ss} RΨ_μ` in a parahoric Hecke algebra and says nothing on push-forward. Haines–Ngô (arXiv math/0103047v1, §3.1, Proposition 10(2)) states exactly the formula of 1.11, for every morphism of finite-type schemes over the finite residue field and `Rf_!`, and proves it from an admissible filtration, the abutment filtration of its spectral sequence and the Grothendieck–Lefschetz formula, which is what the *Needs:* line of 1.11 lists (1.10 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3). The README already has Haines–Ngô 2002 in its references and cites its §3.1 in 1.10. At README line 1396 the locator would read: "(Haines–Ngô 2002, §3.1, Proposition 10; recalled in Pappas–Zhu, §9.d.1, (9.8), p. 75.)"

## C02 — The first two Checks of 6.7 assert nonvanishing that fails for `n = 1`

The theorem of 6.7 allows any `n` invertible on `S`. For `n = 1` the sheaf `ℤ/n` is zero, so `j_*F` and `R^1j_*F` (first Check, lines 3572–3573) and `R^1f_*F` (second Check, line 3575) vanish and `δ_Y(F) = −∞`; the bound holds, the stated values do not. Adding "for `n ≥ 2`" to both Checks repairs them.

## C03 — Untouched text: README, `## Exact supplier contracts`, the two pin headings (lines 4637 and 4670)

The headings read `From Mathlib (pinned at 1b1ccf4…)` and `From Tau Ceti (pinned at 2fd255d…)`, while the repository pins Mathlib at `9a422c5` and Tau Ceti at `f98bd9c`, as the lines this change adds under those headings say (lines 4668 and 4713). A reader sees two pins for each library. A separate pull request would update the two headings.

## C04 — The description's reasons for skipped identifiers do not cover this folder's gaps

The description gives three reasons for a skipped number: it occurs "inside a source locator, as a retired section that other roadmaps still cite, or as a section of another roadmap whose numbering the README continues". In this README 1.12, 3.7 and 3.8 are skipped for the first reason, but 0.11, 0.12, 0.14, 0.15 and 3.9 occur only in citations of other roadmaps' sections (EtaleCohomologyFoundations "0.7–0.11", SchemeAndStackFoundations §§0.12–0.14 and §0.15, NeronModelsAndSemistableAbelianVarieties §§3.8–3.9), and this roadmap continues none of those numberings. Adding "or in a citation of another roadmap's section" to the sentence would make it accurate.

## N01 — The layers' Dependencies lists do not name what the new sections need

The supplier contracts at the end name every new citation; the layer lists do not. Layer LPV.0 (line 854) lacks StableReduction §§2.8 and 4.1 and SchemeAndStackFoundations §1.1; Layer LPV.1 (line 1476) lacks InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and the four Tau Ceti Kummer declarations; Layer LPV.3 (line 2638) lacks SchemeAndStackFoundations §4.13; Layer LPV.6 (line 3586) lacks EtaleCohomologyFoundations §F.0.1. Each would take a sentence at the end of its paragraph.

## Questions for the author

- In 6.7 (lines 3554 and 3565), does Illusie 2003, Théorème 2.4, allow a trait that is neither henselian nor excellent, and make no quasi-excellence assumption? ILO XV Remarque 1.1.3 (p. 219) recalls the theorem for `X` of finite type over "un trait" with no further condition, but its one use, ILO XV §3.3.2 (p. 224), is over the Cohen-ring trait of §3.1.3, which is complete. I could not read Illusie 2003 (paywalled). Passing to the henselization is harmless (stalks of `R^q f_*F` do not change), but a non-excellent henselian trait is not reached from the complete case by a regular base change, so the two sentences rest on the source alone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.13 construction, Check 1 | `P = ℕ²`, `J = (x, y)` | `P_1 = ⟨x, y, y/x⟩ = ⟨x, y/x⟩ ≅ ℕ²`; charts `k[x, y/x]`, `k[y, x/y]`: `Bl_0 𝔸²` | agrees | none |
| 0.13 Check 4 | `P = {(a,b) ≥ 0, a+b even}`, `J = ((2,0),(0,2))` | `(−1,1) = p + n(−2,2)` needs `2n−1 ≥ 0` and `1−2n ≥ 0`: no `n`; `2·(−1,1) = (−2,2) ∈ P_1` | `P_1` not saturated | none |
| 0.13 proof, invertibility step | `m = α(a_i)u`, `α(a_i) = mv` | `m = m·uv`, integrality gives `uv = 1`, ideal `= α(a_i)M_Y` | holds | none |
| 0.13 `B_J` versus scheme blow-up | ideal `(a_1,…,a_r)ℤ[P]` | chart `ℤ[P][a_j/a_i] ⊂ ℤ[P^gp]` equals `ℤ[P_i]`, `a_i`-torsion-free | projective, `O(1)` the invertible ideal (StableReduction §4.1) | none |
| 0.13 part 3 | `I = ∅`, `I = M_X`, `X ≠ ∅` | `∅` has no single generator on nonempty `Y`: `LogBl = ∅`; `M_X = 1·M_X`: identity | holds | none |
| 0.16 theorem against source | ILO VIII Thm 5.6.1, Cor. 5.4.4 | source: functorial for `λ`-equivariant inert morphisms with `T = Z ×_X Y`, pullback `f ×_X Y` then contraction; README adds "regular" | narrower than source, supported | none |
| 0.16 corollary, `G_y ⊆ G_x` | `g ∈ G_y`, `Y′ = closure of y` | `i`, `g∘i` agree on an affine open of `Y′` (maps into a domain equal in `k(y)`), equalizer closed, `Y′` reduced: equal | holds; inertia of points of `Spec O_{X,x}`, `Spec O^{sh}` is `G_x ∩ G_y = G_y` | none |
| 0.16 Check 1 | scalar `{±1}` on `𝔸²`, `λ : 1 → G` | `H_0 = 1 → G_0 = ℤ/2` not iso; `f(1,𝔸²,∅)`: centres over `∅`, identity; `f(G,𝔸²,∅) = id` would give `Z′ = {0}`, not a divisor | inertness needed | none |
| 0.16 Check 2 | `φ(x,y) = (x², xy, y²)` | `φ⁻¹(uw=0) = {x²y²=0}`; characteristic map `⟨(2,0),(1,1),(0,2)⟩ ⊂ ℕ²` index 2; `(x²,xy,y²) = (x,y)²`: `Bl_0` | holds | none |
| 1.11 Check 1 | `ℙ¹ → s`, eigenvalues `a`, `qa` | left `(a+qa) + q(a+qa)`; right `(q+1)(a+qa)` | equal | none |
| 1.11 Check 3 | `Spec k_2 → s` | stalk `ℚ_ℓ²`, Frobenius a transposition, trace `0`; `X(k) = ∅`, sum `0` | equal | none |
| 1.11 against sources | PZ §9.d.1 (9.8); HN §3.1 Prop. 10(2) | PZ: `f_!τ^{ss} = τ^{ss}f_!` recalled; HN: same sum over `f(x) = y`, proved, any finite-type `f` | supported; primary source HN | C01 |
| 1.13 (seeded) Kummer cover | `A` strictly henselian regular of dim 2, `z ∉ m²` | `w^n − z` Eisenstein at `(z)`; `A[w]/(w^n−z)` local, quotient by `w` is `A/z` regular of dim 1: regular domain; `μ_n ⊂ A` | connected, group `μ_n` | none |
| 1.13 (seeded) main identity | `z(t̃) = uϖ^d`, `u^{1/n} ∈ O_L^{sh}` | `σ(z^{1/n})/z^{1/n} = t(σ)_n^d`; on an open subgroup `exp(d·t_ℓ(σ)N_∞)` | `N = d·N_∞` | none |
| 1.13 tame hypothesis, mixed characteristic | `z^{1/p}` over `A[1/z]`, residue char `p` | derivative `p·w^{p−1}` not a unit at the generic point of the special fibre: not étale; only `n` prime to `p` occur | agrees with CrystallineCohomology §CR.5:log-algebra.4 | none |
| 1.13 Checks 1, 3 | `y² = x`, `z = 1/x`, `v(x) = −d`; `d = 1` | `v(z) = d`; `χ(t_2(σ))^d` trivial for all `σ` iff `d` even; `d = 1`: image `ρ_∞(μ̂′)` | holds | none |
| 1.13 Tau Ceti hypotheses | `kummerMonodromy` with `p` the characteristic exponent | needs every `m` prime to `p` a unit of `A[1/z]` and `μ_m(Ω)` from `A[1/z]`: both hold; `p = 1` in characteristic 0 | usable as cited | none |
| 3.10 (seeded) first theorem | Poonen Thm 1.2, `Z = {P}`, `T = k(P)^×`, `m = 2` | density `(1 − 1/#k(P))·ζ_U(3)^{−1} > 0`; `f(P) ≠ 0` gives `H_f ∩ X = H_f ∩ U`; nonempty since `dim X = 2` | holds for `d ≫ 0` | none |
| 3.10 (seeded) `g` not vanishing on `H` | `g|_X = h·f|_X` | `h ∈ H⁰(X, O_X) = k`, then `(g/f)|_C = h` algebraic, contradiction | `Z = H ∩ {g=0}` finite | none |
| 3.10 (seeded) regularity of `Y` | generic point of `{z} × ℙ¹` | class of `f − τg` in `m/m²` is `df(z) − τ·dg(z)`; `df(z) ≠ 0`, `τ ∉ k(z)`: nonzero | R1 and Cohen–Macaulay: normal | none |
| 3.10 Checks 2, 3 | `ℙ²`, `f = x_0`, `g = x_1`; Poonen Thm 3.1 with `n = 3` | base locus `[0:0:1]`, `Y = Bl_pt ℙ²`, generic fibre `ℙ¹_{k(τ)}`; source p. 9: every `f ∈ S_1 ∪ … ∪ S_e` fails | holds | none |
| 6.7 Check 1 | `j : η → S`, `ℤ/n` | `n ≥ 2`: `δ(j_*F) = 1`, `(R¹j_*F)_s̄ = Hom(I, ℤ/n) ≠ 0`, `δ = 0 = 1 − 1`; `n = 1`: all zero | holds for `n ≥ 2` | C02 |
| 6.7 Check 2 | `𝔾_{m,S} → S` | `δ_Y = 1 + 1 = 2`; `R¹f_* = ℤ/n(−1)` at `η`: `δ = 1 = 2 − 1`; `R² = 0`: `−∞ ≤ 0` | holds for `n ≥ 2` | C02 |
| 6.7 dimension function | `f : Y → X` of finite type | `δ_Y(y) = δ_S + trdeg(k(y)/k(y_S)) = δ_X(f(y)) + trdeg(k(y)/k(f(y)))` by additivity | `δ_Y = f^*δ_X` | none |
| 6.7 hypotheses on the trait | ILO XV Rem. 1.1.3, §3.3.2 | recollection: "de type fini sur un trait"; use: Cohen-ring trait | non-excellent case unverified | question |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | prelog rings, log structures, charts |
| 0.13 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | morphisms of log schemes, strictness, fibre products |
| 0.13 | SchemeAndStackFoundations §1.1 | yes | yes | descent of sheaves |
| 0.13 | StableReduction §2.8 | yes | yes | effective étale descent with a relatively ample sheaf |
| 0.13 | StableReduction §4.1 | yes | yes | blow-up projective, `O(1)` the invertible ideal |
| 0.16 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms |
| 0.16 | SchemeAndStackFoundations §§0.12–0.13 | yes | yes | henselization, ind-étale algebras |
| 0.16 | SchemeAndStackFoundations §0.21 | yes | yes | regular maps preserve normality; localization of quasi-excellent rings |
| 0.16 | StableReduction Layer 4 | yes | yes | blow-ups |
| 1.11 | EtaleCohomologyFoundations §F.3 | yes | yes | proper constructibility and finiteness |
| 1.11 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | rational trace formula for all powers of Frobenius |
| 1.13 | EtaleCohomologyFoundations §F.3a | yes | yes | henselian traits, inertia, tame character |
| 1.13 | EtaleCohomologyFoundations §F.0.2 | yes | yes | étale fundamental groupoid |
| 1.13 | SchemeAndStackFoundations §§0.12–0.14 | yes | yes | henselization, henselian pairs |
| 1.13 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | *The classical Abhyankar lemma*: strictly local case, tame group `∏_{ℓ≠p} ℤ_ℓ(1)^r` |
| 3.10 | EtaleCohomologyFoundations §F.7 | yes | yes | weak Lefschetz for a smooth ample section |
| 3.10 | SchemeAndStackFoundations §§0.17–0.18 | yes | yes | Serre's conditions, Cohen–Macaulay schemes |
| 3.10 | SchemeAndStackFoundations §0.20 | yes | yes | Japanese and Nagata rings |
| 3.10 | SchemeAndStackFoundations §4.13 | yes | yes | Serre's criterion; regular locus equals smooth locus over a perfect field |
| 3.10 | StableReduction §4.1 | yes | yes | blow-ups as projective morphisms |
| 3.10 | StableReduction §4.4 | yes | yes | normal proper model of a smooth curve over a discrete valuation ring made regular by normalized blow-ups in closed points |
| 6.7 | EtaleCohomologyFoundations §F.0.1 | yes | yes | constructible étale sheaves |
| 6.7 | EtaleCohomologyFoundations §F.1 | yes | yes | derived direct images |

- Previous review (same folder text): no finding to repair; its C01–C04 and N01 are not repaired and are repeated above; its question on 6.7 is repeated.
- Source locators read in the text: 11, in 4 sources. ILO (arXiv 1207.3648v1): VIII §§3.3.7–3.3.11 (pp. 107–108, text lines 4761–4800), VIII §5.3.6 (line 5593), Cor. 5.4.4 (line 5732), Thm 5.6.1 (line 5863), XV Rem. 1.1.3 (p. 219, line 10337), XV §3.3.2 (p. 224, line 10552). Poonen (arXiv math/0204002v1): Thm 1.2 (p. 2, line 90), Thm 3.1 (p. 9, line 474). Pappas–Zhu v4: §9.d.1–9.d.2 (pp. 74–75, lines 3063–3100). Haines–Ngô (arXiv math/0103047v1): §3.1 Prop. 10 (line 513).
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `SemigroupIdeal`, `SemigroupIdeal.FG` (Mathlib/Algebra/Group/Ideal.lean), `Algebra.trdeg` (Mathlib/RingTheory/AlgebraicIndependent/Basic.lean), `AlgebraicGeometry.Scheme.Hom.normalization` (Mathlib/AlgebraicGeometry/Normalization.lean), `TauCeti.FiniteEtaleScheme.kummerCover` (TauCeti/AlgebraicGeometry/FiniteEtale/Kummer.lean), `kummerMonodromy`, `kummerMonodromy_surjective` (TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Kummer.lean), `TauCeti.tameKummerCharacter_eq_inertiaTameCharacter_zpow` (TauCeti/NumberTheory/LocalField/Tame/Character.lean). The added list lines describe them as they are.
- Cross-roadmap citations resolved on main: 23 (table), plus the five consumer sections of the added downstream lines (AdicCoefficientsAndComparisonsPartII §§4.2, 4.4; GeometricSatakeAndFusionPartII §§8.1–8.2; LogicAndDefinabilityInNumberTheoryPartII §5.4; PotentialAutomorphyDworkMotivesPartII §7.10; EtaleDualityAndPerverseSheavesPartII, which cites "Section 6.7 of the supplier"); each uses what its line says.
- Record and numbering: 332 insertions, 0 deletions; no layer or item of the README at `88b1f7a` removed or retitled; each new section ends its layer; every skipped id occurs as a token in the base README (0.11, 0.12, 0.14, 0.15, 1.12, 3.7–3.9). No hidden text, link or HTML in the added lines. No change outside the pull request's roadmap folders.
- Duplication: 0.10 names log blow-ups and the equivariant resolution without the universal property or the functoriality, which 0.13 and 0.16 add; no other roadmap on main, Mathlib or Tau Ceti states the six added statements (EtaleDualityAndPerverseSheaves §2.7 is the field case of affine vanishing; LefschetzPencilsAndVanishingCyclesPartII cites Poonen's Corollary 3.4 only in a scope note).
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of the unchanged `Suggested.lean`: five `sorry` warnings and nothing else; the six elaborated signatures are those of main.
- Seeded sample: 1.13 and 3.10 lie in changed text and are checked above. The other thirteen targets (0.7, 0.8, 1.4, 2.4, 2.6, 3.1, 3.2, 4.1, 4.3, 4.4, 5.7, 5.8, 6.6) lie in untouched text the change does not affect.

Overlap check: read EtaleDualityAndPerverseSheaves, EtaleCohomologyFoundations, EtaleDualityAndPerverseSheavesPartII (the results-and-headings list is empty); one object shared: the affine Lefschetz theorem, with the trait case owned here (§6.7) and the quasi-excellent case owned by EtaleDualityAndPerverseSheavesPartII §§5.5–5.6, which cites §6.7. The other open pull requests listed against this pull request conflict only in other folders.

Source independence: changed passages only; 10 passages compared with 4 sources (ILO VIII and XV, Poonen 2004, Pappas–Zhu, Haines–Ngô), none shared beyond forced terms and formulas (longest common run 5 words); arrangement not compared, since no layer is added, removed or reordered. Illusie 2003 could not be read.

Research link: nearby cycles, Picard–Lefschetz and Lefschetz pencils of SGA 7 feeding Deligne's Weil II (1980); the added sections serve Gabber's affine Lefschetz and modification theorems (Illusie–Laszlo–Orgogozo 2014), Haines–Ngô's (2002) semisimple-trace dictionary used by Pappas–Zhu (2013), and Poonen's (2004) finite-field Bertini. Rests on the README's summary and the texts read.

## Not verifiable

- Illusie 2003, *Perversité et variation*, Théorème 2.4 (6.7): paywalled; not in the sources cache, where only texts citing it were found. Checked against ILO XV's recollection only.
- The sentence of the new Pappas–Zhu reference that §9 of arXiv v4 is §10 of the published article: the published version is paywalled.

## Source issues

- **Misprint** in ILO (arXiv 1207.3648v1) at VIII §3.3.8, p. 107: the source says "log blow us"; it should be "log blow ups"; affects nothing.
- **Misprint** in ILO (arXiv 1207.3648v1) at VIII §3.3.10, p. 108: the source writes the morphism `f : (Y, M_Y → (X, M_X)` with a parenthesis missing; it should be `f : (Y, M_Y) → (X, M_X)`; affects nothing.

## For the human reviewers

- none
