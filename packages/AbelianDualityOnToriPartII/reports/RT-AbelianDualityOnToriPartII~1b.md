<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8143262031 -->
Red team round 1 pass b (claude) of d64559b

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources (MilneADT, Suz20, tate1968, OAI26TCD, and the 27 files of OAI26lib the README names), none shared: over the whole texts the only common runs of eight words are the title of Suzuki's article, a list of class names, the abelian-group identity of 2.6 and the phrase naming the rational Tate module of the maximal divisible part; largest share OAI26lib, 27 of 59 locators (files against numbered statements); contents compared with OAI26lib's folder `CompactSupportDuality` and the outline in the head of its file Duality.lean: independent. The sections follow the import order of the files, which the lines of needs force (1.2 ← 1.1, 2.4 ← 1.1, 2.5 ← 1.2 and 2.4, 2.6 ← 2.4, 3.7 ← 2.6, 3.8 ← 2.5 and 3.7, 3.9 ← 3.8); Layer 0, 0.13, 3.12 and the comparison 3.10 have no counterpart file, and the library's outline starts from the trace and the step away from `p`, which this roadmap leaves to Part I.

**Research link:** The duality theorem is the OpenAI formal library's form (2026) of duality for abelian schemes over an open curve over a finite field (Milne 2006, II Theorem 5.2, III Theorem 9.4; Suzuki 2020, Theorem 3.1.3), which OAI26TCD §13.2.1 uses toward the Birch–Swinnerton-Dyer formula over function fields; rests on README 3.10 and those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: laws, the residue character, the watches and the duality instance are carried by the OpenAI formal library (commit 25d68c0, read). Field: arithmetic geometry. Refereed background: Suzuki, Nagoya Math. J. 240 (2020); Tate, Ann. Sci. ENS 1 (1968). No author matches. Lowest rung (0.11) is at the pins.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding: every statement of the README, of `Suggested.lean` and of the unit the package adds to SchemeAndStackFoundations was recomputed on instances and none was found false, every cross-roadmap citation was opened at the supplier's current text and states what is used, every source locator was read at its place, and the package carries the filed text. Accepted; two small corrections and four format notes, none blocking.

Source independence: 14 passages compared with 5 sources (MilneADT, Suz20, tate1968, OAI26TCD, and the 27 files of OAI26lib the README names), none shared: over the whole texts the only common runs of eight words are the title of Suzuki's article, a list of class names, the abelian-group identity of 2.6 and the phrase naming the rational Tate module of the maximal divisible part; largest share OAI26lib, 27 of 59 locators (files against numbered statements); contents compared with OAI26lib's folder `CompactSupportDuality` and the outline in the head of its file Duality.lean: independent. The sections follow the import order of the files, which the lines of needs force (1.2 ← 1.1, 2.4 ← 1.1, 2.5 ← 1.2 and 2.4, 2.6 ← 2.4, 3.7 ← 2.6, 3.8 ← 2.5 and 3.7, 3.9 ← 3.8); Layer 0, 0.13, 3.12 and the comparison 3.10 have no counterpart file, and the library's outline starts from the trace and the step away from `p`, which this roadmap leaves to Part I.

Research link: The duality theorem is the OpenAI formal library's form (2026) of duality for abelian schemes over an open curve over a finite field (Milne 2006, II Theorem 5.2, III Theorem 9.4; Suzuki 2020, Theorem 3.1.3), which OAI26TCD §13.2.1 uses toward the Birch–Swinnerton-Dyer formula over function fields; rests on README 3.10 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: laws, the residue character, the watches and the duality instance are carried by the OpenAI formal library (commit 25d68c0, read). Field: arithmetic geometry. Refereed background: Suzuki, Nagoya Math. J. 240 (2020); Tate, Ann. Sci. ENS 1 (1968). No author matches. Lowest rung (0.11) is at the pins.

## Findings

None.

## C01 — The sentence after 0.11 (d) gives a reason for "the same map at both ends" that is not the reason

