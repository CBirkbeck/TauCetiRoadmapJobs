<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8145464517 -->
Red team round 2 pass a (claude) of 7c898cb

Verdict: accepted

**Source independence:** 17 passages compared with 5 sources (OAI26lib 11: the module description of the Duality file against the Summary and the openings of Layers 1 and 3, and the statements of Cotype, Loom, Wild, Whistle, Transpose, Steps, Scalar and Shift against 1.2 and 2.4–3.8; MilneADT 2; tate1968 2; Suz20 1; OAI26TCD 1), none shared beyond formulas and names; largest share OAI26lib, 32 of about 65 locators; contents compared with OAI26lib (a folder of files with no table of contents; the overview in its Duality file runs pairing, trace, lock, the step away from `p`, steps, laws, residue, transposition, grids, cotype, watches): independent, the roadmap putting laws and the residue character before the steps, as its needs lines force (1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9).

**Research link:** The headline is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), through which finiteness of one primary part of `Ш` gives the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on the README (Summary, 3.10) and both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality theorem are carried only by the unrefereed formal library of github.com/openai/math. Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read), Suzuki (Nagoya Math. J. 240, 2020; arXiv copy read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and one format note, none blocking. Every remark of the two
passes of round 1 is settled at this head, and the repairs introduced no false statement; one repaired
sentence (the Setting of Layers 2 and 3) is wider than it needs to be (C01). This pass read again the whole
README, the Lean file and the supplier unit, recomputed the Checks, resolved the supplier clauses against the
suppliers' current texts, and opened the eight files of the formal library that round 1 had not opened
(Cotype, Loom, Wild, Whistle, Transpose, Steps, Scalar, Shift): their statements are the ones the README
gives in 1.2 and 2.4–3.8, signs included.

Source independence: 17 passages compared with 5 sources (OAI26lib 11: the module description of the Duality file against the Summary and the openings of Layers 1 and 3, and the statements of Cotype, Loom, Wild, Whistle, Transpose, Steps, Scalar and Shift against 1.2 and 2.4–3.8; MilneADT 2; tate1968 2; Suz20 1; OAI26TCD 1), none shared beyond formulas and names; largest share OAI26lib, 32 of about 65 locators; contents compared with OAI26lib (a folder of files with no table of contents; the overview in its Duality file runs pairing, trace, lock, the step away from `p`, steps, laws, residue, transposition, grids, cotype, watches): independent, the roadmap putting laws and the residue character before the steps, as its needs lines force (1.1 → 1.2 → 2.4 → 2.5, 2.6 → 3.7 → 3.8 → 3.9).

Research link: The headline is the torus case, at the characteristic, of flat duality for abelian varieties over global function fields (Milne 2006, III, Theorems 8.2 and 9.4; Suzuki 2020, Theorem 3.1.3), through which finiteness of one primary part of `Ш` gives the Birch and Swinnerton-Dyer formula (Milne, III, Corollary 9.7). Rests on the README (Summary, 3.10) and both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics: laws, the residue character, watches and the duality theorem are carried only by the unrefereed formal library of github.com/openai/math. Field: arithmetic geometry. Fit: flat duality, Milne (BookSurge 2006, read), Suzuki (Nagoya Math. J. 240, 2020; arXiv copy read).

## The remarks of round 1 at this head

Round 1 raised no finding in either pass. Its small corrections and notes, one by one:

| remark of round 1 | state at this head | witness |
|---|---|---|
| pass a, C01: 3.8 rests on 2.6 and did not list it | repaired | the needs line of 3.8 reads "§§1.2, 2.4, 2.5, 2.6 and 3.7" (line 956), and the Dependencies of Layer 3 read "3.8 uses 1.2, 2.4, 2.5, 2.6, 3.7" (line 1168); 2.6 needs only §§1.1 and 2.4, so no cycle, and the section check below has no finding |
| pass b, C01: the reason given for "`π` is the same map at both ends" | repaired | "for either basis `(πb)^p` is the part of `b` whose exponents are divisible by `p`; over `𝔽_p`, where the `p`-th root is the identity, this gives `(πb)[j] = b[pj]`" (lines 192–194). Recomputed: for `t = T⁻¹`, `c_i^p·T^(−i)` has exponents `≡ −i` modulo `p`, so only `c_0^p` carries exponents divisible by `p`, as for `t = T`; over `𝔽_4`, `b = βT²` gives `πb = β²T` for both bases |
| pass a, C03: the two sections the filed Addition points to were named nowhere | repaired | the paragraph of 0.13 after its route (lines 272–280) names EtaleCohomologyFoundations §F.2.5 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1. Both exist on main under those ids. Its computation holds: `H⁰(ℙ¹, j_!O) = 0`, `Γ(ℙ¹, O) = 𝔽_p`, the last term has sections `O^h_0 × O^h_∞` and no higher cohomology (`O^sh` is a union of induced Galois modules), `H¹(ℙ¹, O) = 0`, so `H¹(ℙ¹, j_!O) = (O^h_0 × O^h_∞)/𝔽_p`; subtracting principal parts gives `(K^h_0 × K^h_∞)/ι(G_p)`, countable, against the uncountable `𝔽_p^ℤ`. It agrees with AbelianDualityOnTori §1.13, which identifies the compact complex with `RΓ_c` only for pockets that pull, and the pocket of `𝔾_a` does not (its §1.1 (c)) |
| pass a, N02 and pass b, N01: the needs line of 3.10 held a remark | repaired | "*Needs:* nothing beyond the libraries." (line 1105) |
| pass b, N02: two Checks used supplier clauses the Dependencies did not list | repaired | "AbelianDualityAndLifting §3.5(a) (for a Check only)" and "AbelianDualityOnTori §3.11(a) (for a Check only)" (lines 1169–1171); both clauses state what the Checks use (`V_c ∘ F_c = [pⁿ]_G` for smooth `G`; "Moreover `n·cup_n(x) = 0`") |
| pass b, N03: the year of Suzuki's article | repaired | `sources.toml` has `year = 2020`, as the README's reference |
| pass a, C02 and pass b, C02: other open texts add a §3.9 to SchemeAndStackFoundations | stands as a remark, no edit owed | C02 below |
| pass a, N01: needs lines name the family's roadmaps without ids | not applied; the reason given holds | the seven roadmaps of the family have no folder on main and no open pull request of the roadmap repository (searched by name), so a signed id on a needs line would not resolve; the ids stand, signed, in the Dependencies of each layer |
| pass a, N03: no reference entry for Tate 1968 in the supplier | not applied; the reason given holds | a package holds the unit alone; list lines are written when the unit is placed |
| pass b, N04: the grid lemma could be stated in the Lean file | not applied; the reason given holds | 3.7(a) is not one of the four headlines of the Summary |
| pass b, question: is `Y` smooth where its Verschiebung is used | answered in the Setting of Layers 2 and 3 (lines 625–627) | true, and wider than needed: C01 below |

## C01 — The new sentence of the Setting puts all of 2.4(b) under "`Y` smooth", and one clause of 2.4(b) is used in 3.8(d) with no such hypothesis

The Setting of Layers 2 and 3 now says that "the statements that use `V` on `Y` or its tangent map `J`
(2.4(b), and `cLaw` wherever it occurs) take `Y` smooth" (lines 625–626). Clause 2.4(b) has three
statements, and the middle one, that under (Cart) the image of `F` on `Y(s)` is the kernel of `u` on
`Y′(s)` (lines 646–647), uses neither `V` on `Y` nor `J`: it is clause (2) of
CrystalsAndSyntomicWindowsPartII §2.4, which asks a tangent basis and no smoothness, and the formal library
proves it under the Cartier class alone (Steps.lean, exact_u). The V-character and the V-watch of 3.8(d),
stated "with no (RV) and no dual pair" (line 919), take exactly that clause from 2.4(b) (line 945). A reader
who takes the parenthesis literally now reads a smoothness hypothesis on `Y` into 3.8(d) that neither the
filed text (§8 (d), board issue 45409) nor the route has. Nothing stated becomes false, since every use in
3.9 and 3.12 has `Y` an abelian scheme. The smallest change: "(in 2.4(b), the clause on (Cross) and the
Four; and `cLaw` wherever it occurs)", so that the kernel of `u` keeps the hypotheses its sentence gives.

