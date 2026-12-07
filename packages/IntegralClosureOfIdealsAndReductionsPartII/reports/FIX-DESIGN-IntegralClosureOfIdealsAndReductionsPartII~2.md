# FIX-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~2

Repair of the design (`packages/IntegralClosureOfIdealsAndReductionsPartII/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII
(four findings, two small corrections, two format notes, two questions for the author). Every finding
was checked against the source text and applied. The small corrections and format notes are applied too,
and both questions led to clarifications (see the maintainer notes).

## F01 (P1) — applied

Verified. §12.1 allows only discrete valuation rings, and none lies between `k` and `k`. So for `R = k`
and `I = 0` the only candidate is the empty family, which gives `R ≠ 0 = 0̄`. The same failure occurs for
`(ε)` in `k[ε]/(ε²)` and for `(x) × 0` in `k[x] × k`. The source makes the same slip at HS Theorem 10.2.2 (1)
(`huneke-swanson` line 8797 states it, line 8821 is the faulty step), and the errata do not correct it
(`huneke-swanson-errata` lines 349–357 cover only the proof of (3) and Propositions 10.2.3 and 10.2.5).

Change in §12.2 (a): "Every ideal of a Noetherian ring has…" → "Every ideal `I` … that lies in no minimal
prime `P` with `R/P` a field (no prime both minimal and maximal) has…, corrected here". The route now uses
the zero ideal only for `R/P` not a field (§7.1 (c)), and *Needs:* gains §7.1. A new Check gives the
counterexamples and shows the hypothesis is sharp.

Same pattern elsewhere:
- §12.2 (b): an empty generating set allowed `I = 0`, so "a nonzero ideal" is added.
- The second Check of §12.1 and the third Check of §12.4 now read "a domain that is not a field".
- `plan.json` 12.2: statement, hypotheses, locator and prerequisites updated, test `field_zero` added.
- The errata note in `sources.toml` now lists 10.2.2 (1).

## F02 (P2) — applied

Verified. With `I ⊆ Pᵢ` we have `vᵢ(I) = ∞`; for example `I = 0` in `k[x]` with `V = k[x]_(x)`. At
`n = 0`, clause (a) then needs a value for `0·∞`.

Change in §12.1: "each `vᵢ(I)` is a positive integer" → "a positive integer when `I ⊄ Pᵢ` (a member with
`IVᵢ = Vᵢ` could be omitted), and `∞` when `I ⊆ Pᵢ`". Clause (a) is now stated "for every `n ≥ 1`", and
`n = 0` reads `R = R`. The second Check notes `v(I) = ∞`. `plan.json` 12.1 has the same change.

Pattern check: the Summary, §12.3 and §12.10 (b) assume `I` in no minimal prime (or of positive height),
so there `vᵢ(I)` is finite. No other change was needed.

## F03 (P2) — applied

Verified against HS Proposition 4.8.2 (`huneke-swanson` lines 3884–3891). The finiteness claim covers
subrings of the integral closure in a finite extension, but the bound covers only the integral closure
of a domain in its own fraction field.

Change in §10.1 (b): "their number is at most…" → "for `R̄` itself their number is at most…". A new Check
gives the counterexample `ℤ_(5) ⊆ ℤ_(5)[i]`: two primes lie over `(5)` while `ℤ₅` is a domain. `plan.json`
10.1 states the bound for `R̄` and adds test `split_prime`.

## F04 (P2) — applied

Verified. `(x, 1 − x) = k[x]` has height `∞` under the Conventions. The pinned
`Ideal.height_le_spanFinrank` (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean:282`) carries
`(hI : I ≠ ⊤)` and needs a Noetherian ring.

Change in §12.5: "(then exactly `n`)" → "(then, in a Noetherian ring, exactly `n` when the ideal is
proper, by Krull's height theorem, Mathlib's `Ideal.height_le_spanFinrank`; the unit ideal has height
`∞`)". "In a Noetherian ring" is needed: in a rank-two valuation ring a principal maximal ideal has
height 2.

Pattern check: (a) and (b) hold for the unit ideal, which has no associated primes. §13.3 uses only
proper ideals.

## Small corrections and format notes

