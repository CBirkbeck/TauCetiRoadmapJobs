<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8149434023 -->
Red team round 2 pass a (claude) of 4c34304

Verdict: accepted

**Source independence:** 10 passages compared with 4 sources (Stacks, MilneADT, OAI26TCD, OAI26lib), none shared beyond phrases the mathematics forces (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186; the sketch of the unit F.0.A3 has the steps of the proof of Stacks, Lemma 59.75.5, in its own sentences, longest run five words); largest share OAI26lib, 64 of about 84 locators; contents compared with OAI26lib, a library of files with no table of contents (each layer draws on several of its folders), and with the contents page of OAI26TCD (the roadmap answers to one subsection of its §13): independent.

**Research link:** the duality class is the formal library's form of the duality for abelian schemes over an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which OpenAI 2026, §13.2.1, takes toward its Theorem 1.2, the Birch–Swinnerton-Dyer formula over global function fields; rests on the README's Provenance and on those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (nineteen files read) and unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Classical duality: Milne, BookSurge 2006 (title page read); Suzuki, Nagoya Math. J. 240 (2020), per the manifest's DOI.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Three small corrections and two format notes, none blocking. Every earlier
finding is repaired at this head and no repair introduced an error. Every line of
`packages/AbelianDualityOnTori/README.md`, `packages/AbelianDualityOnTori/Suggested.lean` and the four
units under `packages/AbelianDualityOnTori/additions/` was read again and the statements, routes and
Checks recomputed. Two things were checked that the first round could not: the three family suppliers
are now packages on the board, and their cited sections were read there instead of in their designs;
and nineteen files of the formal library are readable, so the statements of 1.2 (c), 1.3, 1.4, 2.6,
3.9–3.12 and every closing term the Provenance names were compared with the library's own text.

## Earlier findings, at this head

- **Pass b, F01 (P2), repaired.** The sketch of the unit *Top-degree duality on an open curve over a
  finite field* (`additions/open-curve-top-duality.md`, lines 43–47) now reads "sections without
  supports descend, the degree-`0` edge of the Hochschild–Serre spectral sequence of the profinite
  Galois covering `U_k̄ → U` (SchemeAndStackFoundations §2.15, `hochschildSerre_galois_covering`) for
  the sheaf `Hom(F, μ_ℓ)` giving `H⁰(U, Hom(F, μ_ℓ)) = H⁰(U_k̄, Hom(F, μ_ℓ))^(Gal(k̄/𝔽_q))`". On the
  refuting instance (`U = 𝔾_m`, `F = μ_ℓ`) it gives `(ℤ/ℓ)^φ = ℤ/ℓ = Hom(μ_ℓ, μ_ℓ)`, and the new fifth
  Check records `H⁰_c(U_k̄, ℤ/ℓ) = 0` beside it; both are true (`U_k̄` is connected and not proper).
  SchemeAndStackFoundations §2.15 on main states the continuous version for a profinite Galois
  covering and is on the unit's needs line.
- **Pass a, C01, repaired.** (RE) is cited as "the section of SchemeAndStackFoundations Layer 2 on
  torsion of cohomology above the non-torsion locus (the section
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII writes into SchemeAndStackFoundations)" (README
  lines 93–95) and again by title in Scope and ownership (lines 1115–1117); no `§2.28` remains.
- **Pass a, C02, repaired.** The third Check of the unit on the trace
  (`additions/open-curve-gm-trace.md`, lines 88–94) is now the identity
  `tr(cup_n(x)) = deg̅(x_k̄)/n` for every `x`, in either convention; recomputed: with `y ↦ (0, y)` one
  has `(0, z) + n·(a₁, u₁) = d(a₂, −u₂)`, so `δ_h(z) = −n·t` again, and extending `+deg` gives
  `−deg̅(x_k̄)/n`, which the identity detects on `u = (T, 1)`, `n = 6` (`1/6` against `5/6`).
- **Pass b, C01, repaired.** The contract with SchemeAndStackFoundations names the Godement section as
  "the section RankGapsOnThickCrosses writes into that layer" (lines 1226–1229); at the head of the
  open pull request that adds RankGapsOnThickCrosses the section is there (*Godement cochains on the
  small étale site*).
