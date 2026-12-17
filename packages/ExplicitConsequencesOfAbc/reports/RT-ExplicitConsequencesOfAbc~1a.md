<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37605#issuecomment-7821956083 -->
Red team round 1 pass a (claude) of 5fcb0dc

Verdict: needs_changes

**Source independence:** 13 passages compared with 1 source (11 of its files), none shared (the source is Lean code with no prose beyond one docstring); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (P5: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; P10: six folders): independent, the layer order 1→2→3, 4→5→6→7, 8→9→10 being forced by the *Needs:* lines.

**Research link:** The headlines are explicit forms of "abc implies modified Szpiro" (EllipticCurves Layer 8) and the conductor-exponent bounds at 2 and 3 (Serre 1987; Brumer–Kramer 1994, as NeronModelsAndSemistableAbelianVarieties §5.3g cites them); Layer 3 is Langevin's theorem with constants (Langevin 1999, as TruncatedCountingAndTheAbcConjecture §2.3 cites it). Rests on the README and those roadmaps.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, the unrefereed Alpöge–Anonymous–Claude Lean repository, carries every headline, so the tests of published mathematics, personal mathematics and importance are met by it. Field: number theory. No cited author is the pull request's author. Tau Ceti has every carrier but the Faltings height.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The one-field statement of 3.3 is stated with no proof route, and the layer's only dependency for it is "the source's proof"

   A reader who wants to implement Layer 3 is stuck at its main theorem. Section 3.3 says of the
   one-field statement that its proof "is an induction on the number of complex roots of f that are not
   rational … and it is not outlined here" (line 275), and the layer's Dependencies give "the source's
   proof of the one-field statement" (line 293). That is a citation, not a supplier: no section of this
   roadmap, no named roadmap and no pinned declaration is given for any step. The fifteen functions
   q₁ … q₁₅ and the recursions Φ, Ψ of 3.2 are then constants whose role nobody can check: nothing in the
   README says which quantity each bounds, so a slip in any of them could not be detected from the text.
   I compared all of them with the source file (AAC26, FS/BuchiProblem.lean, the definitions between
   the tower and the Büchi bound) and they agree, and I read the source's statement (AAC26,
   P5/PVR/Corollaries6.lean, the theorem that instantiates the two constant functions); the statement
   agrees with 3.3. So the defect is not a wrong formula; it is that the README's only support for the
   theorem is a machine-written, unrefereed proof it does not describe.

   The mathematics has a known shape, and inputs for it exist. Over ℚ and without constants the
   statement is the forward half of Langevin's theorem, which the open roadmap
   TruncatedCountingAndTheAbcConjecture states in §2.3 and proves from its §1.2 (the Belyi triple of a
   separable form), and the Belyi step is in the pinned Tau Ceti:
   `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset` in
   `TauCeti/Algebra/Polynomial/Belyi.lean`. With f = X(X − 1) (deg 2) the statement is checked by hand:
   the hypothesis gives h/(1 + δ) ≤ rad_F + B with δ = 1/(D_pol + 1), and 1/(1 + δ) = 1 − 1/(D_pol + 2)
   ≥ 1 − 1/(n + 1) because D_pol ≥ Φ₀ ≥ n + 1.

   The smallest repair is an outline in the roadmap's own words, enough that each constant has a
   meaning: the induction hypothesis (the statement for every separable g with the parameters s⁺ and
   fewer non-rational roots); what Φ₀ and Ψ₀ (built from q₆ and q₈) bound; what one descent step does
   to degree, coefficient bound and index (the three coordinates of s⁺), and what the additive term
   q₁₀ + q₉ of Ψ accounts for; with *Needs:* naming the pinned Belyi
   declaration, and, where they are used, the height comparison under a polynomial map and its owner.
   If the outline cannot be written from the source, the alternative that keeps the text honest is to
   say in 3.3 exactly which intermediate statements of the source the induction consists of, each
   restated as a numbered sub-target with its hypotheses.

**Summary.** One finding (P2): the main theorem of Layer 3 has no proof route and no dependency a
reader can resolve. Six small corrections and one format note, none blocking. Every stated
inequality, constant and Check of Layers 1, 2 and 4–10 was recomputed and holds; every cited
library declaration exists at the pins; every cited supplier section exists and states what is used;
the supplier addition is placed and numbered correctly.

## C01 — The scope bullet on binary forms names a planned roadmap, although an open roadmap already states that inequality over ℚ

