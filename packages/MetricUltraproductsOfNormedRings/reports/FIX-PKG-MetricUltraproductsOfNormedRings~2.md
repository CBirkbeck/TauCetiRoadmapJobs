# FIX-PKG-MetricUltraproductsOfNormedRings~2

The review `REV-PKG-MetricUltraproductsOfNormedRings` has one finding, F01, and no small
corrections or format notes.

## F01 (P2) — applied

`isUnit_mk_nullIdeal_iff`: `NormOneClass` at every index, completeness at `F`-most `i` →
bounded identities (`h1`), completeness and `‖1‖ ≤ 1` at `F`-most `i`, in the ring given by the new
definition `inftyRingOfMemℓp B h1`. Zero factors are now admitted. The reduction sentences are
corrected, and a zero-ring Check is added to §2.6.

**Verification of the finding.** The finding is right. Mathlib's unital ring structure on `lp B ∞`
needs `NormOneClass` at every index (`Mathlib/Analysis/Normed/Lp/lpSpace.lean:917–931`:
`one_memℓp_infty`, `lpInftySubring`, `lp.inftyRing`), and `NormOneClass` forces `1 ≠ 0`. A normed
ring with `‖1‖ ≤ 1` has `‖1‖ ∈ {0, 1}`, since `‖1‖ ≤ ‖1‖²`, and `‖1‖ = 0` only in the zero ring. So the
old signature excluded exactly the zero factors and the factors with `‖1‖ ≠ 1` off a member of
`F`. Restricting to a member of `F` does not remove zero factors that lie on every member of `F`, so
the old reduction sentence was false.

**The repair.** The README statement (§2.6(b), and the Summary) was already right and is unchanged.
The Lean statement now has the README's hypotheses:
- the standing unital hypothesis `sup_i ‖1‖ < ∞`, as `h1 : Memℓp (1 : ∀ i, B i) ∞`;
- (b)'s hypothesis "complete with `‖1‖ ≤ 1` for `F`-most `i`", as `hB`.

The ring structure is the new `noncomputable abbrev inftyRingOfMemℓp`, whose body is Mathlib's own
construction with `h1` in place of `one_memℓp_infty`: a `Subring (PreLp B)` with the carrier of
`lp B ∞` and `Memℓp.infty_mul`. A proved `example` checks by `rfl` that it is Mathlib's
`lp.inftyRing` when `‖1‖ = 1` at every index, so the quotient rings of the other statements are
unchanged.

The review's instance now instantiates the signature. In a scratch file, the singleton index type,
`B = fun _ ↦ PUnit` with `h1` and `hB` proved, `F = ⊤` and also `F = pure ()`, the term
`isUnit_mk_nullIdeal_iff (B := fun _ : Unit ↦ PUnit) h1 hB 0` elaborates. With `pp.explicit`, the
monoid of the quotient is `TwoSidedIdeal.Quotient.ring (lp B ∞) (inftyRingOfMemℓp B h1) …`. The
README's general theorem is not narrowed.

**Pattern repaired at every occurrence:**
- the module docstring of `Suggested.lean`, which had "unital rings have `‖1‖ = 1` at every index"
  and the general restriction claim;
- README Conventions, the bullet on formal statements (same two claims);
- README §2.1, the formal paragraph, which had "Mathlib's ring `lp B ∞`", and its *Needs:* line
  (adds Mathlib `Memℓp`, `Memℓp.infty_mul`, `Subring` and Tau Ceti `TwoSidedIdeal.Quotient.ring`);
- README §2.6, the formal paragraph;
- the supplier contracts: the Mathlib bullet on `lp` (adds `Memℓp`, `Memℓp.infty_mul`, `PreLp`,
  `Subring`, `lp.inftyRing`, `one_memℓp_infty`) and the Tau Ceti bullet on quotient rings (adds
  `TwoSidedIdeal.Quotient.ring`).

The corrected reduction sentence keeps two claims, both true:
- seminormed factors reduce to normed ones through separation quotients (§1.6);
- the hypotheses at `U`-most indices of the division-ring and field theorems (§§3.4, 6.1, 6.3,
  6.5(c)) reduce to hypotheses at every index through restriction to a member of `U` (§1.3).

The other unital Lean statements are over `NormedDivisionRing` or `NormedField` factors, which
carry `NormOneClass` (`NormedDivisionRing.to_normOneClass`,
`Mathlib/Analysis/Normed/Field/Basic.lean:66`). They exclude no factor the README admits, and are
unchanged.

**New Check (README §2.6):** zero rings are allowed in (b). It works through the review's singleton
zero ring (`C = 0`), and shows that `‖1‖ = 1` would exclude it. It also checks that the bound
`‖1‖ ≤ 1` is asked only at `F`-most indices: the factor `ℝ` is normed by `|·|` at even `n` and by
`2|·|` at odd `n`, along filters containing the even numbers.

