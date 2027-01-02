<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50424#issuecomment-8310426373 -->
Review (claude) of f7f46d7

Verdict: needs_changes

**Source independence:** 17 passages compared with 2 sources (13 docstrings and comments of OAI26lib beside the sections that cite them, 4 passages of OAI26SAC3 §40 beside the comparison), none shared beyond the two runs of C04 (at most seven consecutive words); largest share OAI26lib, 13 of 18 locators; contents compared with OAI26lib's file list: independent (a Lean library has no table of contents; 13 sections over 8 files, 2.14, 3.13 and 4.10(f) without a file, and the five layers are the filed ones, each named by its mathematics; Layers 4 and 5 need only Layer 1, so their place is the filed order and not a forced one).

**Research link:** Layers 2 and 3 give, over real poles and any preadditive category, the wide systems of OpenAI (2026), OAI26SAC3 §40 and Definition 40.1, which that manuscript uses for split resolutions and Laurent sections toward leading terms of L-functions of abelian varieties; rests on the README's Summary and comparison and on OAI26SAC3 pp. 276–277.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, read at commit 0364b3e, unrefereed), which carries headlines (1)–(8). Field: category theory and ordered structures, passes. No cited author matches the package's author. Lowest rung: Mathlib's `Finsupp`, `OrderHom`, Tau Ceti's kernel–cokernel pairs.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sections of GrowthBoundsAndRankEstimatesForDepthMatrices are cited without the section sign, so nothing reads them, and the roadmap they point into has no text against which they could be read

   An implementer scheduling 4.9 and 4.10 is told that polynomial bounds, moderate size and the rules (G1)–(G4) are supplied by "GrowthBoundsAndRankEstimatesForDepthMatrices 1.1" and "1.3", and nothing verifies either id, now or after that roadmap lands. Headlines (7) and (8) and the whole of Layer 4 stand on these two citations.

   How I know. (1) On a copy of the README I replaced `GrowthBoundsAndRankEstimatesForDepthMatrices 1.3` by the nonexistent `GrowthBoundsAndRankEstimatesForDepthMatrices 9.9` on the Needs lines of 4.9 and 4.10 (lines 358 and 389): the section check still reports `0 finding(s)`. With the sign (`§1.1`, `§1.3`) it reports four lines `UNRESOLVED: … no roadmap has that name`. (2) GrowthBoundsAndRankEstimatesForDepthMatrices is not on main, not among the open roadmap pull requests and not in the merge order; on the board it has its filed text and its triage only, no design. The dependency check therefore sees no edge to it and would place this roadmap without regard to it. (3) The ids 1.1 and 1.3 are a reading ("Layer 1 holds §§1–6, so 1.1 is its §1", Conventions, line 36) that no text carries: the triage of that roadmap says only that its ids stay equal to the filed §n, which leaves `1` and `1.1` both open. (4) This roadmap has a section 1.1 of its own (Tolls), and an id with no sign after a roadmap's name is one the content repository's tools may read as this roadmap's own; 4.9, which needs nothing from Layer 1, would then appear to need Tolls, and the supplier edge is lost.

   The mathematics of the citation is not in doubt: I read the filed text of GrowthBoundsAndRankEstimatesForDepthMatrices (board issue 50365). Its §1(a) defines allowances, polynomial boundedness and moderate size as the Conventions here restate them (`|f| ≤ P(|u|)`, `log(1 + |f|) ≤ P(|u|)`, `P(x) ≤ (2 + x)ⁿ`); its §1(b)(i)–(v) give constants, reindexing, domination, arithmetic and change of parameter; its §3(a) gives sums of moderate size over finite fibres with a moderate number of terms. These cover every use of (G1)–(G4) in the routes of 4.9 and 4.10.

   The smallest change: write the citations with the sign, as the house style asks, at the four places (the Needs lines of 4.9 and 4.10, the Dependencies of Layer 4, the last paragraph of the contract "From GrowthBoundsAndRankEstimatesForDepthMatrices"): `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and 1.3`. Nothing else changes. Tested on the instance above: the signed citations are then reported as unresolved, which is the true state of the supply, and a wrong id is refused once that roadmap has a README; the ids are to be re-read against its design when it exists. Whether this design may be accepted ahead of that roadmap's design is put to the human reviewers below.

