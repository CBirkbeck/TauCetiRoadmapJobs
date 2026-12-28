<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8149433032 -->
Red team round 2 pass b (claude) of 4c34304

Verdict: accepted

**Source independence:** 16 passages compared with 4 sources (MilneADT, Stacks, OAI26TCD, OAI26lib; Suz20 is cited by number only), none shared beyond what the mathematics forces (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186; the hypothesis of the unit §F.0.A3 against Stacks line 6219, four words); largest share OAI26lib, 74 of 88 locators; it is a library of files with no table of contents, Layers 2 and 3 both draw on one of its folders and Layer 1 on three: independent.

**Research link:** The duality class is the form on the torus of the duality for abelian schemes over an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which OpenAI (2026), §13.2.1, takes toward its Theorem 1.2 on abelian varieties over global function fields; rests on the README's Provenance and on those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (Spec.lean read) and its unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Standard duality: Milne, BookSurge 2006; Suzuki, Nagoya Math. J. 240 (2020), per the manifest.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every repair of
round 1 is in place at this head and none introduced an error. The whole of
`packages/AbelianDualityOnTori/README.md`, `packages/AbelianDualityOnTori/Suggested.lean` and the four
units under `packages/AbelianDualityOnTori/additions/` was read again; the statements, routes and Checks
were recomputed (table below); every supplier citation was resolved again, on main, at the open heads
and in the designs on the board; the filed text was compared section by section.

## Round 1, finding by finding

- **Pass b, F01 (P2): repaired.** The sketch of the unit §R02.4.9 now reads "sections without supports
  descend, the degree-`0` edge of the Hochschild–Serre spectral sequence of the profinite Galois covering
  `U_k̄ → U` … giving `H⁰(U, Hom(F, μ_ℓ)) = H⁰(U_k̄, Hom(F, μ_ℓ))^(Gal(k̄/𝔽_q))`, and the invariants of
  `Gal(k̄/𝔽_q)` on a discrete module being those of `φ`, whose powers are dense". Recomputed on the
  instance that refuted the old reason, `U = 𝔾_m`, `F = μ_ℓ`: `H⁰(𝔾_(m,k̄), ℤ/ℓ)^φ = ℤ/ℓ = Hom(μ_ℓ, μ_ℓ)`,
  while `H⁰_c(𝔾_(m,k̄), ℤ/ℓ) = 0`; the new fifth Check says exactly this. The profinite version of
  `hochschildSerre_galois_covering` is in SchemeAndStackFoundations §2.15 on main, which the unit's needs
  line lists.
- **Pass a, C01: repaired.** (RE) is cited as "the section of SchemeAndStackFoundations Layer 2 on torsion
  of cohomology above the non-torsion locus (the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  writes into SchemeAndStackFoundations)" in the Conventions and in Scope and ownership; no `§2.28`
  remains. The section exists under that title at the head that adds
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and (RE) is its case with empty hypothesis.
- **Pass a, C02: repaired.** The third Check of the unit §R02.4.10 is now the identity
  `tr(cup_n(x)) = deg̅(x_k̄)/n` for every `x`, in both conventions. Recomputed with `y ↦ (0, y)`:
  `h(a₂) − z = n·u₁ − du₂`, `d(a₂, −u₂) = (n·a₁, z + n·u₁)`, so `δ_h(z) = −n·t` again; extending `+deg`
  gives `−tr`, which the identity excludes. The sketch names `∂̄`.
- **Pass b, C01: repaired.** The contract with SchemeAndStackFoundations calls the Godement section "the
  section RankGapsOnThickCrosses writes into that layer"; at the head that adds RankGapsOnThickCrosses
  the section *Godement cochains on the small étale site* is there, and RankGapsOnThickCrosses is earlier
  in the merge order.
- **Pass b, C02: repaired.** The module docstring says "None of the four headline statements is statable
  at the pins. Of the statements that go with them, the assembly lemma, the one algebraic step of the
  third, is statable".
- **Pass a, N02 and pass b, N01: repaired as far as the suppliers can be read.** The needs lines of 1.1,
  1.5, 1.13 and 3.11 carry "NeronModelsAndHeights §1.1"; the Conventions name the three suppliers that
  remain without an id on the needs lines, and the Dependencies paragraphs give their ids.
