# FIX-RT-ArithmeticTensorProductFormulaPartX~2

Repair of red-team round 2 (passes a and b). Both passes accept and raise no finding. Pass a has one small correction (C01) and two format notes (N01, N02). Pass b has three small corrections (C01–C03) and one format note (N01). a/C01 and b/C02 are the same correction. I verified each claim and applied every item except the parts settled below. Only `README.md` changed; `Suggested.lean`, the units, `additions.json`, `plan.json`, `sources.toml` and `metadata.toml` are untouched.

## RT-ArithmeticTensorProductFormulaPartX~2b/C01 (small correction) — applied differently

The witness holds: the route of 4.1 used "ℝ^m × T^A is (ℝ × T^A) × ℝ^(m−1)", which only the route of 3.12 says. The conclusion does not hold: 4.1 *does* follow from 3.12 as stated. Take I = A. For finite A every map A → T is finitely supported, so the groves on A with distance gap^(1/2) are T^A. Then 3.12 gives d(e(x), e(y))² = Σ_(i∈A) d(x_i, y_i)² = gap(x, y), so e preserves distances from T^A into a rich P. Pass a recomputed this same step.

I did not take the suggested repair: adding "one may take P = ℝ × T^A" to 3.12 would strengthen the filed §8(iv).

Change, in the route of 4.1: "For m ≥ 1, … (ℝ × T^A) × ℝ^(m−1), rich by 3.12 and 3.4(ii); for m = 0 it embeds … into ℝ × T^A" → "Take I = A in 3.12 … e preserves distances on them: T^A is rich by 3.4(ii). So is T^A × ℝ^m (3.4(ii), also for m = 0), and so is ℝ^m × T^A, the exchange of the two factors being a distance-preserving map into T^A × ℝ^m". §3.2 (groves, gap) is added to the Needs of 4.1 and to the Layer 4 Dependencies.

## RT-ArithmeticTensorProductFormulaPartX~2a/N02 (format note) — applied differently

Verified: Conventions said that "T1 given X" names sections of status T2, but 3.1 and 3.10 named CATZeroSpaces units whose routes are complete.

- **3.1.** The filed status of §7 is "(i)–(iii) T1". Status "(i) T1 given CATZeroSpaces §6.4" → "(i) T1", as the note suggests. The route uses §6.4 only for the metric clause.
- **3.10.** The filed status of §11(a) is "T1 given the addition", so 3.10 keeps "T1 given CATZeroSpaces §5.3". Instead, the convention now covers this use: "names the sections of status T2 on the route" → "X names the sections on the route that are of status T2 or rest on one, or a supplier section that the route applies whole".

I rechecked every "T1 given" against the new wording: 1.7 (1.6), 2.7 (2.6), 2.8 (2.6, (F_E)), 3.4 (2.8), 3.10, 3.12, 4.1 and 4.2. All agree.

## RT-ArithmeticTensorProductFormulaPartX~2a/N01, RT-ArithmeticTensorProductFormulaPartX~2b/C03 (format note; small correction) — not actionable in this package: the cited sections do not resolve yet

Both ask for edges that the section check cannot accept yet. Both reviewers say so themselves ("at the port"; "When it is, add").

- **PressureLawsAndTaggedPacketsPartII §§1.1 and 1.13.** That roadmap is neither on main nor in an open roadmap pull request (`roadmaps list` has no entry for it); it exists only as a board design. I tested the citation on a scratch copy, with `PressureLawsAndTaggedPacketsPartII §1.13` added to the Needs line of 1.1:

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartX/README.md:63: PressureLawsAndTaggedPacketsPartII §1.13: no roadmap has that name
sections: 1 finding(s) against 6584cf8f4d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **CATZeroSpaces §§5.3, 6.4 and 6.5.** On main (6584cf8), CATZeroSpaces still ends Layer 5 at 5.2 and Layer 6 at 6.3. The § forms resolve only once the units are applied at the port.

Prose, Scope and contracts already name all these sections. The edges to add are listed under "For the maintainer".

