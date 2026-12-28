<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8143038494 -->
Red team round 1 pass a (claude) of d64559b

Verdict: accepted

**Source independence:** 16 passages compared with 5 sources (MilneADT 5, Suz20 3, tate1968 2, OAI26TCD 1, OAI26lib 5: the module descriptions of Duality, Spec and Gen, and the statements of Residue and Watch), none shared beyond formulas and names; largest share OAI26lib, about 28 of 61 locators; contents compared with OAI26lib (a folder of files with no table of contents; its own overview, in the Duality file, runs pairing, trace, lock, step away from `p`, steps, laws, residue, transposition, grids, cotype, watches): independent, the roadmap's order 1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9 being the one its needs lines force.

**Research link:** The headline is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), through which finiteness of one primary part of `Ш` gives the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on the README (Summary, 3.10) and both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality theorem are carried only by the unrefereed formal library of github.com/openai/math. Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read), Suzuki (Nagoya Math. J. 240, 2020; arXiv copy read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections and three format notes, none blocking. Every statement
of the README and of the supplier unit was recomputed or read against its owner; the ten Lean
declarations are true as typed and say what 0.11 says; every supplier clause cited exists at the
supplier's current text and states what is used; every printed locator of Milne, Suzuki, Tate and the
manuscript was opened and is right.

Source independence: 16 passages compared with 5 sources (MilneADT 5, Suz20 3, tate1968 2, OAI26TCD 1, OAI26lib 5: the module descriptions of Duality, Spec and Gen, and the statements of Residue and Watch), none shared beyond formulas and names; largest share OAI26lib, about 28 of 61 locators; contents compared with OAI26lib (a folder of files with no table of contents; its own overview, in the Duality file, runs pairing, trace, lock, step away from `p`, steps, laws, residue, transposition, grids, cotype, watches): independent, the roadmap's order 1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9 being the one its needs lines force.

Research link: The headline is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), through which finiteness of one primary part of `Ш` gives the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on the README (Summary, 3.10) and both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality theorem are carried only by the unrefereed formal library of github.com/openai/math. Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read), Suzuki (Nagoya Math. J. 240, 2020; arXiv copy read).

## C01 — Section 3.8 uses 2.6 and its needs line does not list it

A reader who builds 3.8 from its needs line (§§1.2, 2.4, 2.5 and 3.7, line 943) and from the Dependencies
paragraph of Layer 3 (line 1155) does not learn that the route of the cotype formula rests on 2.6: route
(a), lines 910–912, takes "equal to `p·a` on `𝔾_m`" from 2.6(a) and the identity
`dlog₁(shift) = z^(p)·u(y)` from 2.6(b)(4) and (6). The order of sections is not affected, since 3.7
already needs 2.6. Add 2.6 to the needs line of 3.8 and to the sentence "3.8 uses …" of the Dependencies.

## C02 — Several open texts add a section 3.9 to SchemeAndStackFoundations; the second to merge renumbers its addition and its citations

The supplier unit of this package carries the id 3.9 in SchemeAndStackFoundations Layer 3, which ends at
3.8 on main, so the id is the right one today. Three open pull requests of the roadmap repository add a
section 3.9 to the same layer with other subjects (surjectivity of Pic along flat monomorphisms; Riemann–Roch
along a divisor; negative twists and kernel bundles), and so do other packages on the board. The second to
merge renumbers its addition and its citations; here those are 0.13, the paragraph after 1.2(e), the
Conventions, the Dependencies of Layer 0, the contracts and the References.

## C03 — The supplier unit keeps the two contrasts of the filed Addition and loses the sections they point to

The filed text, §2 Addition (board issue 45409), says of the new group that it is not the compact-support
group of EtaleCohomologyFoundations §F.2.5, which is formed with henselian fields, and that the pairing is
not the adelic residue character of AutomorphicLFunctionsAndLocalFactors §AL.0.6.1. The unit states both
contrasts as mathematics (its closing sentence and its third Check, henselisations against completions with
the countability witness), without the two section names, so a reader of SchemeAndStackFoundations is not
told where the neighbouring objects live. Both sections exist on main under those ids. The unit would name
them in its closing sentence, or 0.13 of this roadmap would; either keeps the filed pointers. I did not read
those two sections beyond their headings, so I assert nothing about what they state.

