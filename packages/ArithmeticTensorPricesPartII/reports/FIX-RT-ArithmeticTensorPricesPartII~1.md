# Repair report: FIX-RT-ArithmeticTensorPricesPartII~1

Red team round 1 of c5ce692 had two passes. Pass a returned "needs changes": one P2 finding, four
small corrections and three format notes. Pass b returned "accepted": five small corrections and one
format note. Every item is applied; two pairs overlap and share a section. Changed files:
`README.md` and `Suggested.lean`. `metadata.toml`, `sources.toml`, the `gaps` of
`design/plan.json` (still `[]`) and `additions.json` (still `{"additions": []}`) are unchanged.

## RT-ArithmeticTensorPricesPartII~1a/F01 (P2) — applied

I rewrote 6.2 step 4 and 7.1 steps 1–2 from the mathematics, checked against the code of
Kirsz.lean and Grid.lean. 6.2: "feasible positions … active constraint … CAT(0) comparison" →
candidates (x, e), binding sites, insertion at fraction λ, the CN inequality. 7.1: "up minus
down … ideal" → coordinates, the side rule, integration from a far point z.

## RT-ArithmeticTensorPricesPartII~1a/C01 (small correction) — applied

- 6.2 step 1 now defines "the plane lies in 𝒞", realisation, sector and the seminorm N.
- 6.2 step 2: "tight configuration" → the member e of least entry sum. The ℓ¹-sector and "no
  plane is present" wording is gone.
- 7.1: "ideal" → "constant input". Step 1 now defines configurations, input and output.

## RT-ArithmeticTensorPricesPartII~1a/C02 (small correction) — applied

Introduction: "Every route is written here except those of the five inputs …, which are theorems
of the formal library OAI26lib" → "Every statement has a route here, in full or in outline as its
Route detail line says, except the five inputs …, which are stated with locators into the formal
library OAI26lib".

## RT-ArithmeticTensorPricesPartII~1a/C03 (small correction) — applied

In 2.3 step 3, "(GlobalNumberFields Layer 0, local degrees)" → "(ArithmeticTensorPrices 2.2, read
at an element x of K with |x|_v ≠ 1)". ATP 2.2 states Σ_(w|v) n_w·log₂|x|_w = n_v·log₂|x|_v, and
|x|_w = |x|_v for x ∈ K. GlobalNumberFields Layer 0 stays on the Needs line and in the contract
for step 2 (functoriality).

## RT-ArithmeticTensorPricesPartII~1a/C04 (small correction) — applied

5.4(a): "For …" → "If S has at least two sites, then for …". 5.4(e) had the same pattern, since it
also uses ⪯₂ on S, and now reads "if S has at least two sites, then …". 8.2(b) already says "at
least two points". No other clause uses ⪯₂ or modular functionals on a one-point set.

## RT-ArithmeticTensorPricesPartII~1a/N01, RT-ArithmeticTensorPricesPartII~1b/N01 (format note) — applied

Mathlib contract: the line now names `exists_extension_of_le_sublinear` and `LinearPMap`, which are
4.1's Needs and its route. It says `riesz_extension` is how OAI26lib proves 4.1 and that the route
does not use it. SpectralPointsOfPlacedTensors contract: added "1.1, 1.3 the grouping of legs and
placed tensors (Conventions)"; 8.1 now names its users (1.2, 8.4, 9.0).

## RT-ArithmeticTensorPricesPartII~1a/N02, RT-ArithmeticTensorPricesPartII~1b/C04 (small correction) — applied

9.2 "Lean:": "(b) as a whole and (c) are not stated (Conventions)" now says:
- (b) is not stated because residue recovery is not;
- the first sentence of (c) composes four stated theorems, which a scratch `example` proves;
- the conclusion of 4.3 is not stated.

The Conventions and the module docstring have matching sentences.

## RT-ArithmeticTensorPricesPartII~1a/N03 (format note) — applied

In `exists_isGeometricPrice_forall_productFormulaAt`, `∀ (K : Type)` → `∀ (K : Type*)`. It
elaborates with `K : Type u_2`. The statement holds in every universe: the route of 2.4(a) reads a
number field only through its places and ι.

## RT-ArithmeticTensorPricesPartII~1b/C01 (small correction) — applied

4.1 locator: "proved there by the same route" → "proved there by applying Mathlib
`riesz_extension` to a cone of bounded functions. The route below uses instead the sublinear form of
the extension theorem, Mathlib `exists_extension_of_le_sublinear`." Checked against Solve.lean
(`solve`).

## RT-ArithmeticTensorPricesPartII~1b/C02 (small correction) — applied

2.3(a) now lets H be any function from placed tensors to ℝ ∪ {−∞} (a local price is one example)
and says the route uses no law of H. `ProductFormulaAt.comp` loses `hH : IsLocalPrice …`
and the `[DecidableEq A]` that only `AbsoluteValue.trivial` needed. Checked: for each v, take the
w | v maximising P_w − H; Σ_(w|v) n_w = n_v.

## RT-ArithmeticTensorPricesPartII~1b/C03 (small correction) — applied

