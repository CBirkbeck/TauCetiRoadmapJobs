# FIX-PKG-ResolutionInPositiveCharacteristicPartIV~2

Repair of the review REV-PKG-ResolutionInPositiveCharacteristicPartIV (round 2, head 0fa5089): one
finding (F01, which the review's adversarial table also calls R01), four small corrections and two
format notes. Files changed: `packages/ResolutionInPositiveCharacteristicPartIV/README.md`,
`packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean` (one docstring),
`packages/ResolutionInPositiveCharacteristicPartIV/sources.toml` (the `locator` of OAI26lib).
`design/plan.json`, `additions.json`, `additions/` and `metadata.toml` are unchanged.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/F01 (P2) — applied

Change: in step 1 of the route of 3.5, `‖g(c_e)^p − f(c_e)^p‖ = ‖g(c_e) − f(c_e)‖^p ≤ δ^p·‖c_e‖^p`
→ `‖g(c_e)^p − f(c_e)^p‖ ≤ ‖g(c_e) − f(c_e)‖^p ≤ δ^p·‖c_e‖^p`, with the reason: `p = 0` in `A`
makes the difference `(g(c_e) − f(c_e))^p`, and the norm of `A` is only submultiplicative.

Evidence: the review's instance is right. With `E = 𝔽_p((t))`, `‖t‖ = 1/2`, `A = E[ε]/(ε²)` normed by
`max(‖a‖, ‖b‖)`, `f` the inclusion and `g = id + ε·t·d/dt`: `g` is a ring map, since `ε² = 0` gives
`g(xy) = g(x)g(y)`. It is contractive, since `t·d/dt` multiplies the coefficient of `t^n` by `n` and
so does not raise the norm. At `c = t`: `g(t) − f(t) = εt`, of norm `1/2`, so the right side is
`2^(−p)`. The left side is `‖(εt)^p‖ = ‖0‖ = 0`. The rest of step 1 uses only the upper bound:
`‖g(y) − f(y)‖ ≤ max(δ^p, r)·max_e ‖c_e^p x^e‖ ≤ max(δ^p, r)·a·‖y‖`. Here `‖c_e^p x^e‖ = ‖c_e‖^p‖x^e‖`
holds in the field `E`. So `δ ≤ a·max(δ^p, r)`, and then `δ ≤ a·r` as before. Statement 3.5(a) is
unchanged.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/C01 (small correction) — applied

Change: 6.1(c) "so a potent arc from `E` into `E` gives `E` a potent extension" → "so, for
ultrametric `E`, a potent arc from `E` into `E` gives `E` a potent extension".

Evidence: the definition asks for an ultrametric `Ω`, and the route takes `Ω = E`. For ultrametric
`E`, `Ω = E` is in the universe of `E`, is a normed `E`-algebra, specialises its own polynomial norms
(`y = z`) and carries the arc. Nothing is lost by the restriction. Suppose `E` is archimedean. Bounded
coefficient maps of a ring map `E → E[[T]]` extend continuously to the completion, `ℝ` or `ℂ`, where
the arc is constant on the dense subfield `ℚ` or `ℚ(i)`. So every higher coefficient vanishes, and
the unrestricted clause held only vacuously. 6.1(c) has no Lean counterpart.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/C02 (small correction) — applied

Change: the OAI26lib `locator` in `sources.toml` now lists the files that `## References` lists. It
gains `NA/ContractiveHom/Metric`, `FR/NormedLift` and the import closure of
`RES/Graded/AffineResolution.lean`, and loses `FR/Field`, `NA/SphericalCompleteness` and
`RES/Simultaneous/CappedMotion/Abhyankar.lean`. The Conventions define the short name RES, and the
References name the AffineResolution closure.

Evidence: the README cites seven declarations of `FR/NormedLift.lean` (3.5) and `NA/ContractiveHom/Metric.lean` (2.2). A
script listed every `<dir>/<file>.lean` the README names. No section cites `FR/Field`,
`NA/SphericalCompleteness` or the Abhyankar file. Pattern: the statuses of 9.1 and 9.2 cite
`RES/Graded/AffineResolution.lean`, but RES was not among the Conventions' short names (the filed
Notation defines it as `lean/OAI/AlgebraicGeometry/Resolution`). It is now defined there and listed in
the References.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/C03 (small correction) — applied

Change: Scope and ownership, "DerivedDeRhamCohomology Layer 0 (its section on p-bases of local
rings)" → "DerivedDeRhamCohomology Layer 0, in the section on p-bases of local rings that
ResolutionInPositiveCharacteristicPartV adds at the end of that layer".

