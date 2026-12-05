<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25490#issuecomment-7443020772 -->
Red team round 1 pass b (claude) of e95041a

Verdict: accepted

**Source independence:** 13 passages compared with 6 sources, none shared beyond definitions the mathematics forces; largest share DuLiu2026, 30 of 95 source citations in the text; contents compared with DuLiu2026: independent.

**Research link:** Layers 5 and 7 are the classifications of semistable lattices of Liu (2010) and Du–Liu (2021, J. Eur. Math. Soc. 2026); Layer 6 is Liu's compatibility theorem (2018); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018) from crystalline to semistable lattices. Rests on the README's statements and on these texts, read at the locators.

Accepted; three small corrections and three format notes, none blocking. No finding (P1 or P2)
survived verification. Every statement, proof route and Check of `packages/BreuilKisinModules/README.md`
was read and recomputed (table below), every cited supplier section was opened on main, and the
locators into the nine sources whose text is held were opened. `Suggested.lean` declares nothing, and
its docstring names the six headline theorems with the carrier each lacks; that verdict was checked
against the pinned libraries.

## C01 — The example of Layer 6 calls `𝔖 ⊗_{φ,𝔖} 𝔐` a Breuil module, which is a module over `S`

In the *Examples* of Layer 6 (line 1017) the text says that, for `T = T_p(G)^∨`, "`𝔖 ⊗_{φ,𝔖} 𝔐` with
the filtration of 3.2 is the Breuil module of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.18
(i)". The functor of §R07.4.18 (i) is `𝔐 ↦ S ⊗_{φ,𝔖} 𝔐` with `Fil¹` the preimage of `Fil¹S ⊗ 𝔐`
(`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, §R07.4.18), a finite free
`S`-module; `𝔖 ⊗_{φ,𝔖} 𝔐` is only its `𝔖`-lattice, and the filtration of 3.2 is defined on
`𝒟_𝔐 = S_{K₀} ⊗_{φ,𝔖} 𝔐`. A reader matching the two objects finds a module over the wrong ring.
Write "`S ⊗_{φ,𝔖} 𝔐` with `Fil¹` the trace of the filtration of 3.2"; the next clause (`M_dR(T)` is its
reduction modulo `Fil¹S`) is then correct as it stands, since `S/Fil¹S = 𝔖/E = 𝒪_K`.

## C02 — The topology and Galois action of `B_dR` for the `K` of this roadmap are in PadicPeriodRings §4.1, not §1.5

In *Exact supplier contracts*, under Mathlib (line 1207), the text says that Mathlib gives
`BDeRhamPlus`, `BDeRham` no topology and no Galois action and that "both come from PadicPeriodRings
§1.5". Section 1.5 lies in that roadmap's Layer 1, whose heading and first paragraph restrict to
finite `K/ℚ_p` and `ℂ_p`; the same structure for a complete discretely valued `K` with arbitrary
perfect residue field, which is the base of *Conventions* here, is stated in its §4.1 ("General-base
period rings", which identifies the carriers "by the §1.5 construction on `C_K`"). The *Needs* line of
4.3 already cites "§§1.5, 4.1". Write "PadicPeriodRings §4.1 (§1.5 for finite `K/ℚ_p`)" in the
contract.

## C03 — The Check of 1.4 cites, for `ℤ_p(1)`, a sentence of Gao about the dual object

The Check of 1.4 (line 266) says that `𝔖{1}`, the module of `ℤ_p(1)`, "is not effective, matching
Gao's statement that the module of `χ_cyc^{−1}` has `E`-height `1`". Gao's sentence (§1.4.6, third
bullet; `Gao2023` line 434) concerns `χ_p^{−1}`, which has weight `+1` in his convention and is
`ℤ_p(−1)` here: its module `𝔖{−1}` is effective of zero order `1`. The Check is true, by duality, but
as written the reader must supply that step, and the two objects are easily confused in a Check
whose purpose is to pin the sign. Say it on the object Gao names: "`ℤ_p(−1)` has weight `−1` here and
`+1` for Gao; its module `𝔖{−1}` is effective with zero order `1`, which is Gao's statement that the
module of `χ_cyc^{−1}` has `E`-height `1`; dually `𝔖{1}` is not effective."

## N01 — Third Check of 3.1 (line 451): "is not `S_{K₀}`-linear, as Breuil's definition requires" reads as if the definition required linearity. Say "is a derivation over `N`, not `S_{K₀}`-linear, as Breuil's definition requires".

## N02 — The letter `c` denotes the unit of the twist (*Conventions*), `φ(E)/p` (4.1 (a)), the Kummer cocycle `c(g)`, the descent datum of 4.5 and a constant in 5.2 (i). Renaming two of them (for example `c_E` for the twist unit, as the gap sentence already does) would remove the clash in 4.2, *Checks*, and 5.2.

## N03 — Gao 2023, Proposition 7.1.11, is a locator of 6.3 ("for the lattice `φ*𝔐/Eφ*𝔐`") and is also listed in *Outside this roadmap* among results resting on `(φ, τ)`-modules. One clause in 6.3 ("its statement only; the independence is Liu 2018, Proposition 4.2.1") would tell the reader which part is used.

## The adversarial pass: values computed

`Suggested.lean`: 42 lines, one module docstring, an empty namespace; no declaration, hence no row.
README targets (27), one row each.

| Target | Instances tried | Values computed | Result |
|---|---|---|---|
| *Conventions* | `c(gh)`; `ι₁(E)`; `ℤ_p(±1)` rows of the table | `gh(π♭) = ε^{c(g)+χ(g)c(h)}π♭`; `θ̃(ι₁E) = θ(ι₀E) = 0`; `φ(xe) = xe` on `𝔖{1}` gives `φ(x) = ι₀(E)c^{−1}x`, `x ∈ φ^{−1}(μ)A_inf^×`, so `M₀ = φ^{−1}(μ)^{−1}(A_inf ⊗ T)`, `M₁ = μ^{−1}(…)`; `N(u) = −u` from `u = [π♭](1+X)^{−1}`, `N(X) = 1+X` | true |
| 1.1 | `ℤ_p`, `ℤ_p(n)`, `u𝔖`, unramified characters, rank 0 | `φ(u𝔖)` spans `u^p𝔖`, cokernel `u𝔖/u^p𝔖`, `E^m u ∉ u^p𝔖`; injectivity of `𝔐(T) → 𝔐(T′)` from `𝔐 ⊂ 𝒪_ℰ ⊗ 𝔐` | true |
| 1.2 | `ℤ_p(1) ⊕ ℤ_p(−1)`, `ℤ_p(1)` alone, zero lattice, Tate curve, `T_π` | `𝔐 = 𝔑 ⊗ 𝔖{b}`: `E^a𝔐 ⊆ φ(𝔐) ⟺ E^{a+b}𝔑 ⊆ φ(𝔑)`, `E^bφ(𝔐) = φ(𝔑) ⊆ 𝔑`; least `a` is `−w_min` cut at `0` (`ℤ_p(1)`: `0`); Kummer cocycle vanishes on `G_∞` | true |
| 1.3 | `ℤ_p`, `ℤ_p(±1)`, `h = 1` | (c) by duality: `φ^{−1}(μ)^h M₀(T)^∨ ⊆ (A_inf ⊗ T)^∨` gives `φ^{−1}(μ)^h(A_inf ⊗ T) ⊆ M₀(T)`; `M₀(ℤ_p(1)) ⊄ A_inf ⊗ T` | true |
| 1.4 | `ℤ_p(1)` | Gao weight `−1`, BMS embedding `u ↦ [π♭]^p` is `ι₁` (`BMS2018` line 1576) | true (C03) |
| 2.1 | `u^k𝔐`; `𝔐 + v𝔐`; `𝔖(1 + [π♭]^{1/p})`; `𝔖x`, `φ(x) = ax`; `ι₀` and `ι₁` | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible; `1, v` independent over `𝔖` (`X^p − u` Eisenstein) so rank `2d`; `(1+u)/(1+v) ∉ Frac 𝔖`; `φ^f(x) = a^f x ≠ x` and `𝔖 ∩ W(k̄) = W(k)`; the `ι₁` case is the `ι₀` case for `(φ ⊗ 1)^{−1}N` | true; each hypothesis shown necessary |
| 2.2 | `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)` | `v(μ) = 1`, `θ(φ^j ξ) = p ≠ 0` for `j ≥ 1`, `v(φ(μ)μ) = 2`; `Ξ(ℤ_p(1)) = ξ^{−1}`, `Ξ(ℤ_p(−1)) = ξ`; (c) is (a) for `φ(x)` | true |
| 3.1 | `K₀` with jump `0`; jump `1`; `N(e₁) = e₀`; `Fil^i = 𝒟` for all `i` | `Fil² = Fil¹S·e`, `Fil³ = Fil²S·e` (from `N((u−π)a) ∈ Fil¹ ⟺ a ∈ Fil¹`); `N(u ⊗ e₁) = −u ⊗ e₁ + u ⊗ e₀`; last object fails `f_π(Fil^i) = 0` | true (N01) |
| 3.2 | `ℤ_p(−1)`; `ℤ_p ⊕ ℤ_p(−1)`; `ℤ_p` | `N` well defined on `⊗_{φ,𝒪}`: `N(φ(a)) = −pu^pφ(a′) = (p/φ(λ))φ(N_∇a)`; `y = E^{−h}Av`; `f/E` has coefficient `p^{⌊m/2⌋−m}` at `j = p^m − 1`, so `Fil¹S_{K₀} ≠ E·S_{K₀}` | true |
| 3.3 | `g ∈ G_∞`; `N = 0`; `N² = 0` | `N(s(y)) = 0` termwise; `g(s(y)) = Σγ_i(−ℓ_g)s(N^i y)`; with `N_abs = −N/e` the formula changes sign and loses `e` | true |
| 4.1 | `p = 2`; `O_max/p` | `c − (E/p)^p ≡ F − T^p ≠ 0` in `k[u, T]/(u^e)` | true |
| 4.2 | retraction `𝔶, w ↦ 0`; `φ(w)` | `φ(w) = c^{−1}Σ_{i<p}((p choose i)/p)𝔶^i + c^{−1}E^pw^p/p` | true |
| 4.3 | `ι_A(z)`; `g(E)/E`; `τ` on `[π♭]` | `y ↦ x(1+𝔶) ↦ [ε][π♭]`; `E(u + u([ε]^c − 1))` expanded, each term divisible by `([ε]^c−1)/E ∈ wℤ_p⟦μ⟧` | true |
| 4.4 | `g(u)`; `t`, `μ`; `p = 2` | `Σ N^i(u)γ_i(−ℓ) = u·exp(ℓ) = [ε(g)]u`; `v_p(p^qq!/n!) = (q − s(q) + s(n) − r)/(p−1) ≥ 0`, `→ ∞` (`p = 2`: `n`) | true |
| 4.5 | `γ ∈ H_K`; unit object | source and target of `c` after `e_γ`: `ι₀`-tensor to `γι₀`-tensor, the inverse direction of `a ⊗ m ↦ aγ(m)` | consistent |
| 4.6 | trivial log structure | restriction to `𝒪_K` trivial, `f*M_X` generated by `π` | true |
| 4.7 | generators of `M₂` | `(1,−1) ↦ x/(x(1+𝔶))`, `(−1,1) ↦ 1+𝔶` | true |
| 5.1 | unit; `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}`; `p = 2` (`K₁ = ℚ_2(√−2)`) | (1), (2) hold, action on `W(k) ⊗ T` nontrivial | true |
| 5.2 | `ℤ_p(−1)`; steps (i), (ii) | `Y_g = E^{−h}Aφ(X_g)g(B)`, `X_g g(A)g(B) = r^hE^hX_g`; `v_p(p^{j−h}/j!) ≥ −h`; `(ℓ_g/E)^i = i!γ_i(w)·`unit `→ 0` | true |
| 5.3 | `N(e₁) = e₀`; module of 5.1 | `τ(e₁ + Le₀) = e₁ + Le₀` with `log A = −Nt`; `A(χt) = A(t)^χ` forces linearity in `t` | true |
| 5.4 | `T_π` against `ℤ_p(1) ⊕ ℤ_p`; rank 0 | `Hom_{G_∞}` both `0` (`χ|_{G_∞}` of infinite image) | true |
| 5.5 | `T_π(−1)`; crystalline `T` | `(τ−1)s(y) = Σ_{i≥1}γ_i(−t)s(N^iy)`; coefficient vector `C·v(t)`, `C ∈ GL_d(S_{K₀})`, `v ∈ uR_{K₀}^d ∩ K₀⟦t⟧^d = 0` | true |
| 6.1 | change of roots; `π = [ν̄]π′`; `π′ = p`, `π = p(1+p)` | `ν = ε^{−a}`; `H¹(Gal(F/ℚ_p), μ_p) = Hom(P, μ_p)^Δ = 0` for `p` odd, so `(1+p)^{1/p} ∉ ℚ_p(p^{1/p^m})`; (c): `μa ∈ A_inf ⟹ θ(φ^n(μa)) = 0 ⟹ μa ∈ μA_inf` | true |
| 6.2 | `ℤ_p(1)` | both sides `μ^{−1}(A_inf ⊗ T)` | true |
| 6.3 | `ℤ_p`, `ℤ_p(−1)` | `S/Fil¹S = 𝔖/E`, so the image is `φ*𝔐/Eφ*𝔐` | true (C01) |
| 7.1 | unit, `O_Δ{1}` | effectivity checked after a cover `B → C ← 𝔖` | true |
| 7.2, 7.3 | unit; diagonal; `T_π`; ramified finite character | cocycle condition on the diagonal gives the identity | true |

## Verified sound

- **Lean file.** Read whole (42 lines, 0 declarations). The docstring names the six headline
  theorems (README 1.2, 2.1, 2.2, 5.4–5.5, 6.2, 7.3) and what each lacks. At the pins there is no
  period ring with Galois action, no δ-ring or prism and no Kisin module in Tau Ceti (searched by
  object: `Kisin`, `Prism`, `DeltaRing`, `ACris`, `BSt`), and Mathlib has `PreTilt`,
  `WittVector.fontaineTheta`, `BDeRhamPlus`, `BDeRham` only as rings. None of the six is statable
  without a stand-in; no padding; single `import Mathlib`; no `set_option`. With no declaration
  there was nothing to elaborate, so no signature comparison was run.
- **Targets.** 27 read in full with their proof routes; 64 Checks read, 55 recomputed (table), the
  other 9 rest on a source or supplier statement that was opened.
- **Supplier citations.** 55 section headings resolved on main, 31 read in content:
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, 4.5, 4.6 (1), 4.10–4.13 ((b) of 4.13 covers
  every `G_∞`-stable lattice of a semistable `V`), 4.15, 4.16 (`ι₀`, `ι₁`, non-exactness, the `μ^{−1}`
  Check), 4.18 (i), 4.19, 4.31; PrismaticCohomologyPartIII §§7.4, 7.5, 7.8 (1), (5), 7.12 (3)–(5),
  7.14 (2)–(3), 7.21–7.25 (items as cited); PrismaticCohomologyPartIV §§8.7, 8.20, 8.73–8.74;
  AInfCohomology §§AI.0.2 (the intersection statement), AI.2.2, AI.7.1 (flatness);
  PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9; PadicPeriodRings §§1.5, 3,
  4.1–4.3; PadicHodgeTheory §§0.5 (`N(u_π) = −1/e`), 0.6 (`N = −N_π/e`, finite `K`), 3.4, 3.5;
  PadicLocalLanglandsForGL2Qp §0.2. The downstream pointers (CrystallineRepresentationsAndKisinModules
  §§5.6, 5.8, 5.9, 7.6; SelmerBoundsForAnticyclotomicTwists §3.3a) exist at the open heads.
- **Gaps.** Both declared gaps have the same slug in `design/plan.json` and in the README, a named
  supplier and section, and one precise sentence. `gap:bk-twist-frobenius-pole` asks for what the
  supplier does not have: §R07.4.15 on main writes the Frobenius of `𝔖{1}` as `x ↦ c_E Eφ(x)` although
  its own construction divides by `E`. `gap:breuil-ast-general-K` asks for what §0.6 states only for
  finite `K/ℚ_p`.
- **Ownership.** Searched by object on main, in the board's packages and at the open heads read:
  `(φ, Ĝ)`-modules, `A^{(2)}_st`, `R̂`, log prismatic F-crystals and the semistable independence of
  the uniformiser have no other owner. CrystallineRepresentationsAndKisinModules §7.6 expressly does
  not identify its value-field module with the Breuil–Kisin module, so there is no second owner.
  The site of 4.6 is cited as the strict variant that PrismaticCohomologyPartIV §8.20 names.
- **Dependency check.** `depcheck: 52 roadmaps, 239 edges, 0 problem(s)`; no UPWARD, no CYCLE. All
  nine suppliers are on main and earlier in the merge order. Internal order: 5.1 lists 5.2 for the
  twist only and 5.2 does not use 5.1; no cycle.
- **Sources.** 105 locators looked up in the texts held; 63 read in content (Du–Liu 26, Liu 2018 13,
  Liu 2010 7, Liu 2008 6, Gao 6, Bhatt–Morrow–Scholze 5), 42 confirmed to exist under the cited
  number (Kisin 2006, Bhatt–Scholze, Breuil 1998, the six works named as outside the roadmap, and the
  remainder of Du–Liu). The three source defects the README works around are real (below).
- **Policy.** The pull request changes only the package folder. No pull-request number, process
  word, machine path, `lemma` or extraction line number in the README or the Lean file.
- **Wording and arrangement.** 13 passages set beside their sources. The closest are definitions
  (the site of 4.6 beside Du–Liu, Definition 5.0.6, `DuLiu2026` line 1779; `O_max` and `A^{(2)}_max`
  of 4.1 beside Definition 2.2.1, line 257; the rings of 6.1 beside Liu 2018, §2.2, `Liu2018` line
  216), where the longest shared run is about ten words of a hypothesis list; no sentence of prose
  is shared. Contents against Du–Liu: its §2 is spread over 4.1–4.3, its §3 over Layers 3 and 5 (in
  the order 3.3, 3.2 there), its §4 over 4.5 and 1.4, its §5 over 4.6, 4.7 and Layer 7; Layers 1, 2
  and 6 have no counterpart. The run 4.1, 4.2, 4.3 beside its §§2.2, 2.3, 2.4 is forced by the
  *Needs* lines (4.2 needs 4.1; 4.3 needs both), and 4.3 has a different scope (it adds the Galois
  statements of its Lemma 3.3.1).

Source independence: 13 passages compared with 6 sources, none shared beyond definitions the mathematics forces; largest share DuLiu2026, 30 of 95 source citations in the text; contents compared with DuLiu2026: independent.

Research link: Layers 5 and 7 are the classifications of semistable lattices of Liu (2010) and Du–Liu (2021, J. Eur. Math. Soc. 2026); Layer 6 is Liu's compatibility theorem (2018); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018) from crystalline to semistable lattices. Rests on the README's statements and on these texts, read at the locators.

## Not verifiable

- Breuil 1997, §6 and Proposition 6.2.1.1, and Liu 2007, Lemmas 7.1.2, 7.1.3, 7.3.1: recorded as
  uncertified, cited by locator only. Their content was checked only through the papers that quote
  them (Liu 2018, proof of Lemma 3.1.1; Liu 2010, Remark 2.2.2).
- The claims of *Downstream consumers* about what CrystallineRepresentationsAndKisinModules §5.8 (h)
  and §5.9 (a) would give "once the identification is made": they are conditional on a comparison
  neither roadmap states; only the existence of the sections was checked.
- The sentence in the `detail` of `gap:bk-twist-frobenius-pole` in `design/plan.json` that the first
  sentence of Bhatt–Morrow–Scholze, Example 4.2, is a misprint: the text held flattens fractions
  (it prints `(ε − 1)/E` as a juxtaposition too), so `BMS2018` line 1492 cannot tell `(u/E)φ(x)` from
  `uEφ(x)`. Nothing in the README depends on it.
- Proposition 4.1.1.2 of Breuil 1998 was found at its number (`Breuil1998` line 1179); the OCR of
  that page is too poor to confirm that the statement is for `K = K₀` only, as the README says.

## Questions for the author

- In 4.5 (b) the README sends the second of the two maps `𝔖 → A^{(2)}` through `γ` and says that
  Du–Liu send the first. Their Remark 2.4.2 (`x ↦ u`, `y ↦ εu`) and their diagram (14) (`i₁ ↦ ι_γ`)
  seem to disagree with each other on this point; is the README's convention checked against
  Theorem 4.2.11 (2) with (14), which is the one their proof uses?

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1): the source says that whenever the ratio of the two uniformisers is a unit of `W(k)` the roots can be chosen so that the two images of `S` coincide; it should be assumed that the ratio is a Teichmüller representative (for `p`, `p(1+p)` over `ℚ_p` the images differ); affects nothing.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1 (paragraph defining the vectors `α`): the source says the vectors `α` form a basis of the `h`-th filtration step of the Breuil module over `S[1/p]`; it should be that they span over `E^{−h}Fil^h S[1/p]`-coefficients, since `Fil^h S[1/p]` is larger than `E^h S[1/p]`; affects the proof.
- **Misprint** in DuLiu2026 at §2.4, the paragraph before Remark 2.4.2: the source says the image of `z` in `A_inf` is `(u − v)/E`; it should be `(v − u)/E`, since `z = (y − x)/E` in §2.2 and `x ↦ u`, `y ↦ v`; affects nothing.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3): the source says the intersection of `A^{(2)}_st` with the `i`-th power of `E` in the rationalised maximal ring is `E·A^{(2)}_st`; it should be `E^i·A^{(2)}_st`, as in Corollary 2.2.9 (1); affects nothing.
- **Misprint** in Liu2018 at §2.2, first paragraph: the source says the second uniformiser is `ν` times the first; it should be the reverse, as in Remark 2.2.2 and the proof of Lemma 3.1.1, which the later formulas use; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e95041aa491d0a19873fdb33494cbfba73ef7196", "job": "RT-BreuilKisinModules~1b", "model": "fable", "worker": "chris-x29"} -->