- **Pass a, N03: repaired.** "With `β` as in the Check of the Conventions, `φ(βT³) = (β² + β)T³` has order
  `3`".
- **Pass b, N04: repaired.** "Appendix B, Proposition B.4 and Corollary B.5 (pp. 314–315)"; B.4 is on
  printed page 314 and B.5 on 315 (MilneADT lines 11279, 11317), and the manifest has the same.
- **Pass a, N01, pass b, N02 and N03: settled.** They concern ids that change at merge time and the
  description of the pull request; the reason given is right. N01 below records the id once more, as one
  remark.

## C01 — In the sketch of clause (a) of the unit §R02.4.10 the five lemma is applied to a ladder whose left map is not shown to be bijective

An implementer who follows the sketch reaches two short exact sequences with "the same two terms" and no
map between the left-hand terms that is known to be an isomorphism. The sentence is in
`packages/AbelianDualityOnTori/additions/open-curve-gm-trace.md`, proof sketch of (a), lines 39–47: the
Hochschild–Serre sequence of `U_k̄ → U` "has two columns … and so does the fibre of `1 − φ`, with the
same two terms; the five lemma, applied to these short exact sequences …". For a torsion sheaf `G`, `h`
does map `0 → F¹Hⁱ(U, G) → Hⁱ(U, G) → Hⁱ(U_k̄, G)^φ → 0` to
`0 → H^(i−1)(U_k̄, G)_φ → Hⁱ(W) → Hⁱ(U_k̄, G)^φ → 0`, with the identity on the right. But the map it
induces on the left, from `F¹ ≅ H¹(Ẑ, H^(i−1)(U_k̄, G))` to the coinvariants, is only known to be a map
between two abstractly isomorphic groups: nothing in the sketch makes it injective or onto, and equal
orders, where the groups are finite, do not. The spectral sequence of
SchemeAndStackFoundations §2.15 does not say that its edge `H¹(Ẑ, H^(i−1)) → Hⁱ(U, G)` is the connecting
map of the fibre of `1 − φ` on the chosen cochains. The clause itself is true, and the sections on the
needs line do give it: `G ↦ Hⁱ(U, G)` and `G ↦ Hⁱ(W(G))` are cohomological δ-functors on torsion sheaves
(the complexes are exact in each degree on short exact sequences, as the unit assumes), `h` is a map
between them, bijective in degree `0` (`H⁰(U, G) = H⁰(U_k̄, G)^φ`), and both vanish in positive degrees
on an injective torsion sheaf `I` (`Hⁱ(U_k̄, I) = 0` for `i > 0`, and `H⁰(U_k̄, I)_φ = H¹(Ẑ, H⁰(U_k̄, I))`
embeds in `H¹(U, I) = 0` by the same spectral sequence); so `h` is bijective in every degree. Replacing
"the five lemma, applied to these short exact sequences" by that sentence, for `U` and for each
`Spec K̂_i`, closes the step; the five lemma is then used only for the kernel and cokernel in `𝔾_m/n`
and on the fibres, where the ladders are those of `h`. Checked on `U = 𝔾_m` over `𝔽_q`, `G = ℤ/ℓ`,
`i = 1`: both sides are `ℤ/ℓ ⊕ ℤ/ℓ` when `ℓ` divides `q − 1`, and the argument gives the bijection
without identifying the two copies by hand.

## C02 — The list of sections that AbelianDualityOnToriPartII uses is shorter than what that roadmap cites

A reader of *Downstream consumers* (line 1011) would take 1.2 (b), 1.3 (d), 2.7 (c), 2.14, 3.9 (c),
3.11 (a), (e) and 3.12 (d) to have no user in the second part. At its open head,
AbelianDualityOnToriPartII lists them all under *From TauCetiRoadmap.AbelianDualityOnTori* (with
§1.1 (c), §2.8 (b)–(d) by clause), each with the content this README gives it. Adding the eight ids to
the bullet makes the two texts agree; nothing else in the bullet is wrong.

## N01 — Three adders of the id F.9 in EtaleCohomologyFoundations

