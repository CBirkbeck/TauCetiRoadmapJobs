<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8148695582 -->
Red team round 1 pass b (claude) of 6752b5f

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (Stix 2012 Proposition 48 and its proof; OAI26TCD §1.2, Definition 13.5, (13.2), Lemma 13.12; OAI26lib statements of corank, recovery, frobenius_recovery, criterion, VCondition, CrystalTrace), none shared beyond one clause of 12 words on point counts at good reduction (OAI26TCD line 61); largest share OAI26lib, 40 of 46 locators; contents compared with OAI26lib's folder FrobeniusPolynomials (a file list, not a table of contents): Layer 0 gathers two lemmas the library keeps in separate files, Layers 1 and 2 follow the dependency lines §1.1 → §2.2 (c) → (e), independent.

**Research link:** §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input of its proof of the Birch–Swinnerton-Dyer formula over function fields; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and on OAI26lib and Stix as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §§1.1 (c)–(e) and 2.2, carried by github.com/openai/math (not refereed). Field: arithmetic geometry. Height one: Demazure, Springer LNM 302 (1972), text not opened. No cited author is the pull request's author. Layer 0 is stated at the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The trace headline §2.2 (f) is statable at the pins, and the docstring's reason for leaving it out is not a missing carrier

   An implementer reading `Suggested.lean` is told that the second headline of the Summary cannot be
   written down, and so the acceptance test never tests the one theorem of Layer 2 that is about abelian
   varieties over finite fields alone. The module docstring (its second "Not statable" bullet, lines 48–56)
   says: "neither library has the Frobenius polynomial `P_G` of a commutative group over a finite field, nor
   therefore the Frobenius-polynomial hypothesis". But `P_G` is not a construction: by
   NeronModelsAndHeightsPartII §1.1 (a), which this roadmap cites for it, it is *the polynomial fitted to the
   point counts*, a predicate on `ℚ[X]`. That roadmap's own `Suggested.lean` (the package at its board head)
   writes the predicate with a real body on native carriers, in eight lines: `IsFittedToCounts k G d P`, on
   Mathlib's `Polynomial.aroots`, `Nat.card` and the morphisms `pointOver i ⟶ G` in `Over (Spec k)`, and next
   to it the transport `σ_*` of points along a ring endomorphism (`transportHom`), also with a body. The
   other carriers of §2.2 (f) I opened at the pinned Tau Ceti:

   - the endomorphism ring: `TauCeti.AlgebraicGeometry.AbelianVariety.End` with its `Ring` instance
     (`AlgebraicGeometry/AbelianVariety/End/Basic.lean`, `End`, `instRing`), so `ρ : End G →+* Matrix I I R`
     is a term;
   - isogenies and degrees: `AbelianVariety.IsIsogeny` and Mathlib's `Scheme.Hom.finrank` at `G.zeroPoint`,
     already used by the third declaration of this file;
   - the points `G(Ω)` with their group law: `GrpObj G.toOver` is a field of `AbelianVariety`
     (`AbelianVariety/Basic.lean`), and Mathlib gives the group on `pointOver i ⟶ G.toOver`, so
     "`v(x) = q · τ_*(x)`" is `a ≫ Hom.toOverHom v = (τ_* a) ^ q`;
   - `q^(2g) P(X/q)` for monic `P` of degree `2g` is Mathlib's `Polynomial.scaleRoots P q`
     (`RingTheory/Polynomial/ScaleRoots.lean`); the conclusion `χ(ρ(v)) = ι(b_G)` has the shape of the
     conclusion of `eq_map_of_resultant_tests_of_fixed`, already in the file.

   So the statement "for an abelian variety `G` of dimension `g` over a finite field `k` with `q` elements,
   `P` fitted to the counts of `G`, `R`, `ι`, `s`, `I`, `ρ`, `v` as in §2.2 (f): some `Q₀ ∈ ℤ_p[X]` maps to
   `scaleRoots P q` in `ℚ_p[X]` and to `χ(ρ(v))` under `ι`" needs one definition with a body (the fitted
   predicate; a roadmap file cannot import another, so it is restated here under this roadmap's namespace, as
   NeronModelsAndHeightsPartII restates a predicate of another roadmap) and the transport of points. I did
   not elaborate it (this pass runs no Lean); each carrier above was read at the pin. The instance of the
   README's Check gives the expected values: for `E : y² = x³ + x + 1` over `𝔽_5`, `P = X² + (3/5)X + 1/5` is
   fitted (`#E(𝔽_5) = 9 = 5·P(1)`, roots of square norm `1/5`), `scaleRoots P 5 = X² + 3X + 5`, and
   `v = −3 − π_E`.

   The smallest repair: state §2.2 (f) in `Suggested.lean` in that form and replace the second "Not
   statable" bullet by its description. The three inputs (FP), (Det), (Isog) are theorems of the finished
   library (NeronModelsAndHeightsPartII §1.6, AbelianSchemesAndArithmeticModuli §§A6.1, A6.10, A6.11 and
   AbelianDualityAndLifting §2.3, as the README's Conventions say), so the acceptance statement carries none
   of them; the README keeps its statement and status as they are. If the author prefers to keep (Det)
   visible, it is a `Prop` with a real body on the same carriers (the rational Tate module of the points is
   `ℚ_ℓ ⊗ TauCeti.TateModule ℓ (G(Ω))`, as in the sibling's `charpoly_rationalTateModule`). The first and third
   headlines (models, packages, comparisons) remain not statable: those are structures of the family, not
   simple definitions, and CrystalsAndSyntomicWindowsPartIV states none of them either.

**Summary.** One finding (P2): the second headline of the Summary, the recovery of the characteristic
polynomial from a matrix realisation (§2.2 (f)), is statable at the pins and is absent from
`Suggested.lean`, whose docstring gives as the reason a carrier that a sibling's file defines at the same
pins in a few lines. Three small corrections, none blocking. No statement of the README, of the two
supplier additions or of the three Lean declarations was found false; every instance computed is in the
tables under `## Verified sound`.

## C01 — Scope and ownership points to a comparison with AbelianSchemesAndArithmeticModuliPartII §F2.3 that the text does not contain

The last paragraph of Scope and ownership (line 775) lists "§§F1.1, F1.3 and F2.3" among "the sections
compared at the end of §2.2". The paragraph at the end of §2.2 compares with §§F1.1 and F1.3 only, and
§F2.3 appears nowhere else in the README or in the two additions. A reader who follows the pointer finds
nothing. The filed text (§1, addition (1), board issue 45405) had the sentence: the integer-test form for
monic polynomials over `ℤ_p` with monic integer tests is §F2.3, which is Tau Ceti's
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq`. I opened both: §F2.3 ("Integer tests for a p-adic
polynomial") and the declaration (`NumberTheory/Padics/ResultantRecognition.lean`) are the two-sided form.
Add that sentence to §0.4 (where the one-sided form is used; the addition §A6.44 itself cannot cite the
later roadmap), or drop "F2.3" from the list.

## C02 — §0.3 is used by no section, and the README does not say so where it is stated

§0.3 is one of three declarations of the acceptance test, but §1.1 (a) uses only the local case, Tau
Ceti's `Matrix.pow_finrank_residueKer_dvd_det`, and no `*Needs:*` line or Dependencies paragraph cites
§0.3. The Summary and Scope say it "generalises" the library's lemma; an implementer still cannot tell
from §0.3 what the roadmap needs it for, and a reader of `Suggested.lean` meets a lemma on arbitrary
matrices over an arbitrary ring among the headlines (the family's Part IV keeps such lemmas as README
targets and says so in its docstring). The statement is true and not a one-line consequence of the
library (the non-local case needs the passage to `R/𝔪^(N−r)`), so this is not padding. It would help to
say in §0.3 that no later section depends on it, and the author may prefer to keep it as a README target
only.

## C03 — The second Example of Layer 1 attributes to §1.1 (e) a divisibility that (e) does not state

The Example (lines 450–452) says the degree `p^(dim A)` of the Verschiebung of fibres divides the
determinant of its matrix `P · E` "as the divisibility of (e) has it for homomorphisms between points of
models". §1.1 (e) is stated for the identity points of models over one reduction `π`; the matrix of (C4)
is `c(y, x)(Ver)` for two points `x`, `y` of one model at a reduction `ρ`, with `y.r = Frob ∘ x.r`, which
is not an instance of (e) or of its general form. The divisibility itself is immediate
(`det(P · E) = det P · p^(dim A)`, `P` invertible), so nothing false is asserted; say "in agreement with
(e)" or give the one-line computation instead of the attribution.

## Verified sound

**Declarations (3 read, each with its elaborated signature; no `variable` block, every hypothesis a
binder of its own declaration).**

| declaration | section | context | compared with README | result |
|---|---|---|---|---|
| `det_mem_maximalIdeal_pow_of_rank` | Layer 0, §0.3 | `{R} [CommRing R] {n} [Fintype n] [DecidableEq n] (𝔪) [𝔪.IsMaximal] (M)` | exponent `Fintype.card n − rank(M mod 𝔪)`; rank over `R ⧸ 𝔪`; natural subtraction is harmless (`rank ≤ card`) | agrees |
| `eq_map_of_resultant_tests_of_fixed` | Layer 0, §0.4 | `{p} [Fact p.Prime] {R} [CommRing R] [Nontrivial R]`, `hR`, `ι`, `s`, `hs`, `hP`, `hsP`, `hQ`, `hdeg`, `htest` | resultants at natural degrees of the images of `F` (equal for `ℚ` and `R`, `ℤ → R` being injective); conclusion `∃ Q₀` and the `j`-form for every `ℚ`-algebra | agrees |
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel` | Layer 1, §1.1 (b), abelian varieties | `{K : Type u} [Field K] (p) [Fact p.Prime] [CharP K p] {A B : AbelianVariety K}`, `hf`, `hker` over `T : Scheme.{u}` | degree = `finrank` at `B.zeroPoint`; `tangentSpaceMap f : A.TangentSpace →ₗ[K] B.TangentSpace` (covariant, opened at the pin); hypothesis at `T = ker f` is `a^p = ι(a)^p` | agrees |

**Adversarial pass (values computed).**

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §0.3 | `N = 0`; `M = [1]`, `𝔪 = 2ℤ`; `diag(1,…,1,p)`, `diag(p,p)` over `ℤ_p`; `[[2,1],[2,3]]` over `ℤ` | `1 ∈ 𝔪⁰`; `1 ∈ 𝔪⁰`; `p ∈ 𝔪¹∖𝔪²`, `p² ∈ 𝔪²`; rank mod 2 is `1`, `det = 4 ∈ 2ℤ` | true; route: `det M·det Z ∈ 𝔪^(N−r)` and `det Z` a unit of the local ring `R/𝔪^(N−r)` | none |
| §0.4 | degree `0`; `R = ℤ_p`, `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `P = X − a`, `Q = X − b`, `F = X − b + p^N`; `R = ℚ_p`, `s = id` | `Res(1, 0) = 1` at degrees `(0, 0)`; `p ∤ 1 + p`; `1/p ∉ ℤ`; `p^N ∣ a − b + p^N` for all `N` forces `a = b`; excluded (`1/p` fixed, not in `ι(ℤ_p)`) | true; `ι` injective since `p^n ≠ 0` in `R`; `j∘ι` on `ℤ_(p)` is forced | none |
| §A6.44 (addition) | `P = X + p`, `Q = X`, `F = T + p²`; `P = X`, `Q = X − 1`, `F = T − 1 + p` (also `p = 2`); degree `0` | `p⁻¹ > p⁻²`; `1 > p⁻¹`; empty products | true; the cancellation gives the hypothesis only where `Res(Q, F) ≠ 0`, and the extension step restores all `F` before the induction | none |
| §R07.1.45 (addition) | `α_p`, `μ_p`, trivial group, unitriangular Frobenius kernel, `𝔾_a[F²]` | `r = 1`, order `p`; `r = 0`, order `1`; `r = 3`, order `p³`, `Δ(z)` not symmetric; `dim Lie = 1`, order `p²`, `X^p ≠ 0` | true; `D_i = (id ⊗ d_i)∘Δ` is a derivation because `(id ⊗ ι)∘Δ = id`; no perfectness used | none |
| §1.1 (a) | `ℤ_(2)`: `n = 3`, `d = 2`; `ℤ`; `n = 8`, `d = 2` | `3 ∣ 4` (unit); `3 ∤ 4`; `8 ∤ 4` | true with locality; library lemma opened (`maximalIdeal R = span {ϖ}`) | none |
| §1.1 (b) | `id`; `Fr` on `E`; `[p]` on `E` ordinary and supersingular; characteristic `0`; zero ring `T` | `1 = p⁰`; `p = p¹`; `p² ≠ p¹` and the hypothesis fails (`e^p = e ≠ 0`; `u^p ≠ 0` in `k[u]/(u^(p²))`); vacuous hypothesis, `deg [2] = 4`; one point | true | none |
| §1.1 (c) | `[p]`, `[p²]` on ordinary `E` over `𝔽̄_p` | `#ker = p ≤ p¹`; `p² > p¹` with the hypothesis failing | true; steps (2)–(5) recomputed | none |
| §1.1 (d) | `[p]` and `Ver` on ordinary `E/𝔽_p` | `q = Fr`, `r = Ver`, `deg q = p ≤ p¹`; `q = Ver`, `p` points killed by `p`, `r` an isomorphism | true; `q`, `r` are isogenies by (surjectivity criterion) and (dim) alone | none |
| §1.1 (e) | `[n]`; `dim A = 0` | `det(n·1) = n^(2g) = deg [n]`; empty determinant `1` | true; kernel comparison recomputed (`dim ker = dim coker` on both rows) | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X − 1`; `Res(X + p, X + p²)` | `1 = i·(−i)`; `2 = (i−1)(−i−1)`; `p² − p` | no sign, `χ` first | none |
| §2.2 (b), (f), Conventions | `E : y² = x³ + x + 1` over `𝔽_5` and `𝔽_25` | `#E(𝔽_5) = 9` (counted), `a = −3`, `P_E = X² + (3/5)X + 1/5`, `b_E = X² + 3X + 5`, `P_E(0) = 1/5`, `b_E(0) = 5`; `#E(𝔽_25) = 27`, trace `−1/25` | consistent; `π̂ = −3 − π`, `π² = −3π − 5` | none |
| §2.2 (c) | sizes in `charpoly_mul_comm'` | `B : J × I`, `D : I × J`, `X^(#I)χ(BD) = X^(#J)χ(DB)` | matches Mathlib's statement | none |
| §2.2 (d) | `Ψ²`; `V = [[1,T],[T²,0]]` at `(0,1,2)`; twisted conjugation | `e_a(V)e_(a^p)(V)σ²`; `tr(xyz) − tr(zyx) = 2 = (1)(2)(1)`; telescopes to `e_a(U)·O·e_(a^(p^d))(U)⁻¹` | true | none |
| §2.2 (e), (g) | constant family `E × 𝔾`, `d = 1, 2` | `5·4·(−3/5) = −12 = 4·(−3)`; `25·24·(−1/25) = −24`; `det O = p^(dg)·∏ e(det P)` | true; order and factor `p^d` match the formal library's `orbitProd` and `CrystalTrace` | none |

Counts: 3 declarations read; 4 README sections (17 lettered targets) and 2 addition units read in full;
46 locators verified (40 names in 18 files of OAI26lib, 5 of OAI26TCD, Stix Proposition 48 at printed
p. 43); 29 Checks and Examples recomputed, none false or vacuous; 31 library names grepped at the pins,
all present with the stated hypotheses; 33 sibling citations checked (table below) and 12 comparison
citations opened on main (AbelianSchemesAndArithmeticModuli §§A6.1, A6.10, A6.11,
AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3, AbelianVarietiesOverFiniteFields §§1.2, 6.2,
PadicDifferentialEquationsAndRigidCohomology §§RD.6.23, RD.7.7, KloostermanSheavesAndBesselIsocrystals
§4.4 with its Check on `d` factors, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19).

**Headline theorems.** Degree against determinant (§1.1 (e), (f)): not statable, named in the docstring.
Traces from matrix realisations (§2.2 (f), (b)): statable, absent (R01). The crystalline trace identity
(§2.2 (e), (g)): not statable, named. Height one (§1.1 (b)): stated for abelian varieties, its general
form named. Padding: none of the three declarations follows by one tactic or one library lemma (the
nearest library statements, `Matrix.pow_finrank_residueKer_dvd_det` and
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq`, are the local and the two-sided special cases).

**Supplier additions.** `additions.json` has one record for each of the two planned statements. On the
content main the last units are A6.43 and R07.1.44, both `###` headings, and neither README mentions
A6.44 or R07.1.45; no open pull request or other board package adds either id. Neither supplier's
`Suggested.lean` carries signatures section by section, so no declaration is owed. §A6.44 is not stated by
A6.9 (equality for every test, over `ℚ_ℓ`), by §F2.3 of the second part or by Tau Ceti (two-sided, monic
tests). §R07.1.45 is not stated in FiniteFlatGroupsAndIntegralPadicHodgeTheory, which only cites Stix,
Proposition 48 inside the sketches of §§R07.1.13 and R07.1.14; its sources are the two the consumer's
References give, and its route (derivations `D_i`) is not the source's (differentials).

**Supplier citations.** The six family roadmaps are packages on the board (two accepted, four under
review), read at those heads; the others on the content main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli §A6.44 | addition of this package | yes | id free on main; unit read |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (b) | yes | yes | `V ∘ Fr = p`, written `V` there |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (e) | yes | yes | lift `f̃`, `L_f` commutes with ring maps |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (f) | yes | yes | dimensions `n` and `2n` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (g) | yes | yes | tangent sequence, base change of tangent modules |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (h) | yes | yes | `pc(i v) = v^(p) − Mv` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (i) | yes | yes | `ṽ(A(Frob)(q x)) = p·x` |
| 1.1 | CrystalsAndSyntomicWindows §3.4 | yes | yes | headline (1), injectivity of `ṽ` |
| 1.1 | CrystalsAndSyntomicWindows §3.4 (a) | yes | yes | fibrewise criterion |
| 1.1 | CrystalsAndSyntomicWindows §3.4 (b) | yes | yes | coordinate ring of the kernel, for groups over a field |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes | yes | both tangent facts |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes | yes | (C1)–(C3) |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes | yes | `V = P·E`, used in an Example |
| 1.1 | AbelianDualityAndLifting §1.1 (g) | yes | yes | tangent modules through dual numbers |
| 1.1 | AbelianDualityAndLifting §2.3 | yes | yes | the six clauses used exist under those names |
| 1.1 | AbelianDualityAndLifting §3.5 (c) | yes | yes | degree of Verschiebung, Example only |
| 1.1 | AbelianDualityAndLiftingPartII §1.1 (b) | yes | yes | `ker π = pR` |
| 1.1 | AbelianDualityAndLiftingPartII §1.2 (c) | yes | yes | universal vector extension, `q` onto on points by its (b) |
| 1.1 | AbelianDualityAndLiftingPartII §3.5 (e) | yes | yes | models |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | kernel finite locally free of rank the degree; torsor |
| 1.1 | SchemeAndStackFoundations §3.8 | yes | yes | `Ω¹_(G/S) ≅ f^*e^*Ω¹` |
| 1.1 | SchemeAndStackFoundations §4.1 | yes | yes | étale iff formally étale, locally of finite presentation |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | addition of this package | yes | id free on main; unit read |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.45 | SchemeAndStackFoundations §0.29 | yes | yes | on main: the relative Frobenius `Hom.relativeFrobenius` into the Frobenius twist, with no group, field or finiteness assumption, which covers `F_N : N → N^{(p)}` for a finite group scheme over a field of characteristic `p` |
| 2.2 | CrystalsAndSyntomicWindows §1.1 (c) | yes | yes | `GW`, reduction, Frobenius lift |
| 2.2 | CrystalsAndSyntomicWindows §1.1 (e) | yes | yes | for a perfect ring and a unit; written `ev_u` |
| 2.2 | CrystalsAndSyntomicWindows §1.1 (f) | yes | yes | `π_W` a reduction, fixed Witt vectors |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes | yes | naturality of `P` between good test rings |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes | yes | (C1), (C2), (C4), crystal theories |
| 2.2 | AbelianDualityAndLiftingPartII §1.1 (a) | yes | yes | clause (iv): dagger-finite over a finite residue ring |
| 2.2 | AbelianDualityAndLiftingPartII §§1.2 (e), 3.5 (e) | yes | yes | (UV) over a principal ideal domain; (Mod), field case |
| 2.2 | NeronModelsAndHeightsPartII §1.1 (a), (b), (c) | yes | yes | trace, clauses (iv)–(vi), the hypothesis |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes | yes | second lemma |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes | yes | for a field of characteristic `p` |

**Ownership.** Searched by object on the content main and in the family's packages: the height-one
structure, the one-sided resultant recognition, the determinant bound over a maximal ideal and the ordered
products at Teichmüller lifts have no other owner (the last is compared, not restated, with
KloostermanSheavesAndBesselIsocrystals §4.4). No declaration of `Suggested.lean` has the qualified name of
a declaration of another roadmap. The search across all open pull requests by free text was not completed
(it returns more than nine hundred lines for these terms); the overlap listing reports no shared id.

**Dependency check.** `depcheck: 160 roadmaps, 1041 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

**Section check.** `sections: 0 finding(s) against a8baa2996bb7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, `additions.json`,
two units, `metadata.toml`, `sources.toml`, two reports). No `set_option`, no `lemma`, no sorry'd data, no
pull-request number or process narrative in the README, the units or the docstrings; every target has a
locator or is marked as this roadmap's own in Provenance.

**Beyond the filed text** (reviewed like the rest, all true): §0.3; §1.1 (f); §2.2 (f), (g); the twisted
conjugation of §2.2 (d); the comparisons with PadicDifferentialEquationsAndRigidCohomology; Stix 2012 and
Demazure 1972.

Filed text: 17 sections compared (Scope and statuses, Owned elsewhere, Notation and the crystal, §1 (a)–(e), additions (1) and (2), §2 (a)–(e), the recovery lemma, the class arguments, the comparison); departures: none. The citation of TransferToTheTorus §1(c) (board issue 45405, "Owned elsewhere" and the Needs of §2) is not a supplier citation in the package, as the earlier reports record: that roadmap has a filed target and no design and is not in the merge order, and §2.2 (e) writes the finite sum out.

## Not verifiable

- Demazure 1972, Chapter II, §5: paywalled, recorded as uncertified; cited only beside Stix, Proposition
  48, which was read.
- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated types of the three
  declarations were compared with the README instead. The statement proposed in R01 was not elaborated.
- "Proved in the collection's Lean development" for §2.2 (e): the closed term
  `CrystalTrace.functionBSD` and its six arguments were read as text (OAI26lib, Assembly file, lines
  392–400 of the extraction); nothing was built.

## Source issues

- none

Source independence: 9 passages compared with 3 sources (Stix 2012 Proposition 48 and its proof; OAI26TCD §1.2, Definition 13.5, (13.2), Lemma 13.12; OAI26lib statements of corank, recovery, frobenius_recovery, criterion, VCondition, CrystalTrace), none shared beyond one clause of 12 words on point counts at good reduction (OAI26TCD line 61); largest share OAI26lib, 40 of 46 locators; contents compared with OAI26lib's folder FrobeniusPolynomials (a file list, not a table of contents): Layer 0 gathers two lemmas the library keeps in separate files, Layers 1 and 2 follow the dependency lines §1.1 → §2.2 (c) → (e), independent.

Research link: §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input of its proof of the Birch–Swinnerton-Dyer formula over function fields; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and on OAI26lib and Stix as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §§1.1 (c)–(e) and 2.2, carried by github.com/openai/math (not refereed). Field: arithmetic geometry. Height one: Demazure, Springer LNM 302 (1972), text not opened. No cited author is the pull request's author. Layer 0 is stated at the pins.

## For the human reviewers

- Licence: `eq_map_of_resultant_tests_of_fixed` generalises `frobenius_recovery` of github.com/openai/math
  (lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusPolynomials/Recover.lean, Apache-2.0); hypotheses,
  binder names and conclusion differ.
- Not tested: Demazure 1972 (LNM 302), cited for §R07.1.45 and §1.1 (b), is paywalled and was not read;
  the statement was checked against Stix 2012, Proposition 48 (author's page, course notes) and by the
  addition's own proof.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6752b5f0f80613325dd98708a4d170e8ad32152f", "job": "RT-CrystalsAndSyntomicWindowsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