## C02 — Several open texts add a section 3.9 to SchemeAndStackFoundations; the second to merge renumbers its addition and its citations

Layer 3 of SchemeAndStackFoundations ends at §3.8 on main, so 3.9 is the id the unit of this package takes
today. Three open pull requests of the roadmap repository and three other packages on the board add a
section of that id to the same layer, with other subjects. The second to merge renumbers its addition and
its citations; here those are 0.13, the paragraph after 1.2(e), the Conventions, the Dependencies of
Layer 0, the contracts and the References.

## N01 — The manifest's locator for the formal library carries line numbers

`sources.toml` gives OAI26lib the locator "Duality.lean lines 106-153", "QC.lean lines 15-17" and
"BirchSwinnertonDyer.lean lines 267-270 and 295-311". The README cites the same places by declaration name
(watch_both, test_char, duality, theory; Flat.Theory.functionBSD and the fourteen closed terms), which a
reader finds at any commit; the names would do in the manifest as well.

## Declarations of Suggested.lean

Ten declarations, each read with its section context and compared with its elaborated type as recorded at
this head (the file is unchanged since round 1; I ran no Lean). No section binder is lost.

| declaration | section, variables | README | values computed | result |
|---|---|---|---|---|
| `torusEnds` | Ring, `(R : Type*) [CommRing R]` | 0.11, `ι(z) = (ι_0 z, ι_∞ z)` | `ι(T) = (T, T⁻¹)`; `ι_∞(w)[−i] = w[i]` | agrees |
| `residueDiff` | same | `a_0[i] − a_∞[−i]` | on `ι(T)`: `[i = 1] − [−i = −1] = 0`; on `(1, 0)`: the indicator of `0` | agrees |
| `torusResiduePairing` | same | `(ι_0 z·a_0)[0] − (ι_∞ z·a_∞)[0]` | `⟨a, T^j⟩ = a_0[−j] − a_∞[j]`; `⟨ι(1), 1⟩ = 1 − 1 = 0`; `⟨(T⁻¹, 0), T⟩ = 1` | agrees |
| `residueDiff_surjective` | same | 0.11(a) | `(Σ_(i≥0) f(i)T^i, −Σ_(j>0) f(−j)T^j)` has `diff = f`: `f(i) − 0` for `i ≥ 0`, `0 − (−f(i))` for `i < 0`; zero ring trivial | true |
| `residueDiff_eq_zero_iff` | same | 0.11(a) | `diff(ι w)(i) = w[i] − w[i]`; conversely `a_0[i] = a_∞[−i]` vanishes for `i ≪ 0` and `i ≫ 0` | true |
| `exists_torusResiduePairing_eq` | same, `φ : Module.Dual R R[T;T⁻¹]` | 0.11(b) | take `diff a (−j) = φ(T^j)`; both sides linear and equal on the basis `T^j` | true |
| `torusResiduePairing_eq_zero_iff` | same | 0.11(b) | pairing with every `T^j` is `diff a (−j)`, so the left side is `diff a = 0` | true |
| `wildEnds` | Prime, `(p : ℕ) [Fact p.Prime]` | `C₁ = π − 1` at both ends | `LaurentSeries.contract` of modulus `p` at `0` has coefficients `b[pk]`; `C₁(−T⁻¹, 0) = (T⁻¹, 0)` since `πT⁻¹ = 0` | agrees |
| `torusResiduePairing_wildEnds` | same | 0.11(d) | on `z = T^j` both sides are `diff a (−pj) − diff a (−j)`; `a = (T⁻¹, 0)`, `z = T`: `−1 = 0 − 1`, also at `p = 2` | true |
| `exists_wildEnds_eq_add_torusEnds_iff` | same | 0.11(d) | `diff(C₁ b)(0) = b(0) − b(0) = 0`; conversely `b(pi) = b(i) + diff a (i)`, `b(m) = 0` for `p ∤ m`, consistent at `i = 0` exactly when `diff a (0) = 0`; `C₁` preserves `ι(G_p)`; `(1, 0)` excluded | true |

