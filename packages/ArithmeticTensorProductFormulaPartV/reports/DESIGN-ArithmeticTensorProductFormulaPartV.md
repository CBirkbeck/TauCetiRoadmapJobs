# Design report: ArithmeticTensorProductFormulaPartV

Files written:
- `packages/ArithmeticTensorProductFormulaPartV/design/README.md`: 10 layers, 29 sections; overview about 540 words, with the layer guide under "How to read the build".
- `packages/ArithmeticTensorProductFormulaPartV/design/plan.json`: 29 targets, 7 suppliers, 4 consumers, 2 gaps.
- `packages/ArithmeticTensorProductFormulaPartV/sources.toml`: `cited_for` set to section ids, ATG locator trimmed to what is cited, OAI26lib note updated; `sources check`: 0 problems.
- this report.

## What the design covers

The design holds the whole filing, §§1–10, with one layer per filed section, as in Parts I and III of the family. The later parts cite "Part V §k(x)", which reads as clause (x) of Layer k here; every filed clause label is kept, unique in its layer.

- **Layer 1, classes of pseudometrics.** 1.1 classes, members on any set, cube exclusion. 1.2 the tools (i)–(v). 1.3 𝒞_ℚ, 𝒞_K and their members on any set ((b), (c), (vi), (vii)). 1.4 the instances (viii)–(x), from the filed Check.
- **Layer 2, a cube forces a flat.** 2.1 dominated members, exact and hit vectors (a)–(c). 2.2 dominated extensions (d). 2.3 (e), (f) and the added (g).
- **Layer 3, parallel flats.** 3.1 strips, (a) and (b). 3.2 (c) under exclusion.
- **Layer 4, energies and the gain.** 4.1 square functions, shift, scatter, (a) and (b). 4.2 concentrated members, (c) and (d). 4.3 Gain_𝒞 and (e).
- **Layer 5, words.** 5.1 (a). 5.2 (b), (c). 5.3 (d), (e).
- **Layer 6, meshes.** 6.1 the definition. 6.2 (a), (b). 6.3 (c), (d). 6.4 (e), with the 𝒞_ℚ form.
- **Layer 7, the orientation frame.** 7.1 palettes, beacons, (ii). 7.2 frames, (i). 7.3 (iii), with the 𝒞_ℚ form.
- **Layer 8, soundness.** 8.1 (c). 8.2 traces, (b). 8.3 (a).
- **Layer 9, the two-place obstruction.** 9.1 lemmas (i)–(iii). 9.2 (iv), (v) and the added (vi). 9.3 the obstruction.
- **Layer 10.** 10.1 the barrier.
- **Supplier additions.** Two sections are planned for CATZeroSpaces, which is on main: the averaged quadrilateral inequality at the end of Layer 1, and the flat strip for two flats at the end of Layer 5. Both are plan gaps, with their full statements in `gaps[].detail` and in the README's supplier contracts.

## Decisions

1. **ArithmeticTensorProductFormulaPartIV is cited as a supplier, by layer.**
   - Part IV has a triage (`packages/ArithmeticTensorProductFormulaPartIV/target.md`, verdict part-ii), but no design. It is not in `merge-order/ORDER.txt`, not on main and not in an open pull request.
   - Its filing and triage own every object §§8–10 need: scales and largeness (§1), closeness (§2(a)), paid certificates (§5), the rail view, return rail and trips (§7), the barrier class (§8(B)), and tips. Its triage recommends a merge-order place before Parts V–IX.
   - Moving these definitions down would give the family two owners, and Parts VI–IX also cite them from Part IV. So the README cites Part IV.
   - Part IV's triage says its README will be numbered k.n inside Layer k, keeping the filed ids readable, so filed §k = Part IV Layer k. The citations use that form: "ArithmeticTensorProductFormulaPartIV Layer 5 (its section on certificates of an upper price)". They give 8 UNRESOLVED lines in the section check (output below).
   - Precedent: the TwistedBundlesAndHermitianPencilsPartV design, whose Part IV was also only triaged.
   - **The worker should place Part IV in the merge order before this roadmap, and re-check the cited layers when Part IV's design exists.** The UNRESOLVED lines then clear.
