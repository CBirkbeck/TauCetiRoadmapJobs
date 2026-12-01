# Review of ClassicalArithmeticCompletion (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `e4921d5`. I checked the changed passages of §7.44, its *Needs* line, the Layer 7 scope paragraph, the new supplier contract and the two ownership-index rows against AdelicAlgebraicGroups AA.1.2 and AA.4.2, both `Suggested.lean` files and the pinned Tau Ceti point topology. The previous finding is repaired: strong approximation now has one named owner, AdelicAlgebraicGroups AA.4.2, and §7.44 says that it restates and applies it. Accepted; two small corrections (the description is written for the earlier head; one on untouched text), none blocking. One question is left for the human reviewers.

## C01 — The description describes the earlier head of §7.44

A reader of the description is told that this roadmap's ownership statements still contradict the new paragraph, and they no longer do. Three places, each against the head:

- The A1 row says the new paragraph states "that §7.44 states them in the form the norm-one application consumes". The head (README line 14698) says instead that `Approximation.HasStrongApproximation` and `Approximation.strongApproximation` restate AA.4.2's predicate and theorem on the same point carrier and evaluation topology, and that preservation under finite products is a target of §7.44. Text that would be right: "… and saying that §7.44 restates AA.4.2's predicate and theorem on the same point carrier, keeps preservation under finite products as its own target, and takes the restricted-product comparison from AA.1.2".
- The A1 row ends "The Layer 7 paragraph of "Scope and ownership" and the "Layers 6–7 ownership index" are not changed; see below", and "Left for a human decision" repeats it ("are not changed here; bringing them in line with the new paragraph is part of this decision"). The head changes both: line 16692 now says Layer 7 "proves in §7.44 that these groups meet the hypotheses of strong approximation" and names AA.4.2 for the predicate and theorem, and the index (lines 16914 and 16916) has a new row "Imported strong approximation" and an "Order foundations" row reading "their strong-approximation hypotheses". Say so, and drop that clause from the list of open decisions.
- "a human should read the diff (61 insertions, 38 deletions)": the diff against `main` is 64 insertions and 40 deletions in 18 files.

The S17 row has the same kind of slip for the mirror entry: it says the consumer row's supplied targets "add AA.1.2 *restricted-product-comparison*" and the semisimple theorem by name, but at this head the middle column of that row of `TauCetiRoadmap/AdelicAlgebraicGroups/README.md` (line 5249) is unchanged from `main`; only its third column changed.

## C02 — Untouched text: §7.26 constructs `SL₁(C)` itself, while AdelicAlgebraicGroups lists §7.26 as building on its `SL₁(D)`

In `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`, §7.26 (line 14260), the section constructs SL₁(C) for every central simple C, "including division algebras", and cites no AdelicAlgebraicGroups section. The consumer row of AdelicAlgebraicGroups (`README.md:5249`) says that §7.26 "builds the norm-one groups of the simple components on `SL₁(D)`" of AA.3.4. The two texts disagree about who builds SL₁(D). For a separate pull request: §7.26 cites AA.3.4 for the division-algebra case, or the consumer row says that §7.26 builds its own.

## Verified sound

### Previous findings

- **R01 (P2), two owners of the strong-approximation predicate and theorem: repaired.** Line 14698 now reads "This section keeps its statement of both: `Approximation.HasStrongApproximation` and `Approximation.strongApproximation` restate AA.4.2's predicate and theorem on the same point carrier"; the phrases "no second predicate or theorem is planned here" and "in the form the norm-one application consumes" are gone from lines 14698 and 16890. Line 16692 no longer lists the theorem among what Layer 7 owns. The index has the imported row (line 16914). Every statement of ownership in the README now names AdelicAlgebraicGroups; the restatement in §7.44 and in `Suggested.lean` is the record of the item on `main`.
- **C01, finite products are not in AA.4.2: repaired.** Line 14698: "except preservation under finite products, which is a target of this section"; the contract (line 16890) says "it adds preservation under finite products".
- **C02, §7.26 against AA.3.4: not repaired, untouched text.** Carried as C02 above.
- **N01, the supplier's name looked like this roadmap's: repaired.** Lines 14698 and 16890 write `TauCetiRoadmap.AdelicAlgebraicGroups.Approximation.hasStrongApproximation_of_simplyConnected` and `TauCetiRoadmap.AdelicAlgebraicGroups.Approximation.HasStrongApproximation`.

### Adversarial table

