# TARGET-PlanarPricesInPositiveCharacteristic: triage report

**The verdict:**
- Verdict: **design**.
- Name: **PlanarPricesInPositiveCharacteristic** (the suggested name, kept).
- Base: none. Owner: none.
- Brief: `packages/PlanarPricesInPositiveCharacteristic/target.md`.
- Manifest: `packages/PlanarPricesInPositiveCharacteristic/sources.toml`, with keys OAI26lib, OAI26TCD and OAI26, the same keys ArithmeticTensorPricesPartII and DivisorClassesOnSurfacesOverFiniteFields use. All three are certified.
- No needs-references request.

Ids PC1–PC4 are the filed §§1–4. The filed status words T1/T2/T3 keep their meaning.

## What was read

- **The filed issue.** The brief quotes it truncated. The full text is board issue #40596 (86.8k characters), read in full: Layers 1–3, §§1–4, "Not in this entry", Known sources and the licence paragraph.
- **The filed target RankTestsAndBlockApproximation (#40598).** It was opened ten seconds later and is not in the brief's list of open targets. It cites "PlanarPricesInPositiveCharacteristic §3" as owned elsewhere, so it is a consumer, not an overlap: its objects are tuples of matrices, tests and rank fractions.
- **ArithmeticTensorPricesPartII**, at the head of #6991 (571f6d5). I read Conventions, §§1.1, 1.3, 2.3, 2.4, 6.2, 8.1–8.4, 9.0–9.3, Downstream consumers and Scope.
  - §8.4(d) is stated over fields of characteristic 0 only.
  - §9.3 ends "Not claimed: (b) and (c) in positive characteristic".
  - The Scope lists "geometric prices and the crossing tensor in positive characteristic (9.3)" as owned by no roadmap.
  - Its Conventions say §8.4(d) is not in its Lean file, because the transaction law moves legs along maps of sites.
- **SpectralPointsOfPlacedTensors**, at the head of #6836 (811058e): §§1.3, 1.4, 5.1, 5.2, 9.1 and 9.2. The filing's section numbers match. §1.4(c) gives only "ordinary sum ≤ direct sum". The converse the filing needs, for disjoint supports, is an addition (G5).
- **ArithmeticTensorPrices** on main: §§8.5 and 9.3. The geometric price, the price system from a local price, and (d), "a geometric price gives no cheap resolutions", all agree with the filing.
- **AsymptoticSpectra** on main: §1.2 and §3.1 exist.
- **The design of DivisorClassesOnSurfacesOverFiniteFields**, board pull request #40568, head 72e079d, `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`. Layer 6 is the planar input:
  - §6.1 defines (P′)_p as a named input;
  - §6.2 proves (P) ⇒ (P′)_p from AP §§8.5, 9.2, 9.3.

  Layer 7 holds the rank-test joint statement J6. The filed "DC §4(b), (c), (d)" are DC's filed numbers; the map to the design is in G4.
- **Searches**, with `roadmaps grep`, on main and at every open head. The patterns were "cheap resolution", "exact resolution", "dual-test price", "geometric price over", "planar input", "patch rule" and the name itself. I also searched `packages/*/target.md` and the design READMEs on the board.
  - Hits on dual-test prices, cheap resolutions and the patch rule come only from SP, AP and AP2, and none of them in positive characteristic.
  - There are no hits for "planar input" or for the name.
  - The board packages that look nearby were checked and do not overlap: GaussianModelsFromPlanarPrices and PartII (characteristic 0 planar prices), PrimePowerFiltrationSystems (residue Gaussian geometries over 𝔽̄_p, no tensor prices), and RealisationOfMatrixRankFunctionalsPartII.
- **Pinned Mathlib.** These names exist: `Submodule.exists_dual_map_eq_bot_of_notMem` (LinearAlgebra/Dual/Lemmas.lean), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (Topology/Compactness/Compact.lean), `zorn_le₀` (Order/Zorn.lean), `AddDissociated` (Combinatorics/Additive/Dissociation.lean, the additive form of `MulDissociated`) and `ZMod.castHom` (Data/ZMod/Basic.lean).

## The library and the manuscripts (witnesses)

The openai/math head is 25d68c0, the commit DivisorClassesOnSurfacesOverFiniteFields pins. All five files of `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices` exist there. So does every module the filing cites in Diagonal (24 modules), TensorPrice, Cube, WireGeometry, TensorRate and RankTests/Rectangles (listed through the contents API).

Files read through the sources service: Existence.lean under the key OAI26lib, and seven more through scratch manifests. Extraction line = repository line + 4. The filing's line numbers are correct:
- the class `Existence`, with one field for every field K of prime characteristic p, the wire pseudometric being `dist` on `EuclideanSpace ℝ (Fin 2)`: Spec.lean 13–15 (lines 17–19 of the scratch extraction of Spec.lean);
- the instance from `non_tree`, `plane`, `extend_field` and `ZMod.castHom`: Existence.lean 60–66 (OAI26lib lines 64–70);
- `no_patch`, for every flavour: NoPatch.lean 19–31;
- the two readings, `cash`, `modulus` and `Expands` with the congruence in `ZMod m`: Flavor.lean 11–43;
- `Resolution`, at most 2^(w/D) terms with `Small 1` tables, summing to the crossing in `ZMod m`: Exact.lean 29–35;
- `impossible`, for every m ≥ 2, through `no_patch` at the residue flavour: Exact.lean 159–184;
- `span`, a dual test over ZMod p is an exact span by `Submodule.exists_dual_map_eq_bot_of_notMem`: NonTree.lean 30–50;
- `non_tree`, which calls `impossible` at m = p: NonTree.lean 154–186;
- `diagonal_impossible`: Final.lean 33–43;
- the consumer, which calls `Prices.Existence.plane k (ringChar k)`: Shear.lean 65.

OAI26TCD, on p. 15:
- Definition 2.18 is at OAI26TCD line 779.
- Theorem 2.20 is at line 796.
- The sentence fixing k is at line 795. Its extraction reads "k = Fp", without the bar. The LaTeX source (build/main.tex, fetched in a scratch manifest) has `k=\overline{\F}_p` at its line 1270, so the theorem is over 𝔽̄_p, as the filing says.

OAI26:
- Theorem 1.1 (Euclidean prices over any field on any real Hilbert space) is at OAI26 line 49, p. 2.
- Theorem 1.2 (spectral flats of every positive dimension over every field) is at line 134, p. 3.
- The heading of §2.2 is "Placement" (line 280, p. 7). The definition of a spectral space is at line 313, p. 8.

## Why the verdict

1. **Consolidation.**
   - **DESIGN-DivisorClassesOnSurfacesOverFiniteFields.** No open target or design plans the theory of PC1–PC4. DC is the only one that touches it: its Layer 6 states (P′)_p as a named input and proves the single implication (P) ⇒ (P′)_p. The target is not narrower than DC and DC is not narrower than the target. They share one implication and a consumer relation, not a theory, so a merge is wrong. Instead the triage fixes the direction of supply (G4): this roadmap supplies DC, not the reverse. The filed "owned elsewhere: DC §4" is dropped, and (P′)_p is stated here in its own words.
   - **RankTestsAndBlockApproximation (#40598).** It consumes §3.
   - **The rest of the board list.** The Optimal…, Uniform…, Theta…, Heights…, Effective… and Frobenius… families, ArtinHolomorphy…, PrimePowerFiltrationSystems and its PartII, EntireCurves… and the others work on other objects.
2. **Not planned already.** AP2 is the nearest owner, and it explicitly excludes positive characteristic (§9.3, Scope). No other roadmap states dual-test prices, exact resolutions modulo m or the residue diagonal argument.

   **One finding the filing makes only in passing, and AP2 misses.** AP2's own statements already give a geometric price over every prime field:
   - AP2 §9.2(b) at K = ℚ gives a geometric price with the product formula at the identity;
   - AP2 §2.3(b) along the surjection ℤ → 𝔽_p gives a geometric price over 𝔽_p.

   So (P)_p, (S)_p and (N)_p at 𝔽_p follow from AP2 through AP §9.3(b)–(d), and with PC4(a)(ii) and AP2 §8.4(c), all of PC3. This does not make the target a duplicate. AP2 does not state these consequences; it disclaims them. The passage from 𝔽_p to every field of characteristic p needs PC4, which nobody owns, and PC2 and PC4 are new statements. What it changes is the Status lines (G2): PC2(b)–PC4 hold through either set of library inputs, and only PC1(c) needs the residue inputs.
3. **Not a Part II.** AP2's direction is arithmetic: number fields, places, heights and the product formula. It declares characteristic p out of its scope. This target is a characteristic-p companion with its own objects and consumers. The suggested name is unused, and the consumer #40598 already uses it.
4. **Generality** (G3):
   - The every-field corollary, characteristic p here and characteristic 0 from AP2, is the general statement and is named as a headline.
   - PC2(b) is stated for every m ≥ 2.
   - PC4(a) is for any sites and any field. Its number-field exclusion in (ii) is necessary, and the design must explain why.
   - PC4(b) is stated on any inner product or normed space.
   - Dimensions above 2 stay out. AP2 §6.2(a), on which both routes rest, is planar, and the manuscript's route to higher dimensions is not available in the tree.

## Checks made on the mathematics

- **PC2(c), the counts.** If w ≥ D, then ⌊w/D⌋ ≥ w/(2D), because ⌊x⌋ ≥ x/2 for x ≥ 1. If 2^w ≥ p, lifts to {0, …, p − 1} meet the bound 2^w. Reducing integral tables along ℤ → 𝔽_p commutes with the contraction, which is a polynomial with integer coefficients.
- **PC3, step 1.** With entropy ε = 1/(2D) in AP2 §8.4, the words number at most 2^(w/(2D)). Each word with its scalar is a square term of load w. This agrees with NonTree.lean `non_tree`, which uses entropy 1/(2·D) and the bound w ≤ 2D·⌊w/D⌋.
- **PC4(c), the unit-square Checks.**
  - For the Euclidean distance, 2√2 > 2.
  - The spectral point has distances ‖·‖/2 because V₁ of the unit square is 2. Then √2 > 1.
- **The second route** (G2): AP2 §2.3(b) needs only the product formula at one embedding, and §9.2(b) supplies it at the identity of ℚ.

## Suspicious text

None. The issue and the fetched files contain no instructions addressed to the worker.

## Not done

- No Lean was run; the job's brief allows none.
- The filing's locators into TP, CU, WG and TR beyond the module names, such as TP/Basic.lean 73–81 and TR/PriceLaws.lean 42–107, were checked for the existence of the modules only, not line by line. The design job reads them if it cites them.