Evidence: on content main, DerivedDeRhamCohomology Layer 0 runs §§0.18–0.24 and 0.26. Its §0.23 is on
p-bases of fields, and no section there treats p-bases of local rings. At the head of the open pull
request of ResolutionInPositiveCharacteristicPartV (7146d9a), §0.27 ("p-bases of local rings and
regularity over a perfect field") defines p-independent, p-spanning and p-basis families of every
commutative ring in which `p = 0`. No id is written, so the citation does not depend on that number.
The sentence stays in prose: no `*Needs:*` line cites it.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/C04 (small correction) — not actionable in this package: the renumbering falls to whichever adder of PadicFunctionalAnalysis §1.5 merges second, and this package's unit must keep 1.5, the next free id of that layer on main

Change: none.

Evidence: PadicFunctionalAnalysis Layer 1 on main ends with `### 1.4 Finite Banach modules` (followed
by `## Layer 2`). So the rule on additions gives the unit the id 1.5, and the worker's check refuses
any other id. The overlap report lists the same id from the open pull requests of
ArithmeticTensorProductFormulaPartIII and ActivationOfProjectedProductsPartIII and from their board
packages. Which one renumbers is settled by the merge order, at the port.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/N01 (format note) — disputed

Change: none. The `*Needs:*` line of 8.2 keeps "PadicFunctionalAnalysis Layer 1 (its section on the
shear form of orthogonalisation, which this roadmap adds)". The route and Dependencies keep
PadicFunctionalAnalysis §1.5.

Evidence: I tested the id form on a scratch copy of the README, with only that `*Needs:*` item
replaced by `PadicFunctionalAnalysis §1.5`. The section check then gives
`UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/README.md:1574: PadicFunctionalAnalysis §1.5: not in the README`
and `sections: 1 finding(s)`, which blocks. The check reads suppliers on main without the package's
additions. The README as it stands gives 0 findings. The Conventions already say that `*Needs:*`
lines cite the added section by its layer and title. The id form belongs at the port, once the unit
is in the supplier.

## REV-PKG-ResolutionInPositiveCharacteristicPartIV/N02 (format note) — applied differently

Change: the docstring of `IsAdditivePolynomial` in `Suggested.lean` now says that this exponent
condition is what AdditivePolynomialsAndWoundUnipotentGroups §1.1 calls a p-polynomial. That roadmap
keeps "additive" for `P(x + y) = P(x) + P(y)`, and for a prime `p` with `p = 0` in the ring the two
notions agree. The name is unchanged.

Evidence: on main, AdditivePolynomialsAndWoundUnipotentGroups `### 1.1 The additive identity`
defines additive by the identity. It proves "additive ⇔ p-polynomial when `p = 0` in `R`", and its
`Suggested.lean` has `IsAdditivePolynomial` (the identity) and `IsPPolynomial`. The namespaces
differ and the README's 4.1 already says it. Renaming would change a name that 4.1, 4.3 and the
OAI26lib locator (`RT/AdditivePolynomial.lean: IsAdditivePolynomial`) share. So the clarification
goes into the docstring.

## Pattern search

- F01: I grepped the README and the addition unit for norms of p-th powers (`^p‖ =`, `= ‖…‖^p`,
  `‖^(p`). The other equalities, at 3.1 (route (c)) and 3.2 (route step 2), are `‖y^p − z^p‖ =
  ‖y − z‖^p` in a normed field `F` of characteristic `p`. There the norm is multiplicative, so they
  are true and unchanged. In the routes of 3.5(c), (d), p-th powers in `A` and `B(A)` enter only
  through upper bounds.
- C01: "potent extension" occurs only in 6.1 (definition and (c)). No later section infers a potent
  extension from an arc into `E`.
- C03: the only mention of p-bases of rings outside 3.5(d) is the Scope sentence. The supplier
  contracts for DerivedDeRhamCohomology list only §0.23.

## Checks

