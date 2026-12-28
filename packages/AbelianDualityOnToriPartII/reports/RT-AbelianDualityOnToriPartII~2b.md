<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8145501473 -->
Red team round 2 pass b (claude) of 7c898cb

Verdict: accepted

**Source independence:** 8 passages compared by hand with 3 sources (tate1968: Theorems 2, 3 and 5 with their Corollaries against 0.13, the contract of JacobianChallenge and the added unit; MilneADT: III, Theorem 9.4 and Corollary 9.5 against 3.10(d); OAI26lib: the outline and the four statements of its file Duality.lean against the Summary, the opening of Layer 3 and 3.9), and the whole of the README, the Lean file and the unit compared mechanically with the five cached texts for common runs of eight words: none shared beyond titles of cited works, a list of class names and the phrase naming the rational Tate module of the maximal divisible part; largest share OAI26lib, 27 files in 28 of about 70 locators; contents compared with the outline at the head of that file (the library is a folder of files with no table of contents): independent, the outline running pairing, trace, lock, step away from `p`, steps, laws, residue, transposition, grids, cotype, watches, the roadmap running 0.11, 1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9 as its needs lines force. Of OAI26lib only Duality.lean was readable in this pass.

**Research link:** The duality theorem is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), which OAI26TCD §13.2.1 uses toward the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on README 3.10 and on Milne III 9.4–9.7, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality instance are carried by the unrefereed library of github.com/openai/math (its Duality.lean read). Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read); Tate, Ann. Sci. ENS 1 (1968), read; lowest rung 0.11 is at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every correction and note of round 1 that its repair applied is in the text at
this head, and no repair introduced an error (each new sentence was recomputed, below). The full pass was
run again on the README, the ten Lean declarations and the unit added to SchemeAndStackFoundations: no
statement was found false, no supplier citation fails, the filed text is carried. Accepted; two small
corrections and one format note, none blocking.

Source independence: 8 passages compared by hand with 3 sources (tate1968: Theorems 2, 3 and 5 with their Corollaries against 0.13, the contract of JacobianChallenge and the added unit; MilneADT: III, Theorem 9.4 and Corollary 9.5 against 3.10(d); OAI26lib: the outline and the four statements of its file Duality.lean against the Summary, the opening of Layer 3 and 3.9), and the whole of the README, the Lean file and the unit compared mechanically with the five cached texts for common runs of eight words: none shared beyond titles of cited works, a list of class names and the phrase naming the rational Tate module of the maximal divisible part; largest share OAI26lib, 27 files in 28 of about 70 locators; contents compared with the outline at the head of that file (the library is a folder of files with no table of contents): independent, the outline running pairing, trace, lock, step away from `p`, steps, laws, residue, transposition, grids, cotype, watches, the roadmap running 0.11, 1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9 as its needs lines force. Of OAI26lib only Duality.lean was readable in this pass.

Research link: The duality theorem is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), which OAI26TCD §13.2.1 uses toward the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on README 3.10 and on Milne III 9.4–9.7, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality instance are carried by the unrefereed library of github.com/openai/math (its Duality.lean read). Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read); Tate, Ann. Sci. ENS 1 (1968), read; lowest rung 0.11 is at the pins.

## Round 1, finding by finding

Neither pass of round 1 raised a finding; its small corrections and notes, as the repair settled them:

| round-1 remark | state at this head | witness |
|---|---|---|
| a/C01, 3.8 rests on 2.6 | repaired | needs line of 3.8: "§§1.2, 2.4, 2.5, 2.6 and 3.7"; Dependencies of Layer 3: "3.8 uses 1.2, 2.4, 2.5, 2.6, 3.7, …". 2.6 needs only §§1.1 and 2.4, so no cycle; the section check reports 0 findings |
| b/C01, why `π` is the same at both ends | repaired | after 0.11(d): "for either basis `(πb)^p` is the part of `b` whose exponents are divisible by `p`; over `𝔽_p`, where the `p`-th root is the identity, this gives `(πb)[j] = b[pj]`". Recomputed: over `𝔽_4 = 𝔽_2(β)`, `b = βT² + T`: for the basis `T`, `b = (β²T)²·T⁰ + 1²·T¹`; for `T⁻¹`, `T = T²·(T⁻¹)¹`; both give `πb = β²T` and `(πb)² = βT²`, the even part |
| a/C03, the two pointers of the filed Addition | repaired | paragraph after the route of 0.13 names EtaleCohomologyFoundations §F.2.5 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1; both headings exist on main. Its computation recomputed: `0 → 𝔽_p → O^h_0 × O^h_∞ → H¹(ℙ¹, j_!O) → H¹(ℙ¹, O) = 0`, with `H⁰(j_!O) = 0`; the map to `(K^h_0 × K^h_∞)/ι(G_p)` has kernel the Laurent polynomials regular at both ends, the constants, and is onto after subtracting the principal parts in `T⁻¹𝔽_p[T⁻¹]` and `T𝔽_p[T]`; the `K^h_v` are countable and `(L_p × L_p)/ι(G_p) ≅ 𝔽_p^ℤ` is not. §F.2.5 takes `RΓ_c` "on its torsion domain", which the `𝔽_p`-module sheaf `O` is in |
| a/N02 and b/N01, the needs line of 3.10 | repaired | "*Needs:* nothing beyond the libraries." |
| b/N02, clauses used by Checks only | repaired | Dependencies of Layer 3: "AbelianDualityAndLifting §3.5(a) (for a Check only)" for 3.8 and "AbelianDualityOnTori §3.11(a) (for a Check only)" for 3.9; both clauses read: `V_c ∘ F_c = [pⁿ]_G` for `G` smooth; "Moreover `n·cup_n(x) = 0`" |
| b/N03, the year of Suzuki's article | repaired | `sources.toml`, entry `Suz20`: `year = 2020` |
| a/C02 and b/C02, other adders of §3.9 | a remark, no edit owed | Layer 3 of SchemeAndStackFoundations on main still ends at §3.8; see N01 |
| a/N01, ids on the needs lines | not applied, reason holds | the seven family suppliers are still designs on the board with no folder in the roadmap repository |
| a/N03, a reference entry for Tate in the supplier | not applicable to a board package, reason holds | the unit cites Tate only with locators this README gives |
| b/N04, stating 3.7(a) in the Lean file | declined by the author, within the offer | 3.7(a) is not a headline of the Summary |
| b's question on `Y` smooth | answered in the text | Setting of Layers 2 and 3: "for `Y` smooth, `V : Y′ → Y`; the statements that use `V` on `Y` or its tangent map `J` (2.4(b), and `cLaw` wherever it occurs) take `Y` smooth". Checked against the uses: (Cart)(4) of CrystalsAndSyntomicWindowsPartII §2.4 asks `A` smooth, and 2.4(b) has a dual pair; 3.8(d) uses neither `J` nor `V_Y` (its route: 2.4(a), the kernel of `u` by (Cart)(2), `loomV`, `pcLaw`) |

No repair introduced a new error.

## C01 — Section 2.4 uses the album `column n` of 1.2(e), and its needs line lists only §1.1

