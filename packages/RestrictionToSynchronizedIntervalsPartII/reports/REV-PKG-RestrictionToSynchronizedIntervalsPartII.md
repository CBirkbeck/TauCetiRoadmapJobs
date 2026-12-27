<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47588#issuecomment-8114650557 -->
Review (claude) of 935f363

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (items 1–4 and 7 of the Relation to the manuscript and the Summary against OAI26BSD; 3.8, 3.10, 4.12(b), 4.14(b) and two docstrings of `Suggested.lean` against OAI26lib; the route of 3.8(c′)–(e′) against Serre1981), none copied; the longest shared run is 13 words in item 4, the names of the four conclusions of the manuscript's Theorem 3.82 in its order; largest share OAI26lib, the Locators line of 14 of 14 sections (OAI26BSD ten numbered results, Serre1981 one); contents compared with the folder tree of OAI26lib and with §§3.3–3.7 of OAI26BSD: independent.

**Research link:** the README's Summary and OAI26BSD (OpenAI, 2026 preprint): the arrangement stated here is the collection's counterpart of the manuscript's Theorem 3.82, used in its formal proofs on zeros of elliptic L-functions and rank equals order of vanishing; the discriminant bound is Serre (1981), Proposition 6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the OpenAI collection (unrefereed; read at commit 25d68c0), so the published-mathematics test is met by the decision. Field: number theory. Serre's bound is refereed (Publ. Math. IHÉS 54, 1981, running head read). No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check, route or citation that I tested is false or unsupported, `Suggested.lean` elaborates with `sorry` as its only warning, and every filed section is carried. The fourteen sampled sections were recomputed (table below), every supplier section was opened where it now lives, and every cited Mathlib and Tau Ceti declaration was opened at the pins. There are two small corrections (the form of the supplier citations on the lines of needs, and an uncited Tau Ceti declaration for the commutative case of 2.6(a)) and two format notes, none blocking.

There is no previous review of this package and no maintainer's note.

## C01 — On the lines of needs, six suppliers are cited without the section sign, so the section check does not read those citations today

A reader of the Conventions learns that the sections of HyperfiniteLengthCategories and its Parts II, III and VI, of RestrictionToSynchronizedIntervals and of LocalDifferentsThroughEmbeddings are written as "HyperfiniteLengthCategoriesPartII 1.1" on the lines of needs and in the Dependencies, while every other roadmap keeps the sign (Conventions, "Citations of other roadmaps", line 32; for example the needs of 1.1, line 70). The house form is the roadmap's full name with a sign, and the effect of leaving it out is that the clean result of the section check says nothing about these 57 citations.

I tested what the check does with this form, on copies of the README. With the sign restored on the needs of 1.1 alone, the check reports those four citations as unresolved ("no roadmap has that name") and also the sign-less ones of 1.2 and 1.3: once the name is known as a roadmap, the sign-less ids are read. With a roadmap the check already knows, "EllipticCurveEnvironments 9.9" is reported as that roadmap's missing §9.9, and "EllipticCurveEnvironments 3.11" as that roadmap's missing §3.11 although this roadmap has a 3.11 of its own. So no edge is lost and no id is taken for this roadmap's own; the citations are only invisible while the six suppliers are neither on main nor in an open pull request. Since the check could not, I opened each of them in the suppliers' accepted designs on the board (table of citations below): all exist and state what is used.

The smallest change: when the six suppliers are on main or in open pull requests (they precede this roadmap in the merge order), write these citations with the sign, as the other suppliers' are (`HyperfiniteLengthCategories §§2.4, 2.5, 3.6 and 3.7`), and drop the second sentence of the Conventions bullet. Nothing else changes.

## C02 — The block triangular unit of 2.6(a) exists in the pinned Tau Ceti for commutative rings and is not cited