Headlines of the Summary: residue duality on the torus (0.11), stated by the six theorems above; the residue
character (1.2(d), (e)); the test at `p` (3.12(a), with the watches of 3.8); the duality theorem (3.9,
3.12(b)). The module docstring names the last three as not statable and says what each lacks. No declaration
follows from the pinned libraries by one lemma, restates a definition or mirrors a Check.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.11(a)–(c) | `R = ℤ`, the zero ring; `a = ι(T)`, `(T⁻¹, 0)`, `(Σ_(i≥0) T^i, −Σ_(j>0) T^j)` | `diff ι(T) = 0`, with `a_∞` read in `T` it is `1` at `i = 1`; `⟨(T⁻¹, 0), T⟩ = 1 = diff(−1)`; the third pair has `diff ≡ 1`; without the sign at `∞`, `⟨ι(1), 1⟩ = 2` | true | none |
| 0.11(d) | `a = (T⁻¹, 0)`, `(1, 0)`; `p = 2` | `⟨C₁ a, T⟩ = −1 = diff a (−p) − diff a (−1)`; `diff(1, 0)(0) = 1`, not in the image; `z^p = z` forces `z[j] = z[pj] = z[p²j] = … = 0` for `j ≠ 0` | true | none |
| 0.11, sentence after (d) | `𝔽_4`, `b = βT²`; `b = T^p + T` | `πb = β²T` for both bases; `π(T^p + T) = T` for both | true | none |
| 0.13 | `a = (0, S)`, `z = T`; kernel of `z ↦ z^p − z` | `S·S⁻¹·(−dS/S)` has residue `−1 = a_0[−1] − a_∞[1]`; the image of a transpose on a full dual is the annihilator of the kernel `𝔽_p`, the classes with `diff a (0) = 0` | true | none |
| 0.13, the paragraph on `H¹(ℙ¹, j_!O)` | the sequence `0 → j_!O → O → i_*i^*O → 0` | `0 → 𝔽_p → O^h_0 × O^h_∞ → H¹(j_!O) → 0`; countable against `𝔽_p^ℤ` | true | none |
| Layer 0 example | `ε_i`, `i < 0` | `diff(0, −T^(−i))(m) = [m = i]`; `⟨ε_i, T^m⟩ = [m = −i]` | true | none |
| 1.1(b), (d), (h) | identity seed; `Spec G_p[X]`; a field | `π(T) = 0`, `π(T^p) = T`, `dlog₁ T = 1`; the strict local ring at a closed point has rank `p²` over its `p`-th powers, a one-element `p`-basis gives rank `p`; `L_p` is a field, hence a locus | true | none |
| 1.1(f) | a point with a Galois module; the doubled point over a discrete valuation ring | compatibility with automorphisms of `O_x` gives Galois invariance; a set stable under generisation and specialisation is a union of irreducible components, and so is its complement; the non-separated group has two sections that agree generically | true | none |
| 1.2(a) | `h(XY) = h(X) + h(Y)`; `G_p`, `G_p[x]/(x^p − x + 1)` | `h_i = 0` for `i ≠ 0`, `h_0 = 2h_0`; `(C₁ b)[0] = 0` on `G_p`; `C₁(x^p) = x − x^p = 1` | true | none |
| 1.2(b)–(e) | `m = 0`; the zero trace; `a = (1, 0)` | `HC^i(𝔾_a)` lies between `H^(i−1)` of the ends and `H^i` of the torus; `y` with `p·y = 0`, `tr y = 1/p` lifts through `HC²(K)` and, as `HC²(𝔾_a) = 0`, through `HC¹(𝔾_a)`; `χ = f ∘ g` with `diff a (−i) = g(T^i)`; zero trace gives `signal = 0` | true | none |
| 1.3 | `p = 2`, `c = T`; constants | `b = T`, `C₁(T) = −T = T`; on `G_k` the kernel of `C₁` is `𝔽_p = dlog₁(k^×·T^ℤ)`; on `G_p`, `(C₁ b)[0] = 0` | true | none |
| 2.4 | `n = 0`; `𝔾_m` with `J = 0` and `J = id` | zero groups; `C(dlog₁ T) = π(1) = 1 ≠ 0` without (Cross); `J = id` gives `π − 1` | true | none |
| 2.5 | `n = 1`, `z = w = 1`, `l = 0`; general `z`, `w` | `C₁(z^(p)·w) + pc(U.i z)·w = z·π(w) − z^(p)·w + z^(p)·w − z·L(w) = z·C(w)` with `M` the transpose of `L`; without the second term `1 ≠ 0`; the library's transpose_local is this identity | true | none |
| 2.6(b) | (4) with (5); (6) with (5); (2) with (5) | `z·C(u y) = 0`, which is (Cart)(3); `pc(vup x)·u(y) = 0`; `pc(x)·u(F y) = 0`; `(πP)^p − P^p = (pc(x)·u(y))^p` | consistent | none |
| 3.7(a) | the integral grid of the Check, every differential and all five conditions | `d²ε = β₂ − β₂ = 0`; `δ_bot(1) = [γ̄]`, `δ_L[γ̄] = [α]`; `δ_R(1) = [β̄₁]`, `δ_top[β̄₁] = [−α]` | sign `−1` | none |
| 3.7(c), (d) | `loomF`, `loomV` against 2.6(b)(2), (3), (5), (6); the library's Loom.formula | ends, edge and defect match clause by clause; for `loomV` the formula reads `cap(tr, B′)(δ w)(y) = −dual tr w (u y)`, as 3.8(d) uses it | true | none |
| 3.8 | F- and V-character; (high) at `i = 3` and `i ≥ 4`; `Lock(d, d, 1, 1)`; the composite | `−(−χ) = χ` in both; `HC^(i−1)(K)` between `HC^(i−2)(𝔾_a^n)` and `HC^(i−1)(𝔾_a^n)`; the composite of `(B, B′, F_X, V_Y)` and `(B′, B, V_X, F_Y)` is `(B, B, V∘F, V∘F)`; the library has the cotype formula with no sign and the watches for `(B′, B, V_X, F_Y)` and `(B^t, B′^t, F_Y, V_X)` | true | C01 on the Setting |
| 3.9, 3.12 | zero pair; `𝔾_m`; `ℚ`; the count of classes | nine instance arguments at `p` and five away from it in the Duality file, fourteen in all; `(B^t)^t = B`; `ℚ` shows that torsion is needed | true | none |
| supplier unit | `ℙ¹`, `S = {∞}`, `ω₀ = dt`; `S = {0, ∞}`, `dt/t`; `S = ∅`; `k` finite | `t^(−m′−1)·t^m·dt = −u^(m′−m−1)·du`, residue `−1` exactly at `m′ = m`; `(1, 1)` pairs to `1 − 1 = 0`; for `S = ∅` the quotient is `0` and the dual has dimension `g`; `K^h/k[t]` countable against `k^ℕ` | true | none |

