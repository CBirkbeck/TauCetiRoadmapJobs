<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48332#issuecomment-8146886649 -->
Red team round 1 pass b (claude) of f50a2cf

Verdict: needs_changes

**Source independence:** 14 passages compared with 5 sources, none shared beyond short technical phrases (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186); the sketch of unit §F.0.A3 has the steps of the proof of Stacks Lemma 59.75.5 (Stacks lines 6226–6247) in the same order, in other words, longest run four words; largest share OAI26lib, 12 of 27 locator groups of the README; it is a library of files with no table of contents, and no layer follows one of its folders: independent.

**Research link:** The duality class is the input on the torus of the formal route to the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026) (OAI26lib Spec.lean; OAI26TCD §13.2.1, Theorem 1.2). Its classical forms are Milne (2006), II Theorems 3.1 and 5.2, and Suzuki (2020), Theorem 3.1.3; rests on the README's Provenance and the texts read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The sketch of §R02.4.9 takes `Hom(F_k̄, μ_ℓ)^φ = Hom(F, μ_ℓ)` from the column `a = 0` of the compact-support spectral sequence, whose `(0, 0)` term is `H⁰_c`, not `H⁰`

   An implementer who follows the sketch of the unit *Top-degree duality on an open curve over a finite
   field* is sent to a spectral sequence that gives `0 = 0` at this step, so the duality clause (and with
   it field (v) of Top(p, ℓ) in 2.14) is left without its last identification. The sentence is in
   `additions/open-curve-top-duality.md`, in the proof sketch, line 43: "`Hom(F_k̄, μ_ℓ)^φ = Hom(F, μ_ℓ)`
   (the column `a = 0` of the same spectral sequence for the sheaf `Hom(F, μ_ℓ)`)". The only spectral
   sequence the sketch has introduced is `E₂^(a,b) = H^a(Gal(k̄/𝔽_q), H^b_c(U_k̄, −)) ⇒ H^(a+b)_c(U, −)`.
   For `G = Hom(F, μ_ℓ)` its term `E₂^(0,0)` is `H⁰_c(U_k̄, G)^φ`, and `H⁰_c` of a nonzero locally constant
   sheaf on the affine curve `U_k̄` is `0`. Instance: `U = 𝔾_m` over `𝔽_q`, `F = μ_ℓ`, `G = ℤ/ℓ`. The
   sequence gives `H⁰_c(𝔾_m, ℤ/ℓ) = H⁰_c(𝔾_(m,k̄), ℤ/ℓ)^φ = 0`, while `Hom(F_k̄, μ_ℓ)^φ = (ℤ/ℓ)^φ = ℤ/ℓ` and
   `Hom(F, μ_ℓ) = ℤ/ℓ`. The equality asserted is true; the reason given for it is not. The filed text
   (§4, Needs, board issue 45408) had the right reason. Smallest repair: replace the parenthesis by the
   descent of sections without supports, for example "(sections over `U` are the `φ`-invariant sections
   over `U_k̄`: SchemeAndStackFoundations §2.15, `etale_galois_comparison`, applied to the direct image of
   `Hom(F, μ_ℓ)` on `Spec 𝔽_q`, whose Galois module is `H⁰(U_k̄, Hom(F, μ_ℓ))`)". On the instance this
   reads `H⁰(𝔾_(m,k̄), ℤ/ℓ)^φ = ℤ/ℓ = H⁰(𝔾_m, ℤ/ℓ)`. §2.15 is already on the unit's needs line.

**Summary.** One finding (P2), in the proof sketch of the unit the package adds to
ArithmeticGaloisDuality as §R02.4.9; two small corrections and four format notes, none blocking. The
statements of the README, the Lean file and the four units were recomputed and hold; every supplier
section and every pinned declaration cited was opened and found.

## C01 — The Godement section of SchemeAndStackFoundations is cited without saying which roadmap adds it

