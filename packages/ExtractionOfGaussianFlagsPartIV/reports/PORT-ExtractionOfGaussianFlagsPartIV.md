# PORT-ExtractionOfGaussianFlagsPartIV

The accepted package (`packages/ExtractionOfGaussianFlagsPartIV/README.md`, `Suggested.lean`, `metadata.toml`) is ported to `TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/`. The supplier addition of the package (ProjectiveConfigurationTheorems §1.4, the lattice form of Fano's theorem) was already applied in the commit before this one (`9227c33`, "supplier additions"); the port edits nothing outside the roadmap's folder.

- Branch: `roadmap/extraction-of-gaussian-flags-part-iv`
- Head commit: `82f4fb3c5` "ExtractionOfGaussianFlagsPartIV: roadmap (README, Suggested.lean, metadata)", on top of `9227c33`.

## Build

`lake build TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV.Suggested`:

    Build completed successfully (1372 jobs).

Warnings: 2, both `declaration uses 'sorry'` (`Suggested.lean:68:8` `exists_valuationQuotient`, `Suggested.lean:96:8` `stop_of_fano`). No other message.

## Gate

    gate ExtractionOfGaussianFlagsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlags (#9330 at 3e066a8); ExtractionOfGaussianFlagsPartII (#9329 at e8ca096); SamplingFromExpandingNets (#9158 at 095dbb5)

Dependency check (whole output; no UPWARD, CYCLE or moved line):

    depcheck: 161 roadmaps, 850 edges, 0 problem(s)

Section check (whole output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlags (#9330 at 3e066a8); ExtractionOfGaussianFlagsPartII (#9329 at e8ca096); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

I probed that the section check really reads ProjectiveConfigurationTheorems with the addition: a scratch copy of the README citing `ProjectiveConfigurationTheorems §1.9` on 4.11's *Needs:* line gives `UNRESOLVED: … ProjectiveConfigurationTheorems §1.9: not in the README`; the real citation of §1.4 gives none.

## Draft pull request body

This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). All three pass through the vertical flux reduction of VerticalFluxReductionPartIII, which takes the extraction theorem for Gaussian flags as an input; ExtractionOfGaussianFlags states that theorem and ExtractionOfGaussianFlagsPartVI proves it by composing two halves. This roadmap proves the first half: an object of a length category at a scale that is equipped for a recipient and has no port has the three fields Produces, Writes and Carries, the last two coming from ExtractionOfGaussianFlagsPartII. Its main work is Produces. Starting from the raw cube of ExtractionOfGaussianFlagsPartIII, it chooses a mask and a radius by maximising a weighted echo, rescales the cube and bundles its columns by grids into a board on a stack, grounds the board by grading it with shifted bins of the flag of the empty mask, proves a pivot theorem (on a grounded loud board two overlapping columns cannot be quiet) through a Fano inequality on the modular quotient of cut arrays by negligible leakage and a stop lemma for the Boolean forms on three bits, and samples and stacks the sectors at a pivot cut into a located cube. Two general lattice statements stand in Layer 0 and are stated in `Suggested.lean`: the quotient of a lattice by an isotone valuation with values in a linearly ordered abelian group modulo a convex subgroup, and the stop lemma over any linearly ordered field. The lattice form of Fano's theorem and its dual, for lattices of subgroups closed under halving, is added to ProjectiveConfigurationTheorems as its §1.4.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrationsPartIII (§§2.1, 3.1, 3.2; §3.3 named as the real case of 0.21)
- SamplingFromExpandingNets (§1.2)
- ExtractionOfGaussianFlags (§§2.4, 2.5, 2.7, 2.8 and its Conventions)
- ExtractionOfGaussianFlagsPartII (§§3.11, 4.15, 5.26)

Board packages earlier in the merge order, with no content pull request at the index of 2026-12-26T19:18:27Z: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartIII. Every id cited of them is a heading of their accepted designs (`packages/<Name>/design/README.md`), checked by a scratch script over every "Roadmap §…" citation of the README. Their *Needs:* entries keep the package's form ("the sections of X that the Dependencies of this layer list for this section"), with the signed ids in each layer's `### Dependencies`, until they have content pull requests.

On main: ProjectiveConfigurationTheorems (§1.3, and §1.4 added in the supplier-additions commit) and CATZeroSpaces (§1.1, in a classification only).

No id cited here is defined only by an open revision, and no open pull request drops an id cited here (the overlaps listing of the tools).

## What changed in the port

**From the Lean to the README:** nothing. `Suggested.lean` already met the Lean form: it states the two headlines statable at the pins (0.21 as `exists_valuationQuotient`, 0.22 as `stop_of_fano`) with the two definitions they need (`Trio`, `IsFormBasis`). Its docstring names 5.19(b) and 6.20 as not statable and says which carriers are missing. It has no padding, no sorry'd data and no `set_option`. It is byte-identical to the package's file; its five Mathlib imports all exist at the pin.

**README edits** (all in `TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/README.md`; no statement changed):

1. *Needs:* line of 4.11: "ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem)" becomes "ProjectiveConfigurationTheorems §1.4", now that the addition is on the branch. This applies RT~1a/C02 and RT~1b/C01, which the package could not apply before the unit was in place.
2. *Needs:* lines of 2.2, 2.4, 2.7, 3.9, 3.10, 4.11, 5.17, 5.18, 5.19 and 6.20: ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII now have content pull requests (#9330, #9329), so their sections are cited with signed ids, copied from each layer's `### Dependencies`. This follows the package report's own note ("once these suppliers have content pull requests, the ids should be signed on *Needs:* lines again"). The section check now reads both heads and finds nothing.
3. Summary, first two sentences: the chain now names the refinement step, the vertical flux reduction of VerticalFluxReductionPartIII, which takes the extraction theorem as an input. VerticalFluxReductionPartIII's filed text derives the flux theorem from the extraction theorem, and VerticalFluxReduction's design says the same; the README's Downstream consumers already listed it. The opening was also tightened slightly; the Summary is 561 words.
4. Consumer notes on ExtractionOfGaussianFlagsPartVI (classification of 1.1, the paragraph after 6.20, Downstream consumers, Scope): "the section the family cites as §4 / §16(c) / §17 of that part" now reads ExtractionOfGaussianFlagsPartVI §2.4, §5.16(c) and §5.17. Those are the ids of its accepted design, which ExtractionOfGaussianFlags #9330 already cites. FIX-RT~2 left these notes for the L.k form once that design existed. They stand on no *Needs:* line.
5. Conventions, Numbering: "The other parts of the family and the roadmaps that use this one cite it by the short references §1–§20" becomes "The family numbers the sections of this roadmap §1–§20, with clause letters, and some of the roadmaps that use it cite it in that numbering". The old sentence was no longer true: ExtractionOfGaussianFlags and the PartVI design cite 5.19(b), 6.20 and 1.1 by their ids here.
6. 1.1(a): "bend(X, Y, Z) ≥ 0" now carries its citation inline, "(the last inequality of HyperfiniteLengthCategoriesPartVI §4.13(b), written with the bend)". That inequality, (pair(X, Z) + pair(Y, Z))/2 ≤ pair(mid(X, Y), Z), is stated there; the filed clause stays, cited rather than restated.
7. Conventions, witness *Radii are normalised by Q_0*: "radius(r, 1) = toe(r)" now carries "for r > 0, as in a raw cube". For val r < 0, radius(r, 1) = 0 ≠ toe(r). Raw cubes have r > 0 (ExtractionOfGaussianFlagsPartIII §2.17).
8. 6.20 route and the ExtractionOfGaussianFlagsPartII contract: Writes is cited at §3.11(b), the clause that states it (at #9329, §3.11(a) is prefix sums along any vertical arrow).

**Supplier replacements and duplication removals:** no removal. Edits 1, 2 and 6 cite suppliers more precisely; edit 6 keeps a filed clause and cites HyperfiniteLengthCategoriesPartVI §4.13(b) for it. The duplication sweep by object found no second owner of the following:
- the valuation quotient 0.21: `roadmaps grep` for "isotone valuation", "convex subgroup", "quotient of a lattice" and "Antisymmetrization". ContinuousRankLatticesAndFiltrationsPartIII §3.3 is the real case, already cited. ObstructionToMixing (#9253) states a packing inequality for relative ranks in an ordered group, not a quotient. VerticalFluxReduction only compares with 0.21.
- the stop lemma 0.22 / 4.13(b): no hit for "stop lemma".
- the Fano inequality: no hit for "lattice form of Fano" or "Fano inequality" outside this roadmap and ProjectiveConfigurationTheorems §1.4.
- marks, boards and bends: the closest open roadmaps of the overlaps listing (ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNets and Part II, ObstructionToMixing and Part III) use "board", "mark" and "bend" for other objects. The Conventions already tell the marks of SamplingFromExpandingNets §2.12 apart.

Pinned libraries: Mathlib has no `IsModularLattice` instance on products (grep at the pin), so 4.12(a) keeps the componentwise step. Every other library object used is cited by its name.

## Library names and signatures

I appended `#check @name` for the four declarations and for every backticked library name of the README (26 in all) to `Suggested.lean`, temporarily adding imports of `Mathlib.Logic.Equiv.Basic`, `Mathlib.Order.Antisymmetrization` and `TauCeti.Algebra.Order.Group.ConvexSubgroup`. I elaborated it once with the build command and then restored the file byte for byte (checked with `cmp`). Every name elaborates. The file paths in the supplier contracts are those at the pin: `Prod.instLattice` and `OrderDual`'s lattice in `Mathlib/Order/Lattice.lean`, the `OrderDual` modular instance in `Mathlib/Order/ModularLattice.lean`, `Equiv.Perm.extendDomain` in `Mathlib/Logic/Equiv/Basic.lean`, and `TauCeti.ConvexSubgroup` with its quotient order in `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`, for `[CommGroup Γ] [LinearOrder Γ] [IsOrderedMonoid Γ]`.

The elaborated types of `exists_valuationQuotient`, `stop_of_fano`, `IsFormBasis` and `Trio` carry every binder of their README statements (there are no section variables): the lattice, the linearly ordered abelian group, (V1), (V2), N and order-connectedness for 0.21; the linearly ordered field, the modular lattice with `OrderBot`, Fano, antitonicity, (xor) and (ind) for 0.22. Nothing changed.

## Citations of the changed *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes, #9330 at 3e066a8 | yes: LocStep and located cubes (a), Produces with rows at most rowCap (b); rowCap in its Conventions | from the Dependencies of 2.2 |
| 2.4 | ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes: stacks (2.4); equipment and no port, 2.5(c) | the winner on a stack, 2.4(b) |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15 | yes, #9329 at e8ca096 | yes: Gossip, 4.15(c) | hypothesis of the raw cube theorem |
| 2.7 | ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes, as for 2.4 | |
| 2.7 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes, 4.15(c) | |
| 3.9 | ExtractionOfGaussianFlags §2.4 | yes | yes: 2.4(b), Π_j obj(s_j) over a type small at ledgerD and at G is a stack | Nest is a stack |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, 2.4(b) | |
| 4.11 | ProjectiveConfigurationTheorems §1.4 | yes, on the branch (supplier addition) | yes: both inclusions for subgroup lattices closed under ∩, + and halving | the case Sub V is 4.11(b) |
| 4.11 | ExtractionOfGaussianFlags §2.4 | yes | yes: the definition of a stack (obj(s) ≅ W for a sector s of O^I) and 2.4(a) | Two passes to stacks |
| 5.17 | ExtractionOfGaussianFlags §2.4 | yes | yes: 2.4(b), products of objects of sectors over a type small at ledgerD and at G | the dock's W |
| 5.18 | ExtractionOfGaussianFlags §2.7 | yes | yes: 2.7(a) LocStep and located cubes, with every clause 5.18(b) checks | |
| 5.19 | ExtractionOfGaussianFlags §§2.5 and 2.7 | yes | yes: no port 2.5(c) (id + id injective); Produces 2.7(b) | |
| 5.19 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: Gossip, 4.15(c) | |
| 6.20 | ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7 | yes | yes: O is a stack of O, 2.4(b); recipients, equipment, no port 2.5(a)–(c); Fields 2.7(f) = ledgerD ≤ G, G ≤ H, Produces, Writes, Carries | |
| 6.20 | ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26 | yes | yes: Writes for equipped O, 3.11(b); Gossip on every stack of an equipped O, 4.15(d); Carries, 5.26(c) | |

The unchanged citations of Layer 0 were re-read at #7443: ContinuousRankLatticesAndFiltrationsPartIII §2.1(b)–(d), (h), §3.1 and §3.2 (a lattice with a positive valuation is modular). HyperfiniteLengthCategoriesPartIII §0.21 (design) reads §§2.1, 3.1(a)–(b) and 3.2 in a linearly ordered abelian group Γ.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.21 / `exists_valuationQuotient` | pentagon N₅, val 0, 1, 1, 1, 2 at 0, a, c, b, 1, Λ = ℤ, N = 0 | rel(c, a) = 1 − 1 = 0, rel(a, c) = 0, so q a = q c; val(a ⊔ c) − val(a ⊓ c) = 1 − 1 = 0 ∈ N; Q is the 4-element Boolean lattice, modular | holds; modularity of Q has content | none |
| 0.21, strict increase read in Λ | q a < q b: rel(a, b) ∈ N, rel(b, a) ∉ N, rel(b, a) ≥ 0 | convexity gives rel(b, a) > n for every n ∈ N, so val b − val a = rel(b, a) − rel(a, b) > 0; val b − val a = n′ ∈ N would put rel(b, a) = n′ + rel(a, b) in N | holds | none |
| 0.21, modularity of L_N | x ≤ z in L_N, u = x ⊔ (y ⊓ z) ≤ v = (x ⊔ y) ⊓ z | v̄(u) = v̄(x) + v̄(y ⊓ z) − v̄(x ⊓ y) = v̄(v) by (V1) on classes; v̄ strictly increasing gives u = v | holds | none |
| 0.21 needs convexity | ℤ, N = 2ℤ, chain val 0, 1, 2, 3 | rel(c, a) = 2 ∈ N, rel(a, b) = 0 ∈ N, rel(c, b) = 1 ∉ N | not transitive: hN needed (README Check) | none |
| 0.21 needs (V2) | chain 0 < 1, val 1, 0 | rel(0, 1) = 0 ∈ ⊥, rel(1, 0) = −1 ∉ ⊥, so q 0 < q 1 while val 1 − val 0 = −1 < 0 | false without (V2) | none |
| 0.21 Check, non-archimedean | ℝ × ℝ lex, N = 0 × ℝ, val (0, 0), (0, 1), (1, 0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; v̄ = 0, 1 in Λ/N ≅ ℝ | Check true | none |
| 0.21 degenerate | N = ⊤; L empty | N = ⊤: Q a point, no strict pair; L empty: Q empty, all clauses vacuous | holds | none |
| 0.22 / `stop_of_fano`, thresholds | l = 1/10, μ = 3/10, h = 8/10 | 2μ + 1/20 = 13/20 ≤ 16/20; 2l + 1/20 = 5/20 ≤ 6/20 | hold in every linearly ordered field | none |
| 0.22, bases of the route | (e₁, e₂₃, e₂), (e₂, e₁₃, e₃), (e₃, e₁₂, e₁), (e₂₃, e₁₃, e₁₂₃) | 𝔽₂ determinants: rows (1,0,0),(0,1,1),(0,1,0): −1 ≡ 1; rows (0,1,1),(1,0,1),(1,1,1): 0 − 0 + 1 = 1; e₁ ⊕ e₂₃ = e₁₂₃, e₂₃ ⊕ e₁₃ = e₁₂ | bases, as the route needs | none |
| 0.22, first step thrice | X = Φ(e₁₂₃, h), A, B, D = Φ(e₁, l), Φ(e₂, l), Φ(e₃, l) | X ≤ A ⊔ Φ(e₂₃, μ), Φ(e₂₃, μ) ≤ B ⊔ D, A ⊓ (B ⊔ D) ≤ ⊥ by (ind) at (e₁, e₂, e₃); so (X ⊔ A) ⊓ (B ⊔ D) ≤ Φ(e₂₃, μ); likewise Φ(e₁₃, μ), Φ(e₁₂, μ) | the conclusion follows with (ind) at (e₁₂₃, e₂₃, e₁₃) | none |
| 0.22 Check without Fano | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂w | (xor) x ⊕ y ∈ 𝔽₂x + 𝔽₂y; (ind) x, y, z independent for a basis; conclusion 𝔽₂e₁₂₃ ≠ 0 | hypothesis needed | none |
| 0.22 Check of models | ℚ^256, Φ(w, t) = ℚu_w for t < 1/4, 0 for t ≥ 1/4 | (xor) only at t ≥ 2s + 1/20 ≥ 1/4, left side 0; (ind) three distinct forms, independent lines; Φ(e₁, 1/10) ≠ 0 | consistent hypotheses | none |
| 0.22 Check count of bases | bijections Trio → Bool³ | 8! = 40320; (e₁₂, e₁₃, e₂₃) takes 4 values | true | none |
| PCT §1.4 (used by 4.11) | first and second inclusions, general | (x − a) + (x − b) + (x − d) = 2x; y = 2x − a − b − d = w + z − a = v + z − b = v + w − d | both hold given halving | none |
| PCT §1.4 Check | ℤ³ with coordinate lines and X = ℤ(1, 1, 1) | meets spanned by (0, 1, 1), (1, 0, 1), (1, 1, 0); their sum = even coordinate sum (det 2); (1, 1, 1) has sum 3 | fails without halving, as the Check says | none |
| 1.1(a) | three lines in a plane, X = 1_ℓ₁, Y = 1_ℓ₂, Z = 1_ℓ₃; X = Y | bend = 1/2 − 0 = 1/2; d(mid, Z)² + 2·bend = 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap(X, Z, Y, Z) = 6 ≥ 2; at X = Y, bend = 0 and both sides d(X, Z)² | holds | citation inline |
| 2.2(c) | one atom (u, r) = (1, 1/2), (0.2, 0.5), (−2, 1), (3, 1) | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); 0.49 + 0.09 = 0.58 = 2(0.04 + 0.25); 1 + 9 = 10 = 2(4 + 1); u² = 9 ≤ 2·4 + 2 | hold, r of either sign | none |
| Convention *Radii* | r > 0; val r < 0 | radius(r, 1) = min(1, max(0, toe r)) = toe(r) ≤ 1/Q_0 for r > 0; for val r < 0, radius(r, 1) = 0 ≠ toe(r) < 0 | needs r > 0 | "for r > 0" added |
| 2.3 | n = 3, 4; standard exponent 2 | 10^6·flex(0) = 0 ≤ flex(3); 4^10 = 1048576 ≥ 10^6; with n²: 10^6 > 16 | holds; wind ≥ 10 needed | none |
| 2.4(c) | c₀ = 8·(4·10^6)² | 1.28·10^14, √c₀ ≈ 1.131·10^7 ≤ β; μ·√c₀·(β + 1)/r ≤ res(β)^(−35) | holds | none |
| 2.5 Check | n = 3, 5 | (3 + 1/Q_0)/(1/Q_0) = 3Q_0 + 1 ≤ 4 + 3Q_0; (5 + ε)/(1 + ε) ≤ 5 | holds | none |
| 3.8 Check | Ridge(water, 509999960), Ridge(water, 509999990) | Q_509999962 water-moderate; Q_509999992 exceeds every power of Q_509999990 | first holds, second fails | none |
| 4.12(b) join | X = Y = const_(3/8), t = 3/4, s = 3/8, 1/2 | cut of X + Y at 3/4 is ⊤; s = 1/2: both cuts ⊥, Lk(⊤, ⊥) = 1 | 2s ≤ t needed | none |
| 4.14 thresholds | xor chain at s = 1/10, t = 1/4; (ind) at 1/10 | 2s + 9·strip = 0.209 ≤ 0.25; 1/10 − strip − 3·strip = 0.096 ≥ 0.001 | hold | none |
| 4.14(b), loud fails | atom y = 0, r = 2, x = 3/2 and x = 1/2 | max(x − 1 − y, 0)² = 1/4 ≤ 2·4; x = 1/2 gives 0 (|x| ≤ 9/10) | holds | none |
| 5.15(a) constants | strip − grain; 10^(−4) − grain − 10^(−6) | 0.000999² ≈ 9.98·10^(−7) ≥ 10^(−8); 0.000098² ≈ 9.6·10^(−9) ≥ 10^(−10) | hold | none |
| Layer 5 example | X(S, x) = const_(λ·|S|ₕ) | quadGap of constants = (x − y + z − w)², zero on rectangles; growth λ⁴|U|⁴ ≼ (|U| + 1)³ iff |U| locPrice-moderate; tails vanish as |λ||S| < Q_102 | holds | none |
| 6.20 | ExtractionOfGaussianFlags §2.7(f) at #9330 | Fields = ledgerD ≤ G, G ≤ H, Produces, Writes, Carries; equipment gives G < H | matches | none |
| Context of the Lean statements | `#check @` of all four | no section variables; every hypothesis in the signature | holds | none |

## Anything unresolved

- `roadmaps resolve` (index of 2026-12-26T19:18:27Z) lists seven leads.
  - Six are the line-33 layer layout of the board-package suppliers (HyperfiniteLengthCategories, Parts II, III, IV and VI, and ExtractionOfGaussianFlagsPartIII), which have no content pull request yet.
  - The seventh is "157: ExtractionOfGaussianFlagsPartVI §2.4". It comes from the consumer notes of edit 4, which cite PartVI's accepted design ids.

  None is a supplier edge: the dependency and section checks are clean. No Lean name is found nowhere.
- Once the HyperfiniteLengthCategories family and ExtractionOfGaussianFlagsPartIII have content pull requests, their ids can be signed on *Needs:* lines, as edit 2 did for ExtractionOfGaussianFlags and Part II.
- Ownership against open pull requests: checked with `roadmaps grep` over all open heads, and by reading the closest open roadmaps of the overlaps listing. This roadmap owns 0.21 because its natural owner, ContinuousRankLatticesAndFiltrationsPartIII Layer 3, is still a pull request; 0.21 says so in its text. It owns 0.22 because nothing else states it.
- No text read in this lane asked for anything outside the job.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope | Summary, How to read the build, Conventions (Numbering) | reworded. "§20 … Part I §7(f)" follows to ExtractionOfGaussianFlags §2.7(f), and "Part III §17(c)" to ExtractionOfGaussianFlagsPartIII §2.17(c), the ids those texts carry. The Numbering sentence is made accurate (edit 5). |
| Statuses | Conventions, Sources and statuses; *Status:* T1 on every section | same |
| Owned elsewhere; notation | Conventions; Scope and ownership; Exact supplier contracts | reworded. Citations follow to the current ids. ExtractionOfGaussianFlags and Part II are now signed on *Needs:* lines (edit 2). |
| Sizes, (S1)–(S3) | Conventions, Sizes | reworded |
| §1 | 1.1 | reworded; bend ≥ 0 cites HyperfiniteLengthCategoriesPartVI §4.13(b) inline (edit 6) |
| §2 | 2.2 | reworded; *Needs:* signed |
| §3 | 2.3 | reworded |
| §4 | 2.4 | reworded (gain, mass, C written κ, ϖ, c₀); *Needs:* signed; the Conventions witness for toe and radius states r > 0 (edit 7), the statement unchanged |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded; *Needs:* signed |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded; *Needs:* signed |
| §10 | 3.10 | reworded; *Needs:* signed |
| §11 | 4.11 | reworded; *Needs:* cites ProjectiveConfigurationTheorems §1.4 by id |
| §11, the addition to ProjectiveConfigurationTheorems | ProjectiveConfigurationTheorems §1.4, `fano_le_of_halving` | moved, as filed, to that roadmap after §1.3 (supplier-additions commit `9227c33`) |
| §12 | 4.12 | reworded (Fish.loss written Lk) |
| §12, the addition to ContinuousRankLatticesAndFiltrationsPartIII | 0.21 | moved: stated here because that roadmap is still a pull request, with the sentence saying it belongs in its Layer 3 after §3.3 |
| §13 | 4.13, and 0.22, the general form of (b) | reworded; the filed (b) stays 4.13(b), said to follow from 0.22 |
| §14 | 4.14 | reworded (pair written duo) |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded |
| §17 | 5.17 | reworded; *Needs:* signed |
| §18 | 5.18 | reworded; *Needs:* signed |
| §19 | 5.19 | reworded; *Needs:* signed |
| §20 | 6.20 | reworded; *Needs:* signed; Writes cited at ExtractionOfGaussianFlagsPartII §3.11(b) |
| Why it matters (end goal) | Summary, first two sentences | reworded: the three arithmetic end goals, the refinement step named as the vertical flux reduction of VerticalFluxReductionPartIII, the extraction theorem stated by ExtractionOfGaussianFlags and proved by ExtractionOfGaussianFlagsPartVI, and this roadmap's first half |

No filed statement is dropped, weakened or replaced. No row is `corrected` (no repair corrected a filed statement), none is `NOT CARRIED`, and none is `cited:`: no filed statement is stated whole by a supplier.

## Beyond the filed text

- From the package:
  - 0.22, the stop lemma over any linearly ordered field;
  - the Lean statements `exists_valuationQuotient` and `stop_of_fano`, with `Trio` and `IsFormBasis`;
  - the strict increase of 0.21(iii) read in Λ;
  - the order-connected description of a convex subgroup;
  - the Checks, worked examples and conventions with witnesses;
  - the comparisons with OAI26TSF §13.2 and §13.2.5;
  - the Downstream consumers and the supplier contracts;
  - the note after 5.19(a) on the form the library states.
- Added in this port:
  - the name VerticalFluxReductionPartIII in the Summary's chain;
  - ExtractionOfGaussianFlagsPartVI's design ids §2.4, §5.16(c) and §5.17 in the consumer notes;
  - the inline citation of HyperfiniteLengthCategoriesPartVI §4.13(b) in 1.1(a);
  - "for r > 0" in the radius witness;
  - the signed supplier ids on *Needs:* lines.

## Doubts about the filed text

- None about the mathematics: every statement recomputed above holds as filed.
- The filed status "proved in the collection's Lean development" rests on OAI26lib at commit 25d68c0. I did not open that development in this lane. The package lane opened `XTR/Fields.lean`, and the red-team pass b read all 34 files at that commit. The statuses stay as filed.


Pull request: #9337 (roadmap/extraction-of-gaussian-flags-part-iv at 82f4fb3)
