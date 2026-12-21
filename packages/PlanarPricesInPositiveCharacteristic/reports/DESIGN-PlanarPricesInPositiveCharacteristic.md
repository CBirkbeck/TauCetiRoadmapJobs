# DESIGN-PlanarPricesInPositiveCharacteristic

Design of the roadmap PlanarPricesInPositiveCharacteristic from the triaged target `packages/PlanarPricesInPositiveCharacteristic/target.md`.

Deliverables:
- `packages/PlanarPricesInPositiveCharacteristic/design/README.md`;
- `packages/PlanarPricesInPositiveCharacteristic/design/plan.json`;
- `packages/PlanarPricesInPositiveCharacteristic/sources.toml`.

Validator (`lanes.design.validate_plan` and `design_summary`): no problems. The summary reads "design of PlanarPricesInPositiveCharacteristic: 6 layers, 21 targets, 39 tests, 1 gap (1 for suppliers)".

## What the design covers

The overview states four headlines:
- no exact resolution of the crossing modulo any m ≥ 2, hence no cheap resolutions over 𝔽_p;
- planar dual-test prices over every field of characteristic p;
- minimal planar dual-test prices are geometric prices over every field, with the every-field consequences;
- the equivalence and truth of the five planar forms at each p.

| Layer | Sections | Content |
|---|---|---|
| 1 Dual-test prices, price systems and local prices | 1.1–1.4 | Dual tests are exact spans outside number fields (1.1). Dual-test price ⇒ price system (1.2, with pull-backs as API). Price system ⇒ dual-test price outside number fields, mutually inverse (1.3). Dual-test price ⇒ local price at width w_p (1.4, via the planned addition to ArithmeticTensorPrices Layer 9). |
| 2 The residue reading of the diagonal argument | 2.1–2.3 | The five changed clauses of ArithmeticTensorPricesPartII §8.1 (2.1), the inputs (a_m), (c_m), (d_m), (e_m) with locators only (2.2), and the failure of the patch rule at every m ≥ 2 (2.3). |
| 3 Exact resolutions modulo an integer | 3.1–3.3 | Definition; divisors; mod p ⇔ cheap over 𝔽_p; the table bound is harmless (3.1). Outline: exact ⇒ patch rule at m (3.2). None for m ≥ 2, so (N)_p, written route plus second route (3.3). |
| 4 Planar dual-test prices in characteristic p | 4.1–4.3 | Non-tree dual-test price ⇔ no cheap resolutions, the converse outside number fields (4.1). Four sites ⇒ plane over every field (4.2). The target PC3 (4.3). |
| 5 Convexity, shared bit, geometric prices | 5.1–5.4 | Joint convexity of price systems and of dual-test prices (5.1). Shared bit = V₁ on convex sets (5.2). Minimal dual-test prices on normed spaces are homogeneous (5.3). A minimal planar dual-test price is a geometric price over every field (5.4). |
| 6 The planar forms | 6.1–6.4 | (P)_p, (P′)_p, (P_L)_p, (S)_p, (N)_p equivalent (6.1). Consequences over every K of characteristic p (6.2). They hold, by two routes (6.3). Every field (6.4). |

**Filed parts and their sections.** These ids are kept for RankTestsAndBlockApproximation and DC; the README's consumer record has the same table in prose.

| Filed part | Section here |
|---|---|
| PC1(a) definitions, PC1(b) inputs, PC1(c) | 2.1, 2.2, 2.3 |
| PC2(a), (b), (c) and its corollary | 3.2, 3.3, 3.1 and 3.3 |
| PC3 | 4.3 |
| PC4(a)(i), (ii), (iii) | 1.2, 1.3, 1.4 |
| PC4(b)(i), (ii), (iii) | 5.1, 5.2, 5.3 |
| PC4(c)(i), (ii), (iii) and its corollary | 6.1, 6.2, 6.3 and 6.4 |
| PC4(d) | the paragraph "Comparison with the manuscripts" in Scope and ownership |
| triage G3 every-field corollary | 6.4 |

**New sections.** The triage did not list these; each is needed by a chain.
- 1.1, the span lemma. It is used by 1.3 and 4.1(b). The library has it at 𝔽_p (NonTree.lean, span).
- 4.2 at every field. ArithmeticTensorPricesPartII has it only inside the route of its 8.4(d), over ℚ.
- 5.4, the bridge from a dual-test price to a geometric price. The triage's equivalence PC4(c)(i) had no route into (P)_p other than G2. 5.4 closes the cycle (P_L)_p ⇒ (P)_p from 1.4, 5.2 and 5.3, over every field.
- 4.1(a), the direction "non-tree dual-test price ⇒ no cheap resolutions" over every field.

