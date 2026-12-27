# PKG-RestrictionToSynchronizedIntervalsPartII

The package expands the accepted design (review REV-DESIGN~4, accepted with no findings, small corrections or notes) into `packages/RestrictionToSynchronizedIntervalsPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`: number theory and algebra, as on main for ExplicitNumberFields), `sources.toml` and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so there is no supplier addition and no plan entry to drop.

Every target, Check and worked example of the design stays, with its id (1.1–1.5, 2.6–2.7, 3.8–3.11, 4.12–4.14, the primed and added clauses of 2.6 and 3.8, the section Relation to the manuscript). One Check is new (2.6).

## Headline theorems

| Headline | Where | Lean |
| --- | --- | --- |
| Payloads over every ring: for a ring R and finite I, K with decidable equality, (b, δ) ↦ [b, δ; 0, 1] is an injective homomorphism R^(I×K) ⋊ GL(I, R) → GL(I ⊔ K, R) whose image is the set of invertible matrices with lower left block 0 and lower right block 1. 2.6(b) is its case R = ℤ. | 2.6(c) | stated: `payloadMat_mul_injective_range`, with the definitions `payloadAction`, `Payload` and `payloadMat` |
| Station fields: [S_k : ℚ] ≤ C·d^C for every job, log dg ≼ J^8; primes outside 𝔅 do not divide disc S_k; rd moderate at QS_200 and Ram in ★𝔅; a staff exists given Calibrates. | 3.8(a), (c′), (d′), (e′) | not statable: elliptic environments, jobs and S_k (EllipticCurveEnvironments), internal station fields with kits, dg, rd, Ram (RestrictionSpacesOfStations), and the bounded universe with quotation, transfer, scales and scale sequences (HyperfiniteLengthCategories, Part II) are not at the pins |
| Moves act on actors by the imprimitive action of the wreath product and intertwine the shifts of registers. | 2.7(c)–(d) | not statable: beyond the above, the cells of Layer 1 (racks, packets over the grids of EllipticCurveEnvironments, the radio and its block action); a standard-level form would be a long ad hoc encoding of the whole lane layout, which the brief excludes |
| The lanes of a filing are testable, with internal cardinality ≤ Cloud_640000000. | 3.10(c) | not statable: internal types, internal cardinality, testable types (HyperfiniteLengthCategories), Slack_i and Cloud_i (Part II), filings |
| finish(stage(z)) = params(z). | 4.13 | not statable: beyond these, station parameters (RestrictionSpacesOfStations) and soundstages (InterpolationAtRetainedPlacesPartII) |

The statement of the arrangement (4.14(b)) is a definition here (a proposition proved in RestrictionToSynchronizedIntervalsPartVIII), not a theorem of this roadmap; the docstring names it with the carriers it lacks.

Not put into Lean although the design's paragraph on formal statements listed them: the block triangular inverse and product (2.6(a)), the block action of 1.4(b) as a homomorphism with its value on placed blocks, and the functoriality of stir (2.7(a)). The accepting review asked for "the ordinary padding check" on them. They are API facts that follow in one or a few steps from Mathlib: act is `Equiv.Perm.viaEmbeddingHom` (a homomorphism by construction; GroupTheory/Perm/ViaEmbedding.lean:45) composed with onBlock, its value on placed blocks is `Equiv.Perm.viaEmbedding_apply` (same file, line 35), the block product is `Matrix.fromBlocks_multiply` (Data/Matrix/Block.lean:229), and stir(AB) = stir(A)∘stir(B) is a rearrangement of finite sums. They stay README targets. The README's paragraph on formal statements now says what the file states.

## What the README could not support

Nothing in the README is left unsupported. The internal statements cannot go into `Suggested.lean` (above).

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

I searched by object (not only by name): Mathlib and Tau Ceti at the pins, the roadmaps on main and at the 546 open heads (`roadmaps grep`), and the board packages (`packages/*/README.md` and `packages/*/design/README.md`). Patterns: the collection's module names (Igneous, HZMod/HMatrix/Grid, Ramp/Size, Marker/Panels/Packet/Move, Archive/*, Down/*, Desk/*, XTR/AEP/Act), rayCanon, `viaEmbeddingHom`, hiSlot/stampSlot, block upper triangular, lower right block, mirabolic, `fromBlocks` with `SemidirectProduct`.

