# Review of AbelianDualityOnToriPartII (pull request #9800 at 0cf6c37)
**Verdict:** accepted

**Summary.** Accepted. The six Lean statements of residue duality on the torus (0.11) are true over every commutative ring and over `𝔽_p`, none closes with one tactic, and every locator of the sample holds in Tate, Milne, Suzuki, the manuscript and the formal library's files; the supplier addition SchemeAndStackFoundations §3.9 is correct and every supplier citation resolves. The earlier review had no finding; of its three small corrections one is partly repaired (in the description) and two stand, as does its format note, the head being the same. There are four small corrections (one new: the pinned Tau Ceti already proves the exact case of the grid lemma of 3.7(a), which the README does not name) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description says that everything in the README that is not on main is a consumer, but five roadmaps of the family that are neither on main nor in a pull request are suppliers

Raised by the earlier review; partly repaired. The merge-order paragraph now lists RankGapsOnThickCrosses, whose addition to SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) 1.2 needs. The prose sentence still reads "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and the list of open suppliers above the merge order names AbelianDualityAndLifting alone. The Dependencies of every layer (README lines 305, 606, 783, 1171) also rest on AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts II and VI, and AbelianDualityAndLiftingPartII, none of which is on main or in an open pull request; a maintainer reading the sentence would take the pull request to be mergeable once the listed chain has landed.

A sentence that would be right: "Besides the pull requests in the merge order, the README rests on six roadmaps of its family that are not yet in the repository (AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts II and VI, AbelianDualityAndLifting and its Part II); all must land first. FunctionFieldLeadingTermsPartII and FunctionFieldLeadingTermsPartIV are named only as consumers."

## C02 — Three other open pull requests also add a SchemeAndStackFoundations §3.9, each on another subject

Raised by the earlier review; unchanged. At their heads #8224, #8268 and #8864 each add a §3.9 to SchemeAndStackFoundations Layer 3 (at the head of #8864 it is "Surjectivity of Pic along flat monomorphisms"). This pull request adds §3.9 "Completed cohomology with supports of a vector bundle on an affine curve, and its residue duality" and cites it at README lines 117, 254–262, 282, 288, 309, 507, 1239, 1375 and 1410. The second to merge renumbers its addition and its citations.

## C03 — The addition to SchemeAndStackFoundations cites "Tate 1968", which that README's References do not list