- **Pass b, C02, repaired.** The module docstring of `Suggested.lean` (lines 34–38) says "None of the
  four headline statements is statable at the pins. Of the statements that go with them, the assembly
  lemma, the one algebraic step of the third, is statable".
- **Pass a, N03, repaired.** 1.5, second Check: "With `β` as in the Check of the Conventions,
  `φ(βT³) = (β² + β)T³` has order `3`" (line 433).
- **Pass b, N04, repaired.** Provenance: "Milne, *Arithmetic Duality Theorems*, III, Lemma 8.1 (p. 289)
  and Appendix B, Proposition B.4 and Corollary B.5 (pp. 314–315)"; the two statements are at MilneADT
  lines 11279 and 11317.
- **Pass a, N02 and pass b, N01, repaired where a text exists.** The needs lines of 1.1, 1.5, 1.13 and
  3.11 carry "NeronModelsAndHeights §1.1". The three family suppliers are still named without an id
  on the needs lines, with the ids in the Dependencies, as the Conventions say.
- **Pass a, N01 and pass b, N02, N03**, marked not actionable in this package (a renumbering at merge
  time; the description of the pull request): the reasons hold. N01 below is the one line the id
  clash is owed.

## C01 — The last Check of 3.11 computes `H²` of the torus, while step 4 of (c) is about `H²` of the compact complex, which is zero

A reader of the Check *`H²` of the torus is torsion, not zero* (README lines 901–903) is told that
`H²(U_p, 𝔾_m) = ℚ/ℤ ≠ 0` "is why step 4 of (c) uses torsion and not vanishing", and will conclude
that the group of step 4 is nonzero. Step 4 uses `H²(ar)`, and `ar` is the compact complex of `GM_p`,
so the group is `HC²(GM_p)`, not `H²(U_p, 𝔾_m)`. That group vanishes: `H¹(Spec L_p, 𝔾_m) = 0`, so
`HC²(GM_p)` is the kernel of `H²(U_p, 𝔾_m) → Br(L_p)²`, and the class `χ ∪ T` of a character `χ` of
`Ẑ` (these are all of `H²(Ẑ, G_k^×) = H²(Ẑ, T^ℤ)`) has invariant `χ(φ)·ord_0(T) = χ(φ)` at the end
`0`, so the kernel is `0`. This is Milne, *Arithmetic Duality Theorems*, II, Proposition 2.6 (p. 169,
MilneADT line 6257), which the README already cites for the unit on the trace. The computation of
the Check is right; its last clause names the wrong group. Smallest change: end the Check with
"…torsion and nonzero; the group of step 4 is `HC²(GM_p)`, which is `0` (the class of `χ` has
invariant `χ(φ)` at the end `0`), but the route needs only that it is torsion, which 2.8 (e) gives
with no computation".

## C02 — The unit on the trace cites a textbook lemma for a fact the pinned Tau Ceti proves

The sketch of (b) in `additions/open-curve-gm-trace.md` (lines 60–61) takes "torsion as every
positive-degree cohomology group of a profinite group" from Stacks, Lemma 59.57.6, and the README's
contract for that section repeats it (lines 1216–1217); the unit's needs line does not list it. The
pinned Tau Ceti has the statement: `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`
(RepresentationTheory/Homological/ContCohomology/Torsion.lean), for a compact group and a discrete
representation, in every degree `n + 1`; ProfiniteCohomology §10.7 on main is its home and names it.
An implementer of the unit would otherwise prove it again. Add the declaration to the unit's needs
line, after the three `Ẑ` declarations, and to the contract sentence; the Stacks locator can stay
beside it.

## C03 — The list of downstream consumers is behind the consumers' own texts

The consumers now exist as texts (AbelianDualityOnToriPartII as an open roadmap pull request,
FunctionFieldLeadingTerms and its Part II as packages on the board), and they use more than the list
at lines 1011–1017 says. AbelianDualityOnToriPartII also cites 1.2 (b), 2.7 (c), 2.14, 1.3 (d),
3.11 (a) (for a Check), 3.11 (e) and 3.12 (d): its closing section rests on the last two, "with no
further hypothesis" and "with none of the four classes". FunctionFieldLeadingTerms also cites
1.3 (d), 1.3 (e) and 1.13 (its comparison over `k_p` follows the route of 1.13).
FunctionFieldLeadingTermsPartII also cites 1.5 (b), 2.8 (c), 2.14 and 3.9 (a). No statement is
affected; the list would be exact with these ids added.