Scope and ownership lists what the libraries already have of 2.6 (the Mathlib inverse and product of block triangular matrices, `SemidirectProduct`, the mirabolic equivalence), and a reader concludes that the element [a, b; 0, c] of GL(I ⊔ K, R) is new. For a commutative ring it is `TauCeti.blockUpperGL` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Block/Basic.lean` (`blockUpperGL (a : GL m S) (M : Matrix m n S) (b : GL n S) : GL (m ⊕ n) S`, with `coe_blockUpperGL` giving the matrix `fromBlocks a M 0 b`), which covers the case R = ℤ used by 2.6(b).

The statement of 2.6(a) is over every ring, so it is more general than the library's and stays. The smallest change is to name `TauCeti.blockUpperGL` beside the two Mathlib declarations in the route of 2.6(a), in "Already in the libraries" and under "From Tau Ceti", as the commutative case.

## N01 — 3.9(a) identifies the camp's scales with the constants of InterpolationAtRetainedPlacesPartII §1.1 in its statement, while only the Dependencies say that the Checks use that section

The sentence is a comparison and nothing in the route of 3.9 uses it; either move it to the Check that already makes it, or list the section on the line of needs.

## N02 — The References and the manifest give Serre's Proposition 5 (p. 129), which no section cites

3.8 cites Proposition 6 (p. 130) only; Proposition 5 is what ExplicitNumberFields §0.7 cites. Say "through ExplicitNumberFields §0.7" in the reference, or drop the locator.

## Verified sound

**Principles.** No route-specific shortcut (2.6(c) is stated over every ring and all finite I, K; (I) and (R) are for every Galois number field); nothing re-planned (PlaceAPI, Serre's bound, the wreath product, the inertia criterion are cited at their owners); supply in one direction (dependency check below); no copied passage; no algorithm; no sorry'd data and no `set_option` in `Suggested.lean`; no machine path, pull-request number or round label in the README, the Lean file or the manifest (searched). `additions.json` is `{"additions": []}` and there is no `additions/` folder: the package adds nothing to a supplier and leaves no gap (no `gap:` token, no "must provide").

**Elaboration.** `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean` from the content checkout: one warning, `declaration uses sorry` at `payloadMat_mul_injective_range`; no error. The four elaborated types were compared with the README: `payloadAction`, `Payload`, `payloadMat` and the theorem carry `[Ring R] [Fintype I] [DecidableEq I]` (and `[Fintype K] [DecidableEq K]` where the block matrix needs them); no binder is lost. README generality (every ring, finite I and K with decidable equality) equals the Lean signature.

**Headline theorems and padding.** Headlines from the Summary: (1) degree and discriminant of the station field, with the internal bounds (3.8); (2) testable lanes and the finished parameters of the stage (3.10(c), 4.13); (3) payloads and moves (2.6(c), 2.7(c)–(d)). Stated: 2.6(c). Named in the module docstring as not statable, each with the missing carriers: 3.8, 2.7(c)–(d), 3.10(c), 4.13, and the definition 4.14(b). I checked the reason: environments, internal types, scales, station parameters, soundstages are defined by roadmaps that are not on main and by neither pinned library, so nothing is statable that is absent. One-tactic probe on the one sorried theorem, on a copy of the file: `simp` (no progress), `rfl` (fails), `infer_instance` (fails), `aesop` (fails), `refine ⟨?_, ?_, ?_⟩ <;> simp [payloadMat]` (no progress), `exact ⟨fun _ _ => rfl, …⟩` (type mismatch). Not padding. The three definitions have real bodies on Mathlib carriers and are needed by the statement.

**Library declarations opened at the pins.** Mathlib: `ZMod.card` (Data/ZMod/Defs.lean), `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply` (GroupTheory/Perm/ViaEmbedding.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `Nat.card_prod`, `Nat.card_fun` (SetTheory/Cardinal/Finite.lean), `Matrix.fromBlocks_inj`, `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one` (Data/Matrix/Block.lean), `Matrix.fromBlocksZero₂₁Invertible`, `Matrix.invOf_fromBlocks_zero₂₁_eq` (LinearAlgebra/Matrix/SchurComplement.lean), `Equiv.prodShear` (Logic/Equiv/Prod.lean), `NumberField.not_dvd_discr_iff_isUnramifiedIn` (NumberTheory/NumberField/Discriminant/Different.lean: `¬ p ∣ discr K ↔ Algebra.IsUnramifiedIn 𝒪 (Ideal.span {p})`), `NumberField.IsTotallyComplex`, `PadicComplex`, `IsAlgClosed.lift`, `NumberField.Embeddings.card` (`Fintype.card (K →+* A) = finrank ℚ K`), `RiemannHypothesis`, `Nat.clog` (Data/Nat/Log.lean), `MulAction.compHom`, `Real.exp_log`, `Real.log_exp`, `Real.log_mul`, `Real.log_pow`, `Real.exp_le_exp`, `Finset.sum_comm`, `NumberField.discr`. Tau Ceti: `TauCeti.PermutationWreathProduct.mul_left` (`(a * b).left x = a.left x * b.left (a.right⁻¹ • x)`), `inv_left` (`a⁻¹.left x = (a.left (a.right • x))⁻¹`), `TauCeti.WreathProduct`, `TauCeti.WreathProduct.imprimitiveToPerm`, `imprimitiveToPerm_apply` (`(w.right x.1, w.left (w.right x.1) • x.2)`), all in GroupTheory/Perm/WreathProduct/Basic.lean; `TauCeti.GL2Mirabolic.affineGroupMulEquiv` (LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean, under `[Ring R]`, sending (b, a) to `GL2Borel.mk a 1 b`). All exist and say what the README says. The four backticked names of this roadmap's own are declared in `Suggested.lean`.

**Duplication audit.** By object, in the pinned libraries: no semidirect product of matrices by GL with a block embedding (the only near objects are `TauCeti.blockUpperGL`, C02, and the mirabolic equivalence, cited). In the roadmaps on main and at the open heads (searches for the sound scan, fluency, internal matrices, the statement of the arrangement, filings with a staff, the block action, payloads in this sense): no other owner. (R) is proved as the eighth statement of LocalDifferentsThroughEmbeddings §3.8 and (I) is RestrictionSpacesOfStationsPartIII §0.14(a)(iii); here both are displayed as hypotheses and cited, not targets. The board design of RestrictionToSynchronizedIntervalsPartVII states rays, fluency and the sound scan in a section of its own that says it belongs in this roadmap's Layer 4, with the same definitions as 4.12; this roadmap is earlier in the merge order and is the owner, and that design cites it when it is packaged. Overlap facts: no open pull request changes this roadmap, drops an id it cites or defines one it cites.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartII (and InterpolationAtRetainedPlacesPartII, ExtractionOfGaussianFlags); nothing shared: plates, pages, rolling families and the inertia criterion are theirs and cited; soundstages, finish and Delivered are theirs and cited; racks, panels and concerts there are homonyms named in the Conventions.

**Supplier-order audit.**

    depcheck: 163 roadmaps, 945 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII, RankAndOrderOfVanishing, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartII, ExtractionOfGaussianFlags
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block)

Every supplier is earlier in the merge order than this roadmap; the later roadmaps the text names (InterpolationAtRetainedPlacesPartIII and PartV, Parts VII and VIII of this family) appear only in the Conventions on homonyms, the Scope and the consumers. LocalDifferentsThroughEmbeddings' design does not cite this roadmap, so there is no cycle through 3.8. The six suppliers that are board designs only were read in those designs (C01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes (design) | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | (e) the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | finiteness, internal cardinality, [n] |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | (d) index data and internal vectors |
| 1.1 | EllipticCurveEnvironments §1.1 | yes | yes | (b) #G_n = n² for n ≥ 1 |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | (a) ≼_g, ≺_g with cap s_g |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | below the horizon, scales, moderate, tiny |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (a)–(e): each of (C1)–(C5) read there |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | transfer |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | (c) exp, log |
| 1.3 | EllipticCurveEnvironments §1.1 | yes | yes | (c) [(1/n, 0)] of order exactly n |
| 1.3 | EllipticCurveEnvironments §4.12 | yes | yes | ℓ ≥ 11, C ≥ 100, p ≤ C on 𝔅 |
| 1.3 | EllipticCurveEnvironments §4.13 | yes | yes | (c) jobs: k ≥ C with a point of order d⁸ |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 1.3 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | (b) testable = internally finite and ≤ Hⁿ |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | (e) testability by cardinality, finite types |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (b), (c): every Q_i below the horizon |
| 1.4 | EllipticCurveEnvironments §1.1 | yes | yes | G_d killed by d |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 1.4 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (f) internal permutations form a group |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (design) | yes | (e) bits, packets on U, lanes [n] → packets × bits, relay |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 1.5 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (d) Cloud_i below the horizon for i > 0; its Check has Cloud_0 above it |
| 2.7 | EllipticCurveEnvironments §1.1 | yes | yes | |
| 2.7 | ArithmeticDynamics §5.36 | yes (main) | yes | convention (a, q)·(b, r) with a(i)·b(q⁻¹i) |
| 2.7 | ArithmeticDynamics §5.36c | yes (main) | yes | (σ, (a_x)) ↦ ((a_(σ⁻¹(y)))_y, σ), product (στ, (a_(τ(x))·b_x)) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | |
| 3.8 | EllipticCurveEnvironments §4.12 | yes | yes | |
| 3.8 | EllipticCurveEnvironments §4.13 | yes | yes | (a) unramified in the collection's sense; (b) [S : ℚ] divides C·ℓ^(kC); (d) i and total complexity |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes | yes | kits, Calibrates |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes | yes | dg = ★n_K ≥ 1, rd = ★R_K, Ram(p) |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes | yes | (a)(iii) for Galois K and v : K → ℂ_p |
| 3.8 | LocalDifferentsThroughEmbeddings 3.8 | yes (design) | yes | (b): nine statements, (I) second, (R) eighth; (g) proves the class |
| 3.8 | ExplicitNumberFields §0.7 | yes (main) | yes | root-discriminant form, read at K = ℚ |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | (d) moderate elements closed under powers |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (c) v(QS_i) equivalent to Q_i |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes, num, log |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps with b ≤ 2a; Good_g |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) the conditions on settings, clause for clause |
| 3.9 | EllipticCurveEnvironments §4.12 | yes | yes | |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | (c) closure under ×ᵢ |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | (a) light sets |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | (b) ambient data, (d) fits and station parameters |
| 3.10 | EllipticCurveEnvironments §4.13 | yes | yes | |
| 3.10 | RankAndOrderOfVanishing §4.1 | yes | yes | P(σ), read at σ = 1/2 |
| 3.10 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | |
| 3.11 | RestrictionToSynchronizedIntervals 4.12 | yes (design) | yes | (a) pocket scales; (c) anchorages, stations, box stock below G |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, liners, sheets |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings, plates |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | (c) PricePage |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages, trials, factories (unit = 1, rate, PricePage) |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (c) grid actions |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | (c) exp L ≤ H ≤ exp L + 1; (d) |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) local families at p |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | canon = (0, 0) |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | resY, fly, Flies |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted, (d) spans and amount, (e) rebased sheets |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | (a) rolling families, trial(Φ, b) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | (b) rank f = dim range f |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (design) | yes | (c) Πf; its Check on the empty index |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes (design) | yes | R_G |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes (design) | yes | (d) small at G |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes (design) | yes | legal elements |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes (design) | yes | closure rules |
| 4.13 | InterpolationAtRetainedPlacesPartII §1.1 | yes | yes | (a)–(c): constants, StageLimits, finish, value for value |
| 4.13 | RestrictionSpacesOfStations §1.7 | yes | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes (design) | yes | |
| 4.14 | RestrictionToSynchronizedIntervals 5.15 | yes (design) | yes | (a) scopes h < L ≤ G, drop, kit parts, out; (c) renders of plates that are not plain |
| 4.14 | RestrictionToSynchronizedIntervals 6.18 | yes (design) | yes | albums of a station for a concert |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes | yes | (c) Gauges |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | rebased sheets are not plain, so a render applies |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes | yes | (b) concerts |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes (design) | yes | |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |

The citations outside the lines of needs were resolved too: VerticalFluxReductionPartII §1.3(b) (the flux theorem) and VerticalFluxReductionPartIII §4.18 in their board designs; ExtractionOfGaussianFlags §§2.9(e) and 3.14(e); InterpolationAtRetainedPlacesPartIII §3.11(f) and InterpolationAtRetainedPlacesPartV §5.27 (Delivered); RestrictionToSynchronizedIntervals §6.17; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 on main (Σ_(p|m) log p + log lcm(1, …, n) at K = ℚ).

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) counts | n = 2; n = 0 | \|G_2\|ₕ = 4 = 2²; ℤ/0 = ★ℤ, G_0 = ★T², cardinality 0 by convention, 0 = 0², finiteness fails | true; n ≠ 0 needed for finiteness only | none |
| 1.1 Check, testability | ℤ/0, [0], [1], [H] against the supplier's definition (internally finite and ≤ Hⁿ) | ℤ/0 not finite; 0 ≤ H⁰, 1 ≤ H⁰, H ≤ H¹ | true | none |
| 1.2(a) second clause | (x, y) = (0, 1); (1/2, idx); x negative infinite | exp 1 = e finite, fails without 1 ≺ y; exp(1/2) ≈ 1.6487 < 2, relation is ≺, holds; exp x < 2, holds | hypotheses exact | none |
| 1.2(b)–(d) | exponents | U^6144 ≺ Q_200 ≤ J⁴ = log S; J^(10^6+1) ≺ Q_201 ≺ L₀, 201 < K = 510000000; U^1025 ≺ L₀ | true | none |
| 1.3(b) | counts | Q_200·2·Q_450 < Q_451; Bit has (2W+2)·Q_500^5·Q_500·2 elements, the route's Q_500^6 | true | none |
| 1.3(c) window | expJ(6), expJ(7), expJ(8) | J⁷ ≺ J⁸·log ℓ ≺ J⁹; ratio at expJ(7) is log ℓ ≥ log 11 ≈ 2.40, finite | true and sharp | none |
| 1.3(d) deck | ℓ = 11, k = 24, width 1, levels 2 and 3 | 24 ≤ 24: stride 1, cut(1) = 11^12, side(1) = 11^12, product 11^24; 36 > 24: stride 0 | true; natural subtraction safe as 12·i·stride ≤ k | none |
| 1.3(e) radius | d = 1, 2; clog 2 3 | 8⁰·2048·8 = 16384 = 2^14; 128·2048·10 = 2621440 ≤ 2^22; 2048(2·2ⁿ+6) ≤ 2^(14+n) iff 6 ≤ 6·2ⁿ; 20m³ + 8m ≤ m⁴ for m ≥ 21; clog = 2 | true | none |
| 1.4(b) block action | S = Fin 2, P = Fin 9, B = 3; (#S)^B > #P; B = 0; S empty, B > 0 | copies = ⌊9/8⌋ = 1, 8 placed points, 4 transpositions, one fixed point; copies 0; onBlock trivial; 0^B = 0, division gives 0 | true | none |
| 1.4(c) | advance, pack | side(i)·cut(i) = d kills G_d; pack(register, observe) = id since hear(advance ρ) is a bijection | true | none |
| 1.5(a) | A empty, \|B\| = 3; B empty; both empty | 0 against log 3; 0 = \|A\|·0; log 1 = 0 = 0·0 | nonemptiness needed for products only, as stated | none |
| 1.5(b) | factors of Packet | Marks and Annex give (2m + echoes)·log d; Dummy 48·W^8·log ℓ; Bank slips·flips·4·log 2; Reel replicas·(wordLength+1)·log 2 | formulas agree with the definitions | none |
| 1.5(c) | Slack_0 against Slack_1 | H ≤ exp L₀ + 1 with L₀ = Q_K^c, c = 57/100000 < 1, so Cloud_0 = exp(Q_K) > H | i ≥ 1 needed, as stated | none |
| 2.6(a) | [2, 1; 0, 3] over ℚ | inverse [1/2, −1/6; 0, 1/3] | true over any ring by block multiplication | none |
| 2.6(b) law | s = (−1, 3), t = (1, 5) | s·t = (−1, −2); matrices [−1, 3; 0, 1]·[1, 5; 0, 1] = [−1, −2; 0, 1]; variant law gives (−1, 8); s² = (1, 0) | true; convention pinned | none |
| 2.6(c) image, and the Lean statement | [2, 0; 0, 1] over ℤ; [1, 0; 1, 1]; I empty; K empty; zero ring; noncommutative R | not a unit; lower left 1, excluded; image {1} = the set; all of GL(I); everything trivial; M·M⁻¹ = 1 gives C′ = 0, D′ = 1, AA′ = 1 and M⁻¹·M = 1 gives A′A = 1 | true in both directions | none |
| 2.7(b) tug | s = (1, 1), t = (−1, 0) | st = (−1, 1); (x, y)·mat(st) = (−x, x + y) = tug(t)(tug(s)(x, y)); the other order gives (−x, −x + y) | tug(st) = tug(t)∘tug(s) | none |
| 2.7(b) shift and observe laws | general | tug(s⁻¹)∘tug(s) = tug(s·s⁻¹) = id; conjugation law at ρ = tug(s⁻¹)ρ′ | true | none |
| 2.7(c) coordinates | T = {0, 1}, π the transposition, c = (x, y) in S₃ | (π, c)² = (id, (y·x, x·y)); library side a = (y, x), (a·a)(0) = a(0)·a(π⁻¹0) = y·x; inverse: c′(πx) = c(x)⁻¹ against `inv_left` | agree; non-abelian witness | none |
| 2.7(d) imprimitive action | (a, π), a = c∘π⁻¹ | (i, x) ↦ (πi, a(πi)·x) = (πi, c(i)·x) | equals moveActor | none |
| 3.8(a) | job of depth k | [S_k : ℚ] ≤ C·d^C; log dg ≤ (★log C + ★C·primeLog)·J⁸ | true | none |
| 3.8 (R) | ℚ; ℚ(i), s = {2}; ℚ(√−7), s = {7} and ∅; ℚ(ζ₈) | 0 ≤ 0; 0.693 ≤ 1.040 ≤ 1.386; 0.973 ≤ 2.639, and 0.973 > 0.693 at ∅; 1.386 ≤ 1.906 ≤ 2.079 | true; s must contain the ramified primes | none |
| 3.8 (I) | ℚ(i) at 2 and 5; the cubic field of discriminant −23 | conjugation inertial at 2, not at 5; trivial automorphism group with 23 ramified | Galois hypothesis present | none |
| 3.8 Checks on approximation | ℚ(i); ℚ with the 30 primes ≤ 113 | cost 100·(1.6931)² + 0.693 ≈ 287.37 < 300; 10^131/e^300 ≈ 5.15 > 2; degree 100.3 − 0.3 = 100 = cost; Σ log p ≈ 107.07 > 100.3 | both Checks true | none |
| 3.9(a) settings | each condition of the supplier's (c) | Slack_600000000 ≤ Q_K = Ej_0 ≤ Ej_54; Q_700000000 ≥ Q_(K+1); menu has ≤ roof + 1 elements | all met | none |
| 3.9(b) | (1, 1, 1); the high slot | l = 1 > 1/2, default stamp; 1/t = Q_10000000^(1/2), not moderate at QS_i for i < 10^7 | true | none |
| 3.9(d) | sizes | Slack_649999998 ≤ Slack_649999997·log 2; x ≤ y⌈x/y⌉ ≤ x + y; log\|Pack\| ≤ 4·Slack_649999989 ≤ Slack_649999988 | true | none |
| 3.10(c) | sizes; Spect = [2], [1] | 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000; even, odd | true | none |
| 3.11(c) pocket | G; of(L₀) | 1 ≺_(Slack_600000000) L₀ ≤ log H; log H ≤ L₀ + 1 | G is a pocket, of(L₀) is not | none |
| 4.12 fluency | I empty; two identities k → k; two projections k² → k | 0 ≤ 0; rank 1 against sum 2; rank 2 against sum 2 | joint rank, as defined | none |
| 4.13 | each stage limit against the supplier | bar = v(R), n = QN_(10^9), ≤ Cloud_(6.4·10^8), num(p) ≤ Q_(10^8), T = QN_(7·10^8) | equal value for value | none |
| 4.14(b) | quantifier order; K0 < 10^12; against the library's definition | ∃k ∀z ∀p ∃d; never covered; same order and the same two conclusions | as filed | none |

**Sources.** OAI26BSD, printed pages read from the running heads: §3.3.1 p. 31 (OAI26BSD line 1448), Theorem 3.26 p. 46 (OAI26BSD line 2218), Proposition 3.43 p. 63 (OAI26BSD line 3077), §3.7 p. 86 (OAI26BSD line 4246), Definitions 3.63 and 3.64 p. 87 (OAI26BSD lines 4263 and 4283), Theorem 3.65 p. 88 (OAI26BSD line 4317), Theorem 3.75 p. 96 (OAI26BSD line 4740), Theorem 3.80 p. 102 (OAI26BSD line 5046), Theorem 3.82 p. 107 (OAI26BSD line 5269): all ten correct, and items 1–8 of the Relation to the manuscript describe what those statements say. Serre1981: Proposition 5 p. 129 (Serre1981 line 248), §1.4 and Proposition 6 p. 130 (Serre1981 line 273), the Galois case in the form the README gives. OAI26lib, files read: Archive/Foundation.lean (Filing with its fields, paramsAt, lanes, params, spect_card, lanes_card with Cloud 680000000 and 640000000), Archive/Field.lean (field, field_complex, field_i, deg_est, field_deg, job_unram, Staff, field_rd, field_ram, staffed, the last four under PlaceAPI as 3.8 says), Marker/Panels.lean (panels over any ring, Payload over ℤ, mat_mul, mat_inv, mat_injective), Down/SoundScan.lean (the definition of 4.12(b), clause for clause), Desk/Result.lean (Arranges, as 4.14(b)); none contains `sorry`, an axiom or `native_decide`. The manifest records the three works the README cites, with no local path. No locator was flagged by the author as unverified.

**Completeness.** Every section has its hypotheses, a line of needs, a Locators line and a status; each layer has Examples and Dependencies. The layers are the roadmap's own: each draws on several folders of the library, and the order 1.5 → 2.7 → 3.9 → 3.10 → 3.11 and 4.13, 4.12 → 4.14 is forced by the lines of needs. `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory.