## N01 — The needs lines name the family's roadmaps without section ids

In every section that uses AbelianDualityOnTori, CrystalsAndSyntomicWindows and its parts,
AbelianDualityAndLifting and its Part II, or NeronModelsAndHeights, the needs line says "the sections of …
that the Dependencies of this layer list for this section", and the ids stand in the Dependencies paragraph
only. The ids there are complete and correct (table below). When those roadmaps have folders in the roadmap
repository, the needs lines take the ids themselves, in the form `Name §§a, b and c`.

## N02 — The needs line of 3.10 is a remark

"Nothing beyond the libraries: this section compares, and no statement or route depends on it" (line 1092)
is a sentence about the section, not a list of needs; "*Needs:* none." with the sentence moved to the Status
line says the same.

## N03 — SchemeAndStackFoundations has no reference entry for Tate 1968, which the new unit cites

The unit cites Tate 1968 with the locators this README gives (Section 3, Theorem 3 and its Corollary, p. 155;
Section 4, Theorem 5 and its Corollary, pp. 158–159), which is allowed; the supplier's References list has no
entry for the article. The port adds one, and the line for this roadmap under the supplier's consumers.

## Verified sound

### Declarations of Suggested.lean (10 read, each elaborated type compared with 0.11)

| declaration | context | README | computed | result |
|---|---|---|---|---|
| `torusEnds` | `(R) [CommRing R]` | `ι(z) = (ι_0 z, ι_∞ z)` | `ι(T) = (T, T⁻¹)`; coefficient `ι_∞(w)[−i] = w[i]` by `LaurentPolynomial.invert` then `coeff_toLaurentSeries` | agrees |
| `residueDiff` | same | `a_0[i] − a_∞[−i]` | `(T, T⁻¹) ↦ [i=1] − [−i=−1] = 0`; `(1, 0) ↦` indicator of `0` | agrees |
| `torusResiduePairing` | same | `(ι_0 z·a_0)[0] − (ι_∞ z·a_∞)[0]` | `⟨a, T^j⟩ = a_0[−j] − a_∞[j] = diff a (−j)`; `⟨ι(1), 1⟩ = 1 − 1 = 0` | agrees |
| `residueDiff_surjective` | same | 0.11(a) | for `f`, `a_0 = Σ_(i≥0) f(i)T^i`, `a_∞ = −Σ_(j>0) f(−j)T^j`: `diff = f` at `i ≥ 0` and at `i < 0`; zero ring trivial | true |
| `residueDiff_eq_zero_iff` | same | 0.11(a) | `diff(ι w)(i) = w[i] − w[i]`; conversely supports bounded on both sides | true |
| `exists_torusResiduePairing_eq` | same, `φ : Module.Dual R R[T;T⁻¹]` | 0.11(b) | choose `diff a (−j) = φ(T^j)`; both sides `R`-linear in `z` and equal on monomials | true |
| `torusResiduePairing_eq_zero_iff` | same | 0.11(b) | pairing with `T^j` for all `j` is `diff a = 0` | true |
| `wildEnds` | `(p) [Fact p.Prime]` | `C₁ = π − 1` at both ends | `LaurentSeries.contract d f r` has coefficient `f[d·k + r]` (`coeff_contract`); at `d = p`, `r = 0`: `(πb)[k] = b[pk]`; `C₁(T⁻¹, 0) = (−T⁻¹, 0)` | agrees |
| `torusResiduePairing_wildEnds` | same | 0.11(d) | on `z = T^j`: `diff a (−pj) − diff a (−j)` on both sides; `(Σ c_j T^j)^p = Σ c_j T^(pj)` over `𝔽_p`; at `a = (T⁻¹, 0)`, `z = T`: `−1 = 0 − 1` | true |
| `exists_wildEnds_eq_add_torusEnds_iff` | same | 0.11(d) | `diff(C₁ b)(0) = 0` always; conversely `b(pi) = b(i) + diff a (i)`, `b(0) = 0`, solvable exactly when `diff a (0) = 0`; `(1, 0)` excluded | true |