## N01 — The id F.9 is added to EtaleCohomologyFoundations by two other changes

The open pull request that adds TwistedBundlesAndHermitianPencilsPartIV has
`### F.9 Gerbes neutralised along a closed subscheme` in EtaleCohomologyFoundations, and the board
package of that roadmap adds the same id: the second to merge renumbers its addition and its
citations.

## N02 — The second Check of 1.13 uses a section no line of needs or contract names

"The lower shriek of EtaleCohomologyFoundations §0.8" (line 482) is cited by this Check only; saying
"used by this Check only", as the other Checks do, would make the needs line complete.

## Declarations of `Suggested.lean`

| declaration | section and context | elaborated type against the README | values computed |
|---|---|---|---|
| `Splits` | namespace `TauCetiRoadmap.AbelianDualityOnTori`; no `variable`; own binders `{X Y : Type*} [AddCommGroup X] [AddCommGroup Y] (d : X →+ Y)` | 2.6 (b): onto, and for `n ≥ 1` (`0 < n`) the kernel is `n`-divisible within itself | `ℤ → ℤ/2`: onto, `2 = 2·1`, `1 ∉ 2ℤ`: false. `ℚ/ℤ ⊕ ℚ → ℚ/ℤ`: kernel `0 ⊕ ℚ`: true. `X = 0 → Y = 0`: true |
| `Lock` | same; own binders for `X Y X' Y'`, `d`, `d'`, `f : X →+ X'`, `g : Y' →+ Y` | 2.6 (c), word for word | `X = 0`, `Y = ℤ/3`, `ℓ = 2`: `χ∘2 = 0 ⇒ χ = 0 = d(0)`: holds. `Y = 0`: says `f` is onto |
| `splits_of_forall_prime_lock` | same; `[AddGroup.FG Y]` in its own signature; hypothesis over `ℓ.Prime`, maps `ℓ • AddMonoidHom.id` | 2.6 (d) at the README's generality (two universes, any `X`) | true: locks compose to every `n ≥ 1` (`n = 1` is `x = x′`); a character of a finitely generated group has finite image of order `n`, and the lock at `x′ = 0` gives a preimage; the lock at `x′ = x ∈ ker d`, `χ = 0` divides. Without `FG`: `X = 0`, `Y = ℚ`, all locks hold, `Hom(ℚ, ℚ/ℤ) ≠ 0`: false |