Raised by the earlier review; not repaired. The route of the new §3.9 (in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`) cites "Tate 1968, Section 3, Theorem 3 and its Corollary, p. 155" and "Section 4, Theorem 5 and its Corollary, pp. 158–159". Both locators are right (the residue theorem and its corollary stand on p. 155, Theorem 5 on p. 158 and its Corollary on p. 159), but the References of that README have no entry for Tate's paper, so its reader cannot resolve the key. Add one entry there, in that list's form: J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159, with the two locators.

## C04 — The pinned Tau Ceti proves the grid lemma of 3.7(a) when all three rows are exact and `f` is the identity, and the README does not name that declaration

The Scope paragraph says of the grid lemma that it is "stated here, where [its] first use is" (lines 1206–1208), and the needs line of 3.7 (lines 866–868) lists only Mathlib's cochain complexes, connecting maps and pseudo-elements. An implementer would start the diagram chase from nothing, and a reader cannot tell that the sign `−1` of 3.7(a) is the library's. The pinned Tau Ceti has `HomologicalComplex.HomologySequence.δ_comp_δ_eq_neg` (`TauCeti/Algebra/Homology/HomologySequenceLemmas.lean`): for a `3 × 3` diagram of complexes in an abelian category whose rows and columns are all short exact, the connecting map of the third row followed by that of the first column is minus the connecting map of the third column followed by that of the first row. That is 3.7(a) with `D → E → F` short exact, `J = I` and `f = id`, with the same sign: `δ_L ∘ δ_bot = −δ_top ∘ δ_R`.

3.7(a) is more general (its middle row is only a complex with `t ∘ m = 0`, and the lower right corner is reached through `f : I → J`), and the looms need that generality, since the middle row `D.G → W.G → 𝔾_a` of 3.7(c) is not exact; so the statement stays. The smallest change: name the declaration in the needs line of 3.7 and under "From Tau Ceti", and say in one clause in 3.7(a) how the statement differs from it.

## N01 — The *Needs:* lines name the family suppliers, and two SchemeAndStackFoundations Layer 2 sections, without section ids

Raised by the earlier review; unchanged. The *Needs:* lines of 0.11, 1.1–1.3, 2.4–2.6, 3.7–3.9 and 3.12 (for example lines 437–439, 587–589, 673–675) name the six family suppliers only as "the sections … that the Dependencies of this layer list for this section", and lines 547–548 and 1148–1149 cite two sections of SchemeAndStackFoundations Layer 2 by title. The ids are all in the Dependencies paragraphs, and the Conventions say so; once the family's roadmaps and the two Layer 2 additions have their final numbers, the ids could stand on the *Needs:* lines themselves.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11(a) `residueDiff_surjective` | `f ≡ 1`; arbitrary `f` | `a = (Σ_(i≥0) T^i, −Σ_(j>0) T^j)`: `1 − 0` at `i ≥ 0`, `0 − (−1)` at `i < 0`; general: `a_0[i] = f(i)`, `a_∞[j] = −f(−j)` | holds | none |
| 0.11(a) `residueDiff_eq_zero_iff` | `w = T`; `a` with orders `m`, `m′` | `ι(T) = (T, T⁻¹)`: `[i=1] − [−i=−1] = 0`; converse: `a_0[i] = a_∞[−i]` vanish outside `[m, −m′]` | holds both ways | none |
| 0.11(b) pairing and the two Lean statements | `a = (T⁻¹, 0)`, `z = T`; `a = (0, T)`, `z = T` | `(T·T⁻¹)[0] = 1 = diff(−1)`; `0 − (T⁻¹·T)[0] = −1 = 0 − a_∞[1]` | holds; `T^j` a free basis | none |
| 0.11 Check, both ends | form `T^j ↦ 1` | with `a_∞ = 0`: `a_0[−j] = 0` for `j` large; with both ends `diff ≡ 1` | separates the one-end variant | none |
| 0.11(d) `torusResiduePairing_wildEnds` | `a = (T⁻¹, 0)`, `z = T`; general `z` over `𝔽_p` | `⟨(−T⁻¹, 0), T⟩ = −1`; `diff(−p) − diff(−1) = 0 − 1`; both sides `Σ_j z[j](diff(−pj) − diff(−j))` | holds | none |
| 0.11(d) image clause | `a = (1, 0)`; `diff a (0) = 0` | `diff(C₁b)(0) = b_0[0] − b_∞[0] − (b_0[0] − b_∞[0]) = 0 ≠ 1`; `β(pi) = β(i) + d(i)` solves for `i ≠ 0` | holds both ways | none |
| 0.11 Lean, one-tactic probe | `simp` with the definitions, `rfl`, `aesop`, `constructor <;> simp_all` | none of the six closes; the easy inclusion `residueDiff (ι w) = 0` closes by `simp` | not padding | none |
| 0.13(a)–(c) | `a = (0, T)`, `z = T`; `H¹(ℙ¹, j_!O)` | `S·S⁻¹·(−dS/S)`: residue `−1 = diff(−1)`; `(O^h_0 × O^h_∞)/𝔽_p`, countable, against `𝔽_p^ℤ` | agrees with 0.11; proper subgroup | none |
| 1.1 seeds, loci, (f) | `G_p`, `p` any; `Spec G_p[X]`; a field `K` | `πT = 0`, `C₁T = −T`, `π(T^p) = T`; rank `p²` over `p`-th powers; compatibility includes Galois maps, giving `M^G` | conventions pinned; (f) consistent | none |
| 1.2(a) Four, `dlog` not modeled | `G_p`; `G_p[x]/(x^p − x + 1)`; `h(XY) = h(X) + h(Y)` | `(C₁b)[0] = 0`; `C₁(x^p) = x − x^p = 1`; `h_i = 0` (`i ≠ 0`), `h_0 = 2h_0`, yet `dlog₁T = 1` | exact on stalks only; true | none |
| 1.2(d) residue character (headline) | rich `tr`; `tr = 0` | `y`, `py = 0`, `tr y = 1/p`: from `HC²(K)` (`power = p`), from `HC¹(𝔾_a)` (`HC²(𝔾_a) = 0`); zero trace: `signal = 0` | holds; richness needed | none |
| 1.2(e) vector groups (headline) | `m = 0`; `m = 1`, `z = 1` | `HC¹(𝔾_a⁰) = 0`; `dot 1 = id`, `dual tr x 1 = signal tr x` | holds | none |
| 1.3 `C₁` onto `G_k` | `p = 2`, `c = T`; constants | `b = T`: `π(T) − T = −T = T`; `e − e^p = c_0` solvable in `k`; on `G_p`, `(C₁b)[0] = 0` | holds on `G_k`, fails on `G_p` | none |
| 2.4 the two sequences | `n = 0`; `𝔾_m`, `J = 0` | zero sequences; `C(dlog₁T) = π(1) = 1 ≠ 0` | (Cross) needed, as stated | none |
| 2.5 local identity | `n = 1`, `L = M = (l)`; `z = w = 1`, `l = 0` | `π(z^p w) − z^p w + (z^p − lz)w = zπ(w) − lzw`; without the `pc` term `1` against `0` | holds; term needed | none |
| 2.6 shift, whistle | `X = Y = 0`; `x = 0` | `whistle = dlog₁a`; (5) reads `C₁(dlog₁a) = 0`; `shift σ 0 y a = p·a` | consistent with (Cart)(8) | none |
| 3.7(a) grid sign | the README's integral grid, recomputed | `δ_bot(1) = [γ̄]`, `δ_L[γ̄] = [α]`; `δ_R(1) = [β̄₁]`, `dβ₁ = −β₂ = a(−α)`, so `δ_top = [−α]` | sign `−1`; equals the pinned lemma's | C04 |
| 3.8 signs and locks | F-character; V-watch; composite | `−ψ(basePC x̃) = χ(U.p x̃)`; `HC²(V)` onto as `HC²(𝔾_a^n) = HC³(𝔾_a^n) = 0`; `(V∘F, V∘F) = (p, p)` | consistent | none |
| 3.9 against the library's statement | classes of `watch_both`, `test_char`, `duality`; `Theory` | nine classes before the test at `p` plus five = 14; calibrated trace, `Splits`, compatibility, `HC^i = 0` for `i ≥ 3` | matches | none |
| 3.9 Checks | `u = (T, 1)`; the global unit `T` | order sum `1`, `tr = 1/n`; `ι(T) = (T, T⁻¹)`: `1 + (−1) = 0` | consistent | none |
| 3.10 locators | Milne III 5.1–9.7, B.4–B.5, II 5.1–5.2; Suzuki; the manuscript | Milne: printed page = file page − 8 at every locator; Suzuki v4 pages 3, 40, 41, 61, 65, 67, 69, 72, 73; p. 64 | all match | none |
| 3.12(a) test at `p` (headline) | zero pair; `(𝔾_m, 𝔾_m)` | `cap = 0 : 0 → 0`; not a dual pair; owners' theorems read: (Cart), (RV) with no class, (Pulse) given four | holds as far as the owners prove | none |
| 3.12(b) duality (headline) | the group `ℚ`; (RE) at `d = 1`, `d = 0` | `ℚ` has no element of prime order, is not `0`; `ℚ`-sheaves: `H^i = 0` above the dimension, torsion sheaves give torsion | torsion needed, supplied | none |
| SchemeAndStackFoundations §3.9 (addition) | `S = {∞}`; `S = {0, ∞}`; `S = ∅`; the limit | `−u^(m′−m−1)du`: residue `−[m = m′]`; `(1,1)` pairs to `1 − 1 = 0`; `0` against dimension `g`; Cauchy lifts as `Γ ∩ V_n = 0` | correct | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11, 1.1 | NeronModelsAndHeights §1.1(a) | yes (its open head) | yes: `ι_e` over every ring, `ι_∞ = ι_0 ∘ invert` | |
| 0.13 | NeronModelsAndHeights §1.1(b) | yes | heading names the line, its torus and ends; clause not reread | |
| 0.13, 1.2 | SchemeAndStackFoundations §3.9 | yes (this pull request) | yes | C02 |
| 0.13 | JacobianChallenge §B.2 | yes (main) | yes: residues at rational points, the residue theorem, Serre duality through the trace | |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (its open head) | yes: `A_s`, stalk `A(O^sh)`, functoriality, pull-back | |
| 1.2 | SchemeAndStackFoundations §§2.6, 2.10 | yes (main) | yes: `quasiCoherent_topology_comparison`; the affine vanishing | |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement section | yes (§2.28 at RankGapsOnThickCrosses' head) | yes: the Godement cochains compute `H^q(X, F)` | by title; N01 |
| 1.3 | SchemeAndStackFoundations §2.16 | yes (main) | yes: `curve_Gm_cohomology` | |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion section | yes (§2.28 at DivisorClassesOnSurfacesOverFiniteFieldsPartIII's head) | yes: torsion for `i > d`; (RE) is its case with no point above `d` | by title; N01 |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes (main) | yes: `O_T ≅ (π_T)_*O` for every `T → S` | |
| 0.11, 1.1, 2.5, 2.6 | CrystalsAndSyntomicWindowsPartII §1.2(a), (b), (e), Laurent examples | yes (accepted design) | yes for (a), (b): unique tuple, `π(x^p y) = xπ(y)`, `δ^(p−1)x = x − (πx)^p`; (e) by its place only | N01 |
| 1.2, 1.3, 2.4, 2.5, 3.9, 3.12 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes: clauses (1)–(10), (Cross), the Theorem with no class | |
| 1.2, 2.4, 3.12 | CrystalsAndSyntomicWindowsPartII §§2.7, 2.8 | yes | 2.8 yes: (RV) for every ring with `p = 0`, no class; 2.7 by its heading | |
| 2.4, 2.5, 2.6, 3.9, 3.12 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 3.5(c)–(e) | yes | yes: pulse structure; (Pulse) given (Dual), (Rig), (FV), (AS); (RV) | 1.1(e) by its heading |
| 1.1, 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e), (f), (i) | yes | yes: pockets, the pocket of a group, the compact frame | |
| 1.3 | CrystalsAndSyntomicWindows §1.1(f)(ii) | yes | yes: `x ↦ x − φ^d(x)` onto `k` | |
| 2.4, 2.5 | CrystalsAndSyntomicWindows §2.3(h), (i) | yes | yes: `pc`; the lift of Verschiebung | |
| 2.4, 3.9, 3.12 | CrystalsAndSyntomicWindows §3.4 | yes | yes: (1)–(3), given the degree of Verschiebung | |
| 1.1, 3.7, 3.9 | AbelianDualityOnTori §§1.1, 1.1(c), (d), 1.2(b), 1.5(b) | yes | yes: pockets, frames, specialization maps, `K[T, T⁻¹]` principal | |
| 3.9, 3.12 | AbelianDualityOnTori §§1.3(c), (d), 1.4(b), 2.14 | yes | yes: tame class and its proof, top class and its proof | |
| 1.2, 2.5, 3.8, 3.9, 3.12 | AbelianDualityOnTori §§2.6(a)–(d), 2.7(c) | yes | yes: factoring of characters, `Splits`, lock criterion, assembly, additivity of `C` | |
| 1.1, 1.2, 3.7–3.12 | AbelianDualityOnTori §2.8(b)–(e) | yes | yes; (e) under (RE) | |
| 3.9 | AbelianDualityOnTori §3.9(a)–(e) | yes | yes; dual pairs projective by its Conventions | |
| 1.2, 3.7–3.12 | AbelianDualityOnTori §§3.10(c)–(e), 3.11(a)–(e), 3.12(c), (d) | yes | yes: `cap`, bends, rich traces, watches; 3.11(e) and 3.12(d) with no class | |
| 1.1, 2.4, 3.9 | AbelianDualityAndLifting §1.1(a), (b), (g) | yes (accepted package) | (a3) read; (b), (g) by their place | |
| 3.9, 3.12 | AbelianDualityAndLifting §§2.3, 2.4 | yes | headings only | |
| 2.4, 2.6, 3.8, 3.9, 3.12 | AbelianDualityAndLifting §3.5, (a), (b), (b′), (c) | yes | yes: adjunction over every base with `p = 0`, the degree | |
| 2.4, 2.6, 3.7, 3.9 | AbelianDualityAndLifting §3.6(a)–(e) | yes | yes: frames, bends, classes, row extensions, criteria | |
| 2.4, 3.9, 3.12 | AbelianDualityAndLiftingPartII §1.2(b), (c), (e) | yes | yes: (UV) over a principal ideal domain, no class | |

- Filed text: one target (board issue 45409) compared part by part, 15 parts (scope, statuses, notation, owned elsewhere, §§1–10, the addition, not in this entry, why it matters); departures: none (the site, the home of (RE) and the place of the addition follow the texts to the names they have now, as the earlier reports record).
- Source locators checked against the text: 32 printed (Tate 1968: 4; Milne: 16; Suzuki: 11; the manuscript: 1) and 25 files of the formal library at commit 25d68c0 (15 read whole, 4 in part, 6 by their declarations).
- Library declarations opened at the pins: 23 (Tau Ceti: `toLaurentSeries`, `coeff_toLaurentSeries`, `contract`, `coeff_contract`, `residueForm`, `residueForm_single_right`, the two regular-local-ring names, `IsStrictlyHenselianLocalRing`, `instIsPrincipalIdealRing`, `subsingleton_cohomology_succ_of_isAffine`, the two Serre-duality names of the addition, `δ_comp_δ_eq_neg`; Mathlib: `invert`, `invert_apply`, `IsRegularLocalRing`, `smallEtaleTopology`, `isConservative_pointSmallEtale`, `Sheaf.H`, `Pseudoelement`, the connecting map `δ`).
- Cross-roadmap citations resolved: 29 rows over 11 roadmaps (3 on main, 2 at open heads, 1 accepted package and 5 accepted designs on the board), the two Layer 2 sections read at the heads that add them; EtaleCohomologyFoundations §F.2.5 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 exist on main.
- Automatic checks, rerun at this head: all pass; the dependency check reports 157 roadmaps, 1031 edges, 0 problems, no UPWARD or CYCLE line; the section check reports 0 findings; no supplier gap.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else; `#check @` of the ten declarations matches the README's statements, no binder lost.
- Supplier addition: §3.9 follows §3.8 at the end of Layer 3, in the layer's form, with its needs line and no record line; no old line changed; no reference line added (C03). Ownership searched by object over the open heads and main (residue duality on the torus, completed cohomology with supports, albums, looms, the grid lemma, the specialization criterion): no second owner in a roadmap; the pinned library has the exact case of the grid lemma (C04).
- Pull request text: the title and the summary block agree with the head (3.12(b), the end goal and the chain as the README's Summary gives them); one sentence of the prose does not (C01).

Downstream use: the instance of the duality class (3.9), 9 clauses: `p` prime → given; `h`, good compact frame of `𝔾_m` → AbelianDualityOnTori §1.1(c), (d); trace, calibration → AbelianDualityOnTori §3.9(b); `A`, `D` commutative groups → AbelianDualityAndLifting Conventions, §1.1(a); biextension `B` → AbelianDualityAndLifting §3.6(a); projective dual pair → AbelianDualityAndLifting §1.1(b), AbelianDualityOnTori Conventions; `D(U_p)` finitely generated → hypothesis; `HC^i(A) = 0`, `i ≥ 3` → CrystalsAndSyntomicWindowsPartVI §1.1(e), (f), AbelianDualityOnTori §§2.8(e), 3.9(d); `d` with `Splits`, compatible → AbelianDualityOnTori §§2.6(b), (d), 3.9(c), 3.10(c).

Downstream use: the duality theorem without class arguments (3.12(b)), the statement FunctionFieldLeadingTermsPartII's design cites, 5 clauses beyond those of 3.9: the calibrated rich trace → AbelianDualityOnTori §3.11(e); the test at `ℓ ≠ p` → AbelianDualityOnTori §3.12(d); the test at `p` → 3.12(a); (RE) → SchemeAndStackFoundations Layer 2, torsion section; torsion of `HC^i` → AbelianDualityOnTori §2.8(e).

Downstream use: the test at `p` (3.12(a)), 5 clauses: rich trace → AbelianDualityOnTori §3.10(d); dual pair → AbelianDualityAndLifting §1.1(b); the lock for `p` → 3.8(c), (d), AbelianDualityAndLifting §3.5(a), AbelianDualityOnTori §§2.6(c), 3.10(e); the high clause → 3.8(c), (d); the nine classes → AbelianDualityAndLifting §§2.4, 3.5(b′), 3.5(c), AbelianSchemesAndArithmeticModuli §A0.3, AbelianDualityAndLiftingPartII §1.2(e), CrystalsAndSyntomicWindowsPartII §§2.4, 2.8, 3.5(d), CrystalsAndSyntomicWindows §3.4, 1.2(b). In Lean: 0.11 is stated; the three statements above need pockets, biextensions and universal vector extensions, which neither pinned library has, as the module docstring says.

Overlap check: read CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII and DivisorClassesOnSurfacesOverFiniteFieldsPartII (the lists on main and by results are empty); shared objects: the end maps and the torus (owner NeronModelsAndHeights §1.1, cited), the étale sheaf of points (owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, cited), the torsion section of SchemeAndStackFoundations Layer 2 (owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII's addition, cited); nothing owned twice.

Source independence: 32 printed locators, 25 library files and 6 further prose passages (the 0.11 route, the 1.2(d) route, the 3.9 statement, 3.10(d), 3.10(f), the module docstring) compared with 5 sources, none shared beyond forced formulae; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: section order forced by the needs lines (1.2 on 1.1; 2.4 on 1.1, 1.2; 2.5, 2.6 on 2.4; 3.7 on 2.6; 3.8 on 2.5, 3.7; 3.9 on 1.3, 3.8), layers by the roadmap's own subjects, Layer 0 and 3.12 its own; independent.

Research link: 3.9 and 3.12 are the `p`-part of flat duality for abelian schemes over an open curve over a finite field, in the setting of Milne (ADT III, Theorem 9.4, 2006) and Suzuki (2020); Milne III, Corollary 9.7 uses that duality for finiteness of `Ш` and Birch–Swinnerton-Dyer for Jacobians. Rests on the README's 3.10 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics: laws, the residue character, the watches and the duality instance are carried by the OpenAI formal library (Duality.lean, Spec.lean, Residue.lean read at 25d68c0), built on arithmetic tensor geometry (OAI26TCD §1.3). Field: arithmetic geometry. No cited author is the pull request's author. Fit: 0.11 is at the pins.

## Not verifiable

- OAI26lib, CSD/Law.lean was not opened, and Gen, LawEt, PocketLaw, Grids, Weave and Lock were read only by their declarations; the T2 status of 1.1(f) and of 3.7(b), (d) rests on them.
- Six suppliers exist only on the board (five accepted designs, one accepted package); their citations were resolved against those texts, which may still renumber a clause.
- Suzuki is cited in its arXiv v4 numbering, as the README says; the published numbering was not compared.
- The deep class statements that 3.12 takes from their owners ((Cart), (Pulse), (AS), (UV), (Dual), the trace and the step away from `p`) were read as statements with their statuses, not checked as proofs.

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), p. 297: the source says the definite article twice at the start of part (a); it should be said once; affects nothing.

## For the human reviewers

- none