## Supplier citations

Read at the suppliers' current texts: the family's roadmaps on the main branch of the board (their designs,
unchanged since round 1; NeronModelsAndHeights now also as a package, whose §1.1 was read again);
DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses at the heads of their open pull
requests; the others on main of the roadmap repository.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1(a) | yes | yes | end maps over every ring; `ι_∞ = ι_0 ∘ invert`, in the package text as well |
| 0.11 | CrystalsAndSyntomicWindowsPartII §1.2(a), *Laurent examples* | yes | yes | (PB), `π x = c_0` |
| 0.13 | SchemeAndStackFoundations Layer 3 (completed cohomology with supports) | yes, the unit of this package | yes | C02 for the id |
| 0.13 | JacobianChallenge §B.2 | yes | yes | "Serre duality through the trace" |
| 0.13 | NeronModelsAndHeights §1.1(b) | yes | yes | the line, its torus and ends |
| 0.13 (prose) | EtaleCohomologyFoundations §F.2.5; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | compared only: compact-support cohomology; residue characters on completion-valued adeles with the product formula |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) stalk `A(O^sh)`, (c) pull-back |
| 1.1 | CrystalsAndSyntomicWindowsPartII §§1.2(a), 1.2(b), 1.2(e) | yes | yes | |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1(e), (f) | yes | yes | pockets; the pocket of a group |
| 1.1 | AbelianDualityOnTori §§1.1, 1.2(b), 1.5(b), 2.8(c) | yes | yes | specialization maps go from the stalk at `x` to that at a generisation |
| 1.1 | AbelianDualityAndLifting §1.1(a); NeronModelsAndHeights §1.1(a) | yes | yes | |
| 1.2 | SchemeAndStackFoundations §§2.6 and 2.10 | yes | yes | `quasiCoherent_topology_comparison` |
| 1.2 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | yes, at the open head of RankGapsOnThickCrosses | yes | cited by title |
| 1.2 | CrystalsAndSyntomicWindowsPartII §§2.4 and 2.7 | yes | yes | clauses (6)–(10) as numbered; the Theorem "(Cart) holds" |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e) | yes | yes | |
| 1.2 | AbelianDualityOnTori §§2.6(a), 2.7(c), 2.8(b)–(d), 3.10(d) | yes | yes | 3.10(d) gives `χ = f ∘ g` |
| 1.3 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, a smooth curve, not asked proper |
| 1.3 | AbelianDualityOnTori §3.11(b); CrystalsAndSyntomicWindows §1.1(f)(ii); CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes | |
| 2.4 | CrystalsAndSyntomicWindows §§2.3(h), 2.3(i), 3.4 | yes | yes | 3.4 (1)–(3); its status there is given the degree of Verschiebung |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.4, 2.8, 3.5(c), 3.5(e) | yes | yes | (Cart)(2) asks no smoothness: C01 |
| 2.4 | AbelianDualityAndLifting §§1.1(b), 1.1(g), 3.5(a), 3.5(c), 3.6(a); AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) | yes | yes | |
| 2.5 | CrystalsAndSyntomicWindows §2.3(h); CrystalsAndSyntomicWindowsPartII §§1.2(a), 2.4, 3.5(c); AbelianDualityOnTori §2.6(a) | yes | yes | |
| 2.6 | CrystalsAndSyntomicWindowsPartII §§1.2(b), 3.5(c); AbelianDualityAndLifting §§3.5, 3.6(a), 3.6(b) | yes | yes | `δ^(p−1)x = x − (πx)^p` |
| 3.7 | AbelianDualityOnTori §§1.1, 2.8(b), 3.10(c); AbelianDualityAndLifting §3.6(d) | yes | yes | |
| 3.8 | AbelianDualityOnTori §§2.6(a), 2.6(c), 2.8(b), 2.8(d), 3.10(c), 3.10(e) | yes | yes | a bend of `B′` to `B` over `(V, F)` is in the direction 3.10(c) asks |
| 3.8 (Check) | AbelianDualityAndLifting §3.5(a) | yes | yes | |
| 3.9 | AbelianDualityOnTori §§1.1(c), 1.1(d), 1.3(c), 1.4(b), 1.5(b), 2.6(b), 2.6(d), 2.8(e), 3.9(b)–(e), 3.10(c), 3.10(e), 3.11(c), 3.11(d), 3.12(c); §3.11(a) for a Check | yes | yes | 3.12(c) takes `D(U_p)` finitely generated, as step (iii) has it |
| 3.9 | AbelianDualityAndLifting §§1.1(b), 2.3, 2.4, 3.5(a)–(c), 3.6(c), 3.6(e); AbelianDualityAndLiftingPartII §1.2(e); CrystalsAndSyntomicWindows §3.4; CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(d), 3.5(e) | yes | yes | (UV) over a principal ideal domain |
| 3.12 | SchemeAndStackFoundations Layer 2 (torsion of cohomology above the non-torsion locus) | yes, at the open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | its case with no point of large closure is (RE) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | |
| 3.12 | AbelianDualityOnTori §§2.6(d), 2.8(e), 3.10(c), 3.11(e), 3.12(d) | yes | yes | (e) and (d) take no class |
| 3.12 | AbelianDualityAndLifting §§2.4, 3.5(b), 3.5(c); AbelianDualityAndLiftingPartII §1.2(e); CrystalsAndSyntomicWindows §3.4; CrystalsAndSyntomicWindowsPartII §§2.4, 2.8, 3.5(d) | yes | yes | (b′) and (c′) are the forms over every base; (Pulse) holds given (Dual), (Rig), (FV) and (AS), as the route of 3.12 says |
| SchemeAndStackFoundations 3.9 (the unit) | JacobianChallenge §B.2 | yes | yes | the `k`-linear residue, the trace on repartition classes, the residue theorem, Serre duality for quasi-coherent sheaves |