No declaration lost a binder; none follows by one tactic or one library lemma; no sorry'd data, no
`set_option`, `theorem` throughout. The headlines of Layers 1–3 need pockets, `HC^i`, biextensions and
universal vector extensions, which the pins lack (searched: no biextension in either library, a Verschiebung
of group schemes for elliptic curves only); the module docstring names each with what it lacks.

### The adversarial pass (13 targets and the supplier unit read whole)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.11(a)–(c) | `R = ℤ`, zero ring, `a = ι(T)`, `(T⁻¹, 0)`, `(Σ_(i≥0) T^i, −Σ_(j>0) T^j)` | `diff ι(T) = 0`; `⟨(T⁻¹,0), T⟩ = 1 = diff(−1)`; third pair has `diff ≡ 1`; variant without the sign at `∞` gives `⟨ι(1),1⟩ = 2` | true | none |
| 0.11(d) | `a = (T⁻¹,0)`, `(1,0)`; `p = 2` | `⟨C₁a, T⟩ = −1 = ⟨a, T^p − T⟩`; `diff(1,0)(0) = 1`, not in the image; `z^p = z` forces `z[j] = z[pj] = … = 0` for `j ≠ 0` | true | none |
| 0.13 | `a = (0, T)`, `z = T` | `−(T⁻¹·T)[0] = −1 = a_0[−1] − a_∞[1]`; image of a transpose on a full dual is the annihilator of the kernel | true | none |
| 1.1(d), (h) | `Spec G_p[X]`; a field; a principal ideal domain | strict local ring of dimension 2 has rank `p²` over its `p`-th powers (Frobenius commutes with ind-étale maps), so no one-element `p`-basis; `L_p` is a field, hence a locus | true | none |
| 1.1(f) | `X = Spec k` with a Galois module; the doubled point over a discrete valuation ring | compatibility with every map `O_x → O_y`, automorphisms included, gives Galois invariance; the non-separated group has two sections agreeing generically | true; separatedness is in the hypothesis | none |
| 1.2(a) | `h(XY) = h(X) + h(Y)` in `G_p[X, X⁻¹]` | coefficient of `X^iY^i`: `h_i = 0` for `i ≠ 0`, `h_0 = 2h_0`; `dlog₁ T = 1` | `dlog` is made, not modeled | none |
| 1.2(b)–(e) | `m = 0`; the zero trace; `a = (1, 0)` | `HC^i(𝔾_a)` sits between `H^(i−1)` of the ends and `H^i` of the torus, zero for `i ≥ 2`; `y` with `p·y = 0`, `tr y = 1/p` lifts through `HC²(K)` (kernel of `p`) and `HC¹(𝔾_a)` (`HC²(𝔾_a) = 0`); zero trace gives `signal = 0` | true | none |
| 1.3 | `p = 2`, `c = T`; constants | `b[j] = b[pj]^(1/p) − c[j]` gives `b = T`, `C₁(T) = −T = T`; on `G_p`, `(C₁b)[0] = 0`; kernel of `C₁` on `G_k` is `𝔽_p`, the image of `dlog₁` on `k^×T^ℤ` | true | none |
| 2.4 | `n = 0`; `𝔾_m` with `J = 0` and `J = id` | `C(dlog₁ T) = π(1) = 1 ≠ 0` without (Cross); `J = id` gives `π − 1` | true | none |
| 2.5 | `n = 1`, `z = w = 1`, `l = 0`; general `z, w` | `C₁(z^(p)·w) + pc(U.i z)·w = z·π(w) − z^(p)·w + z^(p)·w − z·L(w) = z·C(w)` with `M = L^t`; without the second term `1 ≠ 0` | true | none |
| 2.6(b) | `x = U.i z`; `x = 0`; `y = F y₀` | (5) at `U.i z` reduces to `z·C(u y) = 0`, which is (Cart)(3); (6) with (4) gives `dlog₁(shift) = z^(p)·u(y)`; (2) at `x = 0` is `dlog₁(a^p) = 0` | consistent | none |
| 3.7(a) | the integral grid of the Check, all five conditions and every differential recomputed | `δ_L δ_bot(1) = [α]`, `δ_top δ_R(1) = [−α]`; the chase gives `∂x_B = a(−x_A)` | sign `−1` right | none |
| 3.7(c), (d) | the two looms against 2.6(b)(2), (3), (5), (6) | ends, edge and defect of `loomF` and `loomV` each match the cited clause; the base of `shuttleV` is `B′` at `(F V x, y)`, which is `C` at `(y, vup x)` | true | none |
| 3.8 | lock criterion; `Lock(d, d, 1, 1)`; composition of the two watches | criterion: `m′ = f m₀`, `χ − d m₀ = d m₁` with `f m₁ = 0`; composite is `(V∘F, V∘F) = (p, p)`; F-character: `−ψ(basePC x̃) = χ(U.p x̃)`; V-character: `−ψ(u y) = χ(y)` | true | none |
| 3.9, 3.12 | zero pair; `𝔾_m`; `ℚ`; class count | 9 classes at `p` and 5 away from it make 14, matching the 14 closed terms of the assembly file; `(B^t)^t = B` in step (ii); `ℚ` shows torsion is needed | true | none |
| supplier unit | `ℙ¹`, `S = {∞}`; `S = {0, ∞}`; `S = ∅`; `k` countable | `t^(−m′−1)·t^m·dt = −u^(m′−m−1)du`, residue `−1` at `m′ = m`; `(1,1)` pairs to `0`; inverse limit equals the quotient because `Γ(U, E)` is discrete, hence closed, and the sum of completions is complete | true | none |