Roadmap pull request 8224 (its §F.9 is *Gerbes neutralised along a closed subscheme*), the board package
TwistedBundlesAndHermitianPencilsPartIV and this package each add a section with the id F.9 to
EtaleCohomologyFoundations: the second to merge renumbers its addition and its citations.

## N02 — The needs line of 3.12 does not list §3.9

The statement and route of 3.12 use the traces of 3.9 (b) and the extensions at a point and `δ_E` of
3.9 (a) directly; §3.9 reaches the needs line only through §3.10. Adding `3.9` to the list (line 974, and
the Dependencies of Layer 3) creates no cycle.

## Declarations of `Suggested.lean`

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `Splits` (def, real body) | no section variable; `X Y : Type*`, `AddCommGroup` each, `d : X →+ Y` | 2.6 (b) | `ℤ → ℤ/2`: onto, `2 ∈ ker d`, `2 = 2·z` forces `z = 1 ∉ ker d`: false. `ℚ/ℤ ⊕ ℚ → Hom(ℤ, ℚ/ℤ)`, `(a, b) ↦ (m ↦ ma)`: onto, kernel `0 ⊕ ℚ` divisible: true. `n = 0` excluded by `0 < n` | as README |
| `Lock` (def, real body) | four types, `d`, `d'` into `AddCircle (1 : ℚ)`, `f : X →+ X'`, `g : Y' →+ Y` | 2.6 (c) | `Y = 0`, `f = ℓ`: "every `x'` is `ℓ·x`". `f = g = id`: holds with `x = x'`. `X = 0`, `Y = ℤ/3`, `ℓ = 2`: `χ ∘ 2 = 0` gives `χ = 0`, holds | as README |
| `splits_of_forall_prime_lock` (theorem) | `[AddGroup.FG Y]` in its own signature; `h` over `ℓ : ℕ`, `ℓ.Prime` | 2.6 (d) | Locks compose, so the lock holds at every `n ≥ 1` (`n = 1` is the identity lock). A character of a finitely generated `Y` has finite cyclic image of order `n`; the lock at `x' = 0` gives `x` with `d x = χ`. For `x ∈ ker d`, the lock at `x' = x`, `χ = 0` gives `z` with `n·z = x`, `d z = 0`. Without `FG`: `X = 0`, `Y = ℚ`: every lock holds, `Hom(ℚ, ℚ/ℤ) ≠ 0`, `d` not onto | true as typed; hypothesis needed |

