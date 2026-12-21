# Repair of REV-PKG-ArithmeticTensorProductFormula (round 2)

The review had five findings, F01–F05, all P2. It also had one small correction (C01) and no format notes. Its question for the human reviewers, on the scope of 9.2 and 11.5, is not a finding, and I left it to the maintainer.

I checked each finding against three things:
- the OAI26lib files at commit 25d68c0;
- the filed text (board issue 40657);
- the supplier READMEs at the heads the section check reads.

Outcomes:
- F01, F02, F04, F05 and C01 were applied.
- F03 was applied differently. The repair it asks for (citing this package's own supplier additions by id) is refused by the package section check; the evidence is under F03.

Files changed:
- `packages/ArithmeticTensorProductFormula/README.md`;
- `packages/ArithmeticTensorProductFormula/Suggested.lean`;
- `packages/ArithmeticTensorProductFormula/additions.json`.

Unchanged: `metadata.toml`, `sources.toml` and `design/plan.json`; its `gaps` list stays empty. No section id changed and no Lean name was renamed. Four Lean names were added.

## F01 (P2) — applied

The 6.2(1) shift bullet now begins "g ← h (c) gives". The product bullet begins "g ← h (c) and g′ ← h′ (d) give", replacing the bare conclusion and its lone premise "if g′ ← h′ (d)". A new Check records the reviewer's counterexample (g = wire_a, h = wire_0, s₀ = ∅), at which both unpremised rules fail.

Evidence:
- OAI26lib HeckeWeil/T/GetsAPI.lean, OAI26lib lines 40–48: `shift` takes `(p : Gets C r s c g h) (a b : ℝ)`. `prod` takes `p` and a second comparison `q : Gets C r s d g' h'`, with g′, h′ on a common row type D.
- The README bullet now names that common set D of rows. The rows, left-multiplication and concatenation bullets of 6.2(1) already said "preserve g ← h (c)", so they needed no change.
- The counterexample: take the cold tariff over ℚ, r = 1, R = {1, 2} and s₀ = ∅.
  - The confinement condition of 6.1 asks the support of g to lie in the support of h together with s₀, which is {0}. For g = wire_a with a ≠ 0, {a} ⊄ {0}, so g ← h (c) fails for every c.
  - The unpremised shift at a = b = 0 would assert it.
  - So would the unpremised product with the one-row wire k = wire_0, whose premise k ← k (0) holds by reflexivity.

## F02 (P2) — applied

Suggested.lean:
- Its "Not statable" paragraph is gone.
- It adds `groupAlong`, `l2OpNorm`, `IsArchLocalPrice` and `isPrice_iff_isArchLocalPrice`. The theorem gives the three clauses of 2.4(d) for a tariff with the flag on.

README 2.5:
- (e) is restated as those three clauses.
- New paragraphs cover grouped tensors and the Lean names.
- The route is completed.
- Needs adds SpectralPointsOfPlacedTensors §§1.1 and 1.3 and Mathlib `Fintype.equivFin`.

Evidence:
- **`groupAlong σ T`** is the reviewer's definition under another name; `group` is a tactic keyword.
  - Its dimension at j is the number of index tuples on the fibre σ⁻¹(j). Its coordinate decodes each index through `Fintype.equivFin`.
  - A scratch proof gives `(groupAlong σ T).dim j = ∏ i : {i // σ i = j}, T.dim i`. So fibres of dimensions 2 and 3 give 6, an empty fibre gives 1, and a zero-dimensional leg gives 0, as SpectralPointsOfPlacedTensors §1.1 states.
  - Padding is grouping along an inclusion.
- **`IsArchLocalPrice v λ W F`** carries the filed definition of the archimedean local price, from the filed §2 Needs:
  - W is a width function: nonnegative on nonempty sets, and 0 on singletons.
  - F does not change under padding.
  - F = ⊥ exactly at 0, and F is additive under ⊗.
  - F(cT) = λ·log₂ v(c) + F(T) for c ≠ 0. The case c = 0 is the ⊥ law.
  - The bound for c·⊗A_s uses the ℓ² operator norm `l2OpNorm`, with log₂ 0 read as ⊥.
  - The direct-sum law is taken at width W(S) + λ/2.
  - Moving a leg of dimension q from a to b costs at most W({a, b})·log₂ q. This is stated with `groupAlong` along the two maps from `Option S` that send `none` to a or to b and fix S.
- **`isPrice_iff_isArchLocalPrice`** has the shape of `isPrice_iff_isLocalPrice`: (⇒), (⇐), and uniqueness on every layout from dense layouts. The README route makes three steps:
  - Gluing bijections and data-preserving bijections are local permutation matrices of ℓ² operator norm 1, so law (4), applied both ways, reduces everything to dense layouts.
  - Grouping identifies atom_b(X′) × L with the tensor whose leg X′ sits at b.
  - Another numbering of the index tuples changes a grouped tensor by a permutation at each site, which no archimedean local price sees.

## F03 (P2) — applied differently

The Scope sentence "It also owns five general clauses" became "Five of its sections state general facts whose subject is a layer of another roadmap". It is followed by one bullet per section naming that layer and position:
- ArithmeticTensorPrices Layer 8 after §8.5, for 2.5's definition and 7.4(m);
- MeanWidthAndCauchyFormulas Layer 3 after §3.3;
- InfinitelyDivisibleLawsAndTriangularArrays Layer 3 after §3.7;
- SpectralPointsOfPlacedTensors Layer 8 after §8.3.

Each section says the same. additions.json has five own-section records.

Evidence:
- **The suppliers.** None of the suppliers states these facts.
  - On content main (8c9484b1fba1), ArithmeticTensorPrices Layer 8 ends at §8.5, MeanWidthAndCauchyFormulas Layer 3 at §3.3, and InfinitelyDivisibleLawsAndTriangularArrays Layer 3 at §3.7.
  - SpectralPointsOfPlacedTensors Layer 8 ends at §8.3 at the head of its open pull request (#6836 at ccb2323).
  - `roadmaps grep` finds no section on archimedean local prices.
- **Why not additions cited as ArithmeticTensorPrices §§8.6–8.7, MeanWidthAndCauchyFormulas §3.4 and InfinitelyDivisibleLawsAndTriangularArrays §3.8.**
  - The package section check writes only this README, plus the heads of open-PR suppliers, into a clone of content main. It never applies this package's own supplier additions.
  - Probe: on a scratch copy of the README whose 2.5 Needs line cites "ArithmeticTensorPrices §§8.1, 8.4 and 8.6", `gate --sections` exits 1 with:

    ```text
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormula/README.md:379: ArithmeticTensorPrices §8.6: not in the README
    sections: 1 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
    ```

  - UNRESOLVED blocks. The brief records a filed citation that the section check refuses as a supplier gap. The repair for such a gap is a section of this roadmap, stated in the supplier's generality, that says where it belongs. The README now does exactly that.
- **Generality kept.**
  - 1.2(c): every nonempty finite set in every real inner product space.
  - 2.5's definition: every absolute value on every field, every scale, and every width function.
  - 7.4(m): every finite probability vector, every countable real family and every width.
  - 9.2(i): every finite-dimensional real inner product space.
  - 11.5(6): every separable Hilbert space.
- **What stays this roadmap's own.** The dictionary 2.5(e) concerns prices at a tariff, which is this roadmap's own notion, so it stays here.
- **11.5.** The 11.5 sentence now also says that InfinitelyDivisibleLawsAndTriangularArrays §3.2 proves its Lévy triplet unique by a second-difference argument but states no determination by hinge integrals.

## F04 (P2) — applied

1.4(b) old: "w(S) ≤ 4R, and w(S ∪ {y}) ≤ ‖y‖ + 4R". New: the filed bounds "w(S) ≤ 10R, and w(S ∪ {y}) ≤ ‖y‖ + 10R", then "more sharply, under the same hypotheses, w(S) ≤ 4R and w(S ∪ {y}) ≤ ‖y‖ + 4R". A route bullet derives 10 from 4, including S = ∅.

Evidence:
- OAI26lib HeckeWeil/T/WidthAPI.lean, OAI26lib lines 62–66: `width_ball` concludes `width s ≤ 10 * R` and `width_insert_ball` concludes `width (insert y s) ≤ ‖y‖ + 10 * R`, both under `0 ≤ R` and `‖x‖ ≤ R` on s.
- The sharper constant is √(2π)·E‖G‖ for a standard Gaussian G on Site = ℝ³: √(2π)·2√(2/π) = 4 (StandardDistributions §10.4).
- The trailing sentence now says the library states the bounds with 10 and that later constants derive from 10. Neither proof changed.

## F05 (P2) — applied

New bullet in the 9.4 route:
- The slice computation is the case n = 3 of RadonTransform §6.1's radial formula, 2π·∫_(abs a)^∞ r·f₀(r) dr.
- The polar-coordinate computation derives that case from Mathlib directly.
- At q = s = 0 and τ = 2, both give 1/4.

The citation is not on Needs and uses no supply word.

Evidence:
- RadonTransform §6.1, at the head of its open pull request #6098, states the radial formula (`radonTransform_radial`) for n ≥ 2. The weight is the area of S^(n−2) times (r² − p²)^((n−3)/2). At n = 3 these are 2π and 1.
- RadonTransform is not in `merge-order/ORDER.txt`, so it cannot be a supplier. The depcheck's supplier edges of this README are the same as before the bullet.
- The value at q = s = 0: the radial profile is f₀(r) = 1/(π r⁴), so 2π·∫_2^∞ r/(π r⁴) dr = 2·(1/8) = 1/4 = τ⁻². This agrees with the lens mass of 9.4.

## C01 (small correction) — applied

1.2, Check "The constant", old: "d·κ_d/κ_(d−1) = 2·2/2, 2·π/2, 3·(4π/3)/π". New: "1·2/1, 2·π/2, 3·(4π/3)/π", since κ₀ = 1 and κ₁ = 2. The value 2 is unchanged.

## Checks

- **Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormula/Suggested.lean`, run from content, exits 0. It gives exactly 10 warnings, all "declaration uses `sorry`", at lines 93, 103, 394, 407, 537, 549, 558, 571, 590 and 629. There is one per headline theorem; line 407 is the new `isPrice_iff_isArchLocalPrice`. There are no other warnings and no errors; the PKG round had 9 warnings.
- **Binders.** A scratch file with `#check @name` for all 60 declarations exits 0.
  - `groupAlong` takes `{K I J} [Fintype I] (σ : I → J) (T : CoordTensor K I)`, with no field instance, which it does not need.
  - `l2OpNorm` takes `[Field K] (v : AbsoluteValue K ℝ) [Fintype X] [Fintype Y] (A : Matrix Y X K)`.
  - `IsArchLocalPrice` takes `[Field K] (v) (lam : ℝ) (W : Finset ι → ℝ) (F)`.
  - `isPrice_iff_isArchLocalPrice` takes `(C : Tariff K) (hC : C.arch = true) (W)`. It concludes the forward clause, the existence clause, and uniqueness on every `IsLayout`.
  - The binders of the other declarations are as in the PKG round.
- **Dependency check.** It printed `depcheck: 66 roadmaps, 235 edges, 0 problem(s)` and exited 0. This README's supplier edges are unchanged; the difference from the review's 65/233 comes from the global graph.
- **Section check.** It exited 0 with this output, identical before and after the last README edit:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
  sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **`roadmaps resolve`.** No cross-roadmap citation and no Lean name is found nowhere.
- **Worker checks.**
  - The worker's addition check (`additions.package_problems`) returns `[]`.
  - README gaps: `[]`.
  - `design/plan.json` gaps: `[]`.
- **Names.** Every Lean name in Suggested.lean appears in the README. Every other backticked name in the README is a Mathlib or Tau Ceti name.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ArithmeticTensorPrices §§8.1, 8.4 | yes (main) | yes | soft maxima; width functions and the laws of local prices, which 2.5 extends to every absolute value |
| 2.5 | SpectralPointsOfPlacedTensors §1.1 | yes (open head, #6836 at ccb2323) | yes | grouping along a map of party types, dimension 1 on an empty fibre; padding is grouping along an inclusion |
| 2.5 | SpectralPointsOfPlacedTensors §1.3 | yes (open head) | yes | placed tensors, products, restrictions |
| 2.5 | Mathlib `Fintype.equivFin` | yes | yes | numbering of the index tuples of a fibre |
| 9.4 (route, not Needs) | RadonTransform §6.1 | yes (open head, #6098) | yes, at n = 3 | provenance; not a supplier, not in the merge order |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.2(1) shift and product without premise | cold tariff over ℚ, r = 1, R = {1, 2}, s₀ = ∅, g = wire_a (a ≠ 0), h = wire_0, one-row k = wire_0 | support {a} ⊄ {0}; g ← h (c) false for every c, while the unpremised rules assert it at a = b = 0 and with k ← k (0) | unpremised rules false | premises added (F01) |
| 6.2(1) premised shift | g = h = wire_0, c = 0, a = 1, b = 0 | reflexivity, then wire_0 + 1 ← wire_0 (1) | consistent with 6.1 | none |
| 1.4(b) bounds | R = 1; R = 0 with S ⊆ {0}; S = ∅ | 4 ≤ 10; 0 ≤ 0; w(∅) = 0 ≤ 10R and w({y}) = 0 ≤ ‖y‖ + 10R | both constants valid, 10 from 4 | filed 10R carried (F04) |
| 1.2 Check constants | d = 1, 2, 3 | 1·2/1 = 2; 2·π/2 = π; 3·(4π/3)/π = 4 | match c_d | factors corrected (C01) |
| `groupAlong` | fibres of dimensions 2 and 3; empty fibre; fibre with a zero-dimensional leg | 6; 1; 0 | as SpectralPointsOfPlacedTensors §1.1 | new |
| `l2OpNorm` | no columns; a permutation matrix; (1/√2)[[1, 1], [1, −1]] over ℝ | 0; 1; 1, against √2 for the max norms | the ℓ² norm, not the max norm, makes the gluing and Hadamard steps cost 0 | new |
| ℓ² size (2.5 Check) | T = (3, 4), scale λ | soft at width λ/2 of (λ ln 3, λ ln 4) = (λ/2)·ln 25 = λ ln 5; at width 0, λ ln 4 | correction λ/2 forced | none |
| `isPrice_iff_isArchLocalPrice` | ℓ² size P = λ·ln of the ℓ² norm, W = 0, flag on | (2) norms multiply under ⊗; (4) operator norm bound; (5) equality on disjoint supports; (6) regrouping keeps the norm | price, and its bits satisfy every field of `IsArchLocalPrice` | new |
| `IsArchLocalPrice.move` | q = 1; q = 0 | cost log₂ 1 = 0, so equality both ways; q = 0: both grouped tensors zero, both sides ⊥ | consistent with `eq_bot_iff` | none |
| 9.4 against RadonTransform §6.1 | n = 3, q = s = 0, τ = 2, f₀(r) = 1/(π r⁴) | 2π·∫_2^∞ r/(π r⁴) dr = 1/4 = τ⁻² | agree | provenance bullet (F05) |

## Beyond the filed text

- 1.4(b) states the sharper bounds with 4 beside the filed bounds with 10.
- Suggested.lean names the grouping of legs (`groupAlong`) and the ℓ² operator norm (`l2OpNorm`). The filed text uses both in prose only.
- `IsArchLocalPrice` makes two conditions explicit fields: padding invariance, and the width-function conditions on W. The filed text has them through "function of placed tensors" and "width function".
- The 6.2 Check records the counterexample to the unpremised rules.

## Doubts about the filed text

- Filed §6(1) omits the premise g ← h (c) of the shift and product rules (corrected: F01). The source takes it. Nothing else new.

## For the maintainer

- **F03.**
  - The review asks for supplier additions cited by id. The package section check refuses a citation of this package's own addition (the probe under F03).
  - The five statements are therefore stated here, in their suppliers' generality, each saying where it belongs.
  - Each can be ported verbatim, with this roadmap's citations repointed, once the section check applies a package's own additions or the sections are added to the suppliers directly:
    - 1.2(c) → SpectralPointsOfPlacedTensors §8.4;
    - the definition in 2.5 and 7.4(m) → ArithmeticTensorPrices §§8.6–8.7;
    - 9.2(i) → MeanWidthAndCauchyFormulas §3.4;
    - 11.5(6) → InfinitelyDivisibleLawsAndTriangularArrays §3.8.
- **New Lean names:** `groupAlong`, `l2OpNorm`, `IsArchLocalPrice`, `isPrice_iff_isArchLocalPrice`. No section id changed.
- **SpectralPointsOfPlacedTensors.** Its Suggested.lean, at the head of its open pull request, calls the grouping of 1.1 not statable at the pins. `groupAlong` here shows it is.
- **The scope question** of the review (9.2 and 11.5) is left to the maintainer. No change was made for it.

## Filed text

| filed section | README | status |
|---|---|---|
| §1(b), bounds with 10 | 1.4(b) | same (F04: carried as filed; the bounds with 4 stated beside them) |
| §1 Needs, the addition to SP §8.1 (Gaussian formula) | 1.2(c) | moved: stated in 1.2, belongs with SpectralPointsOfPlacedTensors Layer 8 after §8.3 (F03) |
| §2(e), the archimedean dictionary | 2.5(e) | reworded: three clauses, as in 2.4(d) (F02) |
| §2 Needs, the addition to AP §8.4 (archimedean local prices) | 2.5 | moved: stated in 2.5, belongs with ArithmeticTensorPrices Layer 8 after §8.5; the section check refuses a citation of this package's own addition (F03) |
| §6(1), shift and product rules | 6.2(1) | corrected: F01 (filed "g + a ← h + b (c + a − b); g ⊗ g′ ← h ⊗ h′ (c + d) if g′ ← h′ (d)"; now with the premise g ← h (c)) |
| §7 Needs, the addition to AP §8.1 (large-width and countable soft maxima) | 7.4(m) | moved: stated in 7.4, belongs with ArithmeticTensorPrices Layer 8 after §8.5 (F03) |
| §9 Needs, RadonTransform §6.1 | 9.4 route | reworded: cited in the 9.4 route as the general formula, not on Needs, since RadonTransform is not in the merge order (F05) |
| §9 Needs, the addition to MW §3.1 (invariant measures) | 9.2(i) | moved: stated in 9.2, belongs with MeanWidthAndCauchyFormulas Layer 3 after §3.3 (F03) |
| §11, hinge determination | 11.5(6) | same (only the sentence on where it belongs changed, F03) |
