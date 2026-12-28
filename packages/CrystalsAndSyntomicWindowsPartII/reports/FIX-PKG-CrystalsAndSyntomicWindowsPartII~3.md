# Report: FIX-PKG-CrystalsAndSyntomicWindowsPartII~3

One review (REV-PKG-CrystalsAndSyntomicWindowsPartII~2) with one finding (F01, P2), one small correction
(C01) and no format notes. The review's tables call F01 "R01" in two places; it is the same finding.
Changed files: `README.md` (one sentence of the 1.1(b) route) and `Suggested.lean` (one sentence of the
module docstring). `metadata.toml`, `sources.toml`, `additions.json`, `additions/` and
`design/plan.json` are unchanged.

## F01 (P2) — applied

Verified. In the route of 1.1(b) the induction ran over `n ≤ p`, but the sum `Σ_(1≤k≤n)` is empty at
`n = 0`. With the review's witness (`p = 2`, `R = 𝔽_2`, `D = 0`, `a = 0`, `x_0 = 1`, `x_1 = x_2 = 0`),
`D⁰x_0 = 1` and the empty sum is `0`. The chain equations hold (`0 = 0`) and the headline at `n = p`
holds (`0 = 0`).

Change: "by induction on `n ≤ p`" → "by induction on `1 ≤ n ≤ p`". The recurrence also gets the
boundary convention "(`c_(n,0) = c_(n,n+1) = 0`)". Without it, `c_(n+1,1)` and `c_(n+1,n+1)` would use
coefficients that are not defined. With it, the recurrence gives `c_(n,1) = D^(n−1)(a)` and
`c_(n,n) = aⁿ` as the sentence says. The statement of 1.1(b) is unchanged.

Pattern search: the README's other induction arguments (1.2(d) "induction on the order", 1.2 lifting
"`S/pⁿ` by induction", 2.8 "induction on the exponent") have no sum indexed from 1. The units under
`additions/` contain no induction over a range that includes an empty sum. `design/README.md` has the
same sentence, but this lane may not edit it, and it is superseded by the package README. The filed
§1(b) route has the slip as well; it is recorded as corrected below.

## Small correction C01 — applied

Verified at the Tau Ceti pin (f98bd9c3). `TauCeti/AlgebraicGeometry/Scheme/WittVector/Verschiebung.lean`
defines `AlgebraicGeometry.Scheme.truncatedWittVectorSheafIterateVerschiebung` (line 59) and
`AlgebraicGeometry.Scheme.wittVectorSheafIterateVerschiebung` (line 78). They are Verschiebung maps on
Witt-vector sheaves, not group-scheme maps. So "Tau Ceti has the Verschiebung of elliptic curves only" was
false.

I searched for `Verschiebung` in the pinned Tau Ceti and Mathlib outside the Witt-vector, elliptic-curve,
formal-group and δ-ring files. The only other hits are display frames and Dieudonné complexes (in
`DisplayFrame/` and `Algebra/Homology/DieudonneComplex/`). None of them is the Verschiebung of a group
scheme over a base. The sentence now reads: "the pinned library does not provide Verschiebung for an
arbitrary smooth commutative group scheme over a base." No signature changes.

The README makes no similar claim about the library's Verschiebung. The elliptic-curve mentions at
lines 720, 738 and 937 are Checks about curves.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) route, `Dⁿx_0 = Σ_(1≤k≤n) c_(n,k)x_k` | `n = 0`, review witness | LHS `1`, RHS `0` (empty sum) | false at `n = 0` | range `1 ≤ n ≤ p` |
| same, base case `n = 1` | general | `Dx_0 = a·x_1 = c_(1,1)·x_1` (uses `i = 0 < p`) | holds | none |
| same, step `n → n + 1` for `1 ≤ n < p` | general | `D(c_(n,k)x_k) = D(c_(n,k))x_k + c_(n,k)·a·x_(k+1)` uses `Dx_k = a·x_(k+1)` for `k ≤ n < p` | gives the recurrence with `c_(n,0) = c_(n,n+1) = 0` | convention made explicit |
| recurrence at `p = 2` | `c_(1,0) = c_(1,2) = 0` | `c_(2,1) = D(a) + a·0 = Da`; `c_(2,2) = D(0) + a·a = a²` | `D²x_0 = a²x_2 + (Da)x_1`, the claim at `p = 2` | none |
| recurrence at `p = 3` | as above | `c_(3,1) = D²a`; `c_(3,2) = D(a²) + a·Da = 3a·Da ≡ 0`; `c_(3,3) = a³` | the middle coefficient vanishes mod 3, as the route asserts | none |
| review witness at `n = 1, 2` | `p = 2`, `D = 0`, `a = 0`, `x_0 = 1` | `n = 1`: `0 = 0·0`; `n = 2`: `0 = 0·0 + 0·0` | the corrected range holds | none |
| C01 sentence | pinned Tau Ceti and Mathlib, search by object | Verschiebung only on Witt vectors (rings, sheaves), elliptic curves, formal groups, δ-rings, display frames, Dieudonné complexes | there is no Verschiebung of a general smooth commutative group scheme, so the sentence is true | C01 |

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, run from the content
  checkout (main 313d6b98; Mathlib 9a422c5b, Tau Ceti f98bd9c3): exit 0 with exactly three warnings,
  `declaration uses 'sorry'` at lines 83, 91 and 101 (moved down one line by the docstring change). No
  other message.
- `#check @name` for all 7 declarations, in one scratch file (`HasUnitPBasis`, `HasUnitPBasis.coeff`,
  `HasUnitPBasis.pi`, `HasUnitPBasis.euler`, `cartier_surjective`, `cartier_units_complex`,
  `cartier_units_exact`). The elaborated types are those of `signatures.md`:
  - `[Fact p.Prime]` appears on `pi` and on the three theorems;
  - `[TauCeti.IsStrictlyHenselianLocalRing R]` appears on `cartier_surjective` and `cartier_units_exact`;
  - `[Fintype I]` appears on `cartier_surjective`.

  No binder was lost and nothing changed.
- Dependency check:

  ```text
  depcheck: 163 roadmaps, 1039 edges, 0 problem(s)
  ```

- Section check:

  ```text
  sections: 0 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

Gate failures listed in the brief: none.

## For the maintainer

- No Lean name, README id or addition id changed. No other roadmap is affected.
- The review's question about AbelianSchemesAndArithmeticModuli §A2.12 asks for no change, and none was
  made. The §A4.15 unit cites that input as "Layer A2" on its needs line, as before.

## Beyond the filed text

The boundary convention `c_(n,0) = c_(n,n+1) = 0` in the 1.1(b) route. It makes explicit what the filed
recurrence uses implicitly.

## Doubts about the filed text

None. The filed §1(b) route's "induction on n ≤ p" was false at `n = 0`. It is corrected under F01 and
is not kept as a doubt.

## Filed text

| filed section | where | status |
|---|---|---|
| §1(b), route of the chain formula | README 1.1(b), route | corrected: F01. Filed "By induction on n ≤ p, Dⁿx_0 = Σ_(1≤k≤n) c_(n,k)·x_k …" → "by induction on `1 ≤ n ≤ p`, …", with `c_(n,0) = c_(n,n+1) = 0` added to the recurrence. The statement of (b) and its consequences (i), (ii) are as filed. |