- **Removed: the restated content of PlaceAPI (3.8).** The design's paragraph wrote out the seven statements of the class besides (I) and (R): approximation, the 1/p gap, existence, uniqueness and invariance of Frobenius elements, the bound on the local contribution, and split primes. LocalDifferentsThroughEmbeddings §3.8(b) (board design; merge order 637, before this roadmap at 650) states the class in full, and its §3.8(g) proves it. The paragraph now cites LocalDifferentsThroughEmbeddings §3.8(b). It records that (I) is its second statement and (R) its eighth (Unram(K, p) is p ∤ disc K in the Conventions of PressureLawsAndTaggedPacketsPartIII, read at its open head). It keeps one sentence reading the first statement (approximation over the divisors of LocalDifferentsThroughEmbeddings §3.7(a)), because the two approximation Checks of 3.8 test that reading. The two Checks now name the owner, and their values are unchanged. LocalDifferentsThroughEmbeddings is added to the line of needs of 3.8 (§3.8), to the Dependencies (with §3.7 for the Checks only), to Scope and ownership, and as a `### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings` contract.
- **Kept, with the owner of the special case named:** 2.6(c) at one-point I and K is Tau Ceti `TauCeti.GL2Mirabolic.affineGroupMulEquiv` (TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean:117, over every ring). It uses the same conventions: `TauCeti.affineAction` (GroupTheory/SpecificGroups/Affine/Basic.lean:61) has units acting by left multiplication, and (b, a) ↦ [a, b; 0, 1]. 2.6(c) is the form for all finite I and K, and neither Mathlib nor Tau Ceti has it (no "mirabolic" in Mathlib; no `fromBlocks`/`SemidirectProduct` combination in either). The 2.6 Locators line, Scope and ownership, and the Tau Ceti contract say so.
- **Two owners of rays, fluency and the sound scan:** RestrictionToSynchronizedIntervalsPartVII's board design states them as its own §0.29, with the sentence "This section belongs in RestrictionToSynchronizedIntervalsPartII, Layer 4". This roadmap states them in 4.12(a)–(b), and it is earlier in the merge order (650 against 656), so it is the owner. When Part VII is packaged, it should cite 4.12(a)–(b) and drop its §0.29. I cannot edit Part VII's folder here.
- **A consumer citation of an unused id:** LocalDifferentsThroughEmbeddings' triage (`target.md`) cites "RestrictionToSynchronizedIntervalsPartII 3.8(f)" for the root-discriminant bound. The accepted design leaves the letter (f) of 3.8 unused and cites ExplicitNumberFields §0.7. LocalDifferentsThroughEmbeddings' design cites ExplicitNumberFields §0.7 too (its Remark of 3.8 and its Scope), so no design still cites 3.8(f).
- Nothing else found: no roadmap on main, open head or board package defines the internal residues and matrices, the fixed sizes, racks, decks, packets, the radio, cells, info, payloads, paints, moves, actors, the camp, filings, docks, archives, the stage of a filing or the history. Homonyms are named in the Conventions: the racks, panels and concerts of InterpolationAtRetainedPlacesPartIII, the racks of PressureLawsAndTaggedPacketsPartV, the cells of RestrictionSpacesOfStations §1.6, and the stage systems of HyperfiniteLengthCategories.

## Ownership against open work

I checked this against the open heads with the tools and the 171 listed roadmaps, and against the board packages. `scratch/overlaps.md` lists no pull request that changes this roadmap, no dropped id and no id that only an open revision defines. The five closest open roadmaps are RestrictionSpacesOfStationsPartII and PartIII and InterpolationAtRetainedPlacesPartII, PartIII and PartIV. Their Scopes own sheets, printings, pages, the gauge law, inertia at an embedding, grid actions, rooted spans and rolling, soundstages and finish, and Delivered. This roadmap cites all of these and owns none of them. No declaration of `Suggested.lean` takes a fully qualified name of another roadmap's declaration.

## Corrections to the design, with reasons

