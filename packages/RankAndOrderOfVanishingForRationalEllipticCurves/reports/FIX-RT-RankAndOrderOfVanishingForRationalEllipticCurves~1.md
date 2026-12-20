# FIX-RT-RankAndOrderOfVanishingForRationalEllipticCurves~1

Both red-team passes of round 1 accepted the package. They raise no finding (no P1 or P2), seven small
corrections and six format notes, with two overlaps. I applied all of them and disputed none. The
`## For the human reviewers` sections list no finding, and nothing was changed because of them.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a/C01, RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/C01 (small correction) — applied

Deleted `rankEquality_of_jointStatements` (6.3 (b)) from `Suggested.lean`. Kept
`rankEquality_of_jointStatements_of_uniformPrimeCount` (6.3 (c)), because it does not rest on 4.1 (c)
or `RiemannHypothesis` (pass b's alternative). README 6.3 keeps both statements. The 6.3 Lean line,
the Conventions *Formal statements* and the module docstring now say that (b) is (c) with 4.1 (c),
stated in the README only.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a/C02 (small correction) — applied

Check-only uses were added to the *Needs:* lines, marked "for a Check only":
- 2.1, 2.2: EllipticCurvePeriodsAndModularParametrizations §3.4.
- 2.3: example `389.a1`.
- 2.4, 5.3, 5.4: ArithmeticStatisticsPartVI Layer 4.
- 6.3: §3.4, `389.a1`, `5077.a1`.

Same pattern: 5.2's Check now cites §3.4 for 11a1's central value. Dependencies of Layers 2, 5, 6 and
the contracts were updated.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a/C03 (small correction) — applied

In the third Check of 1.2, "(V_(3/2)) holds for `n = 0` only" became "at `τ = 3/2 ≥ σ_a` and `z₀ = 1`,
where `L(1) ≠ 0`, … for `n = 0` only". I added "at every `z₀`" to the `τ = 0` clause, which is
vacuous at every point.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a/C04, RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/C03 (small correction) — applied

Kept 2.1 and 4.1 here, the option pass b allows, and replaced each "belongs with" sentence with the
reason. 2.1 uses `Nat.Primes` with the `ℚ_p` polynomials, the formal library's `localFactor` form, where
EllipticCurvePeriodsAndModularParametrizations §3.2 is over the primes of `𝓞_K`. 4.1 is the library's
one-constant `Effective` form (σ = 1/2). Scope paragraph rewritten to match.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a/N01, RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/N02 (format note) — applied

Every "§x.y there" now names its roadmap in full: 2.1, 2.4 (a), 4.1 (b) ("§9.9 there") and the scope
bullet. Two more instances of the pattern were fixed too. In 3.2, "Layer R29.3/R29.4 there" now names
EllipticCurveModularity. The bare "the §3.7 assertion" (seven times in 2.4 and 6.3) became "the
assertion of EllipticCurvePeriodsAndModularParametrizations §3.7".

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/C02 (small correction) — applied

The Summary now says that both inequalities are "known in general only in analytic rank at most one …,
and for single curves of higher analytic rank, such as 389a1 and 5077a1, curve by curve". The 6.3 Check
now reads "…where no general theorem gives `RI(E)`, and for them the equality is verified curve by
curve".

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/C04 (small correction) — applied

Added one sentence to the definition of `HM_K(W)` in 2.3. For a singular `W` (`Δ(W) = 0`), Mathlib
reads the local polynomials on `W.minimal R`, a model chosen among integral ones that `W` does not
determine. `HM_K(W)` is then about that choice, and every theorem using it takes `W` elliptic.
Evidence for this is below.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/N01 (format note) — applied

Mathlib contract: `NumberTheory/LSeries/Basic.lean`, `Deriv.lean` and `Injectivity.lean` became
`Basic.lean`, `Convergence.lean`, `Deriv.lean` and `Injectivity.lean`. At the pin,
`LSeries.abscissaOfAbsConv` is defined in `Convergence.lean`, line 32. The other three names are in
`Basic.lean`, `Deriv.lean` and `Injectivity.lean`, as listed.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/N03 (format note) — applied

The *Needs:* lines of 2.1, 2.2, 2.4, 3.2 and 5.2 now name each EllipticCurveModularity unit used, as
"EllipticCurveModularity Layer R29.k (*title*)":
- R29.3 *The newform of an elliptic curve*
- R29.4 *The bad factors and all Dirichlet coefficients*
- R29.6 *Elliptic coefficient summability*, *Continuation and the functional equation* and *The three
  equivalent modularity formulations*

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b/N04 (format note) — applied

Conventions, *Joint statements*: "It enters every theorem of this roadmap as a hypothesis and is proved
nowhere" became "Wherever a joint statement enters a theorem of this roadmap, it enters as a
hypothesis; it is proved nowhere."

## Evidence for b/C04 (singular `W`)

At the Mathlib pin, `WeierstrassCurve.localPolynomial` begins `letI W' := W.minimal R`
(`AlgebraicGeometry/EllipticCurve/LFunction.lean`, line 44). `minimal` is
`(W.exists_isMinimal R).choose • W` (`Reduction.lean`, line 300), and minimality maximises
`valuation_Δ_aux`. If `Δ = 0`, every integral model has valuation `0`, so every integral model is
maximal and `choose` decides.

Witness: `y² = x³ + x²` over `ℚ_p` with `p ≠ 2` has `c₄ = 16`, a unit, which gives the multiplicative
branch. The change with `u = 1/p` gives `y² = x³ + p²x²`, with `c₄ = 16p⁴`, which gives the additive
branch `1`.

Tau Ceti's `WeierstrassCurve.WeakBirchSwinnertonDyer` docstring gives the same reason for
`[E.IsElliptic]` (`BirchSwinnertonDyer/Statement.lean`, lines 76–77).

## Evidence for b/C02 and C04 wording (cached sources)

- OAI26lib `EllipticRank/Statement.lean` (worker cache): `localFactor` is indexed by `Nat.Primes` and uses
  `(E.baseChange (Padic p)).localPolynomial (PadicInt p)` (OAI26lib file, lines 33–36).
- OAI26lib `RankCircuits/Analytic/PNT.lean`: `Effective` is
  `∃ C > 0, ∀ x ≥ 0, |W x − exp x| ≤ C·exp(x/2)·(1 + x)²` (lines 29–30), which is `P(1/2)` in
  logarithmic form.
- For 389a1 and 5077a1, both the rank and the analytic rank are known one curve at a time. The ranks
  come from descent bounds and independent points. The orders come from the sign of the functional
  equation, a numerical nonvanishing of the next derivative, and, for 5077a1, `L′(1) = 0` from
  Gross–Zagier with a torsion Heegner point (Buhler–Gross–Zagier). No README text cites this, and the
  Check states only "verified curve by curve".

## Checks run

**Elaboration.** I ran `lake env lean packages/RankAndOrderOfVanishingForRationalEllipticCurves/Suggested.lean`
from the content checkout. It elaborated in 1.2 s with seven `declaration uses 'sorry'` warnings, one
per remaining theorem, and no errors.

**Signatures.** I copied the file to a scratch file with `#check @name` for all 24 declarations and
elaborated it once. Each printed type equals its entry in the recorded signatures, and
`rankEquality_of_jointStatements_of_uniformPrimeCount` still has `hA`, `hS`, `hP` and `[E.IsElliptic]`.
Nothing lost a binder. The only change is the deleted declaration, 25 → 24. Every Lean name occurs
backticked in the README, and the deleted name occurs nowhere.

**Dependency check** (output):

    depcheck: 52 roadmaps, 177 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The new ArithmeticStatisticsPartVI edge was already counted through
the supplier contracts, and that roadmap is on main.

**Section check** (output):

    sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Other checks.**
- I ran the worker's sign check (`depgraph.sign_problems`) on the new README, both against the old one
  and as a whole. It reported nothing, so every Check-only id carries its own sign or follows its
  roadmap's name.
- I ran `additions.package_problems` with the accepted plan. It reported nothing. `additions.json` and
  plan `gaps` are unchanged.
- The scratch package gate passed with every count at 0 (`… depcheck=0 gaps=0 … OK`). It skipped the
  section check, which is not available in the scratch checkout.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Check, `τ = 0` | 11a1, any `z₀` | strip `0 < Re s < 1` is junk `0`, so `F ≡ 0`, against `L(2) > 0`: no pair | (V_0) vacuous for every `n`, `z₀` | "at every `z₀`" |
| 1.2 Check, `τ = 3/2` | 11a1, `z₀ = 1`; `z₀` a zero of `L` | `σ_a = 3/2 ≤ τ`; `F = L` on convex `U`; `L(1) ≈ 0.2538` gives order `0`; at a zero the order is `> 0` | "`n = 0` only" true at `z₀ = 1` only | point named |
| 2.3 singular `W` | `y² = x³ + x²` over `ℚ_p`, `u = 1`, `u = 1/p` | `c₄ = 16` (unit) vs `16p⁴`: `1 ∓ X` vs `1` | depends on the choice | sentence added |
| 2.3 sentence, "every theorem … takes `W` elliptic" | 2.4 (a) (`[W.IsElliptic]`), 2.4 (b)–(d), 6.3 | binders `[W.IsElliptic]` / `[E.IsElliptic]` in each | true; 2.4 (a)'s remark on singular `W` is a route note | none |
| Summary, "in general only in analytic rank ≤ 1" | 11a1, 37a1; 389a1; 5077a1 | GZK gives `0 = 0`, `1 = 1`; `2 = 2` and `3 = 3` hold curve by curve | true after the change; false before for single curves | reworded |
| 6.3 Check | 389a1, 5077a1 | as above | "no general theorem" is true | reworded |
| 2.1 reason sentence | EPMP §3.2 text; OAI26lib `localFactor` | §3.2: `∏' 𝔭` over `HeightOneSpectrum`; library: `Nat.Primes` with `Padic p` | true | sentence replaced |
| 4.1 reason sentence | OAI26lib `Effective`; RHSC §9.9 | `σ = 1/2`, `(1 + x)²`, `x ≥ 0`; §9.9 `O(y^σ log² y)` for large `y` | true at `σ = 1/2` only, as stated | sentence replaced |
| 6.3 (c) docstring | `hP` false | joint statements are hypotheses, so (c) is vacuous only if they fail; nothing is discharged | true | docstring restated |
| Conventions, joint statements | 1.2, 3.2, 4.1 (no joint statement); 6.3 | the first three carry none; 6.3 carries both as hypotheses | new wording true, old overclaimed | reworded |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 2.2, 5.2, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes, main | yes | Checks: 11a1 value ≈ 0.2538419 at order 0; 37a1 order 1 |
| 2.3, 6.3 | EllipticCurvePeriodsAndModularParametrizations, worked examples `389.a1`, `5077.a1` | yes, main (`## Worked examples`) | yes | ranks and orders 2 and 3 |
| 2.4, 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes, main (a `####` unit of Layer 4) | yes | analytic rank 0 or 1 gives the same algebraic rank over `ℚ` |
| 2.1, 3.2 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | local polynomial at every prime; completion-to-`ℚ_p` transport |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes, main | yes | `Re s > 3/2` |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes | entire completed function, sign `±1` |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes, main | yes | `F_E`, trivial character, integer coefficients |
| 3.2 | EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*) | yes, main | yes | attached newform with `A_n(F) = a_n(E)` |

## For the maintainer

- **Lean name removed.** `TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves.rankEquality_of_jointStatements`
  is no longer declared. The package is not on main and no roadmap cites the name. The plan's name for
  6.3 was already a different one.
- **Possible move of 2.1.** Pass a notes that maintainers may prefer 2.1 as a supplier addition,
  EllipticCurvePeriodsAndModularParametrizations §3.8 at the end of its Layer 3. That roadmap is active
  on main, and the move would make no cycle. I kept the accepted plan's placement and stated the reason
  in place. Moving it is a scope decision for a maintainer.
- **Ownership.** No new construction was added. The overlaps report lists no open pull request that
  changes or cites this roadmap, so ownership against open pull requests needed no new check.
- **Untrusted text.** Nothing suspicious was found in the reviews or in the sources read.