The four lines named now have their missing items: 1.2 gets SpectralPointsOfPlacedTensors 8.1, 2.2
and 3.2 get ArithmeticTensorPrices 9.1, and 5.1 gets ArithmeticTensorPrices 5.3(c). A script
comparing references with Needs lines found two more: 8.2 needs 2.2 and 7.2, and 9.0 needs
SpectralPointsOfPlacedTensors 6.5. I aligned those six Dependencies sentences with their Needs
lines.

## RT-ArithmeticTensorPricesPartII~1b/C05 (small correction) — applied

6.2(b): "a family of conditions on members marked by a fixed set, closed, stable under pull-back
and insertion" → a marked condition C(i, d) with (1) closedness, (2) pull-back along g, (3)
membership and (4) insertion. The conclusion is now C(f∘i, d′). 8.2 step 3 names its marked
condition and checks properties (1)–(4) for it.

## Questions of pass a (not findings)

- *7.1 lines.* There are 4R − 1 nonempty lines: R horizontal, R vertical and 2R − 1 diagonal. The
  library's count of 4R includes one empty diagonal run at c = −R. Step 1 now fixes the geometry,
  and the Check states both counts.
- *8.4, 2^(4n).* The letters are restrictions by 0/1 matrices of products of side pairings
  (`AsymptoticSpan.mask`, as step 3 says; TensorPrice/Square.lean, `SafeAt`, `safe_bridge`). A
  product of ℓ side pairings has
  2^(4ℓ) entries, so each letter entry is an integer in [0, 2^(4ℓ)]. A clause in step 4 now says
  this.
- *9.0 overhead.* I read Flat/Upgrade.lean as a fetched GitHub blob page.
  - `Profile.Tight.overhead` relays labels by cap steps (`Step.relay`), each costing
    `perim3 a b c`, which is half the perimeter (Tensor/Price.lean). It then compares the total
    with the width through `exact_gain` and `far`.
  - So 9.0 needs SPPT 6.5 and 8.1, which are now on its Needs line, and step 2 has a clause on
    this.
  - It uses neither SPPT 7.4 nor 8.3.

## Checks run

- **Elaboration.** I ran `lake env lean packages/ArithmeticTensorPricesPartII/Suggested.lean` from
  the content checkout. It gives 15 warnings `declaration uses 'sorry'`, one per theorem, and no
  error. The imports are unchanged.
- **Signatures.** A scratch copy with `#check @name` for all 54 declarations elaborated without
  error. I compared each type with its README statement.
  - Only two types changed. `ProductFormulaAt.comp` now takes `{A} [Field A] {F} [Field F]
    [NumberField F] {W} {H} {ι} (hpf : ProductFormulaAt ι W H) (κ : K →+* F)`, which matches the
    new 2.3(a). `exists_isGeometricPrice_forall_productFormulaAt` now concludes
    `∀ (K : Type u_2) [Field K] [NumberField K] (ι : K →+* A)`.
  - The other 52 types are those of c5ce692, which both passes compared. In
    `IsWireMetricClass`, the seven fields still match the hypotheses of 6.2 as written.
- **9.2(c).** A scratch `example` proves the first sentence of 9.2(c) from
  `exists_isGeometricPrice_hasArchObstruction` (σ = `K.subtype`),
  `IsLocalPrice.heightInequality_of_hasArchObstruction` (α = γ = 1),
  `IsGeometricPrice.productFormulaAt` and `exists_isGeometricPrice_forall_productFormulaAt`. It
  elaborates without error.
