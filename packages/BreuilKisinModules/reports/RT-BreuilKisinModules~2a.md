<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25490#issuecomment-7446823094 -->
Red team round 2 pass a (claude) of 2a20d91

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources (Du–Liu, Gao 2023, Liu 2008, Kisin 2006), none shared beyond what the mathematics forces (the closest is the two-line computation of `φ(w)` in 4.4 (d) beside the proof of Du–Liu, Lemma 3.3.1 (4), a forced formula with no run of more than five shared words); largest share DuLiu2026, 30 of 109 source citations in the text; contents compared with DuLiu2026: independent (its §§2.2–2.4 are 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is Layer 5, placed after its §4.2 (4.5) and §5 (4.6–4.7, Layer 7); Layers 1, 2, 3 and 6 have no counterpart there).

**Research link:** Layers 1, 5 and 6 are Kisin (2006) and Liu (2010, 2018) on lattices in semistable representations; Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (J. Eur. Math. Soc. 2026), extending Bhatt–Scholze (2021); Layer 2 extends Bhatt–Morrow–Scholze (2018). Rests on the README's sources, read at the locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted on this pass; one small correction, not blocking. The whole of
`packages/BreuilKisinModules/README.md` (1335 lines) and of
`packages/BreuilKisinModules/Suggested.lean` (42 lines) was read. Every correction of round 1 is
repaired at this head and no repair introduced an error. The acceptance is conditional on the two
declared supplier gaps (`gap:bk-twist-frobenius-pole`, `gap:breuil-ast-general-K`), which were
checked for form only and are not raised.

## Round 1: each earlier remark against this head

Round 1 had no finding (P1 or P2); both passes accepted with small corrections and format notes.
Each is checked below against the text at `2a20d91`.