After clause (d) of 0.11 (the paragraph beginning "The operator `π` of (d) is the constant-root map", lines 191–193) the README says that `π` for the unit `p`-basis `T` at `0` and for `T⁻¹` at `∞` "is the same map for both, since the coefficients lie in `𝔽_p`, where the `p`-th root is the identity". A reader takes from this that the two constant-root maps would differ over a larger coefficient field, and may then doubt 1.3, which uses `π` on `G_k`. They do not differ: in `Σ_(i<p) c_i^p·t^i` the term `c_0^p` is the part of the series with exponents divisible by `p`, for `t = T` and for `t = T⁻¹` alike, so the two maps agree over every perfect coefficient field. Over `𝔽_4 = 𝔽_2(β)`, `b = βT²` has `π(b) = β²T` for both bases, although the square root is not the identity there. What `𝔽_p` gives is the formula without roots, `(πb)[j] = b[pj]` in place of `b[pj]^(1/p)` (the formula 1.3 writes over `k`).

The smallest change: "it is the same map for both, the part of a series with exponents divisible by `p` being the same for the bases `T` and `T⁻¹`; over `𝔽_p`, where the `p`-th root is the identity, it is `(πb)[j] = b[pj]`."

## C02 — The id §3.9 of SchemeAndStackFoundations is taken by other open additions

The package adds its unit to SchemeAndStackFoundations as §3.9 and cites that id in 0.13, in 1.2, in the Conventions and in the contracts. Layer 3 of that roadmap on main ends at §3.8, so the id is the next free one there; but DivisorClassesOnSurfacesOverFiniteFieldsPartIII at the head of its open pull request (8864) already has "§3.9 Surjectivity of Pic along flat monomorphisms" in the same layer, a different statement, and the overlap listing names two further open pull requests (8224, 8268) and three board packages that add a §3.9 as well (I opened only the first). The second to merge renumbers its addition and its citations. Nothing else follows from this.

## N01 — The line of needs of 3.10 holds a remark

The `*Needs:*` paragraph of 3.10 (line 1092) reads "nothing beyond the libraries: this section compares, and no statement or route depends on it". The second half is a remark about the section, which the Status line above it already makes; "*Needs:* nothing beyond the libraries." would do.

## N02 — Two Checks cite a supplier clause that the Dependencies of Layer 3 do not list for their section

The Check "Calibration" of 3.9 uses AbelianDualityOnTori §3.11 (a) (`n·cup_n(x) = 0`), and the Check "Composites" of 3.8 uses AbelianDualityAndLifting §3.5 (a) (`V ∘ F = p`); the Dependencies paragraph of Layer 3 lists neither clause for those sections. Both roadmaps are suppliers of the same sections already, so no edge is lost; a clause "(§3.11 (a) for the Check only)" in each place would complete the list.

## N03 — The year of Suzuki's article differs between the manifest and the README

`sources.toml` gives `Suz20` the year 2018 (the arXiv deposit), the README's reference 2020 (Nagoya Math. J. 240). One of the two in both places would do.

## N04 — The grid lemma of 3.7 (a) could be stated at the pins

3.7 (a) is a statement about cochain complexes in an abelian category whose carriers the README itself names in Mathlib (`CochainComplex`, `CategoryTheory.ShortComplex.ShortExact.δ`), so it is statable today. It is not among the four headline theorems of the Summary, so the acceptance test owes nothing; the author would be free to state it there, with its sign, as the one statement of Layers 1–3 the pins can carry, or to leave the file as it is.

## Questions for the author

- In the Setting of Layers 2 and 3, `Y` is a commutative group with a Verschiebung `V : Y′ → Y` and a tangent map `J` of it, and smoothness is said only of `X`. Every statement that uses `J` or `V_Y` in earnest (the Four of 2.4 (b), 3.8 (c), 3.9, 3.12) has a dual pair in its hypotheses, so `Y` is an abelian scheme there, and CrystalsAndSyntomicWindowsPartII §3.5 writes its data the same way. Is "`Y` smooth" meant as a standing hypothesis of the Setting? I could not decide from the formal library's text whether its `versch` is defined without smoothness.

