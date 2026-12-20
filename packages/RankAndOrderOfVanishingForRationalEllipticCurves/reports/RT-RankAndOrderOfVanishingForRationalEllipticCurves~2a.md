<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40470#issuecomment-7893876821 -->
Red team round 2 pass a (claude) of fb9beed

Verdict: accepted

**Source independence:** 14 passages compared with 4 sources (the two manuscripts, 14 files of the formal library, the comparator file), none shared beyond formulas, declaration names and statements of under a dozen words; largest share OAI26lib, about 34 of about 60 locators; contents compared with OAI26BSD (Sections 1–16 in two parts) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the needs of 2.4, 3.1, 5.3, 5.4 and 6.3.

**Research link:** The rank statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, and the definitions of its formal library; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem (Wiles; Breuil–Conrad–Diamond–Taylor) through EllipticCurveModularity; analytic rank at most one is Gross–Zagier and Kolyvagin. Rests on the README and on OAI26BSD Section 1, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the rank statements, the coefficient form of modularity and the joint statements are carried by github.com/openai/math, which is not refereed; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory. Fit: the lowest rung uses pinned Tau Ceti predicates directly.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 14 passages compared with 4 sources (the two manuscripts, 14 files of the formal library, the comparator file), none shared beyond formulas, declaration names and statements of under a dozen words; largest share OAI26lib, about 34 of about 60 locators; contents compared with OAI26BSD (Sections 1–16 in two parts) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the needs of 2.4, 3.1, 5.3, 5.4 and 6.3.

Research link: The rank statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, and the definitions of its formal library; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem (Wiles; Breuil–Conrad–Diamond–Taylor) through EllipticCurveModularity; analytic rank at most one is Gross–Zagier and Kolyvagin. Rests on the README and on OAI26BSD Section 1, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the rank statements, the coefficient form of modularity and the joint statements are carried by github.com/openai/math, which is not refereed; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory. Fit: the lowest rung uses pinned Tau Ceti predicates directly.

**Summary.** No finding (P1 or P2). Three small corrections and one format note, none blocking. Every
correction of round 1 is in the head and none introduced an error. All 24 declarations of
`Suggested.lean` and all 16 sections of the README were read in full and instantiated again; every
supplier citation was opened on main and states what is used; every cited Mathlib and Tau Ceti
declaration exists at the pins under the namespace the README gives; every manuscript locator was
read at its printed page. New in this round: fourteen files of the formal library were read against
the README's attributions and definitions, and the board's package
TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions was read against this roadmap's 2.1, 2.2 and 5.2.

## Round 1: each remark against this head

No finding (P1, P2) was raised in round 1. The small corrections and format notes:

| round-1 remark | state at this head | witness |
|---|---|---|
| passes a and b, C01: 6.3 (b) and 6.3 (c) both stated in `Suggested.lean` | repaired | the file declares only `rankEquality_of_jointStatements_of_uniformPrimeCount`; README 6.3: "(b), which is (c) together with 4.1 (c), is stated here only"; the module docstring says the same |
| pass a, C02: Checks cite supplier sections their needs lines omit | repaired | the needs lines of 2.1, 2.2, 2.3, 2.4, 5.2, 5.3, 5.4 and 6.3 now carry each such section, marked "for a Check only" (for example 2.3: "for a Check only, EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1`") |
| pass a, C03: third Check of 1.2 names no point | repaired | "At `τ = 3/2 ≥ σ_a` and `z₀ = 1`, where `L(1) ≠ 0`, the pair `(ℂ, L)` is admissible and (V_(3/2)) holds for `n = 0` only"; recomputed below |
| pass a, C04 and pass b, C03: 2.1 and 4.1 "belong with" a layer of a roadmap on main | repaired | 2.1: "The section is stated here and not in EllipticCurvePeriodsAndModularParametrizations Layer 3: … the indexing by `Nat.Primes` with the `ℚ_p` polynomials is the formal library's form"; 4.1 likewise. Both reasons were checked: OAI26lib `EllipticRank/Statement.lean`, `localFactor`, is indexed by `Nat.Primes` over `Padic p`; `RankCircuits/Analytic/PNT.lean`, `Effective`, is the one-constant bound at `σ = 1/2` in logarithmic form |
| pass a, N01 and pass b, N02: "there" for another roadmap's sections | repaired | no "§x.y there" remains; 2.4 and 6.3 write "the assertion of EllipticCurvePeriodsAndModularParametrizations §3.7" |
| pass b, C02: "known only in analytic rank at most one" | repaired | Summary: "known in general only in analytic rank at most one …, and for single curves of higher analytic rank, such as 389a1 and 5077a1, curve by curve"; 6.3 Check: "where no general theorem gives `RI(E)`" |
| pass b, C04: `HM_K(W)` for singular `W` | repaired | 2.3: "For a singular `W` (`Δ(W) = 0`), Mathlib's local polynomials are read on `W.minimal R` … every theorem below that uses `HM_K(W)` takes `W` elliptic"; `localPolynomial` at the pin opens with `letI W' := W.minimal R`, and 2.4 (a)–(d), 6.3 all carry ellipticity |
| pass b, N01: file of `LSeries.abscissaOfAbsConv` | repaired | contracts: "`NumberTheory/LSeries/Basic.lean`, `Convergence.lean`, `Deriv.lean` and `Injectivity.lean`"; the definition is in `Convergence.lean` at the pin |
| pass b, N03: whole layers of EllipticCurveModularity cited | repaired | each needs line names the unit by its title, for example "EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*)"; the five titles are headings of that README on main |
| pass b, N04: "It enters every theorem …" | repaired | Conventions: "Wherever a joint statement enters a theorem of this roadmap, it enters as a hypothesis; it is proved nowhere." |

No repair introduced an error: each changed sentence was evaluated again (rows marked "r1" in the
adversarial table).

## C01 — The prime-power recurrences listed under "Prove" in 2.1 are already stated by EllipticCurveModularity

In the *Coefficients* clause of 2.1 (line 247) the consequence "`a_(p^(k+2)) = a_p a_(p^(k+1)) − p a_(p^k)`
at good `p` and `a_(p^k) = a_p^k` at bad `p`" stands under "Prove" as if it were a target of this
section. EllipticCurveModularity Layer R29.4, in the unit *The bad factors and all Dirichlet
coefficients*, states both recurrences for every prime (after its statement `IsNewformOf.coeff_eq`),
and this README's own supplier contract lists "the prime-power recurrences" under that layer. The
clause's own content, that `a_(p^k)` is the `T^k` coefficient of the inverse of the `ℚ_p` polynomial,
is not in the supplier and stays. The smallest change: write "so the recurrences of
EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) hold in this
form" in place of restating them as something to prove.

## C02 — "is stated in no roadmap" in Scope and ownership is no longer true of the board

The scope paragraph (line 916) says that the location of the zeros of `L(E, s)` through sums of
Frobenius traces, beyond the equivalence of 5.2, "is outside this roadmap and is stated in no
roadmap". The board now holds the package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions
(not yet in the merge order), whose Layers 3–5 are exactly that subject, and whose scope section
names this roadmap's §§2.1, 2.2 and 5.2. A reader of the sentence would conclude that nobody plans
the subject. The smallest change is to end the sentence at "is outside this roadmap"; the first
half is true and the planned roadmap is later in the order, so it is not cited as a supplier.

## C03 — The docstring of `isModularInCoefficientForm` says more than the statement

The docstring (`Suggested.lean`, line 172) reads "Every elliptic curve over `ℚ` is modular in
coefficient form, with `N` the level of its attached newform and `t_q` the newform's `q`-th
coefficient". The statement is the bare existential `IsModularInCoefficientForm E`, which names no
newform, as 3.2 itself stresses ("it names no newform, no Hecke eigensystem and no conductor"). The
clause describes the witness of the intended proof, not the statement. The smallest change: "…; the
proof takes for `N` the level of the attached newform and for `t_q` its `q`-th coefficient".

