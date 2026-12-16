# Repair report: FIX-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~4

Review settled: REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~3. It has 1 finding
(F01), 1 small correction (C01) and no format note. Files edited: `design/README.md` and
`design/plan.json`. `sources.toml` is unchanged, since the repair adds no source and no locator.
This is a design, so there is no `Suggested.lean` and the elaboration and `#check` pass does not
apply. The review's adversarial table calls the finding "R01". It is the same item as F01.

## F01 (P2) — applied

§1.3, second Check: "I_u² = −½(I² + IJ + JI + J²) = −1" → "I_u² = ½(I² + IJ + JI + J²) = −1".
plan.json: the §1.3 test that carries the same expression is changed the same way.

## Evidence for F01

- The finding is right. For u = (1/√2, 1/√2, 0), I_u = (I + J)/√2, so
  I_u² = ½(I + J)² = ½(I² + IJ + JI + J²). With IJ = K and JI = −K this is ½(−1 + 0 − 1) = −1.
  The old factor gave −½·(−2) = +1, so the chain was false at its first equality.
- Pattern search: there is one more expression of this shape, the second Check of §0.1, which
  gives (I + J)² = −2. That agrees with the corrected line. No other `I_u²`, `−½(` or `½(I` occurs
  in the README or plan.json.

## C01 (small correction) — applied

§4.6, the locator closing the definition: "SZ24, Definition 6.12, type I*_ν, which has L = 1" →
SZ24 has no scale parameter and no constant. Its potential 2ν·log r on a circle factor of length 1
(so that the bundle has degree 2ν) is the model here with L = (2π)^(−1/2) and
κ₀ = −(ν/π)·log 2π, by the rescaling of §4.8, Checks.

Evidence and the adversarial pass on the new sentence:

- SZ24 Definition 6.12 (SZ24 lines 2056–2061) defines I_k by the potential k·log r on S¹ × ℝ² ∖ K,
  with no constant and no circle length. It defines I*_k as a ℤ₂ quotient of I_(2k). The proof of
  Theorem 6.13 normalises the constant to zero (SZ24 line 2090). SZ24's Gibbons–Hawking normalisation
  is the one used here, with Θ of period 2π: its ALF potential (k + 1)/(2r) + c (Definition 6.8)
  and its ALH* potential bz on a torus of area 2π (Definition 6.16) both have flux 2π·(degree).
- The model here before the quotient: base (ℝ² ∖ B_R) × S¹ with θ₂ of period 2π, and
  V = κ₀ + (ν/π)·log r, so ∗dV = (ν/π)·dθ₁ ∧ dθ₂. The flux is (ν/π)·(2π)² = 2π·2ν.
- Rescale by L²: V' = V/L² in x' = L²(x, y, θ₂). For L² = 1/(2π): θ₂' has period 1, r' = r/(2π),
  and V' = 2πκ₀ + 2ν·log(2πr') = 2ν·log r' + (2πκ₀ + 2ν·log 2π). The constant vanishes exactly when
  κ₀ = −(ν/π)·log 2π. Flux in the new coordinates: 2ν·2π·1 = 2π·2ν, degree 2ν, the same as before.
- Negative control: at L = 1 the coefficient of log r is ν/π ≠ 2ν (for example ν = 1 gives
  0.318 against 2). With a circle of length 2π, SZ24's potential would have flux 2π·(4πν), not a
  multiple of 2π. So "L = 1" was wrong.
- Lower bound on R: with that κ₀, R > 2π·e^(π/ν). Then r' > e^(π/ν) and V' > 2ν·(π/ν) = 2π > 0,
  so SZ24's end is inside the range where the model is defined.
- Pattern search for other normalisations attributed to SZ24:
  - §4.4: SZ24 Definition 6.8(1) has V = c + (k + 1)/(2|x|), which is the README's formula.
  - §4.8 and its last Check: SZ24 Definition 6.16 fixes area 2π and V = bz (SZ24 lines 2100–2101), as
    the README says.
  - §4.9 cites the definitions without normalisations.
  - The Check of §4.6 that begins "For L = 1" is about the model here, not about SZ24, and stays.
  - plan.json's §4.6 locator does not repeat "L = 1", so it is unchanged.

## Checks

Dependency check:

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 147 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The counts are one higher than the review's (37, 146). The
index of open pull requests has grown since the review, and none of the new entries involves this
roadmap. `design/plan.json` still parses as JSON.

## Notes for the maintainer

- No Lean name, section id or supplier citation changed. Consumers of this roadmap are unaffected.
- The planned supplier addition is unchanged: RealSemisimpleLieGroups §5.8, quaternionic
  hyperbolic space, slug `quaternionic-hyperbolic-space`, still the next free id of that Layer 5.
- Ownership against open pull requests was not re-checked this round. The repair adds no object and
  no citation.
- The review's "For the human reviewers" item (the scope of the monopole moduli spaces in §7.3)
  asks for no change and none was made.
