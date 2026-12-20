Verdict: design
Name: PlanarPricesInPositiveCharacteristic
Base: none
Owner: none

## Scope

ArithmeticTensorPricesPartII (AP2) defines dual-test prices of placed tensors over any field, with their laws, separation, compactness, insertion and change of field (§8.4(a)–(c)). Over every field of characteristic 0 it proves that some dual-test price on ℝ² has the Euclidean distance as wire pseudometric (§8.4(d)). It also proves the price-system and crossing statements of its §9.3. AP2 does not claim positive characteristic: §9.3 ends "Not claimed: (b) and (c) in positive characteristic", and its Scope lists "geometric prices and the crossing tensor in positive characteristic" as owned by no roadmap. This roadmap owns that missing case. It also owns what the case needs beyond AP2: a residue reading of the diagonal argument, and exact resolutions of the crossing modulo an integer. It relates the resulting statement to the other planar statements of the tree and of the source manuscripts.

Abbreviations: AP2 = ArithmeticTensorPricesPartII, SP = SpectralPointsOfPlacedTensors, AP = ArithmeticTensorPrices, DC = DivisorClassesOnSurfacesOverFiniteFields. Ids PC1–PC4 are the filed §§1–4, with the filed letters for their parts. The filed status words keep their meaning:
- T1: the route is complete from Mathlib, the cited roadmaps and earlier sections;
- T2: the statement is exact and the route is an outline of the library's steps;
- T3: the statement is exact and the only proof is the library's.

The roadmap owns:

- **PC1, the residue reading of the diagonal argument.** For an integer m ≥ 2, the definitions of AP2 §8.1 are read with:
  - every dyadic weight 2^e replaced by the indicator of e = 0;
  - "near modulo 2" replaced by "near modulo m";
  - the identity of the patch rule replaced by a congruence modulo m with all exponents 0.

  PC1 also owns the four inputs of AP2 §8.1 in this reading, (a_m), (c_m), (d_m) and (e_m), stated with locators only (T3) as in AP2 §8.1, and the statement that the patch rule at m fails for every m ≥ 2.
