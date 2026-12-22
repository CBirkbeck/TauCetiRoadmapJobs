# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~6

This round answers REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~5: findings F01 and F02 (its tables
call them R01 and R02) and one small correction, C01.

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged, because no source citation changed.

The package is at the design stage, so it has no `Suggested.lean`. No elaboration and no `#check`
comparison were run.

## F01 (P2) — disputed

Re-raised from F02 of round 5. The review asks this round to write `additions.json` and the two units under
`additions/`. This lane cannot write those files, and the units are already complete. The answer is the same
as in round 5, with fresh evidence:

- **The lane cannot write the files.**
  - This brief lets the job edit only the design README, `plan.json` and `sources.toml`.
  - In the worker, `board.writes_package(job)` is true only for a package job, a `PKG` fix or a board red-team
    fix. For this job it is false. So `board.allowed_paths` gives no `additions.json` and no `additions/` path,
    and a submission that wrote them would be refused.
  - This brief also lists the two statements as "the statements the design planned for suppliers", each with
    the id it will take (§2.26 after §2.25, §E.8 after §E.7). That is the design-stage form of an addition.
- **The units are complete.**
  - Each `gaps[].detail` of `plan.json` holds the full unit after "Unit, as the package writes it into the
    supplier:". The README contracts hold the same text, with its prerequisites and Checks.
- **Fresh simulation** against content main `ce5ae0f`. The units were cut from `detail` into a scratch package
  with its `additions.json`.
  - `additions.package_problems` gives `[]` and `apply_package` gives `[]`. `supplier_addition` gives `[]` for
    both suppliers.
  - The units land as `### 2.26 Universe invariance of sheaf cohomology`, after §2.25 (line 6669) and before
    Layer 2's `### Examples`.
  - They land as `### E.8 Abelian varieties in Jacobians of curves`, after §E.7 (line 1040) and before
    Layer E's `### Examples`.
- **Neither statement exists anywhere else.**
  - SchemeAndStackFoundations on main has two universe changes: the fppf lift of §2.9a and the pro-étale
    comparison of §2.10, which it proves fully faithful. Neither compares `Sheaf.H` of a small-étale sheaf
    with that of its lift.
  - A search of every open roadmap pull request for "universe invariance", "next universe", `uliftFunctor`
    and `H_ulift` found no such comparison.
  - The three open pull requests that add a §2.26 to SchemeAndStackFoundations add other subjects (C01).
  - No roadmap has a JacobianChallenge §E.8.
- **The ids are cited.** §2.26 appears in §10.2 (b), the Layer 10 Dependencies, Scope and the contracts. §E.8
  appears in the §5.2 route, the Layer 5 Dependencies, Scope and the contracts. The Needs lines keep the title
  form, because the section gate refuses an id that main lacks (tested in round 5).
- **For the maintainer.** The review asks that the maintainer decide which stage writes the units. That is
  outside this package, and is repeated under the notes below. The intended statements are unchanged, and
  the review's own boundary tests pass for both.

## F02 (P2) — applied differently

Old: §6.3 (i) was a "Prove" item of this roadmap: outside number fields, a dual test by `Q` is membership in
the span of `Q`. New: a sentence before "Prove" takes this from Mathlib
`Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, read through ArithmeticTensorPricesPartII §8.4
(every element is short), and says it is "not a target". The old (ii) and (iii) remain, as (i) and (ii).

Why this differs from the suggested repairs:

- **Keeping ownership here and having PlanarPricesInPositiveCharacteristic cite it does not fit.**
  - That roadmap's `## Downstream consumers` says its 6.3 "provides … the planar input `(P′)_p` of
    DivisorClassesOnSurfacesOverFiniteFields". So it puts itself upstream of this roadmap.
  - It is also not among this design's permitted suppliers.
  - So no citation in either direction is available between the two now.
- **Mathlib is an earlier owner both can cite.**
  - Mathlib/LinearAlgebra/Dual/Lemmas.lean:443 states: for a subspace `W` of a vector space `V` over a field,
    and `v ∈ V`, every functional in the dual annihilator of `W` kills `v` iff `v ∈ W`.
  - Take `W = span Q` in `K^X`. For finite `X`, the vectors `f` on `X` are exactly the functionals on `K^X`.
  - ArithmeticTensorPricesPartII §8.4 makes every element of a field that is not a number field `c`-short.
  - So the comparison is that lemma under the definition, and neither roadmap needs to own it.
- **This roadmap's own comparisons stay, as the review asks.** These are the covering law of the filed
  `(P_L)` against "asymptotically below", including the `m = 0` case, and the laws of `(P_L)` against those of
  a dual-test price.

The same pattern was repaired in every place:

- the §6.3 Needs line, which gains the Mathlib lemma;
- the Layer 6 Dependencies;
- a Scope bullet: the description comes from Mathlib through ArithmeticTensorPricesPartII §8.4, and §6.3 uses
  it but does not state it;
- a new bullet in the Mathlib contract;
- the ArithmeticTensorPricesPartII contract, which now names short elements;
- `plan.json` 6.3: statement, prerequisite `mathlib:Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`,
  the text of test `dualTestIsSpan`, and the supplier entry.

The internal reference "By (iii)" became "By (ii)". No other section cites the item labels of §6.3.

## Small corrections

- **C01 — applied.** §10.2 (b) and the Layer 10 Dependencies now give the title "universe invariance of
  sheaf cohomology" beside §2.26. Scope and the contracts already gave it. So a renumbering at the merge
  cannot silently point §10.2 at another construction. No Needs line names the number. The plan's 10.2
  statement carries the title too.
  - The colliding pull requests are #7673 (ℓ-adic Kummer sequence), #7685 (étale direct images along
    integral morphisms) and, new since the review, #7710 (the two-lattice sequence).
  - The second and later of these to merge renumber their additions. None of them is a dependency.