## Headline theorems and the acceptance test

Headlines of the Summary: (1) residue duality on the torus (0.11), stated in `Suggested.lean` by six theorems; (2) the residue character (1.2 (d), (e)); (3) the test at `p` (3.12 (a)) with the two watches (3.8); (4) the duality theorem (3.9, 3.12 (b)). The module docstring names (2)–(4) as not statable and says what each lacks (pockets and their compact complexes, traces, biextensions and `cap`, dual pairs, universal vector extensions, a Verschiebung for group schemes). I checked the claims at the pins: no biextension and no universal vector extension occurs in the pinned Mathlib or Tau Ceti; a Verschiebung of group schemes occurs in Tau Ceti only under `AlgebraicGeometry/EllipticCurve` (the others are Witt vectors and formal groups); Godement resolutions occur for topological spaces and functorial resolutions, not for pockets. No declaration is padding: none follows from the pinned library by one lemma (the nearest, Tau Ceti's `LaurentPolynomial.mem_range_toLaurentSeries_iff`, characterises one end, not the two-end kernel), none restates a definition, none mirrors a Check.

| Declaration | Kind, context | Elaborated binders | README statement | Agrees |
|---|---|---|---|---|
| `torusEnds` | def, section Ring, `(R : Type*) [CommRing R]` | `R`, `[CommRing R]`, `z` | 0.11: `ι(z) = (ι_0 z, ι_∞ z)`, `ι_∞ = ι_0 ∘ invert` | yes |
| `residueDiff` | def, same | `R`, `[CommRing R]`, `a`, `i` | 0.11: `a_0[i] − a_∞[−i]` | yes |
| `torusResiduePairing` | def, same | `R`, `[CommRing R]`, `a`, `z` | 0.11: `(ι_0(z)·a_0)[0] − (ι_∞(z)·a_∞)[0]` | yes |
| `residueDiff_surjective` | theorem, same | `R`, `[CommRing R]` | 0.11 (a), onto `R^ℤ` | yes |
| `residueDiff_eq_zero_iff` | theorem, same | `R`, `[CommRing R]`, `a` | 0.11 (a), kernel is the image of `ι` | yes |
| `exists_torusResiduePairing_eq` | theorem, same | `R`, `[CommRing R]`, `φ` | 0.11 (b), every linear form | yes |
| `torusResiduePairing_eq_zero_iff` | theorem, same | `R`, `[CommRing R]`, `a` | 0.11 (b), kernel | yes |
| `wildEnds` | def, section Prime, `(p : ℕ) [Fact p.Prime]` | `p`, `[Fact p.Prime]`, `a` | 0.11 (d): `π − 1` at both ends, `π = contract p · 0` | yes |
| `torusResiduePairing_wildEnds` | theorem, same | `p`, `[Fact p.Prime]`, `a`, `z` | 0.11 (d): `⟨C₁ a, z⟩ = ⟨a, z^p − z⟩` | yes |
| `exists_wildEnds_eq_add_torusEnds_iff` | theorem, same | `p`, `[Fact p.Prime]`, `a` | 0.11 (d), image clause | yes |

No section variable is lost (compared with the elaborated types); no `set_option`, no `lemma`, no sorry'd data, one module docstring, a docstring on every declaration. I ran no Lean.

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.11 (a) kernel | `a = ι(w)`, `w = T + T⁻²` | `ι_∞(w)[−i] = w[i]`, so `diff = w[i] − w[i] = 0`; conversely `a_0[i] = a_∞[−i]` vanishes for `i ≪ 0` and `i ≫ 0` | holds | none |
| 0.11 (a) onto | `f` arbitrary, the pair of the route | `i ≥ 0`: `f(i) − 0`; `i < 0`: `0 − (−f(i))` | holds | none |
| 0.11 (b) | `z = T^j` | `(T^j a_0)[0] − (T^(−j) a_∞)[0] = a_0[−j] − a_∞[j] = diff a (−j)` | holds | none |
| 0.11 (c) | `i = 1`, `a = (T⁻¹, 0)` | `diff(ι(T)·a)(0) = 1 = diff a (−1)` | holds | none |
| 0.11 (d) transposition | `a = (T⁻¹, 0)`, `z = T`, `p = 2, 3` | left `⟨(−T⁻¹, 0), T⟩ = −1`; right `diff a (−p) − diff a (−1) = 0 − 1` | holds | none |
| 0.11 (d) image | `a = (1, 0)`; `a = (T⁻¹, 0)` | `diff (1,0)(0) = 1`, not in the image (pairs to `1` with the kernel element `1`); `C₁(−T⁻¹, 0) = (T⁻¹, 0)` since `πT⁻¹ = 0` | holds | none |
| 0.11 (d) recursion | `diff a (0) = 0` | `b(0) = 0`, `b(pi) = b(i) + diff a (i)`, `b(m) = 0` for `p ∤ m`: `b(pi) − b(i) = diff a (i)` for all `i`, at `i = 0` because `diff a (0) = 0` | holds | none |
| 0.11, zero ring; `p = 2` | `R = 0`; `p = 2` | all modules `0`; `−p ≠ −1` still | holds | none |
| 0.11, wrong models | `ι_∞ = ι_0`; no sign at `∞` | `diff(ιT)(1) = 1 ≠ 0`; `⟨ι(1), 1⟩ = 2 ≠ 0` | the Checks exclude both | none |
| The sentence after 0.11 (d) | `𝔽_4`, `b = βT²` | `π_T(b) = π_(T⁻¹)(b) = β²T` | the stated reason is not the reason | C01 |
| 0.13 (b) | `a = (0, S)`, `z = T` | `S·S⁻¹·(−dS/S)`, residue `−1`; `diff a (−1) = −a_∞[1] = −1` | holds | none |
| 0.13 (c) | kernel of `z ↦ z^p − z` | `𝔽_p`; functionals vanishing on it: `⟨a, 1⟩ = diff a (0) = 0` | holds | none |
| Layer 0 example | `ε_i`, `i < 0` | `diff(0, −T^(−i))(m) = [−m = −i]` | holds | none |
| 1.1 (b) seed values | identity seed | `π(T) = 0`, `π(T^p) = T`, `C₁(T^p) = T − T^p`, `dlog₁ T = 1`; variant `c_0^p` gives `C₁(a^p) = 0` | holds | none |
| 1.1 (d) non-locus | `G_p[X]` at a closed point | regular of dimension `2`, rank `p²` over `p`-th powers, a one-element `p`-basis needs rank `p` | holds | none |
| 1.1 (f) criterion | constant sheaf; the doubled point over a DVR | a set stable under generisation and specialisation is a union of irreducible components, so is its complement, both closed; two sections agreeing over `K` break injectivity when not separated | holds | none |
| 1.1 (f) injectivity | `O_x` regular, `O_y` flat and nonzero | `a ≠ 0` acts injectively on `O_x`, hence on the flat `O_y`, so `a·1 ≠ 0` | holds | none |
| 1.2 (a) Four | `G_p`, `G_p[x]/(x^p − x + 1)`, `G_k` | `(C₁ b)[0] = 0` on `G_p`; `C₁(x^p) = x − x^p = 1`; on `G_k` kernel of `C₁` is `𝔽_p = dlog₁(k^×T^ℤ)` | holds | none |
| 1.2 (a) `dlog` not modeled | `h(XY) = h(X) + h(Y)` | coefficient of `X^iY^i`: `h_i = 0` for `i ≠ 0`, `h_0 = 2h_0` | holds | none |
| 1.2 (b) | fibre sequence | `HC^i` between `H^(i−1)` of the ends and `H^i` of the torus, both `0` for `i ≥ 2` | holds | none |
| 1.2 (d) residues | rich `tr`; zero trace | `y` with `py = 0`, `tr y = 1/p` comes from `HC²(K)` then `HC¹(𝔾_a)` (`HC²(𝔾_a) = 0`), so `f` takes `1/p`; zero trace gives `f = 0` and detection fails | holds | none |
| 1.2 (d) detection, source | `z = T^i` | `f(diff a (−i)) = 0` for all `i` forces `diff a = 0`; `χ = f ∘ g`, `diff a (−i) = g(T^i)` | holds | none |
| 1.2 (e), `m = 0` | `𝔾_a^0` | both sides `0` | holds | none |
| 1.3 onto-ness of `C₁` on `G_k` | `p = 2`, `c = T` | `b[1] = b[2]^(1/2) − 1 = 1`, `C₁(T) = −T = T` | holds | none |
| 2.4, `n = 0`; (Cross) | zero groups; `𝔾_m` with `J = 0` | sequences of zero groups; `C(dlog₁ T) = π(1) = 1 ≠ 0` | holds | none |
| 2.5 local identity | `n = 1`, `M = L = (l)`; `z = w = 1`, `l = 0` | `π(z^p w) − z^p w + z^p w − l z w = z·C(w)`; without the `pc` term `1 ≠ 0` | holds | none |
| 2.5 detection | zero trace, `x = tails(1, 0)` | hypothesis holds, `diff(1,0)(0) = 1` so `x` not in the image | richness needed, as the Check says | none |
| 2.6 (b) (5) | pulse law (Cartier), `D = δ` | `P − (P − (πP)^p) − P^p = (πP − P)^p = (pc·u)^p` | holds | none |
| 2.6 (b) (4), (6) with 3.8 (a) | `vup x = U.i z` | `0 = dlog₁(shift) − z^(p)·u(y)` | holds | none |
| Layer 2 example | elliptic curve, `n = 1` | `dV = 0` at a point exactly when `V` is inseparable there, the supersingular fibres | holds | none |
| 3.7 (a) | the chase; the integral grid of the Check | `∂x_B = a(−x_A)`; grid: all five conditions and `d² = 0` verified term by term, `δ_Lδ_bot(1) = [α]`, `δ_topδ_R(1) = [−α]` | holds, sign `−1` | none |
| 3.7 (c) | the five conditions | edge, edge with `dlog`, projection, defect with `a ∘ b = l`, ends give `m u = p a`, `t p = r b`, `q m = g v`, `s t = f h q`, `t m = 0` | holds | none |
| 3.8 (c), (d) signs | F- and V-character | `−(−χ) = χ` in both | holds | none |
| 3.8 (c) (high), (d) (high) | `i = 3`, `i ≥ 4` | `HC^(i−1)(K)` between `HC^(i−2)(𝔾_a^n)` and `HC^(i−1)(𝔾_a^n)`; `vLift` injective when `HC^(i−1)(𝔾_a^n) = 0` | holds | none |
| 3.8 composition | types of the two watches | `(B′, B, V_X, F_Y)` after `(B, B′, F_X, V_Y)` is `(B, B, V_X F_X, V_Y F_Y)` | holds | none |
| 3.9 | zero dual pair; `u = (T, 1)`; count of classes | `d = 0` has Splits; `1/n`; `14 = 5 + 9`, the nine being the library's instance arguments of its two lemmas at `p` | holds | none |
| 3.12 (a), (b) | `𝔾_m` (no dual pair); `ℚ` | not covered; torsion is needed for the vanishing | holds | none |
| Addition §3.9 (i) | `ℙ¹`, `S = {∞}` | `k((1/t))/k[t]`; intersection with `m^nΛ` is `H⁰(E(−nD)) = 0` for `n` large | holds | none |
| Addition §3.9 (ii) | `ℙ¹`, `S = {∞}`, `ω₀ = dt`; `S = {0, ∞}`, `dt/t`; `S = ∅` | `−u^(m′−m−1) du`, residue `−1` iff `m′ = m`; `(1,1)` pairs to `1 − 1 = 0`; for `S = ∅` the quotient is `0` and the dual has dimension `g` | holds; nonempty `S` needed, as its Check says | none |
| Addition §3.9, henselisation | `k` finite | `k^ℕ` uncountable, `K^h/k[t]` countable | holds | none |

## Supplier citations

Read at: Part I, AbelianDualityAndLifting, CrystalsAndSyntomicWindows and NeronModelsAndHeights at the heads of their open package submissions on the board (their section ids are those of their accepted designs); AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartVI in their accepted designs on the board's main branch; DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses at the heads of their open pull requests; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1 (a) | yes | yes | end maps over every ring, `ι_∞ = ι_0 ∘ invert` |
| 0.11 | CrystalsAndSyntomicWindowsPartII §1.2 (a), *Laurent examples* | yes | yes | (PB), `π`, `(πx)_j^p = x_(pj)`, `ι_v(T)` at the ends |
| 0.13 | NeronModelsAndHeights §1.1 (b) | yes | yes | the line, the torus, the ends as places of degree one |
| 0.13 | SchemeAndStackFoundations Layer 3, the section the package adds (§3.9) | yes, in the package | yes | see C02 for the id |
| 0.13 | JacobianChallenge §B.2 | yes | yes | residue at a point of separable residue field, residue theorem, `serreDuality_exists_trace` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) stalks over the strict localisation, (c) pull-back |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 (a), (b), (e), *Laurent examples* | yes | yes | (e) includes strict local rings |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 (e), (f) | yes | yes | pockets; the pocket of a group |
| 1.1 | AbelianDualityOnTori §1.1, §1.2 (b), §1.5 (b), §2.8 (c) | yes | yes | specialization maps; `K[T, T⁻¹]` a PID; `endPair` |
| 1.1 | AbelianDualityAndLifting §1.1 (a) | yes | yes | separated, finite type; clause (a3) there |
| 1.1 | NeronModelsAndHeights §1.1 (a) | yes | yes | |
| 1.2 | CrystalsAndSyntomicWindowsPartII §2.4, §2.7 | yes | yes | clauses (6)–(10) numbered as cited; the Theorem "(Cart) holds" |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) | yes | yes | |
| 1.2 | AbelianDualityOnTori §2.6 (a), §2.7 (c), §2.8 (b), (c), (d), §3.10 (d) | yes | yes | 3.10 (d) gives `χ = f ∘ g` |
| 1.2 | SchemeAndStackFoundations §2.6, §2.10 | yes | yes | `quasiCoherent_topology_comparison` |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | yes, added by RankGapsOnThickCrosses | yes | cited by title; its id differs between open heads |
| 1.3 | AbelianDualityOnTori §3.11 (b) | yes | yes | (W_p); Part I says this part states it |
| 1.3 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, smooth curve, not asked proper |
| 1.3 | CrystalsAndSyntomicWindows §1.1 (f)(ii) | yes | yes | `x − x^p` onto `k` |
| 1.3 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes | |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (h), (i), §3.4 | yes | yes | (1)–(3) as cited; 3.4 is T2 there given the degree class |
| 2.4 | CrystalsAndSyntomicWindowsPartII §1.1 (e), §2.4, §2.8, §3.5 (c), (e) | yes | yes | |
| 2.4 | AbelianDualityAndLifting §1.1 (b), (g), §3.5 (a), (c), §3.6 (a) | yes | yes | |
| 2.4 | AbelianDualityAndLiftingPartII §1.2 (b), (c) | yes | yes | exact on points over every ring |
| 2.5 | CrystalsAndSyntomicWindows §2.3 (h) | yes | yes | `pc(i v) = v^(p) − Mv` |
| 2.5 | CrystalsAndSyntomicWindowsPartII §1.2 (a), §2.4, §3.5 (c) | yes | yes | (pc on vectors) |
| 2.5 | AbelianDualityOnTori §2.6 (a) | yes | yes | |
| 2.6 | CrystalsAndSyntomicWindowsPartII §1.2 (b), §3.5 (c) | yes | yes | the eight laws named |
| 2.6 | AbelianDualityAndLifting §3.5, §3.6 (a), (b) | yes | yes | direction of a bend as used |
| 3.7 | AbelianDualityOnTori §1.1, §2.8 (b), §3.10 (c) | yes | yes | |
| 3.7 | AbelianDualityAndLifting §3.6 (d) | yes | yes | row extensions exist |
| 3.8 | AbelianDualityOnTori §2.6 (a), (c), §2.8 (b), (d), §3.10 (c), (e) | yes | yes | the three-condition criterion |
| 3.9 | AbelianDualityOnTori §1.1 (c), (d), §1.3 (c), §1.4 (b), §1.5 (b), §2.6 (b), (d), §2.8 (e), §3.9 (b)–(e), §3.10 (c), (e), §3.11 (c), (d), §3.12 (c) | yes | yes | Part I's dual pairs are projective, as 3.9 says |
| 3.9 | AbelianDualityAndLifting §1.1 (b), §2.3, §2.4, §3.5 (a), (b), (c), §3.6 (c), (e) | yes | yes | |
| SchemeAndStackFoundations 3.9 | JacobianChallenge §B.2 | yes | yes | the unit the package adds to SchemeAndStackFoundations; B.2 gives the `k`-linear residue at a closed point of arbitrary residue field, the trace on repartition classes, the residue theorem and `serreDuality_exists_trace` for quasi-coherent sheaves; a geometrically irreducible smooth projective curve is integral with exact constants, as B.2 asks |
| 3.9 | AbelianDualityAndLiftingPartII §1.2 (e) | yes | yes | (UV) over a PID |
| 3.9 | CrystalsAndSyntomicWindows §3.4 | yes | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartII §2.4, §3.5 (d), (e) | yes | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion of cohomology above the non-torsion locus | yes, added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | its case with no point of large closure is (RE) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | (1), over every base |
| 3.12 | AbelianDualityOnTori §2.6 (d), §2.8 (e), §3.10 (c), §3.11 (e), §3.12 (d) | yes | yes | (e) and (d) carry no class |
| 3.12 | AbelianDualityAndLifting §2.4, §3.5 (b), (c) | yes | yes | (b′) is the form over every base |
| 3.12 | AbelianDualityAndLiftingPartII §1.2 (e) | yes | yes | route with no class |
| 3.12 | CrystalsAndSyntomicWindows §3.4 | yes | yes | |
| 3.12 | CrystalsAndSyntomicWindowsPartII §2.4, §2.8, §3.5 (d) | yes | yes | 2.8 gives (RV) with no class |