## Checks of direction and sections

```text
depcheck: 161 roadmaps, 1031 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
sections: 0 finding(s) against 650057761153 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 10 of 10, table above. No `set_option`, no `lemma`, no sorry'd data, one module
  docstring, a docstring on every declaration.
- Targets read: 13 sections (0.11, 0.13, 1.1–1.3, 2.4–2.6, 3.7–3.10, 3.12) with every clause, and the unit
  added to SchemeAndStackFoundations; 19 rows of computed instances above.
- Checks tested: the README's 40 and the unit's 4; none false, none vacuous, none a restatement of its
  definition.
- Locators verified: tate1968, Theorem 2 and Theorem 3 with its Corollary (p. 155), Theorem 5 (p. 158) and
  its Corollary (p. 159), pages read from the running heads; MilneADT III, Theorem 5.1 (p. 267), Theorem 8.2
  (p. 290), Theorem 9.4 and Corollary 9.5 (p. 297), Corollary 9.7 (p. 298); Suz20 Theorem 3.1.3 (p. 40);
  OAI26TCD Section 13.2.1 (p. 64); OAI26lib, the Duality file whole (nine classes at `p`, five away from it,
  the two watches, the composite, the instance) and eight further files at the commit of the references.
- Pinned declarations opened: `LaurentSeries.contract` (modulus in `ℕ+`, residue in `Fin d`) and its
  coefficient formula, `LaurentPolynomial.toLaurentSeries`, `TauCeti.LaurentSeries.residueForm`,
  `residueForm_single_right`, `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsStrictlyHenselianLocalRing`,
  `LaurentPolynomial.instIsPrincipalIdealRing`,
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
  `TauCeti.finsum_repartitionDualComponent_eq_zero`,
  `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`; Mathlib
  `AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.
