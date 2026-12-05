<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25490#issuecomment-7441923216 -->
Red team round 1 pass a (claude) of e95041a

Verdict: accepted

**Source independence:** 12 passages compared with 6 sources (Du–Liu, Liu 2008, Liu 2010, Liu 2018, Bhatt–Morrow–Scholze, Gao 2023), none shared beyond definitions that can be written in one way (the axioms of a `(φ, Ĝ)`-module, of Breuil's category, of the log prismatic site); largest share DuLiu2026, 44 of about 123 locators; contents compared with DuLiu2026: independent (its §2 is split between 4.1–4.3, its §3 between 5.1, 5.2, 5.4, 5.5 after Layer 3 from Liu, its §4.2 is 4.5, its §5 is split between 4.6–4.7 and Layer 7; the order 4.1, 4.2, 4.3 is forced by the *Needs* lines of 4.2 and 4.3).

**Research link:** Layers 1, 5 and 6 are the theorems of Kisin (2006), Liu (2010, 2018) on lattices in semistable representations; Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (J. Eur. Math. Soc., 2026), extending Bhatt–Scholze (2021); rests on the README's sources, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted on this pass; four small corrections and two format notes, none blocking. The whole of
`packages/BreuilKisinModules/README.md` (1325 lines) and of `packages/BreuilKisinModules/Suggested.lean`
(42 lines) was read. The acceptance is conditional on the two declared supplier gaps
(`gap:bk-twist-frobenius-pole`, `gap:breuil-ast-general-K`), which were checked for form only and
are not raised.

## C01 — The inclusion `M₀(T) ⊆ A_inf ⊗ T` for effective modules is the dual of the first step of the proof of Bhatt–Morrow–Scholze, Lemma 4.26, not that step

In the proof route of 1.3 (c) (README line 232) an implementer who opens the lemma to take the
step finds the opposite inclusion for the opposite class of modules, and cannot apply it to an
effective module as the route says. The first step of that proof (BMS2018 lines 2030–2037) twists
until the *inverse* Frobenius preserves `M` and then proves `T ⊂ M`, that is
`A_inf ⊗ T ⊆ M`; on `A_inf{1} = μ^{−1}(A_inf ⊗ ℤ_p(1))` this reads `A_inf ⊗ T ⊆ μ^{−1}(A_inf ⊗ T)`.
For an effective `M` the inverse Frobenius is integral on `M^∨`, so the step gives
`A_inf ⊗ T^∨ ⊆ M^∨`, and dualising gives `M ⊆ A_inf ⊗ T`: the inclusion the README states is
true, and the rest of the route (the module `𝔐(T)^∨ ⊗ 𝔖{−h}` and the second dualisation) then
goes through unchanged; I recomputed it on `T = ℤ_p(−1)`, `h = 1`, where it returns
`φ^{−1}(μ)(A_inf ⊗ T) ⊆ M₀(T) ⊆ A_inf ⊗ T` with equality on the left. The smallest change: "the
inclusion `M₀(T) ⊆ A_inf ⊗ T` for effective modules is the dual of the first step of the proof of
that lemma (which gives `A_inf ⊗ T ⊆ M` when the inverse Frobenius preserves `M`), applied to
`M₁(T)^∨` and transported by `φ^{−1}`".

## C02 — The first Check of 1.3 says that both inclusions of (c) are equalities for `ℤ_p(−1)`, and for `ℤ_p` without saying that `h = 0`

In the Checks of 1.3 (README lines 241–242), "both inclusions of (c) are equalities at the left"
can only be read as a claim about both inclusions, and for `T = ℤ_p(−1)`, `h = 1` the right one is
strict: `M₀(T) = φ^{−1}(μ)(A_inf ⊗ T) ≠ A_inf ⊗ T`, because `φ^{−1}(μ)` is not a unit of `A_inf`.
For `T = ℤ_p` both are equalities only with `h = 0`; with the `h = 1` of the same sentence the left
one is strict. Would read: "the left inclusion of (c) is an equality and the right one is strict;
for `T = ℤ_p` and `h = 0` both are equalities".

## C03 — Item (a) of 1.2 compares with a functor that is defined only on `G_K`-stable lattices

1.2 fixes a `G_∞`-stable lattice `T ⊂ V` (README line 176) and item (a) (line 182) says that for
crystalline `V` the module `𝔐(T)` "is the module of the functor of
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16". That functor is defined on `ℤ_p`-lattices
in crystalline `G_K`-representations (its first sentence in the supplier), so for a lattice stable
under `G_∞` only there is nothing to compare with. Add "and `T` stable under `G_K`" to (a).

## C04 — Liu 2008, Theorem 2.2.1, is cited for a full faithfulness statement, while as printed it asserts an equivalence that the fourth Check of 3.1 refutes

3.1 (README lines 419–427) states Breuil's theorem as full faithfulness with an explicit essential
image and cites Liu 2008, Theorem 2.2.1; the fourth Check (lines 452–455) shows that the constant
filtration on `S_{K₀}` is an object of the category as defined and is no `𝒟(D)`. The theorem as
printed (Liu2008 lines 275–277) says the functor induces an equivalence with the whole category,
whose definition (lines 220–229) is the README's; and Liu's filtered modules have `Fil^i D_K = 0`
for large `i` (line 180), so the Check does apply to the source. A reader who compares the two
finds a discrepancy the README does not mention, although it mentions the two like it (Du–Liu on
`α`, in 3.2 (c); Liu 2018, Remark 2.2.2, in 6.1). Would add to the fourth Check: "so Liu 2008,
Theorem 2.2.1, and Liu 2018, §2.3, which state an equivalence with the category as defined, are
to be read with this essential image".

## N01 — The letter `c` stands for five things

The unit of the twist (`φ(e) = c E^{−1} e`, Conventions and 3.2 Checks), the Kummer cocycle `c(g)`
(Conventions, 4.3 (d)), `c = φ(E)/p` (4.1 (a), 4.2 Checks), the descent datum `c` (4.5) and the
exponent in `p^{−c−h}O_max` (5.2). In 4.3 (d) and 5.2 two of them stand in one paragraph. Would
rename the twist unit `c_E`, as the supplier contract already does, and the exponent in 5.2.

## N02 — The pole of `𝔖{1}` is said to be needed by 1.2 only

The line on `gap:bk-twist-frobenius-pole` under the supplier contracts says "Needed by 1.2"; the
same normalisation is used by *Conventions* (the table), 1.1 (`T(𝔖{n}) ≅ ℤ_p(n)`), 1.3 (Checks),
5.3 and 7.1 (Checks). Would say "needed first by 1.2".

## The pass: declarations and targets

`Suggested.lean` declares nothing (`namespace TauCetiRoadmap.BreuilKisinModules` is empty); its
module docstring names six headline theorems as not statable and what each lacks. No file of
`#check @name` lines was elaborated, because there is no declaration to check; nothing changed.

| Suggested.lean item | Context | Checked against the pins | Result |
|---|---|---|---|
| docstring, §1.2 headline | none | no `B_st`, `D_st`, semistable predicate or Galois action on `WittVector`/`PreTilt` in Mathlib `1b1ccf4` or Tau Ceti `2fd255d` (searched for crystalline period rings, prisms, δ-rings, Kisin modules: none) | not statable, as said |
| docstring, §2.1, §2.2 | none | `BDeRhamPlus`, `BDeRham` exist (`Mathlib/RingTheory/Perfectoid/BDeRham.lean`) with no topology or Galois action; no `B_cris` | not statable, as said |
| docstring, §§5.4–5.5, §6.2, §7.3 | none | no prism, prismatic envelope or log prism at the pins | not statable, as said |
| padding | — | no declaration | none |

Headline theorems listed from the README: 1.2 (finite `E`-height with exact orders), 2.1 and 2.2
(recognition), 5.4 and 5.5 (classification by `(φ, Ĝ)`-modules and the crystalline criterion), 6.2
(independence of the uniformiser), 7.3 (log prismatic classification). Each is in the docstring;
none is statable; none is replaced by a stand-in.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `ξ = μ/φ^{−1}(μ)`, `ξ̃ = φ(ξ)`, cocycle `c` | `gh` on `π♭` | `gh(π♭) = ε^{c(g)+χ(g)c(h)}π♭`; `φ(μ) = ξ̃μ` | true | none |
| Conventions: pole of `𝔖{1}`, table | `ℤ_p`, `ℤ_p(±1)`, both embeddings | `φ(μ^{−1}⊗ε) = ξ̃^{−1}(μ^{−1}⊗ε)`; `M₀(ℤ_p(1)) = φ^{−1}(μ)^{−1}`, `M₁ = μ^{−1}`; zero/pole orders `(0,1)`, `(1,0)` | true, agrees with §R07.4.16 Checks | none |
| Conventions: monodromy | `N_π(log[π♭]) = 1` against PadicHodgeTheory §§0.5–0.6 | `−e·(−1/e) = 1`; `N([π♭](1+X)^{−1}) = −u` | true | none |
| 1.1 finite `E`-height with poles | `ℤ_p(1)`, `u𝔖 ⊂ 𝒪_ℰ`, unramified character | `V_𝔖(𝔖{−1}) = ℤ_p(1)`; cokernel `𝔖/u^{p−1}`, `E^n` injective on it | true | none |
| 1.2 orders `max(0,−w_min)`, `max(0,w_max)` | `ℤ_p(1)`, `ℤ_p(1)⊕ℤ_p(−1)`, rank 0, Tate curve, `T_π` | `(a,b) = (0,1)`, `(1,1)`, `(0,0)`, `(0,1)`; twist: weights `[−a,b] → [0,a+b]` for `T^∨(b)`; cokernel `⊕(𝒪/E^i)^{h_i}` killed by `E^{a+b−1}` iff no weight `−a` | true | C03 |
| 1.3 (a)–(c) | `ℤ_p`, `ℤ_p(±1)` | `M₀(ℤ_p(−1)) = φ^{−1}(μ)A_inf`; `M₀(ℤ_p(1)) ⊄ A_inf⊗T` | true | C01, C02 |
| 2.1 (a), (b) | `N = u^k𝔐`; `𝔐 + v𝔐`; `𝔖(1+[π♭]^{1/p})`; `𝔖x`, `φ(x) = ax` | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible; rank `2d`; `(1+u)/(1+u^{1/p}) ∉ Frac 𝔖`; `φ^f(x) = a^f x ≠ x`; `𝒪_ℰ ∩ A_inf = 𝔖` from `k((u)) ∩ 𝒪_C♭ = k⟦u⟧` | true; each hypothesis shown necessary | none |
| 2.2 (a)–(c) | `ℤ_p(1)`: `μ^{−1}⊗ε`, `(μφ^{−1}(μ))^{−1}⊗ε`; `ℤ_p(−1)`: `φ^{−1}(μ)⊗ε^∨` | valuations of `φ^n(μ)`: 1; of `φ(μ)μ`: 2; `θ(φ^{−1}(μ)) = ζ_p − 1 ≠ 0`; induction `x ∈ φ^{−r}(μ)^{−1}μ^{1−m}M₁` redone with `φ^r`-twists | true | none |
| 3.1 `𝒟(D)`, essential image | `D = K₀` jump 0, jump 1; `N(e₁) = e₀`; constant filtration | `Fil²𝒟 = Fil¹S·e`; `N(ℓ) = −1` for `ℓ = log(u/π)`; `f_π(Fil^i) = K` for all `i` | true | C04 |
| 3.2 (c) and its Checks | `𝔖{−1}` with `h = 2`; `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | `y = s/(cE)`; `f = Σ p^{⌊m/2⌋}E^{p^m}/(p^m)!`, `f/E` has coefficient `p^{⌊m/2⌋−m}` | true; the remark on Du–Liu is correct | none |
| 3.3 (a)–(d) | `f = u`; `y` with `N²y = 0`; `g ∈ G_∞` | `Σγ_i(−ℓ)(−1)^i u = [ε(g)]u`; `g(y − LN y) = (y − LNy) − ℓ_g N y`; `N(Σγ_n(−L)N^n y) = 0` | true | none |
| 4.1–4.2 rings | `c = φ(E)/p`; `φ(w)` | `c = δ(E) + p^{p−1}(E/p)^p`; `c − (E/p)^p ≠ 0` in `k⟦u⟧[T]/(u^e)`; `δ(xw) = x^pδ(w)` | true | none |
| 4.3 (d) unit `g(E)/E` | Taylor expansion at `u` | `g(E)/E = 1 + Σ_{i≥1} E^{(i)}u^i([ε]^c−1)^{i−1}/i!·([ε]^c−1)/E` | true | N01 |
| 4.4 `R_{K₀}`, `R̂` | `μ = exp t − 1` | `t^n/n! = t^{{n}}p^{q}q!/n!`, `v_p(n!) ≤ q(n)` | true | none |
| 4.5 (b) direction of evaluation | source and target of `c_γ` and of the linearisation | `c_γ : ι₀ → γ∘ι₀`, linearisation `γ∘ι₀ → ι₀` | consistent | none |
| 4.7 (a) monoid `M₂` | generators | `(k−n, n) = k(1,0) + n(−1,1)` | true | none |
| 5.1 axiom (3) | `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}` | trivial on `G_∞`, nontrivial on `W(k)⊗T` | true; matches Liu 2010, Example 4.2.1 | none |
| 5.2 proof route | `E^hX_g = r^{−h}Aφ(X_g)g(B)` | from `X_g g(A) = Aφ(X_g)`, `AB = E^h`; `v_p(p^{j−h}/j!) ≥ −h` | true | N01 |
| 5.3 sign in (iii) | rank 2, `N e₁ = e₀` | `τ(e₁ + Le₀) = e₁ + Le₀`; wrong sign gives `+2t e₀` | true | none |
| 5.5 sufficiency | `(τ−1)s(y)` two ways | `uR_{K₀} ∩ K₀⟦t⟧ = 0` in `K₀⟦x,y⟧`; `N(f)/u ∈ S_{K₀}` | true | none |
| 6.1 (c), Checks | `π = [ν̄]π′`; `π′ = p`, `π = p(1+p)` | `H¹(Gal(F/ℚ_p), μ_p) = 0` (prime-to-`p` subgroup has no invariants); `θ: 1+p = [ν̄]` impossible | true; the remark on Liu 2018 is correct | none |
| 6.3 `M_st`, `M_dR` | `ℤ_p`, `ℤ_p(−1)` | `W(k)`, `𝒪_K`; semilinear image is a `W`-module since `φ` is bijective on `W` | true | none |
| 7.1–7.3 | unit, `O_Δ{1}`, `T_π`, ramified finite-order character | value `𝔖{1}` not effective; not semistable | true | none |

Bold targets and Checks read: Layers 1 to 7, 27 numbered sections, every `**Checks.**` block.

## Dependency check

    depcheck: 52 roadmaps, 239 edges, 0 problem(s)

No UPWARD or CYCLE line. Every roadmap cited as a supplier is on main and earlier in the merge
order than `BreuilKisinModules`: FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomology
(and Parts II, III, IV), AInfCohomology, PadicPeriodRings, PadicHodgeTheory,
PadicLocalLanglandsForGL2Qp. The roadmaps named under "Downstream consumers" are consumers only.

## Verified sound

- Declarations read: 0 (the file states none); docstring claims checked: 6 of 6.
- Targets read: 27 sections in 7 layers; Checks tested: 64 bullets, all recomputed, one misworded
  (C02).
- Sibling citations checked at main: FiniteFlatGroupsAndIntegralPadicHodgeTheory *Conventions*,
  §§R07.3.1, R07.4.1, R07.4.5 (Checks), R07.4.6 (1), R07.4.11, R07.4.12 (1)–(3), R07.4.13 (b),
  R07.4.15, R07.4.16 (maps `ι₀, ι₁`, non-exactness, Checks), R07.4.18 (i), R07.4.19, R07.4.31;
  PrismaticCohomologyPartIII §§7.4, 7.5, 7.8 (1), (5), 7.12 (3), (5), 7.14 (2)–(3), 7.21 (Checks),
  7.23 (2)–(3), 7.24 (4), 7.25 (1)–(3); PrismaticCohomologyPartIV §§8.7, 8.20 (with its Check on
  the Breuil–Kisin log prism), 8.73; AInfCohomology §§AI.0.2 (the intersection
  `⋂(μ/φ^{−r}(μ)) = (μ)`), AI.2.2 (étale realisation and the `A_inf[1/μ]` comparison), AI.7.1
  (flatness); PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9;
  PadicHodgeTheory §§0.5, 0.6; PadicPeriodRings §§1.5, 3, 4.1–4.3 (headings);
  PadicLocalLanglandsForGL2Qp §0.2. 40 citations, all present with the cited content.
- Consumers: CrystallineRepresentationsAndKisinModules §§5.6, 5.8 (h), 5.9, 7.6 and its jump
  convention (`ℤ_p(1)` has jump `−1`) read at its open head; it owns none of the objects of this
  roadmap and says so in its scope section. SelmerBoundsForAnticyclotomicTwists §3.3a exists.
- Ownership by object: `(φ, Ĝ)`-modules, `A^{(2)}_st`, log prismatic F-crystals and Liu's
  compatibility were searched in every roadmap on main and at the open heads; the only hit is one
  historical mention in FiniteFlatGroupsAndIntegralPadicHodgeTheory. This roadmap is the owner.
- Library declarations at the pins: `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus`, `BDeRham`,
  `WittVector.teichmuller`, `WittVector.frobenius`, `Polynomial.IsEisensteinAt` exist in the files
  named; pins `1b1ccf4` and `2fd255d` are those of the manifest.
- Declared gaps: both slugs are in `design/plan.json` and under the supplier contracts with the
  same `needs`; each names one supplier section and one object.
- Source locators opened in the texts: Du–Liu 44 of 44 present (statements read for
  Definitions 2.2.1, 3.3.2, 5.0.6, 5.0.17, Lemmas 2.2.2, 2.3.2, 2.3.4, 3.2.3, 3.3.1, 5.0.10,
  5.0.12, Propositions 2.2.13, 2.3.1, 2.4.3, 3.2.2, 5.0.16, Theorems 3.2.1, 3.3.3, 5.0.18,
  Corollary 3.3.4, §3.1 (1)–(7)); Liu 2010: 14; Liu 2008: 11; Liu 2018: 9; Gao 2023: 8;
  Bhatt–Morrow–Scholze: 7; Kisin 2006: 4; Bhatt–Scholze: 2; Breuil 1998: 1; the six works named as
  outside the roadmap: 6. In all 106.
- Policy: the pull request changes only the package folder; no pull-request number, process
  narrative, machine path, `set_option` or `lemma` declaration in the README or the Lean file;
  longest README line 122 characters.

## Not verifiable

- Breuil 1997, §6 and Proposition 6.2.1.1, and Liu 2007, Lemmas 7.1.2, 7.1.3, 7.3.1: recorded as
  uncertified; the README cites the second through Liu 2010 (lines 216, 390–396), which I read.
- That Breuil's theorem of 3.1 holds for every `K` of *Conventions* and every weight: the only text
  read (Breuil 1998, Proposition 4.1.1.2) is for `K = K₀` and strongly divisible lattices, as the
  README says; the general case rests on Breuil 1997.
- The published numbering of Liu 2008, Liu 2010, Liu 2018, Kisin 2006: the texts read are the
  author's versions or arXiv v1, as the manifest's version notes say.
- The step of 5.2 (iii) that removes `1/p` (Du–Liu, §§4.2–4.3) was read in outline only.

## Questions for the author

- 3.1 states the Galois comparison `Hom_{S,Fil,φ,N}(𝒟(D), B̂⁺_st) ≅ Hom_{Fil,φ,N}(D, B⁺_st)` "for
  weakly admissible `D`". Liu 2018, §2.3 (lines 281–286) states it for every positive filtered
  `(φ, N)`-module, and the proof route uses no admissibility. Is the hypothesis wanted? I could not
  read Breuil 1997 to settle it.

Source independence: 12 passages compared with 6 sources (Du–Liu, Liu 2008, Liu 2010, Liu 2018, Bhatt–Morrow–Scholze, Gao 2023), none shared beyond definitions that can be written in one way (the axioms of a `(φ, Ĝ)`-module, of Breuil's category, of the log prismatic site); largest share DuLiu2026, 44 of about 123 locators; contents compared with DuLiu2026: independent (its §2 is split between 4.1–4.3, its §3 between 5.1, 5.2, 5.4, 5.5 after Layer 3 from Liu, its §4.2 is 4.5, its §5 is split between 4.6–4.7 and Layer 7; the order 4.1, 4.2, 4.3 is forced by the *Needs* lines of 4.2 and 4.3).

Research link: Layers 1, 5 and 6 are the theorems of Kisin (2006), Liu (2010, 2018) on lattices in semistable representations; Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (J. Eur. Math. Soc., 2026), extending Bhatt–Scholze (2021); rests on the README's sources, read here.

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1), printed p. 5: the source says that when the ratio of the two uniformisers is a unit of `W(k)` the roots can be chosen so that the two Teichmüller elements differ by a Teichmüller unit, hence the rings coincide; it should be only when the ratio is itself a Teichmüller representative (for `p` and `p(1+p)` over `ℚ_p` the rings differ); affects a stated result.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1, the paragraph after the definition of `Fil^h 𝔐*`, printed p. 20: the source says the vectors `α` form a basis of `Fil^h 𝒟` over `S[1/p]`; it should be that they are an `𝔖`-basis of `Fil^h 𝔐*` whose `S[1/p]`-coordinates in `E^{−h}Fil^h S[1/p]` describe `Fil^h 𝒟`; affects the proof.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3), printed p. 15: the source says the intersection of `A^{(2)}_st` with the `i`-th filtration step is `E·A^{(2)}_st`; it should be `E^i·A^{(2)}_st`; affects nothing.
- **Error** in Liu2008 at Theorem 2.2.1, printed p. 6: the source says Breuil's functor is an equivalence onto the category of filtered modules over `S` as defined in its §2.2; it should be fully faithful with essential image the objects whose filtration is the inductive one of a filtered module (the constant filtration is excluded); affects a stated result.
- **Misprint** in BMS2018 at Example 4.2, first sentence, printed p. 31: the source says the Frobenius of the Breuil–Kisin twist is a unit times `E` times `φ`; it should be a unit times `E^{−1}` times `φ`, as its own map `Eφ` and Corollary 4.33 give; affects nothing.
- **Misprint** in Liu2018 at §2.2, first paragraph, and Remark 2.2.2 (1), printed p. 5: the source writes the second uniformiser's root system as `ν` times the first and then calls `ν` the ratio of the first to the second; it should use one of the two throughout; affects nothing.

## For the human reviewers

- **Licence.** Kisin2006 was read from a text the operator holds locally (the extraction header names a local file); the manifest cites it as the author's version. Liu2007 and Breuil1997 are cited by locator only, as uncertified.
- **Supplier text contradicts a convention pending a declared gap.** FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 on main states the Frobenius of `𝔖{1}` as `c_E·E·φ`; this roadmap uses `c_E·E^{−1}·φ` and declares `gap:bk-twist-frobenius-pole` for the correction.
- **Scope.** None to flag: the headline theorems are refereed results of Kisin, Liu, Bhatt–Morrow–Scholze, Bhatt–Scholze and Du–Liu.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e95041aa491d0a19873fdb33494cbfba73ef7196", "job": "RT-BreuilKisinModules~1a", "model": "fable", "worker": "chris-x29"} -->