- **C01 (applied).** §7.5 (a) route: "by (c) of §7.3, a DVR centred on `m`…" → the base's §1.5 picks a
  minimal prime `P`; when `R/P` is not a field, §7.3 (d) gives `V` centred on `m`, and `r ∉ (I + mⁿ)V`
  once `n·v(m) > v(r)`; otherwise `R` is Artinian and `mⁿ = 0`.
- **C02 (applied).** §6.1 route: "a unit of `R`" → after clearing denominators, the leading coefficient
  (a product of the `tⱼ` and the `tⱼ − tᵢ`) has a monomial with coefficient `±1`, a unit of `A`. Taking
  that coefficient throughout gives an equation over `A` with leading coefficient `±1`. This is the
  source's step (`huneke-swanson` lines 1902–1906), where the source's `R` is our `A`. The reviewer's
  guess ("degree-zero part") does not match the source, so the text follows the source.
- **N01 (applied).** "Layer 13: multiplicity and integral closure" → "Layer 13: the multiplicity theorems
  of Rees and Böger", in the README and in `plan.json`.
- **N02 (applied).** "(Lipman, §5, Remark e); Temkin …)" → "(Lipman, §5, Remark (e); Temkin …)". Lipman
  labels it "e)" (`lipman-1969` line 513). The same locator is harmonised in `plan.json` 5.4 and in the
  `sources.toml` locator.

## Checks

Dependency check (output in full):

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

There is no UPWARD and no CYCLE line, and the supplier set is unchanged.

- **Citations.** `roadmaps resolve` on the edited README reports none unresolved and no Lean name
  missing. The earlier lead `Ring.IsJapanese.of_complete_local` is no longer listed; it is
  SchemeAndStackFoundations §0.20's target name, as the review noted.
- **Files.** `plan.json` parses as JSON, with the original formatting kept (indent 1, non-ASCII
  literal). It has 9 layers, 48 targets and 118 tests (116 + 2). `sources.toml` parses as TOML.
- **Lean.** The design stage has no `Suggested.lean`, so nothing was elaborated and the `#check`
  comparison does not apply.