All abelian schemes over `U_p` are projective (the base is a regular one-dimensional scheme), so the word
"projective" in 3.9 and 3.12(b) removes no case that the filed statement has.

Checks tested: 51 (47 of the README and 4 of the supplier unit), none false, none vacuous. Pinned
declarations opened: 18, all present with the stated content (`LaurentSeries.contract`,
`LaurentPolynomial.toLaurentSeries`, `LaurentPolynomial.invert`, `TauCeti.LaurentSeries.residueForm`,
`residueForm_single_right`, `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsStrictlyHenselianLocalRing`,
`LaurentPolynomial.instIsPrincipalIdealRing`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
`TauCeti.finsum_repartitionDualComponent_eq_zero`,
`TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`,
`AlgebraicGeometry.Scheme.smallEtaleTopology`, `isConservative_pointSmallEtale`, `IsRegularLocalRing`,
`CategoryTheory.Abelian.Pseudoelement`, the connecting map `δ` of a short exact sequence of complexes,
`CategoryTheory.Sheaf.H`, `CochainComplex`).

### Supplier citations (every needs line; ids as the Dependencies paragraphs give them)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1(a) | board design, 1.1(a) | yes | end maps over every ring, `ι_∞ = ι_0 ∘ (T ↦ T⁻¹)` |
| 0.11 | CrystalsAndSyntomicWindowsPartII §1.2(a), *Laurent examples* | board design | yes | `π`, `(πx)_j^p = x_(pj)` |
| 0.13 | SchemeAndStackFoundations Layer 3 (completed cohomology with supports) | the unit of this package, id 3.9 | yes | C02 |
| 0.13 | JacobianChallenge §B.2 | main | yes | residue at a rational point, residue theorem, the trace |
| 0.13 | NeronModelsAndHeights §1.1(b) | board design | yes | the line, its torus and ends |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head, 1.2(a)–(c) | yes | stalk `A(O^sh)`, pull-back |
| 1.1 | CrystalsAndSyntomicWindowsPartII §§1.2(a), 1.2(b), 1.2(e) | board design | yes | (PB), `δ`, passage to strict local rings |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1(e), (f) | board design | yes | pockets, the pocket of a group |
| 1.1 | AbelianDualityOnTori §§1.1, 1.2(b), 1.5(b), 2.8(c) | accepted board design | yes | specialization maps include automorphisms |
| 1.1 | AbelianDualityAndLifting §1.1(a) | board design, Conventions and 1.1(a) | yes | separated, of finite type |
| 1.1 | NeronModelsAndHeights §1.1(a) | board design | yes | |
| 1.2 | SchemeAndStackFoundations §§2.6 and 2.10 | main | yes | affine vanishing; Zariski and étale agree |
| 1.2 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head, §2.27 there | yes | cited by title |
| 1.2 | CrystalsAndSyntomicWindowsPartII §§2.4 and 2.7 | board design | yes | clauses (6)–(10); the étale sequence |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e) | board design | yes | |
| 1.2 | AbelianDualityOnTori §§2.6(a), 2.7(c), 2.8(b)–(d), 3.10(d) | accepted board design | yes | |
| 1.3 | SchemeAndStackFoundations §2.16 | main | yes | `curve_Gm_cohomology` |
| 1.3 | AbelianDualityOnTori §3.11(b) | accepted board design | yes | (W_p) |
| 1.3 | CrystalsAndSyntomicWindows §1.1(f)(ii) | board design | yes | `x − x^p` onto `k` (`d = 1`) |
| 1.3 | CrystalsAndSyntomicWindowsPartII §2.4 | board design | yes | |
| 2.4 | CrystalsAndSyntomicWindows §§2.3(h), 2.3(i), 3.4 | board design | yes | `pc`, `ṽ`, (AS)(1)–(3) |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.4, 2.8, 3.5(c), 3.5(e) | board design | yes | (Cart)(1)–(5) with smoothness in (4); 2.8 gives (Cross) |
| 2.4 | AbelianDualityAndLifting §§1.1(b), 1.1(g), 3.5(a), 3.5(c), 3.6(a) | board design | yes | |
| 2.4 | AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) | board design | yes | |
| 2.5 | CrystalsAndSyntomicWindows §2.3(h) | board design | yes | `pc(i v) = v^(p) − Mv` |
| 2.5 | CrystalsAndSyntomicWindowsPartII §§1.2(a), 2.4, 3.5(c) | board design | yes | (pc on vectors) as used |
| 2.5 | AbelianDualityOnTori §2.6(a) | accepted board design | yes | |
| 2.6 | CrystalsAndSyntomicWindowsPartII §§1.2(b), 3.5(c) | board design | yes | `δ^(p−1)x = x − (πx)^p`; the laws of the pulse |
| 2.6 | AbelianDualityAndLifting §§3.5, 3.6(a), 3.6(b) | board design | yes | a bend over `(f, g)` is `(1 × g)^*B → (f × 1)^*C` |
| 3.7 | AbelianDualityOnTori §§1.1, 2.8(b), 3.10(c) | accepted board design | yes | |
| 3.7 | AbelianDualityAndLifting §3.6(d) | board design | yes | row extensions |
| 3.8 | AbelianDualityOnTori §§2.6(a), 2.6(c), 2.8(b), 2.8(d), 3.10(c), 3.10(e) | accepted board design | yes | C01 for this roadmap's own 2.6 |
| 3.9 | AbelianDualityOnTori §§1.1(c), (d), 1.3(c), 1.4(b), 1.5(b), 2.6(b), (d), 2.8(e), 3.9(b)–(e), 3.10(c), (e), 3.11(c), (d), 3.12(c) | accepted board design | yes | its dual pairs are projective by its Conventions |
| 3.9 | AbelianDualityAndLifting §§1.1(b), 2.3, 2.4, 3.5(a)–(c), 3.6(c), 3.6(e) | board design | yes | the identity `(1 × F)^*P′ = (V × 1)^*P` is the one 3.6(c) needs |
| 3.9 | AbelianDualityAndLiftingPartII §1.2(e) | board design | yes | (UV) |
| 3.9 | CrystalsAndSyntomicWindows §3.4 | board design | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(d), 3.5(e) | board design | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2 (torsion above the non-torsion locus) | open head, §2.28 there | yes | its case with no such point is (RE) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | clause (1) |
| 3.12 | AbelianDualityOnTori §§2.6(d), 2.8(e), 3.10(c), 3.11(e), 3.12(d) | accepted board design | yes | |
| 3.12 | AbelianDualityAndLifting §§2.4, 3.5(b), (b′), 3.5(c) | board design | yes | no statement there needs a resolution hypothesis |
| 3.12 | AbelianDualityAndLiftingPartII §1.2(e) | board design | yes | |
| 3.12 | CrystalsAndSyntomicWindows §3.4 | board design | yes | status there: given the degree of Verschiebung |
| 3.12 | CrystalsAndSyntomicWindowsPartII §§2.4, 2.8, 3.5(d) | board design | yes | |
| 3.9 | JacobianChallenge §B.2 | main, B.2 | yes | the row of the supplier unit SchemeAndStackFoundations §3.9 that this package adds: B.2 defines the `k`-linear residue at a closed point of arbitrary residue field and the trace as a sum of residues on repartition classes, states the residue theorem, the `Tr_(κ(x)/k)` formula at separable points only, and Serre duality through the trace for every quasi-coherent sheaf; the two Tau Ceti declarations the unit names exist at the pin |