The needs lines of 1.13, 2.8 and 3.11, the Dependencies of the three layers and the contract (README
lines 476, 509, 679, 736, 887, 1002, 1224) cite "SchemeAndStackFoundations Layer 2 (its section on
Godement cochains on the small étale site)". SchemeAndStackFoundations on main has no such section: its
Layer 2 ends at §2.26. The section is *Godement cochains on the small étale site*, which
RankGapsOnThickCrosses adds to that roadmap (§2.28 at the head of roadmap pull request 7685, with
`etaleGodement_cohomology`, the statement 1.13 uses). A reader who opens the supplier finds nothing and
cannot tell where to look. The README does this correctly for (RE) ("the section
DivisorClassesOnSurfacesOverFiniteFieldsPartIII writes into SchemeAndStackFoundations"). Add the same
clause once, in the contract with SchemeAndStackFoundations: "the section RankGapsOnThickCrosses writes
into its Layer 2".

## C02 — The one theorem of `Suggested.lean` is a statement about two arbitrary abelian groups

`splits_of_forall_prime_lock` (README 2.6 (d)) is true as typed (table below) and is not a one-line
consequence of the library, so it is not padding. But its statement mentions none of the torus, the
compact complex, the trace or the pairing, and its conclusion is algebra on its hypotheses; the
Summary names it inside the third headline, not as a headline. As the file's only declaration it
tests nothing of what the roadmap builds. The module docstring would be more exact if it said that
none of the four headlines is statable at the pins and that the assembly lemma is kept as the one
algebraic step of the third; or the lemma would leave the file, the README keeping it as 2.6 (d).
Either is a matter for the author.

## N01 — Needs lines cite the added sections and four suppliers without their ids

The needs lines of 1.2, 1.13, 2.14 and 3.11 cite the four added sections by layer and description
("EtaleCohomologyFoundations Layer EC.2 (its section on …)") and name
CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows, NeronModelsAndHeights and
AbelianDualityAndLifting with no section, sending the reader to the Dependencies paragraph, which has
the ids (§§F.0.A3, F.9, R02.4.9, R02.4.10; §1.1, §§1.1, 2.3, 3.6). NeronModelsAndHeights is now an open
roadmap pull request with its §1.1 (a), (b) as cited, so its needs entries can carry `§1.1` at the port.

## N02 — Three adders of EtaleCohomologyFoundations §F.9

Roadmap pull request 8224 (its §F.9 is *Gerbes neutralised along a closed subscheme*, another
statement), this package and the board package TwistedBundlesAndHermitianPencilsPartIV each add a
section with the id F.9 to EtaleCohomologyFoundations: the second to merge renumbers its addition and
its citations.

## N03 — Two ids that only open pull requests define, with a clash of numbers

SchemeAndStackFoundations §2.28 (README lines 93, 1115) is *Torsion of cohomology above the non-torsion
locus* at the head of roadmap pull request 8864, while pull request 7685 gives §2.28 to the Godement
section and main already uses §2.26, so both will be renumbered. GaloisActionOnEtaleCohomology §2.7 (a)
is defined at pull request 8864 only. The README names both sections by title and by the roadmap that
writes them, which survives the renumbering; the description of the pull request should name those two
pull requests.

## N04 — "Appendix B" for the filed "B.4–5"

The Provenance paragraph on the manuscript (line 1073) cites Milne, III, "Lemma 8.1 (p. 289) and
Appendix B"; the filed text (*The manuscript*, board issue 45408) and OAI26TCD §13.2.1 give III,
B.4–5.

## Questions for the author

- Is the second field of the tame class (1.3 (c): `𝔾_m` over `U_p` is tame for every `n` prime to `p`)
  statable at the pins? Its sheaf is Tau Ceti's `AlgebraicGeometry.Scheme.GmEtale`, lisse is
  `CategoryTheory.Sheaf.IsLocallyConstantIn`, and Mathlib has the points of the small étale site
  (`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`). I could not check whether the pull-back
  map of stalks along `f : Y → X` exists at the pin, since I ran no Lean; if it does, the module
  docstring's sentence on the tame class should say that only the abelian-scheme field lacks a carrier.

## Declarations of `Suggested.lean`

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `Splits` (def) | `X Y` types, `AddCommGroup` each, `d : X →+ Y`; no section variables | 2.6 (b) | `ℤ → ℤ/2`: onto, `2 ∈ ker`, `2 = 2·1`, `1 ∉ ker`: false. `ℚ/ℤ ⊕ ℚ → ℚ/ℤ`: onto, kernel `ℚ` divisible: true. `n = 0` excluded by `0 < n` | agrees with README |
| `Lock` (def) | four types, `d`, `d'` into `AddCircle (1 : ℚ)`, `f : X →+ X'`, `g : Y' →+ Y` | 2.6 (c) | `Y = 0`, `f = g = ℓ`: reads "`X` is `ℓ`-divisible". `X = 0`, `Y = ℤ/3`, `ℓ = 2`: `χ ∘ 2 = 0` forces `χ = 0`, holds | agrees with README |
| `splits_of_forall_prime_lock` (theorem) | `[AddGroup.FG Y]` in its own signature | 2.6 (d) | Proved by hand: locks compose (`Lock(d,d,n,n)`, `Lock(d,d,m,m)` give `Lock(d,d,mn,mn)`); a character of a finitely generated `Y` has finite cyclic image of order `n`, lock at `x' = 0` gives `d x = χ`; lock at `x' = x ∈ ker d`, `χ = 0` gives `z`. Without FG: `X = 0`, `Y = ℚ`, all locks hold, `Hom(ℚ, ℚ/ℤ) ≠ 0`, `d` not onto | true as typed; hypothesis needed |

The elaborated types the worker printed for the three declarations agree with these readings; no
binder is lost. I ran no Lean.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, end maps | `T + T⁻²` at `∞`; unit `T` | `T⁻¹ + T²`; `1 + (−1) = 0`, with `ι_∞ = ι_0` it is `2` | true | none |
| Conventions, `φ` | `𝔽_8`, `β³ = β + 1` | `β⁴ = β·(β + 1) = β² + β` | true | none |
| Conventions, fibre sign | `0 : ℤ → ℤ` | `H⁰ = H¹ = ℤ`, connecting map `1 ↦ [(0, −1)]` | true | none |
| (RE) | field, `d = 0`, `ℚ`; `ℤ` on `Spec 𝔽_q`; node of a cubic, `d = 1`, `i = 1` | `H^i = 0`, `i > 0`; `H² = ℚ/ℤ` torsion; `H¹(local ring of the node, ℤ) = ℤ`, not torsion, at `i = d` only | true for `i > d`; it is the case of SchemeAndStackFoundations §2.28 with empty hypothesis | none |
| 1.2 (b) extension and kernel clauses | `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0`; `j_!ℤ/2` | five lemma on specialization squares; `0 → ℤ/2` not bijective | true | none |
| 1.2 (c) | `S ⊔ S → S`; `Spec Frac R → Spec R`; `u` the geometric generic point, not local | two lifts, one through `v`; no lift; finite étale over strictly local is `⊔ S`, the connected `T` lands in one copy | true, also for non-local `u` | none |
| 1.2 (d), 1.3 (b)–(e) | `n = 1`; `n = 0`; `𝔾_m`, `n = p`; `g = 0` | all three fields trivial; `0` not prime to `p`; `T` not a `p`-th power in `𝔽_p(T)^sep`; `[n]` of rank `1` | true; `p`-case excluded as it must be | none |
| 1.4 Top (iv), (v) | `F = ℤ/ℓ`: `(p, ℓ) = (3, 2), (5, 3), (7, 3)`; `F = μ_ℓ`; `F = 0`; `F = μ_ℓ^(⊗2)` | `#H³ = gcd(ℓ, p − 1) = 2, 1, 3`, and `#μ_ℓ(𝔽_p) = 2, 1, 3`; `ℓ` and `#End = ℓ`; `0, 0`; both nonzero exactly when `p ≡ 1 (mod ℓ)` | true | none |
| 1.5 (c) | `ℤ[√−5]`; `R = K = ℤ`; a field | class number `2`; `Pic ℤ = 0`; `0` | true | none |
| 1.13 | `F_U = ℤ/ℓ`, degree `0`; `𝔾_m` | kernel of the diagonal `ℤ/ℓ → (ℤ/ℓ)²` is `0 = H⁰_c`; outside the domain of the lower shriek (EtaleCohomologyFoundations §0.8: torsion cohomology) | true | none |
| 2.6 (a)–(c) | `frac_6(3)`; `ℤ/2 × ℤ/2`, `ℤ/6`; non-additive `f`, `g` on `ℤ/3`, `ℤ/4` | `1/2 = frac_2(1)`; `4`, `6` characters; `frac_3(q(0)(1)) = 1/3 ≠ 0`; `ℤ/2 × ℤ/2 ≇ ℤ/4` | true; additivity needed | none |
| 2.6 (b) cokernel clause | `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2` | `X/2X = ℤ/2 = Hom(2ℤ/4ℤ, ℚ/ℤ)`; `d(x)` vanishes on `Y[n]` iff `d(x) ∈ n·Hom` iff `x ∈ nX + ker d = nX` | true | none |
| 2.8 (d) | `0 → ℤ → ℤ → ℤ/2 → 0`, `n = 2` | `0 → 0 → 0 → ℤ/2`, not exact | true; hypothesis needed | none |
| 2.8 (e), 3.11 Check | `U_p`, `𝔾_m` | `H²(U_p, 𝔾_m) = H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ` | torsion, not zero | none |
| 3.9 (b) calibration | restricted unit `cT^i`; `ord_0 − ord_∞`, `i = 1`, `n = 4`; `n` against `mn` | `i − i = 0 = tr(0)`; `2/4 ≠ 0`; fibre of `hs` uniquely divisible, so `cup_n = m·cup_(mn)` and `deg/n = m·deg/(mn)` | well defined | none |
| 3.10 (d) | `ℤ/4`, `f(1) = 1/4`; `ℤ/2 × ℤ/2` | `e = id`; every value killed by `2` | true | none |
| 3.11 (a) | cocycles `a = (a₁, a₂)`, `(u₁, u₂)` | `d(a₁, u₁) = (0, hs a₁ − du₁) = 0`; `(0, −z) + n(a₁, u₁) = (na₁, nu₁ − z) = d(a₂, −u₂)`; so `δ_hs(z) = −n·t`, `w(t) = deg(z)/n` | true, sign as stated | none |
| 3.11 (d), (e) | `u = (T, 1)`, `n = 6`; `u = (T, T)` | `1/6` on a class killed by `6`; `2/6 = 1/3` | true | none |
| 3.12 (c) steps (2)–(6) | `A = D = 0`; chase of `r ∘ f = id`; criterion (1)–(3) of 2.6 (c) | lock and vanishing trivial; `inv ∘ H³(C(r ∘ f)) = inv` and the bijection of (2) for `M`; `cap(ℓx)(y) = cap(x)(ℓy)`, `δ(x) = 0 ⇒ x ∈ ℓ·HC²`, detection with step (3) | true | none |
| §F.0.A3 (unit) | `Spec k`; `j_!ℤ/2`; constant sheaf on an infinite set | every sheaf with finite stalks is locally constant; `0 → ℤ/2`; bijective maps, infinite stalks | true; agrees with Stacks 59.75.5, 59.75.6 | none |
| §F.9 (unit) | `r = 0`; `𝔸¹ ⊂ ℙ¹`, `ℤ/ℓ`, `k` separably closed | forget-supports; `H⁰_c = 0`, `H¹_c = 0`, `H²_c ≅ H¹(K^h_∞, ℤ/ℓ) = ℤ/ℓ` | true | none |
| §R02.4.9 (unit), statement | as for Top above; `ℤ/2` trivial module of `Ẑ` | `H⁰, H¹, H² = ℤ/2, ℤ/2, 0` | statement true | none |
| §R02.4.9 (unit), sketch | `U = 𝔾_m`, `F = μ_ℓ` | `E₂^(0,0)` of the compact-support sequence is `H⁰_c(𝔾_(m,k̄), ℤ/ℓ)^φ = 0`; `Hom(F, μ_ℓ) = ℤ/ℓ` | sentence false as written | R01 |
| §R02.4.10 (unit) | `U = 𝔾_m`: `(T, T⁻¹)`, `(T, 1)`; degrees `2`, `3` with orders `−1`, `1` | `0`; `1`; `−2 + 3 = 1` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes | opening (fibre, sign), (a)–(c), (e), (f), (i) |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | board design | yes | (a) `k`, `G_k`, the returning series, `φ = a⁻¹` |
| 1.1 | NeronModelsAndHeights §1.1 | open pull request 9780 | yes | (a) `ι_v`; (b) the torus, ends of degree one |
| 1.1, 1.2, 1.3, 1.5, 2.7, 2.8, 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open pull request 8864 | yes | `A_s`, stalks (a), functoriality (b), pull-back (c) |
| 1.2 | EtaleCohomologyFoundations §§F.0.1 and F.0.2 | main | yes | locally constant, "finite lisse … finite values"; finite étale covers |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 (§F.0.A3) | unit of this package | yes | next free id after F.0.A2 |
| 1.2, 1.3, 2.8 | AbelianDualityAndLifting §1.1 | board design | yes | groups over a base; (a3); (b) dual pairs |
| 1.3, 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | `[n]` finite locally free of rank `n^(2g)`, étale where `n` is invertible |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindows §1.1 | board designs | yes | pockets, `C`; `G_k` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes | (g) conditions |
| 1.5 | CrystalsAndSyntomicWindows §1.1; NeronModelsAndHeights §1.1 | board design; pull request 9780 | yes | (b) principal ideal domain; ends |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes | `hilbert90` |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1; NeronModelsAndHeights §1.1 | as above | yes | (e); (b) |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | main | yes | `RΓc` on the torsion domain of §0.8, any coefficient ring |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | unit of this package | yes | N02 |
| 1.13 | DefectOfValuedFields §4.1 | main | yes | bullets 4 and 5 |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes | `etale_galois_comparison` |
| 1.13, 2.8, 3.11 | SchemeAndStackFoundations Layer 2 (Godement cochains) | not on main; §2.28 at pull request 7685 | yes (`etaleGodement_cohomology`) | C01 |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes | (e) maps of pockets |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes | `Scheme.etaleAdjunction` |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | board design | yes | (e), (i) |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes | `affineArtinVanishing`, no condition on torsion orders |
| 2.14 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.9) | unit of this package | yes | next free id after R02.4.8; R01 on its sketch |
| 3.9, 3.10, 3.12 | AbelianDualityAndLifting §§1.1, 2.3, 3.6 | board design | yes | (b) bends, direction checked; (d) row extensions and maps along bends; (e) over every scheme, T1 there |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1; NeronModelsAndHeights §1.1 | as above | yes | cup of (b) is the composite 3.11 (a) computes |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes | `curve_Gm_cohomology` |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 (§R02.4.10) | unit of this package | yes | — |
| §F.9 | SchemeAndStackFoundations §§2.11 and 2.15 | main | yes | `finite_pushforward_exact`, Gabber, limits |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3, F.3.0; SchemeAndStackFoundations §2.15 | main | yes | curve duality over a base; F.3.0 needs orders invertible, satisfied |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes | profinite Hochschild–Serre is in §2.15 |