- Supplier addition: the unit stands after §3.8, the last unit of Layer 3 of SchemeAndStackFoundations on
  main, in that layer's form (a heading, prose with an inline needs line, Checks); it is general (every
  smooth projective geometrically irreducible curve, finite set of points and vector bundle), carries no
  record line and no gap, cites Tate only with locators this README gives, and its statement follows from
  §§2.6, 2.10 and 3.1 there with JacobianChallenge §B.2. No roadmap, Mathlib or Tau Ceti states it (searched
  by object: the two-end quotient and its duality occur in this package only).
- Ownership: the Lean names of this file occur in no other roadmap on main, open pull request or board
  package; the criterion of 1.1(f) and the grid lemma of 3.7(a) are stated by no other roadmap.
- Policy: no machine path, pull-request number, process narrative, gap or HTML comment in the README, the
  Lean file or the unit. The pull request changes only the package's folder.
- Merge order: the order on the board's main branch lists AbelianDualityOnTori two lines above this roadmap
  and every other supplier earlier; Part I takes nothing from this roadmap.

Filed text: 13 sections compared (scope and notation, §§1–10, the Addition of §2, "Not in this entry"); departures: none

## Not verifiable

- The Lean file was not elaborated in this pass; the comparison rests on the elaborated types recorded at
  this head, the file being unchanged since it was last built.
- Eight files of OAI26lib that no pass has opened (LawEt, PocketLaw, Trace, Grid, Weave, Grids, Lock, QC):
  the README's statements for them were checked as mathematics.
- The seven suppliers of the family exist on the board only; a later package of one of them may renumber a
  clause.
- The published numbering of Suzuki's article against arXiv v4, which the manifest says was not compared.

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), p. 297: the source says the word "the" twice at the start of the clause on kernels; it should be once; affects nothing.

## For the human reviewers

- **Licence.** `sources.toml` records the formal library and the manuscript (raw files of a public repository under the Apache licence, machine-written) with the class "author-page", and Milne's book, fetched from its author's page, as "open-repository".
- **Scope of a filed convention.** The filed notation (board issue 45409) puts sheaves on the collection's own étale site, with a bridge; the README, like Part I, states everything on Mathlib's small étale site and records the library's comparison.
- **Suppliers not yet in the roadmap repository.** Seven supplier roadmaps of this family are designs or packages on the board only; this roadmap cannot be ported before them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7c898cbecd21f0073c708b4f08e9a4d22cb59c23", "job": "RT-AbelianDualityOnToriPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
