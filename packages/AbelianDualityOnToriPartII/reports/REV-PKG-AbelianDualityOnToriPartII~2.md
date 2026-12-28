<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48280#issuecomment-8142098437 -->
Review (claude) of d64559b

Verdict: accepted

**Source independence:** 21 passages compared with 5 sources, none shared; largest share OAI26lib, 13 of 27 source citations in the README; OAI26lib is a Lean library with no table of contents, and against its file list the roadmap's order is the one its needs lines force, with Layer 0, 0.13 and 3.12 the roadmap's own: independent.

**Research link:** The residue character and the Frobenius and Verschiebung steps prove at `p` the duality that the formal proof of function-field BSD in OpenAI (2026) takes over the torus; README 3.10 sets it beside Milne (2006), III §§5, 8, 9, and Suzuki (2020), and the supplier unit rests on Tate (1968). Rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's unrefereed laws, pockets and torus-duality assembly. The field is algebraic geometry and arithmetic duality; Tate's residue theory is in Annales scientifiques de l'École normale supérieure, series 4, volume 1 (1968), verified in the article. The native extension uses that theory and pinned Laurent/cohomology APIs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: this round found no finding. Of the four findings of round 1, three are repaired (the Part I supplier can now be read and every citation of it resolves; the route of 1.2 (a) no longer calls `dlog` a modeled law; 3.10 (d), (e) carry the filed clauses again), and the fourth, on the étale site, was disputed by the repair with evidence that I checked and found correct, so it is not raised again. The Lean file elaborates with `sorry` as its only warning and no theorem in it is padding. There are two small corrections and three format notes, none blocking.

## Earlier findings, one by one

**F01 (P1, Part I unavailable): repaired.** The accepted design of AbelianDualityOnTori is on the board's main branch at `packages/AbelianDualityOnTori/design/README.md` (its `design/review.json` reads `accepted`, 0 findings), and the merge order of that branch lists `AbelianDualityOnTori` at line 561, two lines above `AbelianDualityOnToriPartII` at line 563. I read that README and resolved every clause this package cites (table below). The three statements round 1 singled out read there: §2.14 "for every prime `p` and every prime `ℓ ≠ p`, Top(p, ℓ) holds; hence the top class (1.4 (b)) holds"; §3.11 (e) "a trace calibrated for `h`, with no further hypothesis, and it is rich"; §3.12 (d) "The conclusion of (c) holds with none of its four class hypotheses". The two words that did not match Part I are repaired: 1.1 (f) now reads "the specialization maps of AbelianDualityOnTori 1.2(b)", and the Conventions read "recalled in AbelianDualityOnTori 3.9(a)". The copy of `merge-order/ORDER.txt` at this package's own head still lacks the Part I line (it predates the insertion); nothing in the package depends on that copy.

**F02 (P2, `dlog` called modeled): repaired.** The route of 1.2 (a) now reads "`power` is modeled (1.1(e)) … `dlog`, `wild` and `scale z` are made from their leads (make, 1.1(e)) … `dlog` is not modeled: a homomorphism `𝔾_m → 𝔾_a` over `U_p` is given by a Laurent polynomial `h` over `G_p` with `h(XY) = h(X) + h(Y)`, and comparing the monomials `X^i·Y^i` gives `h = 0`, while `dlog₁ T = 1`." I recomputed it: the coefficient of `X^i·Y^i` is `h_i` on the left and `0` on the right for `i ≠ 0`, and `h_0 = 2·h_0`, so `h = 0`; at the seed `T` of `𝔽_p(T)`, `dlog₁ T = T⁻¹·T = 1 ≠ 0`. The pattern "modeled" occurs nowhere else in a route for a law that is not a homomorphism of group schemes.

**F03 (P1, the filed "collection's étale site"): disputed by the repair; the dispute holds, and the finding is not raised again.** The filed Notation (board issue 45409) fixes the site by a citation: "the collection's étale site (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1–2)". At that roadmap's open head, its Conventions put every sheaf on `AlgebraicGeometry.Scheme.smallEtaleTopology` (README line 55), and its §1.2 (lines 166–209) defines the sheaf of points `A_s` on `X_ét` and says the formal library's own site is transported by `StatementComparison/EtalePullback.lean`. Part I's accepted Conventions say "every statement here is made on Mathlib's site, so no bridge enters", and the filed headline is "the instance of Part I's duality class (Part I §9(e))", so the headline is a statement on that site. The filed site is therefore carried as the citation of its owner, which the rules on the filed text count as carried. I also opened the comparison file the new Conventions sentence names, at commit 25d68c0: `isoH (A : Obj X) (n : ℕ) : A.H n ≃+ H (sh A) n`, `isoH_map`, `isoH_pull` and `isoH_conn` are there with the content the sentence gives (file lines 110–186), so the sentence is true. The filed "bridge of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2(e)" names nothing at that roadmap's head (its §2.1 is the description of `Ш`); the package's 1.3 keeps the remaining filed clause ("The formal library's term takes (QC) and (Cart)"). The one difference from the filed wording is recorded under `## Verified sound`, and the disagreement between the two rounds is listed for the human reviewers.