Library declarations named by the README and the unit, each opened at the pins: `LaurentPolynomial.toLaurentSeries`, `LaurentSeries.contract` (coefficient `f[d·k + r]`), `TauCeti.LaurentSeries.residueForm`, `TauCeti.LaurentSeries.residueForm_single_right` (`f[−1 − n]·r`), `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsStrictlyHenselianLocalRing`, `LaurentPolynomial.instIsPrincipalIdealRing`, `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, `TauCeti.finsum_repartitionDualComponent_eq_zero`, `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`; Mathlib `LaurentPolynomial.invert`, `IsRegularLocalRing`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, `CategoryTheory.ShortComplex.ShortExact.δ`, `CategoryTheory.Abelian.Pseudoelement`. All exist under those names.

## Checks of direction and sections

```text
depcheck: 178 roadmaps, 1065 edges, 0 problem(s)
```

The output of the section check (the pull-request number written out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The merge order in this checkout does not list AbelianDualityOnTori; the merge order on the board's main branch lists it two lines above this roadmap, so the edge to Part I points down. Part I names this roadmap only as a consumer and as the place where (W_p) is a section; it takes nothing from it, so there is no cycle.

## Ownership

Searched by object in the roadmaps on main, in the open roadmap pull requests whose heads are checked out, and in the board's packages and designs: the two-end quotient `(R((T)) × R((T)))/R[T, T⁻¹]` and its residue duality, the completed cohomology with supports of a vector bundle on an affine curve, the criterion for sheaves with injective specialization maps, and the sign lemma for two connecting maps in a grid. No other roadmap states any of them; the pinned Mathlib and Tau Ceti have the residue form on one Laurent series ring and Serre duality on proper curves, not these. No open roadmap pull request names this roadmap.

## Verified sound

- Declarations read: 10 of 10 in `Suggested.lean`, each compared with its elaborated type and its README statement.
- Targets read: 13 sections (0.11, 0.13, 1.1–1.3, 2.4–2.6, 3.7–3.10, 3.12) with all their clauses, and the unit added to SchemeAndStackFoundations; 39 rows of computed instances above.
- Checks tested: the README's 40 and the 4 of the added unit; none false, none vacuous, none a restatement of its definition.
- Locators verified: Milne, 17 statements with their printed pages (II 5.1 p. 197, 5.2 pp. 199–200; III 5.1 p. 267, 5.6 p. 268, 5.9 p. 270, 5.10–5.11 p. 271, 8.1 p. 289, 8.2 p. 290, 8.5 p. 291, 9.1–9.2 p. 295, 9.4–9.5 p. 297, 9.7 p. 298, B.4–B.5); Suzuki, 11 statements with the pages of arXiv v4; Tate, Theorems 2, 3 and 5 with their Corollaries (pp. 155, 158, 159); OAI26TCD §13.2.1, p. 64; OAI26lib, all 27 files named exist at the commit, and the 35 declaration names the README quotes occur in the files it gives (among them the fourteen terms of the assembly, in the README's order, and the nine and five instance arguments of Duality.lean).
- Sibling citations checked: 43 rows above, covering every clause the Dependencies paragraphs list.
- Supplier addition: the unit is placed at the end of Layer 3 of SchemeAndStackFoundations, whose last section on main is §3.8, in that layer's form (heading, prose, inline needs, Checks); it cites Tate only by locators this README gives; it carries no record line and no gap; its statement follows from the sections its needs line cites.
- Policy: no machine path, no pull-request number, no process narrative in the README, the Lean file or the unit; the pull request changes only the package's folder.
- Filed text: 10 sections compared; departures: none. (The Addition filed in §2 is the unit of the package, placed at the end of the layer as the rules for additions ask; the filed site of §§2–3 is followed to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, which is on Mathlib's site at that roadmap's head; statuses T1 and T2 are as filed in every section; 0.11, 0.13 and 3.12 are additions and are true.)

## Not verifiable

- That the pulse, the bend and the degree of Verschiebung exist as their owners state: these are suppliers' theorems, read but not re-proved here; CrystalsAndSyntomicWindows §3.4 is T2 at its head, as the README's contract says.
- The published numbering of Suzuki's article (the manifest says the Nagoya version was not compared with arXiv v4).
- Elaboration: I ran no Lean; the comparison of signatures rests on the elaborated types supplied with the brief.
- The three further adders of SchemeAndStackFoundations §3.9 named in C02 other than pull request 8864.

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), p. 297: the source says the word "the" twice at the start of the clause on kernels; it should be once; affects nothing.

## For the human reviewers

- Licence: `sources.toml` records Milne's book, fetched from its author's page, as `open-repository`, and the two OpenAI sources (raw files of a repository under Apache-2.0) as `author-page`; whether those classes fit is a human's reading.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d64559b9bac87398d644b3c960bf1204fabd014d", "job": "RT-AbelianDualityOnToriPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