1. **Citation form for suppliers that are board designs only** (HyperfiniteLengthCategories and its Parts II, III and VI; RestrictionToSynchronizedIntervals; LocalDifferentsThroughEmbeddings). None of them is on main or in an open roadmap pull request: `open-pull-requests.md` and `roadmaps resolve` both give "no roadmap … on main or in an open pull request". With the section sign, the design README gave 74 blocking `UNRESOLVED … no roadmap has that name` lines; the accepting review quotes them. On the lines of needs and in the Dependencies paragraphs these ids are now written with the roadmap's name before each id and no sign (57 rewrites by a scratch script limited to those spans), and the Conventions say so. With this form the section check gives 0 findings, and the depcheck still sees the edges. Elsewhere (Conventions, routes, Scope, contracts) the signs stay.
2. **Italic labels of needs in prose.** The design had "Each *Needs:* line …" in the Conventions bullet on citations and "(its *Needs:* line)" in the Dependencies of Layer 2. They now read "Each line of needs …" and "2.6 needs Mathlib only." The content repository's parser opens a span of needs at every such label.
3. **PlaceAPI cited at its owner**, LocalDifferentsThroughEmbeddings §3.8(b) (see the duplication sweep).
4. **Scope: ids the headings carry.** "VerticalFluxReductionPartII (its §3(b) in the family's numbering …, VerticalFluxReductionPartIII, its §18)" now reads VerticalFluxReductionPartII §1.3(b) ("Answers to a template; the flux theorem", whose (b) is the flux theorem) and VerticalFluxReductionPartIII §4.18 ("The vertical flux reduction"). "(proved in §3.14(e) there)" now reads "(proved in ExtractionOfGaussianFlags §3.14(e))". I checked both against their board designs and the open head of ExtractionOfGaussianFlags.
5. **2.6.** The Lean names are in (c). The Locators line gains the comparison with Tau Ceti's mirabolic equivalence. A new Check gives [1, 0; 1, 1] over ℤ, which is invertible with lower right block 1 but lower left block 1, so it is not in the image. This separates the image from the plausible wrong one, "lower right block 1" alone.
6. **Conventions.** The paragraph on formal statements is rewritten to match `Suggested.lean` (see above). (C5) reads "the exponential gap, which says that …", so that no "gap:" token stands in the README.
7. **`sources.toml`**: "Conventions" is added to the `cited_for` of OAI26BSD and OAI26lib, which the Conventions cite. Serre1981's locator was rechecked: §1.4 and Proposition 6 are on printed p. 130 (running head at Serre1981 line 260, Proposition 6 at line 273); Proposition 5 is on p. 129 (head at line 231, statement at line 248).

## Suggested.lean: the context check

I put `#check @payloadAction`, `#check @Payload`, `#check @payloadMat` and `#check @payloadMat_mul_injective_range` into one scratch copy, with the `module` and `public` header lines removed, and elaborated it once. The elaborated types are:

- `payloadAction : (I K R : Type*) → [Ring R] → [Fintype I] → [DecidableEq I] → GL I R →* MulAut (Multiplicative (Matrix I K R))`;
- `Payload : (I : Type*) → Type* → (R : Type*) → [Ring R] → [Fintype I] → [DecidableEq I] → Type _`;
- `payloadMat : {I K R} → [Ring R] → [Fintype I] → [DecidableEq I] → [Fintype K] → [DecidableEq K] → Payload I K R → GL (I ⊕ K) R`;
- `payloadMat_mul_injective_range : ∀ {I K R} [Ring R] [Fintype I] [DecidableEq I] [Fintype K] [DecidableEq K], (∀ s t, payloadMat (s * t) = payloadMat s * payloadMat t) ∧ Function.Injective payloadMat ∧ Set.range payloadMat = {M | (↑M).toBlocks₂₁ = 0 ∧ (↑M).toBlocks₂₂ = 1}`.

Every binder of README 2.6 (a ring R, finite I and K with decidable equality) is in each signature. There is no `variable` block, so nothing changed.

The same scratch file evaluated the payload law at I = K = Fin 1 over ℤ with s = (−1, 3) and t = (1, 5):

- s·t has delta −2 and bend −1, giving `(!![-2], !![-1])`;
- the upper right entry is −2 both in mat(s·t) and in mat(s)·mat(t);
- s·s = 1, giving `(!![0], !![1])`;
- the upper right entry of mat(s)⁻¹ is 3.

These agree with the Checks of 2.6. The source file RC/Marker/Panels.lean, fetched for this check into a scratch manifest only, has the same law: `Payload` multiplies by `⟨s.bend * t.bend, s.bend.val * t.delta + s.delta⟩` (file line 69). It states payloads over ℤ as a structure, where the filed text and this roadmap use Mathlib's `SemidirectProduct`.