2. **F02** (P2) The section planned for GeneralAlgebraicKTheory takes every kernel–cokernel pair as an exact sequence, which is this roadmap's case and not the generality of the supplier's own S-diagrams

   A reader of GeneralAlgebraicKTheory who has an exact category (C, E) cannot use the planned §5.15: its "exact interval diagrams" admit sequences that are not conflations of E, and the supplier's layers work relative to a class of conflations throughout. A section added to a supplier is stated in the supplier's generality.

   How I know. GeneralAlgebraicKTheory §5.2 (S-diagrams) needs `ExactStructure.ConflationCategory`, and its Layer 4 separates the two notions in so many words (the 3×3 lemma "for E-conflations"; the Check that a kernel–cokernel pair of short complexes with a column that is not an E-conflation is not a conflation). The pinned Tau Ceti has the carrier: `TauCeti.ConflationClass` (TauCeti/CategoryTheory/Exact/ExactStructure.lean) is a class of short complexes of a preadditive category, each a kernel–cokernel pair, closed under isomorphism; `TauCeti.ConflationClass.split` is one, and the class of all kernel–cokernel pairs is one by `TauCeti.IsKernelCokernelPair.of_iso`. An instance on which the planned section and the supplier's notion differ: in abelian groups with E the split sequences, the diagram over `{0 < 1 < 2}` with `A(0,1) = ℤ →(·2) A(0,2) = ℤ → A(1,2) = ℤ/2` is an exact interval diagram in the planned sense and is not an S₂-diagram of (Ab, E). The planned form also cannot say what this roadmap itself proves in 3.7(5): a band with a frame, restricted to k ≤ l, is an exact interval diagram for the split class.

   The smallest change, in the plan's `gaps` entry and in the README's entry under "From TauCetiRoadmap.GeneralAlgebraicKTheory": state the unit for a conflation class E on a preadditive category C (every `A(i,j) → A(i,k) → A(j,k)` is a conflation of E), keep the API as it is (monomorphism and epimorphism from the kernel–cokernel field of E; restriction; an additive functor carrying conflations of E to conflations of E′ carries diagrams to diagrams), and add the sentence that for E the class of all kernel–cokernel pairs this is the filed form, which 2.3(b) and 2.14 use. The filed statement stays as that case. Tested on the instance: with E the split class the diagram `ℤ →(·2) ℤ → ℤ/2` is excluded, with E all kernel–cokernel pairs it is included, and the bands of 2.3 are the second case at P = ℝ as before.

**Summary.** The mathematics of the design is sound: every statement of the thirteen sampled sections agrees with the declaration of the formal library at its locator, every Check and worked example was recomputed and holds, and every cited Mathlib and Tau Ceti name exists at the pins. Two findings block. The growth classes that all of Layer 4 rests on are cited from a roadmap that has no text anywhere, in a form that no check reads (a wrong id passes unnoticed); and the section planned for GeneralAlgebraicKTheory fixes "every kernel–cokernel pair" as its exact sequences, which is this roadmap's case and not the generality in which that roadmap works. There are four small corrections and two format notes, none blocking.

## C01 — The Needs line of 2.3 puts the whole of Layers 2 and 3 behind the section planned for GeneralAlgebraicKTheory, which only the comparison bullet of 2.3(b) uses

The Needs line of 2.3 (line 137) lists GeneralAlgebraicKTheory Layer 5, and 2.4, 2.5, 2.6, 3.7 and 3.13 need 2.3; so the definitions of bands and wide systems and headlines (1)–(5) are scheduled after a section of another roadmap that none of their statements or routes mentions. The same happens on a smaller scale in 3.7, whose Needs line lists 2.14 for clause (e) alone (the Dependencies paragraph of Layer 3 says so, the Needs line cannot). The comparison of indexing and 3.7(e) would each schedule cleanly as a section of its own at the end of its layer, as 2.14 already does for Γ, with 2.3(b) keeping the sentence and its clause letter; or the author may prefer another way of separating the two needs.