"The radical inequality for values of binary forms is outside this roadmap; it is planned under the
name EffectiveRothRidoutAndSubspaceTheorems" (line 917). No roadmap of that name is on main, among
the open roadmaps or among the board's packages, while TruncatedCountingAndTheAbcConjecture §§2.1,
2.3 states exactly that inequality for squarefree binary forms over ℚ, qualitatively, as an
equivalent of abc. With F(X, Y) = Y^(deg f + 1)·f(X/Y), of degree r = deg f + 1, its
(r − 2 − ε)·h ≤ N_F + C is the inequality of 3.1 over ℚ, poles counted. A reader of Layer 3 is not
told that its qualitative rational case has an owner. Name that roadmap and section in the bullet
and in "Neighbouring vocabulary", and say what Layer 3 adds: number fields of degree d, the
discriminant term, and the constant C′(d, D_pol) + C_pol.

## C02 — Scope does not say how 8.2–8.3 stand to TameSzpiro §§2.2 and 3.1, which make the same reduction with other weights

The scope section cites TameSzpiro for §1.2 only. Its §2.2 divides the triple (c₆², 1728Δ, c₄³) by the
common factor and bounds the radical prime by prime, and its §3.1 deduces, from the same signed form
of abc with K ≥ 1, a bound for the same height max(abs(c₄)³, c₆², 1728·abs(Δ)): this is the argument
of 8.2(a), 8.2(b) and 8.3(a). The two results differ, so neither replaces the other: at a prime
p ≥ 5 of type I₀*, TameSzpiro's exponent is g + (1 + ε/6)·t = 6, and here p² ∣ T(W) contributes
2·6(1 + ε)/(1 − 5ε) > 12; at a multiplicative prime both give 6(1 + η)/(1 − 5η); here 2 and 3 enter
through the factor 36 of T(c₄, 1728) and there through 6^(27 + ε). One sentence in "Neighbouring
vocabulary", or in the scope list, saying that TameSzpiro §3.1 is the finer bound at p ≥ 5 and that
8.3 is the bound in terms of T(W) alone, at all primes, would keep a reader from taking them for two
plans of one theorem.

## C03 — Layer 9 lists "the source's proof of 9.1 at p = 2 and p = 3" as a dependency, and the route that the suppliers do support is not in the *Needs:* line

The Dependencies of Layer 9 (line 794) and the route of 9.1 rest the upper bound at p = 2, 3 on a
case analysis that is not outlined. Unlike 3.3, the statement is supported: the README itself gives
the route through NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e and 5.3g (Ogg's formula with
the component count, and f ≤ 2 + 6v(2), f ≤ 2 + 3v(3)), and I checked that §5.3g states those bounds
(with Serre 1987 and Brumer–Kramer 1994 as its locators) and that 2 + ord₂ 1728 = 8 and
2 + ord₃ 1728 = 5. But 9.1 then says this "is not the route taken here", and its *Needs:* omits those
sections, so the one route a reader can follow is disowned. Either list those sections in *Needs:*
as the supporting route, or outline the case analysis (which symbols, which coefficient valuations).
In the same section, the conclusion "p ∣ c₄" has no route; it is Tau Ceti
`WeierstrassCurve.IsTateTerminal.dvd_c₄` in `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.lean`.

## C04 — 7.1 uses EllipticCurvePeriodsAndModularParametrizations §1.1 to pass from that roadmap's lattice to Tau Ceti's, and its *Needs:* line does not list it

The identity of §1.7 is about that roadmap's `periodLattice`; `covolume_periodLattice_ge` is about
Tau Ceti's `WeierstrassCurve.periodLattice`, another constant. The step between them (line 612) is
the uniqueness of §1.1 applied to a period pair L with `E.periodLattice = L.lattice`, for which
Tau Ceti `WeierstrassCurve.periodLattice_eq_iff` gives a change of variables with u = 1 from
`L.weierstrassCurve` (a₄ = −g₂/4, a₆ = −g₃/4, so c₄ = 12g₂ and c₆ = 216g₃). The supplier contracts
list §1.1 for this use; the *Needs:* line of 7.1 lists only §1.7. Add §1.1 and the Tau Ceti lemma
there.

## C05 — In the addition §1.7, "takes every value exactly twice" is justified by evenness and surjectivity, which give at least twice

The proof needs ℘(z) = ℘(w) only if w ≡ ±z modulo the lattice; the unit cites
`PeriodPair.weierstrassPoint_surjective` and says "it has degree two", with no declaration for that.
The pinned Tau Ceti has the statement: `PeriodPair.weierstrassP_eq_weierstrassP_iff` in
`TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean`. Cite it in the proof and in the
*Needs:* line of the unit.