## N01 — "the formal library's" for the arithmetic joint statement

The Summary (line 36) and 5.3 say the arithmetic joint statement is the formal library's. The
library's `Arithmetic` (OAI26lib `RankCircuits/Arithmetic.lean`) has as its second clause
`HW.EllipticRH`, every zero of a completed function on the line, where 5.3 has `ZF(E)`; 5.2 proves the
two equivalent given the completed function. One clause in 5.3 saying "with the zero-free clause in
the form of 5.1, equivalent to the library's by 5.2" would let a reader match the two.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | the identity of the polynomial over `v.adicCompletion ℚ` with that over `ℚ_[ℓ]`, `ℓ = Rat.HeightOneSpectrum.primesEquiv v`; also the recurrences (C01) |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes, main | yes | `LSeriesSummable` for `3/2 < Re s`, every number field, bad primes included |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, main | yes | product over `𝔭`, nonvanishing on `Re s > 3/2`, positivity for real `s` |
| 2.1, 2.2, 5.2, 6.3 (Checks) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes, main | yes | Check there: 11a1 order `0`, value ≈ `0.2538419`; 37a1 order `1` |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes, main | yes | `IsContinuation`: open convex `U ⊇ {Re s > 3/2}`, `1 ∈ U`; over `ℚ` the entire continuation |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes, main | yes | `analyticRank = (analyticOrderAt F 1).toNat`, with finiteness of the order |
| 2.4, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes, main | yes | weak assertion: every continuation has analytic rank the Mordell–Weil rank; universal, no existence clause |
| 2.3, 6.3 (Checks) | EllipticCurvePeriodsAndModularParametrizations, worked examples `389.a1`, `5077.a1` | yes, main (`## Worked examples`) | yes | ranks and orders `2` and `3` |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes | entire `Λ`, `Λ(s) = w Λ(2 − s)`, `w = ±1`, relation with the series on `Re s > 3/2`; 11a1 sign `+1`, Fricke eigenvalue `−1` |
| 2.4 | EllipticCurves Layer 6 | yes, main | yes | Mordell–Weil |
| 2.4 | EllipticCurves §7.3 | yes, main (`#### 7.3`) | yes | statement of BSD over `ℚ` |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes, main (a unit of its Layer 4) | yes | analytic rank `0` or `1` gives the same algebraic rank over `ℚ` |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes, main | yes | `F_E`, trivial character, integer coefficients |
| 3.2 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | `P_ℓ(E,T) = 1 − A_ℓ(F)T + (ℓT² if ℓ ∤ N_E; 0 if ℓ ∣ N_E)` at every prime |
| 3.2 | EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*) | yes, main | yes | a newform with `A_n(F) = a_n(E)` for every `n ≥ 0` |
| 3.2 | EllipticCurves Layer 3 | yes, main | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes, main | yes | `ZeroFreeRightOf`, realised by `TauCeti.ZeroFreeRightOf` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes, main | yes | at `K = ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)`; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 (c) | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, main | yes | `riemannHypothesis : RiemannHypothesis`, stated there as a theorem |

EllipticCurves, EllipticCurveModularity, EllipticCurvePeriodsAndModularParametrizations and
ArithmeticStatisticsPartVI are folders of `TauCetiRoadmap/` on main; the two roadmaps on the
Riemann hypothesis are on main under `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`.

## Dependency checks

Direction:

    depcheck: 52 roadmaps, 177 edges, 0 problem(s)

Needs of the sections:

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. Every cross-roadmap id on a needs line or in a Dependencies
paragraph carries its roadmap's name and a sign (`§`, `§§` or `Layer`); none is a bare list.

## Declarations of `Suggested.lean`