No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; one module docstring naming the
four headline groups as not statable with the carrier each lacks (no compact complex of a pocket, no
étale sheaf of points of a group scheme beyond `GmEtale` and `muEtale`, no étale `RΓ_c`: searched in
the pinned Tau Ceti under AlgebraicGeometry/Sites/Etale and by `compactSupport`, `lowerShriek`,
`Biextension`). The theorem is not padding by the one-tactic probe: the formal library's own proof of
it (`Lock.assemble`, read) is an induction over `Nat.recOnMul` and two further arguments. No Lean was
run in this pass; the types are those recorded for the file, compared by hand.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `ι_∞`, `φ`, fibre sign, `frac` | `T + T⁻²`; `𝔽_8`, `β³ = β + 1`; `0 : ℤ → ℤ`; `m = 3, n = 2` | `T⁻¹ + T²`; `β⁴ = β·β³ = β² + β`, squaring gives `β²`; `δ(1) = [(0, −1)]`; `3/6 = 1/2` | agree | none |
| Conventions: `L_k = L_p ⊗ k` | series fixed by a power of Frobenius | coefficients in one `𝔽_(p^m)`; `⋃_m 𝔽_(p^m)((T)) = ⋃_m L_p ⊗ 𝔽_(p^m)` | equal | none |
| 1.1 Checks | `(T, T⁻¹)`, `(T, T)` | units `cT^i`, `ι_∞(cT^i) = cT^(−i)`; `(T, T)` needs `i = 1 = −1` | agree | none |
| 1.2 (a), lisse against `IsFiniteLisse` | `ℤ` over `Λ = ℤ`; a sheaf killed by `n` over `ℤ/n` | pinned definition is `IsLocallyConstantIn … (ModuleCat.isFG Λ)`: `ℤ` passes; over `ℤ/n` finitely generated = finite | as stated | none |
| 1.2 (b) extension and kernel clauses | squares of specialization maps; non-noetherian reading | five and four lemmas; both clauses also hold with no noetherian hypothesis (a map of finite constant sheaves is locally constant) | true | none |
| 1.2 (c) | `S = T = Spec k`, `X = S ⊔ S`; `Spec Frac R → Spec R`; `f` étale surjective only | two lifts, one through `v`; no lift; a point of the closed fibre and a section through it | true; properness needed | none |
| 1.2 (d), 1.3 (b)–(e) | `𝔾_m`: `n = p`, `0`, `1`, `ℓ`; abelian scheme of dimension `0`; stalk at the generic point | `(x^p)′ = 0`; `T ∉ (𝔽_p(T)^sep)^p`; `0` not onto, `gcd(0, p) = p`; rank `n⁰ = 1 > 0`; `A[n](𝔽_p(T)^sep) = A[n](L_p^sep)` | agree | none |
| 1.4 Top (iv), (v), coinvariants (3)–(5) | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`; `F_U = ℤ/ℓ`, `μ_ℓ` | coinvariants of `ℤ/ℓ(−1)`: orders `2, 1, 3`; `#μ_ℓ(𝔽_p) = 2, 1, 3`; `μ_ℓ`: `ℓ` | both sides equal | none |
| 1.5 | `T + T²`; `ℤ[√−5]`; `R = K = ℤ` | orders `1`, `−2`; class number `2`; `Pic ℤ = 0` | agree | none |
| 1.13 | degree `0`, `ℤ/ℓ`; `p`-torsion `F_U`; `K^h_0` against `𝔽_p((T))` | `ker(ℤ/ℓ → (ℤ/ℓ)²) = 0 = H⁰_c`; lower shriek and Gabber's theorem need only torsion; countable against uncountable | agree | none |
| 2.6 (a)–(c) | `d(x) = n·y`; torsion and cokernel clauses on `ℤ/3`, `ℤ/4`; criterion (1)–(3); detection | `z = z₀ + w`; `q(0)(1) = 1/3 ≠ 0` for non-additive `f`; exponent `2` against `4`; `χ − d(x₁)` vanishes on `im g`; `Y/im g` finite | true | none |
| 2.7, 2.8 | `μ_p`; `C(2·id)` on a pocket killed by `2`; `0 → ℤ → ℤ → ℤ/2`; (e) with `d = 1`, `0` | `μ_p = 0`; `C(0) = 0`; `0 → 0 → 0 → ℤ/2`; `H^(i−1)(local)` and `H^i(U)` torsion for `i ≥ 2` | agree | none |
| 3.9 | `u = (cT^i, cT^(−i))`; `ord_0 − ord_∞`, `i = 1`, `n = 4`; `−tr` | `0`; `2/4 ≠ 0`; Splits(−d) ⇔ Splits(d) | agree | none |
| 3.10 (a), (c) against the supplier | a bend of `P′` to `P` over `(g, f)` | AbelianDualityAndLifting §3.6 (b), (d) with `B = P′`, `C = P`: a map from the row extension of `P` at `y = g(z)` to that of `P′` at `z` over `f` | direction as stated | none |
| 3.11 (a) | cocycles in the fibre convention | `(0, −z) + n·(a₁, u₁) = (n·a₁, n·u₁ − z) = d(a₂, −u₂)`; `δ_hs(z) = −n·t`; `n·w(t) = deg(z)` | `tr(cup_n x) = deg(z)/n` | none |
| 3.11 (c), (e), Checks | `(T, 1)`, `(T, T)`, `n = 6`; `H²(U_p, 𝔾_m)`; `HC²(GM_p)` | `1/6`, `1/3`; `0 ⊕ ℚ/ℤ`; kernel of `χ ↦ (χ, −χ)` is `0` | (c), (e) true; last Check: C01 | C01 |
| 3.12 (c) | steps (2)–(6) chased; `i = 3`, `i > 3`; zero pair | `inv` bijective on `H³(C(M))` of order `ℓ`; `r∘f = id`; `w∘δ = 0 ⇒ y = 0 ⇒ c = 0 ⇒ w = 0`; field (ii) | true | none |
| unit F.0.A3 | `j_!ℤ/2`; `Spec k`; infinite constant sheaf; a set `E ∋ v` stable both ways | `0 → ℤ/2`; all bijective; infinite stalks; every component through `v` has its generic point in `E` | as Stacks states it | none |
| unit F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹` | forget-supports; `H⁰_c = 0`, `H²_c ≅ H¹(K^h_∞, ℤ/ℓ) ≅ ℤ/ℓ` | agree | none |
| unit R02.4.9 | `ℓ = 1`; `𝔾_m` over `𝔽_3`, `𝔽_5`; `F = μ_ℓ` | all groups `0`, `#H³_c(μ_1) = 1`; orders `2`, `1` on both sides; `(ℤ/ℓ)^φ = ℤ/ℓ` | true | none |
| unit R02.4.10 | degrees `2, 3`; both sign conventions; `p ∣ n` in (a) | `−2 + 3 = 1`; `δ_h(z) = −n·t` twice; kernel and cokernel of `n` on `𝔾_m` torsion, two columns | true; one citation: C02 | C02 |