## C02 — "Scope and ownership" gives subjects to six later parts that exist nowhere

The last bullet of the list (line 457) says that morphisms of bands, the Laurent functor, tameness tests for systems, jets and principal parts, and images of idempotents "are the subjects of BandsAndRealizationOfWideSystemsPartII to BandsAndRealizationOfWideSystemsPartVII". None of the six is on main, in an open roadmap pull request, in the merge order or among the board's packages, so a reader looking for the owner of the Laurent functor finds nothing. Say that these are outside this roadmap and planned as those parts; the names stay.

## C03 — The comparison says the manuscript bounds matrix sizes "exponentially in a parameter"; it allows the exponential of a polynomial

In the first paragraph of "Comparison with the manuscript" (line 494). The manuscript's standing bound in §40 (p. 276; OAI26SAC3 line 13482) is matrix sizes `exp(poly(u))` at parameter u, which is the moderate size of this roadmap, not an exponential bound. Write "bounded by the exponential of a polynomial in a parameter".

## C04 — Two phrases of the comparison repeat the wording of Definition 40.1

The report of Definition 40.1 in the same paragraph is in the README's own words except for "suffix as subobject and prefix as quotient" with "empty bands are zero" after it (seven consecutive words of rule (1), OAI26SAC3 line 13508) and the run "(also called a wide bundle) … positive integral threshold A, polynomially bounded in" (OAI26SAC3 line 13502). Everything else there is forced by the content of a definition. A wording of the README's own: "(1) for k ≤ l ≤ m the band over [k, m) is a split extension of the band over [k, l) by the band over [l, m), and a band over an empty interval vanishes", and "a wide system (the manuscript's second name for it is wide bundle) has a single threshold A, a positive integer bounded polynomially in the parameter".

## N01 — "The collection" and "the family" are used from the Conventions on and never introduced

"The other parts of the family" (line 20), "the collection's reads" (2.4(a)), "the collection's formal library" (Sources). One clause at first use would do: the collection is the OpenAI Math Release (manuscripts and Lean library), the family the roadmaps restating it.

## N02 — The locator line of 2.4 names five declarations without their namespace

`raise`, `lower`, `exists_high_ge`, `raise_away` and `short_read` are declared under `Data` in P4/WideBasic.lean (3.13 writes `Data.raise`, `Data.lower`); and `Wide`, listed there as a name inside the namespace of the Conventions, is that namespace's own structure `BSD.P4.Wide`.

## Questions for the author

- In the L.k reading of the Conventions, GrowthBoundsAndRankEstimatesForDepthMatrices §1 becomes 1.1. Its triage asks that ids stay "equal to the filed §n". Is 1.1 what its design will carry? I could not settle it: that design does not exist.

## Adversarial table