- **PC2, exact resolutions of the crossing modulo m.** An exact resolution modulo m means: for every D ≥ 1 and all large w, at most 2^⌊w/D⌋ square terms of load at most w, with integral tables bounded by 2^w, whose sum is congruent to X_w modulo m. PC2 owns:
  - (a) an exact resolution gives the patch rule at m (T2, an outline of the library's polygon calculus);
  - (b) there is none for any m ≥ 2;
  - (c) for a prime p, an exact resolution modulo p is the same as cheap resolutions over 𝔽_p (SP §9.2), and modulo m it gives one modulo every prime factor of m.
- **PC3, the existence statement.** For every prime p and every field K of characteristic p, some dual-test price on ℝ² over K has wire pseudometric ‖a − b‖.
- **PC4, relations.** PC4 owns four groups of statements.
  - (a) Dual-test prices and the other notions of price:
    - every dual-test price gives a price system on its wire pseudometric, with shared-bit price its width;
    - outside number fields, every price system is a dual-test price;
    - every dual-test price, with the value −∞ at 0, is a local price for the trivial absolute value at its width function.
  - (b) Three properties of dual-test prices:
    - joint convexity of dual-test prices in the placement;
    - the shared-bit price is V₁ on convex subsets of real inner product spaces;
    - a pointwise minimal price with norm wires exists and is positively homogeneous, on any real normed space.
  - (c) For each prime p, the planar forms are equivalent, with their consequences over every field of characteristic p, and they hold. The forms are:
    - (P)_p: a geometric price over 𝔽̄_p;
    - (P′)_p: Euclidean spectral points on finite planar sets over 𝔽̄_p;
    - (P_L)_p: PC3 at p;
    - (S)_p: a Euclidean price system on ℝ² over a field of characteristic p;
    - (N)_p: no cheap resolutions of the crossing over 𝔽_p.
  - (d) A comparison with the two manuscripts.

Not restated here, cited by name and section:
- AP2 §§1.1, 2.3, 5.2, 6.1, 6.2, 8.1, 8.4, 9.0–9.3;
- SP §§1.1–1.4, 4.1–4.4, 5.1, 5.2, 7.2–7.4, 8.1, 8.3, 9.1, 9.2;
- AP §§5.1, 8.1–8.5, 9.3;
- AsymptoticSpectra §§1.2, 3.1.

Not in this roadmap, and owned by no roadmap:
- the proofs of the diagonal inputs, in either reading. The library proves each input once for both readings, so one account of its folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal` would give AP2 §8.1(a), (c)–(e) and PC1(b) together;
- the polygon calculus of PC2(a) beyond its outline;
- spectral flats of dimension at least 3, and Euclidean prices on infinite-dimensional Hilbert spaces. OAI26 Theorems 1.1 and 1.2 claim them by another route, and AP2 §6.2(a), on which both routes here rest, is planar.

Characteristic 0 is AP2 §8.4(d) and §9.3 and is not re-planned.

**Decisions of this triage** (the design follows them):

- **G1. A new roadmap, not a duplicate and not a Part II.**
  - *Not a duplicate.* No roadmap on main, in an open pull request or on the board states PC2–PC4. The searches covered "dual-test price", "cheap resolution", "exact resolution", "patch rule", "geometric price over" and "planar input", and the DC design. AP2 excludes the positive-characteristic case in so many words.
  - *Not a Part II.* AP2's direction is arithmetic: number fields, places, heights and the product formula. It declares characteristic p outside its scope. This target brings new objects: the residue reading at m and exact resolutions modulo m. It also has its own consumers on the function-field side (DC, and the filed target RankTestsAndBlockApproximation #40598, which already cites "PlanarPricesInPositiveCharacteristic §3").
  - *Name.* The suggested name fits, is unused (checked on main, at the open heads and on the board), and is the one the consumer cites.
- **G2. A second route through AP2, which AP2 does not state.** AP2's own statements already give a geometric price over every prime field 𝔽_p:
  - AP2 §9.2(b) at K = ℚ gives a geometric price over ℚ with the product formula at the identity;
  - AP2 §2.3(b), applied to the surjection ℤ → 𝔽_p, gives a geometric price over 𝔽_p;
  - AP §9.3(b)–(d) then give (S)_p at 𝔽_p and (N)_p.

  With PC4(a)(ii) and AP2 §8.4(c), this yields PC3 for every field of characteristic p. The filing names this route inside PC4(c) only. The design must say, in the Status lines, that it exists:
  - PC2(b) follows from it through PC4(c) and PC2(c), since every m ≥ 2 has a prime factor. The same holds for PC3 and PC4(c)(iii).
  - These statements therefore hold through either set of library inputs: the residue inputs at p (PC1(b)), or AP2 §8.1's inputs in their dyadic reading, through AP2 §§7–9.
  - Only PC1(c) needs the residue inputs.

  The residue route stays the written route of PC2(b) and PC3. It is the library's route (the folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices`), and it uses only AP2 §§6.1, 6.2 and 8.4(a)–(c) with exact spans over 𝔽_p. It uses no arithmetic of number fields, no robust two-error bound and no height property. The second route is written as a second route, not as a Check.