Downstream use: the statement of the arrangement (4.14(b); from the filed text and the consumers), 9 clauses: real k ≥ 10^12 → Mathlib; filing z → 3.10(a) (environment: EllipticCurveEnvironments §4.13(c); P(1/2): RankAndOrderOfVanishing §4.1; staff: 3.8(b)); K0 = ★k → HyperfiniteLengthCategories §2.5; concert p → ExtractionOfGaussianFlags §2.9(b); params(z) → 3.10(b) with 3.9(a), (c) and RestrictionSpacesOfStations §1.7(d); dock d → 3.11(a); station(d) → RestrictionToSynchronizedIntervals §4.12(c); album → RestrictionToSynchronizedIntervals §6.18 (its lanes are Slack_690000000, the replicas of 1.4(d)); history → 4.14(a) with 4.12(b). In Lean: not statable, the carriers being defined by roadmaps not on main; the docstring says so, correctly.

Downstream use: payloads over every ring (2.6(c); a headline of the Summary), 4 clauses: ring R and finite I, K → Mathlib; the semidirect product → `Payload` with `payloadAction` (Mathlib `SemidirectProduct`); the map → `payloadMat`; the image → `Matrix.toBlocks₂₁`, `Matrix.toBlocks₂₂`. In Lean: stated; it elaborates with no hypothesis beyond the README's.

