# Review of AbelianDualityOnToriPartII (pull request #9800 at 0cf6c37)
**Verdict:** accepted

**Summary.** Accepted. The six Lean statements of residue duality on the torus (0.11) are true over every commutative ring and over `𝔽_p`, and none closes with one tactic. Every sampled locator holds (Tate, Milne, Suzuki, the manuscript, and six files of the formal library). The supplier addition SchemeAndStackFoundations §3.9 is correct and correctly placed, and every supplier citation resolves; the family roadmaps that are not yet in the repository were checked against their accepted designs. There are three small corrections: the description's dependency sentence leaves out six family suppliers and RankGapsOnThickCrosses; three other open pull requests also add a SchemeAndStackFoundations §3.9; and the addition cites Tate 1968, which that README's References lack. There is one format note, and nothing is left for a human to decide.

## C01 — The description says that everything in the README that is not on main is a consumer, but the README rests on six roadmaps that are neither on main nor in a pull request, and on RankGapsOnThickCrosses

The prose sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" tells a maintainer that this pull request can land once the merge-order paragraph is cleared. That is not so. The Dependencies of every layer (README lines 305, 606, 783, 1171) cite AbelianDualityOnTori, CrystalsAndSyntomicWindows with its Parts II and VI, and AbelianDualityAndLifting with its Part II as suppliers. None of these is on main or in an open pull request: they are accepted designs, earlier in the merge order. In addition, 1.2 needs the section on Godement cochains on the small étale site (lines 523–525 and 547–548). RankGapsOnThickCrosses adds that section to SchemeAndStackFoundations Layer 2 in its own open pull request, which the merge-order paragraph does not list.

A sentence that would be right: "Besides the open pull requests in the merge order, the README rests on six roadmaps of its family that are not yet in the repository (AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts II and VI, AbelianDualityAndLifting and its Part II) and on the section on Godement cochains that RankGapsOnThickCrosses adds to SchemeAndStackFoundations Layer 2; all must land first. FunctionFieldLeadingTermsPartII and FunctionFieldLeadingTermsPartIV are named only as consumers."

## C02 — Three other open pull requests also add a SchemeAndStackFoundations §3.9, each on another subject

At their heads, #8224 adds §3.9 "Riemann–Roch along a divisor and interpolation of germs on curves", #8268 adds §3.9 "Negative twists and kernel bundles on curves", and #8864 adds §3.9 "Surjectivity of Pic along flat monomorphisms". This pull request adds §3.9 "Completed cohomology with supports of a vector bundle on an affine curve" and cites it at README lines 117, 254–262, 282, 288, 309, 507, 1375 and 1410. The second to merge renumbers its addition and its citations.

## C03 — The addition to SchemeAndStackFoundations cites "Tate 1968", which that README's References do not list

The route of the new §3.9 (SchemeAndStackFoundations README lines 7452 and 7454) cites "Tate 1968, Section 3, Theorem 3 and its Corollary, p. 155" and "Section 4, Theorem 5 and its Corollary, pp. 158–159". The References of that README (from line 11114) have no entry for Tate's *Residues of differentials on curves*, so a reader of SchemeAndStackFoundations cannot resolve the key. The fix is to add one entry to its References in that list's form, for example J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), with the two locators this roadmap's [tate1968] entry already gives.

## N01 — The *Needs:* lines name the family suppliers, and two SchemeAndStackFoundations Layer 2 sections, without section ids