The elaborated types printed for the file have every binder of the source (`[AddGroup.FG Y]` among them);
no section variable exists to lose. I ran no Lean. The theorem is not a one-tactic consequence of the
library (the pinned Mathlib and Tau Ceti have no definition of this `Splits` or `Lock` and no statement
on divisible kernels in Algebra/Module/CharacterModule.lean; Mathlib's `Polynomial.Splits` is another
notion in another namespace), and no other `Suggested.lean` on main or at the open heads declares `Splits`, `Lock`
or the theorem's name.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `ι_∞`, `φ`, fibre sign, `frac` | `T + T⁻²`; `𝔽_8`, `β³ = β + 1`; `0 : ℤ → ℤ`; `m = 3, n = 2, z = 1` | `T⁻¹ + T²`; `x ↦ x⁴` inverts squaring, `β⁴ = β² + β`; `1 ↦ [(0, −1)]`; `3/6 = 1/2` | true | none |
| Conventions: `L_k = L_p ⊗ k` | series fixed by `Frob^m` | coefficients in `𝔽_(p^m)`, and `L_p ⊗ 𝔽_(p^m) = 𝔽_(p^m)((T))`; union over `m` | true | none |
| (RE) | field, `d = 0`; `ℤ` on `Spec 𝔽_q`, `i = 2` and `i = 0` | hypothesis of the cited section empty when `dim ≤ d`; `H² = ℚ/ℤ` torsion; `H⁰ = ℤ` not torsion, `i > d` needed | true | none |
| 1.2 (b) extension and kernel clauses | `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0`; `j_!ℤ/2` on `𝔸¹` | squares of specialization maps, five lemma; `0 → ℤ/2` not bijective | true | none |
| 1.2 (c) | `S ⊔ S → S`; `Spec Frac R → Spec R`; a residue field not separably closed | 2 lifts, 1 through `v`; no lift; the definition of strictly local then fails (`Spec k' → Spec k` has a point and no section) | true; properness needed | none |
| 1.2 (d), 1.3 (b)–(e) | `n = 1`; `n = 0`; `𝔾_m`, `n = p`; `g = 0`; `X` not locally noetherian | fields trivial; `0` not onto on a nonzero stalk; `T` not a `p`-th power in `𝔽_p(T)^sep`; rank `n⁰ = 1 > 0`; stalk formula needs only `A` of finite presentation, and `A[n](R) = A[n](κ)` for `R` strictly henselian | true | none |
| 1.4 Top (iv), (v) against 2.14 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, `F = ℤ/ℓ`; `F = μ_ℓ`; `F = 0` | `(ℤ/ℓ(−1))_φ` of orders `2, 1, 3`; `#μ_ℓ(𝔽_p) = gcd(ℓ, p − 1) = 2, 1, 3`; `ℓ` and `#End(μ_ℓ) = ℓ`; `0, 0` | both sides equal | none |
| 1.5 (a)–(c) | `T + T²`; `ℤ[√−5]`; `R = K = ℤ`; `R = L_k` | orders `1`, `−2`; class number `2`; `Pic ℤ = 0`; a field, `H¹ = 0` | true | none |
| 1.13 | `F_U = ℤ/ℓ`, degrees `0, 1, 2` over `k` separably closed (through the unit §F.9); `𝔾_m`; `p`-torsion `F_U` | `H⁰_c = 0`, `H¹_c = 0`, `H²_c ≅ ℤ/ℓ`; outside the torsion domain; Gabber and the Galois comparison need no condition on the torsion order | true | none |
| 2.6 (b) torsion and cokernel clauses | `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; `X = ℚ/ℤ ⊕ ℚ`, `Y = ℤ`, `n = 2`; non-additive `f`, `g` | `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `X/2X = 0 = Hom(0, ℚ/ℤ)`, `X[2] → Hom(ℤ, ℤ/2)` onto; `1/3 ≠ 0`, exponent `2` against `4` | true; additivity needed | none |
| 2.6 (c), (d) | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3, ℓ = 2`; `ℚ → ℚ/ℤ` | `ℓ`-divisibility; all locks, not onto; lock at `2` only, not onto; kernel `ℤ` not divisible | true with `Y` finitely generated | none |
| 2.7, 2.8 | `μ_p` on `U_p`; `0 → ℤ → ℤ → ℤ/2 → 0`, `n = 2`; `ℚ`; `0 → μ_n → 𝔾_m → 𝔾_m → 0` against the definition of extension in 2.8 (a) | `0`; `0 → 0 → 0 → ℤ/2` not exact; torsion-free and nonzero; `n`-th power not onto on points of a local ring, so not an extension there, while a row extension is (a `𝔾_m`-torsor is trivial over a local ring) | hypotheses needed; definitions consistent with their use | none |
| 3.9, calibration | `u` a restricted global unit `cT^i`; `ord_0 − ord_∞`, `i = 1`, `n = 4`; `−tr`; against the formal library's definitions | `i − i = 0`; `2/4 ≠ 0`; `Splits(−d) ⇔ Splits(d)`; calibration, compatibility, duality and the class of 3.9 (b)–(e) have the quantifiers of OAI26lib lines 46–64 | true | none |
| 3.10 (d), (e) | `ℤ/4`, `ℤ/2 × ℤ/2`; two watches composed | `e = id`, no value `1/4`; onto-ness of `cap(tr, B″)` passes to `cap(tr, B′)` by the second lock, so both injectivity clauses apply | true | none |
| 3.11 (a) | cocycles in the fibre convention | `d(a₂, −u₂) = (n·a₁, n·u₁ − z)`, so `δ_hs(z) = −n·t`, `n·w(t) = deg(z)` | `tr(cup_n x) = deg(z)/n` | none |
| 3.11 (c), (e) and Checks | `(T, 1)`, `(T, T)`, `n = 6`; `H²(U_p, 𝔾_m)` | `1/6`, `1/3`; `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ` | true | none |
| 3.12 (c) steps (2)–(6) | chase with `A = D = 0`; `i = 3` and `i > 3`; criterion (1)–(3) of 2.6 (c) | `inv` bijective onto `(1/ℓ)ℤ/ℤ` by (iv) and richness; `r ∘ f = id` by the bijection for `M`; `cap(·)(y) = 0`, `cap` onto, so `y = 0`, `c = 0`, `w = 0` | true | none |
| unit §F.0.A3 | `j_!ℤ/2`; `Spec k`; infinite constant sheaf; irreducible components not through the image of `v` | `0 → ℤ/2`; all bijective; infinite stalks; after removing them every point generizes to a generic point that generizes `v` | true; as Stacks, Lemmas 59.75.5 and 59.75.6 | none |
| unit §F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹`, degrees `0, 1, 2`; `k(T)` in place of `K^h_∞` | forget-supports; `0, 0, ℤ/ℓ`; `k(T)^×/ℓ` infinite | true | none |
| unit §R02.4.9 | `ℓ = 1`; `(q, ℓ) = (3, 2), (5, 3)`; `F = μ_3` over `𝔽_5`; trivial `Ẑ`-module `ℤ/2` | all groups `0`, one element; `ℤ/2`, `0` on both sides; three elements; `ℤ/2, ℤ/2, 0` | statement and sketch true | none |
| unit §R02.4.10 | `n = p` in (a); `(T, T⁻¹)`, `(T, 1)`; degrees `2, 3`; the other sign convention | cohomology sheaves of `𝔾_m/p` are `p`-torsion and `Ẑ` has `H² = 0` on every discrete torsion module, so (a) holds; `0`, `1`; `−2 + 3 = 1`; `δ_h(z) = −n·t` in both | (a)–(c) true; sketch of (a): C01 | C01 |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | fibre and sign, (a)–(c), (e), (f), (i); id in the Dependencies |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | design on the board | yes | heading present; clauses (a), (b) as cited |
| 1.1 | NeronModelsAndHeights §1.1 | head of its open pull request | yes | (a) `G_p`, `L_p`, signs, `ι_e`; (b) the line and torus |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | head of its open pull request | yes | `A_s`; (a) stalks; (c) pull-back |
| 1.2 | EtaleCohomologyFoundations §§F.0.1 and F.0.2 | main | yes | locally constant, "finite lisse … finite values"; finite étale covers |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (§F.0.A3) | unit of this package | yes | last unit of the layer on main is F.0.A2 |
| 1.2 | AbelianDualityAndLifting §1.1 | design on the board | yes | groups over a base, (a3) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | (a) |
| 1.3 | AbelianDualityAndLifting §1.1 | design on the board | yes | (a3) |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | rank `\|n\|^(2g)`, étale where `n` is invertible, `A[n]` finite étale there |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | — |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | pockets, `C`, (a) for `q_F` |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | design on the board | yes | `G_k` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | (g) conditions |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | design on the board | yes | (b) |
| 1.5 | NeronModelsAndHeights §1.1 | open head | yes | — |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes | `hilbert90` for every scheme |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | sections are `S`-morphisms |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | (e): Godement complexes of global sections |
| 1.13 | NeronModelsAndHeights §1.1 | open head | yes | (b) |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | main | yes | `RΓc` on the torsion domain, computed through a compactification |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | unit of this package | yes | N01 |
| 1.13 | DefectOfValuedFields §4.1 | main | yes | bullets on henselian `K` in `K̂` and on splitting fields |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes | `etale_galois_comparison` |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head that adds RankGapsOnThickCrosses | yes | cited by title; writer named in the contract |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | (e) maps of pockets |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | — |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes | *Scheme.etaleAdjunction* |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | (e), (i) |
| 2.8 | AbelianDualityAndLifting §1.1 | design on the board | yes | — |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | (a) |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head that adds RankGapsOnThickCrosses | yes | — |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes | `affineArtinVanishing`, no condition on torsion orders |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.9) | unit of this package | yes | last unit of the layer on main is R02.4.8 |
| 3.9 | AbelianDualityAndLifting §§1.1 and 3.6 | design on the board | yes | dual pairs; (a), (d) row extensions |
| 3.10 | AbelianDualityAndLifting §3.6 | design on the board | yes | (b) bends; (d) maps along bends, Baer sum |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | design on the board | yes | (a), (b), (i) |
| 3.11 | NeronModelsAndHeights §1.1 | open head | yes | (b) |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes | `curve_Gm_cohomology`, `H^q = 0` for `q ≥ 2` |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | head that adds RankGapsOnThickCrosses | yes | — |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.10) | unit of this package | yes | C01 on its sketch |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3 and 3.6 | design on the board | yes | (étale multiplication); (e) over every scheme, T1 there |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | — |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | — |
| §F.9 | SchemeAndStackFoundations §§2.11 and 2.15 | main | yes | `finite_pushforward_exact`; Gabber for henselian pairs and torsion sheaves; limits |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3 and F.3.0 | main | yes | curve duality over a qcqs base for `Λ = ℤ/n`, finite Tor amplitude; F.3.0 asks for invertible orders, satisfied |
| §R02.4.9 | SchemeAndStackFoundations §2.15 | main | yes | Galois comparison; profinite Hochschild–Serre |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15 and 2.16 | main | yes | `hilbert90`, limits, profinite Hochschild–Serre, `curve_Gm_cohomology` |