**Route lemmas.** The §2.6 route does not rely on `‖1‖ = 1`. `tsum_geometric_le_of_norm_lt_one`
(`Mathlib/Analysis/SpecificLimits/Normed.lean:430`) is stated for `NormedRing` with the bound
`‖1‖ − 1 + (1 − ‖x‖)^(−1)`, and its docstring says it does not assume `‖1‖ = 1`.
`NormedRing.inverse_one_sub` (`Mathlib/Analysis/Normed/Ring/Units.lean:97`) needs only summable
geometric series, which complete normed rings have.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `inftyRingOfMemℓp B h1` (definition) | `NormOneClass` factors; zero ring `PUnit`; `ℝ` with `2\|·\|`; `ℝ` with `(n+1)\|·\|` | Equals `lp.inftyRing` by `rfl` when `‖1‖ = 1` at every index. For `PUnit`, `‖1‖ = 0`, `h1` holds, and `lp B ∞` is the zero ring with `1 = 0`. For `2\|·\|`, `‖1‖ = 2`, `h1` holds with bound 2. For `(n+1)\|·\|`, `‖1_n‖ = n + 1` is unbounded, `h1` fails and there is no structure, as there should not be, since `1 ∉ ℓ∞`. | Determines its object: the identity is the family `fun i ↦ 1` (`one_mem' := h1`); a different identity is excluded because the structure is the subring's. | New definition |
| Same, empty index type | `ι = Empty` | `h1` holds vacuously and `lp B ∞` is the zero ring. | Consistent | None |
| `isUnit_mk_nullIdeal_iff`, zero ring | one index, `F = pure ()` (= `⊤`), `x = 0` | LHS: the quotient is the zero ring, so `0` is a unit: true. RHS: `u = 0` is a unit of `PUnit` with `‖u⁻¹‖ = 0 ≤ C = 0`: true. The Lean instantiation elaborates. | true ↔ true | Signature extended |
| Same, improper filter | `F = ⊥` | LHS: every family is null, the quotient is zero, true. RHS: `∀ᶠ i in ⊥` holds, true. | true ↔ true | None |
| Same, `ℓ∞/c₀` of `ℝ` | `x_n = 1/(n+1)`, cofinite | LHS: `[x] = 0` and the quotient is nonzero (`‖[1]‖ = 1`), so not a unit. RHS: `‖x_n^(−1)‖ = n + 1` is unbounded on every cofinite set, so no `C`. | false ↔ false | None |
| Same, `ℓ∞/c₀` of `ℝ` | `x = (2)_n`, cofinite | LHS: inverse `[(1/2)_n]`. RHS: `C = 1/2`. | true ↔ true | None |
| Same, mixed zero factors | `B_n = 0` for even `n`, `ℝ` for odd `n`; cofinite; `x_n = 1` | LHS: `[x] = [1]` is a unit. RHS: at even `n`, `x_n = 0 = 1` is a unit with inverse norm 0; at odd `n`, inverse norm 1; so `C = 1`. | true ↔ true. The old signature rejected this family. | Covered now |
| Same, `‖1‖ = 2` off the filter | `ℝ` with `\|·\|` (even `n`) and `2\|·\|` (odd `n`); `F = 𝓟(evens)`; `x = 1` | `h1` holds (bound 2); `hB` holds at even `n`. LHS: true. RHS: `C = 1` on the evens. | true ↔ true | New Check |
| Same, completeness | the README Check `ℝ[t]`, `x_n = 1 − t/2` | LHS: `b_n = Σ_(k<n)(t/2)^k` has `‖b_n‖ < 2` and `‖x_n b_n − 1‖ = 2^(−n) → 0`, so true. RHS: `1 − t/2` is not a unit of `ℝ[t]`, so false. Completeness fails, so `hB` fails. | Completeness is needed, as stated | None |
| Same, unused-hypothesis probe | `‖1_i‖ ≤ M` at `F`-most `i`, with `M > 1` | The route gives `‖(x_i b_i)^(−1)‖ ≤ M − 1 + 2 = M + 1`, so the `∃ C` form also holds then. The explicit constant `2‖b_i‖` of README (b) and the filed text need `‖1‖ ≤ 1`. | The hypothesis is used by (b)'s constant and the route; kept as filed | None; noted below |

## Gate failure: statement-hygiene (P3 `letI` in the signature of `isUnit_mk_nullIdeal_iff`)

