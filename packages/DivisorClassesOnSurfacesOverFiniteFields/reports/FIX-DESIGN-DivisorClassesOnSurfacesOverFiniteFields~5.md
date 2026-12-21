# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~5

This round answers REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~4: findings F01–F05 (its tables call them
R01–R05) and one small correction, C01.

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged: the GS20 entry already covers its §2, and the OAI26TCD entry already covers
Corollary 14.1 with its proof.

The package is at the design stage, so there is no `Suggested.lean`. No elaboration and no `#check` comparison
were run.

## F01 (P2) — applied

§5.3, old: any nonzero `ω`, and "`vol` does not depend on `ω`". New: (a) and (b) hold for pairs `(U, ω)`
with `ω` generating `det ω_𝒜` over `U` (GS20, §2), shrinking `U` if needed. `vol` is independent of `ω`
only among such forms. The route gains the step "measure `1` on `U`" (GS20, Proposition 4.2). New Check:
`𝔸¹`, `ω₀`/`tω₀`, `𝔾_m`.

## F02 (P2) — disputed

The review asks this round to write `additions.json` and the two units under `additions/`, and to put the
exact ids on the Needs lines. No edit of this lane can do either.

- **This lane cannot write the unit files.**
  - Its deliverables are the design README, `plan.json` and `sources.toml`.
  - In the worker, `board.writes_package(job)` is true only for a package job, a `PKG` fix or a board red-team
    fix. For this job it is false.
  - So `board.allowed_paths` gives no `additions.json` and no `additions/` path, and the submission would be
    refused.
- **The units are complete.**
  - Each `gaps[].detail` of `plan.json` holds the full unit after "Unit, as the package writes it into the
    supplier:". The README contracts hold the same text.
- **Fresh simulation** (scratch package; units cut from `detail`; against content main `75ec326`):
  - `additions.package_problems` gives `[]`, `apply_package` gives `[]`, and `supplier_addition` gives `[]`
    for both suppliers.
  - The units land as `### 2.26 Universe invariance of sheaf cohomology`, after §2.25 (SchemeAndStackFoundations
    README line 6669) and before `### Examples` of Layer 2.
  - They land as `### E.8 Abelian varieties in Jacobians of curves`, after §E.7 (JacobianChallenge README line
    1040) and before `### Examples` of Layer E.
- **Exact ids on the Needs lines are refused now.**
  - A scratch copy with `JacobianChallenge §§E.3 and E.8` on the §5.2 Needs line and
    `SchemeAndStackFoundations §2.26` on the §10.2 Needs line gave:
    `UNRESOLVED: …README.md:893: JacobianChallenge §E.8: not in the README`,
    `UNRESOLVED: …README.md:1422: SchemeAndStackFoundations §2.26: not in the README`, and
    `sections: 2 finding(s)`.
  - So the Needs lines keep the title form. The § ids stand in the routes, the Dependencies, Scope and the
    contracts.