## The formal library, read at the commit the README names

Nineteen files (OAI26lib; a line of the file is the cached line minus 4): CompactSupportDuality/
{Spec, Splits, Lock, Rich, Watch, Trace, Away, Realizes, Full, High, Extension},
CompactSupportCohomology/{Top, Pulling, Lisse, Coinv, TameTheory, Strict, Sea},
AbelianVarieties/ExtensionSpec and Assembly/BirchSwinnertonDyer.

- Statements agree with the README: `Calibrated`, `Compatible`, `Duality` and the class `Theory`
  with 3.9 (b)–(e) (finite generation of `D(U_p)`, vanishing for `i ≥ 3`, `Splits` and compatibility);
  `Tame` and `TameTheory` with 1.3 (b), (c) (`p.Coprime n`); `Top` with the five fields of 1.4 (a);
  `Coinv` with (1)–(5) of 1.4 (c), over all Laurent series; `Pulling` with 1.3 (a); `properLift`,
  `finiteLifts`, `liftEtale` with the three clauses of 1.2 (c); `Rich`, `cyclic_of_primitive`,
  `bijective_post` with 3.10 (d); `Watch`, `Test` with 3.10 (e); `Realizes` with 3.12 (b);
  `ExtensionCriteria` with the two criteria of 3.12; `Away.step` with 3.12 (c), its four class
  arguments and `[AddGroup.FG D.ratPt]`; `trace_exists` with 3.11 (c) (its class arguments are (RE)
  at universe `0`, the top and the tame class, with `(W_p)` and `h` as hypotheses).
- Statuses agree: the tame class is an instance with no class argument; the coinvariants class is
  closed from the Hochschild–Serre class at universe `0`, local base change at universe `1` and the
  bounds; the top class from six class arguments; the extension criteria from two; the duality
  class from fourteen, counted. Forty-seven line locators of the Provenance were checked in these files
  and all point at the declarations named.

## Supplier citations