The supplier unit: it belongs to Layer 3 of SchemeAndStackFoundations (curves), stands after 3.8 in the
form of that layer's units, is stated for every smooth projective geometrically irreducible curve, finite
set of points and vector bundle, carries no record line and no gap, cites §§2.6, 2.10, 3.1 there and
JacobianChallenge §B.2, all on main, and is stated by no roadmap, Mathlib or Tau Ceti (searched by object).
That layer's sections do not all carry signatures, and the completed group has no carrier at the pins, so
no declaration is owed.

### Sources

Locators verified: MilneADT 17 of 17 (printed pages read from the running heads); Suz20 11 of 11 at their
pages, three statements read in full; tate1968 5 of 5 (Theorem 2, Theorem 3 and its Corollary, Theorem 5 and
its Corollary); OAI26TCD 1 of 1 (Section 13.2.1, p. 64); OAI26lib: 11 of the 27 files opened (Duality, Spec,
Watch, Residue, Gen, Law, High, Column, WildBr, EtalePullback, the assembly file), every declaration name the
README quotes from them found, and the statement of 3.9 compared line by line with the library's.

### Policy and mechanical checks

No pull-request number, process narrative, machine path or `lemma` in the README, the Lean file or the unit.
The pull request changes only the package folder. Dependency check:

    depcheck: 178 roadmaps, 1065 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII
    sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text: 13 sections compared (scope and notation, §§1–10, the Addition of §2, "Not in this entry"); departures: none (C03 concerns two pointers of the Addition, whose statements are carried).