A reader who builds 2.4 from its needs line ("§1.1; and the sections of …", after the Status of 2.4) and
from the sentence "2.4 uses 1.1, …" in the Dependencies of Layer 2 does not learn where the source and
target of three of its laws are defined: `vector : column n → U.E`, `pcLaw : U.E → column n` and
`cLaw : column n → column n` are laws to and from the album `column n`, which is defined in 1.2(e) ("let
`column m` be the album of the vector group `𝔾_a^m` with `val(s) = R^m`") and nowhere in 1.1; the second
Check of 2.4 also compares with the Four of 1.2(a). The order of sections is unaffected: 1.2 needs only
§§0.11 and 1.1 and precedes 2.4, and 2.5 and 2.6, which need 2.4, already come after 1.2. Add §1.2 to the
needs line of 2.4 ("§§1.1 and 1.2") and to the sentence "2.4 uses 1.1, …" of the Dependencies.

## C02 — The route of 1.1(f) applies "a regular local ring is a domain" to a ring whose regularity it does not derive

In 1.1(f) the hypothesis is that every local ring of `X` is regular, and the route says "`O_x` is a
regular local ring, hence a domain (Tau Ceti `TauCeti.IsRegularLocalRing.isDomain`)", where `O_x` is the
strictly henselian local ring at a geometric point, not a local ring of `X`. The step is true and the
pinned Tau Ceti has it: `TauCeti.StrictHenselization.isRegularLocalRing`, in
`TauCeti/RingTheory/RegularLocalRing/StrictHenselization.lean`, says that the strict henselisation of a
regular local ring is regular. An implementer reading the route as written looks for regularity of `O_x`
among the hypotheses and does not find it. Name that declaration in the route ("`O_x`, the strict
henselisation of a regular local ring, is regular (Tau Ceti
`TauCeti.StrictHenselization.isRegularLocalRing`), hence a domain") and on the needs line of 1.1.

## N01 — The id §3.9 of SchemeAndStackFoundations is still taken by other open additions

Three open pull requests of the roadmap repository and three other board packages add a §3.9 to Layer 3
of SchemeAndStackFoundations with other subjects (at one open head it is "Surjectivity of Pic along flat
monomorphisms"); main still ends at §3.8, so the id is the right one today. The second to merge renumbers
its addition and its citations.

## Headline theorems and the acceptance test

Headlines of the Summary: (1) residue duality on the torus (0.11), stated by six theorems on three
definitions with real bodies; (2) the residue character (1.2(d), (e)); (3) the test at `p` (3.12(a)) with
the two watches (3.8); (4) the duality theorem (3.9, 3.12(b)). The module docstring names (2)–(4) as not
statable with what each lacks. Nothing is padding: none of the six theorems follows from the pinned
library by one lemma or restates a definition.

| declaration | context | elaborated binders | README | values computed | result |
|---|---|---|---|---|---|
| `torusEnds` | `(R : Type*) [CommRing R]` | `R`, `CommRing R`, `z` | 0.11, `ι` | `ι(T) = (T, T⁻¹)` (`invert_T`, `toLaurentSeries_T`) | agrees |
| `residueDiff` | same | `R`, inst, `a`, `i` | `a_0[i] − a_∞[−i]` | `(T, T⁻¹) ↦ [i = 1] − [−i = −1] = 0` | agrees |
| `torusResiduePairing` | same | `R`, inst, `a`, `z` | `(ι_0 z·a_0)[0] − (ι_∞ z·a_∞)[0]` | at `z = T^j`: `a_0[−j] − a_∞[j] = diff a (−j)`; `⟨ι(1), 1⟩ = 0` | agrees |
| `residueDiff_surjective` | same | `R`, inst | 0.11(a) | `a_0 = Σ_(i≥0) f(i)T^i`, `a_∞ = −Σ_(j>0) f(−j)T^j`: `diff = f` on both half lines; zero ring trivial | true |
| `residueDiff_eq_zero_iff` | same | `R`, inst, `a` | 0.11(a) | `diff(ι w) = w[i] − w[i]`; conversely the common coefficients are bounded on both sides | true |
| `exists_torusResiduePairing_eq` | same | `R`, inst, `φ` | 0.11(b) | choose `diff a (−j) = φ(T^j)`; both sides linear, equal on the basis `T^j` | true |
| `torusResiduePairing_eq_zero_iff` | same | `R`, inst, `a` | 0.11(b) | vanishing on all `T^j` is `diff a = 0` | true |
| `wildEnds` | `(p : ℕ) [Fact p.Prime]` | `p`, `hp`, `a` | `C₁ = π − 1` at both ends | `coeff_contract`: `(contract d f r)[k] = f[d·k + r]`; at `d = p`, `r = 0`, `(πb)[k] = b[pk]` | agrees |
| `torusResiduePairing_wildEnds` | same | `p`, `hp`, `a`, `z` | 0.11(d) | at `z = T^j`: `diff a (−pj) − diff a (−j)` on both sides; `z ↦ z^p − z` is `𝔽_p`-linear; `a = (T⁻¹, 0)`, `z = T`: `−1 = 0 − 1`, also at `p = 2` | true |
| `exists_wildEnds_eq_add_torusEnds_iff` | same | `p`, `hp`, `a` | 0.11(d) | `diff(C₁ b)(0) = 0`; conversely `b(pi) = b(i) + diff a (i)`, `b(m) = 0` for `p ∤ m`, consistent at `i = 0` exactly when `diff a (0) = 0`; `(1, 0)` is excluded | true |

No binder is lost (the elaborated types were compared; no Lean was run in this pass). No `set_option`, no
`lemma`, no sorry'd data.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.11(a)–(d) | as in the table above; `R = 0`; `p = 2` | as above | true | none |
| 0.13(a)–(c) | `a = (0, T)`, `z = T`; kernel of `z ↦ z^p − z` | residue of `S·S⁻¹·(−dS/S)` is `−1 = a_0[−1] − a_∞[1]`; `z[pj] = z[j]` forces `z ∈ 𝔽_p`; over a field the image of a transpose is the annihilator of the kernel | true | none |
| 0.13, the paragraph on `H¹(ℙ¹, j_!O)` | the sequence of `j_!`; countability | see the round-1 table | true | none |
| 1.1(d), Check | `Spec G_p[X]` at a closed and at the generic geometric point | both strict local rings have rank `p²` over their `p`-th powers | not a locus | none |
| 1.1(f) | generisation and specialisation of the agreement set; the doubled point | stable both ways, so a union of irreducible components with complement one, both closed in a locally noetherian scheme; a nonzero element of the domain `O_x` acts injectively on the flat nonzero `O_y` | true | C02 |
| 1.2(a), (b) | `G_p`; `G_p[x]/(x^p − x + 1)`; `i = 2` | `(C₁b)[0] = 0`; `C₁(x^p) = x − x^p = 1`; `HC²(𝔾_a)` between `H¹` of two fields and `H²` of an affine scheme | true | none |
| 1.2(d), (e) | rich and zero trace; `m = 0` | `y` with `py = 0`, `tr y = 1/p` lifts to `HC²(K)` (kernel of `p` on `HC³(𝔾_m)`) and to `HC¹(𝔾_a)` (`HC²(𝔾_a) = 0`); zero trace gives `signal = 0`; `Hom(⊕_ℤ 𝔽_p, ℚ/ℤ) = 𝔽_p^ℤ` matches 0.11(a) | true | none |
| 1.3 and the Example of Layer 1 | `p = 2`, `c = T`; `G_k^×  = k^×T^ℤ` | `b = T`, `C₁(T) = −T = T`; kernel of `dlog₁` is `{cT^n : p ∣ n}`, the `p`-th powers; kernel of `C₁` on `G_k` is `𝔽_p`, the image of `dlog₁` | true | none |
| 2.4 | `n = 0`; (Cart)(4) against the Setting | zero groups; (4) asks `A` smooth, supplied by the dual pair | true | C01 |
| 2.5 | `(M z)·w = z·(Mᵗ w)`; `n = 1`, `z = w = 1`, `l = 0` | `z π(w) − z^(p) w + z^(p) w − z L(w) = z·C(w)` with `L = Mᵗ`, which is (pc on vectors) as CrystalsAndSyntomicWindowsPartII §3.5(c) states it; without the `pc` term `1 ≠ 0` | true | none |
| 2.6(b) | (4) into (5); (4) into (2) | `C₁(dlog₁ a − z^(p)·u) = z^(p)·u − z·π(u)` against `pc(U.i z)·u = z^(p)·u − z·L(u)`: equal exactly by `C(u y) = 0`, (Cart)(3); `dlog₁(a^p) − z^(p)·u(F y) = 0 − 0` | consistent | none |
| 3.7(a) | the chase, redone | `∂x_B = a(−x_A)`, `δ_R(f x) = [b x_B]`, `δ_top[b x_B] = [−x_A]` | sign `−1` | none |
| 3.7(c), (d) | the five conditions for the grid; `loomF`, `loomV` | edge of the shuttle, edge of `read` with `dlog`, projection, defect with `a ∘ b = l`, ends; `loomV`: the base of `shuttleV` at `vup x` is `B′` at `(F V x, y)`, the target of `shift` | true | none |
| 3.8 | the lock criterion; both characters; both (high) clauses; composition | `m = m₀ + m₁`; F-character `−(−χ(U.p x̃))`, V-character `−ψ(u y) = χ(y)`; `HC^(i−1)(K)` between `HC^(i−2)` and `HC^(i−1)` of `𝔾_a^n`, zero for `i ≥ 4`; `(B, B′, F_X, V_Y)` then `(B′, B, V_X, F_Y)` gives `(V∘F, V∘F)` | true | none |
| 3.9 | direction of the bend against AbelianDualityAndLifting §3.6(b), (c) and §3.5(b); count of classes | a bend of `B′` to `B` over `(V, F)` is `(1 × F)^*B′ → (V × 1)^*B`, whose class identity is the second identity of (FV); 9 + 5 instance arguments in the library's file, 14 | true | none |
| 3.12 | `𝔾_m`; `ℚ`; the status of each class at its owner | not a dual pair; torsion needed; (Pulse) "given (Dual), (Rig), (FV) and (AS)", (RV) by §2.8 "with no class argument", (UV) "no class argument is used", (AS) T2 given the degree of Verschiebung, as the Status and the contract say | true as stated | none |
| unit §3.9 (i) | `ℙ¹`, `S = {∞}`; the inverse limit | `k((1/t))/k[t]`; kernel of the map to the limit is the closure of `Γ(U, E)` modulo it, zero; onto by a Cauchy sequence in the complete sum | true | none |
| unit §3.9 (ii), (iii) | `ω₀ = dt` at `∞`; `S = {0, ∞}`; `S = ∅`; an inseparable point of a smooth curve | `−u^(m′−m−1) du`, residue `−1` iff `m′ = m`; `(1, 1)` pairs to `0`; dimension `g`; the point `t^p = s` of `𝔸¹` over `𝔽_p(s)` shows the inseparable clause is not empty | true | none |

Checks evaluated: 44 of the README and 4 of the unit; none false, none vacuous.

## Supplier citations

Read at: the family's suppliers in their accepted designs on the board's main branch; SchemeAndStackFoundations,
JacobianChallenge, AbelianSchemesAndArithmeticModuli, EtaleCohomologyFoundations and
AutomorphicLFunctionsAndLocalFactors on main; DivisorClassesOnSurfacesOverFiniteFieldsPartIII and
RankGapsOnThickCrosses at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1(a); CrystalsAndSyntomicWindowsPartII §1.2(a) | yes | yes | not reopened beyond the headings; unchanged since round 1 |
| 0.13 | SchemeAndStackFoundations Layer 3 (the unit of this package, §3.9) | yes, in the package | yes | N01 |
| 0.13 | JacobianChallenge §B.2 | yes | yes | residue at a point of separable residue field as `Tr` of the coefficient of `t⁻¹`, Tate's Theorem 2 at rational points; the residue theorem |
| 0.13 (prose) | EtaleCohomologyFoundations §F.2.5; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | compared only |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | heading "The étale sheaf of a commutative group scheme …" |
| 1.1 | AbelianDualityOnTori §§1.1, 1.2(b), 1.5(b), 2.8(c) | yes | yes | 2.8(c): `endPair` onto when `H¹(U_p, A_id) = 0` |
| 1.2 | SchemeAndStackFoundations §§2.6 and 2.10; Layer 2 (Godement cochains) | yes; the last at the head of RankGapsOnThickCrosses | yes | cited by title |
| 1.2 | CrystalsAndSyntomicWindowsPartII §§2.4 and 2.7 | yes | yes | clauses (6)–(10) as cited; "(Cart) holds" |
| 1.2 | AbelianDualityOnTori §§2.6(a), 2.7(c), 2.8(b)–(d), 3.10(d) | yes | yes | 2.6(a): a character killed by `n` is `frac_n ∘ g` |
| 1.3 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, a smooth curve, not asked proper |
| 1.3 | AbelianDualityOnTori §3.11(b) | yes | yes | (W_p), "AbelianDualityOnToriPartII states it as a section of its own" |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.4, 2.8, 3.5(c), 3.5(e) | yes | yes | (4) asks smoothness; §2.8 for every smooth commutative group |
| 2.4 | AbelianDualityAndLifting §§3.5(a), 3.5(c), 3.6(a); AbelianDualityAndLiftingPartII §§1.2(b), (c) | yes | yes | |
| 2.5 | CrystalsAndSyntomicWindowsPartII §3.5(c) | yes | yes | (pc on vectors): `pc(i w)·coord_t(v) = w^(p)·coord_t(v) − w·coord_s(dV v)` |
| 2.6 | AbelianDualityAndLifting §§3.5, 3.6(a), 3.6(b) | yes | yes | a bend over `(f, g)` is `(1 × g)^*B → (f × 1)^*C`; vanishing on the axes |
| 3.7 | AbelianDualityOnTori §§1.1, 2.8(b), 3.10(c); AbelianDualityAndLifting §3.6(d) | yes | yes | |
| 3.8 | AbelianDualityOnTori §§2.6(a), 2.6(c), 2.8(b), 2.8(d), 3.10(c), 3.10(e); AbelianDualityAndLifting §3.5(a) | yes | yes | the three-condition criterion, with its proof |
| 3.9 | AbelianDualityOnTori §§2.6(b), (d), 2.8(e), 3.9(b)–(e), 3.10(c), (e), 3.11(a), (c), (d), 3.12(c) and its Conventions | yes | yes | its dual pairs are projective by its Conventions, as 3.9 says |
| 3.9 | AbelianDualityAndLifting §§3.5(a)–(c), 3.6(c); AbelianDualityAndLiftingPartII §1.2(e); CrystalsAndSyntomicWindows §3.4; CrystalsAndSyntomicWindowsPartII §§3.5(d), (e) | yes | yes | §3.4 is T2 given the degree class |
| 3.12 | SchemeAndStackFoundations Layer 2 (torsion above the non-torsion locus) | yes, at the head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | cited by title |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3; AbelianDualityOnTori §§3.11(e), 3.12(d) | yes | yes | (e) and (d) carry no class |
| SchemeAndStackFoundations 3.9 | JacobianChallenge §B.2 | yes | yes | the unit this package adds: B.2 gives the `k`-linear residue at closed points of arbitrary residue field, the trace on repartition classes for an integral curve with exact constants (a geometrically irreducible smooth curve is one), the residue theorem and `serreDuality_exists_trace` for every quasi-coherent sheaf |

The unit's own citations of §§2.6, 2.10 and 3.1 of its roadmap were opened: §3.1 states
`isAffine_or_isProper`, which the unit uses for "`U` is affine".

Pinned declarations opened in this pass, all present under the names the README, the Lean file and the
unit give: `LaurentSeries.contract`, `LaurentSeries.coeff_contract`, `LaurentPolynomial.toLaurentSeries`,
`LaurentPolynomial.invert`, `TauCeti.LaurentSeries.residueForm`,
`TauCeti.LaurentSeries.residueForm_single_right`, `TauCeti.IsRegularLocalRing.isDomain`,
`TauCeti.IsStrictlyHenselianLocalRing`, `LaurentPolynomial.instIsPrincipalIdealRing`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
`TauCeti.finsum_repartitionDualComponent_eq_zero`,
`TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`,
`AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

## Checks of direction and sections

```text
depcheck: 158 roadmaps, 1025 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
sections: 0 finding(s) against 3dc85c4f4f6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The merge order of this checkout does not list AbelianDualityOnTori; on the board's main branch it stands
two lines above this roadmap, so the edge points down. Part I names this roadmap as a consumer and takes
nothing from it.

## Verified sound

- Declarations read: 10 of 10, each against its elaborated type and 0.11.
- Targets read: 13 sections of the README (0.11, 0.13, 1.1–1.3, 2.4–2.6, 3.7–3.10, 3.12), every line, and
  the unit added to SchemeAndStackFoundations; 18 rows of computed instances above.
- Checks tested: 48, none false or vacuous.
- Locators verified in this pass: tate1968, 5 of 5 (Theorem 2, Theorem 3 and its Corollary on the page
  headed 155; Theorem 5 on 158, its Corollary on 159); MilneADT, III, Theorem 9.4 and Corollary 9.5 on the
  page headed 297, read in full against 3.10(d), and the statements III 5.1, 5.6, 5.9, 5.10, 8.1, 8.2, 8.5,
  9.1, 9.7 and II 5.2 located by number; OAI26lib, the file Duality.lean read whole against 3.9 (the nine
  and five instance arguments, `watch_both`, `test_char`, `duality`, `theory`).
- Sibling citations checked: 22 rows above.
- Supplier addition: Layer 3 of SchemeAndStackFoundations on main is headed as `additions.json` gives it and
  ends at §3.8; the unit has that layer's form (a heading, prose with its needs at the end, Checks), no
  record line, no gap, and sources only by locators this README gives.
- Ownership: the two-end quotient with its duality, the completed cohomology with supports, the
  specialization criterion and the grid lemma were searched by object in the roadmaps on main and the open
  heads in round 1; this pass confirmed that the consumers named (the four parts of FunctionFieldLeadingTerms)
  exist as packages on the board.
- Policy: no machine path, pull-request number, process narrative, `lemma`, `set_option` or gap wording in
  the README, the Lean file or the unit; the pull request changes only the package's folder.
- Filed text: 13 sections compared (scope and statuses, notation, §§1–10, the Addition of §2, "Not in this entry"); departures: none.

## Not verifiable

- OAI26lib beyond Duality.lean: the other 26 files the README names were not readable in this pass; round 1
  records that all exist with the declarations quoted.
- Suzuki's locators and the remaining pages of Milne were not reopened; round 1 verified each.
- The family's suppliers were read in their accepted designs; a later package of one of them may renumber a
  clause.
- No Lean was run; the comparison of signatures rests on the elaborated types recorded at this head.

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), p. 297: the source says the article twice at the start of the clause on kernels; it should be once; affects nothing.

## For the human reviewers

- **Licence.** `sources.toml` records Milne's book, fetched from its author's page, as `open-repository`, and the two OpenAI sources (files of a public repository under the Apache licence) as `author-page`; whether those classes fit is a human's reading.
- **Scope of a filed convention.** The filed notation (board issue 45409) puts sheaves on the collection's own étale site; the README states everything on Mathlib's small étale site and records the library's comparison (Conventions, "Groups, sheaves and the site").
- **Suppliers not yet in the roadmap repository.** Seven supplier roadmaps of this family are designs on the board only; this roadmap cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7c898cbecd21f0073c708b4f08e9a4d22cb59c23", "job": "RT-AbelianDualityOnToriPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