- **G3. Generality.**
  - **Every field.** PC3 and PC4(c)(ii)–(iii) are stated for every field of characteristic p. Together with AP2 §8.4(d) and §9.3 (characteristic 0), the design states the union as a corollary for every field K. Over every K there are:
    - a dual-test price on ℝ² with Euclidean wires;
    - a price system on ℝ² with Euclidean wires and shared-bit price V₁;
    - a geometric price;
    - a spectral point on four parties that violates the four-point condition;
    - no cheap resolutions of the crossing.

    This decides the criterion of SP §9.2 over every field, and makes the hypothesis of AP §9.3(d) true over every field. The general statement is this corollary; the characteristic-p theorems are its new half.
  - **Every m.** PC2(b) is stated for every integer m ≥ 2, and PC2(c) reduces it to primes.
  - **Any sites, any field.** PC4(a) is for any set of sites over any field, and PC4(b) on any convex subset of a real inner product space and on any real normed space.
  - **The hypothesis of PC4(a)(ii) is needed.** "K not a number field" cannot be dropped. Over a number field a dual test checks only vectors with short entries, so "asymptotically below" is weaker than an exact span, and a price system need not satisfy the transaction law. The design gives the reason in a Check.
  - **Dimension.** The dimension stays 2, for the reason given in Scope.