The signature had `letI := inftyRingOfMemℓp B h1` before `IsUnit (mk (nullIdeal B F) x)`. It now
names the instance directly:
`@IsUnit (lp B ∞ ⧸ nullIdeal B F) (@TwoSidedIdeal.Quotient.ring _ (inftyRingOfMemℓp B h1) (nullIdeal B F)).toMonoid (mk (nullIdeal B F) x)`.
The ring is the same, so the statement is unchanged. A scratch `example` proves the old `letI`
statement from the new theorem by the bare term `isUnit_mk_nullIdeal_iff h1 hB x`, so the two
types are definitionally equal. With `pp.explicit`, the monoid is
`Semiring.toMonoid (Ring.toSemiring (TwoSidedIdeal.Quotient.ring … (inftyRingOfMemℓp B h1) …))`.
The worker's `scan_lean_statement_hygiene` now reports 0 hits. Nothing else changed: no other
declaration, no docstring and no README line. The README describes the statement in prose
("with the ring structure `inftyRingOfMemℓp` of §2.1"), and that prose is still exact.

## Checks run

- **Elaboration.** `lake env lean packages/MetricUltraproductsOfNormedRings/Suggested.lean`, run
  from the content checkout, succeeds with exactly 11 `declaration uses 'sorry'` warnings (lines 78,
  85, 150, 165, 180, 197, 207, 218, 229, 245 and 257) and no other warning or error. No `TauCeti.*`
  object file needed building.
- **Binders.** A scratch copy with `#check @name` for all 16 declarations elaborated once. Diffed
  against the old elaborated signatures, only two changed:
  - `inftyRingOfMemℓp` is new: `{ι} → (B : ι → Type u_2) → [∀ i, NormedRing (B i)] → Memℓp 1 ∞ →
    Ring ↥(lp B ∞)`;
  - `isUnit_mk_nullIdeal_iff` now reads `∀ {ι} {B} [∀ i, NormedRing (B i)] (h1 : Memℓp 1 ∞)
    {F}, (∀ᶠ i in F, CompleteSpace (B i) ∧ ‖1‖ ≤ 1) → ∀ x, IsUnit (mk (nullIdeal B F) x) ↔ ∃ C, …`.

  Both match the README statements, and no section binder is lost. After the statement-hygiene
  repair, the `#check @name` scratch file was elaborated once more. Every one of the 16 types is
  as above. `isUnit_mk_nullIdeal_iff` prints the same, and its `IsUnit` now uses the named
  monoid of `TwoSidedIdeal.Quotient.ring` over `inftyRingOfMemℓp B h1`. The file now has 16 declarations
  and one proved `example`: two `def`s and one `abbrev`, two proved instances, and eleven admitted
  theorems.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 66 roadmaps, 235 edges, 0 problem(s)
  ```

- **Sections check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
  sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations** (`roadmaps resolve` on the README): none found nowhere. The tool did not check Lean
  names outside Tau Ceti Roadmap, so I checked the new ones at the pins by hand:
  - Mathlib `Memℓp.infty_mul` (`lpSpace.lean:848`), `one_memℓp_infty` (`:919`), `PreLp` (`:351`),
    `lp.inftyRing` (`:931`) and `Subring` (`Algebra/Ring/Subring/Defs.lean:166`);
  - Tau Ceti `TwoSidedIdeal.Quotient.ring` (`TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean:373`).
- **Ownership of the new definition.** `roadmaps grep` for `Memℓp (1`, `inftyRing` and
  `lpInftySubring` finds no match on main or in any open roadmap pull request. Tau Ceti's only
  `inftyRing` is for the measure-theoretic `Lp R ∞ μ`, a different object. The unital ring `ℓ∞(R)`
  for identities of bounded norm is this roadmap's own §2.1 object, so this roadmap owns it.
- `additions.json` stays `{"additions": []}`, and the `gaps` of `design/plan.json` are unchanged:
  no supplier gap is involved.

## For the maintainer

- The repair changes no name that other roadmaps cite. `isUnit_mk_nullIdeal_iff` keeps its name
  with a more general signature. The one new Lean name is `inftyRingOfMemℓp`.
- The `∃ C` form of the units theorem holds under bounded identities alone (constant `M + 1` for
  `‖1‖ ≤ M`). The bound `‖1‖ ≤ 1` is kept because it is the filed hypothesis of §4(c) and the
  README's constant `2‖b_i‖` needs it.

## Beyond the filed text

- The definition `inftyRingOfMemℓp`, the unital ring structure of `lp B ∞` for identities of
  bounded norm, with a proved `example` that it agrees with Mathlib's `lp.inftyRing` when
  `‖1‖ = 1`.
- The §2.6 Check that zero rings are allowed in (b) and that `‖1‖ ≤ 1` is asked only at
  `F`-most indices.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §2(a) (rings with `sup_i ‖1‖ < ∞` give a normed ring) | README §2.1; `inftyRingOfMemℓp` | same: the statement is unchanged; the formal paragraph now models `ℓ∞(R)` under the filed hypothesis `sup_i ‖1‖ < ∞` rather than `‖1‖ = 1` |
| §4(c) (units) | README §2.6; `isUnit_mk_nullIdeal_iff` | same: the README statement is unchanged (stated along every proper filter, as before); the formal statement now carries the filed hypothesis "complete normed rings with `‖1‖ ≤ 1`" in place of `‖1‖ = 1` at every index |