## Decisions and departures from the triage

- **G2, two routes.** Kept. The written route goes through the residue inputs (2.2, 3.2). The second route is ArithmeticTensorPricesPartII §§9.2(b) and 2.3(b), then ArithmeticTensorPrices §9.3(d). It is written as a "Second route" paragraph in 3.3 and 6.3, and in the convention "Two routes". 3.3, Layers 4–6 and 6.4 hold through either input set. Only 2.3 needs the residue inputs.
- **G3: "the hypothesis of PC4(a)(ii) is needed".** Not adopted, because it is unproved.
  - What is proved: the route needs it, since over ℚ a dual test is weaker than a span. A computed Check shows this: c = 1, t = (1, 0), Q = {(1, 5)}.
  - Whether every price system over a number field is a dual-test price is listed as "not claimed" under "owned by no roadmap".
- **G5, the converse of SP §1.4(c).** It is not a section of its own. Its only use is the block-family law in the passage from price systems to local prices, which is the converse of ArithmeticTensorPrices §9.3(b).
  - That statement belongs to ArithmeticTensorPrices, which is on main and active. So it is a gap, `price-systems-are-local-prices`, with section "Layer 9: Laws of local prices".
  - The block-family argument sits in the route of that addition. It is written out in Exact supplier contracts.
  - The GaussianModelsFromPlanarPrices design (accepted, ORDER 517) has the same gap, with the same slug and the same supplier layer. Its unsubmitted package plans the addition as ArithmeticTensorPrices §9.4. The section must land once: the package that reaches ArithmeticTensorPrices first adds it, and the other cites it.
- **PC4(b)(i).** Its route is ArithmeticTensorPricesPartII §1.1 applied to the local price of the addition. It is stated for price systems, which is more general, and dual-test prices follow by 1.2.
- **PC4(b)(iii).** The route is made explicit:
  - (b) every member satisfies p(a·x) ≤ a·p(x) for 0 < a ≤ 1, by joint convexity towards the origin and colocation;
  - (c) D_a maps the set to itself, so a minimal member is fixed by D_a.
- **PC4(d).** It is a paragraph of Scope and ownership, not a layer section, because it states no theorem.
- **Status words T1/T2/T3.** They are replaced by "Route detail" lines, the convention of ArithmeticTensorPricesPartII:
  - T1 becomes "in full";
  - T2 (3.2) becomes "an outline of the library's steps";
  - T3 (2.2) becomes "stated here with locators only".
- **Library locators** give file and declaration name, never line numbers. The triage's line numbers were checked at 25d68c0 (repository line = extraction line − 4) and agree:
  - Spec.lean 13–15 and Existence.lean 60–66;
  - NonTree.lean 154–186;
  - Exact.lean 29–35 and 159;
  - NoPatch.lean 19–31;
  - Flavor.lean 11–43;
  - Final.lean 33–43;
  - Shear.lean 62 and 65.
- **The residue reading.** The five changed clauses were read in the library: Soup.lean (Host.val, Soup.term), GrammarKnit.lean (bundleValue), GrammarSpec.lean (Compression), Near.lean (Near) and Flavor.lean (Expands). No other clause uses the flavour.
- **Short entries.** The library's ShortEntry (Schanuel/TensorPrice/Basic.lean) is "NumberField K → integral and bounded conjugates". It holds for every element of a field that is not a number field, as in ArithmeticTensorPricesPartII §8.4.

## Notions moved down from later roadmaps

GaussianModelsFromPlanarPrices is ORDER 517. This roadmap will be placed after ArithmeticTensorPricesPartII (512). Its design is accepted on the board.
- Its §4.1, joint convexity of tensor valuations (ln 2 times price systems), is 5.1 here, stated for price systems.
- Its §4.3, the shared bit of an E-flat equals W, is 5.2 here, stated more generally: on every convex C ⊆ E.

Both are needed here (5.2 and 5.4). Because that roadmap comes later, they are stated here. Its next round should cite 5.1 and 5.2, and its §§4.1 and 4.3 become citations. Nothing here waits on that.