- **Gate failures.** None were listed for this job.
- **Ownership.** No new object was introduced. Krull's theorem is cited from Mathlib, and every other
  addition uses this roadmap's own sections, so no ownership question arises. No other roadmap, on main
  or in an open pull request, cites this roadmap (`roadmaps grep`).

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §12.2 (a) with hypothesis | `R = k`, `I = 0`; `k[ε]/(ε²)`, `I = (ε)`; `k[x] × k`, `I = (x) × 0` | all excluded (`I ⊆ P`, `R/P = k`); no family works: empty gives `R ≠ (I)‾` | hypothesis exact | added |
| §12.2 (a) positive cases | `k[x]`, `I = 0`; `k[x] × k`, `I = (x) × k`; `k[x] × k[y]`, `I = (x) × 0` | `{k[x]_(x)}`; `{(P₁, k[x]_(x))}`, preimages `(xⁿ) × k = Iⁿ`; `{(P₁, k[x]_(x)), (P₂, k[y]_(y))}`, `((xⁿ) × k[y]) ∩ (k[x] × 0) = (xⁿ) × 0` | sets exist | none |
| §12.2 (a) sharpness Check | `I ⊆ P` minimal and maximal; `x ∈ ⋂_{Q≠P} Q ∖ P` (exists by prime avoidance; `x = 1` if `P` is the only minimal prime) | `φᵢ(x) = 0 ∈ IVᵢ` for all `i`; `Ī ⊆ P ∌ x` | no set exists | Check added |
| §12.2 (b) nonzero | `I = 0` with `d = 0`; `k[x]`, `I = (x)`; field, `I = (a)`, `a ≠ 0` | before: empty family, `R ≠ 0̄`; `{k[x]_(x)}`; `S̄ = R`, no prime over `a`, empty, `(Iⁿ)‾ = R` | `I ≠ 0` needed | added |
| §12.1 `vᵢ(I)` | `I = (x²)`, `V = k[x]_(x)`; `I = 0`, same `V`; `IV = V` | `2`; `∞`; member omissible, contradicting irredundancy | positive or `∞` | restated |
| §12.1 (a), `n ≥ 1` | `I = 0` in `k[x]`, `n = 1` | `x ∈ 0̄` iff `v(x) ≥ ∞` iff `x = 0` | true; `n = 0` is `R = R` | restated |
| §12.1 pairs | `k[x] × k[x]`, `I = (x) × (x)` | two pairs `(Pᵢ, k[x]_(x))`, `v₁(I) = v₂(I) = 1`; as bare rings of `k(x)` they would merge and lose `P₁` or `P₂` | pairs needed | added |
| §10.1 (b) bound | cusp; node; `ℤ_(5)` in `ℚ(i)` | `1 ≤ 1`; `2 ≤ 2`; `R̄ = ℤ_(5)`: `1 ≤ 1`, while `ℤ_(5)[i]` has `2 > 1` | bound for `R̄` only | restated, Check |
| §12.5 parameter ideal | `(x, y) ⊆ k[x, y]`; `(x, 1 − x)`; rank-two valuation ring, `m = (t)` | `2 = 2`; `∞ ≥ 2`, proper fails; `ht m = 2 > 1` (non-Noetherian) | "proper", "Noetherian" needed | restated |
| §12.5 (a) unit ideal | `(x, 1 − x)`, `n = 2` | `1 − x` is a unit modulo `(x)` hence modulo `((x)ᵐ)‾ = (xᵐ)`, so the colon is `(xᵐ)`; `R/R` has no associated primes | holds | none |
| §7.5 (a) route | `k[x, y]_(x, y)`, `I = (x)`, `r = y`; `k[x, y]/(xy)` local, `I = (x)`, `r = y`; `k[ε]/(ε²)`, `I = 0`, `r = 1` | monomial `v(x) = 2`, `v(y) = 1`: `v((x) + mⁿ) = 2 > 1` for `n ≥ 2`; mod `(x)`: `v(y) = 1 < n`; `R/P` field, `m² = 0`, `(0)‾ = (ε) ∌ 1` | route sound | rewritten |
| §6.1 route | `t₁, t₂`: `D = t₁t₂(t₂ − t₁) = t₁t₂² − t₁²t₂`; `A` over `𝔽₂`; zero ring | coefficient of `t₁t₂²` is `1`; `−1 = 1` is still a unit; trivial | coefficient `±1` exists | rewritten |
| §8.1 (c), extension case | `R = k[x] ⊆ S = k[x, y]`, `W = S ∖ (x, y)`, `T = k[x, y, z]`, `Q = (x, y, z)` | `3 + 0 = 2 + 1` (DF of `S_W` at `T_W`); subtraction: `(3 + 0) − (2 + 0) = (1 + 2) − (1 + 1)` | holds | restricted, route added |
| §12.5 (c), last clause | `R = k[x]`, `A = R/(x) = k`; `A = (k[x, y]/(y² − x³))_(x, y)` | `A` is universally catenary, so DF holds (`k`: trivially; cusp: f.g. over a field) | holds | added |
| N01 / N02 | heading; locator | — | form only | applied |

## For the maintainer

- **Question 1 (§8.1 (c), HS Lemma B.3.4).** Answered by an edit. Every use in the roadmap of "localizations
  of finitely generated domains satisfy the dimension formula" is an extension domain of `R`. Examples:
  the normalization in the §12.5 (a) route; `R[Jt]`; the HS proof of B.5.1 at `huneke-swanson` line 18723.
  For an extension domain, subtracting two dimension formulas of `R` proves it. The quotient case
  (`R/P`) I know only through Ratliff's theorem. So §8.1 (c) now states the extension case, with that
  route, and the general case moved to §12.5 (c), where it follows from (1) ⇔ (2). No statement of the
  roadmap was lost, and Layer 8 no longer depends on a later layer.
- **Question 2 (carrier of §12.1).** Answered by an edit. A set of Rees valuation rings is now a finite
  set of pairs `(Pᵢ, Vᵢ)`, with `Vᵢ` a valuation ring of `κ(Pᵢ)`; two pairs are equal when both entries
  are. The adversarial table shows why bare valuation rings would not do (`k[x] × k[x]`).
- **Source corrections.** The roadmap now corrects HS Theorem 10.2.2 (1) itself; the errata do not. The
  `huneke-swanson-errata` version note in `sources.toml` lists it.
- **Title change.** The Layer 13 heading changed at the design stage. No roadmap on main or in an open
  pull request cites this roadmap, so no anchor needs keeping.
- **Consequences elsewhere.** None. The Summary, which assumes `I` in no minimal prime, is unchanged.
- **Untrusted text.** None of the text read for this job contained instructions.
