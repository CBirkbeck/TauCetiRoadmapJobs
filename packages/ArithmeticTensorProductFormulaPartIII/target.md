Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartIII
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part III: given a flat over ℚ, anchors over every number field and thermal families at every place

Filed as board issue #40701. It is the third entry of a family of ten, which restates the formal library behind the tensor chapter of the machine-written manuscript OAI26RHE (Sources):

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | target #40657, triaged `design`; its design is accepted (packages/ArithmeticTensorProductFormula/design/README.md); merge order directly after ArithmeticTensorPricesPartII |
| II | ArithmeticTensorProductFormulaPartII | target #40700, claimed, no triage file yet |
| III | this roadmap | target #40701 |
| IV–X | ArithmeticTensorProductFormulaPartIV, …, PartX | targets #40862, #40863, #40867, #40869, #40870, #40875, #40876, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and starts where Part I stops.
- Part I's accepted design owns everything that needs neither a flat nor arithmetic: the Gaussian width, tariffs, layouts, prices at a tariff on any set of sites, exact prices, archimedean local prices, views and scored prices. Its Scope assigns "flats over ℚ, anchors and thermal families" to the later parts, and its Conventions say that prices at nontrivial nonarchimedean tariffs are produced by thermal families in a later part.
- This target uses Part I's objects without restating them and plans nothing that Part I plans. It adds the arithmetic over a number field: coefficient fields at the places, compatible prices, thermal families, anchors, and the two routes from a flat to an anchor and from an anchor to thermal families.
- Base is Part I, as for the other parts of the family (the board's convention for later parts: the base is the family's first part).