## Other corrections and notes applied

- **a/C01 = b/C02.** Verified by grep over the board. The §1–§13 numbering is cited only by roadmaps that use this one:
  - ActivationOfProjectedProducts and its Parts II–V (§5, and §12(a) in Part IV);
  - InterpolationAtRetainedPlacesPartV (§12(a));
  - PressureLawsAndTaggedPacketsPartII (§§4(b), 5).

  Parts I, II, III and IX name this roadmap only in their consumer lines. Conventions, "Clause labels": "The other parts of the family cite this roadmap" → "The roadmaps that use this one (Downstream consumers, below) cite it". The rest of the correspondence is unchanged.
- **b/N01, the pattern repaired.** I scanned every section mechanically for its own ids used in the body but missing from its Needs line. Forward pointers (1.6 → 1.7, 2.3 → 2.7) and the comparisons of 4.4 are not needs. Added, each backward, so no cycle:

| section | added to Needs | used by |
| --- | --- | --- |
| 1.4 | §1.2 (for the first Check only) | "(1.2, Checks)" |
| 2.1 | §1.4 (for the Check only) | 1.4(vi) |
| 2.7 | §§2.2 and 2.3 (for the Check only) | 2.2(iii), 2.3(iv); not flagged by the review |
| 2.8 | §1.5 (for the Check only) | 1.5(i) |
| 3.5 | §1.5 (for the first Check only) | 1.5(i′) |
| 3.10 | §3.1 (for the Check only) | the tripod and ray_1; not flagged |
| 3.11 | §2.8 (for the Check only) | 2.8 |
| 4.1 | §3.2 (route) and §2.8 (for the last Check only) | groves of 3.2; 2.8 |
| 4.2 | §3.2 | D and the sites in the statement; not flagged |

  All four Dependencies paragraphs follow.
- **A slip in the Check "The empty product" of 4.1.** Q embeds in a point, so s has at most one point, and may be empty. "s has one point, with the price of 1.5(i)" → "on s, of at most one point, the zero-width price of 2.1 (Checks) has the table 0, which is the distance". 2.1's Check covers the empty case through 1.3(iii) and 1.4(vi). So this Check now uses 2.1 (already on the Needs line) instead of 1.5.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| route of 4.1 from the statement of 3.12 | A = ∅, m = 0; A = {i}, m = 1; A = {a, b}, x = (tip(1), origin), y = (origin, tip(2)) | groves on ∅ = {0} = T^∅, a point, so ℝ^0 × T^∅ is a point; d(e(x), e(y))² = d(x_i, y_i)², so T embeds; gap = 1 + 1 = 2, ℓ² distance √2 in both | e is distance-preserving on T^A; 3.4(ii) gives T^A, T^A × ℝ^m and ℝ^m × T^A | route rewritten |
| exchange of factors | (u, x), (v, y) in ℝ^m × T^A | ‖u − v‖² + d(x, y)² against d(x, y)² + ‖u − v‖² | equal: distance-preserving | — |
| 3.4(ii) as used | Q → P distance-preserving; P × E with E = 0 | statement of 3.4(ii) covers both; P × 0 ≅ P | applies for m = 0 | — |
| "T1 given X" convention | 1.7, 2.7, 2.8, 3.4, 3.10, 3.12, 4.1, 4.2 | given-sets {1.6}, {2.6}, {2.6, (F_E)}, {2.8 → 2.6}, {CATZeroSpaces §5.3, applied whole}, {2.8, 3.11}, {3.12 → 3.11}, {2.8, 3.11} | each fits the new sentence | convention reworded; 3.1 → T1 |
| 3.1 status T1 | route of 3.1 | metric from CATZeroSpaces §6.4 (a cited section); line isometric: τ = 2, τ′ = −3 gives 5 = \|2 + 3\| | complete from cited sections and its own text | status as filed |
| 4.1 Check, empty product | s = ∅; s = {q} | zero-width price on ∅ respects ⪯ (2.1, Checks); on {q}: W({q, q}) = W({q}) = 0 = d(q, q) | true; "one point" was false at s = ∅ | Check corrected |
| clause-labels sentence | grep of `ArithmeticTensorProductFormulaPartX §` on the board and at the open heads | hits only in ActivationOfProjectedProducts I–V, InterpolationAtRetainedPlacesPartV and PressureLawsAndTaggedPacketsPartII; none in Parts I–IX | true | reworded |
| Check-only needs | each added id against its Check | 1.2 < 1.4, 1.4 < 2.1, 2.2, 2.3 < 2.7, 1.5 < 2.8, 1.5 < 3.5, 3.1 < 3.10, 2.8 < 3.11, 2.8 and 3.2 < 4.1, 3.2 < 4.2 | all backward; section check finds 0 problems | Needs and Dependencies |

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean` (unchanged this round) gives 8 warnings "declaration uses `sorry`", one per theorem, and no error.
- **Signatures.** I appended `#check @name` for all 38 declarations to a scratch copy and elaborated it once: no error. The file is byte-identical to the one the supplied signatures were made from, so no binder changed.
- **Dependency check.**