AbelianDualityAndLifting, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartVI are now
packages on the board; their cited sections were read in those packages, at the heads of their
pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: fibre and sign `y ↦ (0, −y)` (opening), (a)–(c), (e), (f), (i) | id in the Dependencies |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | board package | yes: (a) `k`, `k[T, T⁻¹]`, the returning series, `φ = a⁻¹` | id in the Dependencies |
| 1.1 | NeronModelsAndHeights §1.1 | open head | yes: (a), (b) | |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 1.2 | EtaleCohomologyFoundations §F.0.1 | main | yes: stalks, locally constant, finite lisse | |
| 1.2 | EtaleCohomologyFoundations §F.0.2 | main | yes | |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (§F.0.A3) | unit of this package | yes | last unit of the layer on main is F.0.A2 |
| 1.2 | AbelianDualityAndLifting §1.1 | board package | yes: Conventions and §1.1, groups separated of finite type | id in the Dependencies |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes: (a) | |
| 1.3 | AbelianDualityAndLifting §1.1 | board package | yes: (a3) | |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (e) | |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | board package | yes: (a) | |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (g), conditions with `ar_v → geo_v` and `φ`-stability | |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | board package | yes: (b) | |
| 1.5 | NeronModelsAndHeights §1.1 | open head | yes | |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` | |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (e), Godement complexes of global sections | |
| 1.13 | NeronModelsAndHeights §1.1 | open head | yes: (b) | |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | main | yes: `RΓc` on the torsion domain of §0.8, no invertibility | |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | unit of this package | yes | N01 |
| 1.13 | DefectOfValuedFields §4.1 | main | yes | |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | written by RankGapsOnThickCrosses |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (e) | |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes | |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (e), (i) | |
| 2.8 | AbelianDualityAndLifting §1.1 | board package | yes | |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes: (a) | |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes: `affineArtinVanishing`, every torsion sheaf | |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.9) | unit of this package | yes | last unit on main is R02.4.8 |
| 3.9 | AbelianDualityAndLifting §§1.1, 3.6 | board package | yes: §1.1 (b) dual pairs on fibres; §3.6 opening, (a), (d) row extensions exist | |
| 3.10 | AbelianDualityAndLifting §3.6 | board package | yes: (b) bends over `(f, g)`; (d) maps along bends, Baer sum, splitting at `0` | direction checked (table above) |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | board package | yes: (a), (b) the cup as the five maps, (i) | |
| 3.11 | NeronModelsAndHeights §1.1 | open head | yes: (b) | |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes: `curve_Gm_cohomology` | |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.10) | unit of this package | yes | |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3, 3.6 | board package | yes: §2.3 (étale multiplication), cited there from GroupSchemesOverABase §5.6; §3.6 (e) (divide), (realize) over every scheme, `n ≠ 0` | |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| F.9 | EtaleCohomologyFoundations §§0.7, F.2.5 | main | yes: both triangles for every `Λ`, on the enhanced derived category; `Rf_!` on `D⁺` with torsion cohomology | unit |
| F.9 | SchemeAndStackFoundations §§2.11, 2.15 | main | yes: `finite_pushforward_exact`; Gabber for henselian pairs and torsion sheaves; limits | unit |
| R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3, F.3.0 | main | yes: curve duality for `Λ = ℤ/n`, `n` invertible, finite Tor amplitude, over a qcqs base with base change; field-extension exchange; finiteness on proper schemes; vanishing above `2 dim` applied to `j_!F` on the compactification | unit |
| R02.4.9 | SchemeAndStackFoundations §2.15 | main | yes | unit |
| R02.4.10 | ArithmeticGaloisDuality §R02.4.9 | unit of this package | yes: the two columns | unit |
| R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes | unit; C02 for the uncited input |

Citations outside the needs lines, opened: GaloisActionOnEtaleCohomology §2.5 (main) and §2.7 (a)
(defined only at the head of the open pull request that adds
DivisorClassesOnSurfacesOverFiniteFieldsPartIII; it states the fibre of `1 − φ^*` for torsion stalks
and after derived reduction modulo every `m`, as the Conventions say); ArithmeticGaloisDuality
§§R02.2.1, R02.4.5, D7.5 (main); EtaleHomotopyTypes §3.8a (main).

## Mechanical checks

Dependency check:

```text
depcheck: 156 roadmaps, 1027 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 7efa13e25b74 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems

From the Summary: (1) the duality class 3.9 (e), a statement proved in the second part; (2) the
calibrated trace 3.11 (d), (e); (3) the step away from the characteristic 3.12 (d), with the tame
class 1.3 (d), (e) and the assembly lemma 2.6 (d); (4) compact supports, 1.13 and 2.14. None of the
four is statable at the pins (carriers above), and the module docstring says so for each. Nothing is
stated through a stand-in; nothing is padding.

## Ownership