**F04 (P2, 3.10 lost filed clauses): repaired.** 3.10 (d) now states "(a) the kernels of the pairing of `H¹(U, B)` with the torsion of `H¹_c(U, A)` are exactly the divisible subgroups; (b) if `Ш(K, A)` is finite, the completion `H⁰(U, A)^` is dual to `H²_c(U, B)`", and 3.10 (e) "`RΓ(U, N^CD) ≅ RΓ_c(U, N)^SD[−1]`" and "a distinguished triangle whose third term is the rational Tate module of the maximal divisible part of `H¹(X, A∨0)`". Each agrees with its source at the locator: MilneADT III, Theorem 9.4 (p. 297; MilneADT lines 10639–10644), Corollary 9.7 (p. 298; lines 10675–10682), II, Proposition 5.1 (b) (p. 197; line 7251) and Theorem 5.2 (c) (p. 199; line 7303); Suz20 Theorem 3.1.3 (p. 40; lines 1856–1863), Theorem A (p. 3; lines 117–123) and Theorem 3.4.1 (5) (p. 61; lines 2744–2745).

**C01 of round 1 (the id §3.9): stands as C01 below.**

## C01 — Seven changes add a section 3.9 to SchemeAndStackFoundations, so the second to merge renumbers its addition and its citations.

The supplier unit of this package takes §3.9, the next free id after §3.8 on main. Pull requests 8224, 8268 and 8864 and the board packages DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartIV and TwistedBundlesAndHermitianPencilsPartV each add a §3.9 with another subject (pull request 8864, for instance, "surjectivity of Pic along flat monomorphisms"). None of them states the residue duality of completed cohomology with supports, so there is no second owner; only the number is contested. When the order is settled, the later addition takes the next free id, and here the citations to follow it are those of 0.13, the closing paragraph of 1.2, the Statuses convention, the Scope list, the contract `From TauCetiRoadmap.SchemeAndStackFoundations` and the reference [tate1968].

## C02 — "The collection" and "the tree" are used without being introduced.