Named in prose, also opened: GaloisActionOnEtaleCohomology §2.5 (main) and §2.7 (a) (pull request
8864); SchemeAndStackFoundations §2.28 (pull request 8864); ArithmeticGaloisDuality §§R02.2.1, R02.4.5,
D7.5; EtaleHomotopyTypes §3.8a; TwistedBundlesAndHermitianPencils §2.1 (a). All exist and say what the
README says of them.

## Mechanical checks

Dependency check: `depcheck: 161 roadmaps, 1044 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 8b6c7b6a2367 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The pull request changes the package folder only (README, Suggested.lean, the four units with
`additions.json`, metadata, manifest, two reports).

## Headline theorems

From the Summary: the duality class (3.9 (e), a statement); the calibrated trace (3.11 (d), (e)); the
step at `ℓ ≠ p` (3.12 (d)), with the tame class (1.3 (d), (e)) and the assembly lemma (2.6 (d)); compact
supports (1.13, 2.14). The module docstring names each one that is not stated and the carrier it lacks
(the compact complex, `cup_n` and `endPair`, biextensions, the sheaf of points, `RΓ_c`); none of these is
in the pinned libraries. Only 2.6 (d) is stated (C02). No padding: one theorem, two definitions with real
bodies, no `example`, no `set_option`, no sorry'd data.

## Ownership

Searched by object on main, at the open heads and in the board's packages: the specialization
criterion (Stacks tags 0GJ7, 0GKC), compact support as a fibre over henselian fields, Artin–Verdier or
top-degree duality on an open curve, a trace on `H³_c(U, 𝔾_m)`, and the Lean names `Splits`, `Lock`,
`splits_of_forall_prime_lock`. No other owner found; no other `Suggested.lean` declares these names.

## Verified sound

- Declarations read: 3 of 3. Targets read: 14 sections (1.1–1.5, 1.13, 2.6–2.8, 2.14, 3.9–3.12) with
  all clauses, and the 4 units.
- Checks tested: 55 in the README and 13 in the units, each recomputed; none false, none vacuous.
- Pinned declarations opened: 11 of Mathlib, 16 of Tau Ceti (those of the README and of the units); all
  exist under the names given. `CategoryTheory.Sheaf.IsFiniteLisse` is locally constant with finitely
  generated values, as 1.2 (a) says.
- Locators verified: 17. Stacks 59.75 (0GJ2), Remark 59.75.3, Lemmas 59.75.5, 59.75.6, 59.57.6;
  MilneADT II Proposition 2.3 (p. 166), Lemma 2.4 (p. 167), Proposition 2.6 (p. 169), Theorem 3.1 and
  Corollary 3.3 (p. 177), Theorem 5.2 (p. 199), III Lemma 8.1 (p. 289); OAI26TCD §13.2.1 (p. 64),
  Theorem 1.2 (p. 2); Suz20 Theorem 3.1.3, Proposition 3.2.1; OAI26lib CompactSupportDuality/Spec.lean
  40–64 (trace, calibration, pairing, compatibility, duality, the class: the README's 3.9 (b)–(e) say
  what the file says).
- Sibling citations checked: 30 rows above and 9 named in prose.
- The units: ids F.0.A3, F.9, R02.4.9, R02.4.10 are the next free ones and no old text of the suppliers
  mentions them; each unit is in its supplier's form (bold label, sketch, needs, Checks), cites sources
  only by locators the README gives, and carries no record line and no gap.
- The filed text (board issue 45408) was compared section by section, with its preamble, its paragraph on
  the manuscript and its end goal. §6 (b) is carried as corrected by F02 of the first design review;
  §§1.13 and 2.14 and the clauses 1.3 (e), 3.11 (e), 3.12 (d) stand beside the filed statements.

Filed text: 12 sections compared; departures: none

Source independence: 14 passages compared with 5 sources, none shared beyond short technical phrases (longest: seven words on the degree modulo `m`, Provenance against OAI26TCD line 3186); the sketch of unit §F.0.A3 has the steps of the proof of Stacks Lemma 59.75.5 (Stacks lines 6226–6247) in the same order, in other words, longest run four words; largest share OAI26lib, 12 of 27 locator groups of the README; it is a library of files with no table of contents, and no layer follows one of its folders: independent.

Research link: The duality class is the input on the torus of the formal route to the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026) (OAI26lib Spec.lean; OAI26TCD §13.2.1, Theorem 1.2). Its classical forms are Milne (2006), II Theorems 3.1 and 5.2, and Suzuki (2020), Theorem 3.1.3; rests on the README's Provenance and the texts read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

## Not verifiable

- The Provenance line numbers into OAI26lib other than Spec.lean: only that file is among the texts I
  could read.
- AbelianDualityAndLifting, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartVI were read as
  the designs on the board; they have no package or pull request yet, so their section ids may still
  move.
- Elaboration: I ran no Lean; the signatures compared are the elaborated types the worker printed.
- Suzuki's numbering in the published Nagoya version (the manifest says the arXiv v4 numbers are cited).

## Source issues

- none

## For the human reviewers

- **Licence.** `Splits`, `Lock` and the assembly statement of `Suggested.lean` carry the names and the
  statements of OAI26lib, CompactSupportDuality/Splits.lean and Lock.lean (github.com/openai/math, Apache
  2.0); binder names not compared, those files were not readable here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f50a2cf3bfbef61e584e7509f8c0b163fdbac090", "job": "RT-AbelianDualityOnTori~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