- **Dependency check** (the brief's command) gives `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`,
  with no UPWARD or CYCLE line. The unedited README, gated the same way today, gives the same
  counts. Pass b's 38/144 is drift on main.
- **Scratch gate** (`gate . ArithmeticTensorPricesPartII --base HEAD~1` in a scratch repository):
  every count is 0, `OK`.
- **Needs lines.** A script compared each section's references with its Needs line. The hits that
  remain are numeric Check values, OAI26 theorem locators, forward mentions and Check-only uses
  (1.2 ATP 8.4, 1.3 ATP 10.2, 2.4 ATP 9.2, 8.2 SPPT 9.3). A second script finds 0 mismatches
  between the 29 Needs lines and their Dependencies sentences.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 7.1 step 1: R² + 2R downward triangles, 4R − 1 lines, 3R² sides | R = 1, …, 6 | downward 3, 8, 15, 24, 35, 48; lines 3, 7, …, 23; sides 3, 12, …, 108; diagonal c carries R − \|c\| | holds | none |
| 7.1 step 2: integration from z | R = 1, …, 6, random signals in [−5, 5] | all 3R² side rules hold; rank of rules + pin = 2R² + 2R (4, 12, 24, 40, 60, 84) = unknowns | holds; also confirms the Check's ranks 3, …, 83 that pass b could not rebuild | none |
| 6.2 step 1: rank-≤1 N, sector, strict | N(u) = \|u₁\|, o = 0; x = (2, 0), z = (1, 5); and z = (−1, 0) | 1 < 3 gives 1 < 5; 3 = 3 gives no strict hypothesis | holds | none |
| 6.2 step 2: no-plane alternative | t = 0, 1/2, 1 | CN RHS < d(o, z)² + t(1 − t)D²·(t + 1 − t − 1) = d(o, z)²; at t ∈ {0, 1} one coefficient is 1 | strictness survives | none |
| 6.2 step 3: violation ⇒ plane | 4-cycle x, z, y, w with unit edges | D = d(z, w) = 2; d(x, o) = 1 ∈ [0, 2]; d(o, z), d(o, w) ≤ 0; 4 ≤ 2 | contradiction as claimed; d(x, z) − d(x, o) = d(y, z) − d(o, y) = (d(x, z) + d(y, z) − D)/2 | none |
| 6.2 step 4: identity | x = (0, 0), y = (2, 0), z = (1, 1), λ = 1/2 | 1 = 0.5·2 + 0.5·2 − 0.25·4 | holds | none |
| 2.3(a) without a law of H | K = ℚ ⊂ ℚ(i); v = 5 split (n_w = 1/2, 1/2), P_w − H = −3, 1; v = 3 inert | 1·1 = 1 ≥ (−3 + 1)/2 = −1 | holds for any H | hypothesis dropped |
| 2.3 step 3 via ATP 2.2 | ℚ(i)/ℚ, v = 5, x = 5; and x = 1 | Σ n_w·log₂(1/5) = log₂(1/5) ⇒ Σ n_w = 1; x = 1 gives 0 = 0 | needs \|x\|_v ≠ 1, as written | none |
| 8.4 step 4 bound | ℓ = 1; n = 8 | 2⁴ = 16 entries ≤ 16; 8·8 + 7 = 71 ≤ 72 | holds | none |
| 9.0 overhead | segment of length 1; unit equilateral triangle; one point | 1 = log₂ ρ(E_ab(2)); perim3 = 3/2 = V₁ (SPPT 8.1); 0 | holds | none |
| 5.4(a) | one site | ⪯₂ undefined (ATP 4.1 needs two parties) | now excluded | C04 |
| 9.2(c), first sentence | Lean composition | `example` elaborates | holds | none |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, contracts | SpectralPointsOfPlacedTensors 1.1, 1.3 | yes (open head, #6836) | yes: grouping along maps of party types; placed tensors | contract line added |
| 1.2 | SpectralPointsOfPlacedTensors 8.1 | yes | yes: W of a finite point set, W({a, b}) = ‖a − b‖ | Needs and Dependencies |
| 2.2, 3.2 | ArithmeticTensorPrices 9.1 | yes (main) | yes: F ≥ 0 on nonzero tensors for the trivial absolute value; the entry bound | Needs and Dependencies |
| 2.3 | ArithmeticTensorPrices 2.2 | yes (main) | yes: Σ_(w\|v) n_w·log₂\|x\|_w = n_v·log₂\|x\|_v | replaces GlobalNumberFields Layer 0 for this identity |
| 2.3(a) | ArithmeticTensorPrices 12.1 | yes (main) | yes: samples and the product formula, read for any H | |
| 4.1 | Mathlib `exists_extension_of_le_sublinear`, `LinearPMap`, `riesz_extension` | yes, Extension.lean and LinearPMap.lean at the pin | yes; `riesz_extension` is named as the library's route only | |
| 5.1 | ArithmeticTensorPrices 5.3(c) | yes (main) | yes: odd parts and the inverse modulo 2^M | Needs and Dependencies |
| 6.2 | CATZeroSpaces 1.1, 6.2; `InnerProductSpace.ofNorm` | yes | yes: CN inequality; normed CAT(0) ⇒ inner product; Jordan–von Neumann | |
| 8.2 | 2.2, 7.2 (own) | yes | yes: the route of the API of 2.2 in step 3; the block obstruction in (c) | Needs and Dependencies |
| 9.0 | SpectralPointsOfPlacedTensors 6.5, 8.1 | yes (open head, #6836) | yes: three points have width half their perimeter; 2V₁ of a planar triangle is its boundary length | Needs and Dependencies |
| 9.2 | 2.1, 2.2, 2.4(a), 9.2(a) (own Lean statements) | yes | yes; composition checked in Lean | |

## For the maintainer

- `ProductFormulaAt.comp` is now stated for every function H, with no `IsLocalPrice` hypothesis and
  no `DecidableEq A`. A downstream user that passed `hH` positionally must drop that argument.
- New Needs edges: 1.2 → SPPT 8.1; 2.2, 3.2 → ATP 9.1; 5.1 → ATP 5.3(c); 8.2 → 2.2, 7.2;
  9.0 → SPPT 6.5. All point to earlier layers or suppliers before this roadmap in ORDER.txt, and the
  depcheck is clean.
- The human-review questions of both passes (unrefereed sources, Apache-2.0 licence class, library
  names) are unchanged by this round.

## Ownership

No ownership changes. The changed sections state the same results, or weaker hypotheses for the
same result (2.3(a)). No supplier gap is added, and the package adds nothing to a supplier
(`additions.json` stays empty). No new statement was introduced, so there was no new owner to
search for on main or in open pull requests.
