<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8142552456 -->
Review (claude) of 25d1ab5

Verdict: needs_changes

**Source independence:** 10 passages compared with 5 sources, none shared (closest: the sketch of §F.0.A3 follows the steps of the proof of Stacks Lemma 59.75.5, longest common run five words; the comparison of traces in the Provenance shares seven words of a formula's description with OAI26TCD §13.2.1); largest share OAI26lib, about 72 of 90 locators; contents compared with OAI26lib's folders: independent, each section draws on several folders and the order of the layers is forced by §§1.3 → 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.11.

**Research link:** The duality class is the form, in the OpenAI formal library, of duality for abelian schemes over an open curve over a finite field (Milne, 2006, II Theorem 5.2 and III Lemma 8.1; Suzuki, 2020), which OAI26TCD §13.2.1 (2026) uses for the Birch–Swinnerton-Dyer formula over function fields; rests on the README's Provenance and on those texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: the duality class, calibrated trace and step away from `p` are carried by the OpenAI formal library (github.com/openai/math, read at commit 25d68c0). Field: arithmetic geometry. Background refereed: Suzuki, Nagoya Math. J. 240 (2020), venue read in OAI26TCD's bibliography. No author matches. Lowest rung far above the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Clause 1.5 (a) speaks of "the unit condition on `𝔾_m`", but the README no longer cites the supplier clause that defines a condition, a citation the filed text and the accepted design both carry.

   A reader of 1.5 (a) ("The unit condition on `𝔾_m` takes at each end the kernel of `ord_v`, arithmetic and geometric", line 381) is not told what a condition is: the word is used nowhere else in the README, and FunctionFieldLeadingTermsPartII is listed as a consumer of exactly this clause. The notion is CrystalsAndSyntomicWindowsPartVI §1.1 (g): subgroups `ar_v ⊆ A(tip_v)` and `geo_v ⊆ A(tipᵍ_v)`, the first mapped into the second by base change and the second stable under `φ`. I read that clause at the head of the supplier's board package; it states what 1.5 (a) uses. The filed text (board issue 45408, paragraph "Owned elsewhere") lists "conditions (g)" among the clauses of that supplier's §1, and the accepted design's contract with it reads "… (f); conditions (g); the compact frame and its end classes … (i)". The package's contract (`### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI`, line 1212) goes from (f) straight to (i), and neither the line of needs of 1.5 nor the Dependencies of Layer 1 names that roadmap for §1.5. So a filed citation was dropped between the design and the package, and with it the definition of a term of a stated clause.

   The smallest repair: restore "conditions (g)" in the contract paragraph; in 1.5 (a) write "the unit condition on `𝔾_m` (a condition in the sense of CrystalsAndSyntomicWindowsPartVI §1.1 (g))"; and add that roadmap to the needs of 1.5 in the form the other sections use, with "§1.5 needs CrystalsAndSyntomicWindowsPartVI §1.1" in the Dependencies of Layer 1. Checked on the instance: with `ar_v = ker ord_v ⊆ 𝔾_m(L_p)` and `geo_v = ker ord_v ⊆ 𝔾_m(L_k)`, base change maps the first into the second and `φ` preserves the second, both by 1.5 (a) itself, so the two subgroups are a condition as (g) defines it.

2. **F02** (P2) The section added to ArithmeticGaloisDuality as §R02.4.10 cites Stacks, Lemma 59.57.6 (Tag 0DV3), a locator that neither this README nor the supplier's README gives.

   A section added to a supplier may cite a source only by a locator that the consumer's README or the supplier's README already gives, so that the supplier's text and its reference list stay checkable by its own readers. The proof sketch of §R02.4.10 (`additions/open-curve-gm-trace.md`, line 56) cites "Stacks, Lemma 59.57.6, Tag 0DV3" for the torsion of positive-degree cohomology of a profinite group. This README cites Stacks only at Section 59.75, Remark 59.75.3 and Lemmas 59.75.5 and 59.75.6; ArithmeticGaloisDuality's README on main does not contain the tag or the lemma number (it lists the Stacks project in its references for other chapters). The package's own report says the units' locators are ones "this README also gives"; for this one that is not so. The lemma itself is what the sketch needs: I read it in the cached chapter (Stacks line 4191, part (1): `Hⁱ(G, M)` is torsion for `i > 0` and every `G`-module `M`).

   The smallest repair is one clause in this README, where it describes the unit: in the entry for §R02.4.10 under `### From TauCetiRoadmap.ArithmeticGaloisDuality`, after the reference to Milne, add "its route uses that positive-degree cohomology of a profinite group is torsion (Stacks, Lemma 59.57.6, Tag 0DV3)". The manifest already records the locator for that unit. The other three units cite only locators the README gives (Milne II, Proposition 2.3 (d), Lemma 2.4, Proposition 2.6, Theorem 3.1, Corollary 3.3; Stacks 59.75, 59.75.3, 59.75.5, 59.75.6), which I checked one by one.

**Summary.** The mathematics of the package holds up: every sampled section, the three headline statements and the four sections it adds to its suppliers were recomputed on instances and no stated result was found false; `Suggested.lean` elaborates with `sorry` as its only warning and its one theorem is not padding. Changes are needed for two reasons of form that the later reviews hold a package to: the README no longer carries the filed citation of the supplier clause that defines *conditions*, which 1.5 (a) still uses, and one added supplier section cites a source locator that neither README gives. There are seven small corrections and four format notes, none blocking.

## C01 — §R02.4.10 speaks of maps of complexes without saying which complexes `RΓ` denotes.

The unit's statement uses cochains ("a map of complexes because `φ` fixes the base change of every cochain", fibres with explicit terms and signs), but `RΓ(U, 𝔾_m)` and `RΓ(Spec K̂_i, 𝔾_m)` are introduced only as "the fibre of restriction". Clause 3.11 (e) then identifies them with the Godement complexes of the pocket. An implementer of the supplier cannot tell whether the statement is for one model or for all. One sentence settles it: "Here `RΓ` denotes any complexes computing étale cohomology that are strictly functorial for the base changes and restrictions involved (for instance Godement complexes of global sections); the statement holds for each such choice." I checked that nothing in the sketch uses more than strict functoriality and the cohomology of the terms.

## C02 — The README names two different sources for the goodness of the compact frame of `GM_p` and does not say that they agree.

The Conventions say that goodness "is GaloisActionOnEtaleCohomology §2.7 (a) …, carried to pockets", and that 3.11 (c), (e) take it as a hypothesis `h`. But clause (a) of the unit §R02.4.10, which this package writes, proves exactly that `h/n` is a quasi-isomorphism for every `n ≥ 1`, and for `U = U_p` (through the dictionary of 3.11 (e)) that is the goodness of the compact frame of `GM_p`. Its route is the statement of that §2.7 (a) (which I read at open pull request 8864 of the roadmap repository: the fibre of `1 − φ` after derived reduction modulo every `m`) applied to the two terms of the fibre, proved again from the Hochschild–Serre sequence because ArithmeticGaloisDuality stands before GaloisActionOnEtaleCohomology in the merge order. Nothing is false; a reader is left to discover that `h` is available. Add to the Conventions bullet, or to the route of 3.11 (e): "for `GM_p` goodness is also clause (a) of ArithmeticGaloisDuality §R02.4.10".

## C03 — Three lines of needs omit a section that the statement or the route uses.

3.11 (c) is stated "under (RE), the top class and the tame class", and its step 1 uses the Kummer sequence with the tame class, defined in 1.3 (c); the needs of 3.11 list §1.4 but not §1.3 (line 863). The routes of 1.13 (step 1) and of 3.11 (e) use that the complexes of a pocket compute Mathlib's `CategoryTheory.Sheaf.H`; the contract says this "belongs to the section of SchemeAndStackFoundations on Godement cochains", but no line of needs names that section (CrystalsAndSyntomicWindowsPartVI §1.1 cites it as "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)"; the same form would do here). The second Check of 2.7 and the second Check of 1.4 use §2.14, a later section; say "used by the Check only". No cycle arises: I traced §§1.3 → 1.4 → 3.11 and 1.13 → 2.14, and the section check reports none.

## C04 — Two ids the README cites exist only at open revisions, and one of them is claimed by two open pull requests for different sections.

SchemeAndStackFoundations §2.28 (Conventions, line 93; Scope, line 1090) and GaloisActionOnEtaleCohomology §2.7 (a) (lines 106, 356, 1091) are not on main; open pull request 8864 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII) adds both, and I read them there: §2.28 "Torsion of cohomology above the non-torsion locus" gives (RE) as the README says, and §2.7 (a) is the Frobenius fibre sequence. Open pull request 7685 (RankGapsOnThickCrosses) gives the number §2.28 of SchemeAndStackFoundations to another section ("Divisor sequences and Euler characteristics along nilpotent ideals"), so one of the two will be renumbered. The README already names §2.28 by its title and by the roadmap that writes it, which survives a renumbering; do the same for §2.7 (a) at its first mention ("the section *The Frobenius fibre sequence over a finite field and rational descent of Picard groups*"), and let the description of the pull request name DivisorClassesOnSurfacesOverFiniteFieldsPartIII as the revision these two ids come from. The Summary's "since `HC^i(A)` is torsion for `i ≥ 2`" rests on (RE), hence on that §2.28.

