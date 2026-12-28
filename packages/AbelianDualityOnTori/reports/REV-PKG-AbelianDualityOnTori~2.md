<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8144540192 -->
Review (claude) of f50a2cf

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (Stacks, MilneADT, OAI26lib, OAI26TCD), none shared (longest common runs: six words of a hypothesis in the statement of §F.0.A3 against Stacks Lemma 59.75.5, and seven words describing a formula in the Provenance against OAI26TCD §13.2.1; the formal library's docstrings on tameness and Top share no run of more than three words with 1.3 and 1.4); largest share OAI26lib, 64 of 82 locators; contents compared with OAI26lib's folders: independent, each section draws on several folders and the order of the layers is forced by §§1.3 → 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.11.

**Research link:** The duality class is the form, in the OpenAI formal library, of duality for abelian schemes over an open curve over a finite field (Milne, 2006, II Theorem 5.2 and III Lemma 8.1; Suzuki, 2020), which OAI26TCD §13.2.1 (2026) uses for the Birch–Swinnerton-Dyer formula over function fields; rests on the README's Provenance and on OAI26TCD and Milne, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: the duality class, calibrated trace and step away from `p` are carried by the OpenAI formal library (github.com/openai/math, read at commit 25d68c0). Field: arithmetic geometry. Background refereed: Suzuki, Nagoya Math. J. 240 (2020), venue read in OAI26TCD's bibliography. No author matches. Lowest rung far above the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: both findings of the first review are repaired, the passages the repair changed or added hold up under recomputation, and no stated result, Check or route sentence was found false. `Suggested.lean` elaborates with `sorry` as its only warning, its one theorem resists six one-tactic probes, and every supplier citation was resolved again at the suppliers' present heads. There are three small corrections and four format notes, none blocking.

## The findings of the first review

- **F01 (the citation of the supplier clause that defines conditions): repaired.** Clause 1.5 (a) now reads "The unit condition on `𝔾_m` (a condition in the sense of CrystalsAndSyntomicWindowsPartVI §1.1 (g)) takes at each end the kernel of `ord_v`, arithmetic and geometric: base change maps the first kernel into the second and `φ` preserves the second, since neither changes orders." The line of needs of 1.5 and the Dependencies of Layer 1 name that roadmap for §1.5, the contract reads "conditions (g), of which the unit condition of 1.5 (a) is one", and Scope and ownership lists "conditions". I read clause (g) at the head of the supplier's board package: subgroups `ar_v ⊆ A(tip_v)`, `geo_v ⊆ A(tipᵍ_v)`, the first mapped into the second by base change, the second stable under `φ`; the two kernels of `ord_v` satisfy both requirements.
- **F02 (a source locator in an added supplier section that neither README gave): repaired.** The entry for §R02.4.10 under `### From TauCetiRoadmap.ArithmeticGaloisDuality` now ends "its route uses that positive-degree cohomology of a profinite group is torsion (Stacks, Lemma 59.57.6, Tag 0DV3)". The lemma says this (Stacks line 4191, part (1)). I compared every locator of the four units with the README again: Milne II Proposition 2.3 (d), Lemma 2.4, Proposition 2.6, Theorem 3.1, Corollary 3.3, and Stacks Tags 0GJ2, 0GJ5, 0GJ7, 0GKC, 0DV3 are all given by the README.
- The small corrections C01–C07 and the format notes N03, N04 of the first review are applied; each new sentence is in the adversarial table below. N01 and N02 asked for nothing at this stage and stand as N01 and N02 here.

## C01 — Three sections the README cites exist only at open revisions of their roadmaps, and two of those revisions give one number to different sections.

A reader who opens SchemeAndStackFoundations or GaloisActionOnEtaleCohomology on main finds none of them. The torsion statement behind (RE) (SchemeAndStackFoundations §2.28, Conventions and Scope) and the Frobenius fibre sequence (GaloisActionOnEtaleCohomology §2.7 (a), Conventions, 1.4, Scope) are written by pull request 8864 of the roadmap repository (DivisorClassesOnSurfacesOverFiniteFieldsPartIII); the section on Godement cochains on the small étale site, now on the lines of needs of 1.13, 2.8 and 3.11, is §2.27 at pull request 7685 (RankGapsOnThickCrosses). I read all three at those heads and each states what is used. At pull request 8864, §2.27 is another section (*Cohomology of henselian local rings with arbitrary coefficients*), and at pull request 7685, §2.28 is another section (*Divisor sequences and Euler characteristics along nilpotent ideals*), so one of the two will renumber.

The README already does what a package can: it names each of the three by its title and by the roadmap that writes it, which survives a renumbering. What remains is for the port: the description of the pull request names those two revisions as the ones these sections come from, and the two ids §2.28 and §2.7 (a) follow whatever numbers the sections take.

## C02 — The contract with AbelianDualityAndLifting no longer lists §2.4, which Scope and ownership and the Provenance still cite.

Scope and ownership says "the isogeny statements, the dual, biextensions … (AbelianDualityAndLifting §§1.1, 2.3, 2.4 and 3.6, and its Conventions)", and the Provenance names "the class of the dual of AbelianDualityAndLifting §2.4" as an argument of the formal library's term for the extension criteria. The paragraph `### From TauCetiRoadmap.AbelianDualityAndLifting` goes from §2.3 to §3.6; the accepted design's contract had "§2.4 the dual" between them, and the filed text (board issue 45408, paragraph "Owned elsewhere") lists "the class of the dual (§4)". The filed citation is still carried, in Scope and in the Provenance, and no statement or route of this part uses §2.4, so nothing is lost mathematically; the two lists disagree. Add "§2.4 the dual, named in the Provenance as an argument of the formal library's extension criteria" to the contract paragraph, as it already says of (Rig), which is used in the same way.

## C03 — The entry for FunctionFieldLeadingTerms under Downstream consumers is out of date.

It lists "§§1.1, 1.1 (a)–(c), 1.2 (a), 1.3 (a)–(c) and 2.7 (b)". The contract of that roadmap's package on the board (its `### From TauCetiRoadmap.AbelianDualityOnTori`) takes §1.1, §1.2 (a), §1.3 (a)–(e), §1.13 and §2.7 (b): it follows the route of §1.13 for its own comparison over `k_p` and uses 1.3 (d) and (e). Write "§§1.1, 1.2 (a), 1.3 (a)–(e), 1.13 and 2.7 (b)".

## N01 — The lines of needs name the four family suppliers without section ids.

"The sections of CrystalsAndSyntomicWindowsPartVI … that the Dependencies of this layer list for this section" is a pointer; the Conventions say why. The four suppliers now have package texts on the board with the cited ids unchanged (§§1.1, 2.3, 3.6), and the dependency check reads all four edges from the Dependencies paragraphs (tested: with the roadmap placed above them in a copy of the merge order, the check moves it back after CrystalsAndSyntomicWindowsPartVI and names the other three). When those roadmaps reach the roadmap repository the lines of needs take the signed ids.

## N02 — EtaleCohomologyFoundations §F.9 is added by this package, by pull request 8224 of the roadmap repository (there *Gerbes neutralised along a closed subscheme*) and by the board package TwistedBundlesAndHermitianPencilsPartIV: the second to merge renumbers its addition and its citations.

## N03 — "It reaches its joint through the theorem of Kato and Trihan" (Downstream consumers) uses a word of DivisorClassesOnSurfacesOverFiniteFields that this README does not define; "the input that the formula follows once one primary part of Ш is finite, which that roadmap takes from the theorem of Kato and Trihan" would say it in the Summary's words.

## N04 — Three pointers of small weight: the statement of 3.12 (c) uses traces and extensions at a point (3.9 (a), (b)) while its line of needs reaches §3.9 only through §3.10; the Check of 1.13 on the torsion hypothesis cites EtaleCohomologyFoundations §0.8, which is on no line of needs (it could cite §F.2.5, which is, or say "used by this Check only"); the Check of 1.5 writes "`φ(βT³)` … in the Check of the Conventions", where that Check computes `φ(βT)`.

## Questions for the author

- Do Suzuki's Theorem 3.1.3 and Proposition 3.2.1 carry the same numbers in the Nagoya version? The manifest says the numbering is that of arXiv v4 and that the published one was not checked; I read neither version this round beyond the manuscript's citation of them.

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.5 (a), repaired: the unit condition is a condition of the supplier's (g) | `1 + T`, `T`, `β + T` over `𝔽_8`; the variant `geo_v = L_k^×` | `ord(1 + T) = 0` before and after base change; `φ(β + T) = (β² + β) + T`, order `0`; `T` has order `1`, in neither kernel; `L_k^×` is also stable under `φ`, so the kernel has to be named, as it is | true | none |
| 1.2 (a), added comparison with `CategoryTheory.Sheaf.IsFiniteLisse` | constant `ℤ` over `Λ = ℤ`; constant `ℤ/ℓ`; `j_!(ℤ/2)`; group law on a constant sheaf | definition at the pin: locally constant with values in `ModuleCat.isFG Λ`; `ℤ` finitely generated, infinite: finite lisse there, not lisse here; a finitely generated `ℤ/n`-module is finite; `j_!`: stalks `0`, `ℤ/2`, neither; a map `E × E → E` of constant sheaves on finite sets is a locally constant function, so constant on a finer cover | both directions true | none |
| 1.2 (c), new citations for "proper and étale, hence finite" | `S ⊔ S → S`; generic point of a strictly henselian trait; `Spec ℂ → Spec ℝ` | instance at the pin needs `FormallyUnramified` and `LocallyOfFiniteType`, both given by Mathlib's étale instance; first map: finite, `2` lifts, `1` through the marked point; second: not proper, `0` lifts; third: `ℝ` is not strictly local, no section | true | none |
| Conventions, added sentence: goodness of `GM_p` from §R02.4.10 (a) | `U = U_p`, degree-one points | `K̂_i ⊗ k̄ = 𝔽_p((T)) ⊗ k = ⋃_m 𝔽_(p^m)((T)) = L_k`; `W`, `h` of the unit are `fibre(1 − Φ)`, `hs` of the compact frame; (a) is stated for either Frobenius | true | none |
| §R02.4.10 with the added sentence on `RΓ` | Godement sections; `n = 6`, `(T, 1)`; degrees `2`, `3` with orders `−1`, `1` | `Γ(Y, G⁰F) = ∏ F_y` is exact in `F`, hence each `Γ(Y, GⁱF)`; cocycle identity `d(a₂, −u₂) = (n a₁, n u₁ − z)` gives `δ_h(z) = −n t`, `n·w(t) = deg z`; traces `1/6`; `−2 + 3 = 1` | true | none |
| 1.1 Comparison with §D7.5 added | fibres of restriction | §R02.4.5 and §D7.5 on main both present `C_c(G_(F,S), M)` as a fibre over the local terms; the README claims the shape only | true | none |
| 1.1 (e), 2.8 (c) | `(T, T⁻¹)`, `(T, 1)`, `(T, T)` | units of `G_p` are `cT^i` with restrictions `(cT^i, cT^(−i))`: the first pair is global, order sum `0`; the others are not, sums `1`, `2` | true | none |
| 1.3 (b)–(e) | `n = p`, `1`, `0`, `ℓ ≠ p`; `g = 0` | `T` not a `p`-th power in a separable closure of `𝔽_p(T)`; `n = 1`: onto, kernel `0`; `gcd(0, p) = p`; `x^ℓ − c` has derivative `ℓx^(ℓ−1)`, a unit; rank `n^0 = 1` | true | none |
| 1.4, 2.14, §R02.4.9 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`; `μ_ℓ`; `ℓ = 1` | coinvariants of `p^(±1)` on `ℤ/ℓ`: orders `2, 1, 3 = gcd(ℓ, p − 1)`; `#μ_ℓ(𝔽_p) = 2, 1, 3`; trivial action on `H²_c(μ_ℓ) = ℤ/ℓ`, order `ℓ`; `ℓ = 1`: all groups `0`, `#H³_c(μ_1) = 1` | true | none |
| 1.5 (c) and Checks | `T + T²`; `ℤ[√−5]`; `R = K = ℤ` | orders `1`, `−2`, sum `−1 ≠ 0`; class number `2`; `Pic ℤ = 0` | true | N04 |
| 1.13, §F.9 | degree `0`, `ℤ/ℓ`; `𝔸¹ ⊂ ℙ¹` over separably closed `k`; `K^h_0` against `𝔽_p((T))` | kernel of `ℤ/ℓ → (ℤ/ℓ)²` is `0`; `H⁰(𝔸¹) → H⁰(K^h_∞)` bijective, `H¹(K^h_∞) = ℤ/ℓ` between `H¹(𝔸¹) = 0` and `H²(𝔸¹) = 0`, so `H¹_c = 0`, `H²_c = ℤ/ℓ`; countable against uncountable, restriction of Galois groups onto (separably closed in the completion) and injective (Krasner) | true | N04 |
| (RE) from the torsion statement | a field (`d = 0`); `K[T, T⁻¹]` (`d = 1`) | no point has a closure of dimension above `d`, so the hypothesis on stalks is empty and `H^i` is torsion for `i > d`; Galois cohomology in positive degree is torsion | true | C01 |
| 2.6 (b), (c) | `d(x) = n·y`; `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; composition of locks | `z = z₀ + w`, `n·w = x − n·z₀`; `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `χ′ = χ ∘ g` gives `x′` then `x` | true | none |
| 2.6 (d) and `splits_of_forall_prime_lock` | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3`, `ℓ = 2`; `n = 1` | `Y = 0`: lock at `ℓ` ⇔ `X = ℓX`; `Y = ℚ`: every lock holds, `Hom(ℚ, ℚ/ℤ) ≠ 0`, not onto, so `[AddGroup.FG Y]` is needed and is in the signature; `ℤ/3`: lock at `2` holds, at `3` fails for `χ(1) = 1/3`; a character of a finitely generated group has finite cyclic image | true; README = Lean | none |
| 2.7 (b), 2.8 (d), (e) | `n = p` on `𝔾_m`; `0 → ℤ → ℤ → ℤ/2`, `n = 2`; `ℚ`; `H²(U_p, 𝔾_m)` | `μ_p = 0` on a reduced ring of characteristic `p`; torsion sequence `0 → 0 → 0 → ℤ/2`, not exact; `ℚ` torsion-free and nonzero; `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ` | true | none |
| 3.9 | `A = D = 0`; sign; `ord_0 − ord_∞`; the formal library's `Duality` | all groups `0`; `−tr`, `−d`, `Splits(−d) ⇔ Splits(d)`; `2i/n = 2/4 ≠ 0` at `endPair = 0`; the library's statement has the same two clauses and the same hypotheses (dual pair, finitely generated points) | true | none |
| 3.10 (a), (c) | directions against the supplier's bends | a bend `P′ → P` over `(g, f)` is the supplier's with `X = D′, Y = A′, X′ = D, Y′ = A`; its map of row extensions goes from that of `P` at `y = g z` to that of `P′` at `z` over `f`; flipping a bend `B → B′` over `(f, g)` gives the bend (a) needs | true | none |
| 3.10 (d) | `ℤ/4`, `f(1) = 1/4`; `(ℤ/2)²` | `e = id`; every value killed by `2`, `1/4` not taken | true | none |
| 3.11 (a), (d), (e) | cocycle identity; `(T, 1)`, `(T, T)`, `n = 6` | `hs(a₁) = du₁`, `hs(a₂) + z = n u₁ − du₂`, `d(a₂, −u₂) = (n a₁, n u₁ − z)`, so `δ_hs(z) = −n t` and `tr(cup_n x) = deg(z)/n`; traces `1/6`, `2/6` | true | none |
| 3.12 (a)–(d) | `X = 0, Y = ℤ/3, ℓ = 2`; step (2); `ℤ/ℓ → 𝔾_m` over `𝔽_q` | lock holds while `d = 0` misses two characters; `H³(C(M))` of order `ℓ` with `inv` taking `1/ℓ`, so `Hom(Y, H³(C(M))) → Hom(Y, ℚ/ℤ)` is bijective for `Y` killed by `ℓ`; maps `1 ↦ ζ`, `ζ ∈ μ_ℓ(𝔽_q)`, one homomorphism each | true | N04 |
| §F.0.A3 | `j_!(ℤ/2)`; `Spec k`; an infinite constant sheaf | specialization map `0 → ℤ/2`; finite Galois sets; bijective maps with infinite stalks | true | none |
| Lean binders | `#check @Splits`, `#check @Lock`, the theorem | four and eight binders, all in the types; the unfolded hypothesis reads `∃ x, ℓ • x = x′ ∧ d x = χ`, as 2.6 (c) | README = Lean | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, head of its board package | yes | opening paragraph (fibre, sign `y ↦ (0, −y)`), (a), (b), (c), (e), (f), (i) |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | yes, head of its board package | yes | (a) `k`, returning series, `φ = a⁻¹`, the same Check on `𝔽_8` |
| 1.1 | NeronModelsAndHeights §1.1 | yes, accepted package on the board's main | yes | (a) `G_p`, `L_p`, signs, `ι_e`; (b) the ends as places of degree one |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, pull request 8864 | yes | `A_s`; (a) stalks over the strict localisation; (c) pull-back |
| 1.2 | EtaleCohomologyFoundations §§F.0.1 and F.0.2 | yes, main | yes | locally constant sheaves, "finite lisse sheaves are those with finite values"; finite étale covers |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (specialization maps) | added by this package as §F.0.A3 | yes | locally noetherian case |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, head of its board package | yes | commutative groups over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | stalks |
| 1.3 | AbelianDualityAndLifting §1.1 | yes | yes | (a3) projective abelian schemes |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | `[n]` finite locally free of rank `|n|^(2g)`, étale where `n` is invertible |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | pockets and `C` |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | `G_k` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) conditions |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) principal ideal domain |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | ends and `ι_v` |
| 1.5 | SchemeAndStackFoundations §2.11 | yes, main | yes | `hilbert90` |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | sections are `S`-morphisms |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e) the bank of a pocket takes Godement complexes of global sections |
| 1.13 | NeronModelsAndHeights §1.1 | yes | yes | (b) |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | yes, main | yes | `RΓc` on the torsion domain, computed through a compactification |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (henselian fibre) | added by this package as §F.9 | yes | N02 |
| 1.13 | DefectOfValuedFields §4.1 | yes, main | yes | henselian `K` separably closed in `K̂`; splitting fields of nearby polynomials |
| 1.13 | SchemeAndStackFoundations §2.15 | yes, main | yes | `etale_galois_comparison` |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement cochains) | pull request 7685, §2.27; not on main | yes | `etaleGodement_cohomology`; C01 |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e) maps of pockets |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 2.7 | SchemeAndStackFoundations §2.1 | yes, main | yes | pull-back and direct image |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) end classes |
| 2.8 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement cochains) | as for 1.13 | yes | for (e); C01 |
| 2.14 | EtaleCohomologyFoundations §F.3 | yes, main | yes | `affineArtinVanishing`, no condition on the torsion orders |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (top-degree duality) | added by this package as §R02.4.9 | yes | |
| 3.9 | AbelianDualityAndLifting §§1.1 and 3.6 | yes | yes | dual pairs; biextensions, classes, flips; (d) row extensions exist |
| 3.10 | AbelianDualityAndLifting §3.6 | yes | yes | (b) bends, (d) maps along bends and the Baer sum |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a)–(c), (e), (i) |
| 3.11 | NeronModelsAndHeights §1.1 | yes | yes | (b) |
| 3.11 | SchemeAndStackFoundations §2.16 | yes, main | yes | `curve_Gm_cohomology` |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | as for 1.13 | yes | C01 |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (trace) | added by this package as §R02.4.10 | yes | |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3 and 3.6 | yes | yes | (étale multiplication); (e) (divide) and (realize) over every scheme, the same two statements as restated in 3.12 |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| §F.0.A3 | EtaleCohomologyFoundations §F.0.1 | yes, main | yes | its own layer |
| §F.9 | EtaleCohomologyFoundations §§0.7 and F.2.5; SchemeAndStackFoundations §§2.11 and 2.15 | yes, main | yes | the triangle `j_!j^*K → K → i_*i^*K` for every ring of coefficients; `finite_pushforward_exact`, Gabber, limits |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3 and F.3.0 | yes, main | yes | curve duality over a qcqs base with `n` invertible, for constructible `K` of finite Tor amplitude; the bound `q > 2 dim X` |
| §R02.4.9 | SchemeAndStackFoundations §2.15 | yes, main | yes | |
| §R02.4.10 | ArithmeticGaloisDuality §R02.4.9 | this package | yes | the two-column argument |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15 and 2.16 | yes, main | yes | the profinite form of Hochschild–Serre is stated in §2.15 |