Named in prose and opened as well: GaloisActionOnEtaleCohomology §2.5 (main) and §2.7 (a) (the head that
adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII; it states the fibre of `1 − φ^*` for torsion stalks
and after reduction modulo every `m`); ArithmeticGaloisDuality §§R02.2.1, R02.4.5 and D7.5;
TwistedBundlesAndHermitianPencils §2.1 (a); the supplier gap of EtaleHomotopyTypes on main that asks
EtaleCohomologyFoundations for the criterion for constructible sheaves, as the Status of 1.2 says; the
contract of AbelianDualityOnToriPartII with this roadmap at its open head (C02).

## Mechanical checks

Dependency check: `depcheck: 156 roadmaps, 1027 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 7efa13e25b74 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The pull request changes the package folder only: README, `Suggested.lean`, manifest, metadata,
`additions.json`, the four units and three reports.

## Headline theorems

From the Summary: the duality class (3.9 (e), a statement); the calibrated trace (3.11 (d), (e)); the step
at `ℓ ≠ p` (3.12 (d)); compact supports (1.13, 2.14). None is statable at the pins: the pinned Tau Ceti
has no compact complex of a pocket, no `cup_n` or end classes, no biextensions by `𝔾_m`, no sheaf of
points of a group scheme other than `GmEtale` and `muEtale`, and no étale `RΓ_c` (searched by object).
The module docstring names each and what it lacks. The one theorem stated, 2.6 (d), is the algebraic step
of the third, and the docstring says so. No padding, no `example`, no `set_option`, no sorry'd data, no
`lemma`.

## Ownership

Searched by object on main, at the open heads and among the board's packages: the specialization
criterion (Stacks tags 0GJ7, 0GKC), compact support as a fibre over henselian local fields, top-degree
duality on an open curve in étale-sheaf form, a trace on `H³_c(U, 𝔾_m)`. No other owner. The fibre of
`1 − φ` for torsion sheaves, which clause (a) of the unit §R02.4.10 applies to `𝔾_m/n` on both terms of a
fibre, is stated for one scheme in the section of GaloisActionOnEtaleCohomology named above; that section
is not on main, so the unit, which goes into a roadmap on main, cannot cite it and derives the clause
from SchemeAndStackFoundations §2.15 instead (C01).

## Verified sound

- Declarations read: 3 of 3. Targets read: 14 sections of the README (1.1–1.5, 1.13, 2.6–2.8, 2.14,
  3.9–3.12) with every clause, and the 4 units.
- Checks tested: 55 in the README and 14 in the units, each recomputed; none false, none vacuous.
- Locators verified: 19. MilneADT II §2 (pp. 165–166), Proposition 2.3 (d) (p. 166), Lemma 2.4 (p. 167),
  Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177), Theorem 5.2 (p. 199), III Lemma 8.1
  (p. 289), Propositions B.4 (p. 314) and Corollary B.5 (p. 315) (MilneADT lines 6152–6213, 6257, 6539,
  6564, 7295, 10367, 11279, 11317; pages from the running heads); Stacks Section 59.75 (0GJ2), Remark
  59.75.3 (0GJ5), Lemmas 59.75.5 (0GJ7), 59.75.6 (0GKC) and 59.57.6 (0DV3) (Stacks lines 6128, 6195, 6219,
  6249, 4191); OAI26TCD §13.2.1 (p. 64; lines 3170–3195, with its citations of Suzuki and of Milne III,
  Lemma 8.1 and B.4–5); Suz20 Theorem 3.1.3 and Proposition 3.2.1 (lines 1856, 1903);
  OAI26lib CompactSupportDuality/Spec.lean (lines 42–64).
- Pinned declarations opened: 12 of Mathlib and 16 of Tau Ceti, all under the names given, among them
  `TauCeti.zHat.h1AddEquivCoinvariants` (for torsion modules, as the units use it),
  `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` (every discrete torsion module,
  which covers `n` divisible by `p` in the unit §R02.4.10),
  `CategoryTheory.Sheaf.IsFiniteLisse` (finitely generated values, as 1.2 (a) says),
  `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel` (noetherian `Λ`, finite modules) and Mathlib's Pic
  instance for domains with normalizable gcd.
- Sibling citations checked: 48 rows above and 9 named in prose.
- The units: no id of theirs is mentioned in the supplier's README on main; each has the form of the
  last unit of its layer (a `###` heading, a bold statement, a sketch, a needs line, Checks), cites
  sources only by locators the README gives, and carries no record line and no gap.