## C06 — The non-example of 2.2 claims 2^(n+2) ∣ 3^(2^n) − 1 for every n; it fails at n = 0

At n = 0, b = 2 and 4 ∤ 2. For n ≥ 1 the claim holds (v₂ = n + 2), and the conclusion, that
c/rad(abc) ≥ 2^(n+1)/3 is unbounded, is unaffected. Write "for n ≥ 1" (line 164).

## N01 — The Tau Ceti contracts list declarations no section uses, and omit one that 9.2 cites

`WeierstrassCurve.obstructionExponentAt` ("used in 4.1"), `WeierstrassCurve.reducedMinimalModel` and
`WeierstrassCurve.IsReducedMinimal` ("used in Layer 10") and `WeierstrassCurve.exists_isTateTerminal`
occur in no section; `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff`, cited in 9.2, is
missing from the entry for `Reduction/Conductor.lean`. All exist at the pin.

## The adversarial pass: Suggested.lean (13 declarations)

No section `variable` is in scope; every binder is in the signature. The elaborated types were
compared with the README statements; nothing is lost. No padding: each definition is used by a
stated headline, and no theorem follows from one library lemma.

| declaration | context | instances and values | result |
| --- | --- | --- | --- |
| `archimedeanHeight` | F number field, explicit | x = 1 + i in ℚ(i): (2·log √2)/2 = (log 2)/2; x = 3/2: log(3/2) | is h_∞ of 1.1 |
| `logRadical` | same | x = 1/9: log 6; x = −1 in ℚ(i): (log 2)/2; x = 0, 1: infinite support, value 0 | is rad_F of 1.3; junk value used nowhere |
| `AbcBound` | none | identical to the body of `TauCeti.abcConjecture_iff_nat`; 1 + 1 = 2 gives K ≥ 2^(−ε) | is Q(ε, K) |
| `AbcBoundOfDegree` | universe u | d = 1: ℚ, disc 1, reads h ≤ (1 + ε)·rad + C; d = 0: vacuous | is S(d, ε, C) |
| `tameExponent` | R a DVR, K its fraction field | 11a1 at 11: 1; at 2: 0; y² = x³ − x at 2: 2 | is f of 4.1 |
| `tameConductor` | O Dedekind | 11a1: (11); y² = x³ − x: (4); O a field: empty product ⊤ | is 𝔣(W) |
| `logMinimalDiscriminant` | `[W.IsElliptic]` | 11a1: 5·log 11 | is δ |
| `logTameConductor` | none | 11a1: log 11 | is φ |
| `szpiro_of_abcBoundOfDegree` | d, m, C, F : Type u | 6(1 + ε)/(1 − 5ε) = 6 + 1/(m+1) and 6/(1 − 5ε) = (36m + 41)/(6m + 6) ≤ 41/6 at ε = 1/(36m + 41); 11a1, m = 0: 18.62 ≤ 72.79 + 7C | equals 6.2 |
| `covolume_periodLattice_ge` | W over ℂ elliptic | y² = x³ − x: 0.144 ≤ 6.875; 11a1: 0.0368 ≤ 1.8515; scaling u: both sides × abs(u)² | equals 7.1 |
| `tameDivisor` | x, k : ℤ | T(496, −1728·11⁵) = 132; T(48, 64) = 4; k = 0: 1 | is T(x, k) |
| `tameDivisor_dvd_conductor_and_conductor_dvd_mul` | E, W₀ with base change E | 11a1: 11 ∣ 11 ∣ 19008; y² = x³ − x: 4 ∣ 32 ∣ 6912; y² = x³ − 2x: 4 ∣ 256 ∣ 6912, 256·27 = 6912 | equals 9.2 |
| `modifiedSzpiro_of_abcBound` | ε, K, E | y² = x³ − x: 110592 ≤ 6¹²·(K·1152^(1+ε))^(6/(1−5ε)) | equals 10.1(a) |

## The adversarial pass: README targets (34)