## Checks run

**Dependency gate:** no UPWARD and no CYCLE line.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 72 roadmaps, 282 edges, 0 problem(s)
```

**Section gate:** no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against ce5ae0f4a2ec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- `validate_plan` gives `[]`. The design summary is "10 layers, 42 targets, 69 tests, 2 gaps (2 for
  suppliers)".
- The plan has no cycles, and its section ids match the README.
- The forward references are unchanged: 2.2 → 2.4, 2.3 → 2.4 and 3.1 → 3.5.
- `plan.json` round-trips with `indent=1`, unescaped Unicode and a final newline.
- No added line is longer than 110 characters. The added text holds no `$`, no HTML comment, no gap wording
  and no line locator.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, at the head of #6991 | yes | every element of a field that is not a number field is `c`-short; dual tests, words, asymptotic spanning, "asymptotically below", live sets and the laws of a dual-test price; (d) is not used |
| 6.3 | SpectralPointsOfPlacedTensors §§1.1, 1.2 and 1.3 | yes, at the head of #6836 | yes | unchanged: grouping along maps (1.1), labels and wires (1.2), placed tensors (1.3) |
| 6.3 | Mathlib `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` | yes, Mathlib/LinearAlgebra/Dual/Lemmas.lean:443 at the pin | yes | over a field, any vector space and subspace; no finiteness needed |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, main line 4650 | yes | unchanged |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, main line 1832 | yes | unchanged |
| 10.2 | SchemeAndStackFoundations §2.26 (planned addition) | planned; simulated at main `ce5ae0f` | as planned | F01; the title now stands beside the id |

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| span form of a dual test | `𝔽₂²`, `Q = {e₁}` | annihilators `f = (0, a)`; `⟨e₂*, e₁⟩ = 0`, `⟨e₂*, e₂⟩ = 1` | `e₁` passes and lies in the span; `e₂` fails and does not | Check kept |
| same, `Q = ∅` | `𝔽₃²` | every `f` annihilates `∅`, so `t` passes iff `⟨f, t⟩ = 0` for all `f`, i.e. `t = 0`; and `span ∅ = {0}` | agrees | none |
| same, entropy `b < 0` | `b = −1` | `2^b = 1/2`, so `Q = ∅` and only `t = 0` is dual-tested | agrees | none |
| same, `X = ∅` | any `K` | `K^∅ = 0`, `t = 0 ∈ span Q`; the test passes | agrees | none |
| same, infinite field of characteristic `p` | `𝔽₂(s)`, `Q = {(1, s)}` | annihilators are `g·(s, 1)`; `⟨(s,1),(s,s²)⟩ = 2s² = 0` and `(s, s²) = s·(1, s)`; `⟨(s,1),(1,0)⟩ = s ≠ 0` and `(1, 0) ∉ span` | agrees | none |
| same over a number field (excluded) | `ℚ`, `c = 1`, `Q = {(1, 5)}`, `t = (1, 0)` | 1-short = integers of absolute value ≤ 2; `f₁ + 5f₂ = 0` forces `f = 0` | `t` passes but `t ∉ span`; the reading needs "not a number field", as stated | none |
| (i), was (ii), `m = 0` | `z` a restriction of `s` | packet `(1, z)`, one word at each `n`, `1 ≤ 2^(εn)` | covering at `m = 0` is automatic | none |
| (ii), was (iii) | `π = 0` | `π(0) = 0`, `0 ≥ 0`, `0 = 0 + 0`, `0 ≤ 0`, covering `0 ≤ 0`; `d_π = 0` | a dual-test price; it fails the wire law of `(P_L)` at `a ≠ b` (`0 ≠ ‖a − b‖`) | Check kept |
| 10.2 (b) | wording only | — | statement unchanged | title beside the id |

## Notes for the maintainer

- **F01.** A human should decide which stage writes the supplier units. The board lets only package jobs, `PKG`
  fixes and board red-team fixes write them, but the review requires them at the design stage. The units are
  ready in `plan.json` `gaps[].detail` and in the README contracts. Both still apply cleanly to main `ce5ae0f`.
- **PlanarPricesInPositiveCharacteristic.** It is the open pull request #7654, not in the board's merge order,
  and not a permitted supplier here.
  - Its §1.1 states the dual-test/span comparison, which is also Mathlib's lemma under the definition of
    ArithmeticTensorPricesPartII §8.4.
  - Its §4.3 states `(P_L)_p` as a theorem, and its downstream consumers name this roadmap for `(P′)_p`.
  - This design keeps `(P_L)` and `(P′)_p` as named inputs, as filed. It cites neither section, because that
    roadmap is not a permitted supplier.
- **C01.** The overlaps tool lists SchemeAndStackFoundations §2.26 under "only an open revision defines"
  (#7673, #7685, #7710). That is a false positive for this planned addition. Do not name those pull requests as
  dependencies.
- **No names changed** that another roadmap cites.

## Beyond the filed text

- A Mathlib supplier contract for `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, and a Scope bullet
  that leaves the span form of a dual test to Mathlib through ArithmeticTensorPricesPartII §8.4.
- "Short elements" in the ArithmeticTensorPricesPartII contract.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| 4(d) | §6.3 | same: `(P_L)`, its packets, its covering law and its status as a named input are unchanged. The filed parenthesis, that the library's test is a span test outside number fields, is now cited from Mathlib and ArithmeticTensorPricesPartII §8.4. It was proved here before. |
| 2 | §10.2 | reworded: the title of the planned SchemeAndStackFoundations §2.26 stands beside its id; the statement is unchanged |