Values computed by me; instances other than the README's own Checks are marked (own).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) submonoid and sublattice | L = {0 < 1} (own); f = ⌊·⌋, g = σ_(1/2) | on {0 < 1} only id has image meeting both ends; (f·g)(x) = ⌊x + 1/2⌋, image ℤ; (f ⊓ g)(0.7) = min(0, 1.2) = 0 | holds | none |
| 1.1(b) reflection | f = σ_1, g = 2x at x = 3 (own); floor | (f ⊔ g)(−3) = max(−2, −6) = −2, so (f ⊔ g)°(3) = 2 = min(f°(3), g°(3)) = min(2, 6); ⌊·⌋°(1/2) = 1; x ↦ ⌊−x⌋ gives 0 at 0, −1 at 1/2 | holds; wrong variant excluded | none |
| 1.1(b) as `arrowCongr` then `dualIso` inverse | signatures at the pin | `arrowCongr f g p = g∘p∘f⁻¹`; `dualIso : (α →o β) ≃o (αᵒᵈ →o βᵒᵈ)ᵒᵈ`; composite lands in the order dual | order-reversing, as stated | none |
| 1.1(c) shifts | σ_1°(0); s = 1, t = 2 | −σ_1(0) = −1 = σ_(−1)(0); σ_1 ≤ σ_2, not conversely | holds | none |
| 1.2(a), (b) fees and payment | f = ⌊·⌋ at every place, g = σ_(δ_v(1/2)) (own); constant σ_1 on infinite V; V = ∅ | pay_(f·g)(0) = 0, pay_(g·f)(0) = δ_v(1/2): both fees, monoid not commutative; constant σ_1 moves 0 at every place | holds; non-example correct | none |
| 1.2(c) | a = δ_v(1) + δ_w(−2), b = δ_w(3) | pay = δ_v(1) + δ_w(1) = b + a | holds | none |
| 2.3(a)–(b) band | F^s = t^⌈s⌉K[[t]] | dim B[0, 1/2) = 1, B[1/2, 1) = 0, B[−1/2, 3/2) = 2 = #(ℤ ∩ [k, l)); k = l = m forces B[k, k) = 0 | holds | none |
| 2.3(b) five clauses | i : ℚ → 0, p : 0 → 0; dual i : 0 → 0, p : 0 → ℚ (own) | four clauses hold, i not monic; dually p not epic | both one-sided clauses needed | none |
| 2.3(b) indexing; planned §5.15 | 0 ≤ 1 ≤ 2 in the filtration band; ℤ →(·2) ℤ → ℤ/2 (own) | A(0,1) = B[−1, 0), A(0,2) = B[−2, 0), A(1,2) = B[−2, −1): dims 1, 2, 1; the ℤ-diagram is a pair and not split | comparison holds; the unit is not general | R02 |
| 2.3(c) | Γ = ℤ², k₀ = (1, 0), l₀ = (0, 1) | Z at [k₀, l₀) enters no triple k ≤ l ≤ m; transition to [(0, 0), l₀) is Z → 0 | linearity needed, as the Check of 2.14 says | none |
| 2.4(c) composite | ρ_v[a; −b(v), −a(v)) | factors through B_v[−a(v), −a(v)) = 0 | zero | none |
| 2.4(e) raising, lowering | c⁺ = 0, a = δ_v(1) + δ_w(−3); c⁻ = −1/2, a = δ_v(2) (own) | raise: max(0 + 2 + 1, 1) = 3, degree 0; lower: min(−1/2 − 2 + 2, 2) = −1/2, degree −1/2 | holds | none |
| 2.4(g) | P¹, V = {∞}, a = 2 (own) | lowered pole −1/2, l = 1/2; E(2) = ⟨1, x, x²⟩ → B_∞[−2, 1/2), orders −2, −1, 0: injective | holds | none |
| 2.4 Check c⁺ ≤ c⁻ | V = {∞}, c⁺ = −1, c⁻ = −1/2 | ⌊a⌋ = −1 for a ∈ [−1, −1/2], E(a) = 0 | consistent | none |
| (1), 2.5(b) | P¹ | inclusions of monomial spans | holds | none |
| (2), 2.5(d) | a = 0, b = δ_∞(2) | dims 1, 3, 2; x ↦ t⁻¹, x² ↦ t⁻², 1 ↦ 0; a = b gives y = x | holds both ways | none |
| (3), 2.5(e) | a = δ_0(−1) + δ_∞(1/4), b = 0; V = {∞}, a = −1/2, b = 2 (own); V = ∅ | E(0) = ⟨1⟩ → B_0[0, 1) sends 1 ↦ 1; E(2) → B_∞[−2, 1/2) injective; V = ∅ leaves E(0) free | holds; V ≠ ∅ needed | none |
| 2.5(f) | V = {0, ∞}, c⁺ = 0, a = δ_∞(2), l = 2 (own) | deg a[∞ ↦ −2] = −2 < 0; B_∞[−2, 2) has dim 4 > dim E(a) = 3, not epic | hypothesis needed | none |
| (4), 2.6(d) | v = ∞, k = 5, l = 7; V = {v} | b = δ_0(7), a = δ_0(7) + δ_∞(−5), degree 2; x⁻⁵ ↦ t⁵, x⁻⁶ ↦ t⁶, x⁻⁷ ↦ 0; one place forces k ≤ −c⁺ | holds; two places needed | none |
| 2.6(b) | f = σ_(δ_v(1)), a = 0, b = δ_v(1), k = 2, k′ = 1 | f_v°(2) = 1; δ_v(−1) ≤ δ_v(−1) | holds | none |
| 2.14 | Γ = ℤ, V = {0, ∞}, c⁺ = −1, a = δ_0(−3) raised at ∞ (own) | max(−1 + 3, 0) = 2, degree −1, dim E = max(−1 + 1, 0) = 0 | holds | none |
| Worked example, thresholds | a = δ_0(−1/4) + δ_∞(−1/4) and a = δ_0(1/4) + δ_∞(−1/2), each raised by 3 at ∞ | floors −2: dims 0, 2, 3 (not exact); floors −1: dims 0, 3, 3 (exact) | as stated | none |
| (5), 3.7(c) | i(x) = (x, 0), p(x, y) = y, r(x, y) = x + 3y, s(y) = (2y, y) (own) | g(x, y) = x − 2y; i∘g + s∘p = 1; g∘s = 0; the 3 of r drops out | holds; retraction independent of r | none |
| (6), 4.8 | h(v) = 2, h(w) = −3; h = 0, c = δ_v(2), a = δ_v(1), b = δ_v(−1) (own) | H = 7, ht = 17/2; ht(c) = 3 ≤ 2 + 2; φ(1) = 1 + w ≤ φ(2) + φ(−1) = 2 + w | holds | none |
| 4.9 | u_i = i, a_i = Σ_(j≤i) δ_(v_j)(1), h = 0 (own); δ_v(exp(exp(i))) | ht = 2i, log(1 + 2i) ≤ 2 + i; log ≥ exp(i) | small / not small | R01 (provider) |
| 4.10(a) | f = ⌊·⌋, y = −1/2 (own); f = σ_(1/2), y = −1 | n = 1, back = −1, witness x = −0.6: 1 ≤ 1.6; far(1/2) = 1, ⌈1⌉ ≥ 1/2; n = 2, far(1) = 2, f°(2) = 3/2 | holds | none |
| (7), 4.10 | f = 1, x = 0, y_i = exp(exp(i)) (own) | back = 0 although y is not moderate | holds | none |
| (8), 4.10 | shifts by a_i with #supp a_i = ⌈exp(exp(i))⌉, h = 0 | every toll σ_0 or σ_1; ht(pay(0)) = 2N_i not moderate in i | support hypothesis needed | none |
| 4.10(f) | f = σ_1, g = σ_(−1), y = 0 (own) | witness back_f(0) = −1; (f ⊓ g)(−1) = −2 ≤ 0 | holds | none |
| 5.11(c) | t = ⌊·⌋, d = 2, e = 1/2 at 0.3 (own); σ_1, d = 2, e = 3 | −t^(d,e)(−0.3) = 2 = t°(0.6)/e; (2x + 1)/3 at 1 is 1, reversed convention 9/2 | holds | none |