## C05 — The route of 1.2 (c) cites EtaleCohomologyFoundations §F.0.2 for "proper and étale, hence finite étale", which that section does not state.

§F.0.2 on main is the finite étale Galois category (fibre functors, paths, descent of covers); the word "proper" does not occur in it. It does supply what the rest of the route uses, rigidity and finiteness of sections of a finite étale cover of a connected base. The step "proper and étale, hence finite" is Mathlib's `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (AlgebraicGeometry/ZariskisMainTheorem.lean), an étale morphism being locally quasi-finite. Cite that declaration for the step and keep §F.0.2 for the sections.

## C06 — "Lisse" in 1.2 (a) is the notion EtaleCohomologyFoundations §F.0.1 already calls finite lisse, and the README does not say so, nor how it differs from the library's `IsFiniteLisse`.

§F.0.1 on main reads "finite lisse sheaves are those with finite values. Sets, abelian groups and `Λ`-modules are instances of the one definition." The definition of 1.2 (a) cites that section for local constancy only. The pinned Tau Ceti has `CategoryTheory.Sheaf.IsFiniteLisse` (AlgebraicGeometry/Sites/Etale/ModuleSheaf.lean) for sheaves of `Λ`-modules, with finitely generated, not finite, values: over `Λ = ℤ` the constant sheaf `ℤ` satisfies it and is not lisse in the sense of 1.2 (a), while for a sheaf killed by `ℓ`, read over `Λ = ℤ/ℓ`, the two agree. One sentence in 1.2 (a) saying both would spare an implementer a second definition.