All in `namespace TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves`; no `variable` or
`include` line, so every binder is in the declaration's own signature. The elaborated types recorded
for the head were compared with the README (no Lean was run).

| declaration | README | binders and instances | values on each side | result |
|---|---|---|---|---|
| `HasMeromorphicOrderAt a z₀ n` | 1.2 (M) | `a : ℕ → ℂ`, `z₀ : ℂ`, `n : ℕ`; `∃ σ L` | `a ≡ 1`, `z₀ = 0`: `ζ(0) = −1/2`, holds for `n = 0` only | agrees |
| `HasContinuationOrderAt` | 1.2 (C) | existence clause and universal clause over `LSeries.IsContinuationOn` | prime indicator, `z₀ = 2`: `P(2) > 0`, `n = 0` | agrees |
| `HasConvexContinuationOrderAt a τ z₀ n` | 1.2 (V_τ) | open, convex, `z₀ ∈ U`, half-plane `⊆ U`, analytic, equal on `τ < Re s` | `a ≡ 1`, `z₀ = 0`: no pair, true for `n = 0` and `n = 5` | agrees (vacuity is the README's Check) |
| `hasContinuationOrderAt_of_hasMeromorphicOrderAt` | 1.2 (a) | no hypothesis on `a` | `σ_a = +∞` (`n!`): (M) false, order `∞`; `a = δ₀`: (M) false; `τ < σ_a`: no pair | true |
| `hasMeromorphicOrderAt_of_hasContinuationOrderAt` | 1.2 (b), first | `hL`: a meromorphic continuation exists | prime zeta: `hL` fails, (C) holds, (M) fails | true; hypothesis needed |
| `hasMeromorphicOrderAt_iff_of_hasEntireExtension` | 1.2 (b), second | `ha : LSeries.HasEntireExtension a` (at the pin: `σ_a < ⊤` and an entire `F` equal on `σ_a < Re s`), `hτ : σ_a ≤ τ` | `a = 0`: all three false for every `n` (order `∞`); 11a1, `τ = 0 < σ_a`: (V_0) true for all `n`, excluded by `hτ` | true |
| `HasEulerProduct E f` | Conventions, 2.2 | `[E.IsElliptic]`; `Nat.Primes`, `ℚ_[p]`, `ℤ_[p]`, `aeval` at `p^(−s)` | 11a1, `s = 2`: factors `8/13` at `2`, `121/120` at `11` | agrees |
| `IsLFunction E L` | 2.2 | `Differentiable ℂ L ∧ HasEulerProduct E L` | `E.LSeries` itself: `0` on `Re s < 1`, not entire | agrees |
| `MeromorphicRankStatement W` | 2.3 `HM_K(W)` | `[Field K] [NumberField K] [DecidableEq K]`, no ellipticity, as the README says | infinite rank would give `finrank = 0` | agrees |
| `InternalRankStatement E` | 2.3 `RI(E)` | `∃!` and `Module.rank … = r` as cardinals | rank `ℵ₀`: false | agrees |
| `internalRankStatement_iff_meromorphicRankStatement` | 2.4 (b)–(d) | `[E.IsElliptic]` | 11a1: `0, 0, 0`; 37a1: `1, 1, 1` | true given 2.2 and Mordell–Weil |
| `traceRecurrence t d` | 3.1 `c_q` | — | `t = −2, d = 2`: `1, −2, 2, 0, −4` | agrees with `a₄ = 2, a₈ = 0, a₁₆ = −4` |
| `coeffOfTraces N t n` | 3.1 `c` | `0` at `n = 0`; product over `n.factorization` | 11a1: `c(4) = 2`, `c(121) = 1`, `c(1) = 1` | agrees |
| `IsModularInCoefficientForm E` | 3.1 | `NeZero (N : ℝ)` (so `N > 0`); `[Fact q.Prime]` in (i); cusp form on `(Gamma0 N).map (mapGL ℝ)`; `TauCeti.frickeGL ℝ N`, determinant `N` | 11a1: `N = 11`, `t₂ = −2`, `t₁₁ = 1`, sign `−1`; 32a2 at `2`: `t₂ = 0`, `v₂ = 5` | agrees |
| `isModularInCoefficientForm` | 3.2 | `[E.IsElliptic]` | as above | true by 3.2; docstring: C03 |
| `UniformPrimeCount σ` | 4.1 `P(σ)` | `∃ C > 0, ∀ y ≥ 1` | `y = 1`: `1 ≤ C`; `y = 2`, `σ = 1/2`: `1.307 ≤ 4.054 C` | agrees |
| `uniformPrimeCount_of_zeroFreeRightOf` | 4.1 (a) | `1/2 ≤ σ`, `σ < 1`, `TauCeti.ZeroFreeRightOf σ riemannZeta` | `log² y` variant fails at `y = 1` | true by the supplier's §9.9 |
| `RankBound E` | 5.1 `RB` | universal over L-functions | no L-function: vacuous, as in the README | agrees |
| `ZeroFree E` | 5.1 `ZF` | `1 < Re s` | — | agrees |
| `RadialBound E` | 5.1 `Rad` | `r : ℕ` with `(r : Cardinal) ≤ rank`; `𝓝[>] 0` | simple zero: limit `1`; simple pole: limit `−1`, fails at `r = 0`, `c = −1/2` | agrees |
| `shortModel A B` | Conventions | `a₄ = A`, `a₆ = B` | `Δ = −16(4A³ + 27B²)` | agrees |
| `ArithmeticJointStatement` | 5.3 | `UniformPrimeCount (1/2) → ∀ E [E.IsElliptic], …` | — | agrees |
| `ShortModelJointStatement` | 5.4 | three premises, then `A B`, `4A³ + 27B² ≠ 0`, `0 < a`, witness `E` with `u • E = shortModel A B` | 37a1 → `(−16, 16)`: `−9472 ≠ 0`, point `(0, 4)` | agrees |
| `rankEquality_of_jointStatements_of_uniformPrimeCount` | 6.3 (c) | `hA hS hP`, `[E.IsElliptic]` | derivation retraced: `hA hP` give `RB`, `ZF`, `Rad`; 3.2; `hS`; 6.1, 6.2; 2.3; 2.4 | true |

Headline theorems of the README: the bridge (1.2 (a), (b)) with its elliptic instance (2.4), modularity
in coefficient form (3.2), the prime count (4.1 (a)), the rank equality (6.3). Each is stated; the one
form not stated, 2.4 (a) and the clause of 6.3 with the assertion of
EllipticCurvePeriodsAndModularParametrizations §3.7, needs a predicate that is not in the pinned
libraries, and the module docstring says so. One-tactic probe: none of the seven theorems follows from
a library lemma or by unfolding; nothing is padding. No `set_option`, no `lemma`, no sorry'd data.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 independence | `L₁ = ζ`, `L₂ = ζ` altered at one point | orders agree at every `z`, the altered point included (punctured germs) | true | none |
| 1.1 finite order | `a = δ₀` (`a(0) = 1` only); `a(n) = n!` | series `≡ 0`, order `∞`; abscissa `+∞`, series `≡ 0` | clause needs `a(n) ≠ 0` for some `n ≥ 1` and `σ_a < +∞`, as stated | none |
| 1.1 Check, `ζ` | `z = 1, 0, −2` | pole of order one; `ζ(0) = −1/2`; trivial zero. `ζ` with Mathlib's value at `1` is meromorphic: `(s − 1)²ζ(s)` is analytic at `1` | orders `−1, 0, 1` | none |
| 1.2 (a), (M) ⇒ (C) | `L` with poles; `σ_a = −∞`; `σ` of (M) above `σ_a` | `U = ℂ ∖ P` connected, meets `Ω`; normal form equals the series on `U ∩ Ω`; a second pair `(G, V)`: `G − L` has order `∞` on `V` | true | none |
| 1.2 (a), (M) ⇒ (V_τ) | `τ ≥ σ_a`; `τ < σ_a` | convex pair is a continuation on `U ∩ Ω`; strip `τ < Re s < σ_a` is junk `0`, so `F ≡ 0`, against finite order | true for every real `τ` | none |
| 1.2 (b), first clause | `U` meeting `Ω` only left of the `σ` of `hL` | `L` and the series agree on `Ω` off a discrete set, so `F − L` has order `∞` on `U` | true | none |
| 1.2 (b), second clause | `a = 0`; 11a1 at `τ = 0`, `τ = 3/2` | all false; (V_0) vacuous, (V_(3/2)) at `z₀ = 1` only `n = 0` | true with `τ ≥ σ_a`; false without | none (r1 Check confirmed) |
| 1.2 Check, pole on the segment | `a ≡ 1`, `z₀ = 0`, any `τ` | `1 = (1 − t)·0 + t·(1/t)` with `1/t > τ`, so `1 ∈ U`; `τ ≥ 1`: pole; `τ < 1`: junk strip | no pair, (V_τ) true for every `n` | none |
| Conventions Check, 11a1 | reduction mod `2`; `(5, 5)` | `y² + y = x³ + x²`: four affine points, `a₂ = −2`; `25 + 5 = 30 = 125 − 25 − 50 − 20` | true | none |
| 2.1 Check | inverse of `1 + 2T + 2T²` | `1, −2, 2, 0, −4` | `a₄ = 2`, `a₈ = 0`, `a₁₆ = −4` | none |
| 2.1 junk value | 11a1, primes `p ≡ 1 (mod 5)` | `a_p ≡ p + 1 ≡ 2 (mod 5)`, so `abs(a_p) ≥ 1` and `Σ 1/p` over that class diverges | `E.LSeries 1 = 0` | none |
| 2.1 route | `abs(p^(−s))` against the reciprocal roots | `p^(−Re s) < p^(−3/2) < p^(−1/2)` | local series converges to `P_p(E, x)^(−1)` | none |
| 2.2 characterisation | zero function; `E.LSeries` extended by `0` | not the product (`L(2) ≠ 0`); has the product, not entire | true | none |
| 2.3 `Upper`, `Lower`, `RI` | `rk = ℵ₀`; 389a1 | `Lower` true, `Upper` and `RI` false; `(−1, 1)`: `1 + 1 = 2 = −1 + 1 + 2` | as the Checks say | none |
| 2.3 singular `W` (r1) | `[W.IsElliptic]` in 2.4 (a), `[E.IsElliptic]` in 2.4 (b)–(d), 6.3 | every use is elliptic | sentence true | none |
| 2.4 (a), (c) | toNat against the order | (V_(3/2)) gives order `= frk`, hence toNat `= frk`; conversely toNat `= frk` and finite order (2.2) give the order | true | none |
| 2.4 (d) | infinite rank excluded | Mordell–Weil gives `Module.Finite`, then `finrank_eq_rank` | true | none |
| 3.1 slash | `W_N`, weight `2` | `det^(k−1) (cz + d)^(−k) = N·(Nz)^(−2) = N^(−1) z^(−2)`; `W_N² = −N·I` acts by `N²·(−N)^(−2) = 1` | README formula correct; variant without the factor forces `f = N² f` | none |
| 3.1 (ii) | 11a1 at `11`; 37a1 at `37`; 32a2 at `2` | `t = 1`, `v = 1`; root number `−1` gives `W₃₇ = +1`, `a₃₇ = −1`, `v = 1`; `t = 0`, `v = 5` | consistent | none |
| 3.2 route | Tau Ceti statements opened | bad-prime criterion `a_p ≠ 0 ↔ v_p(N) = max(1, v_p(cond χ))`, so `= 1` for trivial `χ`; Fricke sign `±1`; normaliser `1` in weight `2`; same function on `Γ₀` | route supported | none |
| 4.1 (a) route | `[1, y₀]` and beyond | `abs(θ − y) ≤ θ(y₀) + y₀`, `y^σ(1 + log y)² ≥ 1`; `log² ≤ (1 + log)²` | one constant | none |
| 4.1 (d) | `σ ≤ σ′`; `σ = 1` | `y^σ ≤ y^σ′` for `y ≥ 1`; `abs(θ − y) ≤ max(θ, y) ≤ (log 4) y` | true | none |
| 5.1 (a), (b) | order `r₀` at `1` | `x·L′/L(1 + x) = r₀ + x·g′/g(1 + x) → r₀`; `r ≤ rk` forces `r ≤ r₀`; converse with `R = L` | true | none |
| 5.2 | `s = −k`; `s = 0`; 11a1 | `L(−k) = 0`, `Λ(−k) = wΛ(2 + k) ≠ 0`; `Γ(0) = 0` in Mathlib; `√11/(2π) ≈ 0.5279`, times `0.2538` is `≈ 0.1340` | true | none |
| 5.4 Check | 37a1 | `(8y + 4)² = 64x³ − 64x + 16 = X³ − 16X + 16`; `4·(−16)³ + 27·16² = −9472` | true | none |
| 6.2 Check | `u = 1/2` | `a₄ ↦ u^(−4) a₄ = 16/16 = 1`, `a₆ ↦ 64/64 = 1` (Mathlib: `C.u⁻¹ ^ 4`, `C.u⁻¹ ^ 6`) | direction correct | none |
| 6.2 route | `m = 0`; `m > 0` | empty family; finiteness of the order from 2.2, not from the upper bound | true | none |
| Conventions, "no statement reads `L(E, s)` outside `Re s > 3/2`" | the continuation predicates read it on `Re s > σ_a` | `σ_a ≤ 3/2` by summability; `abs(a_p) ≥ a_p²/(2√p)` and the divergence of `Σ a_p² p^(−2)` give `σ_a ≥ 3/2` | the two half-planes coincide | none |
| Summary, joint statements (r1) | 1.2, 3.2, 4.1; 6.3 | the first three carry no joint statement; 6.3 carries both as hypotheses | true | none |

## Verified sound

- Declarations read: 24 of 24, each against its elaborated type and its README statement; README
  names and Lean names agree in both directions.
- Targets read: 16 sections (1.1–6.3), every line, with the Conventions, the worked examples, the
  scope section and the contracts.
- Checks tested: 39, each recomputed or evaluated against the statements of its section; none is
  false, vacuous or a restatement.
- Sibling citations checked: 19 rows above, each opened on main.
- Library declarations checked at the pins: 33 Mathlib names and 24 Tau Ceti names, each found in the
  file the contracts give and under the namespace the README writes; the definitions of
  `LSeries.IsContinuationOn`, `LSeries.HasEntireExtension`, `WeierstrassCurve.WeakBirchSwinnertonDyer`,
  `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.LSeries`, `TauCeti.frickeGL` and the statements
  used by the route of 3.2 were read in full.
- Locators verified: all 18 manuscript locators at their printed pages (OAI26BSD: Theorem 1.1 and the
  Euler product, p. 1; Theorems 1.2, 1.3 and Section 1.1, p. 2; the use of its reference [36],
  Corollary 1.4, p. 4; *Organization of the proof*, p. 11; Theorems 12.1, 13.6, 14.3, 15.1 at pp. 756,
  796, 828, 873; Corollaries 16.1, 16.3, 16.5, 16.7, 16.9 at pp. 889–892; OAI26RHE: Theorem 1.1, p. 1,
  Corollary 1.4, p. 3), and the declarations cited in 14 files of the formal library and in the
  comparator file: `localFactor`, `IsLFunction`, `Upper`, `MainStatement`, `Lower`, `HW.Euler`,
  `HW.RankBound`, `HW.Radial`, `HW.IsCompletion`, `HW.EllipticRH`, `Arithmetic`, `Modularity`, `Atlas`,
  `Score`, `Atlas.StrongAt`, `fricke` (a slash with the determinant factor, as 3.1 says), `W` and
  `Effective`, `HasOrder`, `LowerShort`, `Curve`, `reduce_short`, `independent_of_short`,
  `lower_of_short`, `of_bounds`, `Join.LowerShort`, `Join.Lower`, `Join.MainStatement`, `Rat.weakBSD`,
  `Radial.rankBound`, `Radial.ellipticRH`, `IsCompletion.zero_iff`, and the three declarations of the
  comparator file.
- Ownership: no roadmap on main and none of the open pull requests searched states the L-functions of
  `E` as entire functions with the rational Euler product, the two rank statements, the three readings,
  the coefficient form of modularity, the one-constant prime count or the joint statements. On the
  board, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions states neighbouring material (see the
  last section); this roadmap is in the merge order and that package is not, so this roadmap is the
  earlier owner of 2.1, 2.2 and 5.2.
- The pull request changes only this package's folder; `additions.json` records both planned
  statements as sections of this roadmap (2.1 and 4.1), and the README holds no gap wording, no
  pull-request number, no process narrative and no machine path.

## Not verifiable

- The files of the formal library that the README cites and that were not opened in this pass:
  `BSD/RADCOM.lean` (`main`, `independent`), `EllipticRank.lean`, `EllipticRank/UpperOfArithmetic.lean`,
  `EllipticRank/Main.lean`, `RankCircuits/Analytic/HW.lean`, `RankCircuits/LT/Coda.lean`, and
  `BSD.json`. They are cited for attribution; no statement of the roadmap rests on them.
- The scope sentence that the formal library closes both statements "through … its own statements on
  the zeros of zeta functions of number fields": the manuscript says its Dedekind zeta theorem enters
  through its reference [36] (p. 11), but the library files that would show it were not read.
- The numerical values `L(11a1, 1) ≈ 0.2538`, the ranks and orders of 389a1 and 5077a1 and the
  independence of `(−1, 1)` and `(0, 0)` on 389a1 are the supplier's and were not recomputed.
- No Lean was run in this pass; the elaborated types recorded for this head were read.
- Ownership against the open pull requests was checked by searching their heads for the objects named
  above, not by reading each of them.

## Source issues

- none

## For the human reviewers

- **Reliance.** 4.1 (c), and through it 6.3 (b), holds only because GeneralizedRiemannHypothesisFromWindowBounds §5.2 on main states `RiemannHypothesis` as a theorem; the formal statement 6.3 (c) carries `P(1/2)` as a hypothesis and does not depend on it.
- **Shape of the headline.** The two hypotheses of 6.3 together contain its conclusion (`rank ≤ order` and `order ≤ rank`); the deduction is the change of model and the assembly of 6.1–6.2. README lines 35–40 say so.
- **Licence.** Ten definitions of `Suggested.lean` restate declarations of openai/math at commit 25d68c0 in statement and partly in binder names (`IsLFunction`, `MainStatement`, `HW.RankBound`, `HW.Radial`, `Atlas.pp`, `Atlas.coeff`, `StrongAt`, `PNT.Effective`, `HasOrder`/`LowerShort`, comparator `WeakBSD`); the manifest records the repository as Apache-2.0, and `BSD/WeakBSD.lean` carries an Apache-2.0 header of The Formal Conjectures Authors.
- **Licence.** All four sources are unrefereed files of one repository, read from its raw file host as an author's page.
- **Two packages, one equivalence.** The board's package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (not in the merge order) proves in its §2.2 the equivalence this roadmap proves in 5.2, and says so without citing it as a supplier; which of the two keeps it is a decision between the packages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fb9beeddb5b95bb5506da9b1907e5c11154576dc", "job": "RT-RankAndOrderOfVanishingForRationalEllipticCurves~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