A reader of the Summary meets "The collection's form of this theorem, under fourteen named classes, is stated too" (line 31) with nothing before it that says what the collection is; the Conventions then speak of "the collection's Lean development" and of "the formal library OAI26lib" as if they were two things. In the route of 3.12 (a) (line 1111), "stated for the tree's objects" uses a word the README defines nowhere. Say at first use that the collection is the OpenAI Math Release collection whose formal library is OAI26lib, and replace "the tree's objects" by what is meant (the objects of the roadmaps cited, on Mathlib's small étale site).

## N01 — Dotted names in code font look like declarations of this roadmap and are not.

`D.ink`, `D.G`, `f.compact`, `f.pocket`, `c.pt`, `c.versch`, `U.E`, `P.basis`, `e.lift` and the like are the formal library's field notation used as mathematical notation; `Suggested.lean` declares none of them. One sentence in the Numbering convention, beside the list of labels, would say so.

## N02 — The manifest locates OAI26lib by line ranges of three files.

`sources.toml` gives "Duality.lean lines 106-153", "QC.lean lines 15-17" and two ranges of the assembly file. They are the files' own lines at a fixed commit, so they can be found; the declaration names the README already uses (`watch_both`, `test_char`, `duality`, `theory`, `Flat.Theory.functionBSD`) would serve a reader better.

## N03 — The needs lines name the family's roadmaps without section ids.

Each `*Needs:*` line sends the reader to the layer's Dependencies paragraph for the ids of AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts, AbelianDualityAndLifting and its Part II, and NeronModelsAndHeights. The ids are there, written with the roadmap's full name and a sign; once those roadmaps are in the content repository the ids could stand on the needs lines themselves.

## Verified sound

**Principles.** No shortcut by route (0.11 is stated for every commutative ring, the supplier unit for every field and every vector bundle), no roadmap planned again, no copied passage, no algorithm, no `sorry` in a definition, no `set_option`, no machine path, no pull-request number in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.AG"` and `core = true`, as it should.

**Elaboration.** `lake env lean` on `packages/AbelianDualityOnToriPartII/Suggested.lean` from the content checkout: exit 0; the only output is six warnings `declaration uses 'sorry'` (lines 76, 82, 88, 95, 114, 121). The elaborated types of the ten declarations carry `(R : Type u_1) [CommRing R]` (seven) and `(p : ℕ) [Fact (Nat.Prime p)]` (three); none lost a binder, and each agrees with its statement in 0.11.

**Padding probe, all six theorems.** On copies of the file, each `sorry` was replaced in turn by `simp`, `rfl`, `infer_instance`, `simp` with the four definitions unfolded, and `exact?`: every one of the 30 attempts fails (`simp` makes no progress or leaves goals, `rfl` fails, no instance is expected, `exact?` finds nothing or times out). None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: (1) residue duality on the torus with the transposition of `π − 1`; (2) the residue character and the duality of `HC¹(𝔾_a^m)`; (3) the test at `p`; (4) the duality theorem. (1) is stated by the six theorems. (2)–(4) are named in the module docstring as not statable, with the carriers missing; I confirmed at the pins that neither library has pockets, biextensions or universal vector extensions (the only Verschiebung in Tau Ceti is that of elliptic curves, under `TauCeti/AlgebraicGeometry/EllipticCurve/`), and no roadmap module may be imported.

**Adversarial table.**

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11 (a), `residueDiff_eq_zero_iff` | `w = T`; `a` with `a_0` of order `m`, `a_∞` of order `m′`; zero ring | `diff(ι T)(i) = [i=1] − [−i=−1] = 0`. If `diff a = 0`, `a_0[i] = a_∞[−i]` is `0` unless `m ≤ i ≤ −m′`: finite support, so `a = ι(w)`. Zero ring: both sides true. | holds both ways | none |
| 0.11 (a), `residueDiff_surjective` | `f ≡ 1` | `a = (Σ_(i≥0) T^i, −Σ_(j>0) T^j)`: `i ≥ 0` gives `1 − 0`, `i < 0` gives `0 − (−1)`; `diff a ≡ 1` | holds | none |
| 0.11 (b), both dual theorems | `a = (T⁻¹, 0)`, `z = T`; `a = (0, T)`, `z = T` | `⟨a, T⟩ = a_0[−1] − a_∞[1]`: `1 − 0 = 1 = diff a (−1)`; second: `0 − 1 = −1 = diff a (−1)`. For `φ` put `f(i) = φ(T^(−i))`; then `Σ_j z[j]·f(−j) = φ(z)`. | holds | none |
| 0.11 sign at `∞` | `a = ι(1)`, `z = 1`, over `ℤ` | `1 − 1 = 0`; with `+` at `∞` it is `2 ≠ 0` | sign pinned | none |
| 0.11 (d), `torusResiduePairing_wildEnds` | `p = 2, 3`; `a = (T⁻¹, 0)`, `z = T`; general `z` | left: `C₁a = (−T⁻¹, 0)`, pairing `−1`; right: `diff a (−p) − diff a (−1) = 0 − 1`. In general both sides are `Σ_j z[j]·(diff a (−pj) − diff a (−j))`, as `z^p = Σ z[j]·T^(pj)` over `𝔽_p`. | holds | none |
| 0.11 (d), `exists_wildEnds_eq_add_torusEnds_iff` | `a = (1, 0)`; `a = (T⁻¹, 0)`; any `a` with `diff a (0) = 0` | `diff(C₁b)(0) = diff b (0) − diff b (0) = 0 ≠ 1`: `(1, 0)` is not in the image. `C₁(−T⁻¹, 0) = (T⁻¹, 0)`. Recursion `β(pi) = β(i) + diff a (i)`, `β = 0` off `pℤ`: at `i = 0` it asks `0 = diff a (0)`. | holds both ways | none |
| `LaurentSeries.contract` as `π` | the pinned `coeff_contract` | `(contract d f r).coeff k = f.coeff (d·k + r)`; at `d = p`, `r = 0` it is `b[pk]`, the README's `(πb)[j] = b[pj]` | agrees | none |
| 0.13 (b), (c) | `a = (0, S)`, `z = S⁻¹` | `S·S⁻¹·(−dS/S)` has residue `−1`; `diff a (−1) = 0 − 1`. The image of the transpose of `z ↦ z^p − z` is the annihilator of its kernel `𝔽_p`: the classes with `diff a (0) = 0`, as 0.11 (d) finds directly. | agrees with 0.11 | none |
| 1.1 (b), seeds | `T`, `T^p` in `G_p` | `π(T) = 0`, `π(T^p) = T`, `C₁(T^p) = T − T^p`, `dlog₁ T = 1`; the variant `c_0^p` gives `π(T^p) = T^p` | convention pinned | none |
| 1.1 (d), loci | `Spec G_p[X]` | rank over `p`-th powers at a closed geometric point `p² ≠ p` | excluded, as stated | none |
| 1.1 (f) | `j_!ℤ` and `i_*ℤ` on a discrete valuation ring | `j_!ℤ`: specialization `0 → ℤ` injective, a compatible family on a neighbourhood of the closed point is `0`, the only section. `i_*ℤ`: `ℤ → 0` not injective, so the hypothesis excludes it. | consistent | none |
| 1.2 (a), route (changed) | `h = Σ h_i X^i` | `h_i = 0` for `i ≠ 0`, `h_0 = 2h_0`; modeled `act` is `0`, required `dlog₁ T = 1` | repaired sentence true | none |
| 1.2 (a), the Four on sections | `G_p`; `G_p[x]/(x^p − x + 1)`; `G_k` | `(C₁b)[0] = b[0] − b[0] = 0` misses `1`; `C₁(x^p) = x − x^p = 1`; on `G_k^×` the kernel of `dlog₁` is `{cT^i : p ∣ i}`, the image of `power`, and the kernel of `C₁` on `G_k` is `𝔽_p`, the image of `dlog₁` | Checks and Example true | none |
| 1.2 (b)–(d) | `(1, 0)`; the zero trace | `HC¹(𝔾_a) = (L_p × L_p)/ι(G_p)` from the fibre sequence (`H¹` of the three affine terms `0`); `diff (1,0)(0) = 1`, so `signal = f(1)`; a class `y` with `p·y = 0`, `tr y = 1/p` lifts through `HC²(K)` (exactness at `power = p`) and `HC¹(𝔾_a)` (`HC²(𝔾_a) = 0`), so `f` takes the value `1/p`; for the zero trace `signal = 0` | richness is what makes `f` injective | none |
| 1.3 | `p = 2`, `c = T`; constants | `b[1] = b[2]^(1/2) − 1 = 1`, `C₁(T) = −T = T`; `b[0] = e^p` with `e − e^p = c[0]` | holds | none |
| 2.4 | `n = 0`; `𝔾_m` with `J = 0` | zero sequences; `C(dlog₁ T) = π(1) = 1 ≠ 0` | (Cross) is needed | none |
| 2.5, local identity | `n = 1`, `L = M = (l)` | `C₁(z^p w) + (z^p − l z)w = zπ(w) − z^p w + z^p w − l z w = z·C(w)`; in rank `n`, `(Mz)·w = z·(Lw)` because `M = Lᵗ` | holds | none |
| 2.5, detection | — | `dual tr x = χ ∘ asOp` (ℚ/ℤ injective), `y` with `dual tr y = χ`, then `dual tr(cLaw y) = χ ∘ asOp = dual tr x` | route closes | none |
| 2.6 | `X = Y = 0`; the axes | `whistle = dlog₁ a`, (5) reads `C₁(dlog₁ a) = 0`; `shift σ 0 y a = p·a` | consistent with (Cart)(8) | none |
| 3.7 (a), the grid | the README's integral grid; the general chase | `d²ε = β₂ − β₂ = 0`; the four squares and `t∘m = 0` hold; `δ_L δ_bot(1) = [α]`, `δ_top δ_R(1) = [−α]`. In general `∂x_B = −a(x_A)` from `p(∂x_B) = −m u(x_A)`. | sign `−1` confirmed | none |
| 3.8 (c), (d) | `χ` with `χ∘V = 0`; exactness in degrees `2, 3, i ≥ 4` | F-character: `−χ∘U.p = ψ∘basePC`, loom gives `−ψ(basePC x̃) = χ(U.p x̃)`. V-watch: `HC²(V)` onto from `HC²(𝔾_a^n) = HC³(𝔾_a^n) = 0`. F-watch (high): `HC^(i−1)(K)` lies between `HC^(i−2)(𝔾_a^n)` and `HC^(i−1)(𝔾_a^n)`, both `0` for `i ≥ 4`. | signs cancel; exactness as stated | none |
| 3.9, composition | watches `(B, B′, F_X, V_Y)` then `(B′, B, V_X, F_Y)` | Part I 2.6 (c): composite lock is for `(V_X∘F_X, V_Y∘F_Y) = (p, p)`; OAI26lib `test_char` composes in the same order (`f.trans v`) | test at `p` | none |
| 3.9, the classes | OAI26lib `Duality.lean` | nine instance arguments before `watch_both` and `test_char`, five more before `duality`: fourteen | count right | none |
| 3.10 (d), (e) (changed) | a complex with `H⁰ = ℤ` only; `A(K) = ℤ` | `H¹(C[−1]) = ℤ`, `H¹(C) = 0`; the `ℓ`-adic completion `ℤ_ℓ ≠ ℤ` | the restored shift and completion carry content | none |
| 3.12 (a), (b) | zero dual pair; `𝔾_m`; `ℚ` | `cap = 0 : 0 → 0`; `(𝔾_m, 𝔾_m)` is no dual pair, and `HC³(𝔾_m)` has a nonzero class killed by `p` when a rich trace exists; `ℚ` has no prime torsion and is not `0` | hypotheses needed, as stated | none |
| supplier unit §3.9 (i) | the inverse limit | `lim_n Ê_x/m_x^n Λ_x = Ê_x` (a compatible family lies in some `m_x^(−N) Λ_x`), and `Γ(U, E)` injects for `n` large, so `lim_n H¹(X, E(−nD)) = (⊕ Ê_x)/Γ(U, E)` | holds | none |
| supplier unit §3.9, Checks | `ℙ¹`, `S = {∞}`; `S = {0, ∞}`; `S = ∅` | `t^(m−m′−1) dt = −u^(m′−m−1) du`, residue `−1` exactly at `m′ = m`; `(1, 1)` pairs to `1 − 1 = 0`; for `S = ∅` and genus `g ≥ 1` the quotient is `0` and the dual has dimension `g` | true | none |

**Sources, the seeded sample.** 0.11: route written out in full and recomputed above; OAI26lib is cited for the `𝔽_p` case only. 0.13: tate1968, Theorem 2 on the printed page 155 (tate1968 line 243, under the running head "155"), Theorem 3 and its Corollary on p. 155, Theorem 5 on p. 158 and its Corollary on p. 159 (lines 371–377, running head "159" on the next page). 3.9: OAI26lib `CompactSupportDuality/Duality.lean`, `watch_both`, `test_char`, `duality`, `theory` (OAI26lib lines 114–157), with the hypotheses as the README gives them (`Rich tr`, a dual pair, finite generation entering at `duality`). 3.10: MilneADT III, Theorem 5.1 (p. 267), Theorem 5.6 (p. 268), Example 5.9 (p. 270: `dlog` and `C − 1` for `μ_p`, `d` and `C` for `α_p`), Propositions 5.10–5.11 (p. 271), Lemma 8.1 (p. 289), Theorem 8.2 (p. 290), Lemma 8.5 (p. 291), Theorem 9.4, Corollaries 9.5 and 9.7, II 5.1 and 5.2, each read at its locator and saying what 3.10 reports; Suz20 as under F04; OAI26TCD §13.2.1 on the printed page 64 (OAI26TCD lines 3170–3196), which cites Suzuki and Milne for `A[n]` and height-one groups and computes no residue character, as 3.10 (f) says. 1.1, 1.2, 1.3, 2.4, 2.5, 2.6, 3.7, 3.8: their OAI26lib locators are file names; round 1 opened those files and recorded the declarations, and this round rests on that for the files other than `Duality.lean` and `EtalePullback.lean`, which I opened. 3.12 has no source: it is assembled from the owners' sections, resolved below. The author flagged no locator as unverified. All five cited works are in the manifest.

**Library declarations opened at the pins.** Mathlib: `LaurentPolynomial.invert` (`Mathlib/Algebra/Polynomial/Laurent.lean`), `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib/AlgebraicGeometry/Sites/Etale.lean`), `isConservative_pointSmallEtale` (`Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`), `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`), `ShortComplex.ShortExact.δ` (`Mathlib/Algebra/Homology/HomologySequence.lean`), `Abelian.Pseudoelement` (`Mathlib/CategoryTheory/Abelian/Pseudoelements.lean`), `IsRegularLocalRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`). Tau Ceti: `LaurentPolynomial.toLaurentSeries` (`TauCeti/RingTheory/LaurentSeries/LaurentPolynomial.lean`), `LaurentSeries.contract` with `coeff_contract` (`…/LaurentSeries/Ramified.lean`), `TauCeti.LaurentSeries.residueForm` and `residueForm_single_right` (`…/LaurentSeries/CoefficientDuality.lean`), `TauCeti.IsRegularLocalRing.isDomain` (`TauCeti/RingTheory/RegularLocalRing/Basic.lean`), `TauCeti.IsStrictlyHenselianLocalRing` (`TauCeti/RingTheory/Henselian/Strict.lean`), `LaurentPolynomial.instIsPrincipalIdealRing` (`TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean`), `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (`TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`), `TauCeti.finsum_repartitionDualComponent_eq_zero` (`TauCeti/FieldTheory/FunctionField/Differential/LocalComponent.lean`), `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent` (`TauCeti/AlgebraicGeometry/Modules/Differentials/SerreDuality/Quasicoherent.lean`). Every name exists with the namespace the README writes. The residue form of Tau Ceti is a pairing of one Laurent series ring with itself; none of the six theorems is in either library.

**Supplier citations.** "Part I design" is `packages/AbelianDualityOnTori/design/README.md` on the board's main branch; "design" is `packages/<Name>/design/README.md`, identical on that branch and at this head; "main" is the content repository's main branch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1(a) | design, §1.1 | yes | end maps over a ring |
| 0.11 | CrystalsAndSyntomicWindowsPartII §1.2(a), *Laurent examples* | design, §1.2 | yes | `π` for the unit `p`-basis `T` |
| 0.13 | NeronModelsAndHeights §1.1(b) | design, §1.1 | yes | the line, its torus and ends |
| 0.13 | SchemeAndStackFoundations §3.9 | the package's supplier unit | yes | main ends Layer 3 at §3.8; see C01 |
| 0.13 | JacobianChallenge §B.2 | main, "B.2 Serre duality through the trace" | yes | residues, residue theorem |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head (pull request 8864), §1.2 (a)–(c) | yes | sheaf of points, stalks `A(O^sh)`, pull-back |
| 1.1 | CrystalsAndSyntomicWindowsPartII §§1.2(a), (b), (e) | design, §1.2 | yes | (PB), `δ`, stability under strict localisation |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §§1.1(e), (f) | design, §1.1 | yes | pockets, the pocket of a group |
| 1.1 | AbelianDualityOnTori §§1.1, 1.2(b), 1.5(b), 2.8(c) | Part I design | yes | 1.2 (b) "Specialization maps"; 1.5 (b) `K[T, T⁻¹]` principal; 2.8 (c) `endPair` |
| 1.1 | AbelianDualityAndLifting §1.1(a) | design, §1.1 | yes | commutative groups over a base |
| 1.1 | NeronModelsAndHeights §1.1(a) | design, §1.1 | yes | ends |
| 1.2 | SchemeAndStackFoundations §§2.6, 2.10 | main, "2.6 Quasi-coherent cohomology", "2.10 Comparison morphisms between the topologies of a scheme" | yes | (QC) |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement cochains | open head of RankGapsOnThickCrosses (pull request 7685), §2.27 | yes | cited by title, not by number |
| 1.2 | CrystalsAndSyntomicWindowsPartII §§2.4, 2.7 | design: "**Theorem.** (Cart) holds", clauses (6)–(10); §2.7 | yes | the Four |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1(e) | design | yes | compact complexes |
| 1.2 | AbelianDualityOnTori §§2.6(a), 2.7(c), 2.8(b)–(d), 3.10(d) | Part I design | yes | 3.10 (d): `u ↦ f∘u` bijective for `Y` killed by `n` |
| 1.3 | SchemeAndStackFoundations §2.16 | main, "2.16 Tsen's theorem, `𝔾_m` on curves…" | yes | `H^q(𝔾_m) = 0`, `q ≥ 2` |
| 1.3 | AbelianDualityOnTori §3.11(b) | Part I design | yes | `(W_p)`; Part I says this part states it |
| 1.3 | CrystalsAndSyntomicWindows §1.1(f)(ii), CrystalsAndSyntomicWindowsPartII §2.4 | designs | yes | recorded route only |
| 2.4 | CrystalsAndSyntomicWindows §§2.3(h), (i), 3.4 | design: "(h) The map `pc`", "(i) The lift of Verschiebung", 3.4 headline (1)–(4) | yes | 3.4 is T2 given the degree of §3.5(c) |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.4, 2.8, 3.5(c), (e) | design | yes | 2.8: (Cross) for `J = dV`, no class |
| 2.4 | AbelianDualityAndLifting §§1.1(b), (g), 3.5(a), (c), 3.6(a) | design | yes | `V∘F = [p]`, `F∘V = [p]` for smooth `G` |
| 2.4 | AbelianDualityAndLiftingPartII §§1.2(b), (c) | design, §1.2 | yes | universal vector extensions |
| 2.5 | CrystalsAndSyntomicWindows §2.3(h); CrystalsAndSyntomicWindowsPartII §§1.2(a), 2.4, 3.5(c) | designs | yes | `π(a^p b) = a π(b)`, (pc on vectors) |
| 2.5 | AbelianDualityOnTori §2.6(a) | Part I design | yes | characters factor and extend |
| 2.6 | CrystalsAndSyntomicWindowsPartII §§1.2(b), 3.5(c) | design | yes | `δ^(p−1)x = x − (πx)^p`; laws of the pulse |
| 2.6 | AbelianDualityAndLifting §§3.5, 3.6(a), (b) | design | yes | biextensions, bends |
| 3.7 | AbelianDualityOnTori §§1.1, 2.8(b), 3.10(c) | Part I design | yes | `cap(tr, B)(x)(y) = tr(δ_E x)`, `E` an extension of `B^t` at `y` |
| 3.7 | AbelianDualityAndLifting §3.6(d) | design | yes | row extensions exist |
| 3.8 | AbelianDualityOnTori §§2.6(a), (c), 2.8(b), (d), 3.10(c), (e) | Part I design | yes | the lock criterion (1)–(3); watches compose |
| 3.9 | AbelianDualityOnTori §§1.1(c), (d), 1.3(c), 1.4(b), 1.5(b), 2.6(b), (d), 2.8(e), 3.9(b)–(e), 3.10(c), (e), 3.11(c), (d), 3.12(c) | Part I design | yes | 3.12 (c) asks `D(U_p)` finitely generated, which 3.9 has |
| 3.9 | AbelianDualityAndLifting §§1.1(b), 2.3, 2.4, 3.5(a)–(c), 3.6(c), (e) | design | yes | the classes and their owners |
| 3.9 | AbelianDualityAndLiftingPartII §1.2(e); CrystalsAndSyntomicWindows §3.4; CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(d), (e) | designs | yes | (UV), (AS), (Cart), (Pulse), (RV) |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion above the non-torsion locus | open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864), §2.28 | yes | cited by title; gives (RE) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main, "A0.3 Picard inputs for abelian schemes" | yes | (Rig) |
| 3.12 | AbelianDualityOnTori §§2.6(d), 2.8(e), 3.10(c), 3.11(e), 3.12(d) | Part I design | yes | (e) and (d) are the class-free forms |
| 3.12 | AbelianDualityAndLifting §§2.4, 3.5(b), (c) | design | yes | (b′) over every base with `p = 0`; (c′), "T1 and … not in the formal library", gives the degree with no class |
| 3.12 | AbelianDualityAndLiftingPartII §1.2(e); CrystalsAndSyntomicWindows §3.4; CrystalsAndSyntomicWindowsPartII §§2.4, 2.8, 3.5(d) | designs | yes | "(Pulse) holds given (Dual), (Rig), (FV) and (AS)" |
| unit §3.9 | SchemeAndStackFoundations §§2.6, 2.10, 3.1 | main | yes | affine vanishing; curves are affine or projective |
| unit §3.9 | JacobianChallenge §B.2 | main | yes | trace, residue theorem, Serre duality |

No citation is of a section that does not exist. The downstream sentence "DivisorClassesOnSurfacesOverFiniteFields §10.7" resolves at that roadmap's open head ("10.7 The joints of the formal route").

**Supplier addition.** The unit is general (any field, any nonempty finite `S`, any vector bundle; inseparable residue fields are treated, not excluded), belongs to Layer 3 of SchemeAndStackFoundations (curves), takes the heading form of the layer's last unit (`### 3.8 …`) and the next free id, carries a `*Needs:*` line and no record line, and cites Tate 1968 only with locators this README's references give. Its statement follows from §§2.6, 2.10, 3.1 and JacobianChallenge §B.2 by the route written; an object search of main and the open heads found no other statement of it.