| target | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1 | 3/2; i; 1 + i; sum of two | log 2 + log(3/2) = log 3; 0 + 0; (log 2)/2; max(1, abs(a+b)) ≤ 2·max·max and weights sum to d | holds |
| 1.2 | ℚ(i), m = 2; ℚ(√2), m = 6; y = 1/2 | 2·log 2 = 2·log 2; 2·log 2 + log 9 = 2·log 6 (3 inert); 0 = 0 | holds |
| 1.3 | 1/9; −1; 2 and −1 | log 6; (log 2)/2 and log 2; log 2 both | holds |
| 2.1 | d = 0, 1; T-values | M₂ = M₁² at d = 0, M₂ = M₁ at d = 1, n = 0; T₂(3) = 256, T₃(0) = 4 | holds; constants agree with the source |
| 2.2 | 12 − 3 = 9; 1 + 1 = 2; ε = 0 | 4 ≤ K·6^(1+ε); equality at K = 2^(−ε); v₂(3^(2^n) − 1) = n + 2 for n ≥ 1 | holds; C06 |
| 2.3 | x = −1; d = 1; ε = 4, d = 2 | (1 + ε)/d = 5/2; S(1) at a/c is log c ≤ (1 + ε)·log rad(abc) + C | holds |
| 3.1 | X² + 1 at 2; X(X − 1) at 1/9; X² at 2^k | log 5; log 6; log 2 against k·log 2 | holds |
| 3.2 | q₁, q₂, q₄, q₆ at (1, 1); e = 0 | 3, 108, 4, 4; n + 1 | holds; all 15 formulas and Φ, Ψ agree with the source |
| 3.3 | deg ≤ 1; X(X − 1); reduction with C′ ≥ 0 | left side ≤ 0; 1 − 1/(D+2) ≥ 1 − 1/(n+1); B = d_F + C′ admissible | reduction holds; one-field statement: R01 |
| 4.1 | 11a1 at 2, 3, 11; y² = x³ − x at 2; m = 1 in residue characteristic 2, 3 | (m, α, β) = (0, 4, 3), (0, 0, 0), (5, 0, 0); (6, 4, ∞); v(Δ) ∈ {0} ∪ [2, ∞) resp. 0 or ≥ 4 | holds |
| 4.2 | 11a1 at 2, 3, 11 | (12, 6, 6); (0, 0, 3); (0, 0, 5) | holds |
| 4.3 | y² = x³ − x at 2; x³ + 5⁵ at 5; x³ − 625x at 5 | t = 1 ≤ 1; t = 0; t = 1 > 0, not minimal | holds |
| 4.4 | 11a1 at 2, 3, 11, 31; [1, −1, 1, 0, 0] at 2 (c₄ = −15, c₆ = −297, Δ = −53) | 7 ≤ 11; 1 ≤ 4; 1 ≤ 1; 1 ≤ 1; 1 ≤ 4 | holds; the three cases of the route recomputed |
| 4.5 | 11a1 at 2, 3, 11 | 6 ≤ 6; 12 ≤ 12; 0 ≤ 0; 5 ≤ 5 | holds |
| 4.6 | x³ + 5⁵ at 5; x³ − x at 2; x³ + 1 at 2, 3 | 10 = 10; 6 ≤ 22; 4, 3 ≤ 22 | holds |
| 5.1 | 11a1; x³ − x | 5·log 11, log 11, n = log 122023936; 6·log 2, log 4, conductors 4 ∣ 32 | holds |
| 5.2 | 11a1; x³ − x; x³ + 5⁵ | 19.61 ≤ 25.68; 4.16 ≤ 28.43; 22.16 ≤ 55.51 | holds |
| 5.3 | 11a1; j = 1728 | H = 15.29 + 4.16 = 19.45 ≥ 18.62; 0 ≤ 6·log 2 | holds |
| 6.1 | 11a1, ε = 1/100, B′ = 0; c₄c₆ = 0 | 2.95 ≤ 10.50; 4.826 ≤ 7.307; (log 2)/2 + 4·log 6 = 7.514 < 8 | holds |
| 6.2 | m = 0; general m | slope 7; constants as in the Lean table | holds |
| 6.3 | F = ℚ; Σ = {11} | 56 ≤ 56(1 + D_F); 18.62 ≤ 33.57 + 7A + 56 | holds |
| 6.4 | (1, 40) | T₂(210000); T₂₀₀(41) | holds; agrees with the source's statement files |
| 7.1 | x³ − x; 11a1; disc of radius R | 5R³ ≥ (4 + 1/12 + 1/216)R³; 2π/5 ≥ 1 | holds |
| 7.2 | 11a1; j = 1728 | −3.70 ≤ 26.08; max(abs j, abs(j − 1728)) ≤ 1729·max(1, abs j) | holds, given §5.2 |
| 7.3 | m = 0, 1 | (1 + ε)/(2(1 − 5ε)) = 3/2, 1; 12 + (log 1729)/12 = 12.62 < 13; (3m + 8)/(6m + 6) ≤ 4/3 | holds |
| 8.1 | as in the Lean table; (c), (d) prime by prime | T(x, 1728) ∈ {6, 12, 18, 36} | holds |
| 8.2 | (496, 20008); (3, 0); (80, 704) | 327490944 ∣ 1309963776 (quotient 4); 27 ≤ 9⁵; 450560 ∤ 225280 | holds |
| 8.3 | x³ − x; 11a1 | u = 2, 4096·27 = 110592 = 48³ = 1728·64; u = 1 | holds |
| 9.1 | x³ − 2x at 2; x³ + 5⁵ at 5 | 3 ≤ 9 ≤ 9; 10 ≤ 10 ≤ 10; stopping conditions of the source and of Tau Ceti compared symbol by symbol, equal off I_n | holds at the instances; proof at p = 2, 3: C03 |
| 9.2 | 11a1; x³ − x; x³ − 2x | as in the Lean table | holds |
| 10.1 | n = 0; 11a1 | 6(n+6)/(n+1) = 36, 6 + 36/(n+1) = 42; −0.308 ≤ log B, B ≥ 6 | holds |
| 10.2 | 11a1; x³ − x; x³ + 5⁵ | 5 ≤ 5, 5 ≤ 6; 2 ≤ 6, 2 ≤ 7; 1 ≤ 10 | holds |
| 10.3 | k = 1; k = 2, n = 720 | 4n; 30 ≤ 256·26.8 | holds |
| 10.4 | k = 12 | 24^4096·B | holds |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | absolute height through the relative one; invariance is Tau Ceti `NumberField.absLogHeight₁_map` |
| 4.1 | EllipticCurves §4.1 | yes, main | yes | |
| 4.1(c), 9.1, 9.2, 10.2 | EllipticCurves §4.4 | yes, main | yes | perfect residue field, as the README says |
| 5.1, 8.3 | EllipticCurves Layer 4.5a | yes, main | yes | |
| 8.3 | EllipticCurves Layer 4.5b | yes, main | yes | |
| 8.2, 8.3, 9.2 | EllipticCurves Layer 8 | yes, main | yes | minimal pair; modified Szpiro |
| 10.2 | EllipticCurves §4.2 | yes, main | yes | E₀ and its index |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, at the head of its open pull request (a new roadmap of another author) | yes | exponent exactly 2 when 2, 3 are units; no completeness assumed |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | the addition of this package | yes | 1.6 is the layer's last unit and 1.7 is free and cited nowhere there |
| 7.1 (contracts) | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes, main | yes | not in the *Needs:* of 7.1: C04 |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the formula of the Conventions, term for term |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1 | yes, main | yes | |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §1.7 | the addition of this package | yes | the same section as in the row of 7.1 |
| 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | used with exponent 1/k, D = 2k, B = 2^k |
| 9.1 (route not taken), scope | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | yes, main | yes | C03 |
| addition §1.7 | its own §§1.1, 1.3 | yes, main | yes | C05 |