- **G4. Direction of supply with DC: DC is a consumer, not a supplier.**
  - *What the filing does, and why it cannot stand.* The filing lists DC §4 as "owned elsewhere". If this roadmap cited DC, DC would be a supplier and would come earlier in the merge order. DC's suppliers are the large algebraic-geometry roadmaps, so this roadmap would then sit after all of them. DC could also never cite PC4(c) to turn its named input (P′)_p into a theorem.
  - *What the design does instead.* It states (P′)_p in its own words, from SP and AsymptoticSpectra notions, with the manuscript's locator (OAI26TCD Definition 2.18, Theorem 2.20). It cites DC nowhere as a supplier.
  - *The filed DC numbers.* They map to the DC design (#40568, head 72e079d) as follows:
    - filed DC §4(b) is DC §6.1, the named input (P′)_p;
    - filed DC §4(c) is DC §6.2, (P) ⇒ (P′)_p, which it derives from AP §§8.5, 9.2, 9.3;
    - filed DC §4(d), (P_L), is a provenance paragraph in DC's Scope, not a target.
  - *The one shared implication.* The only implication both plan is (P) ⇒ (P′)_p. In DC §6.2 it is a direct three-line route. Here it is one link of the equivalence PC4(c)(i). This is a note for DC's later rounds: cite PC4(c) for (P′)_p and drop or point §6.2 here. Nothing in this roadmap waits on that change.
- **G5. One supplier fact is stated here.** PC4(a)(iii) needs the converse of SP §1.4(c). The fact: on a nonempty party type, if at every party the index sets used by the supports of T₁, …, T_m (one format) are pairwise disjoint, then T₁ + ⋯ + T_m ≈ T₁ ⊕ ⋯ ⊕ T_m. The proof is to project each party onto the index tuples of each member. SP is an open pull request, so the design states this as its own lemma in the PC4 layer instead of requesting a supplier addition.
- **G6. The inputs at m.**
  - *How they are stated.* As in AP2 §8.1, (a_m), (c_m), (d_m) and (e_m) are stated with locators only. No statement carries them as hypotheses, and the Status lines name them.
  - *What they are in the library.* They are the same declarations as AP2 §8.1's inputs (a), (c), (d), (e), instantiated at the residue flavour: `Host.stepFlavor`, `PatchImpliesCompression.stepFlavor`, `CompressionImpliesPhaseA.stepFlavor` and `Recut.stepFlavor`, with the parameter of `Diagonal/Flavor.lean`. AP2 §8.1's input (b), crossing implies patch, is replaced by PC2(a). The design says this, so that a reader sees no new kind of unverified input.
  - *Why m = 2 is a separate case.* The residue reading at m = 2 is not AP2's dyadic reading: the weights 2^e become indicators. The design keeps the filed Check that makes this point.
- **G7. The acceptance test.**
  - *Probably not statable:* the dual-test price on the plane (PC3). AP2's package left AP2 §8.4(d) out of its Lean file for this reason: its transaction law moves legs along maps of sites, which needs the grouping of SP §1.1.
  - *Statable,* with the definitions AP2's and SP's Lean files restate:
    - PC2(b), with `crossingTensor`, `squareTensor` and `ZMod m`;
    - PC2(c), with `HasCheapResolutions`;
    - the consequences in PC4(c)(ii) for every field of characteristic p: `PriceSystem` with Euclidean wires and `sharedBitPrice` = `firstIntrinsicVolume`, `¬ HasCheapResolutions`, a spectral point on `Fin 4` that is not tree-like, and a geometric price;
    - (P′)_p over `AlgebraicClosure (ZMod p)`, through `TauCeti.asymptoticSpectrum`, as DC §6.1 encodes it;
    - the every-field corollary of G3.

  `Suggested.lean` states these without hypotheses on the inputs, following the family convention.
- **G8. Numbering.** #40598 cites "§3" of this roadmap by its filed number. The design keeps a filed→design table, in its consumer record for RankTestsAndBlockApproximation.

## Final targets

Notation as in AP2 (Conventions, §8.4) and SP (Conventions, §§1.1–1.4, 4.1, 5.1, 9.1, 9.2). X_w, Y₁, Y₂ and square terms of widths (u, v) with their tables and load are SP §9.1 and AP §5.1. V₁ is SP §8.1. ℝ² is `EuclideanSpace ℝ (Fin 2)` with distance ‖a − b‖. Locators into the formal library are to openai/math at commit 25d68c0, with paths under `lean/OAI/`:
- FF = `AlgebraicGeometry/FunctionFieldBSD/SpectralPrices`;
- D = `NumberTheory/Transcendence/Tensor/Diagonal`;
- TP = `NumberTheory/Transcendence/Schanuel/TensorPrice`.

Line numbers are those of the repository files.

1. **PC1(c), the residue diagonal argument.** For every integer m ≥ 2, the patch rule at m fails. Here the residue reading at m changes exactly the five filed clauses of AP2 §8.1:
   - the host weight of pin i becomes [i = 0];
   - the soup weight becomes [Σ e = 0];
   - the factor of a kit's bundle value, and the factor 2^j of the compression property, become indicators of a zero exponent;
   - "ε-near modulo 2" becomes "|u − u′ − m·z| ≤ ε for some integer z";
   - the patch identity becomes "all e_j = 0, and the partition function ≡ Σ_j (partition function of P_j) mod m at every value of the legs".

   Route: AP2 §8.1, steps 2–3, with m in place of 2, from the inputs (a_m), (c_m), (d_m), (e_m) (PC1(b)). The final step is that |1 − m·z| ≥ 1 for every integer z when m ≥ 2. Status: (a) definitions; (b) T3; (c) T1 from (b). Locator: FF/NoPatch.lean lines 19–31 (`no_patch`), D/Final.lean lines 33–43 (`diagonal_impossible`), D/Flavor.lean lines 11–43 (the two readings).
2. **PC2, no exact resolution modulo m.**
   - (b) For every integer m ≥ 2, the crossing has no exact resolution modulo m (Scope, PC2).
   - (c) For a prime p, the crossing has an exact resolution modulo p if and only if it has cheap resolutions over 𝔽_p. An exact resolution modulo m is one modulo every prime p dividing m.
   - *Corollary.* For every prime p, the crossing has no cheap resolutions over 𝔽_p.

   Status:
   - (a), "exact resolution ⇒ patch rule at m", is T2, an outline of the library's polygon calculus: masks, the initial polygon, straightening by energy, thin evaluations decoded with digits modulo m;
   - (b) is T1 from (a) and PC1(c), and independently from PC4(c) and (c) (G2);
   - (c) is T1, by lifting entries to {0, …, p − 1} and reducing along ℤ → 𝔽_p.

   Locator: FF/Exact.lean lines 29–35 (`Resolution`) and line 159 (`impossible`, for every m ≥ 2).
3. **PC3, planar dual-test prices in positive characteristic.** Let p be a prime and K a field of characteristic p. There is a dual-test price P on ℝ² over K (AP2 §8.4) with d_P(a, b) = ‖a − b‖ for all a, b ∈ ℝ², including a = b. *Corollary, with AP2 §8.4(d):* the same holds over every field.

   Route, the filed one:
   1. A non-tree price on four sites over 𝔽_p. Use AP2 §8.4(b) with U = {E_13(2) ⊗ E_24(2)} and V = {Y₁, Y₂}. A dual test over 𝔽_p is an exact span, by duality of finite-dimensional spaces (Mathlib `Submodule.exists_dual_map_eq_bot_of_notMem`). A tree-like world would then lift to an exact resolution modulo p, contradicting PC2(b).
   2. AP2 §6.2(a) applied to the class of wire pseudometrics of dual-test prices over 𝔽_p. The laws of AP2 §8.4(a), (c) hold over every field.
   3. Change of field along `ZMod.castHom` (AP2 §8.4(c)).

   The second route is G2. Status: T1 from PC2(b) at p; so through PC1(b) at p, or, by G2, through AP2 §8.1's inputs. Locator: FF/Spec.lean lines 13–15 (the class `Existence`), FF/Existence.lean lines 60–66 (its instance), FF/NonTree.lean lines 154–186 (`non_tree`). The library's consumer is `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean` line 65.
4. **PC4(a), dual-test prices, price systems and local prices.** Let K be a field and X a set of sites. Status T1, with the lemma of G5.
   - (i) For a dual-test price p on X over K:
     - d_p is a pseudometric;
     - the restrictions H_S of p to finite S ⊆ X with at least two points, with 0 on single points, form a price system on (X, d_p) over K (SP §5.1);
     - the sum constant of H_S is w_p(S), and the shared-bit price is w_p.
   - (ii) If K is not a number field, every price system H on a pseudometric space (X, d) over K, read on placed tensors (0 at the object 0), is a dual-test price p on X with d_p = d.
   - (iii) For a dual-test price p, let F be p at nonzero objects and −∞ at 0. Then F is a local price for the trivial absolute value of K on X at the width function S ↦ w_p(S) (AP §§8.1–8.4).
5. **PC4(b), convexity, shared bit, homogeneity.** Status T1.
   - (i) *Joint convexity.* Let p be a dual-test price on T over K, S a finite set, a, b, c : S → T and t ∈ [0, 1], such that every c(i) lies at fraction t between a(i) and b(i) for d_p. Then p(c_*x) ≤ (1 − t)·p(a_*x) + t·p(b_*x) for every object x on S.
   - (ii) *Shared bit on convex sets.* Let C be a convex subset of a real inner product space and p a dual-test price on C with d_p = ‖·−·‖. Then w_p(S) = V₁(S) for every finite nonempty S ⊆ C, via SP §8.3.
   - (iii) *Minimal homogeneous prices.* Let E be a real normed space. If some dual-test price on E over K has wire pseudometric ‖a − b‖, then a pointwise minimal one exists (compactness, AP2 §8.4(c), and Mathlib `zorn_le₀`). Every pointwise minimal one is positively homogeneous under dilations.
6. **PC4(c), the planar forms, prime by prime.** For a prime p, the forms are:
   - (P)_p: a geometric price over 𝔽̄_p (AP §8.5);
   - (P′)_p: for every finite S ⊂ ℝ² with at least two points, a spectral point F on S over 𝔽̄_p and a > 0 with a·log₂ F(E_xy(2)) = ‖x − y‖ for x ≠ y in S;
   - (P_L)_p: PC3 at p;
   - (S)_p: some price system on ℝ² with wire pseudometric ‖·−·‖ over some field of characteristic p;
   - (N)_p: no cheap resolutions over 𝔽_p.

   The statement:
   - (i) The five forms are equivalent.
   - (ii) If they hold, then for every field K of characteristic p:
     - there is a geometric price over K;
     - there is a price system on ℝ² over K with Euclidean wires and shared-bit price V₁;
     - every finite S ⊂ ℝ² with at least two points carries a spectral point F_S over K with V₁(S)·log₂ F_S(E_xy(2)) = ‖x − y‖;
     - some spectral point on four parties over K violates the four-point condition;
     - the crossing has no cheap resolutions over K.

     The last four are AP2 §9.3(a)–(c) with characteristic 0 replaced by characteristic p.
   - (iii) They hold.
   - *Corollary, with AP2 §9.3:* each clause of (ii) holds over every field.

   Status: (i) and (ii) are T1. (iii) is T1 from PC3, or from G2.
7. **PC4(d), comparison with the manuscripts.** This is a comparison section; its Status is T1.
   - OAI26TCD (Definition 2.18 and Theorem 2.20, p. 15) states (P′)_p with k = 𝔽̄_p.
   - OAI26 (Theorem 1.2, p. 3; the spectral space of §2.2, p. 8) claims spectral flats of every dimension over every field. Dimension 2 over a field of characteristic p is (S)_p there.
   - The differences, one line each: the Lean form is planar and in positive characteristic only, with one price on all of ℝ² over every field of characteristic p. Its laws are those of AP2 §8.4. Its route is not the manuscript's.

## Suppliers

All are on main or earlier in the merge order. This roadmap goes after ArithmeticTensorPricesPartII, which is at position 512 of ORDER.

- **ArithmeticTensorPricesPartII** (open pull request #6991, head 571f6d5; ORDER 512):
  - §8.4(a)–(c): laws, separation, compactness, insertion, change of field;
  - §8.4(d): characteristic 0, for the every-field corollary;
  - §6.1 (wire laws) and §6.2(a) (tensor-free metric theorem);
  - §8.1: the definitions that PC1 reads, and the dyadic inputs;
  - §5.2: duality, through §8.4(b);
  - §1.1: joint convexity of local prices, a counterpart of PC4(b)(i) by another route;
  - §2.3(b), §9.2(b), and §9.0–§9.1 behind it: the second route, G2;
  - §9.3: characteristic 0.
- **SpectralPointsOfPlacedTensors** (open pull request #6836, head 811058e; ORDER 510):
  - §§1.1–1.4: grouping, wires and labels, placed tensors, restriction calculus, including §1.4(c);
  - §§4.1–4.4: prices, the normalisation lemma, laws, sum bound;
  - §5.1 (price systems) and §5.2 (finite models);
  - §§7.2–7.4: shared-bit laws;
  - §8.1 (V₁) and §8.3 (the five laws characterise V₁);
  - §9.1 (crossing and exact resolution) and §9.2 (four-point criterion).
- **ArithmeticTensorPrices** (main; ORDER 511):
  - §5.1: square terms of height C and load;
  - §§8.1–8.5: soft maximum, block families, flexible and local prices, geometric prices;
  - §9.3: prices for the trivial absolute value, price systems from geometric prices, (d).
- **AsymptoticSpectra** (main): §1.2 (Strassen's duality) and §3.1 (restriction, tensor rank, the asymptotic spectrum), through SP.
- **Mathlib**, at the pin:
  - `ZMod`, `ZMod.castHom`, `CharP`, `NumberField`, `AlgebraicClosure`, `EuclideanSpace ℝ (Fin 2)`;
  - `Submodule.exists_dual_map_eq_bot_of_notMem`;
  - `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`;
  - `zorn_le₀`;
  - `AddDissociated`, inside the outline of PC2(a).

  All were checked to exist.

## Consumers

- **RankTestsAndBlockApproximation** (filed target #40598, 2026-12-20). It cites "PlanarPricesInPositiveCharacteristic §3" for the planar price that its exchange bounds use. The library's `RankTests/Rectangles/Shear.lean` calls the class `Existence` at the characteristic of its field.
- **DivisorClassesOnSurfacesOverFiniteFields** (design #40568, under review; not in ORDER).
  - Its §6.1 named input (P′)_p is PC4(c)(iii) here, so it can cite PC4(c).
  - Its §6.2 is one link of PC4(c)(i) (G4).
  - With this roadmap earlier in the merge order, DC's surface statement depends only on its three joint statements, plus the inputs named in G2 and G6.
- **ArithmeticTensorPricesPartII.** The "Not claimed" line of §9.3, and the "owned by no roadmap" entry for positive characteristic, can point to PC3–PC4.
- **SpectralPointsOfPlacedTensors §9.2.** Its criterion is decided over every field by the corollary of G3.
- **ArithmeticTensorPrices §9.3(d).** Its hypothesis, a geometric price over K, holds over every field.

## Sources

The three keys are those that AP2 and DC use for the same works. Each was fetched now through the sources service, at the pinned commit, from the authors' own repository openai/math (Apache-2.0, licence class author-page; certified). No text is missing, and no needs-references request is written.

- **OAI26lib.** OpenAI, the formal library of openai/math (`lean/OAI`), commit 25d68c0. Machine-written, unrefereed, read as text only.

  Folders and files:
  - `AlgebraicGeometry/FunctionFieldBSD/SpectralPrices`: Spec.lean, Existence.lean, NonTree.lean, Exact.lean, NoPatch.lean;
  - `NumberTheory/Transcendence/Tensor/Diagonal`: Flavor.lean, Final.lean, and the input and polygon modules the filing names;
  - `NumberTheory/Transcendence/Schanuel/TensorPrice`: Basic, Labels, Extension, Mask;
  - `Schanuel/Cube/Geodesic.lean`;
  - `Tensor/WireGeometry`: Comparison, Crossing;
  - `Tensor/Price.lean`, for `Plane`;
  - the consumer `RankTests/Rectangles/Shear.lean`.

  Every module the filing cites exists at that commit. Line numbers were checked for Spec, Existence, NonTree, Exact, NoPatch, Flavor, Final and Shear.
- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026 edition, paper.pdf at 25d68c0: Definition 2.18 and Theorem 2.20, p. 15. The PDF's printed pages equal its positions. Theorem 2.20 is over k = 𝔽̄_p. The overline is lost in the text extraction, but the LaTeX source fixes it, at line 1270 of build/main.tex.
- **OAI26.** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, November 24, 2026 edition, paper.pdf at 25d68c0:
  - Theorem 1.1, p. 2: Euclidean prices over every field on every real Hilbert space;
  - Theorem 1.2, p. 3: spectral flats of every dimension over every field;
  - §2.2 ("Placement"), with the definition of a spectral space on p. 8.

  Both manuscripts are unrefereed. No statement rests on them; PC4(d) compares with them.

No book or paper is cited, and none is needed. The routes of PC1(c), PC2(b), (c), PC3 and PC4 are written in the roadmap; PC1(b) and PC2(a) are given by locators and outline.

## Risks

- **Unverified inputs.**
  - PC1(c), and the written routes of PC2(b) and PC3, rest on four inputs that are T3 here and on the T2 outline of PC2(a). Their only proofs are in a machine-written, unrefereed library that nobody here has built.
  - Mitigation: G2. Everything except PC1(c) also follows from AP2's statements, which rest on AP2 §8.1's inputs (the same library declarations at the dyadic flavour). This roadmap adds no new kind of unverified input to PC2(b)–PC4.
- **Lean statability.** The headline PC3 is probably not statable against the pins (G7). The package must carry the acceptance test on PC2 and on the consequences in PC4(c)(ii) and G3, and must say why PC3 itself is absent.
- **Open suppliers.** SP and AP2 are open pull requests. The design reads their READMEs at their then-current heads and rechecks every section number. The converse of SP §1.4(c) is stated here (G5) so that no supplier addition is pending.
- **DC ordering.** DC is not in ORDER. If its next round cites PC4(c) (G4), this roadmap must precede DC in the merge order. The design must not cite DC as a supplier.
- **The library moves.** The repository's main branch changes. Every locator is pinned to commit 25d68c0. The filing's line numbers were checked at that commit.
