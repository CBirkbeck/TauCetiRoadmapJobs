<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8146851779 -->
Red team round 1 pass a (claude) of f50a2cf

Verdict: accepted

**Source independence:** 10 passages compared with 5 sources, none shared beyond phrases the mathematics forces (the route of the unit §F.0.A3 has the steps of the proof of Stacks, Lemma 59.75.5, in its own sentences; longest common run four words); largest share OAI26lib, 74 of 92 locators; contents compared with OAI26lib, which has folders and no table of contents: each layer draws on several of its folders, independent.

**Research link:** the duality class is the formal library's form of the duality for abelian schemes over an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which OpenAI 2026, §13.2.1, takes toward its Theorem 1.2 on abelian varieties over global function fields; rests on the README's provenance section and on those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (Spec.lean read) and unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Standard duality: Milne, BookSurge 2006; Suzuki, Nagoya Math. J. 240 (2020), per the manuscript's bibliography.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and three format notes, none blocking. Every line of
`packages/AbelianDualityOnTori/README.md`, `packages/AbelianDualityOnTori/Suggested.lean` and the four
units under `packages/AbelianDualityOnTori/additions/` was read; the statements, routes and Checks were
recomputed (table below); every supplier citation was opened where a text exists; the filed text was
compared section by section.

## C01 — The id `§2.28` of SchemeAndStackFoundations, cited for (RE), names a different section at another open head and cannot survive the merges

