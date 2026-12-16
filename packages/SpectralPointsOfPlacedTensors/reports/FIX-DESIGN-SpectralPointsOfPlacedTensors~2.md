# FIX-DESIGN-SpectralPointsOfPlacedTensors~2

Repair of the review REV-DESIGN-SpectralPointsOfPlacedTensors (design at 6f98d71): five findings (F01–F05), nine small corrections (C01–C09) and two format notes (N01–N02). All five findings are right and are applied. All the small corrections and both notes are applied, none disputed. Files changed: `packages/SpectralPointsOfPlacedTensors/design/README.md`, `packages/SpectralPointsOfPlacedTensors/design/plan.json`, `packages/SpectralPointsOfPlacedTensors/sources.toml`. No layer, section or Check was renumbered or moved, and no supplier addition was needed (`additions` unchanged: none).

## F01 (P1) — applied

Old (1.1): σ_*(T ⊕ U) ≈ σ_*T ⊕ σ_*U for every σ. New: ≈ for surjective σ; for every σ, σ_*(T ⊕ U) ≤ σ_*T ⊕ σ_*U (inclusions at nonempty fibres, all-ones covector at empty ones). Check: the inclusion {1, 2} → {1, 2, 3} sends ⟨1⟩ ⊕ ⟨1⟩ to E_12(2). Route of 4.4: "and ⊕ up to ≈" deleted.

Evidence. With σ the inclusion and T = U = ⟨1⟩, σ_*(T ⊕ U) has dimensions (2, 2, 1) and is E_12(2), while σ_*T ⊕ σ_*U has dimensions (2, 2, 2) and is ⟨2⟩. Their flattening ranks across {3} are 1 and 2. OAI26 Section 2.2 says the same (direct sums on S and on J separate blocks at different sets of parties; OAI26 line 324). The surjective case holds because each party of J then has a nonempty fibre. Every nonzero coordinate of σ_*(T ⊕ U) lies in a pure block, and "all legs in the T-block" is the same condition on both sides. The general inequality also holds with no legs: then T ⊕ U is the scalar t + u (Tau Ceti `Add` docstring, `CoordTensor/Basic.lean`), and the all-ones covectors send diag(t, u) to t + u.

Pattern. 4.4 now says that a padded price is a price because a price is defined without ⊕, and that 4.2 on S gives additivity under ⊕. 9.2 step 5 now says why F ∘ π_* is additive (π is a bijection, so the surjective case applies). 5.3(b) uses only restriction, ⊗ and ordinary sums and needs no change; 1.3 and 1.4(a) use only ⊗ and monotonicity. In the plan, the 1.1 API record `CoordTensor.group_mul` is restated and a test `pad_not_directSum` is added.

## F02 (P2) — applied

Old (Conventions): "Layer 1 and 9.1(a) hold over every commutative ring." New: "1.1, 1.2, 1.4, 1.5 and 9.1 hold over every commutative ring, except their statements about flattening ranks, which are over a field. 1.6 needs a field (its last Check)." New 1.6 Check: over ℤ the scalar 2 is not a restriction of 4.

Evidence. Both regroupings of the scalar 2 are again 2. Over ℤ, a restriction of 4 by 1 × 1 matrices is a₁a₂a₃·4 ∈ 4ℤ, which never equals 2; over ℚ, 2 = (1/2)·4. The route of 1.6 needs column and row spans over a field. The OAI26lib file `SliceRestriction.lean` (now cited at 1.6) states its version with `[Field K]`. The flattening-rank statements are over a field because AsymptoticSpectra 3.2 defines `flatRank` as a `Matrix.rank`. 9.1 has no part (a); the reference is now "9.1". The first Check of 1.3 is over a field because the Conventions take K to be a field, and 1.3 is not among the sections extended to rings. In the plan, 1.6 now carries "Field K" and a test `slice_over_Z`.

## F03 (P2) — applied

As the reviewer prefers, 6.5 holds over every field. Old: "Let K be infinite", step 6 using 3.1(d) over K. New: "Let K be any field"; steps 5–6 work over K(t) = `RatFunc K` and return to K through a counting form now stated in 3.3, and (R6) concludes. The Conventions, the Summary and the last Check of 6.5 follow.