## Proposed Part IIs

None. Spectral flats of dimension at least 3 and Euclidean prices on infinite-dimensional Hilbert spaces are listed as owned by no roadmap. Both routes here rest on the planar ArithmeticTensorPricesPartII §6.2(a).

## Gaps

| Slug | Supplier | Section | Needed by | Statement |
|---|---|---|---|---|
| price-systems-are-local-prices | ArithmeticTensorPrices | Layer 9: Laws of local prices | 1.4, 5.1 | A price system on (X, d) over K, given −∞ at zero tensors, is a local price for the trivial absolute value at its shared-bit price δ, which is a width function with pair values d. This is the converse of ArithmeticTensorPrices §9.3(b), with the route written in the README's supplier contracts. |

ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors are open pull requests, so no addition is planned for them. The triage had planned the block-family fact for SP; it now sits in the route of the ArithmeticTensorPrices addition.

## Ownership against open pull requests

`roadmaps grep` covered main and the 412 open heads.
- "dual-test price", "patch rule": only ArithmeticTensorPricesPartII, plus revision pull requests of ArithmeticTensorPrices that quote it.
- "exact resolution modulo", "residue reading": no match anywhere.
- "block famil": ArithmeticTensorPrices and ArithmeticTensorPricesPartII. Neither states that a block-family sum is ≈ the direct sum.

GaussianModelsFromPlanarPricesPartII (open) was read; it owns nothing of this roadmap.