A reader who follows "SchemeAndStackFoundations §2.28" after the suppliers have merged will land on
the wrong section. The README cites that id twice for torsion of cohomology above the non-torsion
locus (Conventions, the bullet on named statements, line 93; Scope and ownership, line 1115). At the
head of the open pull request that adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII the section
is indeed `### 2.28 Torsion of cohomology above the non-torsion locus`, and it states what (RE) needs
(noetherian underlying space, `Hⁱ` torsion for `i > d` when no point has a closure of dimension above
`d`). But that head numbers its three new sections 2.26–2.28 while SchemeAndStackFoundations on main
already has `### 2.26 The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer
group`, and at the head of the open pull request that adds RankGapsOnThickCrosses (earlier in the merge
order) `### 2.28` is *Godement cochains on the small étale site*, the very section this README cites
by title in 1.13, 2.8 and 3.11. So the number will change, and may come to mean the Godement section.
The smallest repair: cite the section as the README already cites the Godement section, by layer and
title ("SchemeAndStackFoundations Layer 2, its section on torsion of cohomology above the non-torsion
locus"), in both places.

## C02 — The third Check of the unit §R02.4.10 does not test the statement, and its sign count leaves out one connecting map

The Check says that the fibre convention fixes the sign of the calibration formula: with connecting
maps `y ↦ (0, y)`, `∂` changes sign while `cup_n` and the construction of `tr` do not, so the formula
would read with a minus sign. Recomputing the sketch of (b) in the other convention: `a` is then
chosen with `H³(h/n)(a) = [(0, z)]`, one finds `(0, z) + n·(a₁, u₁) = d(a₂, −u₂)`, so again
`δ_h(z) = −n·t`, and `tr(cup_n(x)) = deg(z)/n` with `z` the image of `x_k̄` under the connecting map
of `1 − φ`; since `deg` is induced from `deg̅` through that same connecting map, in both conventions
`tr(cup_n(x)) = deg̅(x_k̄)/n`. The sign of the formula for `x = ∂u` therefore depends only on whether
`deg̅(∂̄u)` is `+Σ deg(x_i)·ord_i(u_i)`, and the sketch defines `deg̅` on `H¹(C̄)` through its
identification with the cokernel of the global units, which is `∂̄` and changes sign with the
convention too: read that way the formula is the same in both conventions. The Check's conclusion
holds only if `deg̅` is kept fixed as a map on the group `H¹(C̄)` while `∂` changes. And whichever
reading is meant, (b) asserts existence, and `−tr` satisfies the formula with the opposite sign (the
second Check of 3.9 in the README says exactly this), so the Check cannot fail for a wrong
construction. A Check that could: "for every `x ∈ H¹_c(U, 𝔾_m)`, `tr(cup_n(x)) = deg̅(x_k̄)/n`, in
either sign convention for connecting maps; the convention enters the formula only through `∂`, and
with `y ↦ (0, −y)` the class `∂u` has `deg̅ = +Σ_i deg(x_i)·ord_i(u_i)`".

## N01 — The id F.9 is added to EtaleCohomologyFoundations by another open pull request for a different section

At the head of the open pull request that adds TwistedBundlesAndHermitianPencilsPartIV,
EtaleCohomologyFoundations has `### F.9 Gerbes neutralised along a closed subscheme`; this package's
unit is `### F.9 Compact support on a curve as a fibre over the henselian local fields`. The second to
merge renumbers its addition and its citations.

## N02 — Four suppliers are named on the lines of needs with no section id

The lines of needs name CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows,
NeronModelsAndHeights and AbelianDualityAndLifting without a section, and the two added sections of
each supplier by layer and title; the ids stand only in the Dependencies paragraphs (the Conventions
say so). A reader of one section must look in two places. Once those roadmaps can be resolved, the
lines of needs would carry the ids the Dependencies give.

## N03 — The second Check of 1.5 points to a Check that is not there in that form

"`φ(βT³) = (β² + β)T³` in the Check of the Conventions" (line 433): the Conventions Check computes
`φ(βT)`, not `φ(βT³)`. Say "with `β` as in the Check of the Conventions".

## Verified sound

Counts: 3 declarations of `Suggested.lean` read (2 definitions, 1 theorem); 14 README sections with
their clauses read (1.1–1.5, 1.13, 2.6–2.8, 2.14, 3.9–3.12) and 4 added units; 18 locators verified
against the texts; 68 Checks recomputed (55 in the README, 13 in the units); 45 supplier citations
checked (table below); 26 pinned declarations opened.

**The adversarial pass** (statement; instances; values on each side; result; change).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `ι_∞`, `φ`, `frac`, fibre sign | `T + T⁻²`; `𝔽_8`, `β³ = β + 1`; `f = 0 : ℤ → ℤ`; `m = 3, n = 2, z = 1` | `ι_∞ = T⁻¹ + T²`; `β⁴ = β·(β + 1) = β² + β`, square gives `β²`; `δ(1) = [(0, −1)]`; `frac_6(3) = 3/6 = 1/2 = frac_2(1)` | agree | none |
| 1.1 Checks, `endPair` | `(T, T⁻¹)`, `(T, T)` | units of `G_p` are `cT^i`, `ι_∞(cT^i) = cT^(−i)`; `(T, T)` needs `i = 1` and `i = −1` | agree | none |
| 1.2 (b) extension and kernel clauses | squares of specialization maps | five lemma on `A, B, C`; for the kernel: `a_y ↦ b_x`, image in `C_x` maps to `0` in `C_y`, so is `0` | true | none |
| 1.2 (c) | `S = T = Spec k`, `X = S ⊔ S`; `X = Spec Frac(R) → Spec R` | 2 lifts, 1 through `v`; no lift without properness | true; properness needed | none |
| 1.2 (d), 1.3 (d), (e) | `𝔾_m`, `n = p`, `n = 0`, `n = 1`; abelian scheme of dimension `0` | `(x^p)′ = 0`; `T` not a `p`-th power in `𝔽_p(T)^sep`; `0` not onto; rank `n^0 = 1 > 0` | agree | none |
| 1.4 Top, (iv), (v) against 2.14 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, constant and `μ_ℓ` | coinvariants of `ℤ/ℓ(−1)`: `ℤ/2`, `0`, `ℤ/3`; `#μ_ℓ(𝔽_p)` = `2, 1, 3`; `μ_ℓ`: `ℓ` | both sides equal | none |
| 1.5 (a)–(c) | `y = T + T²`; `ℤ[√−5]`; `R = K = ℤ` | orders `1` and `−2`, sum `−1`, not a unit; class group of order `2`; `Pic ℤ = 0` | agree | none |
| 1.13 | `F_U = ℤ/ℓ`, degree `0`; `𝔾_m`; `K^h_0` against `𝔽_p((T))` | kernel of the diagonal `ℤ/ℓ → (ℤ/ℓ)²` is `0 = H⁰_c`; lower shriek needs torsion; countable against uncountable | agree | none |
| 2.6 (b) torsion and cokernel clauses | `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; non-additive `f`, `g` | `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `q(0)(1)` would be `1/3 ≠ 0`; exponent `2` against `4` | true; additivity needed | none |
| 2.6 (c), (d) and the Lean theorem | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3, ℓ = 2`; `ℤ → ℤ/2`; `ℚ → ℚ/ℤ` | `ℓ`-divisibility of `X`; all locks hold, `Hom(ℚ, ℚ/ℤ) ≠ 0`; lock at `2` holds, `d` not onto; kernels `2ℤ`, `ℤ` not divisible in themselves | (d) true with `Y` finitely generated, false without | none |
| 2.7, 2.8 | `μ_p` on `U_p`; `0 → ℤ → ℤ → ℤ/2 → 0`, `n = 2`; `ℚ` | `μ_p = 0`; `0 → 0 → 0 → ℤ/2` not exact; no prime torsion and nonzero | hypotheses needed | none |
| 3.9, calibration | `u = (cT^i, cT^(−i))`; `ord_0 − ord_∞`, `i = 1`, `n = 4`; `−tr` | sum `0`; `2/4 ≠ 0`; `Splits(−d) ⇔ Splits(d)` | agree | none |
| 3.10 (d) | `ℤ/4`, `ℤ/2 × ℤ/2` | `e = id`; no value `1/4` | true | none |
| 3.11 (a) cocycle computation | fibre convention of the Conventions | `d(u₁, u₂) = (du₁, n·u₁ − du₂)`; `(0, −z) + n·(a₁, u₁) = d(a₂, −u₂)`; `n·w(t) = deg(z)` | `tr(cup_n x) = deg(z)/n` | none |
| 3.11 Checks | `(T, 1)`, `(T, T)`, `n = 6`; `H²(U_p, 𝔾_m)` | `1/6`, `2/6`; `H²(Ẑ, k^×) = 0`, `H²(Ẑ, ℤ) = ℚ/ℤ` | agree | none |
| 3.12 (c) steps (2)–(6) | chase of the two ladders; `i = 3` and `i > 3` | `inv` injective on `H³(C(M))` of order `ℓ`; `w∘δ = 0` gives `y = 0`, `c = 0`, `w = 0`; field (ii) for `i > 3` | true | none |
| unit §F.0.A3 | `j_!ℤ/2` on `𝔸¹`; `Spec k`; an infinite constant sheaf | `0 → ℤ/2`; all maps bijective; infinite stalks | agree | none |
| unit §F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹`, degrees `0` and `2` | forget-supports; `H⁰_c = 0`; `H²_c ≅ H¹(K^h_∞, ℤ/ℓ) ≅ ℤ/ℓ` | agree | none |
| unit §R02.4.9 | `ℓ = 4`, `F = ℤ/4` and `ℤ/2` on `𝔾_m` over `𝔽_5`; trivial `Ẑ`-module `ℤ/2` | both sides `ℤ/4`, resp. `ℤ/2`; `H⁰, H¹, H² = ℤ/2, ℤ/2, 0` | true | none |
| unit §R02.4.10 | points of degrees `2`, `3`; the other sign convention | `−2 + 3 = 1`; `δ_h(z) = −n·t` in both conventions | (a)–(c) true; third Check: C02 | C02 |

**`Suggested.lean`.** `splits_of_forall_prime_lock` is true as typed: composing locks gives the lock
at every `n ≥ 1`; a character of a finitely generated group has finite image of order `n`, and the
lock at `x′ = 0` gives a preimage; the lock at `x′ = x ∈ ker d`, `χ = 0` gives divisibility. Its
binders and the bodies of `Splits` and `Lock` are those of README 2.6 (b)–(d). The file has no
`set_option`, no sorry'd data and no `lemma`; the four headline groups the module docstring names as
not statable need carriers the pins lack (no compact complex of a pocket, no sheaf of points of a
group scheme, no étale `RΓ_c`: searched in the pinned Tau Ceti). It is not padding by the one-tactic
probe.

**Sources.** Verified at their locators: Milne II §2 (p. 166), Proposition 2.3 (d) and Lemma 2.4
(pp. 166–167), Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177), Theorem 5.2 (p. 199),
III Lemma 8.1 (p. 289) (MilneADT lines 6153–6213, 6257, 6539–6570, 7295, 10367, printed pages from
the running heads); Stacks Section 59.75, Remark 59.75.3, Lemmas 59.75.5, 59.75.6 and 59.57.6 with
their tags (Stacks lines 6127, 6195, 6219, 6249, 4191); OAI26TCD Theorem 1.2 (p. 2) and §13.2.1 (p. 64)
(lines 78, 3170); Suzuki Theorem 3.1.3 and Proposition 3.2.1 (Suz20 lines 1856, 1903); OAI26lib,
CompactSupportDuality/Spec.lean, whose five declarations are 3.9 (b)–(e) as the README states them.