The *Needs:* lines of 0.11, 1.1–1.3, 2.4–2.6 and 3.7–3.12 (for example lines 587, 673, 962, 1036) name AbelianDualityOnTori, CrystalsAndSyntomicWindows (with its Parts II and VI) and AbelianDualityAndLifting (with its Part II) only as "the sections … that the Dependencies of this layer list". Lines 547–548 and 1148 cite SchemeAndStackFoundations Layer 2 sections by title. The scheduling tools therefore see whole-roadmap and whole-layer edges. Once those roadmaps reach the repository, and once the two §2.28 additions to SchemeAndStackFoundations (by RankGapsOnThickCrosses and by DivisorClassesOnSurfacesOverFiniteFieldsPartIII) have settled their numbers, the ids already written in each layer's Dependencies could move onto the *Needs:* lines unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11(a) `residueDiff_surjective` | `f ≡ 1`; `f = δ_(−3)` | `a = (Σ_(i≥0) T^i, −Σ_(j>0) T^j)`: `1 − 0` at `i ≥ 0`, `0 − (−1)` at `i < 0`; `a = (0, −T³)`: `diff(−3) = 1`, else `0` | holds | none |
| 0.11(a) `residueDiff_eq_zero_iff` | `w = T + T⁻²`; `a` with `ord a_0 = m`, `ord a_∞ = m′` | `ι(w) = (T + T⁻², T⁻¹ + T²)`: `diff(1) = 1 − 1`, `diff(−2) = 1 − 1`; converse: `a_0[i] = 0` outside `[m, −m′]` | holds both ways | none |
| 0.11(b) pairing, `exists_…`, `…_eq_zero_iff` | `a = (T⁻¹, 0)`, `(0, T)`, `j = 1`; `R = ℤ/6`, `φ` = coefficient of `T⁵` | `1 = diff(−1)`; `−1 = 0 − 1`; `a = (0, −T⁵)` gives `⟨a, T^j⟩ = [j = 5]` | holds (free basis `T^j`) | none |
| 0.11 Check, sign at `∞` | `ι(1)`, `z = 1` over `ℤ` | `1 + (−1) = 0`; without the sign, `2` | the Check separates the variants | none |
| 0.11(c) twists | `a = (T⁻¹, 0)`, `i = 1` | `diff(ι(T)a)(0) = (T·T⁻¹)[0] − 0 = 1 = diff a(−1)` | holds | none |
| 0.11(d) transposition | `p = 2, 3`; `a = (T⁻¹, 0)`, `z = T`; general `z` | `⟨C₁a, T⟩ = −1 = 0 − 1`; both sides `Σ_j z[j](diff(−pj) − diff(−j))` since `z^p = Σ z[j]T^(pj)` | holds | none |
| 0.11(d) image clause | `a = (1, 0)`; `p = 2`, `diff a = δ_1` | `diff(C₁b)(0) = b[0] − b[0] = 0 ≠ 1`; `β(1) = 0`, `β(2^k) = 1`: `β(2) − β(1) = 1`, `β(4) − β(2) = 0` | holds both ways | none |
| 0.11(d) generality | `p = 4`; `R = 𝔽_4`, `z = c`, `c² ≠ c` | `(1+T)⁴ − (1+T) ≠ T⁴ − T` over `ℤ/4`; `⟨C₁(1,0), c⟩ = 0` vs `(c² − c)·1 ≠ 0` | prime and `𝔽_p` needed, as stated | none |
| 0.11 Lean, one-tactic probe | `simp`, `aesop` on the six theorems | none closes; the easy direction `residueDiff (ι w) = 0` closes by `simp` | not padding | none |
| 0.13(b) | `a = (0, T)`, `z = T`; `a = (T⁻¹, 0)`, `z = T` | `S·S⁻¹·(−dS/S)`: residue `−1 = diff(−1) = 0 − 1`; `res_0(T⁻¹dT) = 1 = diff(−1)` | agrees with 0.11 | none |
| 0.13, the `j_!` comparison | `H¹(ℙ¹, j_!O)` | `(O^h_0 × O^h_∞)/𝔽_p = (K^h_0 × K^h_∞)/ι(G_p)`: countable, against `𝔽_p^ℤ`, uncountable | proper subgroup, as stated | none |
| 1.1(b) seed values | `G_p`, seed `T`, `p = 3` | `πT = 0`, `C₁T = −T`; `πT³ = T`; `dlog₁T = 1`; variant `c_0^p` gives `πT³ = T³` | convention pinned | none |
| 1.1(d) the non-locus | `Spec G_p[X]`, closed geometric point | strictly henselian, regular of dim 2, perfect residue field: rank `p²` over `p`-th powers, not `p` | excluded | none |
| 1.1(f) separatedness | DVR with doubled closed point | stalk sizes 2 → 1: specialization not injective; the scheme is not separated | hypothesis needed | none |
| 1.2(a) the Four | `G_p`; `G_p[x]/(x^p − x + 1)`; units `cT^i` of `G_k` | `(C₁b)[0] = 0`, so `1` is missed; `C₁(x^p) = x − x^p = 1`; `dlog₁(cT^i) = i` | exact on stalks, not on `G_p` | none |
| 1.2(a) `dlog` not modeled | `h(XY) = h(X) + h(Y)` | coefficient of `X^iY^i`: `h_i = 0` for `i ≠ 0`; `h_0 = 2h_0`; but `dlog₁T = 1` | true | none |
| 1.2(d) residue character (headline) | rich `tr`; zero trace | `y` with `py = 0`, `tr y = 1/p` lies in `im δ_E2∘δ_E1` (`HC²(𝔾_a) = 0`); `tr = 0` gives `signal = 0` | holds; richness needed | none |
| 1.2(e) vector groups (headline) | `m = 0`; `m = 1`, `z = 1` | `HC¹(𝔾_a⁰) = 0`, only map `0`; `dot 1 = id`, `dual tr x 1 = signal x` | holds | none |
| 1.3 `C₁` onto `G_k` | `p = 2`, `c = T`; `c = 1` | `b = T`: `C₁T = 0 − T = T`; `b = e²` with `e² + e + 1 = 0` in `k` | holds; fails on `G_p` | none |
| 2.4 | `n = 0`; `𝔾_m` with `J = 0` | zero sequences; `C(dlog₁T) = π(1) = 1 ≠ 0` | (Cross) needed | none |
| 2.5 local identity | `n = 1`, `l = 0, 1`; `z = w = 1` | `C₁(z^p w) + (z^p − lz)w = z(πw − lw)`; without the `pc` term, `C(1) = 1` vs `C₁(1) = 0` | holds; term needed | none |
| 2.6 | `X = Y = 0`; `x = 0` | `whistle = dlog₁a`; (5) reads `C₁(dlog₁a) = 0` = (Cart)(8); `shift σ 0 y a = p·a` | consistent | none |
| 3.7(a) grid sign | the README's integral grid | all four squares and `t∘m = 0` hold; `δ_Lδ_bot(1) = [α]`, `δ_topδ_R(1) = [−α]` | sign `−1` confirmed | none |
| 3.8 signs, composition | F-character; `(B,B′,F_X,V_Y)` then `(B′,B,V_X,F_Y)` | `−ψ(basePC x̃) = χ(U.p x̃)`; composite `(V_X∘F_X, V_Y∘F_Y) = (p, p)` by lock composition | consistent | none |
| 3.8(a) hypotheses | `vup x = U.i z` | implies `V x = U.p(U.i z) = 0` and `asOp z = pc(vup x) = 0` | redundant, harmless, as filed | none |
| 3.9 against Spec.lean, Duality.lean | the classes; Calibrated, Compatible, Duality | nine classes in `watch_both`/`test_char` plus five in `duality` = 14; statement matches `Theory` | matches | none |
| 3.9 Checks | zero pair; `u = (T, 1)`; elliptic curve | `HC = 0`, `D = 0`; order sum `1`, `tr = 1/n`; `deg V·deg F = p² = deg[p]` | consistent | none |
| 3.10 locators | Milne III 5.1–9.7, B.4–B.5, II 5.1–5.2; Suzuki; OAI26TCD | printed pages = extraction page − 8 (Milne); arXiv v4 pages (Suzuki); p. 64 | all match | none |
| 3.12(a) test at `p` (headline) | zero pair; `(𝔾_m, 𝔾_m)` | `cap = 0 : 0 → 0`; `𝔾_m` not an abelian scheme; owners' theorems read in the designs | holds as far as owners prove | none |
| 3.12(b) duality (headline) | the group `ℚ`; owners Part I 3.11(e), 3.12(d), 2.8(e) | `ℚ` has no element of prime order and is not `0`; (RE) = torsion section with `dim X ≤ d` | torsion needed, supplied | none |
| SchemeAndStackFoundations §3.9 (addition) | `S = {∞}`, `E = O`; `S = {0, ∞}`; `S = ∅`, `g ≥ 1` | `t^(m−m′−1)dt = −u^(m′−m−1)du`, residue `−[m = m′]`; `(1,1)` pairs to `0`, wrong sign `2`; `0` vs dim `g` | correct; C03 | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11, 1.1 | NeronModelsAndHeights §1.1(a) | yes (its open head) | yes: end maps `ι_e` over every ring, `ι_∞ = ι_0 ∘ invert` | |
| 0.13 | NeronModelsAndHeights §1.1(b) | yes | yes: `ℙ¹`, torus inclusion, ends `0`, `∞` | |
| 0.13, 1.2 | SchemeAndStackFoundations §3.9 | yes (this pull request) | yes | C02 |
| 0.13 | JacobianChallenge §B.2 | yes (main) | yes: residues at rational points, residue theorem, `serreDuality_exists_trace` | |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (its open head) | yes: `A_s`, stalk `A(O^sh)`, pull-back (a)–(c) | |
| 1.2 | SchemeAndStackFoundations §§2.6, 2.10 | yes (main) | yes: `quasiCoherent_topology_comparison` | |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement section | yes (§2.28 at RankGapsOnThickCrosses' head) | yes: `etaleGodement_cohomology` | by title; C01 |
| 1.3 | SchemeAndStackFoundations §2.16 | yes (main) | yes: `curve_Gm_cohomology` | |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion section | yes (§2.28 at DivisorClassesOnSurfacesOverFiniteFieldsPartIII's head) | yes: its case `dim X ≤ d` is (RE) | by title |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes (main) | yes: `O_T ≅ (π_T)_*O` universally | |
| 0.11, 1.1, 2.5, 2.6 | CrystalsAndSyntomicWindowsPartII §1.2(a), (b), (e), Laurent examples | yes (accepted design) | yes: unique tuple, `π`, `δ`, stability | N01 |
| 2.4 | CrystalsAndSyntomicWindowsPartII §1.1(e) | yes | yes: `dlog_D` | |
| 1.2, 1.3, 2.4, 2.5, 3.9, 3.12 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes: Theorem, (Cart) with no class; clauses (6)–(10) | |
| 1.2 | CrystalsAndSyntomicWindowsPartII §2.7 | yes | yes (heading: étale form) | |
| 2.4, 3.12 | CrystalsAndSyntomicWindowsPartII §2.8 | yes | yes: (Cross) for `dV`, (RV) with no class | |
| 2.4, 2.5, 2.6, 3.9, 3.12 | CrystalsAndSyntomicWindowsPartII §3.5(c), (d), (e) | yes | yes: pulse laws; (Pulse) given (Dual), (Rig), (FV), (AS) | |
| 1.1, 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e), (f), (i) | yes | yes: pockets, pocket of a group, compact frame | |
| 1.3 | CrystalsAndSyntomicWindows §1.1(f)(ii) | yes | yes: `x ↦ x − x^p` onto `k` | |
| 2.4, 2.5 | CrystalsAndSyntomicWindows §2.3(h), (i) | yes | yes: `pc`, `ṽ` | |
| 2.4, 3.9, 3.12 | CrystalsAndSyntomicWindows §3.4 | yes | yes: (AS), T2 given AbelianDualityAndLifting §3.5(c) | |
| 1.1, 3.7, 3.9 | AbelianDualityOnTori §§1.1, 1.1(c), (d), 1.2(b), 1.5(b) | yes | yes | |
| 3.9, 3.12 | AbelianDualityOnTori §§1.3(c), (d), 1.4(b), 2.14 | yes | yes: tame and top classes, proofs | |
| 1.2, 2.5, 3.8, 3.9, 3.12 | AbelianDualityOnTori §2.6(a)–(d), §2.7(c) | yes | yes: characters, Splits, locks, assembly | |
| 1.1, 1.2, 3.7–3.12 | AbelianDualityOnTori §2.8(b)–(e) | yes | yes: (e) under (RE) | |
| 3.9 | AbelianDualityOnTori §3.9(a)–(e) | yes | yes: dual pairs projective by its Conventions | |
| 1.2, 3.7–3.12 | AbelianDualityOnTori §3.10(c)–(e), §3.11(a)–(e), §3.12(c), (d) | yes | yes | |
| 1.1, 2.4, 3.9 | AbelianDualityAndLifting §1.1(a), (b), (g) | yes | yes: (a3), dual pairs, tangent modules | |
| 3.9, 3.12 | AbelianDualityAndLifting §§2.3, 2.4 | yes | yes: (Isog), (Dual) | |
| 2.4, 2.6, 3.8, 3.9, 3.12 | AbelianDualityAndLifting §3.5, (a), (b), (b′), (c) | yes | yes | |
| 2.4, 2.6, 3.7, 3.9 | AbelianDualityAndLifting §3.6(a)–(e) | yes | yes: bend existence (c), row extensions (d) | |
| 2.4, 3.9, 3.12 | AbelianDualityAndLiftingPartII §1.2(b), (c), (e) | yes | yes: (UV) over a principal ideal domain | |

- Filed text: one target (board issue 45409) compared part by part, 15 parts (scope, statuses, notation, owned elsewhere, §§1–10, the addition, not in this entry, why it matters); departures: none.
- Source locators checked against the text: 39 (Tate 1968: 4; Milne: 17; Suzuki: 11; OAI26TCD: 1; OAI26lib: Residue, Spec, Duality, Transpose, Steps, EtalePullback).
- Library declarations opened at the pins: 21 (Tau Ceti: `toLaurentSeries`, `coeff_toLaurentSeries`, `contract`, `coeff_contract`, `residueForm`, `residueForm_single_right`, the two regular-local-ring names, `IsStrictlyHenselianLocalRing`, `instIsPrincipalIdealRing`, `subsingleton_cohomology_succ_of_isAffine`, the two Serre-duality names of the addition; Mathlib: `invert`, `invert_apply`, `IsRegularLocalRing`, `smallEtaleTopology`, `isConservative_pointSmallEtale`, `Sheaf.H`, `δ`, `Pseudoelement`).
- Cross-roadmap citations resolved: 31 rows over 11 roadmaps (3 on main, 2 at open heads, 6 accepted designs), the two SchemeAndStackFoundations Layer 2 sections read at the heads that add them.
- Automatic checks, rerun at this head: the gate reports OK; the dependency check reports 156 roadmaps, 1022 edges, 0 problems; the section check reports 0 findings; the supplier-gap check reports 0.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else; `#check @` of all ten declarations matches the README's statements, with no binder lost.
- Supplier addition: §3.9 follows §3.8, no earlier mention of the id; no old line changed; no consumer or reference line added (C03).
- Downstream-use lines are below; ownership against the 151 open heads given was checked by object (album, loom, watches, residue character, logarithmic Cartier sequence): no second owner.

Downstream use: the instance of the duality class (3.9), 9 clauses: `p` prime → given; `h`, good compact frame of `𝔾_m` → AbelianDualityOnTori §1.1(c), (d); trace, calibration → AbelianDualityOnTori §3.9(b); `A`, `D` commutative groups → AbelianDualityAndLifting Conventions, §1.1(a); biextension `B` → AbelianDualityAndLifting §3.6(a); projective dual pair → AbelianDualityAndLifting §1.1(b), AbelianDualityOnTori Conventions; `D(U_p)` finitely generated → hypothesis; `HC^i(A) = 0`, `i ≥ 3` → CrystalsAndSyntomicWindowsPartVI §1.1(e), (f), AbelianDualityOnTori §2.8(e), 3.9(iii); `d` with Splits, compatible → AbelianDualityOnTori §§2.6(b), (d), 3.9(c), 3.10(c).

Downstream use: the duality theorem without class arguments (3.12(b)), 5 clauses beyond those of 3.9: the calibrated rich trace → AbelianDualityOnTori §3.11(e); the test at `ℓ ≠ p` → AbelianDualityOnTori §3.12(d); the test at `p` → 3.12(a); (RE) → SchemeAndStackFoundations Layer 2, torsion section; torsion of `HC^i` → AbelianDualityOnTori §2.8(e).

Downstream use: the test at `p` (3.12(a)), 5 clauses: rich trace → AbelianDualityOnTori §3.10(d); dual pair → AbelianDualityAndLifting §1.1(b); the lock for `p` → 3.8(c), (d), AbelianDualityAndLifting §3.5(a), AbelianDualityOnTori §§2.6(c), 3.10(e); the high clause → 3.8(c), (d); the nine classes → AbelianDualityAndLifting §§2.4, 3.5(b′), 3.5(c), AbelianSchemesAndArithmeticModuli §A0.3, AbelianDualityAndLiftingPartII §1.2(e), CrystalsAndSyntomicWindowsPartII §§2.4, 2.8, 3.5(d), CrystalsAndSyntomicWindows §3.4, 1.2(b).

Overlap check: read CrystalsAndSyntomicWindowsPartIII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII and RankGapsOnThickCrosses (the lists on main and by results are empty); shared objects: the end maps and the torus (owner NeronModelsAndHeights §1.1, cited), the étale sheaf of points (owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, cited), Godement cochains on the small étale site (owner RankGapsOnThickCrosses' addition to SchemeAndStackFoundations Layer 2, cited); nothing owned twice.

Source independence: 39 locators and 6 further prose passages (0.11 route, 1.2 route, 3.9 statement, 3.10(f), two docstrings) compared with 5 sources, none shared beyond forced formulae; largest share OAI26lib, about 32 of about 65 locators; contents compared with OAI26lib's CompactSupportDuality file list: section order forced by the needs lines (1.2 on 1.1; 2.4 on 1.1, 1.2; 2.5 and 2.6 on 2.4; 3.7 on 2.6; 3.8 on 2.5, 3.7; 3.9 on 1.3, 3.8), layers grouped by the roadmap's own subjects; independent.

Research link: 3.9 and 3.12 are the `p`-part of flat duality for abelian schemes over an open curve over a finite field, in the setting of Milne (ADT III, Theorem 9.4, 2006) and Suzuki (Nagoya Math. J. 240, 2020); Milne III, Corollary 9.7 uses that duality for finiteness of `Ш` and Birch–Swinnerton-Dyer for Jacobians. Rests on the README's 3.10 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics: laws, the residue character, the watches and the duality instance are carried by the OpenAI formal library (Duality.lean, Spec.lean, Residue.lean read at 25d68c0), built on arithmetic tensor geometry (OAI26TCD §1.3). Field: arithmetic geometry. No cited author is the pull request's author. Fit: 0.11 is at the pins.

## Not verifiable

- OAI26lib files cited but not opened in this review (Gen, Law, LawEt, PocketLaw, Column, High, WildBr, Trace, Shift, Whistle, Grid, Weave, Loom, Grids, Cotype, Wild, Watch, Lock, EtaleCohomology/QC, Assembly/BirchSwinnertonDyer); the T2 statuses of 1.1(f), 2.5, 2.6, 3.7(b), (d) and 3.8(a) rest on them.
- Six suppliers exist only as accepted designs on the board; their citations were resolved against those designs, which may still renumber a clause.
- Suzuki is cited in its arXiv v4 numbering, as the README says; the published numbering was not compared.

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), p. 297: the source says the definite article twice at the start of part (a); it should be said once; affects nothing.

## For the human reviewers

- none