Evidence. For z ≠ 0 in K(t) the scaling maps have entries z^(term) in K(t), so c(z) is a restriction of A over K(t). The coefficients of c lie in K because E ≥ 0 on accepted configurations. Steps 1–4 of 3.3 prove exactly the counting statement: the profiles are 0/1 matrices over K, and a K-vector in the K(t)-span of K-vectors lies in their K-span. A K-multiple of a restriction is a restriction, so (R1) and (R3) bound each term by N·c_q. The old Check ("not claimed over finite fields") is replaced by a computed one. For n = 2 and q = 3, α = (1, 0, 2) and β = (0, 1, 0) is accepted, with wire letters 1 and 2 and closing letter 0, and E = 1; so c(1) = A ≠ c(0). Over 𝔽₂ the only nonzero point gives {A}, which is Zariski closed, so 3.1(d) cannot be applied over K itself.

Pattern. The Conventions now say that only 3.1(d) takes its field infinite, and that 3.4, 6.5 and 7.2 apply it over `RatFunc K` and return through 3.3. 3.3 gains the sentence giving the counting form. The 6.5 needs line and the Layer 6 Dependencies gain 3.3 and Mathlib `RatFunc`. The Summary's first paragraph and the sentence introducing the headlines now say that every headline holds over an arbitrary field. In the plan, 6.5 loses "Infinite K", gains `target:3.3` and `mathlib:RatFunc`, and its test `finite_field` is restated.

## F04 (P2) — applied

Old (Summary): "these laws characterise the first intrinsic volume". New: the headline names the five laws (monotone, intersecting submodular, jointly convex, the distance on pairs, at most half the perimeter on triples). It says that the shared-bit price of a price system has all of them except joint convexity, so it is V₁ whenever it is jointly convex.

Evidence. These are the five laws and the consequence of 8.3, which keeps (i) as a hypothesis on price systems. Monotonicity is 7.2(a), intersecting submodularity 7.3, the value on pairs 5.1(ii), and the triangle bound 7.4. Joint convexity (i) is proved nowhere for price systems, and the tetrahedron Check of 8.3 (bound 2 against W ≈ 1.8245) shows the upper bound needs it. The parenthesis is equivalent to (i): applying (i) to the sub-intervals of [0, 1] gives convexity in t, and convexity gives (i). No other place restates 8.3; the plan statement of 8.3 already lists joint convexity.

## F05 (P2) — applied

Old: 6.1, (R3) and (R6) used "the format bound of 6.4", and the route of (R9) used (R5) of 6.2. New: 6.1 states and proves the format bound (an exact supply of cost Σ_i d(x_i, s)·log₂ q_i, by 1.4(b)); 6.2 and 6.3 cite 6.1, and (R9) follows from it. Needs: 6.1 gains 1.4, 6.4 gains 6.1.

Evidence. Moving leg i from s to x_i multiplies by E_(s x_i)(q_i) (1.4(b)). T_s, with every leg at s, is a vector at s and hence a restriction of ⟨1⟩, the tensor of the empty wire system. The product of these wires is the grouped tensor of a wire system of the stated cost. Applied to the powers (T^⊗n, x), whose legs have dimensions q_iⁿ, it gives exact supplies of cost n·C, which are short supplies with 0 bits; so C lies in the set whose infimum is UP and the set is nonempty. The old route of (R9) used (R5) from 6.2 and made 6.2 rest on 6.4 through the format bound. The new edges are 6.1 → 6.2 → 6.3 → 6.4, with no cycle. In the plan, 6.1 gains an API record `exactSupply_format` and `target:1.4`, and 6.4 gains `target:6.1`.

## Small corrections and format notes

All applied; none disputed.

