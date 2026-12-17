# FIX-DESIGN-ArithmeticTensorPricesPartII~5

Repair of the findings of REV-DESIGN-ArithmeticTensorPricesPartII~4: one finding, four small corrections and two format notes. Files changed: `packages/ArithmeticTensorPricesPartII/design/README.md`, `packages/ArithmeticTensorPricesPartII/design/plan.json` and `packages/ArithmeticTensorPricesPartII/sources.toml` (the ATG entry only). No supplier addition and no new source.

## F01 (P2) — applied

4.3, step 1: "Let Ω be the space of these Gauss extensions" → "Let Ω be the closure, in the product topology, of the set of these Gauss extensions". The step says why Ω is compact (bounds uniform in t ≤ 1) and what its points are (closed conditions). New Check "Ω in step 1 is a closure".

The points of Ω are local prices over B with value e^(−s) at X_(s,m), the coefficient bound, and at most H on algebraic-integer tensors.

Evidence: the library takes a compact container of valid prices (OAI26lib, Beal/Gauss/Box.lean: `Box`, `existsValidBox`, `exists_box`, fetched at the same commit; worker extraction lines 28–39, 95–118, 165–185). It finds P₀ there (MeanFormula.lean, `cold`, lines 173–214). The uniform bound is `sample_bdd` (Box.lean, lines 150–163): if d·x is integral, then u(x) ≤ |d|_v^(−t) ≤ |d|_v^(−1) for t ≤ 1.

The same word was searched for in the plan: the 4.3 entry does not repeat the sentence. It gains the test `omega_closure`. Step 2 already says "closure".

## C01 (small correction) — applied

8.1, patch bullet. New sentences: ports 0–3 are read in cyclic order; a map is connected when its graph is; "a disk with s_1, …, s_k on the boundary in this order" means the library's area identity. Maps drawn in an oriented disk satisfy it; the converse is not claimed, and "disk" always means the identity.

Evidence: OAI26lib, Diagonal/Disk.lean, `Flow`, `Disk`, `area` and `vertexArea` (worker extraction lines 43–65); the module docstring (lines 23–27) asserts only the direction "in an oriented disk ⇒ identity". That direction was checked by a face-potential argument. Each internal edge contributes two opposite wedge terms, which cancel, and only the boundary polygon remains. A two-vertex example agrees (values in the table below).

The three uses of the phrase need no change: the patch rule's "legs in order on the boundary", the kit's assembly condition and the slab's "these stubs on the boundary in the order of the terminals" all read the defined phrase. The plan entry `PatchRule` was updated to match.

## C02 (small correction) — applied

5.1, locator: "elementary; no source states it, and OAI26lib … prove the analogue" → "ATG Lemma 5.2 (p. 12), an unrefereed manuscript, states that ⪯₂ (there ⪯_M) is a semiring preorder, which contains these three statements; the route is written here in full and does not rest on it. OAI26lib … prove the analogue for its simulations."

Evidence: ATG line 587 (Lemma 5.2) is under the running head "12 Arithmetic tensor geometry" (ATG line 560). ArithmeticTensorPrices 4.1 identifies ⪯₂ with ATG's ⪯_M (Definition 5.1).

The plan locator of 5.1 now has source ATG. In sources.toml the ATG entry now has the locator "Theorem 8.1 (p. 27); Lemma 5.2 (p. 12)", cited_for ["5.1", "7.2"], and one sentence added to its version_note. The Scope line on transitivity (owned here) is unchanged.

## C03 (small correction) — applied

4.3, step 1: "the product formula at i with s = {v₀}" → the product formula at the inclusion of a number field K′ ⊆ A containing i(K) and T's entries, with s = {w}, w | v₀. Its sample is one at (i, t, v₀) (step 2 of 2.3); n_w·loss ≤ t·arch_(K′)(T). The loss is taken at nonzero T.

The step also says that this is why 4.3 assumes the product formula at every embedding of a number field.

Pattern: route step 3 used "the product formula" in the same way, for every finite V. It now says: at the inclusion of K′, with s the places of K′ above V, keeping one place above each v as in step 3 of 2.3. Evidence: ArithmeticTensorPrices 12.1 states the product formula only for nonzero integral T over K. The library does the same descent (MeanFormula.lean, `charge_witness`, lines 111–117, through `descend`).

## C04 (small correction) — applied

5.1, step 4, before the case k < θn: "If Y = 0, then X = 0" (ArithmeticTensorPrices 4.2: the flattening rank of X is at most that of 0). Then every block with k ≥ 1 is 0 on both sides, and the block k = 0 is X′ ⪯₂ Y′. The case Y′ = 0 is symmetric.