- The filed text (board issue 45408) compared section by section, with its preamble, its paragraph on
  the manuscript and its end goal. Its four additions are the four units, under the ids their layers
  take. Its citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§2, 8 and 9 follow that text to
  its §1.2, to the section it writes into SchemeAndStackFoundations and to
  GaloisActionOnEtaleCohomology §2.7 (a). §6 (b) is carried as corrected by F02 of the first design
  review. 1.3 (e), 1.13, 2.14, 3.11 (e) and 3.12 (d) stand beside the filed statements, which stay with
  their statuses; the citations of Milne, Suzuki and the Stacks project are beyond the filed text, each
  opened.

Filed text: 12 sections compared; departures: none

Source independence: 16 passages compared with 4 sources (MilneADT, Stacks, OAI26TCD, OAI26lib; Suz20 is cited by number only), none shared beyond what the mathematics forces (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186; the hypothesis of the unit §F.0.A3 against Stacks line 6219, four words); largest share OAI26lib, 74 of 88 locators; it is a library of files with no table of contents, Layers 2 and 3 both draw on one of its folders and Layer 1 on three: independent.

Research link: The duality class is the form on the torus of the duality for abelian schemes over an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which OpenAI (2026), §13.2.1, takes toward its Theorem 1.2 on abelian varieties over global function fields; rests on the README's Provenance and on those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (Spec.lean read) and its unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Standard duality: Milne, BookSurge 2006; Suzuki, Nagoya Math. J. 240 (2020), per the manifest.

