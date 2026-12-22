# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~7

This round answers REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~6. That review has one finding, F01;
its adversarial table calls it R01. It has no small corrections and no format notes.

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged, because no citation changed.

The package is at the design stage and has no `Suggested.lean`, so no elaboration and no `#check` comparison
were run.

## F01 (P2) — applied

**What changed.** The Summary's "Divisors and one-cycles" headline said that one-dimensional cycles span the
invariants "in degree `2 dim X − 2`". It now says that when `X` has pure dimension `e ≥ 2`, one-dimensional
cycles span the invariants of `H^(2e−2)(X_{K^sep}, ℚ_ℓ(e − 1))`. A negative-control Check (`ℙ² ⊔ ℙ¹`) was
added to §3.4, with test `mixedDimension` in `plan.json` 3.4.

**Why the finding is right.**

- The Conventions allow smooth projective varieties that are not connected. They do not require the
  components to have equal dimension.
- Take `X = ℙ² ⊔ ℙ¹` over a finite field `k`, so `dim X = 2` and `2 dim X − 2 = 2`.
  - `H²(X_k̄, ℚ_ℓ(1)) = H²(ℙ²)(1) ⊕ H²(ℙ¹)(1) = ℚ_ℓ ⊕ ℚ_ℓ`. Frob acts trivially on both summands, so the
    fixed part is `ℚ_ℓ²`.
  - A curve of degree `d` in `ℙ²` has class `(d, 0)`.
  - The other one-dimensional cycle is the component `ℙ¹`. Its class lies in `H⁰(ℙ¹)(0)`, not in degree 2.
  - The vector `(0, 1)` is the class of a point of `ℙ¹`, which is a zero-cycle.
  - So in degree 2, one-cycles span only `ℚ_ℓ ⊕ 0`, which is smaller than `ℚ_ℓ²`.
- §3.4 already assumes pure dimension `e ≥ 2`, and so does `plan.json` 3.4. The source has the same
  hypothesis: OAI26TCD, Corollary 14.1, p. 74 (OAI26TCD line 3682: "projective Y of pure dimension e≥2").
  The filed §14(c) has it too. Only the Summary left it out.

**Same pattern elsewhere.** A search for "one-cycle", "one-dimensional", "2 dim", "2e" and "pure dimension"
across the README, `plan.json` and `sources.toml` found no other place with this gap.

- §2.1 (b): the pairing `V × V′` with `V′ = H^(2d−2)` is formed after reducing to `Y` geometrically
  connected of dimension `d`, so it is pure.
- §2.4: `Y` is "of pure dimension `d`".
- Layer 3's introduction, the Scope line on codimension ≥ 2, and the `plan.json` summary name only the topic.
  They state no degree.
- §3.4's statement, route and Needs are unchanged.

## Checks run

**Dependency gate:** no UPWARD and no CYCLE line.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 282 edges, 0 problem(s)
```

**Section gate:** no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against facbd496d8ba (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- `plan.json` round-trips with `indent=1`, unescaped Unicode and a final newline. It was checked before the
  edit and rewritten in the same form.
- The added text holds no `$`, no HTML comment, no gap wording and no line locator.

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| Summary, one-cycle clause (old: degree `2 dim X − 2`) | `ℙ² ⊔ ℙ¹` over `𝔽₂`, `ℓ = 3` | fixed `H²(1) = ℚ₃²`; one-cycle classes in degree 2 span `ℚ₃ ⊕ 0`; the class of `ℙ¹` lies in `H⁰` | false | pure dimension `e ≥ 2` added |
| Summary, one-cycle clause (new) | `ℙ² ⊔ ℙ²` | `H²(1)^F = ℚ_ℓ²`, the two line classes `(1,0)` and `(0,1)` | holds | none |
| same | `ℙ³`, `e = 3` | `H⁴(2) = ℚ_ℓ`, spanned by a line, which is `η` times a plane | holds | none |
| same | `e = 2`, a surface | degree `2e − 2 = 2`, twist `1`: the divisor clause | consistent with §3.3 (a) | none |
| same | `X = ∅` (pure of every dimension, by the Conventions) | both sides `0`; the empty span is `0` | holds | none |
| same | `X = ℙ²_(𝔽_(q²))` viewed over `𝔽_q`, `e = 2` | `H²(X_k̄)(1) = ℚ_ℓ²` with Frob swapping the summands; fixed part `ℚ_ℓ·(1,1)`; a line defined over `𝔽_(q²)`, as a cycle over `𝔽_q`, has class `(1,1)` | holds; the clause asks for invariants, not all of `H²` | none |
| same | `e = 1`, a curve (excluded) | degree `0`, twist `0`: components span `H⁰^G`, so the claim holds there but is not stated | `e ≥ 2` follows §3.4 and the source | none |
| §3.4, new Check | `ℙ² ⊔ ℙ¹` | `dim = 2`; Frob fixes all of `ℚ_ℓ ⊕ ℚ_ℓ`; the divisor clause holds with `Pic X = ℤ²` (O(1) on each component) | the Check separates the pure and the non-pure statement | added |

## Notes for the maintainer

- No name that another roadmap cites has changed. No supplier citation changed.
- The settled points from earlier rounds stand. These are the delivery of the supplier units (see the
  report of round 6) and the SchemeAndStackFoundations §2.26 collision with #7673, #7685 and #7710. That
  collision is a false positive of the overlaps tool, and the second of these to merge renumbers.

## Beyond the filed text

- The §3.4 Check *Pure dimension* (`ℙ² ⊔ ℙ¹` and `ℙ² ⊔ ℙ²`), and its test `mixedDimension` in `plan.json`.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| 14(c) | Summary, "Divisors and one-cycles"; §3.4 | reworded: the Summary's one-cycle clause now carries the filed hypothesis "projective of pure dimension `e ≥ 2`", in degree `2e − 2` with twist `e − 1`, as §3.4 already did; §3.4 is unchanged |