5.1's *Needs* line, the Layer 5 Dependencies and the plan prerequisites now list ArithmeticTensorPrices 4.2. The supplier contract already lists 4.1–4.2.

## N01 (format note) — applied

8.3(b): "UP_ℂ(T) ≤ w + h for every tensor T of the format of Y" → "for every nonzero tensor T". "UP_ℂ(σa) ≤ w − g and UP_ℂ(σb) ≤ w + d" → "a = 0 or UP_ℂ(σa) ≤ w − g, and b = 0 or UP_ℂ(σb) ≤ w + d".

This matches the library exactly: `TP L 0 p` holds for every p, through the empty short supply (OAI26lib, Transcendence/Tensor/Price.lean, lines 73–84). So `Atom` admits a = 0 and b = 0 (Dual/Spec.lean, lines 41–44, 77–91).

The same pattern was found and repaired in six more places:

- **7.2.** "UP_ℂ(D) ≤ (w + h)n" → "… or D = 0". The library puts `TP` on D (Robust/Spec.lean, `RobustPrice`, line 67), and the Check "w = 0" already uses D = 0. 8.3(a) and 8.4(d) inherit this.
- **Conventions.** UP_ℂ is "defined, as there, on nonzero tensors" (SpectralPointsOfPlacedTensors 6.1).
- **2.2.** The hypothesis, the relay kernel R and the API now say "nonzero placed tensor".
- **9.2(a), (b).** Now "nonzero".
- **8.4(d), step 4.** Now "the nonzero tensors in their span".
- **plan.json.** The entries for 2.2, its API, 7.2 and 8.3 were updated to match.

## N02 (format note) — applied

9.0, conic profiles: "with log₂ 0 = −∞" → "with log₂ 0 = −∞ and 0·(−∞) = 0, so that the inequality holds trivially at T = 0". The plan entry for 9.0 says the same.