Elaboration, from the content checkout, `lake env lean` on
`packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`: exit 0, seven warnings
`declaration uses 'sorry'` (lines 102, 137, 200, 255, 276, 302, 400; shifted by three from the
review's numbers by the longer docstring), no other message.

Signatures: only one docstring changed, and no binder. A scratch copy with `#check
@IsAdditivePolynomial` and `#check @IsAnisotropicPresentation` appended elaborates to
`ℕ → {R : Type u_1} → [CommRing R] → Polynomial R → Prop` and
`ℕ → {k : Type u_1} → [Field k] → {ι : Type u_2} → [Fintype ι] → (ι → Polynomial k) → Prop`. These
are the README's 4.1 statements, as before.

Dependency check (`gate --depcheck … --movable`):

    depcheck: 137 roadmaps, 679 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
    sections: 0 finding(s) against eceac5f44043 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Supplier citations of the changed sections. 3.5's `*Needs:*` cites no other roadmap. Its route
changed, and its Needs line did not.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes (main, `### 0.2 Hasse–Schmidt derivations`) | yes | infinite-order Hasse–Schmidt derivations, unchanged use |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes (head of its open pull request, `### 6.4 Polynomial norms and specialisation`) | yes | specialisation for an isometric embedding; the identity embedding specialises (take `a = ξ`), the first clause of 6.1(c) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.5 route step 1, new display | `A = E[ε]/(ε²)`, `g = id + ε·t·d/dt`, `c = t`; `A = E`, `g = f`; `p = 2`; `A = 0` | left `0`, right `2^(−p)`: `0 ≤ 2^(−p)`; field case: `0 ≤ 0`; `(u − v)² = u² − 2uv + v² = u² − v²` as `2 = 0`; zero ring: `0 ≤ 0` | `≤` holds in each case; the old `=` fails in the first | F01 |
| 3.5(a) after the change | `δ ≤ a·max(δ^p, r)`, `δ ≤ 1`, `aδ < 1` | if `δ^p ≥ r`, `δ ≤ aδ^p = (aδ)δ^(p−1) < δ` for `δ > 0`: impossible; so `δ ≤ ar` | conclusion unchanged | none |
| 6.1(c), new form | `E = 𝔽_p((t))` and any ring map `a : E → E⟦T⟧` that is a potent arc; `E = ℝ`; `E = ℚ(α) ⊆ ℂ`, `α` transcendental | ultrametric: `Ω = E` is ultrametric with `‖c·x‖ = ‖c‖·‖x‖`, and `y = z` gives `‖P(y)‖ = ‖P(z)‖` exactly; `ℝ`: a continuous ring map agreeing with the constant one on `ℚ` is constant, `a_m = 0`; `ℚ(α)`: bounded derivation extends to a continuous derivation of `ℂ`, zero on `ℝ` and at `i` (`2i·D(i) = 0`), so `D(α) = 0` | holds for ultrametric `E`; archimedean case vacuous | C01 |
| Scope sentence on p-bases of rings | main DerivedDeRhamCohomology Layer 0; head 7146d9a of ResolutionInPositiveCharacteristicPartV | main: §§0.18–0.24, 0.26, none on rings; head: §0.27 on families in a commutative ring with `p = 0` | pointer now true on both | C03 |
| `IsAdditivePolynomial` docstring | `X^p + X` over `𝔽_p`; `X^2` over `𝔽_3`; `p = 2`, `X^2 + X` over `ℤ/4` | exponents `{1, p}`: p-polynomial, additive; `(x + y)^2 − x^2 − y^2 = 2xy ≠ 0` in `𝔽_3`, exponent `2` not a power of `3`; over `ℤ/4`, `2 ≠ 0`: p-polynomial but `(x + y)^2 = x^2 + 2xy + y^2` not additive | agreement needs `p = 0`, as the docstring says | N02 |

## Beyond the filed text

- The reason given in the route of 3.5(a) (`p = 0` in `A`, submultiplicative norm).
- The short name RES in the Conventions (from the filed Notation), and the AffineResolution import
  closure in the References.
- The restriction of 6.1(c), a clause the package added beyond filed §4(a), to ultrametric `E`.
- The sentence on AdditivePolynomialsAndWoundUnipotentGroups §1.1 in the docstring of
  `IsAdditivePolynomial`.

## For the maintainer

- The overlap report lists PadicFunctionalAnalysis §1.5 under "ids this README cites that only an
  open revision defines" (the pull requests of ArithmeticTensorProductFormulaPartIII and
  ActivationOfProjectedProductsPartIII). That is the collision of C04, not a dependency of this
  roadmap: this package adds its own §1.5 (`additions/shear-orthogonalisation.md`). The second adder
  to merge renumbers its unit and its citations.
- No name that another roadmap cites changed. No Lean name changed.

## Filed text

| filed | where | carried |
|---|---|---|
| Preamble: notation (short names of files) | Conventions, "Reading the library" | reworded: RES now defined as in the filed Notation |
| Owned elsewhere | Scope and ownership | moved, as before; the pointer for p-bases of rings now names the section ResolutionInPositiveCharacteristicPartV adds to DerivedDeRhamCohomology Layer 0 |
| §4(a) | 6.1 | reworded, as before; the definitions are unchanged, and clause (c), which is not filed, is restricted to ultrametric `E` |
| §7 | 4.1 | reworded, as before; only the Lean docstring of `IsAdditivePolynomial` changed |
| Sources | References; `sources.toml` | reworded: the manifest locator lists the files the README cites |