**Pinned declarations.** All 26 named in the README and the units exist under the names given
(Mathlib: the small étale topology, `Sheaf.H`, the conservativity of stalks, the four character-module
lemmas, the count of characters, the five and four lemmas, the Pic instance for GCD domains, finite =
proper + locally quasi-finite; Tau Ceti: `GmEtale`, `muEtale`, `IsLocallyConstantIn` and its kernel
theorem, `IsFiniteLisse` (finitely generated values, as 1.2 (a) says), the strictly henselian class,
local quasi-finiteness of unramified morphisms, the Laurent principal ideal instance, the two
line-bundle declarations, `AbelianScheme`, the neighbourhood limit cone, and the four `Ẑ` declarations
of the units).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: fibre sign, (a)–(c), (e), (f), (i) | id in Dependencies; design only |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | board design | yes: (a) `k`, `G_k`, the returning series, `φ = a⁻¹` | design only |
| 1.1 | NeronModelsAndHeights §1.1 | open head | yes: (a) `ι_e`, signs; (b) the torus in `ℙ¹` | |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes: `A_s`, (a) stalks, (c) pull-back | |
| 1.2 | EtaleCohomologyFoundations §F.0.1 | main | yes: stalks, locally constant, finite lisse | |
| 1.2 | EtaleCohomologyFoundations §F.0.2 | main | yes: finite étale covers | |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (§F.0.A3) | unit of this package | yes | last unit of the layer on main is F.0.A2 |
| 1.2 | AbelianDualityAndLifting §1.1 | board design | yes: commutative groups, separated of finite type | design only |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes: (a) | |
| 1.3 | AbelianDualityAndLifting §1.1 | board design | yes: (a3) | design only |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes: rank `\|n\|^(2g)`, étale where `n` is invertible | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: pockets and `C` | design only |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | board design | yes: (a) | design only |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: (g) conditions | design only |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | board design | yes: (b) | design only |
| 1.5 | NeronModelsAndHeights §1.1 | open head | yes | |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` for every scheme | |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: (e) Godement complexes | design only |
| 1.13 | NeronModelsAndHeights §1.1 | open head | yes: (b) | |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | main | yes: `RΓc` on the torsion domain | |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | unit of this package | yes | N01 |
| 1.13 | DefectOfValuedFields §4.1 | main | yes: bullets 4 and 5 | |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | C01 on the neighbouring id |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: (e) | design only |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes: pull-back and direct images | heading and opening read |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: (e), (i) | design only |
| 2.8 | AbelianDualityAndLifting §1.1 | board design | yes | design only |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes: (a) | |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes: `affineArtinVanishing`, any torsion sheaf | |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.9) | unit of this package | yes | last unit on main is R02.4.8 |
| 3.9 | AbelianDualityAndLifting §§1.1, 3.6 | board design | yes: (b) dual pairs; 3.6 (a), (d) | design only |
| 3.10 | AbelianDualityAndLifting §3.6 | board design | yes: (b) bends, (d) maps along bends, Baer sum | design only |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes: (a), (b), (i) | design only |
| 3.11 | NeronModelsAndHeights §1.1 | open head | yes: (b), ends of degree one | |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes: `curve_Gm_cohomology` | |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | open head | yes | |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.10) | unit of this package | yes | |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3, 3.6 | board design | yes: (étale multiplication); 3.6 (e) over every scheme | design only |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | |
| F.9 | SchemeAndStackFoundations §§2.11, 2.15 | main | yes: 2.11 `finite_pushforward_exact` (`f_*` exact and `R^q f_* = 0` for finite `f`); 2.15 `gabber_affine_proper_base_change` (henselian pairs, torsion sheaves) and `etale_cohomology_limits` | unit of this package; the sketch applies Gabber to each torsion cohomology sheaf of `Rj_*F` |
| R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3, F.3.0 | main | yes: 0.11 curve duality for `Λ = ℤ/n`, `n` invertible, finite Tor amplitude, over a qcqs base; F.0.1 finite locally constant sheaves; F.2.5 `RΓc` and field-extension exchange; F.3 finiteness and `affineArtinVanishing`; F.3.0 vanishing above `2 dim` | unit of this package; EtaleCohomologyFoundations is earlier in the merge order |
| R02.4.9 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` (sheaves on `Spec K` as discrete `G_K`-modules, with cohomology) | unit of this package |
| R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes: 2.11 `hilbert90` for every scheme; 2.15 `etale_cohomology_limits` and the profinite case of `hochschildSerre_galois_covering`; 2.16 `curve_Gm_cohomology` (`H^q(X_k̄, 𝔾_m) = 0` for `q ≥ 2`) | unit of this package |