**No merge.** Compared by object with every open target and design on the board:
- *Part II (#40700).* Its §3 states the recognition of the direct-sum law for crude prices (restriction by kernels with entries of absolute value ≤ 1, or column sums ≤ 1) at every absolute value. This target's §3 states the recognition for books at a tariff, where local matrices cost the charge of their operator norm and ordinary sums pay |s|·c_C; its filing already restricts its new content to the archimedean flag and cites Part II §3 for the nonarchimedean one. That is one section's boundary (correction C4), not two designs of one theory. Everything else in Part II (the measures ν_t and Λ, sector prices, devices, the one-row formula, doubling) is disjoint from this target.
- *Parts IV–X.* They state the proof of the flats by induction on the dimension (IV–IX), the arithmetic statements without hypothesis (IX §3) and modular prices (X). They cite this target (Consumers) and plan none of its objects. Part IX §3 states the unconditional forms of this target's §15 by combining §15 with Part IX's own flats.
- *NoPatchRuleByDiagonalization (#40685) and its parts, PressureLawsAndTaggedPackets and its parts.* The patch rule, slabs and the packet calculus; no coefficient field, anchor, climate or thermal family.
- No other open target or design mentions dual-test prices, tariffs or laws on prices.

**Not planned elsewhere.** Details and patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds no "thermal family", "adelic height inequality", "parity probe", "Euclidean product formula" or stationary law on prices, and no anchor in this sense.
- Planar and partial forms exist and are cited, not replanned: ArithmeticTensorPricesPartII §9.0(b)–(c) is the plane case of §§5–6 (square devices and the height property on ℝ², at the embeddings and the places above 2), and PlanarPricesInPositiveCharacteristic 5.3 states compactness, minimal elements and homogeneity of the dual-test prices with Euclidean wires on every real normed space (corrections C3, C5).
- The pinned Mathlib and Tau Ceti have places, completions, the product formula, spectral norms, Riesz–Markov–Kakutani and geometric Hahn–Banach, and nothing on prices of tensors.

## Numbering used in this brief

- **This target.** §1–§16 and their clauses are the filed numbering (packages/ArithmeticTensorProductFormulaPartIII/filed.md). The design may renumber into Layer.section ids, as Part I's design did; the later parts cite the filed numbers, so the README keeps a table from the filed ids to its own.
- **Part I.** The filing cites Part I by its filed § numbers. Part I's accepted design renumbered them. The design cites the accepted numbering:

| Filed citation | Part I's accepted design |
| --- | --- |
| §1 (Gaussian width, w = V₁, laws) | 1.1 (definition), 1.3(a) (w = W and its laws) |
| §2(a) tariffs, c_C, charge, ‖·‖_C, ‖·‖_op | 2.1 |
| §2(b) layouts, products, atoms, local matrices | 2.2 |
| §2(c) prices at C with laws (1)–(6), exact prices, topology | 2.3 |
| §2(d) exact prices / ln 2 are local prices for the trivial absolute value | 2.4 |
| (archimedean case of the dictionary) | 2.5 |
| §3(a) views, copies_u | 3.1 |
| §3(a) expansions | 3.2 |
| direct-sum law for views, sum bound, value on copies_u | 4.3(f) |
| boundedness of real values over all prices | 4.5(i) |

- **PlanarPricesInPositiveCharacteristic (PP).** The filing cites a numbering ("PP §4(a)(iii)", "§4(b)(i)–(iii)") that the roadmap no longer has. At its head (#7654, package accepted on the board):

| Filed citation | PP at #7654 |
| --- | --- |
| §4(a)(iii): a dual-test price with −∞ at 0 is a local price for the trivial absolute value at w_p (and its direct-sum law) | 1.4 |
| §4(b)(i), "route": pull-backs of dual-test prices along maps of sites | 1.2, API ("Pull-backs and multiples") |
| §4(b)(i): convexity at a fraction t between two placements | 5.1 |
| §4(b)(ii): w_p = V₁ on convex sets | 5.2 |
| §4(b)(iii): minimal elements are positively homogeneous | 5.3(a)–(c) |
| "PP Conventions" (dual-test prices in bits, value 0 at 0) | Conventions, "Units and values at zero" and "Reading the library" |

- **ArithmeticTensorProductFormulaPartII (ATPF2).** Cited by its filed numbers (§3, §4); it has no design yet, so the design re-checks them when it starts (Risks).

## Generality decisions (binding on the design)

**G1. Hypotheses dimension by dimension.** The Lean takes flats in all dimensions as one class. The design states each conclusion from the flat it actually uses:
- §7(b) and §15's first statement from (F_E) for the one space E;
- (AP) at a given d from (F_d) alone, and (BAP) at a given E from (F_E) alone;
- the filed forms "(AP) and (BAP) given (F_d) for every d ≥ 2" are then corollaries and stay final targets as filed.

By §2(i), (F_E) ⟺ (F_(dim E)), so the per-E and per-d forms are the same thing.

**G2. The planar case is a corollary.** By §2(i), (F_E) for dim E ≤ 2 follows from (F_2). (F_2) is ArithmeticTensorPricesPartII §8.4(d) at K = ℚ. So §§7(b), 14 and 15 hold for dim E ≤ 2 with the status of ArithmeticTensorPricesPartII §8.4(d), whose route rests on the inputs of its §8.1, stated there with locators only. In particular (AP) at d = 2 holds for every totally complex K with that status. This is the setting of ACT Theorem A.1 (the plane, totally imaginary K).
- The filing deliberately keeps the flat as a hypothesis in every dimension. That form stays as filed.
- The design adds the planar corollary as a final target (F11), with its status inherited and said in words. It claims nothing unconditional.

**G3. Every number field, every coefficient family dense at infinity.** The filing already writes §15 for every number field with its completions, which no declaration of the Lean states. The design keeps that generality. Density at the infinite places is used by §10 (descent of coefficients to K) and stays a hypothesis. The design does not claim thermal families for families that are not dense at infinity, such as the ℂ-family of a field with a real place. It records that case as not decided.

**G4. Recognition at every tariff.** §3(i) is stated for books at every tariff C, so for both values of the flag.
- For the nonarchimedean flag its status is that of ATPF2 §3(iii)–(iv), read through Part I 2.4.
- The new content, with its own status, is the archimedean flag.

**G5. The planar statements of ArithmeticTensorPricesPartII §9.0 become corollaries.**
- §5 is the height property for a dual-test price on any real inner product space E of positive dimension, at any finite set of places containing the infinite ones, with n_v-weighted rates, for approximations along infinitely many n.
- §6(iii) is square devices for minimal flats on any such E.
- The design states them at that generality and adds, as a Check or remark, that ArithmeticTensorPricesPartII §9.0(b)–(c) are their planar cases. It does not restate those sections.

**G6. General statements stated in full generality.** These are stated for their natural class and then applied:
- §8, the common eigenvector lemma, for every commutative monoid;
- the invariant probability by separation (§11, Needs), for every compact Hausdorff space with an action of a commutative monoid by continuous maps;
- the tilt lemma (§13, Needs), for every abelian group;
- the descent of max-norm distances (§10, Needs), for every ring map into a field with a nonarchimedean absolute value;
- the composition of asymptotic spans (§5, Needs), on the definitions of ArithmeticTensorPricesPartII §8.4.

**G7. Places and weights from Tau Ceti.** Places of K, |·|_v, n_v and the product formula are those of Tau Ceti `TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normAbs` and `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`, as in ArithmeticTensorPrices §2.1, with Mathlib `NumberField.InfinitePlace.Completion` and `NumberField.prod_abs_eq_one` beside them. The library's own place type (Transcendence/Arith/Place) is a locator only.

## Corrections the design must make

**C1. Ten parts.** The filed Scope says "the third of nine parts". The family has ten parts (Part I's G0). The README describes the family by Part X's list of subjects.

**C2. Citations of Part I and PP.** Use the two tables above. A citation of the stale PP numbering, or of Part I's filed numbers, fails the section check.

**C3. §6(i)–(ii) are mostly PP 5.3.**
- PlanarPricesInPositiveCharacteristic 5.3 states compactness of 𝒫, its minimal elements and their positive homogeneity, for every field and every real normed space.
- §6 restates none of it. What §6 owns is non-emptiness of 𝒫_K given (F_E) (change of field along ℚ → K, ArithmeticTensorPricesPartII §8.4(c)) and (iii), square devices.

**C4. §3 against Part I 4.3(f) and ATPF2 §3.**
- *Part I 4.3(f).* It already gives the value of copies_u at every tariff, so ρ(s) = w(s) + c_C, and the sum bound soft_(w(s)+c_C) + |s|·c_C·ln m. §3(ii)'s Fold(s, w(s) + (|s| + 1)·c_C) is stronger: soft_(v+d)(x) ≤ soft_v(x) + d·ln m for m entries. So §3(ii) states the Fold form, cites 4.3(f) for the rate, and records that 4.3(f)'s sum bound follows.
- *ATPF2 §3.* §3(i) for the nonarchimedean flag is ATPF2 §3(iii)–(iv) (G4). The design writes the dictionary between "a book obeying the rules at C with a crude bound on s" and ATPF2's crude price with its flag on, and says which status covers which flag.

**C5. §7(a) beside PP 5.4.**
- PlanarPricesInPositiveCharacteristic 5.4 obtains geometric prices from minimal planar dual-test prices.
- §7(a) is its form on every E, at the cold tariff of Part I 2.4: an exact price, together with subadditivity in the placement.
- The route cites PP 1.4, 5.1, 5.2 and 5.3, and ArithmeticTensorPricesPartII §1.2(a), and restates none of them.

**C6. The filed additions.** The filing lists five additions to other roadmaps. The design holds each as follows.
- *To ArithmeticTensorPrices §11.1, the adelic height inequality for flexible prices.* No addition is needed. The predicate is this roadmap's own definition, §4(a), for functions of tensors on layouts. Its comparison with the height inequality and the archimedean obstruction of ArithmeticTensorPrices §11.1, through Part I 2.4, is §4's Remark (i), with status T1.
- *To ArithmeticTensorPricesPartII §8.4, the composition of asymptotic spans.* *To ArithmeticTensorPricesPartII §4.1, an invariant probability by separation.* These two suppliers are still a pull request (#6991). Each statement becomes a section of this roadmap, placed at its first use and naming the supplier section it belongs beside.
- *To PadicFunctionalAnalysis §1.3, the descent of max-norm distances.* *To ConvexAnalysisAndDuality §3.1, the tilt lemma.* These are general statements, and both suppliers are on main. The design holds them under the board's rule for additions to roadmaps on main, with the full statement and route written once.

**C7. §1(d) contains a statement.** "The space of prices on E at a tariff is compact Hausdorff" is a theorem, not a definition (library T/Core/Compact.lean).
- Part I does not state it. Part I 4.5(i) gives the boundedness of real values that a route through Tychonoff's theorem needs, but only at full tariffs (C8).
- The design gives the claim its own clause, with a route and a status.

**C8. Full tariffs.**
- Part I states its Layer 4 rules at *full* tariffs: nonarchimedean, or a field isomorphic to ℂ with its modulus. Its Conventions say fullness enters only the lower bound of the atom formula 4.1(b).
- The completions K_v of a field with a real place give the tariff on ℝ with the flag on, which is not full. The filing claims §15 with the completions "whatever K".
- So wherever a route of §§3, 9, 13 or 14 cites a Part I clause from Layer 4 at an infinite place, the design checks that the clause does not use fullness. If it does, the design proves what it needs at every tariff or restricts the statement. It says which, place by place.

**C9. "Flat" is also a name in GaussianModelsFromPlanarPrices.**
- That roadmap is accepted on the board and comes later in the merge order. There an E-flat over K is a tensor valuation on E whose pair distance is the Euclidean distance.
- Here a flat is a dual-test price. Through PP 1.2, ln 2 times its price system is such a tensor valuation.
- The README says so once, in its Conventions, so that the two names are not read as one object.

**C10. §8's comparison.**
- The filed "Known or new" search misses two dualities of the same shape: ArithmeticTensorPricesPartII §5.2(i) (separation by tropical prices for compatible preorders with a power unit) and FritzVS2 Theorem 2.4 (p. 10: monotone homomorphisms to ℝ₊ and to the tropical reals detect the asymptotic preorder of a preordered semiring with a power universal element).
- The design compares §8 with both. It states whether §8 follows from either, and keeps its own T1 route if it does not.

**C11. Layer names.** The filing calls Layers 3 and 4 "stage B" and "stage C", which are the library's names. The README names each layer by its mathematics, for example "anchors from flats" and "thermal families from anchors".

**C12. Consumers named by the filing.** TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses are earlier in the merge order, and none of them cites this family. They are context for the manuscript's aims, not consumers. The README does not list them as consumers.

## Scope

This roadmap owns, given a flat over ℚ named in each statement that uses one:
- **Coefficient fields and thermal families (§1).** Coefficient fields at a place of a number field and their tariffs at a temperature t > 0. The three coefficient families (the completions, the ℂ-family, the extended family) and their density at infinity. Costs of matrices for a function of tensors. Prices compatible with an exact price. Thermal families. The statements (AP) and (BAP), named and not asserted there. Compactness of the space of prices at a tariff on E (C7).
- **Flats (§2).** Flats over a field on a metric space of sites, (F_E), (F_d), and their behaviour under isometries.
- **Recognition of the direct-sum law (§3).** Books at a tariff, the conditions Crude, Fold and Split, the shared-bit rate, and the recognition at every tariff (G4, C4).
- **Anchors from flats (§§4–7).** The adelic height inequality and anchors (§4). The height property of a dual-test price with Euclidean wires and square devices on E at any finite set of places (§5). Minimal flats over a number field and their square devices (§6). Exact prices from homogeneous flats, and the existence of an anchor given (F_E) (§7).
- **Thermal families from anchors (§§8–14).** The common eigenvector lemma (§8). Fair books and candidates (§9). A candidate for every tensor (§10). Climates (§11). The passage from integral to all tensors (§12). The parity probe and the exact rates (§13). Thermal families from an anchor (§14).
- **The statements and the manuscripts (§§15–16).** The arithmetic statements given flats (§15), and their comparison with ACT Theorem A.1 and OAI26RHE Theorem 3.27 (§16).
- **General statements first used here (G6, C6).** The composition of asymptotic spans and the invariant probability by separation are owned here as sections. The descent lemma and the tilt lemma are held as additions to PadicFunctionalAnalysis and ConvexAnalysisAndDuality.

Not owned here:
- Everything Part I owns (the tables above).
- Crude prices, folding at every absolute value with the kernel flags of ATPF2, and the geometry of a price: ATPF2 §§3–4.
- Dual-test prices, their laws, separation, compactness, insertion and change of field, the tensor-free metric theorem, means of samples, and the planar profiles, square devices and height property: ArithmeticTensorPricesPartII §§1.2, 4.1, 6.2, 8.4, 9.0.
- Pull-backs, local-price laws, joint convexity, the shared bit on convex sets, minimal homogeneous dual-test prices and planar geometric prices: PP 1.2, 1.4, 5.1–5.4.
- The product formula and flexible and local prices: ArithmeticTensorPrices §§2.1, 8.3–8.4, 9.2.
- The method of types (LargeDeviations §6.1), Radon probabilities on compact Hausdorff spaces (ClassicalErgodicTheory §0.6) and the Markov–Kakutani theorem (AmenableGroups §9.2).
- The existence of flats in dimension ≥ 3, which is Parts IV–IX. Nothing here asserts a flat; G2's planar corollary inherits its status from ArithmeticTensorPricesPartII §8.4(d).
- The unconditional (AP) and (BAP), which are Part IX §3.

## Final targets

Notation as filed:
- K is a number field and v runs over its places, with n_v the local weights (G7).
- E is a finite-dimensional real inner product space.
- "Given (F_E)" means: some dual-test price over ℚ on E (ArithmeticTensorPricesPartII §8.4) has wire pseudometric ‖a − b‖.

Library locators are paths under lean/OAI/NumberTheory of OAI26lib at commit 25d68c0, with declaration names. The filed file:line locators match that commit. Statuses are those of the filing (T1, T2, "the manuscript states").

**F1 (§14) Thermal families from an anchor.** Let H be an exact price on E over K that is an anchor (§4(b)). Let k be a family of coefficient fields with ι_v of dense range at every infinite place, and t > 0. Then a thermal family for (H, k, t) exists (§1(d)).
- No hypothesis on K beyond being a number field, and none on E beyond finite dimension.
- Locator: HeckeWeil/T/Parity/Correction.lean `Anchor.thermal`.
- Status: T1 given §§11–13, with §13(i) T2. The design adds the fullness check of C8.

**F2 (§7(b)) Anchors from flats.** Let dim E ≥ 1. Given (F_E), there is an exact price on E over K that is an anchor.
- Locator: HeckeWeil/T/Exact/Exists.lean `anchor_exists`, whose hypothesis is exactly a dual-test price over ℚ on E with d = dist.
- Status: T1 given §§5, 6, which are partly T2 (Risk 2 on the law class the library installs).

**F3 (§15) The arithmetic statements given flats.**
- (a) Let dim E ≥ 1. Given (F_E), some exact price H on E over K has a thermal family for (H, k, t) for every family k dense at infinity and every t > 0. In particular this holds for the completions of K, for every number field K.
- (b) (AP) at d: given (F_d) with d ≥ 2, for every totally complex K there is an exact price H on ℝ^d over K with a thermal family for (H, ℂ-family, t) for every t > 0 (G1).
- (c) (BAP) at E: given (F_E) with dim E ≥ 2, for every totally complex K there is an exact price H on E over K with a thermal family for (H, extended family, t) for every t > 0 (G1).
- (d) As filed: (AP) and (BAP) given (F_d) for every d ≥ 2.
- Locators: HeckeWeil/T/Prices.lean (`actual`, `actual_dense`, `completion_dense`, `big_dense`, `anchor`, the instance `TargetAPI`); HeckeWeil/T/Defs.lean (`ArithmeticPrices`, `BigArithmeticPrices`); HeckeWeil/T/Arithmetic.lean.
- Status: T1 given the flat, with the T2 sections on the route named as filed.

**F4 (§5) The height property on a Euclidean space.** Let H be a dual-test price on E over K with d_H(a, b) = ‖a − b‖ and with square devices (ArithmeticTensorPricesPartII §9.0, with E for ℝ²), and dim E ≥ 1. Then H, read with −∞ at 0, has the adelic height inequality (§4(a)).
- Locators: HeckeWeil/T/Coffer/Short.lean `fence_square`, Coffer/Close.lean `fence_flat`.
- Status: T2. ArithmeticTensorPricesPartII §9.0(c) is its planar case (G5).

**F5 (§6) Minimal flats over a number field.** Let dim E ≥ 1. Given (F_E):
- (i) the dual-test prices on E over K with Euclidean wires form a nonempty compact set;
- (ii) its minimal elements, which exist and are positively homogeneous by PP 5.3;
- (iii) each minimal element has square devices.
- Locators: HeckeWeil/T/Cube/Base.lean, Cube/Proof.lean (`square`); Coffer/Close.lean `exists_fence`.
- Status: (i)–(ii) T1, (iii) T2 (C3).

**F6 (§7(a)) Exact prices from homogeneous flats.** Let K be any field and p a positively homogeneous dual-test price on E over K with d_p = ‖·‖. Then ln 2·p, with −∞ at 0, is an exact price on E over K (Part I 2.3), and p((f + g)_*x) ≤ p(f_*x) + p(g_*x) for all objects x on a set I and all f, g : I → E.
- Locator: HeckeWeil/T/Exact/Convert.lean (`price`, `subadd`, `exactPrice`).
- Status: T1 (C5).

**F7 (§3) Recognition of the direct-sum law.** Let E be a real normed space, C a tariff on a field K, and p a book obeying laws (1)–(4) and (6) of Part I 2.3. Let s ⊂ E be nonempty and finite.
- (i) If Crude(s, w) holds for some w, then Split(s, ρ_p(s)) and Fold(s, ρ_p(s) + |s|·c_C) hold.
- (ii) For E finite-dimensional, every price at C has ρ(s) = w(s) + c_C and Fold(s, w(s) + (|s| + 1)·c_C).
- Locators: HeckeWeil/T/Core (Book.lean, Fold.lean, Shared.lean, Direct.lean, Words.lean).
- Status: T2. For the nonarchimedean flag, the status of ATPF2 §3 (G4, C4).

**F8 (§8) A common eigenvector lemma** (general statement, G6). Let M be a commutative monoid and p : M → [0, ∞) with p(1) = 1, such that for each x some C_x has p(xy) ≤ C_x·p(y) for all y. Then for every x₀ there is a p-dominated monoid homomorphism q : M → (ℝ, ·) with q(x₀) ≥ lim sup_n p(x₀^n)^(1/n). The filing gives the stronger form: p(x₀^n) < b^n for all large n whenever b > q(x₀).
- Locators: Transcendence/Schanuel/ThermalPrice/Eigenvector.lean; ExtendedRiemannHypothesis/Price/Envelope/Extract.lean.
- Status: T1 (route in full in the filing). Comparison as in C10.

**F9 (§11 with its Needs) Invariant probabilities and climates.**
- (a) Let X be a compact Hausdorff space, and let a commutative monoid act on X by continuous maps. Let S be an additive submonoid of C(X, ℝ), stable under the action, each of whose members is ≥ 0 somewhere. Then some regular Borel probability on X is invariant under the action and has ∫ f ≥ 0 for every f ∈ S.
- (b) For an anchor H and a family k dense at infinity, a climate exists.
- Locators: HeckeWeil/T/Cloud/Mean.lean (`stationary`), Cloud/System.lean (`Climate`, `exists_climate`).
- Status: (a) T1 by the route through ArithmeticTensorPricesPartII §4.1, ClassicalErgodicTheory §0.6 and AmenableGroups §9.2; (b) T1 given §10.

**F10 (§13(iv), §12) Exact rates and summability.**
- §13(iv): every candidate in the support of a climate has shared-bit rate exactly w(s) + c_v at every place v and every nonempty finite s ⊂ E.
- §12: for a climate, every layout and every nonzero tensor over K, the family v ↦ n_v·gain_v is summable over all places with sum ≥ 0.
- Locators: HeckeWeil/T/Parity/Correction.lean (`correct`), Cloud/Arithmetic.lean.
- Status: §13(iv) T1 given §13(i) (T2); §12 T1.

**F11 (G2) The planar case.** For dim E ≤ 2, the conclusions of F2 and F3(a) hold with (F_E) replaced by ArithmeticTensorPricesPartII §8.4(d) at K = ℚ, and F3(b) holds at d = 2 the same way. The status is that section's, said in words.
- Locator: ACT Theorem A.1 (p. 6) is the manuscript's statement in this setting (§16(a)).
- Status: T1 given ArithmeticTensorPricesPartII §8.4(d) and F2, F3.

Supporting statements that the final targets need, with the filed statuses: §1(a)–(e) and C7; §2(i) (T1); §4 (definitions, remarks T1); §9(i)–(iii); §10 (a candidate for every tensor, T2); §11(i); §13(i)–(iii); §16 (the manuscripts state; the comparisons T1).

## Suppliers

All are on main or earlier in the merge order, or must be placed earlier (ATPF2). Recommended merge-order position: after PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII, and before ArithmeticTensorProductFormulaPartIV–X.

- **ArithmeticTensorProductFormula** (Part I, accepted design; merge order after ArithmeticTensorPricesPartII): 1.1, 1.3(a); 2.1–2.5; 3.1–3.2; 4.3(f); 4.5(i) (tables above; C8 on fullness).
- **ArithmeticTensorProductFormulaPartII** (#40700, target): §3 (crude prices, folding and direct sums, and (vi) dual-test prices as prices at width w_p); §4 (the geometry of a price, with the CN clause for the classes of ArithmeticTensorPricesPartII §6.2 in its Needs). It must precede this roadmap in the merge order.
- **ArithmeticTensorPricesPartII** (#6991; merge order before Part I):
  - §1.2(a) (translation invariance);
  - §4.1 (a minimax lemma for means);
  - §5.2(i) (comparison for §8);
  - §6.2 (the tensor-free metric theorem);
  - §8.4(a)–(d) (dual-test prices: laws, separation, compactness with insertion and change of field, the plane);
  - §9.0(a)–(c) (profiles, square devices, the planar height property).
- **PlanarPricesInPositiveCharacteristic** (#7654, package accepted; merge order after Part I): 1.2 with its API, 1.4, 5.1, 5.2, 5.3, 5.4.
- **ArithmeticTensorPrices** (main):
  - §2.1 (the product formula; the sign of finite sums for algebraic integers);
  - §8.3 (flexible prices);
  - §8.4 (local prices);
  - §9.2(c) (moving legs);
  - §11.1 (the height inequality and the archimedean obstruction, for §4's remarks).
- **LargeDeviations** (main): §6.1 (the method of types).
- **ClassicalErgodicTheory** (main): §0.6 (Radon probabilities on compact Hausdorff spaces).
- **AmenableGroups** (main): §9.2 (the Markov–Kakutani theorem).
- **ConvexAnalysisAndDuality** (main): §3.1 (directional derivatives; the tilt lemma is held as an addition there, C6).
- **PadicFunctionalAnalysis** (main): §1.3 (finite-dimensional spaces; the descent lemma is held as an addition there, C6).
- **Comparison only, for §8:** AsymptoticSpectra §§1.2–1.3, ProbabilisticAndMetricNumberTheoryPartII §3.1, ConesOfRankKAndMonotoneFlows (Scope and ownership).
- **Mathlib:**
  - `NumberField.InfinitePlace`, `NumberField.InfinitePlace.Completion`, `NumberField.FinitePlace`, `NumberField.prod_abs_eq_one`, `NumberField.IsTotallyComplex`, `NumberField.InfinitePlace.Completion.surjective_extensionEmbedding_of_isComplex`;
  - `AlgebraicClosure`, `spectralNorm.nontriviallyNormedField`, `DenseRange`, `IsIntegral`;
  - `MeasureTheory.Measure.Regular`, `MeasureTheory.Measure.support`, `HasSum`, `Ultrafilter`, `isCompact_univ_pi`;
  - `geometric_hahn_banach_point_closed`, `RealRMK.rieszMeasure`.
  - Mathlib's `MeasureTheory.Measure.Regular.map` is stated for homeomorphisms, so §14's push-forward of a regular measure along a continuous map of compact Hausdorff spaces is a step the design writes.
- **Tau Ceti:** `TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one` (G7); `TauCeti.softMaximum`.

## Consumers

From the filed texts of the later parts (board issues, read as data):
- **ArithmeticTensorProductFormulaPartIV** (#40862): §2, (F_k) for every k is its induction's conclusion.
- **ArithmeticTensorProductFormulaPartV** (#40863): §§1(a)–(d), 2, 3(ii), 7(b), 14.
- **ArithmeticTensorProductFormulaPartVIII** (#40870): §2, the negation of (F_(k+1)).
- **ArithmeticTensorProductFormulaPartIX** (#40875):
  - §§1, 2 and 2(i);
  - §5's Needs (the composition of spans);
  - §7(b) at K = ℚ and §14, for the barrier of its induction;
  - §15, for its unconditional (AP) and (BAP);
  - §16.
- **ArithmeticTensorProductFormulaPartX** (#40876): §§2, 2(i), 8 and §10's route.
- **Possible later consumers:**
  - any roadmap on arithmetic prices over number fields, which could cite §§1, 4 and 14;
  - roadmaps on positive operators or invariant states, which could cite the general statements of G6.

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0, which is also the head of main today.
  - Licence class `author-page`, certified, Apache-2.0; machine-written and unrefereed. It is consulted as text and not built.
  - Recorded in packages/ArithmeticTensorProductFormulaPartIII/sources.toml. The filed file:line locators were checked against this commit for the headline declarations (report).
- **ACT.** OpenAI, *Adelic comparison for tensors and Hodge filtrations*, OpenAI Math Release preprint, December 11, 2026 edition, same repository and commit.
  - Licence class `author-page`, certified. Same file and key as in ArithmeticTensorPrices and ArithmeticTensorPricesPartII.
  - Locators, checked against the printed running heads: Theorem A.1 (p. 6); Lemma A.6 (p. 12); Section A7 (p. 20) with Lemma A.10 (p. 21); Section A8 (p. 22) with Lemma A.11 (p. 23) and the paragraph "Simultaneous selection" (p. 24); Section A9 (p. 25).
  - Compared only (§§3, 4, 9–11, 13, 16).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026 edition, same repository and commit.
  - Licence class `author-page`, certified. Same file and key as in Part I.
  - Locators: Definition 3.25 (p. 124); Theorem 3.27 (p. 125); Section 3.2.1.2 (p. 126) with the paragraph "Recognizing the direct sum rule" (p. 127); Definition 3.44 (p. 157).
  - Compared only (§§3, 4, 16).
- **FritzVS2.** T. Fritz, *Abstract Vergleichsstellensätze for preordered semifields and semirings II*, arXiv:2112.05949v5, Theorem 2.4 (p. 10). Open repository, certified. Comparison for §8 (C10).
- **Citations of build/main.tex.** The filing cites the manuscripts by line of build/main.tex. The README cites printed numbers and pages only.
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Unrefereed, machine-written sources; T2 sections not built.**
   - §§3, 5, 6(iii), 9(iii), 10 and 13(i) are T2. Their proofs were read only as far as each section says.
   - Nothing was built, so the absence of `sorry` and of extra axioms beneath the declarations was not checked.
   - The README says so in its Scope and in each T2 status.
2. **The law class behind §7(b).**
   - The library's `anchor_exists` begins by installing a law class through a term assembled with the planar statement and the diagonal argument (HeckeWeil/T/Exact/Laws.lean).
   - The filing claims that the route of the anchor calls only fields that are ArithmeticTensorPricesPartII §8.4(a)–(c).
   - The design must confirm this by reading. Otherwise F2's status depends on the inputs of ArithmeticTensorPricesPartII §8.1.
3. **Suppliers still in motion.**
   - ATPF2 has no triage or design yet. Its §§3–4 may be renumbered or reorganised, and it must be placed before this roadmap in the merge order.
   - ArithmeticTensorPricesPartII (#6991) and PlanarPricesInPositiveCharacteristic (#7654) are open pull requests, and PP has already renumbered once (C2).
   - Run `roadmaps overlaps` on both before submitting.
4. **Fullness at real places (C8).** If a cited Part I clause needs a full tariff, the claim of §15 for the completions of a field with a real place needs its own route at the tariff on ℝ.
5. **Holding the additions (C6).** Two additions go to roadmaps on main, and the board's rules for additions at the design stage apply. Two become sections here, and one is dropped in favour of §4's own definition.
6. **Suggested.lean.**
   - The headlines need layouts, prices at a tariff, exact prices, coefficient fields, compatible prices and thermal families (F1, F3). F2–F5 also need dual-test prices, with dual tests and asymptotic spans (ArithmeticTensorPricesPartII §8.4).
   - None of these is in the pinned libraries, and roadmap Lean files cannot be imported.
   - From lightest to heaviest, the candidates are:
     - F8 (a statement on commutative monoids);
     - F9(a) (compact Hausdorff spaces and measures);
     - F1 (prices with their laws as Prop fields, `Thermal` with Mathlib measures);
     - F2/F3 (with the dual-test price definition).
   - No data may be defined by `sorry`, and no `set_option` may be used. The definitional load of dual-test prices is the main risk to elaboration time.
7. **Size.** Sixteen sections, about forty statements, five held additions and a comparison section make a long README. The T2 routes stay at the level of the library's named steps, as filed.
8. **§8 may be known.** If C10's comparison shows §8 is a case of a published duality, the design cites it, and the "general statement, to move to a roadmap of its own" label changes accordingly.