- **Precedent.** Board commit `acc96e207` ("REV-DESIGN-LanglandsParametersAndPacketsDictionary~2
  (accepted)") is an accepted design. It holds no `additions.json` and cites `ReductiveGroups §9D.10`, its
  planned addition, on a Needs line. Its unit files came with its package.

## F03 (P2) — applied

New §3.3 (c), given SurfaceTate(p): for every smooth projective `X` over a finite field and every root of
unity `ζ`, Frob is semisimple on the generalized `ζ`-eigenspace of `HQ(X)`, which lies in the span of
divisor classes over `k_n`. Route: §2.1 (b) over `k_n`, then `T^n − 1` separable. Adds §2.1 to Needs and
a nonsplit-quadric Check.

## F04 (P2) — applied

§6.3 now cites ArithmeticTensorPricesPartII §8.4 for dual-test prices (objects, words, dual tests,
asymptotic order, laws). It proves: (i) dual tests are spans; (ii) covering is that asymptotic order,
`m = 0` being automatic; (iii) its laws are exactly a dual-test price's. `(P_L)` stays a named input, as
filed, not inferred from §8.4 (d). Adds Needs, contract, Scope entry, `𝔽₂` Check.

## F05 (P2) — applied

§10.1 now states `proj_n` with its scalar and transition laws, the limit, and `pullZ` fixed by
`proj_n ∘ pullZ(f)`. Kummer packages gain the unit sheaf, the `ℓ`-th-power transition, coefficient maps by
unit pullback, the extension law of the `g_ij`, and `c₁` by its projections. §10.2 gains a route for (a).
Checks: `pullZ(id)` versus zero; `ζ ↦ ζ` versus `1`.

## Checks run

**Dependency gate:** no UPWARD and no CYCLE line. ArithmeticTensorPricesPartII is now the last supplier.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 274 edges, 0 problem(s)
```

**Section gate:** no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**
- `validate_plan` gives `[]`. The design summary is "10 layers, 42 targets, 69 tests, 2 gaps (2 for
  suppliers)".
- The plan has no cycles, and its ids match the README sections.
- Its forward references are unchanged: 2.2 → 2.4, 2.3 → 2.4 and 3.1 → 3.5.
- `plan.json` round-trips with `indent=1` and a final newline.
- `roadmaps resolve` lists only `JacobianChallenge §E.8`, the planned addition. It reports no Lean names.
- Every line added this round is at most 110 characters. The four longer lines (631, 811, 1346, 1545) were
  long before this round.
- The added text holds no `$`, no HTML comment, no gap wording and no line locator.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, at the head of #6991 (571f6d5) | yes | dual-test prices over any field and set of sites: short entries (all of them when the field is not a number field), dual tests, words, asymptotic spanning, "asymptotically below", and the laws `p ≥ 0`, `p(0) = 0`, additivity, monotonicity and the transaction law; (d) is characteristic 0 only and is not used |
| 6.3 | SpectralPointsOfPlacedTensors §§1.1, 1.2 and 1.3 | yes, at the head of #6836 (ccb2323) | yes | unchanged: grouping, wires, placed tensors |
| 3.3 | §2.1 (own) | yes | yes | (b): when `(C_ℚ)` holds, Frob is semisimple on the generalized 1-eigenspace, which equals the fixed space |
| 5.3 | GS20 §2 and Proposition 4.2 (source) | yes | yes | the condition that `ω` trivialize the dual of `det Lie` over `U`; the product over `v ∉ U` equals `µ(Lie(𝒪_𝔸))` |
| 10.1, 10.2 | OAI26CC, TateDivisorsSurface.lean (source) | yes | yes | `Adic.smul`, `compat`, `limit`, `pullZ_proj`; `Kummer.transition`, `canonical`, `picIso_cl`, `c1_proj` |

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| 5.3, old: `vol` independent of every `ω` | `E₀ ⊗ 𝔽_q(t)`, `U = 𝔸¹`; `ω₀` and `tω₀` | `vol = N₀` against `qN₀`; at `q = 2`, `a = 1`, `N₀ = 2`: 2 against 4; right side of (b) = 2 | false | F01 |
| 5.3 (b), `(U, ω₀)`, `U = 𝔸¹` | `µ_∞(A(K_∞)) = N₀/q`; `µ(Lie(𝔸)/Lie(K)) = q^(−1)` | `vol = N₀`; `1·q·P_∞(q^(−1)) = q·N₀/q = N₀` | holds | Check |
| 5.3, independence on a fixed `U` | `U = 𝔾_m`, `f = t` | `|t|_0 = q^(−1)`, `|t|_∞ = q`; both forms give `N₀²/q = q·(N₀/q)²` | holds | Check |
| 5.3 (b), `U = B = ℙ¹` | constant curve, `ω₀` | `vol = 1/q^(−1) = q = 1·q^1·1` | holds | none |
| 5.3 (b), `A = 0` | `g = 0`, `ω = 1`, `Lie = 0` | `vol = 1`; right side `1·q⁰·1 = 1` | holds | none |
| 3.3 (c) | nonsplit quadric, `n = 2` | `F = [[0,1],[1,0]]`, eigenvalues `±1`, `F² = I`; `W = ℚ_ℓ²` spanned by the rulings over `𝔽_(q²)` | holds | Check |
| 3.3 (c), span over `k` | same | `(1, −1) ∉ ℚ_ℓ·(1, 1)` | false over `k`, so stated over `k_n` | Check |
| 3.3 (c), separability step | Jordan block `J` at `ζ = −1` | `J² = [[1, −2], [0, 1]] ≠ I`, since `nζ^(n−1) = −2 ≠ 0` in characteristic 0 | `F^n = 1` on `W` excludes Jordan blocks | none |
| 3.3 (c), degenerate | `X = Spec k`; `X = ℙ¹` | `HQ = 0`; `HQ = ℚ_ℓ`, `F = 1`, spanned by `cl(O(1))`; for `ζ ≠ 1` the eigenspace is 0 | holds | none |
| 6.3 (i) | `𝔽₂²`, `Q = {e₁}`; `Q = ∅` | `e₁` passes; `e₂` fails at `e₂*`; with `Q = ∅` only `t = 0` passes, and `span ∅ = 0` | holds | Check |
| 6.3 (i), number field (excluded) | `ℚ`, precision `c`, `X = {1, 2}`, `Q = {(1, 2^(c+1))}`, `t = e₁` | the only short annihilator is `f = 0`, so `t` passes while `t ∉ span Q` | fails over `ℚ`, which is why (i) asks for "not a number field" | none |
| 6.3 (ii), `m = 0` | `z ≤ s`, any `V` | packet `(1, z)`; one word at each `n`; `1 ≤ 2^(εn)` | automatic | route |
| 6.3 (iii) | `π = 0` | all four laws hold, and `d = 0`; fails `(P_L)`'s wire law at `a ≠ b` | a dual-test price, not `(P_L)` | none (kept Check) |
| 10.1, projection law | `pullZ(id)` on `ℤ_ℓ` | zero sends `1 ↦ 0`, but `proj_n(1) = 1 mod ℓⁿ ≠ 0` | the zero map is excluded | Check |
| 10.1, unit pullback | `ζ` a primitive `ℓ²`-th root of unity in `k̄`, along the identity | canonical: `ζ ↦ ζ`; trivial: `ζ ↦ 1` | the trivial map is excluded | Check |
| 10.1, scalar law | `a = ℓⁿ` | `proj_n(ℓⁿx) = 0`, so level `n` is killed by `ℓⁿ` | consistent | none |
| 10.1, `n = 0` | `F₀` | kernel of `ℓ⁰ = 1`, so `F₀ = 0`; `proj_0 = 0` | consistent | none (kept Check) |

## Notes for the maintainer

- **New supplier.** ArithmeticTensorPricesPartII §8.4 (open pull request #6991, before this roadmap in
  ORDER.txt) is now a supplier of §6.3. The dependency gate places this roadmap after it.
- **C01, applied with no edit.** The §10.2 Needs line already cites "SchemeAndStackFoundations Layer 2 (its
  section on universe invariance of sheaf cohomology)", so no Needs line cites the number §2.26. Do not name
  #7673 or #7685 as dependencies.
  - The roadmaps tool `overlaps` lists §2.26 under "only an open revision defines". That is a false positive
    for this planned addition, which is still the next free id on main, after §2.25.
  - The second and later changes to merge renumber their own additions. Here the § id stands in §10.2 (b),
    the Layer 10 Dependencies, Scope, the contracts, and the plan's 10.2 prerequisite and gap.
- **F02.** Expect it to be raised again. The package stage writes the two units from `gaps[].detail`, and the
  Needs lines can then be sharpened to `JacobianChallenge §E.8` and `SchemeAndStackFoundations §2.26` once the
  units are on main.
- **No names changed.** No other roadmap cites a name of this one.

## Beyond the filed text

- §3.3 (c): the clause that the `ζ`-eigenspace lies in the span over `k_n`; the quadric Check.
- §5.3: the `(U, ω)` condition, the GS20, Proposition 4.2 step and the `𝔸¹`/`𝔾_m` Check. §5.3 itself is beyond
  the filing.
- §6.3: statements (i)–(iii), their route, the `𝔽₂` Check, the ArithmeticTensorPricesPartII §8.4 contract and
  the Scope entry.
- §10.1–10.2: the two package Checks and the route of §10.2 (a).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (d)–(e) (adic and Kummer packages) | §10.1, with §10.2 (a) | reworded: the scalar, compatibility, limit and pullback equations, the unit sheaf, the transition and unit-pullback laws, the extension law and the projections of `c₁` are now carried (F05) |
| §4 (d) (`(P_L)`) | §6.3 | reworded: `(P_L)` as filed and still a named input; the generic objects and laws are cited from ArithmeticTensorPricesPartII §8.4, and its char-`p` form is proved equivalent (F04) |
| §14 (c) (one-cycles; semisimplicity at roots of unity; Br and Artin–Tate) | §3.4; §3.3 (c); §§2.2–2.3 | reworded: semisimplicity at roots of unity added as §3.3 (c) (F03); the rest is unchanged |