## Elaboration

`lake env lean packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean`, run from the content checkout, gives exactly 1 `sorry` warning (`declaration uses 'sorry'`, for `payloadMat_mul_injective_range`) and no other message. The definitions have real bodies with complete proofs (the unit inverse in `payloadMat`, the hom laws of `payloadAction`). There is no `set_option`, no sorry'd data and no `#eval`.

`#min_imports` on a scratch copy said "Imports are minimal, but can be normalized" and suggested dropping `Mathlib.Data.Matrix.Block`. I removed it and re-elaborated: still exactly 1 `sorry` warning. The imports are `Mathlib.GroupTheory.SemidirectProduct` and `Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs`. The file imports no Tau Ceti module, since the Tau Ceti comparison is in a docstring only.

## Dependency check

```text
depcheck: 169 roadmaps, 966 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

For comparison, the design README gave 74 findings, all `UNRESOLVED … no roadmap has that name` for the board-only suppliers.

## Full gate (simulation)

I copied README.md, Suggested.lean and metadata.toml into a scratch shared clone of the content checkout at 41ded93, with `origin/main` set to that commit, and ran `gate <clone> RestrictionToSynchronizedIntervalsPartII --base 41ded93`:

```text
gate RestrictionToSynchronizedIntervalsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

I deleted the clone afterwards.

## Citations resolved

`roadmaps resolve` on the package README, against main 41ded93 and the open heads, finds no Lean name missing. Its "found nowhere" leads are all board-only roadmaps. I checked each against its board design heading:

| Lead | Board design |
| --- | --- |
| HyperfiniteLengthCategories | §§2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11 |
| HyperfiniteLengthCategoriesPartII | §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14 |
| HyperfiniteLengthCategoriesPartIII | §§3.12 (rank in (b)), 4.15 |
| HyperfiniteLengthCategoriesPartVI | §4.13 (packets, lanes and relay in (e)) |
| RestrictionToSynchronizedIntervals | §§4.12, 5.15, 6.17, 6.18 |
| LocalDifferentsThroughEmbeddings | §§3.7, 3.8 |
| VerticalFluxReductionPartII | §1.3 |
| VerticalFluxReductionPartIII | §4.18 |

The open-head suppliers resolve at the heads named by the section check. I opened:

- RestrictionSpacesOfStationsPartIII §0.14(a)(iii) (the inertia criterion, and Unram as p ∤ disc K);
- ExtractionOfGaussianFlags §2.9(b) (concerts) and §3.14;
- EllipticCurveEnvironments §§1.1, 4.12, 4.13;
- RestrictionSpacesOfStations §§1.4–1.7;
- RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.6, 2.7, 3.13, 3.16, 4.18;
- InterpolationAtRetainedPlacesPartII §1.1;
- RankAndOrderOfVanishing §4.1.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: testability by internal cardinality | ℤ/0 = ★ℤ, [0], [1], [H] | ℤ/0: \|·\|ₕ = 0 ≤ H⁰ = 1, but not internally finite, so not testable; [0], [1], [H]: cardinalities 0, 1, H, all internally finite and ≼_H 1 | holds in its corrected form (F02) | none |
| (C5), 1.2(a) second clause | (x, y) = (0, 1); (1/2, an infinite y) | exp 0 = 1 and exp 1 = e ≈ 2.718 finite: 1 ≺_(exp 0) e fails, excluded by 1 ≺ y; exp(1/2) ≈ 1.6487 < 2, so the cap is 2 and 1 ≺ exp y | holds | wording of (C5) only |
| 1.1(a) counts | n = 0, 1, 2, 3 | \|ℤ/n\|ₕ = 1, 2, 3 and \|G_n\|ₕ = 1, 4, 9 = n²; n = 0: ZMod 0 = ℤ, Nat.card 0, not finite | n ≠ 0 needed, as stated | none |
| 1.1(b) determinant | rows (1, 2), (3, 4) | 1·4 − 2·3 = −2 | holds | none |
| 1.2(b) strict gaps | j = i + 1; j = i | log ratio U^(i+2)/U^(i+1) = U infinite; at j = i the ratio is 1 | i < j needed | none |
| 1.3(c) master window | ℓ = 11, depth J^8 | log master/J^7 = J·log 11, infinite; log master/J^9 = log 11/J, infinitesimal; log expJ(7) = J^8 ≤ log master | holds and is sharp (Check) | none |
| 1.3(d) deck | ℓ = 11, k = 24, width 1, levels 2 and 3 | levels 2: 12·2·1 = 24 ≤ 24, stride 1, cut(1) = side(1) = 11^12, product 11^24 = d; levels 3: 36 > 24, stride 0, cut 1, side 11^24 | holds | none |
| 1.3(e) radius, length | d = 0, 1, 2, 3; d = 2^n, n ≤ 4 | radius(0) = 12288, radius(1) = 16384 = 2^14, radius(2) = 2621440 ≤ 2^22 = 4194304; `Nat.clog` 2 3 = 2; radius(16) ≈ 5.88·10^27 ≤ 2^94 ≈ 1.98·10^28; length(0) = 1 | holds; bound sharp at n = 0 | none |
| 1.4(b) block action | S = Fin 2, P = Fin 9, B = 3; B = 0; S = Fin 2, P = Fin 3, B = 2 | copies ⌊9/8⌋ = 1, \|Block\| = 8, the transposition acts by complement (4 transpositions) and fixes the ninth point; B = 0: one map Fin 0 → S, onBlock trivial; ⌊3/4⌋ = 0 copies, act trivial | holds | none |
| 1.4(c) cells | ρ ≠ ρ′, any ω | (ρ, ω) and (ρ′, hear(advance ρ′)⁻¹ hear(advance ρ) ω) have equal observations, different registers | the register is needed | none |
| 1.5(a) info | A empty with \|B\| = 3; B empty, A nonempty; both empty | log 0 = 0 against 0 + log 3; \|B^A\| = 0 gives 0 = \|A\|·0; \|B^A\| = 1 gives 0 = 0·0 | nonemptiness needed for products only | none |
| 1.5(c) Slack_1 | Slack_0 | Cloud_0 = exp(Q_K) above the horizon | Slack_1 needed | none |
| 2.6(a) inverse | [2, 1; 0, 3] over ℚ; zero ring | product with [1/2, −1/6; 0, 1/3]: diagonal 1, 1, corner −1/3 + 1/3 = 0; the zero ring has one matrix | holds | none |
| 2.6(b) law | s = (−1, 3), t = (1, 5) over ℤ | s·t = (−1, −2), matching mat(s)·mat(t) (Lean evaluation above); the variant law gives (−1, 8); s·s = (1, 0); mat(s)⁻¹ = mat(s) | holds | none |
| 2.6(c) image | [2, 0; 0, 1] over ℤ and ℚ; [1, 0; 1, 1] over ℤ; I empty; K empty; zero ring; noncommutative R | over ℤ det 2, not a unit, so not an image point; over ℚ it is mat(2, 0); [1, 0; 1, 1] is a unit (inverse [1, 0; −1, 1]) but its lower left block is 1, so it is excluded; I empty: one payload, image {1} = {M ∈ GL(K) : M = 1}; K empty: mat(b) = b, image all of GL(I ⊔ ∅); zero ring: both sides are the one-element group; any ring: a two-sided inverse [A′, B′; C′, D′] of [A, B; 0, 1] gives C′ = 0, D′ = 1, AA′ = A′A = 1 and B′ = −A′B, with no commutativity used | holds | Lean statement; new Check |
| 2.6(c) against Tau Ceti | one-point I and K, any ring | `affineGroupMulEquiv` sends (b, a) to [a, b; 0, 1], and units act on R by u·x (`affineAction`); mat(b, δ) = [b, δ; 0, 1] with b acting by left multiplication | same convention | comparison added |
| 2.7(a) stir | ℤ/5, A = [2], B = [3] | stir(A)∘stir(B) is multiplication by 6 = 1 on ℤ/5 | holds | none |
| 2.7(b) tug order | s = (1, 1), t = (−1, 0) | mat(st) = [−1, 1; 0, 1]; tug(st)(x, y) = (−x, x + y) = tug(t)(tug(s)(x, y)); tug(s)(tug(t)(x, y)) = (−x, −x + y) | contravariant, as stated | none |
| 2.7(c) coordinates | T = {0, 1}, π the transposition, c = (x, y) with x = (1 2), y = (2 3) in S₃ | (π, c)² = (id, (y·x, x·y)); in the coordinates of `TauCeti.WreathProduct`, a = (y, x) and (a·a)(0) = a(0)·a(π⁻¹0) = y·x; x·y and y·x are the two distinct 3-cycles | the order of factors is fixed | none |
| 2.7(d) imprimitive action | move (π, c), actor (b, x) | the image is (π b, paintCell(c(b))x); in the coordinates a = c∘π⁻¹, a(π b) = c(b) | holds | none |
| 3.8(a) degree | standard job k = C; the internal job | log[S_C : ℚ] ≤ log C + C²·log ℓ (a real); log dg ≤ (★log C + ★C·primeLog)·J^8 | holds | none |
| 3.8 (I) = second statement of the class | text of LocalDifferentsThroughEmbeddings §3.8(b) item 2, RestrictionSpacesOfStationsPartIII §0.14 (inertial at v), PressureLawsAndTaggedPacketsPartIII Conventions (Unram) | Unram(K, p) ⟺ only the identity is inertial at v; Unram is p ∤ disc K; inertial means \|v(σx) − v(x)\| < 1 whenever \|v(x)\| ≤ 1 | the same statement | PlaceAPI cited at its owner |
| 3.8 (R) = eighth statement; values | ℚ(√−7), ℚ(i), ℚ(ζ₈) | R = 0.97296 ≤ 2.63906 (s = {7}), and s = ∅ would give 0.97296 ≤ 0.69315, which is false; ℚ(i): 0.69315 ≤ 1.03972 (Serre) ≤ 1.38629; ℚ(ζ₈), disc 2^8: 1.38629 ≤ 1.90615 ≤ 2.07944 | holds; s must contain the ramified primes | none |
| 3.8 approximation, compatibility | ℚ(i), a = 300 at σ and σ̄ | deg 300 > adelic cost 287.36788; targets 0 and N = 10^131: N/e^300 = 5.14820 > 2, so no x | excluded by compatibility | Check names the owner |
| 3.8 approximation, realisation | ℚ, the 30 primes ≤ 113 | θ(113) = 107.06980 > 100.3; e^(−0.01) = 0.99005 lies between 1/p and 1, so it is not a p-adic absolute value of an element | excluded by realisation | Check names the owner |
| 3.8(c′)–(e′) route via Serre | n = 2, 4 | (1 − 1/n) ≤ 1, ramified primes ⊆ s; Serre1981 Prop. 6, Galois case, printed p. 130 (line 273) | holds | none |
| 3.9(b) stamp | (a, l, t) = (1, 1, 1) and l = 1/2 | e^1 ≈ 2.718 > 2, so the default stamp; e^(1/2) ≈ 1.6487 ≤ 2 | holds | none |
| 3.9(b) high slot | QS_10000000 against QS_2000000 | 1/t = Q_10000000^(1/2) is moderate at QS_10000000 and exceeds every standard power of Q_2000000 | Good exactly at the stated scale | none |
| 3.9(d) ceiling | \|Active\| = 2, \|Facade\| = 3, addrPow = 8 | extra = ⌈8/6⌉ = 2; \|Addr\| = 12 ∈ [8, 14] | holds | none |
| 3.10(a) even | Spect = [2], [1] | 2 is even; 1 is odd, so not admissible | holds | none |
| 3.11(c) pocket | the scale L₀ | log H ≤ L₀ + 1 < L₀², so 1 ≺_(L₀) log H fails | G is a pocket, L₀ is not | none |
| 4.12 fluency | two identity rays k → k; two projections k² → k | ranks of the product maps 1 and 2, against sums of ranks 2 and 2 | joint rank, not sum | none |
| 4.12(b) empty index | I = ∅ | product over ∅ is the zero object, fluencies 0, so 0 ≤ 0 | content only at nonempty I | none |
| 4.13 bound on K0 | K0 = 1 | stage limits ask 10^12 ≤ K0 | no stage | none |
| 4.14(b) quantifiers | finite model p, d ∈ {0, 1}, relation d = p | ∀p∃d true; ∃d∀p false | the stated order ∃k∀z∀p∃d differs from the stronger one | none |
| Lean context | `#check @` of the four declarations | binders as listed above | equal to README 2.6 | none |

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope (parts, headlines, five hypotheses) | Summary; Scope and ownership | reworded. The homes of the five hypotheses are cited by the ids their headings carry: VerticalFluxReductionPartII §1.3(b) for "§3(b)", VerticalFluxReductionPartIII §4.18 for "§18", ExtractionOfGaussianFlags §§2.9(e) and 3.14(e) for "EGF §9(e), §14(e)", InterpolationAtRetainedPlacesPartIII §3.11(f) and InterpolationAtRetainedPlacesPartV §5.27 for "IRP-III §11(f), IRP-V §27", RestrictionToSynchronizedIntervals §6.17 for "Part I §17". |
| Deep terms (P; PlaceAPI) | 3.10(a); 3.8 | reworded. The class, filed as "RSS-III Scope and §2", follows the text to the name the board gave it: LocalDifferentsThroughEmbeddings §3.8(b), which RestrictionSpacesOfStationsPartIII's own text names as the owner of the class. It remains the instance hypothesis of 3.8(c)–(e) only. |
| Notation and conventions: testability | Conventions, "The universe" | corrected: F02 (filed "a type is testable iff its internal cardinality is ≼_H 1"; now "an internally finite type is testable iff …; an internally infinite type is never testable") |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (job(E) names its auxiliary torsion point) |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 2.6(a)–(b) | reworded; (c) added (Beyond) |
| §7 | 2.7 | reworded |
| §8 | 3.8(a)–(e) | reworded; the statuses as filed ((c)–(e) T1 given PlaceAPI); the classical homes of the two fields used: RestrictionSpacesOfStationsPartIII §0.14(a)(iii) for "ECE §13(a), with RSS-III §2", and ExplicitNumberFields §0.7 as filed |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded; "Part I §12" is RestrictionToSynchronizedIntervals §4.12 |
| §12 | 4.12 | reworded |
| §13 | 4.13 | reworded |
| §14 | 4.14 | reworded; ∃k ∀z ∀p ∃d kept |
| §15, items 1–8 | Relation to the manuscript | reworded |
| Why it matters (end goal) | Summary, first two sentences | carried: zeros on Re s = 1 and rank = order of vanishing (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing) through RestrictionToSynchronizedIntervalsPartVIII; finite Ш (TateShafarevichFiniteness) |