## C07 — The line of needs of 1.1 and the Comparison paragraph leave the role of ArithmeticGaloisDuality §D7.5 unclear.

The contract (line 1166) lists "§R02.2.1 and §D7.5, for the comparisons of 1.1 and 1.4", but the Comparison paragraph of 1.1 names only §R02.4.5, and 1.4 names §R02.2.1 and no §D7.5. On main the complex `C_c(G_(F,S), M)` is defined in §R02.4.5 (*Finite arithmetic compact support*) and taken up for continuous cochains in §D7.5; the filed text cites both for it. Either name §D7.5 in the Comparison of 1.1 beside §R02.4.5, as filed, or drop it from the contract.

## N01 — The lines of needs name the four family suppliers without section ids.

"The sections of CrystalsAndSyntomicWindowsPartVI … that the Dependencies of this layer list for this section" is a pointer, not a citation; the Conventions explain why (those roadmaps have no pull request in the roadmap repository yet). When they do, the lines of needs take the signed ids the Dependencies already give. The dependency check does see the four suppliers.

## N02 — EtaleCohomologyFoundations §F.9 is added by this package, by open pull request 8224 (TwistedBundlesAndHermitianPencilsPartIV, "Gerbes neutralised along a closed subscheme") and by that roadmap's board package: the second to merge renumbers its addition and its citations.