None of the fifteen seeded targets lies in a changed or affected passage (0 mentions of §7.44, strong approximation or AdelicAlgebraicGroups in each of the fifteen sections), so their locators were not opened; the rows are the statements the diff adds or changes.

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| :14698 the predicate restates AA.4.2's | `Suggested.lean:677` vs AA `Suggested.lean:350`: both `Dense {γ·y : y_v = 1 for finite v ∉ S_f}`, γ on the left, `AlgHom.mapValue (Algebra.ofId F _)` = AA `diagonal`. H = F: one point, dense both sides. | same predicate |
| :14698 "same point carrier H→ₐ[F]R" | Here `Points F H R := WithConv (H →ₐ[F] R)` (:666); AA `AdelicPoints := WithConv (H →ₐ[F] AdeleRing)` (:121), `InfinitePoints` (:135), `LocalPoints` (:138): same types at R = adeles, infinite adeles, `v.adicCompletion F`. | holds |
| :14698 "same evaluation topology" | Here `⨅ h, induced (x ↦ x.ofConv h)` (:670). AA uses Tau Ceti `PointTopology.instTopologicalSpaceWithConv` = `induced ofConv` of the topology induced from `H → R` (Basic.lean:110, `continuous_iff` :103); induced from a product = infimum of induced evaluations. G_a, R = ℚ_p: both give ℚ_p, not discrete. | equal topologies |
| :14698 the theorem restates AA.4.2 "Strong approximation for semisimple groups" | :690 vs AA :375: `hsc` and `hS` agree clause for clause (injective `Q.obj →ₐc[F] G.obj`, non-surjective `algebraMap`, non-compact `univ` in infinite × `∀ v : Sf` local points). Trivial G: injective Q → F forces Q = F, `hS` vacuous, one point dense. Definite D¹ × SL₂, S_f = ∅: Q = D¹, SU(2) × point compact, `hS` fails on both. | same theorem; "follows from AA.4.2's" holds |
| :14698 absolutely almost simple case is *strong-approximation-sufficiency* | AA README :4073–4076: G_S noncompact. For absolutely almost simple G the nontrivial quotients are isogenous images, compact iff G_S is. SL₂/ℚ, S = ∞: SL₂(ℝ) and PGL₂(ℝ) noncompact. | holds |
| :14698 "AA.4.2 also states the supporting API below, except finite products" | Density away from S: AA :3817–3819. Enlarging S: :3821. G(𝔸^S) = G(F)U: :3820. Converse by compact-open basis: :4107–4110. Finite products: 0 statements in AA §4.2 (only in the route, :4111). | holds |
| :14700 the restricted-product comparison is AA.1.2's, independent of model and S | AA :719–726 (isomorphism with `Πʳ [G(F_v), 𝓗(𝒪_v)]`, H finitely generated) and :728–733 (independence). G_a/ℚ: 𝔸_f = Πʳ(ℚ_p, ℤ_p) both sides. | holds |
| :14729 *Needs* adds AA.1.2 and AA.4.2 | AA is on `main`; headings 1.2 (:679) and 4.2 (:3786). AA cites this roadmap only in its consumer table (:5249), no *Needs* edge back. Dependency check: 0 problems. | holds |
| :16692 Layer 7 "proves in §7.44 that these groups meet the hypotheses" | §7.44 :14731: SL₁(C), degree d > 1, connected semisimple simply connected, archimedean product noncompact unless C is a totally definite quaternion division algebra. ℍ over ℚ: a²+b²+c²+d² = 1 compact, excluded. M₂(ℚ): SL₂(ℝ) noncompact. | holds |
| :16890 contract, four clauses | Predicate AA :3816; equivalence :3817; G(𝔸^S) = G(F)U :3820; semisimple theorem :4104; AA.1.2 :719. | holds |
| §7.44 Check, G_m/ℚ (:14727, cited by the changed text's predicate) | x₂ = 2, U₅ = 1+5ℤ₅: a rational point of xU has valuations (1 at 2, 0 elsewhere), so ±2; 2 ≡ 2, −2 ≡ 3 mod 5, neither 1. | holds |

### Counts

- Source locators: the change adds none; 0 opened. Seeded locators not opened (none in the change).
- Library declarations opened at the pin: 1 (`TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti/Topology/Algebra/PointTopology/Basic.lean:110`, with `continuous_iff` at :103).
- Cross-roadmap citations resolved: AA.1.2, AA.4.2, *restricted-product-comparison*, *strong-approximation-sufficiency*, and the two qualified AdelicAlgebraicGroups declaration names (`Suggested.lean:350`, `:375`), on `main` and at this head.
- Dependency check, verbatim: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head.
- Elaboration: `lake env lean TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exits 0, 45 `sorry` warnings, 0 errors. `Suggested.lean` is unchanged since `e4921d5`, so the signature comparison and the padding probe of the earlier reviews stand; no declaration added, removed or restated.
- Record: 8 layers at the merge base, 0 removed, 0 retitled; 0 headings removed, 1 added (the supplier contract).
- Overlaps: #2772 also changes this README and merges cleanly; the description gives the order (this pull request, then #2772). No cited id dropped, none defined only by an open revision.

Overlap check: read AnalyticNumberTheoryPartI, CharacterSumsOverFiniteFields and DiophantineApproximationAndTranscendence (open, #3027), EffectiveDiophantineMethods, ComputationalNumberTheory and ArithmeticDynamics (main) for the changed object, by a search of every roadmap for the predicate and for ownership of strong approximation; none states it. The one shared object, the strong-approximation predicate and the semisimple theorem, is owned by AdelicAlgebraicGroups AA.4.2 and cited here; the results-and-headings list is empty.

Source independence: 4 passages compared (changed passages only: the new paragraph of §7.44, the reworded comparison sentence, the scope sentence and the new contract) with 1 source, the AdelicAlgebraicGroups README at AA.1.2 and AA.4.2; none shared beyond section and declaration names. Largest share: Johnston, *Notes on Galois Modules*, 65 of 959 bracketed locators; contents not compared, the diff adds, removes and reorders no layer.

Research link: Layer 7 reaches Taylor's 1981 proof of Fröhlich's conjecture for tame extensions; §7.44 applies strong approximation (Rapinchuk 2012; Jacobinski 1968) under Eichler's condition to its locally free class groups. Layer 4 reaches Bourgain–Gamburd–Sarnak (2016). Rests on the README's overview and references.

## Not verifiable

- None: the changed passages add no source locator.

## Source issues

- none

## For the human reviewers

- **Scope of the restatement.** `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` (lines 677, 690) still declares the predicate and the theorem that AdelicAlgebraicGroups' `Suggested.lean` (lines 350, 375) declares; the description leaves open whether they give way to AA.4.2's.