`roadmaps overlaps` on the three suppliers:
- ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors: no other pull request changes them, and no cited id is dropped.
- ArithmeticTensorPrices: two revisions (#5447, a pin bump, and #7134, which removes references to roadmaps not on main). Neither drops an id cited here, so the README cites ArithmeticTensorPrices as on main.

DivisorClassesOnSurfacesOverFiniteFields is a board design, not in ORDER. Its §6.2, (P) ⇒ (P′)_p, is the route of 6.2(c) here. Its next round can cite 6.3 for (P′)_p, which needs this roadmap before DC in the merge order. Nothing here cites DC.

No passage of any fetched page, roadmap or library file asked for an action. Nothing was treated as an instruction.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: units, tree-like | E_ab(4) at distance 3; unit square, cyclic corners | 3·log₂ 4 = 6; crossing sum 2√2 ≈ 2.828 against 2 and 2 | witnesses hold | witnesses written |
| 1.1 span lemma | ℚ with c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | short f: 5·abs(f₂) ≤ 2 ⇒ f = 0, so dual-tested but not in span; over 𝔽₃, f = (1, 1) gives 1 + 5 = 6 ≡ 0 and ⟨f, t⟩ = 1; 2^b < 1 ⇒ Q = ∅ ⇒ t = 0 | true only outside number fields | hypothesis "not a number field"; ℚ case as a Check |
| 1.2 dual-test ⇒ price system | two sites at ℓ; E_aa(2); constant pull-back | E_ab(r) ↦ ℓ·log₂ r; e₀⊗e₀ + e₁⊗e₁: 0, 0 ↦ ℓ (sum constant attained); d_p(a, a) = 0 | holds | pull-back API proved (AsymptoticOrder.map in the library) |
| 1.3 price system ⇒ dual-test | X with < 2 points; two points over 𝔽_p; ℚ | p ≡ 0 meets the law; ℓ·log₂ rank; over ℚ step 2 breaks at the 1.1 instance | holds outside number fields; converse over number fields unknown | triage "needed" replaced by "not claimed" |
| 1.4 dual-test ⇒ local price | two sites at g; block family (T, 0) with value 0 at zero | soft_g(0, 0) = g = F(E_ab(2)); soft_g(g, 0) = g·log₂ 3 ≈ 1.585·g ≠ g | needs −∞ at zero | Check added |
| AP Layer 9 addition | S a point; δ(S) = 0; a site without legs | law = max; at most one nonzero member; ⊕-additivity of Φ | holds | block-family ≈ ⊕ argument written in the route |
| 2.1 residue reading | m = 2 against dyadic, pin counts (0, 1); nearness mod 3 | dyadic 1/2, residue 0; 7 − 1 − 3·2 = 0; min over z of 5 − 3z in absolute value is 1 > 1/4 | readings differ at m = 2 | Checks |
| 2.2 inputs | the residue flavour at m = 2, 3 | — (stated with locators only) | not checkable here | the locators are the stepFlavor declarations applied in NoPatch.lean |
| 2.3 no patch rule at m | m = 1, 2, 3; z = 0, ±1 | m = 1, z = 1: 0 ≤ 1/2, so the argument fails; m = 2: values 1, 1, 3; m = 3: 1, 2, 4; 1/4 + 1/4 = 1/2 < 1 | needs m ≥ 2 | hypothesis kept; Check |
| 3.1 exact resolutions | m = 1; D = 1; 𝔽₃ lift; m = 6; floor comparison | empty family at m = 1; 2^w terms at D = 1; −1 ↦ 2 ≤ 2^w; mod 6 gives mod 2 and mod 3; 2^(w/(2D)) ≤ 2^⌊w/D⌋ for w ≥ 2D (D = 3, w = 7: 2.24 ≤ 4) | holds | (c) added: the table bound is harmless |
| 3.2 exact ⇒ patch rule | digits mod 5; energy bound at K = 1, so N = 4 | 4 ≡ 1 + 1 + 1 + 1; 32·N⁴·w = 8192·w | outline only | marked as an outline |
| 3.3 none mod m | D = 1 | the clause always holds, so the failing D is ≥ 2 | holds | Check |
| 4.1 non-tree ⇔ no cheap | cut pseudometric A = {1, 2}; Euclidean square; ℚ | pair sums 0, 2, 2 (tree-like); δ ≥ √2 > 0 and d/δ non-tree; ℚ excluded in (b) | (a) every field; (b) outside number fields | split into (a) and (b) |
| 4.2 four sites ⇒ plane | three points; bound D with o = 0, S = {o, (1, 0)}, x = (2, 0), y = (0, 3) | tripod, so no violation; ‖r x − r y‖ = 1 ≤ 2 + √13 + 3 ≈ 8.606 | holds over every field | generalised from ℚ to every K |
| 4.3 PC3 | p = 2, K = 𝔽₂(t); wires over 𝔽_p | change of field keeps d (wires have entries 0, 1) | holds | Check on infinite fields |
| 5.1 joint convexity | t = 0; wire ends (0,0), (2,0) / (0,0), (0,2), t = 1/2 | both sides H(T; x); √2 ≈ 1.414 ≤ 2 | holds | stated for price systems |
| 5.2 shared bit = V₁ | unit square; equilateral side 1; tetrahedron in ℝ³; star tree on triangle and centre | 2; 3/2; 1.8245; 1 + 1/√3 ≈ 1.577 > 3/2 | holds on convex C; non-convex C not claimed | generalised from E to convex C |
| 5.3 minimal homogeneous | a = 1; a = 1/2 on the triangle label; a wire under D_a | identity; 1.707 ↦ 0.854; a⁻¹·‖a·u − a·v‖ = ‖u − v‖ | holds on real normed spaces | (b) made explicit |
| 5.4 bridge | wire; unit-square label; dilation by 3; entry size | ‖a − b‖·log₂ q; 2·log₂ q; tripled; entry size is local only at width 0 | (a) any p; (b) needs minimality for homogeneity | split into (a) and (b) |
| 6.1 equivalence | two points; unit square at a = 2; flattening rank across {x} | a = ℓ; √2 ≈ 1.414 and 2^(√2/2) ≈ 1.633 ≤ 2; values a, a, 0 | cycle closes through 5.4 | step 4 new |
| 6.2 consequences | Φ on the unit square; three corners | √2 > 1; V₁ ≈ 1.707 between √2 and 2 | holds | — |
| 6.3 forms hold | both routes | both pass through (N)_p | holds | — |
| 6.4 every field | ℚ and 𝔽₂; shared bit forced on the square | separate routes; 5.2 gives 2, not √2 | holds | last clause of (c) from 5.2 |

Context, generality and vacuity.
- There is no Lean file at the design stage. The planned statements (Conventions, "Formal statements") need `[Fact p.Prime]` and `[CharP K p]` for 6.2 and 3.3, and the not-a-number-field hypothesis nowhere in Lean.
- Generality matches between README and plan:
  - "every field of characteristic p" (4.3, 6.2);
  - "every field that is not a number field" (1.1, 1.3, 4.1(b));
  - every field (4.2, 5.1–5.4, 6.4);
  - convex subsets of real inner product spaces (5.2);
  - real normed spaces (5.3).
- No statement quantifies over data unrelated to its construction. No hypothesis contains its conclusion.

Imported lemmas. The hypothesis of ArithmeticTensorPricesPartII §1.1 is W({x_i, z_i}) = t·W({x_i, y_i}) on legs of dimension ≥ 2. Here W = δ, whose pair values are d by the addition, so the hypothesis is the one of 5.1.

## Sources

- All three keys (OAI26lib, OAI26TCD, OAI26) were already in the manifest at 25d68c0. Their locators and cited-for ids now name the design's sections.
- Library modules were read through the sources service into scratch manifests, one per module. The package manifest keeps the one key OAI26lib. Modules read:
  - FF: Spec, NonTree, Exact, NoPatch;
  - D: Flavor, Near, Soup, Host, SoupFast, GrammarKnit, GrammarSpec, PatchSpec, PatchLocal, Final, PatchCrossing, Scale;
  - Schanuel: TensorPrice/Basic, Cube/Geodesic;
  - RankTests/Rectangles/Shear.
- TensorPrice/Labels.lean and TensorPrice/Mask.lean were refused as "unrecognised file, not a document". Nothing here relies on them; ArithmeticTensorPricesPartII §8.4, the supplier, covers their content.
- Page checks:
  - OAI26TCD: Definition 2.18 and Theorem 2.20 are on printed p. 15, and the page markers are the printed pages.
  - OAI26: Theorem 1.1 is on p. 2, Theorem 1.2 on p. 3, and spectral spaces in §2.2 on p. 8.
- No text is missing, and no `needs-references.toml` was written.

## Dependency checks

Direction check (`gate --candidate … --only PlanarPricesInPositiveCharacteristic --order … --content …`), exit 0:

```
candidate: PlanarPricesInPositiveCharacteristic is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 189 edges, 0 problem(s)
```

Section check (`gate --sections … --name PlanarPricesInPositiveCharacteristic --content …`), exit 1:

```
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:56: SpectralPointsOfPlacedTensors §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:56: SpectralPointsOfPlacedTensors §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:56: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:73: SpectralPointsOfPlacedTensors §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:73: SpectralPointsOfPlacedTensors §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:73: SpectralPointsOfPlacedTensors §4.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:73: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:193: SpectralPointsOfPlacedTensors §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:193: SpectralPointsOfPlacedTensors §9.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:209: SpectralPointsOfPlacedTensors §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:259: SpectralPointsOfPlacedTensors §4.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:259: SpectralPointsOfPlacedTensors §4.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:259: SpectralPointsOfPlacedTensors §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:259: SpectralPointsOfPlacedTensors §9.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:344: SpectralPointsOfPlacedTensors §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:344: SpectralPointsOfPlacedTensors §7.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:344: SpectralPointsOfPlacedTensors §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:344: SpectralPointsOfPlacedTensors §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:344: SpectralPointsOfPlacedTensors §8.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:420: SpectralPointsOfPlacedTensors §4.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:420: SpectralPointsOfPlacedTensors §4.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:420: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:420: SpectralPointsOfPlacedTensors §5.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:420: SpectralPointsOfPlacedTensors §9.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:451: SpectralPointsOfPlacedTensors §5.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:451: SpectralPointsOfPlacedTensors §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:451: SpectralPointsOfPlacedTensors §9.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:491: SpectralPointsOfPlacedTensors §9.2: no roadmap has that name
sections: 28 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Why these lines stay.** Every line names SpectralPointsOfPlacedTensors, an open roadmap pull request. That roadmap is in the merge order before this one (510), and the gate reads only main, so it reports "no roadmap has that name". A README edit cannot clear these lines.
- Proof that the README is fine: a scratch clone of content main at ff0b618, with the heads of SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII written in and this README added. `check_sections.py --roadmap PlanarPricesInPositiveCharacteristic` there reports 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG.
- Both heads were re-fetched after the last edit and are unchanged. The scratch tree was deleted.

Needs lines as the content tools read them (gen_umbrella `Tree.refs` on the same scratch tree):
- 279 references, 0 unresolved;
- every own id read is an id written on the needs line, with no forward or self edge;
- prose sentences that put own ids after another roadmap's name were reordered.

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.

Worker sign check (`depgraph.sign_problems`, with supplier heads for `defines`): 0 problems.

File checks (`board.file_problems`) on README, plan and manifest: none. Manifest check (`gates.manifest_text_problems`): none.