## N03 — The manifest gives Suzuki's article the year 2018, the README's reference 2020 (Nagoya Math. J. 240); one of the two would do in both places.

## N04 — The headline list of the module docstring (five items, with the tame class and the assembly lemma as items of their own) and the Summary's (four bullets, the assembly lemma inside the third) are arranged differently; the same grouping in both would let a reader match them at a glance.

## Questions for the author

- §R02.4.10 (a) proves again, for one complex, what GaloisActionOnEtaleCohomology §2.7 (a) states in general, because of the merge order (C02). Was stating the trace where it can cite that section considered? I could not judge this from the texts; the accepted design chose ArithmeticGaloisDuality.
- Suzuki's theorem numbers are those of arXiv v4, as the manifest says. Do Proposition 3.2.1 and Theorem 3.1.3 carry the same numbers in the Nagoya version? I read only the arXiv text.

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.6 (d) and `splits_of_forall_prime_lock` | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3`; route for `n = mn′` | `Y = 0`: lock at `ℓ` ⇔ `X = ℓX`, Splits ⇔ `X` divisible; `Y = ℚ`: every lock holds (`χ ∘ ℓ = 0 ⇒ χ = 0`), `Hom(ℚ, ℚ/ℤ) ≠ 0`, Splits fails, so `[AddGroup.FG Y]` is needed and present; `Y = ℤ/3`: lock at `3` fails for `χ = (1 ↦ 1/3)`; composition: `χ′ = χ ∘ g` gives `x′`, then `x` | true | none |
| 2.6 (b) | `d(x) = n·y`; `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; non-additive `f` on `ℤ/3` | `z = z₀ + w`, `w ∈ ker d`, `n·w = x − n·z₀`; `X/2X ≅ ℤ/2`, `Hom(Y[2], ℚ/ℤ) ≅ ℤ/2`; `frac_3(q(0)(1)) = 1/3 ≠ 0` | true; additivity needed and stated | none |
| 2.6 (a), (c) | `frac_6(3)`; detection with `Y/im g` finite | `3/6 = 1/2 = frac_2(1)`; `d(x)(g y′) = d′(f x)(y′) = 0` on `ker f` | true | none |
| Conventions | `ι_∞(T + T⁻²)`; `φ` on `𝔽_8` | `T⁻¹ + T²`; `β⁴ = β(β + 1) = β² + β`, and `(β² + β)² = β` | true | none |
| 1.1 (e), 2.8 (c) | `(T, T⁻¹)`, `(T, 1)`, `(T, T)` in `𝔾_m(L_p)²` | units of `G_p` are `cT^i`, restricting to `(cT^i, cT^(−i))`: first pair is global, order sum `0`; the others are not (`i = 1` forces `cT⁻¹` at `∞`), order sums `1`, `2` | true | none |
| 1.2 (b), (c), (d) | `j_!(ℤ/2)` on `𝔸¹`; generic point of a strictly henselian trait; `S ⊔ S → S`; `A[n]` finite étale | sp is `0 → ℤ/2`; no lift, `X` misses the closed point; 2 lifts, 1 through the marked point; stalk maps `A[n](O^sh_x) → A[n](O^sh_y)` bijective by uniqueness | true | C05, C06 |
| 1.3 | `𝔾_m`, `n = p`, `1`, `0`, `ℓ ≠ p` | `T` not a `p`-th power in a separable closure of `𝔽_p(T)`; `n = 1`: onto, kernel `0`; `0` not prime to `p`; `x^ℓ − c` has derivative `ℓ x^(ℓ−1)`, a unit | true | none |
| 1.4, 2.14 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, `F = ℤ/ℓ`; `F = μ_ℓ` | Frobenius on `ℤ/ℓ(−1)` through `p^(±1)`: coinvariants of order `2, 1, 3`; `#μ_ℓ(𝔽_p) = gcd(ℓ, p − 1) = 2, 1, 3`; for `μ_ℓ` trivial action, order `ℓ` | true | none |
| 1.5 | `y = T + T²`; `ℤ[√−5]`; `R = K = ℤ` | orders `1` and `−2`, sum `−1 ≠ 0`; class number `2`; `Pic ℤ = 0` | true | R01 |
| 1.13 | degree `0`, `F = ℤ/ℓ`; `K^h_0` against `𝔽_p((T))` | kernel of `ℤ/ℓ → (ℤ/ℓ)²` is `0`, and `H⁰_c(U_p) = 0`; countable against uncountable, same Galois group | true | C03 |
| 2.7, 2.8 | Kummer at `n = p`; `0 → ℤ → ℤ → ℤ/2`, `n = 2`; `ℚ`; `H²(U_p, 𝔾_m)` | `μ_p = 0` on a reduced ring of characteristic `p`; torsion sequence `0 → 0 → 0 → ℤ/2`; `ℚ` torsion-free, nonzero; `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ` | true | none |
| 3.9 | `A = D = 0`; sign of calibration; `ord_0 − ord_∞` | all groups `0`; `−tr`, `−d`, `Splits(−d) ⇔ Splits(d)`; `2i/n = 2/4 ≠ 0` at `endPair = 0` | true | none |
| 3.10 (a), (c) | directions against the supplier's bends | bend `P′ → P` over `(g, f)` is the supplier's with `X = D′, Y = A′, X′ = D, Y′ = A`; its map of row extensions goes from `E` (at `y = g z`) to `F` (at `z`) over `f`, as (a) uses | true | none |
| 3.10 (d) | `X = ℤ/4`, `f(1) = 1/4`; `X = (ℤ/2)²` | `e = id`; every value killed by `2`, so `1/4` is not taken | true | none |
| 3.11 (a) | the cocycle identity | `d(a₂, −u₂) = (da₂, hs(a₂) + du₂) = (n a₁, n u₁ − z)`, so `δ_hs(z) = −n t` and `n·w(t) = deg z` | true | none |
| 3.11 (d), (e) | `(T, 1)`, `n = 6`; `(T, T)`; `φ` against `φ⁻¹` | traces `1/6` and `2/6`; `(x, y) ↦ (x, −φ⁻¹y)` is an isomorphism `fibre(1 − φ) → fibre(1 − φ⁻¹)` carrying `δ(y)` to `−δ′(φ⁻¹y)`, so `cup_n` changes sign with the choice and the formula holds for each choice | true | C01, C02 |
| 3.12 | `X = 0, Y = ℤ/3, ℓ = 2`; step (2) | lock holds, `d = 0` misses two characters; `H³(C(M))` of order `ℓ` with `inv` taking `1/ℓ`, so `Hom(Y, H³(C(M))) → Hom(Y, ℚ/ℤ)` is bijective for `Y` killed by `ℓ` | true | none |
| §R02.4.9 | `ℓ = 1`; `ℓ = 4`, `q = 3`, `F = ℤ/4` on `𝔾_m` | all groups `0`, `#H³_c(μ_1) = 1`; Frobenius is `−1` on `ℤ/4(−1)`, coinvariants `ℤ/2`, and `Hom(ℤ/4, μ_4)` over `𝔽_3` is `{±1}`, `#Hom(ℤ/2, ℤ/4) = 2` | true for composite `ℓ` as stated | none |
| §R02.4.10 | points of degree `2`, `3`, orders `−1`, `1`; global unit; `H²_c` | degree `−2 + 3 = 1`; divisor of degree `0`; `H²_c ⊂ H²(U, 𝔾_m)`, torsion | true | R02, C01 |
| §F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹`, `ℤ/ℓ`, `k` separably closed | forget-supports; `H⁰_c = 0`; `H¹(K^h_∞) = ℤ/ℓ` between `H¹(𝔸¹) = 0` and `H²(𝔸¹) = 0` gives `H²_c = ℤ/ℓ` | true | N02 |
| §F.0.A3 | `j_!(ℤ/2)`; `Spec k`; constant sheaf on an infinite set; `Ω` only separably closed | sp `0 → ℤ/2`; finite Galois sets; bijective sp, infinite stalks; a separable algebraic extension of `κ(t)` still embeds in `Ω`, so lifts exist | true | none |
| Lean binders | `#check @` of the three declarations | `[AddGroup.FG Y]` in the theorem's own signature; `Splits` and `Lock` carry four and eight binders, all in their types | README = Lean | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, head of its board package | yes | fibre and sign, (a) frames, (b) cup, (c) naturality, (e) pockets, (f) pocket of a group, (i) compact frame and end classes |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | yes, head of its board package | yes | (a) `k`, returning series, `φ = a⁻¹`; same Check on `𝔽_8` |
| 1.1 | NeronModelsAndHeights §1.1 | yes, head of its board package | yes | (a) `G_p`, `L_p`, signs, `ι_e`; (b) the torus in `ℙ¹` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open pull request 8864 | yes | `A_s`, (a) stalks `A(O^sh)`, (c) pull-back |
| 1.2 | EtaleCohomologyFoundations §§F.0.1 and F.0.2 | yes, main | yes, but see C05 | locally constant sheaves and stalks; finite étale covers |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (specialization maps) | added by this package as §F.0.A3 | yes | locally noetherian case |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, head of its board package | yes | commutative groups over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | stalks |
| 1.3 | AbelianDualityAndLifting §1.1 | yes | yes | (a3) projective abelian schemes |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | `[n]` finite locally free of rank `n^(2g)`, étale where `n` is invertible |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | pockets and `C` |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | `G_k` |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) principal ideal domain |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | |
| 1.5 | SchemeAndStackFoundations §2.11 | yes, main | yes | `hilbert90` |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 1.5 | (not cited) CrystalsAndSyntomicWindowsPartVI §1.1 (g) | yes | yes | R01 |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e) |
| 1.13 | NeronModelsAndHeights §1.1 | yes | yes | (b) |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | yes, main | yes | `RΓc` on the torsion domain |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (henselian fibre) | added by this package as §F.9 | yes | |
| 1.13 | DefectOfValuedFields §4.1 | yes, main | yes | henselian `K` separably closed in `K̂`; Krasner |
| 1.13 | SchemeAndStackFoundations §2.15 | yes, main | yes | `etale_galois_comparison` |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | maps of pockets act on `C` |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 2.7 | SchemeAndStackFoundations §2.1 | yes, main | yes | inverse and direct image |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) |
| 2.8 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 2.14 | EtaleCohomologyFoundations §F.3 | yes, main | yes | `affineArtinVanishing`, no condition on torsion orders |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (top-degree duality) | added by this package as §R02.4.9 | yes | |
| 3.9 | AbelianDualityAndLifting §§1.1 and 3.6 | yes | yes | (b) dual pairs; biextensions, flips, (d) row extensions exist |
| 3.10 | AbelianDualityAndLifting §3.6 | yes | yes | (b), (d): directions recomputed above |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 3.11 | NeronModelsAndHeights §1.1 | yes | yes | ends of degree one |
| 3.11 | SchemeAndStackFoundations §2.16 | yes, main | yes | `curve_Gm_cohomology` |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (trace) | added by this package as §R02.4.10 | yes | C01 |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3 and 3.6 | yes | yes | (étale multiplication); (e) over every scheme |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| §F.9 | SchemeAndStackFoundations §§2.11 and 2.15 | yes, main | yes | `finite_pushforward_exact`, Gabber, limits; already a supplier of that roadmap |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3 and F.3.0 | yes, main | yes | curve duality over a qcqs base; already a supplier |
| §R02.4.9 | SchemeAndStackFoundations §2.15 | yes, main | yes | |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15 and 2.16 | yes, main | yes | profinite form of Hochschild–Serre is stated there |