## Not verifiable

- The merge order in this checkout does not list AbelianDualityOnTori; its accepted design was read from the
  board's history, where the order places it directly before this roadmap. The dependency check above ran
  on the order without it.
- The family's suppliers exist as designs on the board only. Their clause ids were checked there; a later
  package of one of them may renumber a clause.
- The 16 files of OAI26lib not opened (LawEt, PocketLaw, Scalar, Trace, Steps, Transpose, Shift, Whistle,
  Grid, Weave, Loom, Grids, Cotype, Wild, Lock, QC): the README's statements for them were checked as
  mathematics, not against the files.
- The Lean file was not elaborated in this pass (no build is allowed here); the elaborated type of each
  declaration, as recorded at this head, was compared with 0.11.

## Source issues

- none

## For the human reviewers

- **Licence.** `sources.toml` records the formal library (a public code repository under the Apache licence, machine-written) with the class "author-page", and Milne's book, fetched from the author's page, as "open-repository".
- **Scope of a filed convention.** The filed notation (board issue 45409) puts sheaves on the collection's own étale site; the README states everything on Mathlib's small étale site and records the library's comparison. An earlier review objected; the repair disputed it.
- **Suppliers not yet in the roadmap repository.** Seven supplier roadmaps of this family are designs on the board only; this roadmap cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d64559b9bac87398d644b3c960bf1204fabd014d", "job": "RT-AbelianDualityOnToriPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