## Beyond the filed text

- 2.6(c), payloads over every ring, with its Lean statement.
- The weaker-hypothesis clauses 3.8(g)–(i) and the discharged clauses 3.8(c′)–(e′).
- Every Check and witness, including the new Check of 2.6.
- The comparisons: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 in 3.8, and Tau Ceti's mirabolic equivalence in 2.6.
- The citations of LocalDifferentsThroughEmbeddings §§3.7–3.8.
- The supplier contracts and the downstream consumers (Parts VII and VIII).

Every addition is sourced as the brief asks.

## Doubts about the filed text

- **Status, "proved in the collection's Lean development".** At this stage I opened RC/Marker/Panels.lean (2.6). It has `panels`, `panels_mul`, `panels_inv`, `panels_one`, `mat_mul`, `mat_inv`, `mat_injective` and the `Group` instance, and contains no `sorry`, `axiom` or `native_decide`. I also opened RC/Archive/Foundation.lean (3.10): `Filing` with the fields `effective` and `even`, and `lanes_card`. The other files named on the Locator lines were opened at the design stage (the review's source tables), not again here. The statuses stay as filed.
- No doubt about the mathematics of a filed statement.

## Sources

`sources.toml` keeps three keys:

- OAI26BSD (`cited_for` gains "Conventions");
- OAI26lib (`cited_for` gains "Conventions"; one key for the whole library, as in the other packages of the family; RC/Marker/Panels.lean was fetched into a scratch manifest only);
- Serre1981 (§1.3, Proposition 5, p. 129, and §1.4, Proposition 6, p. 130, rechecked).

No text is missing, and there is no `needs-references.toml` request. The classical facts in the README are cited to Mathlib, Tau Ceti, Serre1981 or the roadmaps that own them, so neither the manuscript nor the formal library stands alone for a fact it did not originate.

## Not done here, for the owners of other folders

- RestrictionToSynchronizedIntervalsPartVII's package should cite RestrictionToSynchronizedIntervalsPartII §4.12(a)–(b) and drop its own §0.29 (rays, fluency, the sound scan).
- When HyperfiniteLengthCategories (Parts I, II, III, VI), RestrictionToSynchronizedIntervals or LocalDifferentsThroughEmbeddings gain content pull requests, the section sign returns on the lines of needs and in the Dependencies for that roadmap.