```
depcheck: 99 roadmaps, 427 edges, 0 problem(s)
```

- **Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartIX (#8262 at 8144dc5); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 6584cf8f4d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

  ArithmeticTensorProductFormulaPartIX moved from 58d8df1 to 8144dc5 since round 2. I re-read its §2.2(c) at the new head: for every k ≥ 0 it still gives a dual-test price over ℚ on ℝ^k with the Euclidean distance, as 2.8 uses.
- **`roadmaps resolve`.** It lists only the known leads: PressureLawsAndTaggedPacketsPartII §1.13 (a board design) and CATZeroSpaces §§6.4, 6.5, 5.3 (this package's units).

## For the maintainer

- **When PressureLawsAndTaggedPacketsPartII reaches a roadmap pull request or main**, add these edges, which its design does not cycle with:
  - "PressureLawsAndTaggedPacketsPartII §1.13" on the Needs lines of 1.1, 1.2, 1.5, 2.1 and 2.5;
  - "PressureLawsAndTaggedPacketsPartII §1.1" on the Needs line of 2.4;
  - both in the Layer 1 and Layer 2 Dependencies.
- **At the port**, switch to CATZeroSpaces §§6.4, 6.5 and 5.3:
  - the Needs lines of 3.1, 3.2, 3.4 and 3.10;
  - the Layer 3 Dependencies.
- **At the port**, unit §6.4 cites ContinuumRandomTrees §§1.1 and 1.3, so the supplier list and the Layer 6 Dependencies of CATZeroSpaces need an entry for it.
- **Names other roadmaps cite:** none changed. The § map in Conventions and the clause labels of 2.4 are kept.
- **Untrusted text:** nothing in the reviews read as an instruction.

## Beyond the filed text

The route of 4.1 (no filed counterpart) is now derived from the statement of 3.12 at I = A. Some Check-only needs were added. Neither adds a target.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §2 (calculus) | 1.4 | same; Needs gains §1.2 for a Check |
| §4 (modular prices of a site set) | 2.1 | same; Needs gains §1.4 for the Check |
| §6(b) (Euclidean base) | 2.8 | same; Needs gains §1.5 for the Check |
| §7(i) (stars) | 3.1 | same: status "(i) T1", as filed (was "T1 given CATZeroSpaces §6.4") |
| §8(iv) (induction on the axes) | 3.12 | same: not strengthened (see b/C01); 4.1's route uses it as stated |
| §9 (capacity) | 3.5 | same; Needs gains §1.5 for a Check |
| §11(a), (b) (rigidity, the step) | 3.10, 3.11 | same; status of (a) "T1 given CATZeroSpaces §5.3" carries the filed "T1 given the addition"; Needs gain §3.1 and §2.8 for their Checks |
| §12(a) (star scene) | 4.2 | same; Needs gains §3.2 |