**Dependency check.**

```text
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Every supplier is on main, earlier in the merge order of the board's main branch, or (Part I) directly above this roadmap there. No banned roadmap is cited. The Dependencies paragraphs write every list of another roadmap's sections with the full name and `§§`.

**Duplication and overlap.** No open pull request changes this roadmap or drops an id it cites, and it is no second copy of a roadmap on main. An object search (the two-end residue pairing, completed cohomology with supports, the logarithmic Cartier sequence on the torus, the loom formula) over main and the open heads found no other owner; the "looms" of RankGapsOnThickCrosses are objects of twisted bundles. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap's Lean file.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrossesPartII (the other two lists are empty); the sheaf of points of a group scheme belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and is cited; Godement cochains and torsion above the non-torsion locus belong to SchemeAndStackFoundations Layer 2 and are cited by title; nothing else is shared, and the id §3.9 is contested only as a number (C01).

**Completeness.** Thirteen sections, each with a status and a `*Needs:*` line; every layer ends with Examples and Dependencies; every theorem carries its hypotheses. All 40 Checks were evaluated against their sections (the computed ones are in the table); each is true and separates the stated object from a named wrong variant. The layers are the roadmap's own: Layer 0 and 3.12 have no counterpart in the formal library, and the order of the rest is forced by the needs lines (2.5 needs 1.2 and 2.4; 3.7 needs 2.4 and 2.6; 3.8 needs 2.5 and 3.7; 3.9 needs 1.3 and 3.8), the only free placements being 1.3 and the order of 2.5 and 2.6.

Downstream use: residue duality on the torus (Summary, first headline), 5 clauses: every commutative ring → 0.11 on Mathlib's `LaurentSeries` and `LaurentPolynomial`; the two ends and the sign → `torusEnds`, `torusResiduePairing`; quotient and full dual → the first four theorems; transposition → `torusResiduePairing_wildEnds`; image → `exists_wildEnds_eq_add_torusEnds_iff`.

Downstream use: the test at `p` (3.12 (a)), 6 clauses: rich trace and `cap` → AbelianDualityOnTori §3.10 (c), (d); dual pair, `F`, `V` → AbelianDualityAndLifting §§1.1 (b), 3.5; universal vector extension and pulse → AbelianDualityAndLiftingPartII §1.2 (e), CrystalsAndSyntomicWindowsPartII §3.5 (d); the two exact sequences and transposition → 2.4, 2.5; the two watches → 3.7, 3.8; composite and test → 3.9 (ii), AbelianDualityOnTori §3.10 (e).

Downstream use: the duality theorem (3.12 (b); the statement FunctionFieldLeadingTermsPartII is said to apply), 6 clauses: good compact frame `h` → AbelianDualityOnTori §1.1 (d), a hypothesis; calibrated rich trace → AbelianDualityOnTori §3.11 (e); projective dual pair with `D(U_p)` finitely generated → AbelianDualityOnTori §3.9 (d); test at `p` → 3.12 (a); tests at `ℓ ≠ p` and assembly → AbelianDualityOnTori §§3.12 (d), 2.6 (d); vanishing above degree two → AbelianDualityOnTori §2.8 (e) with (RE) from SchemeAndStackFoundations Layer 2.

**Copyright.** Compared 21 passages with 5 sources: the eleven Milne statements and the three Suzuki statements named above, Tate's Theorems 2, 3 and 5, the manuscript's §13.2.1, the two OAI26lib files opened, and the module docstring of the Lean file against `Duality.lean`. No sentence or list follows a source's wording; the longest shared runs are names of results. Nothing is taken over as it stands (no table, figure or list of examples). The Lean names (`torusEnds`, `residueDiff`, …) are not those of the formal library (`diff`, `diagonal`, `sequences`, `anti`).

Source independence: 21 passages compared with 5 sources, none shared; largest share OAI26lib, 13 of 27 source citations in the README; OAI26lib is a Lean library with no table of contents, and against its file list the roadmap's order is the one its needs lines force, with Layer 0, 0.13 and 3.12 the roadmap's own: independent.

Research link: The residue character and the Frobenius and Verschiebung steps prove at `p` the duality that the formal proof of function-field BSD in OpenAI (2026) takes over the torus; README 3.10 sets it beside Milne (2006), III §§5, 8, 9, and Suzuki (2020), and the supplier unit rests on Tate (1968). Rests on the README and those texts.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's unrefereed laws, pockets and torus-duality assembly. The field is algebraic geometry and arithmetic duality; Tate's residue theory is in Annales scientifiques de l'École normale supérieure, series 4, volume 1 (1968), verified in the article. The native extension uses that theory and pinned Laurent/cohomology APIs.

**Filed text.** Compared with the filed text of board issue 45409, section by section. Notation and scope: carried, the site `cited: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and AbelianDualityOnTori, Conventions` (the filed text names the formal library's own encoding of the étale site; the owners state the same sheaves and cohomology on Mathlib's small étale site, and the Conventions record the library's comparison). §1 → 1.1, reworded. §2 → 1.2, 0.11 and 0.13, with the filed addition as the supplier unit §3.9 (the filed text placed it at §3.3; a unit is appended at the end of its layer). §3 → 1.3, `cited: SchemeAndStackFoundations §2.16`, the library's route kept as recorded. §4 → 2.4. §5 → 2.5. §6 → 2.6. §7 → 3.7 (the grid stated in an abelian category, the filed case named). §8 → 3.8. §9 → 3.9, with its fourteen classes, their owners and the status "T1 given the fourteen classes". §10 → 3.10, `corrected: F04` restored to the filed clauses. Every status is as filed. The end goal of the filed "Why it matters" opens the Summary.

Filed text: 10 sections compared; departures: none

## Beyond the filed text

Residue duality over every commutative ring (0.11) with its six Lean statements; its reading on the projective line (0.13); the proof of (QC) on Mathlib's site (1.2 (b)); the test at `p` and the duality theorem with no class argument (3.12), each input resolved above; the Checks; the Conventions sentence on the formal library's site comparison, read in the source.

## Not verifiable

- The formal library was read as text and not built; of its files, this round opened `CompactSupportDuality/Duality.lean` and `StatementComparison/EtalePullback.lean` and relies on round 1 for the others.
- Suz20 was read in arXiv v4, the version cited; the numbering of the published Nagoya version was not compared, as the manifest says.
- The suppliers of this family are accepted designs on the board, not yet packages; a clause they renumber later moves these citations with it.

Automatic checks set aside as false positives: the seven "no roadmap … on main or in an open pull request" lines for the family's suppliers (each is an accepted design on the board, read above); `D.ink` as a Lean name found nowhere (it is notation, N01); the three lines saying an open revision defines the cited SchemeAndStackFoundations §3.9 (those sections have other subjects, C01).

## Source issues

- **Misprint** in MilneADT at III, Theorem 9.4 (a), printed page 297: the source says "The the kernels of the pairing"; it should be "The kernels of the pairing"; affects nothing.

## For the human reviewers

- Round 1 held the filed "collection's étale site" replaced (P1); the repair disputed it; this round finds it carried by citation (README Conventions, "Groups, sheaves and the site"; filed Notation, board issue 45409). Two reviews disagree.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d64559b9bac87398d644b3c960bf1204fabd014d", "job": "REV-PKG-AbelianDualityOnToriPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