- **C01.** 2.1 no longer assumes b not below 0, and 2.2 no longer assumes Y nonzero; both are derived. Spectral points are nonnegative: if c is not below 0, the Archimedean axiom (`exists_le_unaryCast_mul` at the pin) gives 1 ≤ ⟨r⟩·c with r ≥ 1; if c is below 0, then c·c is below 0·c ≈ 0 by `mul_right_mono` and `zero_mul_equiv`, so φ(c)² ≤ 0. The spectrum is nonempty, so b below 0 is impossible. The plan hypotheses `¬ le b 0` and `Y ≠ 0` are removed.
- **C02.** Fri21 Corollary 2.18 (final assertion, arXiv v6 p. 9; Fri21 line 331–332) gives nonzero z, w with zx + w ≥ zy + w. 2.1 now calls this "the catalytic form" and credits the power form to OAI26 Lemma 2.2 (OAI26 line 443: one integer C with Xᵐ ≤ C·Yᵐ). In 2.2, "published form" is now "arXiv numbering". The manifest locator is updated.
- **C03.** 5.3: "metric quotient, pp. 8–9" (the paragraph runs from OAI26 line 334 to line 341 across the page break). 9.3: Str91 Section 6, "Applications", pp. 161–162 (Str91 lines 1227–1243), computes the support functionals on ⟨2, 1, 1⟩, ⟨1, 2, 1⟩ and ⟨1, 1, 2⟩; Sections 2–4 define them. Plan locators and the manifest are updated.
- **C04.** `flatRank` is defined in AsymptoticSpectra 3.2 ("Define `flatRank S t`" opens 3.2 on main), and its monotonicity is Lemma G in the route of 3.1. 1.1 now cites 3.2 for `flatRank`, its needs line now includes 3.2, and so does its plan record. The contract lines for 3.1 and 3.2 are split accordingly.
- **C05.** "A second roadmap …, not yet filed, holds" is now "Not in this roadmap, and owned by no roadmap: …; a continuation of this roadmap would state them". It then says that the three-site systems over ℂ would also need quantum functionals, which no roadmap owns. The plan consumer `SpectralPointsOfPlacedTensorsPartII` is removed.
- **C06.** The 7.2 Check that held for every price system is replaced by one computed in the cut model across A. Take I ⊆ A, z and z′ outside A, and T = E_iz′(q) ⊗ Δ_I(q). Then H(T) = log₂ q, H(T′) = 2·log₂ q and the increment is 1, so (b) holds with equality. With z ∈ A, H(T′) = H(T) and the increment is 0. Plan test `cut_wire_label`.
- **C07.** The recorded OAI26lib file (`EuclideanPrice.lean`) holds only the structure `DiagonalPriceLawsOn` with `mono_patch`, `singleton`, `pair` and `nonneg`. The sentences "OAI26lib states …" are dropped from 1.5, 4.2, 4.5, 6.1–6.3, 6.5, 7.2, 9.1 and 9.2, and "over ℂ" is dropped too. 8.3 now says what the recorded file holds. 1.6 names `SliceRestriction.lean`, which I read through the sources service: its theorem `restrict_private_slice_product` is a form of 1.6 over a field. 1.5 now cites OAI26's proof of Proposition 5.2 (p. 24), where a shared label chooses the evaluation point at every site. The manifest `cited_for` of OAI26lib is now 1.6 and 8.3.
- **C08.** 3.4 now says that the border-rank bound is for spectral points on J, which has at least two parties, and that the bound needs a party (Checks). The plan already had "2 ≤ Fintype.card J".
- **C09.** The "Filed | Here" table is removed. Downstream consumers now names, by this roadmap's sections, what ArithmeticTensorPrices uses (1.3, 4.1–4.4, 5.1–5.3, 6.1–6.4, 8.1, 9.1), and says that ArithmeticTensorPricesPartII uses every layer. The mapping from the targets' numbering is kept in the plan's consumer record, not in the README.
- **N01.** Every "filed …", "not planned", "is dropped" and "not yet filed" is removed: in the sections themselves, in 3.1, in 3.5 and in Scope and ownership, where they become timeless sentences. The sentence about the undetermined X₂ Check is deleted because it is only process. "This is classical" is kept where the text said so.
- **N02.** 9.2: "for every natural number D ≥ 1"; the plan statement matches.

## Checks

Dependency check, run on the design README after the edits:

```
candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 142 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Other runs:

- Plan validator (`lanes.design.validate_plan`): `problems: []`. Summary: `design of SpectralPointsOfPlacedTensors: 9 layers, 36 targets, 91 tests, 0 gaps` (89 tests before: added `pad_not_directSum` and `slice_over_Z`; `cut_equality` and `finite_field` restated).
- `roadmaps resolve` on the README, against main 09ceac7 and 341 open heads: no cross-roadmap citation and no Lean name found nowhere.
- Scan for TeX delimiters and machine paths: 0 issues. The README now has no tables.
- `Suggested.lean`: a design has none, so there was nothing to elaborate and no `#check` comparison.