Dependency check: `depcheck: 179 roadmaps, 1075 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII read at open pull request 8864).

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartIII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII (the lists on main and by results are empty); shared: the étale sheaf of a commutative group scheme, owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, cited here; nothing else shared.

Source independence: 10 passages compared with 5 sources, none shared (closest: the sketch of §F.0.A3 follows the steps of the proof of Stacks Lemma 59.75.5, longest common run five words; the comparison of traces in the Provenance shares seven words of a formula's description with OAI26TCD §13.2.1); largest share OAI26lib, about 72 of 90 locators; contents compared with OAI26lib's folders: independent, each section draws on several folders and the order of the layers is forced by §§1.3 → 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.11.

Research link: The duality class is the form, in the OpenAI formal library, of duality for abelian schemes over an open curve over a finite field (Milne, 2006, II Theorem 5.2 and III Lemma 8.1; Suzuki, 2020), which OAI26TCD §13.2.1 (2026) uses for the Birch–Swinnerton-Dyer formula over function fields; rests on the README's Provenance and on those texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the test of published mathematics: the duality class, calibrated trace and step away from `p` are carried by the OpenAI formal library (github.com/openai/math, read at commit 25d68c0). Field: arithmetic geometry. Background refereed: Suzuki, Nagoya Math. J. 240 (2020), venue read in OAI26TCD's bibliography. No author matches. Lowest rung far above the pins.

## Verified sound

- Elaboration: `lake env lean` on `packages/AbelianDualityOnTori/Suggested.lean` prints one message, the `sorry` warning at line 75. No `set_option`, no sorried data, `theorem` only, a docstring on each of the three declarations.
- One-tactic probe on the only theorem, four copies (`simp` with the definitions unfolded, `rfl`, `infer_instance`, an anonymous constructor closed by `simpa`): all fail; the unfolded goal is the conjunction of surjectivity and divisibility. Not padding.
- Headlines: calibrated trace (3.11 (d), (e)), step away from `p` (3.12 (d)), comparison and top class (1.13, 2.14), tame class (1.3), assembly (2.6 (d)). Only the last is statable and it is stated. The docstring's reasons hold at the pins: no compact-support étale cohomology, no pockets or frames; the abelian sheaf on the small étale site exists only as `AlgebraicGeometry.Scheme.GmEtale` and `AlgebraicGeometry.Scheme.muEtale` (AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean).
- Library names: 14 Tau Ceti and 10 Mathlib declarations cited in the README and the units opened at the pins, all present, among them `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel` (CategoryTheory/Sites/LocallyConstant/Module.lean), `TauCeti.IsStrictlyHenselianLocalRing` (RingTheory/Henselian/Strict.lean), `TauCeti.zHat.h1AddEquivCoinvariants`, `TauCeti.zHat.cohomologicalDimension_eq_one`, `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`, the instance for GCD domains in Mathlib's RingTheory/PicardGroup.lean, and the additive five and four lemmas made by `to_additive` in Algebra/FiveLemma.lean.
- Sources: Milne II §2 (p. 166), Proposition 2.3 (p. 166), Lemma 2.4 (p. 167), Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177), Theorem 5.2 (p. 199), III Lemma 8.1 (p. 289), pages read from the running heads; Stacks 0GJ2, 0GJ5, 0GJ7, 0GKC, 0DV3; OAI26TCD §13.2.1 (p. 64) and Theorem 1.2 (p. 2); Suzuki, Theorem 3.1.3 and Proposition 3.2.1 (arXiv v4); and 14 file locators of the formal library at commit 25d68c0 (the duality class, `Splits`, `Lock`, the assembly lemma, tameness and Top, `(W_p)`, the calibrated trace, richness, the exported step, and five closing terms of the assembly file): all at the lines the Provenance gives.
- Additions: the four units carry ids free in their layers on main (last units F.0.A2, F.3a, R02.4.8), no record line, no gap, a line of needs each, in the form of their layers; none is stated on main or at an open head (searched by object: specialization maps, compact support through henselian fields, `H³_c` of an open curve, traces on `H³_c(U, 𝔾_m)`).
- Downstream use: the duality class (3.9 (e)), 9 clauses: prime `p` → Mathlib; torus and ends → NeronModelsAndHeights §1.1; goodness of the compact frame → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace on `HC³(GM_p)` → 1.1 (c); calibration (`cup_n`, `endPair`, `ord_v`, `frac_n`) → that supplier's §1.1 (b), (i), 1.5 (a), Conventions; groups `A`, `D` and dual pairs → AbelianDualityAndLifting §1.1; biextension and extensions at a point → its §3.6 with 2.8 (a); `δ_E` → 2.8 (a), (b); Splits → 2.6 (b).
- Downstream use: the step at `ℓ ≠ p` (3.12 (d)), 6 clauses: rich trace → 3.10 (d); dual pair with `D(U_p)` finitely generated → as above; `cap(tr, B)` → 3.10 (c); Lock → 2.6 (c); the test at `ℓ` → 3.10 (e); the four class hypotheses → AbelianDualityAndLifting §3.6 (e), AbelianSchemesAndArithmeticModuli §A3.2, §2.14, 1.3 (d).
- Downstream use: the calibrated trace (3.11 (e)), 4 clauses: `h` → hypothesis (and §R02.4.10 (a), C02); existence → ArithmeticGaloisDuality §R02.4.10 (b); the dictionary → 1.1, 1.5 and NeronModelsAndHeights §1.1 (b); richness → 3.11 (d).
- Not statable in Lean, checked against the suppliers as they are: no roadmap module may be imported, and the carriers are at no pin.
- Filed text: 12 numbered sections and 7 unnumbered paragraphs compared; departures: R01. The row `corrected: F02` (additive `f` and `g` in 2.6 (b)) was checked against that finding of the first design review and its two instances, recomputed above; §1.13, §2.14, 1.3 (e), 3.11 (e) and 3.12 (d) are additions beside the filed statements, which stay.

## Not verifiable

- The published (Nagoya) numbering of Suzuki's Theorem 3.1.3 and Proposition 3.2.1: only arXiv v4 was read.
- The closed terms of the formal library were read as text; nothing was built against that library.
- Automatic checks set aside as false positives: the seven citations listed as found nowhere (four board-only family roadmaps, read at the heads of their board packages; three ids of this package's own units); the elaborated-signature lead "unknown identifier `killed`", which comes from a word of the module docstring.

## Source issues

- none

## For the human reviewers

- **Licence.** `Lock`, `Splits` and the assembly theorem of `packages/AbelianDualityOnTori/Suggested.lean` agree in name, binder names (`d d' f g`, `x'`, `χ`) and statement with github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/CompactSupportDuality/Lock.lean and Splits.lean (Apache-2.0).
- **Licence.** MilneADT was read from the author's page; the manifest records it as `open-repository`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "25d1ab59e20338eb5ea7b665e298c3ed9e5381a4", "job": "REV-PKG-AbelianDualityOnTori", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