## Duplication and ownership

Searched, over main and the open roadmap pull requests at their heads, for the objects: "exact interval diagram", "wide system", "single-coordinate increase" (no match); "interval diagram" (ImplicitAtlases, realised by Tau Ceti `TauCeti.IntervalDiagram`, a contravariant functor on nonempty intervals ordered by inclusion with no exactness: a different object, as the README says); the S-construction over a linearly or totally ordered set (no match); "moderate size" (other roadmaps of the same collection use the words; none states the growth classes as a section). In the pinned Mathlib there is no Waldhausen S-construction; in the pinned Tau Ceti none of tolls, fees, bands or wide data. Nothing this roadmap states is stated elsewhere.

The words toll, fee and band occur in three open roadmaps with other meanings: ExtractionOfGaussianFlagsPartII §2.3(a) (`toll(x) = max(slack x, 0)` of a sector; bands of vertical arrows from ExtractionOfGaussianFlags), PressureLawsAndTaggedPacketsPartII §§1.3 and 3.10 (fees of a cost class, inner tolls), ObstructionToMixing §1.5 (tolls of a move of shapes). The objects differ; no shared owner.

Overlap check: read PressureLawsAndTaggedPacketsPartII, ExtractionOfGaussianFlagsPartII, ObstructionToMixing; nothing shared (the words toll, fee and band name other objects there).