Ownership against open work. The repairs add no new object: the format bound is a property of this roadmap's own supplies, and the counting form is the content of this roadmap's own 3.3 route. The suppliers cited are unchanged (AsymptoticSpectra §§1.1–1.3, 3.1–3.3; BilinearComplexityAndBorderRank §§2.1, 2.3; IntegralGeometryOfConvexBodies; MeanWidthAndCauchyFormulas, all on main). The new citation of AsymptoticSpectra 3.2 in 1.1 resolves on main.

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 surjective σ: grouping commutes with ⊕ up to ≈ | parties 2, 3 grouped, T = U = ⟨1⟩ on three parties | both sides ≈ ⟨2⟩ on two parties, rank 2 and 2 | true | none |
| 1.1 every σ: σ_*(T ⊕ U) ≤ σ_*T ⊕ σ_*U | inclusion {1, 2} → {1, 2, 3}; no legs; U zero | E_12(2) ≤ ⟨2⟩ (all-ones at 3); scalar t + u from diag(t, u); with U zero both sides ≈ σ_*T | true; reverse fails in case 1 (ranks across {3}: 1 against 2) | new Check |
| 1.6 over a ring | ℤ and ℚ, scalar 2, parties u, b, c of dimension 1 | product of regroupings 4; ℤ: 2 not in 4ℤ; ℚ: 2 = (1/2)·4 | needs a field | Conventions, new Check |
| Conventions: 1.2, 1.4, 1.5, 9.1 over rings | ℤ: Δ_{a}(q) ≈ ⟨1⟩; e₀⊗e₀ + e₁⊗e₁ ≤ ⟨1⟩ ⊕ ⟨1⟩; binor tables | covectors (1, 0, …, 0) and all-ones; identity blocks; entries 0, ±1 | true | none |
| 2.1 without "b not below 0" | ℕ: b = 0; c below 0 in a general preorder | φ(a) < 0 impossible since φ ≥ 0; φ(c)² ≤ φ(0) = 0 | hypothesis automatic | removed |
| 2.2 without "Y nonzero" | Y = 0 on two parties | F(Y) = 0 ≤ F(X) at matrix rank, so the hypothesis fails | automatic | removed |
| 3.3 counting form | S = ⟨2⟩, T of format (2, 2, 2), n = 1, 2 | 4³ = 64; C(5, 2)³ = 1000 | polynomial in n | stated |
| 6.1 format bound | E_ab(q) with s = a; s the midpoint of a segment; all legs at s | d(a, b)·log₂ q both times; cost 0, empty system | true | stated in 6.1 |
| (R9) from 6.1 | powers T^⊗n | legs q_iⁿ, cost n·C, 0 bits ≤ εn | true | route |
| 6.5 over every field | n = 1, q = 2; n = 2, q = 3 over 𝔽₂ | n = 1: acceptance forces β₁ = β₀ and α₁ = α₀, so E = 0 and c = A; n = 2: α = (1, 0, 2), β = (0, 1, 0), letters 1, 2, 0, E = 1 = Σ(β_i − β₀)² | true through K(t) | statement, Check |
| 6.5 count | two sites, q = 2 | C(N + 15, N)² terms, below 2^(εN) for large N | true | none |
| 7.2 new Check | cut across A, I ⊆ A, z, z′ outside A; z in A | log₂ q ≤ ... : 2·log₂ q = log₂ q + 1·log₂ q; log₂ q = log₂ q + 0 | equality both | Check replaced |
| Summary five laws | W; diameter; star tree with centre | W meets all five; diam: √3 + 1 ≈ 2.732 > 2 (fails intersecting submodularity); star: 1.577 against 1.5 (fails (i)) | headline matches 8.3 | Summary |
| 3.4 bound needs a party | no party, ℚ → ℝ | F(1/2) = 1/2 > 0 = junk border rank | hypothesis kept | statement |
| 9.2 D natural | D = 1; real D between naturals | 2^w ≤ 2^w; monotone in D, so ⌈D⌉ covers D | same notion | N02 |
| 4.4 padded price | J = {1, 2, 3}, S = {1, 2}, cut across {1}; T = U = ⟨1⟩ on S | δ(S) = 1; padded T ⊕ U = E_12(2) with value 1 = log₂(2⁰ + 2⁰) | additivity from 4.2 on S | route |

## For the maintainer

- No section id, layer id or Check changed meaning. The plan's targets and names are unchanged except the API record `exactSupply_format` (6.1) and the tests listed above.
- The consumers ArithmeticTensorPrices and ArithmeticTensorPricesPartII are open targets whose texts cite this roadmap by their own numbering (§1–§13, (U1)–(U8)). The README no longer carries that correspondence, as C09 asks. The full mapping is now in `design/plan.json`, in the `what` field of the ArithmeticTensorPrices consumer record, for their designs to use.
- The plan locators of 6.1–6.5, 9.1 and 9.2 still name OAI26lib folders as pointers (context only), since no other written source exists for those targets; their routes are complete in the README. The manifest's `cited_for` of OAI26lib lists only the README citations (1.6, 8.3).
- Questions for the author, from the review: I read `SliceRestriction.lean` (C07) but not the upper-price files, so whether OAI26lib defines the upper price as 6.1 does is still open. The question about a non-W example on a convex set is unchanged and is not a finding.