Downstream use: the stage of a filing (4.13; used by InterpolationAtRetainedPlacesPartIII §3.11(f) through its soundstages), 3 clauses: soundstage with K0 ≥ 10^12 → 4.13 with 3.10(c) and 3.9(a); internal square root of −1 → 3.8(a); finish = params → 4.13.

**Copyright.**

Source independence: 12 passages compared with 3 sources (items 1–4 and 7 of the Relation to the manuscript and the Summary against OAI26BSD; 3.8, 3.10, 4.12(b), 4.14(b) and two docstrings of `Suggested.lean` against OAI26lib; the route of 3.8(c′)–(e′) against Serre1981), none copied; the longest shared run is 13 words in item 4, the names of the four conclusions of the manuscript's Theorem 3.82 in its order; largest share OAI26lib, the Locators line of 14 of 14 sections (OAI26BSD ten numbered results, Serre1981 one); contents compared with the folder tree of OAI26lib and with §§3.3–3.7 of OAI26BSD: independent.

Research link: the README's Summary and OAI26BSD (OpenAI, 2026 preprint): the arrangement stated here is the collection's counterpart of the manuscript's Theorem 3.82, used in its formal proofs on zeros of elliptic L-functions and rank equals order of vanishing; the discriminant bound is Serre (1981), Proposition 6.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the OpenAI collection (unrefereed; read at commit 25d68c0), so the published-mathematics test is met by the decision. Field: number theory. Serre's bound is refereed (Publ. Math. IHÉS 54, 1981, running head read). No cited author is the pull request's author.