Of the two repairs offered, the convention was chosen. The reason: it also covers a nonzero T with ρ(T) = 0 in a profile that is not tight. On tight profiles, where conic is used, it agrees with the library's `Conic` (Score/Sectors.lean, lines 217–221: real logarithm, 0 at 0), since ρ ≥ 1 on nonzero tensors (9.0, step 2).

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 steps 1, 3 | ArithmeticTensorPrices 12.1 | open head | yes | product formula for nonzero integral T over K and finite s; a sample has u(ι(x)) = \|x\|_v^t and P ≤ H on u-integral tensors |
| 4.3 step 1 | ArithmeticTensorPrices 2.2 | open head | yes | arch in the degree normalisation, used for arch_(K′)(T) |
| 5.1 step 4 | ArithmeticTensorPrices 4.2 | open head | yes | X ⪯₂ Y with dyadic entries bounds the flattening rank of X across every nonempty proper A ⊂ J by that of Y |
| 5.1 locator | ArithmeticTensorPrices 4.1 | open head | yes | ⪯₂ is ATG Definition 5.1's ⪯_M |
| Conventions, 2.2, 7.2, 8.3(b), 8.4(d), 9.2 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | "all placed tensors are nonzero"; UP is defined there |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 step 1, Ω | A = ℚ̄, K = ℚ, v₀ = 2 | Gauss extension at t: u(2) = 2^(−t) = 0.5 (t = 1), 0.9931 (t = 0.01); P₀: u(2) = 1 | P₀ ∈ closure, not in the set; closure compact | F01 |
| 4.3 step 1, bound | x = 1/2, d = 2, t ∈ (0, 1] | u(1/2) = 2^t ≤ 2 = \|2\|_2^(−1) | uniform in t | F01 |
| 4.3 step 1, product formula | K = ℚ, T = √2 at one site | T not over K; K′ = ℚ(√2), w above 2 ramified, n_w = 1; arch_(K′)(√2) = (ln √2 + ln √2)/2 = 0.3466 | loss ≤ 0.3466·t → 0 | C03 |
| 4.3 step 3, average | ρ : K′ → ℂ over σ : K → ℂ, [K′:K] each | arch_(K′)(T) = (1/[K′:ℚ])·Σ_ρ ln Σ_x\|ρ(T_x)\| ≤ ([K′:K]/[K′:ℚ])·Σ_σ c(σ) = (1/[K:ℚ])·Σ_σ c(σ) | the factor of the mean formula | C03 |
| 4.3 loss at T = 0 | T = 0 | H(0) − P(0) = −∞ − (−∞) | undefined; loss now on nonzero T (library `Test.ne`) | C03 |
| 5.1 step 4, Y = 0 | J = {1, 2}, Y = 0, X′ = Y′ = I₂ | X ⪯₂ 0 ⇒ rank X ≤ 0 ⇒ X = 0; blocks k ≥ 1: 0 = 0 (empty sum); block k = 0: I₂^⊗n | holds | C04 |
| 8.1 disk identity | one vertex, four stubs, list in port order; same with list ((v,0), (v,2), (v,1), (v,3)); u = (1,0), (0,1), (−1,0), (0,−1) | vertex area 2; area of list in port order 2; in the swapped order 0 | identity holds, and it tells the boundary orders apart | C01 |
| 8.1 planar direction | two vertices joined at port 0, drawn left and right, ports counterclockwise; boundary w2, w3, v1, v2, v3, w1 | vertex areas 2 + 2 = 4; boundary polygon a 1 × 2 rectangle, twice its area 4 | agrees | C01 |
| 8.1 other stubs | stub d not in the list | u(d) = −u(d) ⇒ u(d) = 0; boundary vectors sum to 0 | polygons closed | C01 |
| 5.1 locator | ATG Lemma 5.2 | running head of the page: 12 | p. 12 | C02 |
| 8.3(b), a = 0 | a = 0, n ≥ 1, θ ≤ 1/2 | Σ f(x)·(t·b)^⊗n(x) = t^n·Σ f(x)·b^⊗n(x): order ≥ n > θn | conclusion holds | N01 |
| 8.3(b), b = 0 | b = 0, cheap a ≠ 0 | constant Σ f(x)·a^⊗n(x); it is 0 by the case b = a (UP(σa) ≤ w − g ≤ w + d), at t = 0 | no new content; the statement equals the library's | N01 |
| 7.2, D = 0 | Check "w = 0": Y = ⟨1⟩, Z = 0 | \|1 − 0\| = 1 > 2^(−n); \|1 − 2^(vn)m\| ≥ 2^(vn) − 1 ≥ 1 for m ≠ 0, v ≥ 1 | the Check agrees with "or D = 0" | N01 |
| 2.2 relay | R = 0 | B a restriction of A ⊗ 0 = 0, P(B) = −∞ | nothing lost by "nonzero R" | N01 |
| 9.0 conic, junk | T = 0 with a = b = 0; a = 1, b = 0 | −∞ ≤ 0·(−∞) + 0·(−∞) = 0; −∞ ≤ −∞ + 0 | trivial | N02 |
| 9.0 conic, tight | tight ρ, T ≠ 0 | ρ(1)² = ρ(1), ρ(E_ab(2)) = 2^‖a−b‖ > 0 ⇒ ρ(1) = 1 ⇒ ρ(T) ≥ 1 | finite logs; agrees with the library on tight profiles; Check √13 = 3.606 ≤ 5 unchanged | N02 |

## Checks run

Dependency check (after the last edit):

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    note: supplier ArithmeticTensorPrices of ArithmeticTensorPricesPartII is not in the merge order; it must be inserted before ArithmeticTensorPricesPartII
    depcheck: 39 roadmaps, 138 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

Other checks:

- **Citations.** `roadmaps resolve` on the README finds no missing cross-roadmap citation and no missing Lean name.
- **plan.json.** The plan validator returns `[]`. The plan summary is: 9 layers, 29 targets, 68 tests, 0 gaps. plan.json keeps its format (indent 1, no final newline) and parses.
- **sources.toml.** It parses as TOML.
- **Forbidden text.** None of the three files has a machine path, TeX delimiters or a source line number.
- **No Lean step.** This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` comparison was run.

## For the maintainer

- **Statements changed.** 7.2 and 8.3(a) are now stated for D = 0 as well, as the library states them. The conclusion is therefore slightly stronger, and its route is unchanged. No name that another roadmap cites has changed.
- **Ownership.** It is unchanged, because no new construction was added. The disk identity is a definition inside the inputs of 8.1, specific to them.
- **Questions for the author.** The first question (is the area identity equivalent to a planar embedding?) is settled by the C01 repair: only the planar ⇒ identity direction is known, so "disk" now means the identity. The second question (one line with the equation of a pair (cell, side) in 7.1) asks for new text that no finding requires, so it was not added.
- **Source fetched but not recorded.** OAI26lib's Beal/Gauss/Box.lean was read through the sources service into a scratch manifest only. The README does not cite it, and the OAI26lib entry's version note already covers the library's modules.