| Round-1 remark | Repaired passage at this head | Status | Witness recomputed |
|---|---|---|---|
| pass a, C01 (1.3, route of (c)) | "is the dual of the first step of the proof of that lemma (which gives `A_inf ⊗ T ⊆ M` when the inverse Frobenius preserves `M`), applied to `M₁(T)^∨` and transported by `φ^{−1}`" (lines 232–234) | repaired | `T = ℤ_p(−1)`: `M₁^∨ = μ^{−1}(A_inf ⊗ T^∨)`, `φ^{−1}(μ^{−1}) = ξ·μ^{−1}`, so the step applies and dualises to `M₁ = μ(A_inf ⊗ T) ⊆ A_inf ⊗ T` |
| pass a, C02 (1.3, first Check) | "the left inclusion of (c) is an equality and the right one is strict, because `φ^{−1}(μ)` is not a unit of `A_inf` (`θ(φ^{−1}(μ)) = ζ_p − 1`); for `T = ℤ_p` and `h = 0` both are equalities" (lines 242–244) | repaired | `M₀(ℤ_p(−1)) = φ^{−1}(μ)(A_inf ⊗ T)`: left `=`, right `⊊` |
| pass a, C03 (1.2 (a)) | "for crystalline `V` and `T` stable under `G_K`" (line 182); *Conventions* now defines "crystalline lattice" (lines 113–115) | repaired | the supplier's functor (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16) is defined on lattices in crystalline `G_K`-representations |
| pass a, C04 (3.1, fourth Check) | "So Liu 2008, Theorem 2.2.1, and Liu 2018, §2.3, which state an equivalence with the category as defined, are to be read with this essential image." (lines 460–461) | repaired | constant filtration on `S_{K₀}`: all axioms hold, `f_π(Fil^i) = K` for every `i` |
| pass a N01, pass b N02 (letter `c`) | `c_E` in *Conventions* (line 103), the table (line 121), the route of 1.2 (line 192), the Checks of 3.2 (lines 492–497); `n₀` in 5.2 (line 831) | repaired | no paragraph now uses two meanings; `c = φ(E)/p` (4.1–4.2), `c(g)` and the descent datum `c` (4.5) are each local |
| pass a, N02 (gap line) | "Needed first by 1.2." (line 1241) | repaired | — |
| pass b, C01 (Layer 6, *Examples*) | "`S ⊗_{φ,𝔖} 𝔐 ⊂ 𝒟_𝔐` with `Fil¹` its intersection with `Fil¹𝒟_𝔐` (3.2)" (line 1027) | repaired | `Fil¹S_{K₀} ∩ S = Fil¹S` since `S/Fil¹S = 𝒪_K` is `p`-torsion free |
| pass b, C02 (Mathlib contract, `B_dR`) | "both come from PadicPeriodRings §4.1 (§1.5 for finite `K/ℚ_p`)" (lines 1217–1218) | repaired | — |
| pass b, C03 (1.4, Check) | "`ℤ_p(−1)` has weight `−1` here and weight `+1` for Gao; its module `𝔖{−1}` is effective with zero order exactly `1` … dually `𝔖{1}`, the module of `ℤ_p(1)`, is not effective" (lines 268–270) | repaired | Gao2023 lines 431–435: `HT(χ_p) = −1`, the module of `χ_p^{−1}` has height `1` |
| pass b, N01 (3.1, third Check) | "is a derivation over `N`, as Breuil's definition requires, and not `S_{K₀}`-linear" (lines 454–455) | repaired | `N_𝒟(u ⊗ e₁) = −u ⊗ e₁ + u ⊗ e₀` |
| pass b, N03 (6.3, Gao's Proposition 7.1.11) | "its statement only: the independence is Liu 2018, Proposition 4.2.1" (lines 1012–1013) | repaired | Gao2023 lines 1450–1452: Gao's proof takes the independence from his Theorem 7.3.4 |
| pass a, question (weak admissibility in 3.1) | "For every effective `D` there is a `G_K`-equivariant isomorphism" (line 427) | settled, no new error | the route uses no admissibility; the only consumer, 3.3 (b), takes `D = D_st(V)`, which the Layer 3 introduction still (correctly) calls weakly admissible |
| pass b, question (direction in 4.5 (b)) | the parenthetical now names Du–Liu's diagram (14), §4.3, Remark 2.4.2 and Theorem 4.2.11 (2) (lines 694–697) | settled, no new error | DuLiu2026 lines 1586–1592: `i₁ ↦ ι_γ`, `i₂ ↦ ι`; lines 1502–1509: `f_γ` goes from the `γ`-twisted tensor to the untwisted one and is the linearised action. With the order of 4.3 the base change goes from `ι₀` to `γ∘ι₀`, the inverse |

## C01 — The identity used for Griffiths transversality in 3.2 carries a constant `c₀` that the README never defines, and the supplier it cites defines `c₀` differently

In the proof route of 3.2 (a) (line 481) the text writes
`E·(1 ⊗ φ)(N x) = (c₀p/φ(λ))·N_∇((1 ⊗ φ)(x))`. The symbol `c₀` appears nowhere else in the README. A
reader who looks for it in the section the same paragraph cites finds, in
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6, "`N_∇φ = (p/c₀)E(u)φN_∇` with `c₀ = E(0)`";
with that value the identity is wrong by a factor `p`. The identity is Liu's (3.2.2), where
`c₀ = E(0)/p` (Liu2008 lines 389 and 463). Recomputed on `x = s ⊗ m`: with `N_∇ = λN` on `𝒪`,
`N_∇φ = (pE/E(0))φN_∇` and `λ/φ(λ) = E/E(0)`,

`(E(0)/φ(λ))·N_∇(sφ(m)) = E·N(s)φ(m) + (pE/φ(λ))·sφ(N_∇m) = E·(1 ⊗ φ)(N x)`,

so the constant is `E(0)/φ(λ)`, which is `c₀p/φ(λ)` only for Liu's `c₀`. Nothing stated depends on
it (`p` is invertible in `S_{K₀}`, and Griffiths transversality follows either way), but an
implementer who takes `c₀` from the supplier proves a false identity. Would write
`E·(1 ⊗ φ)(N x) = (E(0)/φ(λ))·N_∇((1 ⊗ φ)(x))`, which needs no new symbol.

## The pass: declarations and targets

`Suggested.lean` declares nothing: one module docstring and an empty
`namespace TauCetiRoadmap.BreuilKisinModules`. There is no declaration to elaborate, so no file of
`#check @name` lines was run and nothing changed.

| Suggested.lean item | Context | Checked at the pins | Result |
|---|---|---|---|
| docstring, 1.2 | none | Tau Ceti `2fd255d`: no file on Kisin modules, prisms, δ-rings, `A_cris`, semistable or crystalline representations (the only hits for these words are stable curves); Mathlib `1b1ccf4`: `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus`, `BDeRham` exist in the files the README names, as rings only | not statable, as said |
| docstring, 2.1, 2.2 | none | no Galois action on `WittVector (PreTilt …)` or on `BDeRham`; no `B_cris` | not statable, as said |
| docstring, 5.4–5.5, 6.2, 7.3 | none | no prism, prismatic envelope, log prism | not statable, as said |
| padding | — | no declaration | none |

Headline theorems listed from the README: 1.2; 2.1 and 2.2; 5.4 with 5.5; 6.2; 7.3. Each is named
in the docstring with what it lacks; none is statable at the pins; none is replaced by a stand-in.

Values computed in this round (fresh instances, chosen where round 1 recorded fewer):

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| *Conventions*, cocycle and twist | `gh` on `π♭`; `𝔖{1}` under `ι₀` | `gh(π♭) = ε^{c(g)+χ(g)c(h)}π♭`; `φ(x) = ι₀(E)c_E^{−1}x` forces `x ∈ φ^{−1}(μ)A_inf^×`, so `A_inf ⊗_{ι₀} 𝔖{1} = φ^{−1}(μ)^{−1}(A_inf ⊗ T)`, `M₁ = ι₀(E)^{−1}M₀ = μ^{−1}(A_inf ⊗ T)` | agrees with the table | none |
| *Conventions*, monodromy | `u = [π♭](1+X)^{−1}`; `log[π♭] ↦ log(1+X)` | `N(u) = −u`; `N(log(1+X)) = 1`; PadicHodgeTheory §0.6 has `N(u_π) = −1/e`, and `−e·(−1/e) = 1` | true | none |
| 1.1, finite `E`-height | `ℤ_p(1)` in the three senses; `u𝔖` | `V_𝔖(𝔖{−1}) = T(𝔖{−1})^∨ = ℤ_p(1)`; Gao's Definition 1.1.15 asks an effective module (Gao2023 lines 216–219), so `ℤ_p(1)` fails it; `u𝔖/u^p𝔖 ≅ 𝔖/u^{p−1}`, `E^n ∉ u𝔖` | true | none |
| 1.2, orders and optimality | `ℚ_p(1)` (`w_min = 1`), `ℚ_p(−1)`, weight `b` present | `𝔐 = 𝔑 ⊗ 𝔖{b}`: `E^a𝔐 ⊆ φ(𝔐) ⟺ E^{a+b}𝔑 ⊆ φ(𝔑)`; weight `−a` ↔ jump `a+b` of `D*_st(V(−b)^∨)`; weight `b` ↔ jump `0`, `h₀ > 0`, so `φ(𝔑) ⊄ E𝔑` and pole order `b − 1` fails; least `a` for `ℚ_p(1)` is `0 = max(0, −1)` | true | none |
| 1.3, `𝔐₁ = (φ ⊗ 1)(𝔐₀)` | `ι₁`-linearity and `φ`-equivariance of `a ⊗ m ↦ a·φ(c₀(1 ⊗ m))` | `φ(ι₀(s))φ(c₀(1⊗m))`; `(φ⊗1)c₀(1 ⊗ φ_𝔐 m)` on both sides | true | none |
| 2.1 (a), (b) and Checks | `ι₁` reduced to `ι₀` by `φ^{−1}`; `p = 2` in the Checks on (ii), (iii) | `𝒪_ℰ·N = 𝒪_ℰ·𝔐₀` from full faithfulness of Fontaine's functor applied to the identity of `T`; `p = 2`: `(1+v²)/(1+v) = (1+u)(1−v)/(1−u) ∉ Frac 𝔖`; `1, v` independent over `𝔖`, rank `2d`; `φ^f(x) = a^f x ≠ x` | true; each hypothesis needed | none |
| 2.2 (a)–(c) | `T = ℤ_p` | `{a/μ^m : φ^n(a) ∈ ξ^m A_inf ∀ n ≥ 0}`, i.e. `a ∈ ⋂_n φ^{−n}(ξ)^m A_inf = μ^m A_inf`: the set is `A_inf` | true | none |
| 3.1, essential image | a `𝒟` satisfying the two conditions | `D = 𝒟/I₊𝒟` with `Fil^i D_K = f_π(Fil^i𝒟)` is effective and separated; the recursion gives `Fil^i𝒟 = Fil^i𝒟(D)` by induction; lift `exp(ℓN_D)v` has `N = −N_D exp + exp N_D = 0` | true | none |
| 3.1, second Check | `Fil³` for a jump at `1` | `s = Ea`, `N(Ea) ≡ −πE′(π)a` modulo `Fil¹`, so `a ∈ Fil¹`, `Fil³ = Fil²S·e` | true | none |
| 3.2 (a), transversality identity | `x = s ⊗ m` | displayed under C01: constant `E(0)/φ(λ)` | true with Liu's `c₀` only | C01 |
| 3.2 (b), radii | `r` with `𝒪_{[0,r)} ⊂ S_{K₀}` | need `r^e > p^{−1/(p−1)}`; Kisin's `ξ` needs `r < |π|^{1/p} = p^{−1/(pe)}`; the interval is nonempty since `1/(p−1) > 1/p` | true | none |
| 3.2 (c) | `v ↦ y = E^{−h}Av` | `Av ∈ E^h𝔖^d ⟺ v ∈ B𝔖^d`; `(1 ⊗ φ)(x) = eE^h y` | true | none |
| 3.3 (a), (d) | `f = u`; `s(y)` | `Σγ_i(−ℓ)(−1)^i u = [ε(g)]u`; `N(s(y)) = 0` termwise; `g(s(y)) = exp(−ℓ_g N)s(y)` | true | none |
| 4.2, 4.3 (d) | `y = x(1+𝔶)`; `g(E)/E` | `φ(y) = y^p`, `z = xw`; `([ε]^c − 1)/E = w·((1+𝔶)^c − 1)/𝔶 ∈ wℤ_p⟦𝔶⟧` | true | none |
| 4.4 | `t`; `γ_p(μ)` | `A_inf^{φ=p} = 0` (Teichmüller coordinates: `x_0^p = 0`), so `t ∉ A_inf`; `μ^p/p = Σ_n (p−1)!S(n,p)t^n/n!` with `t^n/n! = t^{{n}}p^{q}q!/n!` | true | none |
| 5.1, Check on axiom (3) | `p = 2` | `K = ℚ_2`, `π = −2`, `K₁ = ℚ_2(√−2) ⊂ K_∞`, ramified; a finite-image representation is semistable only if unramified | true | none |
| 5.2, steps (i)–(ii) | `Y_g` against `X_g` | `Y_g = B^{−1}φ(X_g)g(B) = E^{−h}Aφ(X_g)g(B) = r^h X_g`; the equation `E^hX = r^{−h}Aφ(X)g(B)` is linear, so 4.1 (c) applies to `p^kX_g` | true | none |
| 5.3 (iii), 5.5 | `exp((L+t)N)exp(−tN)`; `(τ−1)s(y)` | `= exp(LN)`; coefficients in `uR_{K₀} ∩ K₀⟦t⟧ = 0`, `t`-coefficient `−s(Ny)` | true | none |
| 5.5, twist invariance | `ℤ_p(−1)` | `X_τ = χ(τ)^{−1}τ(𝔱)/𝔱` is the evaluation of an isomorphism over `A^{(2)}`, a unit there | criterion unchanged by twisting | none |
| 6.1 (c) | `a = t/μ`, `r = 1` | `μa = t ∉ A_inf`: hypothesis fails, no counterexample; for `μa = b ∈ A_inf`, `θ(φ^n(b)) = θ(φ^n μ)θ(φ^n a) = 0` for `n ≥ 0`, so `b ∈ μA_inf` | true | none |
| 6.1, third Check | `p` odd, `F = ℚ_p(ζ_{p^m})` | `H¹(Δ × P, μ_p) = Hom(P, μ_p)^Δ` with `Δ` acting by `ω ≠ 1`: `0`; the unique degree-`p` subfield of `F(p^{1/p^m})/F` is `F(p^{1/p})` | true | none |
| 7.1–7.3 | unit, `O_Δ{1}`, `T_π` | value `𝔖{1}` not effective; `T_π` not crystalline | true | none |

Bold targets and Checks read: Layers 1 to 7, 27 numbered sections, every `**Checks.**` block.

## Dependency check

    depcheck: 50 roadmaps, 247 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The nine suppliers (FiniteFlatGroupsAndIntegralPadicHodgeTheory,
PrismaticCohomology and its Parts II, III and IV, AInfCohomology, PadicPeriodRings, PadicHodgeTheory,
PadicLocalLanglandsForGL2Qp) are on main and earlier in the merge order. The roadmaps under
*Downstream consumers* are consumers only.

## Verified sound

- Declarations read: 0 (the file states none); docstring claims checked at the pins: 6 of 6.
- Targets read: 27 sections in 7 layers; Checks read: all; recomputed in this round: the 22 rows
  above.
- Supplier citations re-opened on main in this round (16): FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §§R07.4.1 (general perfect `k`; `N(u) = −u` and the monodromy ideal are in its API list), R07.4.6
  (cokernel formula; `c₀ = E(0)` there), R07.4.12 (1)–(3), R07.4.13 (b) (every `G_∞`-stable lattice),
  R07.4.15, R07.4.16 (domain, `ι₀`, `ι₁`, non-exactness); PrismaticCohomologyPartIII §§7.23 (2)–(3),
  7.24 (4), 7.25 (1)–(3) and its Checks; PrismaticCohomologyPartIV §§8.7, 8.20 (integral site with the
  flat topology, the strict variant, the Check on the Breuil–Kisin log prism), 8.73–8.74;
  PadicHodgeTheory §§0.5, 0.6 (finite `K/ℚ_p`; `N_π(X) = 1 + X`, `N = −N_π/e`, `u_π ↦ log(1+X)`);
  PadicLocalLanglandsForGL2Qp §0.2 (general `K` with perfect residue field). All say what they are
  cited for. The other sections were confirmed by heading.
- Consumers: CrystallineRepresentationsAndKisinModules §§5.6, 5.8, 5.9, 7.6 and
  SelmerBoundsForAnticyclotomicTwists §3.3a (which contains its localised value-field modules) exist
  at the open head that carries them; AutomorphicGaloisRepresentations, HeckeStacksAndLocalShtukas and
  HilbertModularVarietiesAndShimuraCurves are on main.
- Ownership by object: `(φ, Ĝ)`-modules, `A^{(2)}_st` and log prismatic F-crystals were searched in
  every README on main and at the open heads; the only other hit is a reference entry in
  PrismaticCohomologyPartIV, whose §§8.73–8.74 own Laurent (not Breuil–Kisin) F-crystals on the
  saturated site, as the scope section here says. This roadmap is the owner.
- Gaps: both slugs are in `design/plan.json` and under the supplier contracts with the same `needs`
  sentence; each names one supplier section and one object, and asks for what the supplier does not
  have (§R07.4.15 on main; §0.6 for finite `K/ℚ_p` only).
- Source locators opened in this round (17): Gao 2023, Definitions 1.1.5 and 1.1.15, Remark 1.1.6,
  Theorem 1.1.11 with its footnote, §1.4.6, Propositions 7.1.10–7.1.11, Theorem 7.3.1; Du–Liu,
  Lemma 3.3.1 and its proof, Definition 3.3.2, Theorem 3.3.3, Corollary 3.3.4, Theorem 4.2.11,
  diagram (14), Lemma 4.3.3, Definitions 5.0.6 and 5.0.17, Theorem 5.0.18; Liu 2008, (3.2.2),
  Lemma 3.4.3, Remark 3.4.4; Liu 2010, §4.1 (heading); Kisin 2006, Lemma 2.1.10. All support the
  statements they are cited for; the locators of round 1 were not opened again.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`,
  `metadata.toml`, `sources.toml` and two reports); no pull-request number, process narrative,
  machine path, extraction line number, `set_option` or `lemma` in the README or the Lean file;
  `sources.toml` has no local path.

## Not verifiable

- Breuil 1997, §6 and Proposition 6.2.1.1, and Liu 2007, Lemmas 7.1.2, 7.1.3, 7.3.1: uncertified,
  cited by locator; read only through the papers that quote them.
- That Breuil's theorem of 3.1 holds for every `K` of *Conventions*: the texts held prove it for
  `K = K₀` (Breuil 1998) or quote it (Liu 2008); the general case rests on Breuil 1997.
- The step of 4.4 (d) from `φ(w) ∈ R_{K₀}` to `φ(ι_st(A^{(2)}_st)) ⊆ R̂` (closure under `δ` and under
  the completion) is taken from Du–Liu, Lemma 3.3.1 (4), whose proof passes through
  `A^{(2)}_st,max`; I checked the formula for `φ(w)` and that `δ` preserves `R_{K₀}`, not the
  completion argument.
- The published numbering of Liu 2008, Liu 2010, Liu 2018 and Kisin 2006: the texts held are
  authors' versions or arXiv v1, as the manifest says.

Source independence: 9 passages compared with 4 sources (Du–Liu, Gao 2023, Liu 2008, Kisin 2006), none shared beyond what the mathematics forces (the closest is the two-line computation of `φ(w)` in 4.4 (d) beside the proof of Du–Liu, Lemma 3.3.1 (4), a forced formula with no run of more than five shared words); largest share DuLiu2026, 30 of 109 source citations in the text; contents compared with DuLiu2026: independent (its §§2.2–2.4 are 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is Layer 5, placed after its §4.2 (4.5) and §5 (4.6–4.7, Layer 7); Layers 1, 2, 3 and 6 have no counterpart there).

Research link: Layers 1, 5 and 6 are Kisin (2006) and Liu (2010, 2018) on lattices in semistable representations; Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (J. Eur. Math. Soc. 2026), extending Bhatt–Scholze (2021); Layer 2 extends Bhatt–Morrow–Scholze (2018). Rests on the README's sources, read at the locators.

## Source issues

- none


## For the human reviewers

- **Licence.** `Kisin2006` is recorded in `packages/BreuilKisinModules/sources.toml` as `operator-local`; `Liu2007` and `Breuil1997` are `uncertified` and cited by locator only.
- **Supplier text against a convention, pending a declared gap.** FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 on main writes the Frobenius of `𝔖{1}` with `E`, this roadmap with `E^{−1}`; `gap:bk-twist-frobenius-pole` asks for the correction.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a20d9105c4e990c650f8321df2f8b24bb9e3ea9", "job": "RT-BreuilKisinModules~2a", "model": "fable", "worker": "chris-x26"} -->