Filed text: 15 sections compared, with the scope, the conventions and the statuses (board issue 42328); departures: none. The convention on testability is carried as corrected (`corrected: F02` of the second design repair; the correction is right: ℕˢ has internal cardinality 0 and is not testable). The class PlaceAPI, filed under RestrictionSpacesOfStationsPartIII, follows its text to LocalDifferentsThroughEmbeddings §3.8(b), where the board placed it; job(E) names its auxiliary point where the filed text is silent. Beyond the filed text and checked above: 2.6(c), 3.8(g)–(i) and (c′)–(e′), the Checks, the comparisons.

## Not verifiable

- The remaining files of OAI26lib named on the Locators lines (Igneous, Ramp, Marker/Packet, Marker/Move, Archive/Actor, Bands, Frequency, Pack, Record, Down/Fluency, Down/Stage, Desk/History and the others) were not among the texts I had and I did not fetch them; the five files read agree with the README in every clause, and the mathematics of the unread sections was recomputed independently.
- The six suppliers that exist only as accepted designs on the board were read in those designs; their packages may renumber or reword a clause before they reach main.

Automatic checks set aside as false positives: the eight "found nowhere" citation leads (HyperfiniteLengthCategories and its Parts II, III and VI, LocalDifferentsThroughEmbeddings, RestrictionToSynchronizedIntervals, VerticalFluxReductionPartII and PartIII) name roadmaps that are designs on the board, earlier in the merge order; each cited section was found there.

## Source issues

- none

## For the human reviewers

- **Licence.** `Payload`, `payloadMat` and the theorem of `Suggested.lean` generalise `Payload`, `mat`, `mat_mul` and `mat_injective` of openai/math, lean/OAI/NumberTheory/RankCircuits/Marker/Panels.lean, from ℤ to every ring, with other definitions; that repository is Apache-2.0 and the file has no copyright line.
- **Not tested.** Of the source with the largest share, OAI26lib, five of the thirty-odd files named were read; the wording was compared with those five only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "935f3633ba1a2a054020f01b66382d4964f86a8c", "job": "REV-PKG-RestrictionToSynchronizedIntervalsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