## Supplier order

Dependency check:

```
candidate: BandsAndRealizationOfWideSystems is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Both are clean only because the citations of R01 are unread.

GeneralAlgebraicKTheory is on main and earlier in the merge order; its Layer 5 is "Waldhausen filtrations and deloopings", its last unit is 5.14, no heading or sentence of its README uses 5.15, and its §5.2 states S-diagrams `A_{ij} ↣ A_{ik} ↠ A_{jk}` with zero diagonals, which is what the planned unit compares with. The planned addition is declared in the plan, listed in the README under its supplier as a section the package adds, and cited on the Needs lines of 2.3 and 2.14 by layer and description. Its generality is R02.

## Copyright, licences and scope

Source independence: 17 passages compared with 2 sources (13 docstrings and comments of OAI26lib beside the sections that cite them, 4 passages of OAI26SAC3 §40 beside the comparison), none shared beyond the two runs of C04 (at most seven consecutive words); largest share OAI26lib, 13 of 18 locators; contents compared with OAI26lib's file list: independent (a Lean library has no table of contents; 13 sections over 8 files, 2.14, 3.13 and 4.10(f) without a file, and the five layers are the filed ones, each named by its mathematics; Layers 4 and 5 need only Layer 1, so their place is the filed order and not a forced one).

Research link: Layers 2 and 3 give, over real poles and any preadditive category, the wide systems of OpenAI (2026), OAI26SAC3 §40 and Definition 40.1, which that manuscript uses for split resolutions and Laurent sections toward leading terms of L-functions of abelian varieties; rests on the README's Summary and comparison and on OAI26SAC3 pp. 276–277.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, read at commit 0364b3e, unrefereed), which carries headlines (1)–(8). Field: category theory and ordered structures, passes. No cited author matches the package's author. Lowest rung: Mathlib's `Finsupp`, `OrderHom`, Tau Ceti's kernel–cokernel pairs.

## Verified sound

- **Sampled sources (13 targets).** 1.1, 1.2: Wide/Fee.lean (`Toll` with `Monoid`, `Lattice`, `MulLeftMono`, `MulRightMono`; `Toll.edge` with `mul_edge`, `sup_edge`, `inf_edge`, `edge_neg`, `edge_le_edge`; `Toll.shift`; `Fee`, `Fee.pay`, `pay_mono`, `Fee.shift`), OAI26lib (Fee.lean extraction) lines 91–270. 2.3, 2.4, 3.13: P4/WideBasic.lean (`SES` with its five clauses, `BandData`, `BandData.Exact`, `Band`, `Data`, `Bump`, `Data.Exact`, `Data.IsSplit`, `IsSplit.exact`, `Band.mono_tr`, `Band.epi_tr`, `Data.raise`, `Data.lower`, `exists_high_ge`, `raise_away`, `short_read`, `exists_detect`, `read_ext`), OAI26lib lines 27–255; Wide/TreeWireFill.lean (`Shape.Laws`, `Shape.Fill`, `laws_zero`). 2.5, 2.6: Wide/Inc.lean (`bump_induction`, `mono_inc`, `inc_constraint`, `inc_kernel`, `detect` with `[Nonempty V]` and no order between a and b, `epi_read`, `anchor`, `Fee.anchor_pay`, `Data.at_pole`, `Data.anchor_high`, `anchor_epi`, `exists_epi_read` with `[Nontrivial V]`, `anchor_ses`). 3.7: Wide/Frame.lean (`BandData.Basis`, `Data.Basis`, `isSplit`, `IsSplit.basis`, `Splitting.factor_i`, `factor_p`, `s_r`, `adjust` with retraction `(1 − p ≫ s) ≫ r`, `suffix`, `prefix`). 4.8, 4.9: Wide/Height.lean (`placeHeight`, `height`, `height_triangle`, `height_add`, `SmallSet`, `SmallPole` and their lemmas, `moderate_finset_sum`). 4.10: Wide/FeeTame.lean (`Toll.back` by `Nat.find`, `abs_back_le`, `far`, `le_far`, `Fee.back`, `Test`, `Tame` quantified over J, w, r with u∘r polynomially bounded in w, `moderate_back`, `small_back`, `Tame.one`, `shift`, `mul`, `sup`, `Fee.Test.toll`, `Fee.Tame.of_local`). 5.11: Wide/Dilation.lean (`Dilation`, `ofPos`, `deg_pole`, `toll`, `invToll`, `fee`, `invFee`, `Toll.rescale = e.invToll * t * d.toll`, `Fee.rescale`). 2.14 and the comparison: OAI26SAC3 §40 (printed p. 276), Definition 40.1 and the three remarks after it (printed p. 277), lines 13475–13530. Hypotheses and conclusions agree in every case; the author flagged no locator as unverified.
- **Library names at the pins.** All 78 library names the README writes in code font resolve at the pinned Mathlib and Tau Ceti (four of them, `Finset.sum_union_inter`, `Finset.sum_le_sum_of_subset_of_nonneg`, `OrderIso.addRight` and `IsCoinitial`, as the additive or dual forms the library generates). Opened and read: `Finsupp.degree` and `degree_single` (Data/Finsupp/Weight.lean; `degree_mono` indeed needs `CanonicallyOrderedAdd`), `update_le_update_iff` (Order/Basic.lean), `OrderHom.comp_mono`, `dual_comp`, `dualIso`, `OrderIso.arrowCongr` (Order/Hom/Basic.lean), `OrderHom.mul_eq_comp`, `one_eq_id` (Algebra/Order/Group/End.lean), `IsCofinal`, `IsCoinitial` (Order/Bounds/Defs.lean), `OrderIso.mulLeft₀`, `divRight₀` (Algebra/Order/GroupWithZero/OrderIso.lean), `RestrictedProduct` with its monoid instance (Topology/Algebra/RestrictedProduct/Basic.lean), `ShortComplex.Splitting` with `id : r ≫ f + g ≫ s = 𝟙`, `s_r`, `ofIsZero` (Algebra/Homology/ShortComplex/Exact.lean), `KernelFork.IsLimit.ofι`, `lift'`, `CokernelCofork.IsColimit.ofπ` (CategoryTheory/Limits/Shapes/Kernels.lean), `isBilimitBinaryBiconeOfIsSplitEpiOfKernel` (CategoryTheory/Preadditive/Biproducts.lean), `Finset.card_nsmul_le_sum`, `single_le_sum`, `abs_sum_le_sum_abs` (Algebra/Order/BigOperators/Group/Finset.lean), `Nat.find_le_iff` (Data/Nat/Find.lean), `Nat.ceil_lt_add_one` (Algebra/Order/Floor/Semiring.lean), `Finsupp.sum_le_sum_index`, `instPosSMulMono` (Data/Finsupp/Order.lean), `Asymptotics.isBigO_top`; Tau Ceti `TauCeti.IsKernelCokernelPair` with `mono_f`, `epi_g`, `lift`, `desc`, `of_splitting`, `splittingOfSection` (whose retraction is the lift of `𝟙 − g ≫ s`, as 3.7(c) says), `TauCeti.ConflationClass.split` (conflations: short complexes with a splitting), `Finsupp.sum_add_index_le`, `TauCeti.leastENatBound_le_iff_of_monotone`, `TauCeti.IntervalDiagram`.
- **Checks and worked examples.** All 38 recomputed; every one is true and tells its object from a named wrong variant (rows above).
- **Plan.** 49 targets in 5 layers, every one with a locator; no dangling prerequisite; one `gaps` entry, declared, with supplier GeneralAlgebraicKTheory and its Layer 5; the two `gap:` prerequisites (2.3(b), 2.14) name it.
- Downstream use: a wide system over (V, C) (the definition the filed text asks for), 8 clauses: C preadditive → Mathlib `CategoryTheory.Preadditive`; poles → Mathlib `Finsupp`; degree → Mathlib `Finsupp.degree`; thresholds, E(a), increases, restrictions and their laws → 2.4(a); bands → 2.3(a)–(b) with Tau Ceti `TauCeti.IsKernelCokernelPair`; single-coordinate increase → 2.4(b); increase rule → 2.4(c)(ii); detection → 2.4(c)(iii).
- Downstream use: joint detection (3), 5 clauses: wide system → 2.4(c); V ≠ ∅ → hypothesis of 2.5(e); deg a ≤ c⁻, deg b ≥ c⁺ → 2.4(a); restrictions ρ_v[b; −a(v)) → 2.4(a); conclusion x = 0 → 2.5(e) via 2.4(e), (2) and (1).
- Downstream use: the local criterion (8), 6 clauses: fees → 1.2(a); payment and its support → 1.2(b); small families of sets → 4.8(a), 4.9(a); polynomial bounds and moderate size → GrowthBoundsAndRankEstimatesForDepthMatrices §1(a), restated in the Conventions (the citation is R01); test and tameness → 4.10(b); back-payment → 4.10(a).
- Filed text: 13 sections compared, with the opening paragraphs (scope, headlines, statuses, general inputs, conventions, growth notation) and "Why it matters"; departures: none. Every filed statement, status and Check is carried with its clause letter; §12 stands as "Comparison with the manuscript"; §13(a)–(c) are carried as citations of Tau Ceti and Mathlib; the filed addition to GeneralAlgebraicKTheory is carried as the planned §5.15 (R02 asks for a more general unit with the filed form as its case); the filed citations of GrowthBoundsAndRankEstimatesForDepthMatrices §§1(a), 1(b), 3(a) are carried (R01 is about their form). The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- The status "proved in the formal library": I read the eight files as text; nothing was built here (this review does not elaborate Lean).
- The sections of GrowthBoundsAndRankEstimatesForDepthMatrices as a roadmap text: none exists; I read its filed text only (R01).
- The two open revisions that touch GeneralAlgebraicKTheory were not opened; the overlap facts list no id of this README that an open pull request drops.
- The ten directories of the library's main branch listed as newer than the pin were not opened: their subjects (Hamming association schemes, Young tableaux, kinetic equations, Bernstein operators, descent, finite representability) are not this roadmap's objects.
- Automatic checks set aside as false positives: the lead "GeneralAlgebraicKTheory has no 5.15" (it is the planned addition).

## Source issues

- none

## For the human reviewers

- Order of acceptance: Layer 4 depends on GrowthBoundsAndRankEstimatesForDepthMatrices, which has a filed text and a triage on the board and no design, and is in no merge order. Decide whether this design waits for it (R01).
- Licence: the cited files of openai/math are under Apache-2.0 at the repository level with the copyright placeholder unfilled (as the filed text records); the manifest records both sources as author-page, certified.
- Reuse: the first paragraph of "Comparison with the manuscript" reports Definition 40.1 of OAI26SAC3 clause by clause, in its order (C04 lists the two shared runs).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f7f46d798f76775c4f42cf5665c0ab3275780678", "job": "REV-DESIGN-BandsAndRealizationOfWideSystems", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