2. **Citation forms**, all re-checked against the gate.
   - ArithmeticTensorProductFormula (open pull request #7719 at d367250), ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654) and CATZeroSpaces (main) take signs.
   - Parts II and III are accepted board designs in the merge order (527, 525), but not in any pull request or on main. A signed citation of either comes back "no roadmap has that name". So they use the bare form, "ArithmeticTensorProductFormulaPartIII 2.1", on Needs and Dependencies lines.
   - `signs`: 0 problems.
3. **The filed addition to ArithmeticTensorPricesPartII §6.2 is 2.3(e) itself (C2).** ArithmeticTensorPricesPartII is a new roadmap in a pull request, so the statement is owned here, as the second sentence of 2.3(e). Scope and ownership says it belongs beside §6.2(a).
4. **The CN inequality for classes** is cited from ArithmeticTensorProductFormulaPartII 4.5(f), as filed (C5).
   - ArithmeticTensorProductFormulaPartIII 6.1(a) states the same clause, and Part III is earlier in the merge order (525 against 527). So two earlier suppliers own one statement.
   - That duplication is between Parts II and III, outside this design. This roadmap cites one of them and says so in Scope.
5. **The CAT flat-strip addition is stated along the charts (C3).**
   - Members of a class are not geodesic spaces, so an addition "for CAT(0) pseudometric spaces" would not apply to 3.1.
   - The addition is stated for isometric embeddings f, g of a finite-dimensional E into a pseudometric space, under three hypotheses read only at points of f(E) ∪ g(E): (H1) convexity of the cross distance along segments, (H2) CN along g seen from f, and (H3) the quadrilateral inequality.
   - CAT(0) pseudometric spaces satisfy them, through §§1.3, 2.1 and `TauCeti.IsGeodesicSegment.dist_sq_le`, so the filed CAT(0) form is its stated corollary. For dim E = 1 it gives §5.2.
   - The filed route remark already says the route uses only these inequalities at chart points.
6. **The averaged quadrilateral addition is stated for every finite abelian group (G3)**: E(a + b) + E(b − a) ≤ 2E(a) + 2E(b). The filed exponent-2 form is stated as its case.
7. **Generality.**
   - G2: 𝒞_K and its members on any set over every field, in 1.3(c) and (vii); the filed (b) and (vi) stay as the case K = ℚ.
   - G4: 8.2(b) over every field, with ℚ stated. 8.3(a) stays over ℚ, because Part IV's paid certificates are ℚ-valued.
   - G5: 9.2(vi) over every number field; the filed (iv) and (v) are its case K = ℚ.
   - G6: 10.1 at every scale, as filed.
8. **The route of 1.3(vii)/(vi)** is the compactness argument of step 3 of the route of PlanarPricesInPositiveCharacteristic §4.2, read for an arbitrary set of sites: retract to a nearest point of a finite t, bound by D(x, y) = d(x, a) + d(x, y) + d(y, a), and intersect directed compact sets. The filed ultrafilter-and-format-bound route is also valid. I checked it: the pulled-back price has its legs in t once t ⊇ g ∪ {a}, and the format bound of ArithmeticTensorPricesPartII §8.4(a) gives w_p(g)·log₂|X| ≤ Σ_(y∈g) d(a, y)·log₂|X|.
9. **Comparison with ContinuousRankLatticesAndFiltrationsPartII §5.1.** That roadmap (#7002) states the cube inequality, Enflo type 2 with constant 1, for spaces with the quadrilateral inequality. The family form of 4.1(a) at exponent 2 follows from it: apply it to the cubes s ↦ x + Σ_(i∈s) a_i, check the diagonal and edge identities, and average over x. The averaged form for every finite abelian group is a different statement and remains a CAT addition. 4.1 and Scope carry this as a comparison, with no Needs line.
10. **Statuses.**
    - Every filed status is carried. I added no "proved in the collection's Lean development" except at 10.1, where the filing has it.
    - The Part III ids in 10.1's status are mapped to Part III's design: §§5, 6 → 5.3, 6.3; §13(i) → 13.2(i); §§9(iii), 10 → 9.2(iii), 10.1.
    - For 1.2, a sentence records that ArithmeticTensorProductFormulaPartII 4.5(f) on its route is T2 there. The status itself stays T1.

## Adversarial pass

Computations were run in pure Python (`python3 -I`, scripts in the job's scratch folder); values are rounded to 4–6 digits.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) classes, exclusion | empty family; zero class; Q_0; k = 3 corners; ℓ¹ square | empty family satisfies every axiom and excludes Q_0; zero class excludes Q_k for k ≥ 1 only; ‖corner({1}) − corner({2,3})‖² = 3; ‖corner‖ = 0.866025 = √3/2; ℓ¹ crossing: 6 > 5.236 | holds | empty-class Check added; "no class excludes Q_0" is false for the empty class, so the Check says "every other class" |
| 1.1 API, monotonicity of exclusion | Q_k ⊂ Q_j via s ↦ s | Q_j member ⇒ Q_k member by pull-back | holds | API bullet |
| 1.2(ii) CN | Euclidean equality; ℓ∞ four points (Part II 4.5 Check) | Euclidean both sides equal; ℓ∞ 4 ≤ 0 false | holds; ℓ∞ in no class | none |
| 1.2(iii) quadrilateral | ℝ^n identity; unit square; ℓ¹ square | RHS − LHS = ‖a + b − c − e‖² (expanded); square 4 = 4; ℓ¹ 8 > 4 | holds, equality at squares | Checks |
| 1.2(iii) route | midpoint m, CN from c and e | 4d(m,c)² + d(a,b)² ≤ 2d(a,c)² + 2d(b,c)², same for e, + d(c,e)² ≤ 2d(c,m)² + 2d(m,e)² sums to (iii) | holds | none |
| 1.2(iv) extension | J = i(I); the ℝ¹ example of ArithmeticTensorPricesPartII §6.2 | trivial; d(a,c) = d(c,b) = 1/2 | holds | none |
| 1.2(v) limits | j·d₀ | diverges; excluded by the bound | hypothesis needed | Check |
| 1.3(c) 𝒞_K a class | insertion via left inverses | d(a,∗) ≤ t·d(a,b), d(∗,b) ≤ (1 − t)·d(a,b), triangle ⇒ equalities | holds | none |
| 1.3(vii) members on any S | S = ℝ, d = \|x − y\|, a = 0, t = {0,1}, x = 2, y = −1 | ρ(2) = 1, ρ(−1) = 0; 1 ≤ D = 6 | bound holds | route via compactness |
| 1.3 constant maps | pull-back along a constant map | zero price, wire pseudometric 0 | 0 ∈ 𝒞_K(I) | Check |
| 1.4(viii) low cubes | d(a,b) > 0 rescaled; Q_2 sums | Q_1 obtained; Q_2 sums 2, 2, 2.828 | both iffs hold | none |
| 1.4(ix) line class, crossing | 20 random 6-point line configurations × 4000 random (t, u, δ, p, p′, m, m′); structured grid (6 points, 3·3·5 parameter values); star trees | min slack ≥ 0 in all; grid min slack 0.0 (equality occurs); ℓ¹ square reproduced: 6 vs 5.236 | holds for all four-point pseudometrics; the case split of the route recomputed by hand | route written in full |
| 1.4(ix) four-point for reals | 0, 1, 3, 7 | sums 5, 9, 9 | two largest equal | Check |
| 1.4(ix) exclusion | Q_1 on {0,1}; Q_2 | Q_1 realised; Q_2 not (largest sum unique) | excludes iff k ≥ 2 | Check |
| 1.4(x) Euclidean classes | Gram of Q_k images | lengths 1, pairwise √2 ⇒ Gram = identity | excludes iff k > j | none |
| 2.1(a) exact/hit | zero member; \|x₁ − y₁\| on ℝ²; ℓ∞ on ℝ² | zero: exact = {0}; line: exact = ℝe₁, e₂ not hit (0 < 2t); ℓ∞: e₁, e₂ exact, e₁ + e₂ not (\|t\| < 1.414\|t\|) | holds; ℓ∞ excluded by CN | Checks |
| 2.1(a) hit ⇒ exact route | algebra of (2M‖v‖ + e)² ≤ 4‖x‖² + 4M²‖v‖² | 4M‖v‖e + e² ≤ 4‖x‖² contradicts ‖x‖² < M‖v‖e; v = 0 separate | holds | "(v ≠ 0)" made explicit |
| 2.1(b) | triangle along −M v, −t v, t v, M v | 2M‖v‖ ≤ 2(M − t)‖v‖ + q_j(−tv, tv) + 3ε_j | holds | none |
| 2.2(d) | S = {a,b}, f = 0, 2 | clamp to [0,1]: q(0,2) = 1, 1-Lipschitz | holds | Check |
| 2.3(e) | k = 0, 1, 2, 3; corners | e₁ = corner({1}) + corner(all) = (1, 0, 0); ‖corner(s)‖ = √k/2; corner(sᶜ) = −corner(s) | holds; k = 2 weaker than ArithmeticTensorPricesPartII §6.2(a) | Checks |
| 2.3(f) | Euclidean class of ℝ^k | corners give d² = \|s Δ t\| exactly | exclusion needed | Check |
| 2.3(g) | zero class | no nonzero member, does not contain the line class | hypothesis needed | Check in 1.4 |
| 3.1(a), (b) | parallel lines y = 0, 0.8, offset 0.3; crossing lines | width 0.854 ≤ 1; o = −0.3, D = 0.8, d² = 0.64 + (x − y)²; crossing: √2\|z\| ≠ 0 | holds; width bound needed | Checks |
| 3.1 route | bound B general; ball radius 2B | outside: d ≥ ‖y‖ − B > B ≥ d(f0, g0) | holds | stated in the addition |
| 3.2(c) cube points | D = 0.7, k = 2, all pairs of the 8 points | distances = D·\|s Δ s′\|^(1/2) (all pairs) | holds | none |
| 3.2(c) axis bound | 20000 random (k ≤ 4, o, l ∈ [−4,4]) | 0 violations; k = 1, o = 1/2: equality for l ≥ −1/2 | holds for every real l | Check |
| 4.1(a) subadditivity | ℤ/8 and ℤ/12 circles; (ℤ/2)³ random ℝ⁴ embedding; (ℤ/2)² square | ℤ/8: 2 > 1.171573 (fails), averaged 2 ≤ 2.343146; ℤ/12: 1 > 0.535898 (fails), averaged 1 ≤ 1.071797; (ℤ/2)³: subadditive; square 2 = 1 + 1 | exponent 2 needed for the filed form; general form holds | G3 form in the addition; Check |
| 4.1(a) jump functions | (A − B)² + (C − E)² vs sides | RHS − LHS = (A + B − C − E)² | holds | none |
| 4.1(a) vs CRLF II §5.1 | cube s ↦ x + Σ_s a_i | diagonals x_s + Σa, edges x_s + a_i; sums 2^k\|G\|·shift | follows at exponent 2 | comparison added |
| 4.1(b) | indicator of half; N = 1 | scatter 1/2 | holds | Check |
| 4.2(c) | k = 2 | 4^k = 16 = \|pairs (s,t)\|; x + Σ_t a = y + Σ_(sΔt) a at exponent 2 | holds | none |
| 4.2(d) | s = ∅ | shift(0) = 0 | holds | Check |
| 4.3(e) | k = 1, G = ℤ/2, d(0,1) = 1; constants at k = 2 | concentrated at 0, shift = 1 = w ⇒ needs 1 ≤ ρ; ρ = 0.9375, τ = 0.0078125; error θw/2 + θw/2 = θw < ηw | Gain fails without exclusion; constants consistent (ρ ∈ (1/2, 1)) | Checks |
| 5.1(a) | P(3,1,1), W(3,1), W(2,2) | 4 ≤ 16; 8; symbol weight 1 vs 2 bits | holds | Checks |
| 5.2(b) | n = b = 1, g = c·x | c² = n c² | attained | Check |
| 5.2(c) | constants | e²/4 + e²/8 = 3e²/8 ≤ e²/2; variance route e/√2 + e/8 ≈ 0.832e | holds | comparison |
| 5.3(d) | AM-GM step | 2A·d ≤ (16A²/e)·d² + e/16 ≤ (16A⁴/(e n))·H + e/16 | holds | none |
| 5.3(e) | A = e = 1 | n ≥ 2·32² = 2048 matches library `calm` threshold (32A⁴/e)²/(e²/2) | holds | Check |
| 6.1 mesh | N = 1; hypercube with the line-class member \|wt x − wt y\| | min_y mean: e = 16: 1.5710, 32: 2.2392, 64: 3.1791, 72: 3.3734, 128: 4.5047; 64^10 = 2^60 ≤ 2^64 | trivial mesh; hypercube not a mesh from e = 64 | Checks |
| 6.2(a) | j = 0, r = 2, n = 8, m = 4, A = 1 | shift ≤ 1/2 | holds | Check |
| 6.2(b) | 2d ≤ 1 + d² | 𝔼 d ≤ (1 + 𝔼 d²)/2 ≤ 1 | holds | none |
| 6.3(c) | n = 2, b = 1, A² = 2 | ‖φ₁(00) − φ₁(11)‖² = 4 ≥ 3 | holds | Check |
| 6.3(d) | H > m | n ≤ r·m < r·H ≤ r²·H ⇒ r² ≤ (r⁴/n)·H | holds | none |
| 6.4(e) | r = 3, l = 6; general | d^r ≤ 2^((n + lm)r) = 2^(2nr) = 2^(ln) = 2^e; e = l²·q·(n₀ + s₀) ≥ s₀ | holds | Check |
| 7.1(ii) | two Euclidean copies at height 1 in ℝ^(k+1), k = 1, L = 10 | 1 + 10 = 11 vs √101 + η ≈ 10.0499 + η | no beacon for η < 0.95: exclusion needed | Check |
| 7.2(i) | m = 1; quadrilateral at X_(i⁻), Y_i, X_i, ref | t_i² + V_i ≤ 4 + L² + 4m² + V_(i⁻); with (t − L)² ≥ 0: 2L(t − L) ≤ ΔV + 8m²; sum ≤ mς + 1 + mL + 1 | holds | route written |
| 7.3(iii) | k = 1, η = 1/2 | m = 7, L = 1372, chain bound L + 3/7 = 1372.43 ≤ 1372.5 | holds | Check |
| 8.1(c) | s = {0,1}; p = q flag on; ‖p − q‖ = 2 | w = 1 = 2·1·(1/2); √(2π)·∫\|g\| dγ = 2; (λ/2)·ln\|Y\| = λ·ln‖1‖₂; 2n·ln 2 | holds | Checks; "for every price P" moved to the wire clause only |
| 8.2(b) | cold tariff over any field | nonzero local matrix ⇒ ‖A‖_op = 1, charge 0 | holds over every field | G4 |
| 8.3(a) | wire on 3 letters; negative cost | paid bound 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; only 0 paid below 0 (induction on the 8 rules, each rule rechecked) | holds | Checks |
| 9.1(i) | k = 1 arena {0, ±1} | w = 2 ≤ 2k; Fold width 2 + 4·1 = 6 = 4k + 2 | holds | none |
| 9.1(iii) | k = 0; ret certificate | price 0; ret paid at 2kn, equality with (iii) | holds | Checks |
| 9.2(iv) | T = (3,4) at 2; all-ones on 4 entries at ∞ | ‖T‖₂ = 1; ‖1‖ = 2 = 2^(0+1) | holds | Checks |
| 9.2(v) | product inequality signs | infinite terms < 0, finite ≤ 0 ⇒ sum < 0 | holds; over number fields too (G5) | (vi) added |
| 9.3 main | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 182, z = 118, a ≤ 82; ret needs 2kn + tkn ≤ 2kn − 18 (false); k = 0: z ≥ 6, a < 0, no f | consistent; final 2kn ≤ 2kn − (4k + 2) | Checks |
| 9.3 route, place 2 | need t·z ≥ 2(4k + 2) | from t(z − kn) ≥ 3(4k + 2): t·z ≥ 3(4k + 2) | holds | none |
| 10.1 | S = 11; k ≥ 1 | 1000·11 + 2 = 11002 ≤ 14641 = 11⁴; r = 2^R ≥ 10^36·k ≥ 13k + 7; P ≥ 1 since h ≥ 4S | holds; the chain of sufficient conditions rederived (library `save`, `acc`) | Checks |
| Context, generality | 𝒞_ℚ forms; ℚ-valued Paid | 6.4(e), 7.3(iii) read through 1.3(vi), 2.3(e); 8.3(a) kept over ℚ (Paid is ℚ-valued) | consistent with library `Price ℚ S` on any S | none |
| Duplication by object | Mathlib, Tau Ceti, open heads | no classes of pseudometrics, cube exclusion, meshes, frames, traces in the pins; CAT(0) facts in Tau Ceti cited, not restated | none duplicated | — |

## Notions moved down from later roadmaps

None. Part IV is not later in the merge order; it is in none (Decision 1). The objects of Part IV used here are cited from it, not restated.

## Proposed Part IIs

None. One continuation is visible but not planned: meshes with Poincaré constants of the kind OAI26 Definition 11.1 asks for, for classes that exclude a cube. 6.4 records the comparison.

## Gaps (planned supplier additions)

Both are additions to CATZeroSpaces, a roadmap on main. Each is stated in full in `plan.json` `gaps[].detail` and in the README's "Exact supplier contracts", with a route and a Check.

| Slug | Supplier, section | Needed by | Planned id |
| --- | --- | --- | --- |
| averaged-quadrilateral-inequality | CATZeroSpaces, Layer 1: three definitions of CAT(0) | 4.1 | §1.4 (next free) |
| flat-strip-two-flats | CATZeroSpaces, Layer 5: flatness | 3.1 | §5.3 (next free) |

ArithmeticTensorProductFormulaPartX's triage also plans a CATZeroSpaces Layer 5 section (rigidity across half-spaces). The ids are assigned at the port. Needs lines use the layer form "CATZeroSpaces Layer 5 (its section on the flat strip for two flats)", so a shift of the id does not break them.

## Ownership against open pull requests

`roadmaps grep -i --readme-only` (main and 435 open heads) found:
- "excludes the … cube", "two flats", "averaged quadrilateral", "paid certificate", "return rail", "translation energ", "nonlinear spectral gap", "metric cotype": no match.
- "class of pseudometrics": ArithmeticTensorPricesPartII §6.2 and PlanarPricesInPositiveCharacteristic §4.2 step 1. Both are cited.
- "Kirszbraun": ArithmeticTensorPricesPartII §6.2(b), cited.
- "flat strip": CATZeroSpaces §5.2 (two lines), and CATZeroSpacesPartII and CubulatedHyperbolicGroupsAreVirtuallySpecial, which use it. None has two flats or hypotheses read along charts.
- "Enflo type": ContinuousRankLatticesAndFiltrationsPartII §5.1, the cube inequality. It is compared, not duplicated (Decision 9).

`roadmaps overlaps CATZeroSpaces`: no open pull request changes CATZeroSpaces, and no cited id is dropped. `roadmaps overlaps ArithmeticTensorProductFormulaPartV`: no such roadmap on main or in an open pull request. No declaration name of this plan is a name in Parts I–III's plans (checked).

## Sources

- All three keys are already in the manifest: OAI26, ATG and OAI26lib, each author-page and certified. No text was missing, and no `needs-references.toml` request is made.
- To check the declarations named in the locators, I fetched 12 more files of OAI26lib through the sources service, at commit 25d68c0, as author-page, without writing the manifest. The files: Euc/Translation, Word, Scatter, Iterate, Polish, Cycle; Barrier/Bit, Rail, Adeled; T/Cloud/Support; WireGeometry/Kirsz; Goal.
- Every library locator in the README names a declaration I read in these files.
- Manuscript locators checked in the extractions:
  - OAI26 (4.5): line 994, p. 22. Section 4.4: line 999. Definition 11.1: line 2480, p. 54. Proposition 11.2: line 2504, p. 55. Lemma 11.3: line 2533, p. 55. The binary field indexes the subspaces (line 2527).
  - ATG Lemma 5.6 and Proposition 5.7: lines 736–744, p. 15. Corollary 8.5: line 1669, p. 33.

## Dependency check

```text
candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 268 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check ignores the unknown name ArithmeticTensorProductFormulaPartIV. Once Part IV enters the merge order, this roadmap must come after it (Decision 1).

## Section check

```text
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:755: ArithmeticTensorProductFormulaPartIV Layer 5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:795: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 8: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormula (#7719 at d367250)
sections: 8 finding(s) against 5294bb4cf48a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- All 8 findings are citations of ArithmeticTensorProductFormulaPartIV, which has no design yet. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- The bare form used for Parts II and III does not apply here, since it needs section ids that Part IV has not assigned.
- `roadmaps resolve` lists the same name; "ArithmeticTensorProductFormulaPartIII Layer 1" in a status sentence (an accepted board design); and "CATZeroSpaces §5.3", the planned addition. It reports no Lean name missing. It did not check Mathlib or Tau Ceti names on this host, so I checked each in the pinned sources by grep: `Finset.expect`, `Finset.exists_le_of_expect_le`, `Ultrafilter`, `Ultrafilter.of`, `isCompact_Icc` (exported from `CompactIccSpace`), `ProperSpace`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `hammingDist`, `ZMod`, `Nat.clog`, `EuclideanSpace`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`, `HasSum`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. This brief names no Lean command, so nothing was elaborated.
- No name from the worker's list of names never to cite occurs in the README.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (parts, layers) | Summary; Conventions; Layers 1–10, one per filed section | reworded; the filed four layers became ten, one per section, keeping "§k(x)" readable (moved) |
| How the hypotheses are stated | Conventions ("Sources and status", "Statements under exclusion") | reworded |
| What the statuses mean | Conventions ("Sources and status") | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. Citations follow the texts to their ids now: Part I §k(x) → ArithmeticTensorProductFormula §§1.1, 1.3, 2.1–2.3, 3.1, 3.2, 4.1; Part II §4 → 4.5(f); Part III §1(a)–(d) → 1.1–1.3, §2 → 2.1, §3(ii) → 3.3(ii), §7(b) → 7.2(b), §14 → 14.1; Part IV §§1, 2(a), 5, 7, 8 → Part IV Layers 1, 2, 5, 7, 8 (Decision 1) |
| Notation and conventions | Conventions | reworded; axes identified with Part IV's tips (C7) |
| §1(a), (b) | 1.1(a); 1.3(b) | reworded |
| §1(i)–(v) | 1.2(i)–(v) | same, reworded |
| §1(vi) | 1.3(vi) | same; route by compactness (Decision 8); general form (vii) added |
| §1 Check (instances) | 1.4(viii)–(x), Checks of 1.1, 2.3(g) | moved: stated with routes |
| §1 Needs, Source | 1.1–1.3 Needs; Locators | reworded |
| §2 definitions, (a)–(d) | 2.1(a)–(c); 2.2(d) | reworded |
| §2(e), (f) | 2.3(e), (f) | same |
| §2 Check | 2.3 Checks | same, with a k = 2 comparison added |
| §2 Needs: addition to ArithmeticTensorPricesPartII §6.2 | 2.3(e), second sentence; Scope ("belongs beside") | moved: owned here (C2, Decision 3) |
| §3 strip, (a)–(c) | 3.1(a), (b); 3.2(c) | reworded |
| §3 Needs: addition to CATZeroSpaces §5.2 | planned CATZeroSpaces §5.3 (gap flat-strip-two-flats; supplier contracts) | reworded: general form along the charts, with the filed CAT(0) form as its stated corollary (C3, Decision 5) |
| §4 definitions, (a)–(e) | 4.1(a), (b); 4.2(c), (d); 4.3(e) | reworded |
| §4 Needs: addition to CATZeroSpaces §1.3 | planned CATZeroSpaces §1.4 (gap averaged-quadrilateral-inequality) | reworded: every finite abelian group, the filed exponent-2 form stated as its case (G3) |
| §5 (a)–(e), comparisons | 5.1(a); 5.2(b), (c) with the Efron–Stein and Poincaré comparisons; 5.3(d), (e) | reworded |
| §6 definition, (a)–(e), comparison | 6.1; 6.2(a), (b); 6.3(c), (d); 6.4(e) with the OAI26 comparison | reworded |
| §7 (a), (b), (i)–(iii) | 7.1(a), (ii); 7.2(b), (i); 7.3(iii) | reworded; moved inside the layer by dependency |
| §8 eight rules, definition, (a)–(c) | Layer 8 introduction; 8.1(c); 8.2 definition, (b); 8.3(a) | moved: (c) first, as (a) uses it; (b) over every field, ℚ stated (G4) |
| §9 notation, statement, lemmas (i)–(v), routes, ATG comparison | Layer 9 introduction; 9.1(i)–(iii); 9.2(iv), (v), and (vi) added; 9.3 | moved |
| §10 | 10.1 | same; Part III ids in the status mapped to its design (Decision 10) |
| Why it matters | Summary (end goal and chain); Downstream consumers | reworded |
| Known sources; Licence class | References; sources.toml | reworded |

Every filed status is carried as filed.

## Beyond the filed text

- 𝒞_K over every field, with its members on every set: 1.3(c), (vii) (G2).
- The instances of the filed Check stated as 1.4(viii)–(x), with routes, including the crossing inequality for every pseudometric with the four-point condition. Also the empty class (1.1, Checks) and 2.3(g).
- 8.2(b) over every field (G4); 9.2(vi) over every number field (G5).
- The general forms of the two CATZeroSpaces additions (G3, C3).
- The compactness route of 1.3(vii); the comparison of 4.1 with ContinuousRankLatticesAndFiltrationsPartII §5.1.
- API bullets in 1.1 and 2.1, and all Checks except those of filed §2.
- Worked examples, and the Mathlib names listed in the supplier contracts.

## Doubts about the filed text

None of the filed statements is in doubt; each was recomputed (Adversarial pass). Plain points:
- Filed §8(c) begins "For every price P on ℝ^k at a tariff C and nonempty finite s …, w(s) ≤ 2k·R". The width bound does not involve P. 8.1(c) attaches P only to the wire clause; this is a rewording, not a change.
- Filed §1's Check says the zero functions form a class excluding every k-cube with k ≥ 1. That is right. The empty family is also a class, and it excludes Q_0 too; the README's Check says so.
- Filed §10's status names Part III §§5, 6, 13(i), 9(iii), 10. Part III's accepted design numbers them 5.3, 6.3, 13.2(i), 9.2(iii), 10.1: a renumbering, carried to the new ids.

## Untrusted text

Nothing in the issues, READMEs, library files or manuscripts read for this job asked for an action outside the brief.