## The dependency check

    depcheck: 39 roadmaps, 126 edges, 0 problem(s)

No UPWARD or CYCLE line. Every supplier is on main except TameSzpiro, an open pull request of
another author that adds a new roadmap.

## Verified sound

- 13 declarations of `Suggested.lean` read and compared with their elaborated types and with the
  README; 34 targets read, each with its route and Checks (102 Check items read and, where they carry values, recomputed; one slip, C06).
- Headline theorems: 6.2, 7.1, 9.2 and 10.1(a) are stated; 7.2, 7.3 and 10.1(b) are named in the
  module docstring as not statable, correctly: neither pinned library has a Faltings height.
- 94 library declarations named in the README or the addition found at the pins by name and file;
  the signatures of 14 opened and compared with their use (among them
  `TauCeti.abcConjecture_iff_nat`, `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd`,
  `WeierstrassCurve.periodLattice_eq_iff`, `TauCeti.ReductionSymbol.componentCount`,
  `WeierstrassCurve.IsTateTerminal`, `Height.logHeight₁_add_le`, Mathlib's reduction classes).
  No target is already proved at the pins.
- 16 supplier citations checked (table above).
- Source locators: 11 files of AAC26 read at the cited commit (the statement files
  SzpiroConjecture, SzpiroConjectureSharp, AbcInequalityFields, AbcInequalityRationals,
  BuchiProblem; P5/AS/SzpiroIndex, P5/AS/NaturalAndRelativeAbc, P5/PVR/Corollaries6 and
  Corollaries12, P5/MD/TwoCubic, P5/SA/CorollariesCondition). Verified there: K_n, C₁, C₂, C₅; the
  radical; the predicates Q and S; all of 3.2; the tame exponent; the constants 7C + 72, 7(A + 12),
  2C + 15, 2(A + 12), 6¹²·36⁷·max(K, 1)⁷; the hypothesis B′ ≥ −(1 + ε)·log 2 and the constant 9 of
  the source in 6.1; the covolume bound and log 1729; B(ε, K, N); the index n + 5 of 10.1; the
  Tamagawa bound of 10.4; the stopping conditions of 9.1.
- The addition: placed after 1.6, the last unit of Layer 1, as a `###` heading with the next free
  id; its statement is general (every elliptic W over ℂ), follows from §1.1 and the cited
  declarations by the change of variables it describes, and its four Checks hold
  (F_W = 4z³ − 4z² − 40z − 79 for 11a1; the factors abs(u)⁶·abs(u)⁻⁴; the factor 4 for dx/y).
- Ownership: searched the roadmaps on main, the open roadmaps and the board's packages for the
  radical of an element, the predicates, the tame conductor, the covolume bound, the Tamagawa and
  conductor-exponent bounds. No second owner of a stated target; two neighbours not named (C01, C02).

## Not verifiable

- The proof of the one-field statement of 3.3: no outline, and I read the source's statement, not
  its proof (R01).
- The upper bound of 9.1 at p = 2, 3 by the source's case analysis: not read. The statement agrees
  with the bounds of NeronModelsAndSemistableAbelianVarieties §5.3g.
- K′_n and A₅ of 2.1, and the source's version of 6.3(b): the files that carry them
  (P5/AbcPolynomialMethod/TowerConstants, P5/SzpiroConjecture/ExplicitConstants) were not opened.
  No stated inequality depends on their values.
- The numerical values covol ≈ 1.8515 and ϖ² ≈ 6.8752 were checked against the supplier roadmap's
  own examples and the standard periods, not recomputed by integration.

## Source issues

- none

Source independence: 13 passages compared with 1 source (11 of its files), none shared (the source is Lean code with no prose beyond one docstring); largest share AAC26, 34 of 34 locators; contents compared with AAC26's folder layout (P5: AbcPolynomialMethod, DiophantineApplications, ExplicitAbcCorollaries, SzpiroConjecture; P10: six folders): independent, the layer order 1→2→3, 4→5→6→7, 8→9→10 being forced by the *Needs:* lines.

Research link: The headlines are explicit forms of "abc implies modified Szpiro" (EllipticCurves Layer 8) and the conductor-exponent bounds at 2 and 3 (Serre 1987; Brumer–Kramer 1994, as NeronModelsAndSemistableAbelianVarieties §5.3g cites them); Layer 3 is Langevin's theorem with constants (Langevin 1999, as TruncatedCountingAndTheAbcConjecture §2.3 cites it). Rests on the README and those roadmaps.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, the unrefereed Alpöge–Anonymous–Claude Lean repository, carries every headline, so the tests of published mathematics, personal mathematics and importance are met by it. Field: number theory. No cited author is the pull request's author. Tau Ceti has every carrier but the Faltings height.

## Questions for the author

- 6.2 says the source "bounds max(δ(W), h(j) − log 1728) by the same right side" with constant
  7C + 56. I read the constant 9 of the source's core inequality and the constant 72 of its statement
  files, not that intermediate computation. Is 7C + 56 for δ(W) a statement of the source, or this
  roadmap's (as it is for h(j) and n(W))?

## For the human reviewers

- Licence: 3.2 restates, formula for formula and in the source's order, the fifteen constant functions and two recursions of AAC26 FS/BuchiProblem.lean (Apache-2.0, cited), under new names q₁ … q₁₅, Φ, Ψ.
- Licence: `AbcBound` and `AbcBoundOfDegree` have the binders and statements of the source's rational and fixed-degree predicates in statements/AbcInequalityRationals.lean and statements/AbcInequalityFields.lean of AndrewVSutherland/alpoge-anon-claude; the names differ.
- Not tested: the proofs behind the one-field statement of 3.3 and behind 9.1 at p = 2, 3 exist only as Lean in AAC26; their statements were read, not their proofs (R01, C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5fcb0dc4479c8ca107c9259efb54ad03c8a085f5", "job": "RT-ExplicitConsequencesOfAbc~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