Dependency check: `depcheck: 161 roadmaps, 1012 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED), with the citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII read at pull request 8864.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, EtaleCohomologyFoundations, and of the family FunctionFieldLeadingTerms and AbelianDualityOnToriPartII at the heads of their board packages (the list by results is empty); shared: the étale sheaf of a commutative group scheme, owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, cited here; lisse, pulling and tame coefficients and the comparison of 1.13, owner this roadmap, cited by FunctionFieldLeadingTerms; `(W_p)` as a section, owner AbelianDualityOnToriPartII, cited here; the classes of bounds and of the bridge, owner FunctionFieldLeadingTerms. Nothing has two owners. The four added sections are stated by no roadmap on main, at no open head and in no other board package (searched by object: bijective specialization maps, henselian local fields, `H³_c(U, 𝔾_m)`, Frobenius coinvariants of `H²_c`); EtaleHomotopyTypes on main asks EtaleCohomologyFoundations for the criterion of §F.0.A3 for constructible sheaves of sets, as the README says.

Source independence: 12 passages compared with 4 sources (Stacks, MilneADT, OAI26lib, OAI26TCD), none shared (longest common runs: six words of a hypothesis in the statement of §F.0.A3 against Stacks Lemma 59.75.5, and seven words describing a formula in the Provenance against OAI26TCD §13.2.1; the formal library's docstrings on tameness and Top share no run of more than three words with 1.3 and 1.4); largest share OAI26lib, 64 of 82 locators; contents compared with OAI26lib's folders: independent, each section draws on several folders and the order of the layers is forced by §§1.3 → 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.11.

Research link: The duality class is the form, in the OpenAI formal library, of duality for abelian schemes over an open curve over a finite field (Milne, 2006, II Theorem 5.2 and III Lemma 8.1; Suzuki, 2020), which OAI26TCD §13.2.1 (2026) uses for the Birch–Swinnerton-Dyer formula over function fields; rests on the README's Provenance and on OAI26TCD and Milne, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: the duality class, calibrated trace and step away from `p` are carried by the OpenAI formal library (github.com/openai/math, read at commit 25d68c0). Field: arithmetic geometry. Background refereed: Suzuki, Nagoya Math. J. 240 (2020), venue read in OAI26TCD's bibliography. No author matches. Lowest rung far above the pins.

## Verified sound

- Elaboration: `lake env lean` on `packages/AbelianDualityOnTori/Suggested.lean` prints one message, the `sorry` warning on the theorem (line 74). No `set_option`, no sorried data, `theorem` only, a docstring on each of the three declarations, two Mathlib imports and no other.
- One-tactic probe on the only theorem, six copies (`simp` with the definitions unfolded, `rfl`, `infer_instance`, an anonymous constructor closed by `simp` and `simpa`, `simp_all`, `aesop`): all fail; the unfolded goal is the conjunction of surjectivity and divisibility of the kernel. Not padding. Nothing in the pinned libraries states it (`Polynomial.Splits` is another notion).
- Headlines, from the Summary: the duality statement (3.9 (e), a definition proved in the second part), the calibrated trace (3.11 (d), (e)), the step away from `p` (3.12 (d), with the tame class 1.3 and the assembly lemma 2.6 (d)), compact supports (1.13, 2.14). Only the assembly lemma is statable and it is stated; the module docstring names the others in the same four groups with what each lacks, and the reasons hold at the pins: no pockets, frames or compact complexes, no compact-support étale cohomology, and the abelian sheaf of points only as `AlgebraicGeometry.Scheme.GmEtale` and `AlgebraicGeometry.Scheme.muEtale`. No roadmap module may be imported, so no further statement could be written against the suppliers' carriers.
- Library names opened at the pins: Tau Ceti `AlgebraicGeometry.LocallyQuasiFinite.of_formallyUnramified` (AlgebraicGeometry/Morphisms/LocallyQuasiFinite.lean, an instance under `[FormallyUnramified f] [LocallyOfFiniteType f]`), `CategoryTheory.Sheaf.IsFiniteLisse` (AlgebraicGeometry/Sites/Etale/ModuleSheaf.lean), `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel` (CategoryTheory/Sites/LocallyConstant/Module.lean, `[IsNoetherianRing Λ]`), `TauCeti.IsStrictlyHenselianLocalRing`, `LaurentPolynomial.instIsPrincipalIdealRing`, `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `subsingleton_spec`, `TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`, `TauCeti.FiniteField.galoisGroupEquivZHat`, `TauCeti.zHat.h1AddEquivCoinvariants`, `TauCeti.zHat.cohomologicalDimension_eq_one`, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`; Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (AlgebraicGeometry/ZariskisMainTheorem.lean), the étale-to-formally-unramified instance (AlgebraicGeometry/Morphisms/Etale.lean), `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, the two additive five and four lemmas (Algebra/FiveLemma.lean), the four `CharacterModule` declarations and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`. All present; every backticked name of this roadmap's own (`Splits`, `Lock`, `splits_of_forall_prime_lock`) is declared.
- Sources: Stacks Tags 0GJ2, 0GJ5, 0GJ7, 0GKC, 0DV3 at Stacks lines 6128, 6195, 6219, 6249, 4191; Milne II Proposition 2.3 and Lemma 2.4 (pp. 166–167), Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177), printed pages from the manifest's offset of eight checked against the page markers; OAI26TCD §13.2.1 and Theorem 1.2; and in the formal library at commit 25d68c0 the duality class with its five definitions (CompactSupportDuality/Spec.lean, lines 40–64), tameness and Top (CompactSupportCohomology/Top.lean), `(W_p)`, the existence of a calibrated trace with its four hypotheses and richness (CompactSupportDuality/Trace.lean, lines 49, 142, 153), the exported step with its four class arguments (CompactSupportDuality/Away.lean, lines 175–180), and the closed terms of the tame class and of the duality class with fourteen arguments (Assembly/BirchSwinnertonDyer.lean, lines 174–176 and 295–311): all at the lines the Provenance gives.
- Additions: the four units carry ids free in their layers on main (last units F.0.A2, F.3a and R02.4.8; main has no heading F.9, F.0.A3, R02.4.9 or R02.4.10), a line of needs each, no record line, no gap; one sentence changed in §R02.4.10 since the first review, inside its body.
- Downstream use: the duality class (3.9 (e)), 9 clauses: prime `p` → Mathlib; torus and ends → NeronModelsAndHeights §1.1; goodness of the compact frame → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace on `HC³(GM_p)` → 1.1 (c); calibration (`cup_n`, `endPair`, `ord_v`, `frac_n`) → that supplier's §1.1 (b), (i), 1.5 (a), Conventions; groups and dual pairs → AbelianDualityAndLifting §1.1; biextension and extensions at a point → its §3.6 with 2.8 (a); `δ_E` → 2.8 (a), (b); Splits → 2.6 (b).
- Downstream use: the step at `ℓ ≠ p` (3.12 (d)), 6 clauses: rich trace → 3.10 (d); dual pair with `D(U_p)` finitely generated → as above; `cap(tr, B)` → 3.10 (c); Lock → 2.6 (c); the test at `ℓ` → 3.10 (e); the four class hypotheses → AbelianDualityAndLifting §3.6 (e), AbelianSchemesAndArithmeticModuli §A3.2, §2.14, 1.3 (d).
- Downstream use: the calibrated trace (3.11 (e)), 4 clauses: `h` → hypothesis, and ArithmeticGaloisDuality §R02.4.10 (a); existence → §R02.4.10 (b); the dictionary → 1.1, 1.5 and NeronModelsAndHeights §1.1 (b); richness → 3.11 (d).
- Filed text: 12 sections compared, with the paragraphs "Owned elsewhere", "Deep terms" and "The manuscript"; departures: none. The row `corrected: F02` of the design's repair (additive `f` and `g` in 2.6 (b)) stands; §1.13, §2.14, 1.3 (e), 3.11 (e) and 3.12 (d) are additions beside the filed statements, which stay; the filed citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§2, 8, 9 follow that text to its §1.2 and to the sections it writes into SchemeAndStackFoundations and GaloisActionOnEtaleCohomology.

## Not verifiable

- The published (Nagoya) numbering of Suzuki's Theorem 3.1.3 and Proposition 3.2.1.
- The closed terms of the formal library were read as text; nothing was built against that library.
- Automatic checks set aside as false positives: the seven citations listed as found nowhere (four family roadmaps, read on the board: three at the heads of their packages, one accepted on the board's main; three ids of this package's own units); the elaborated-signature lead "unknown identifier `killed`", which comes from a word of the module docstring.

## Source issues

- none

## For the human reviewers

- **Licence.** `Lock`, `Splits` and the assembly theorem of `packages/AbelianDualityOnTori/Suggested.lean` agree in name, binder names (`d d' f g`, `x'`, `χ`) and statement with github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/CompactSupportDuality/Lock.lean and Splits.lean (Apache-2.0).
- **Licence.** MilneADT was read from the author's page; the manifest records it as `open-repository`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f50a2cf3bfbef61e584e7509f8c0b163fdbac090", "job": "REV-PKG-AbelianDualityOnTori~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