## Not verifiable

- CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows and AbelianDualityAndLifting are neither
  on main nor open pull requests; their cited sections were read in the accepted designs on the board,
  whose ids may still move.
- OAI26lib beyond CompactSupportDuality/Spec.lean: the other files and the line locators of the
  Provenance (among them the closing terms and "fourteen class arguments") were not available; the
  statuses stand as filed.
- The published Nagoya version of Suzuki's paper: only the arXiv version was read, as the manifest says.
- Elaboration: I ran no Lean; the signatures compared are the elaborated types printed for the file.
  That the five and four lemmas carry the `AddMonoidHom` names the README gives was read from the
  additive attribute in Mathlib's Algebra/FiveLemma.lean, not elaborated.
- Whether F.9 is the id the layer EC.5 of EtaleCohomologyFoundations takes after its last unit F.3a is
  the placement check's to decide.
- FunctionFieldLeadingTerms and its three further parts exist on the board as filed targets only; what
  the README says they use or state could not be compared with a text.

## Source issues

- none

## For the human reviewers

- **Licence.** `Splits`, `Lock` and `splits_of_forall_prime_lock` in `Suggested.lean` take names and, as
  far as the Provenance shows, statements from github.com/openai/math,
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD/CompactSupportDuality/{Splits, Lock}.lean (Apache-2.0 per
  the manifest); those two files were not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4c34304f09110e3527f1881bbb0e904125d64fcc", "job": "RT-AbelianDualityOnTori~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