The needs of the four units were checked the same way: EtaleCohomologyFoundations §§0.7, 0.11, F.0.1,
F.2.5, F.3, F.3.0 and SchemeAndStackFoundations §§2.11, 2.15, 2.16 are on main and state what the
sketches use (the two localization triangles; curve duality for `Λ = ℤ/n` with `n` invertible and
finite Tor amplitude; Gabber's theorem for henselian pairs; limits; the profinite Hochschild–Serre
sequence; `H^q(X, 𝔾_m) = 0` for `q ≥ 2`). EtaleCohomologyFoundations is earlier than
ArithmeticGaloisDuality in the merge order and does not consume it.

**Ownership.** The four added statements were searched by object in the roadmaps on main and at the
open heads: none states the specialization criterion, compact support as a fibre over the henselian
local fields, top-degree duality on an open curve in étale-sheaf form, or a trace on `H³_c(U, 𝔾_m)`;
EtaleHomotopyTypes on main asks EtaleCohomologyFoundations for the first for constructible sheaves,
as the Status of 1.2 says.

**Dependency check.** `depcheck: 149 roadmaps, 982 edges, 0 problem(s)`.

**Sections check.** `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with
the citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII read at the head of the open pull
request that adds it.

**Policy.** The pull request changes only the package folder (README, Lean file, manifest, metadata,
`additions.json`, four units, two reports); no pull-request number, process word, gap or machine path
in the README, the Lean file or the units; the units add no record line and cite only locators the
README gives.

Filed text: 12 sections and the preamble compared (board issue 45408); departures: none. The four
filed additions are the four units, under the ids their layers take; the filed citations of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§2, 8, 9 follow that text to its §1.2,
SchemeAndStackFoundations (torsion above the non-torsion locus) and GaloisActionOnEtaleCohomology
§2.7 (a); 1.3 (e), 1.13, 2.14, 3.11 (e) and 3.12 (d) are additions beside the filed statements, which
stay.

Source independence: 10 passages compared with 5 sources, none shared beyond phrases the mathematics
forces (the route of the unit §F.0.A3 has the steps of the proof of Stacks, Lemma 59.75.5, in its own
sentences; longest common run four words); largest share OAI26lib, 74 of 92 locators; contents
compared with OAI26lib, which has folders and no table of contents: each layer draws on several of
its folders, independent.

Research link: the duality class is the formal library's form of the duality for abelian schemes over
an open curve over a finite field (Milne 2006, II, Theorem 5.2; Suzuki 2020, Theorem 3.1.3), which
OpenAI 2026, §13.2.1, takes toward its Theorem 1.2 on abelian varieties over global function fields;
rests on the README's provenance section and on those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are carried by the OpenAI collection's Lean library (Spec.lean read) and unrefereed manuscript. Field: arithmetic geometry. No cited author matches the pull request's author. Standard duality: Milne, BookSurge 2006; Suzuki, Nagoya Math. J. 240 (2020), per the manuscript's bibliography.

## Not verifiable

- CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows and AbelianDualityAndLifting are
  neither on main nor open pull requests; the board's list of packages under review names none, so
  their cited sections were read in the accepted designs on the board, not in packages.
- OAI26lib beyond CompactSupportDuality/Spec.lean: the other files and the line locators of the
  provenance section (among them the closing terms in Assembly/BirchSwinnertonDyer.lean and "fourteen
  class arguments") were not available; the statuses stand as filed.
- The published Nagoya version of Suzuki's paper: only arXiv v4 was read, as the manifest says.
- No Lean was run in this pass; the Lean statements were read against the elaborated types recorded
  for the file.
- Whether F.9 is the id the layer EC.5 takes (its last unit on main is F.3a) is the worker's
  placement check.

## Source issues

- none

## For the human reviewers

- **Licence.** `Splits`, `Lock` and `splits_of_forall_prime_lock` in `Suggested.lean` take names, and
  as far as the README's provenance shows statements, from github.com/openai/math,
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD/CompactSupportDuality/{Splits, Lock}.lean (Apache-2.0
  per the manifest); those two files were not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f50a2cf3bfbef61e584e7509f8c0b163fdbac090", "job": "RT-AbelianDualityOnTori~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