The four added statements were searched again by object on main and at the open heads (specialization
maps with bijectivity, compact support as a fibre over henselian local fields, top-degree duality on
an open curve, a trace on compactly supported `H³` of `𝔾_m`): no other owner. The pinned Tau Ceti
has no specialization maps of étale stalks and no lifting statement of the shape of 1.2 (c).
AbelianDualityOnToriPartII, now an open roadmap pull request, cites this roadmap section by section
and restates nothing it owns; its `Suggested.lean` declares no name of this file. No other
`Suggested.lean` on main or at an open head declares `Splits`, `Lock` or
`splits_of_forall_prime_lock`.

## Verified sound

Counts: 3 declarations read; 14 README sections with their clauses and 4 units read; 26 source
locators verified in the texts (Milne: II §2 p. 166, Proposition 2.3 (d), Lemma 2.4, Proposition 2.6,
Theorem 3.1, Corollary 3.3, III Lemma 8.1, B.4, B.5, with the printed pages from the running heads;
Stacks: Section 59.75, Remark 59.75.3, Lemmas 59.75.5, 59.75.6, 59.57.6 with their tags; the
manuscript: §13.2.1 and Theorem 1.2; Suzuki: Theorem 3.1.3 and Proposition 3.2.1) and 47 line
locators of the formal library; 68 Checks recomputed (55 in the README, 13 in the units); 51 supplier
citations checked (table above); 30 pinned declarations opened, all under the names and files the
README and the units give (the five and four lemmas exist as `AddMonoidHom.…` through `to_additive`;
the Picard instance for GCD domains is in RingTheory/PicardGroup.lean).

Policy: the pull request changes only the package folder; no pull-request number, process word, gap,
record line or machine path in the README, the Lean file or the units; every target has a locator;
the units cite only locators the README gives.

Filed text: 12 sections, the preamble and the paragraph on the manuscript compared (board issue 45408); departures: none. The row `corrected: F02` of the package's report (§6 (b), "an additive `f`", "an additive `g`") was checked against that finding: the two non-additive instances of the Checks of 2.6 refute the filed wording, and the formal library has both maps additive. 1.3 (e), 1.13, 2.14, 3.11 (e) and 3.12 (d) stand beside the filed statements, which stay with their statuses.

Source independence: 10 passages compared with 4 sources (Stacks, MilneADT, OAI26TCD, OAI26lib), none shared beyond phrases the mathematics forces (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186; the sketch of the unit F.0.A3 has the steps of the proof of Stacks, Lemma 59.75.5, in its own sentences, longest run five words); largest share OAI26lib, 64 of about 84 locators; contents compared with OAI26lib, a library of files with no table of contents (each layer draws on several of its folders), and with the contents page of OAI26TCD (the roadmap answers to one subsection of its §13): independent.

Research link: the duality class is the formal library's form of the duality for abelian schemes over an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which OpenAI 2026, §13.2.1, takes toward its Theorem 1.2, the Birch–Swinnerton-Dyer formula over global function fields; rests on the README's Provenance and on those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (nineteen files read) and unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Classical duality: Milne, BookSurge 2006 (title page read); Suzuki, Nagoya Math. J. 240 (2020), per the manifest's DOI.

## Not verifiable

- The published Nagoya version of Suzuki's paper: only arXiv v4 was read, as the manifest says.
- The formal library beyond the nineteen files named above (among them Circ, Kernel, Torsion, Pair,
  Cup, Duality, TopProof, CoinvTheory and the files of SelmerComplexes): their line locators in the
  Provenance were not checked.
- No Lean was run in this pass.
- Whether F.9 is the id the layer EC.5 takes on main, whose last unit is F.3a, is the worker's
  placement check.

## Source issues

- none

## For the human reviewers

- **Licence.** `Splits`, `Lock` and `splits_of_forall_prime_lock` in `Suggested.lean` agree in names, binder names and statements with `Splits`, `Lock` and `Lock.assemble` of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/CompactSupportDuality/{Splits, Lock}.lean (Apache-2.0 per the manifest); both files read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4c34304f09110e3527f1881bbb0e904125d64fcc", "job": "RT-AbelianDualityOnTori~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
