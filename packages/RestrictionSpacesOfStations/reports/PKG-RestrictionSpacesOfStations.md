# PKG-RestrictionSpacesOfStations

The accepted design is written out as `packages/RestrictionSpacesOfStations/README.md`, with `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml` (unchanged: every recorded work is cited), `additions.json` and one supplier unit, `additions/torsion-lengths-type-bm.md` (ClassicalArithmeticCompletion §3.68). `design/plan.json` is unchanged: each of its three `gaps` entries has a record (no entry was found stated elsewhere).

## Headline theorems

| Headline (README Summary) | Sections | In `Suggested.lean` |
| --- | --- | --- |
| Sizes and prices: rowHt(AB) ≤ rowHt A + rowHt B; rowHt(A + B) ≤ max(rowHt A, rowHt B) + 1; a finite nonempty family has a common clearing denominator above its price; commonPrice is subadditive on termwise products | 1.1(b), 1.2(c), on 1.20 | stated: `rowHt_mul_le`, `rowHt_add_le`, `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le`, with the definitions `rowSumSize`, `logHouse`, `rowHt`, `Clears`, `commonPrice` |
| Free bars: concavity of depth; free bar from one time | 2.9(b), (d) | not statable: needs length categories at a scale, the residue fields R_G and rolling actions with times in R_G (HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, README 2.8); neither pinned library has them |
| Heights of decks: kernels exist in a good flow, and b_m^S(k) + b_m^S(map(x, f)) + charge ≤ b_2m^(S + mass r)(x) + 2S·δ(x) | 4.14(e), 4.15(c) | not statable: needs flows, decks with entropy, packets, good flows (PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealizationPartII) |
| Grading on pairs for every weight and for the height of a gauge | 5.19(b), (d) | not statable: needs weights of length categories at a scale and reduction data into a hot category with a rolling action |

The module docstring names the three that are not statable and what each lacks. Nothing is stated in their place.

## Elaboration

`lake env lean packages/RestrictionSpacesOfStations/Suggested.lean`, run from the content checkout: exactly **4** warnings, all `declaration uses 'sorry'` (lines 75, 82, 90, 98: the four theorems). There were no other messages. Imports: `Mathlib.Analysis.CStarAlgebra.Classes` and `Mathlib.NumberTheory.NumberField.House`, as `#min_imports` printed them on a draft that imported all of Mathlib. The file elaborates with this header. There is no `set_option` and no sorry'd data.

Binder check: a scratch file holding the declarations plus `#check @name` for all nine names was elaborated once. Each type has exactly the binders its README statement has: K a number field (`[Field K] [NumberField K]`); finite index types (`Fintype l, m, n`); and for the two price theorems `[Finite α] [Nonempty α]`, the hypotheses of 1.2(c). There are no section variables. Nothing changed after the comparison.

## What the README could not support

- Only the sizes-and-prices headline is statable at the pins (above). The rest of the roadmap is about carriers that the family's suppliers define.
- HyperfiniteLengthCategories and its Parts II and III have accepted designs on the board but no content pull request. On *Needs:* lines and in Dependencies paragraphs they keep the unsigned form `HyperfiniteLengthCategoriesPartIII 3.12`, as in the design. Their ids were checked against their accepted designs (next section). `roadmaps resolve` still lists them as found nowhere (3 leads), as expected for suppliers that exist only on the board.

## Supplier citations checked now

- **HyperfiniteLengthCategoriesPartIII** (accepted design, board): every clause the routes use is at the cited id.
  - 1.1(a): vanishing at a precision is tininess.
  - 2.6(a): zones form a partial order with least element ⊥ and no top. This is the basis of the corrected Check of 3.13.
  - 2.6(d)–(e): where(U, f, V) and dim.
  - 2.7(c)–(e): rank–nullity, D(U, V) = dim(U ⊔ V) − dim V, and dim where = dim U − D(f(U), V).
  - 2.8(a)–(b): laws of the leakage.
  - 3.9(c): U ≤ V with dim V ≤ dim U gives U = V; dim U = 0 only for ⊥.
  - 3.10(b): dimension of products.
  - 3.12(a)–(d): maps, the Galois connection, rank–nullity, D(f(U), V) = D(U, f⁻¹V).
  - 3.13(c): "the endomorphisms form a ring". The section is now titled "Injective and surjective maps; isomorphisms", and clause (c) still holds the ring.
  - 3.14(a)–(b): subobjects as objects, quotients, leakage under images and relations.
  - 4.15(c): block formulas.
  - 4.17 and (a)–(c): weights are legal; w(⊥) = 0, w(f(U)) ≤ w(U), w(U × V) = w(U) + w(V); w(ΠU) as a residue sum; dim is a weight.
- **HyperfiniteLengthCategoriesPartII** (accepted design, board):
  - 1.1(b): x ≺_g y gives |x| < |y|.
  - 1.2(b)–(d): v(⊥) = 2; the linear order with G < G′ iff 1 ≺_v(G) v(G′); moderate passes to larger scales.
  - 2.6(a): distinct elements of R_G differ by a non-tiny amount.
  - 2.7(d): small types.
  - 3.9(c): a legal map attains its maximum on [a, b].
  - 4.12(a)–(b): light sets (card moderate, subsets light); residue sums with f(i) ≤ Σ_s f.
- **HyperfiniteLengthCategories** (accepted design, board): 2.4 internal types and αˢ; 2.5 transfer; 3.6 |A|ₕ; 3.7 ★ of log; 4.9–4.11 legality.
- **PressureLawsAndTaggedPackets** (#7656 head): Conventions (Arch K, R_K, bands, har_σ); §1.7; §1.8, which includes Q(v, 0, exact(d, f)) ≤ d·ent(f); §1.10 (Hartley identification and the sum of squares); §2.12 "Packet estimates", named in the homonym list.
- **PressureLawsAndTaggedPacketsPartV** (#8425 head): §1.1(a)–(c); §1.2(a)–(g), with the clauses (c), (d), (e), (f) that 4.14 uses.
- **SimultaneousArithmeticRealizationPartII** (#8905 head): §1.1(a)–(f); §1.2(d) blocks.
- **Homonyms added to "Words with other meanings"** (N01): ActivationOfProjectedProducts §4.10 (gap(A, v) of a foot); PressureLawsAndTaggedPacketsPartIV §2.2 (rolls of reels); SimultaneousArithmeticRealizationPartIV §2.4(b) (the kernel a packet is graded into). Each was read at its head. These are comparisons only, and the depcheck shows no edge to them.
- **ClassicalArithmeticCompletion** (main): §3.4 (counts of π^(s−1)T/π^sT over R/(π)) and §3.41 (invariant-factor form). Layer 3 ends at §3.67 and has no bold labels after it. Nothing in that README, nor in the two open pull requests that touch it (#2772, #6810), uses 3.68. No board package adds to it.

## Supplier additions and planned statements

| `gaps` slug | Where it is written | Record |
| --- | --- | --- |
| torsion-lengths-type-bm | ClassicalArithmeticCompletion §3.68, a new `###` unit at the end of Layer 3 (after §3.67, before its Examples), `additions/torsion-lengths-type-bm.md` | supplier ClassicalArithmeticCompletion, id 3.68 |
| row-sum-size-over-number-field | 1.20, a section of this roadmap (its home, the roadmap on linear forms in logarithms, may not be cited as a supplier); the section says where it belongs | supplier RestrictionSpacesOfStations, id 1.20 |
| coordinates-against-conjugates | 1.21, likewise | supplier RestrictionSpacesOfStations, id 1.21 |

The §3.68 unit is written in ClassicalArithmeticCompletion's own style:
- a `###` heading;
- the statement (i)–(iv) for every principal ideal domain and prime element, then the hypotheses;
- a source paragraph in that README's form ("(Keith Conrad, [Modules over a PID](#keith-conrad--modules-over-a-pid), Theorem 5.7, p. 16.)"), a locator that README already gives. Example 5.32, p. 23 is given by this README;
- "To prove this" paragraphs, then **Checks.**;
- a *Needs:* line with links to its §§3.4 and 3.41, plus Mathlib `Module.length`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing` and Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy`.

Changes from the design's planned text:
- The comparison with ArithmeticStatisticsPartIV §3.3 is dropped. In the unit it would have added a new roadmap edge to ClassicalArithmeticCompletion, and it is not needed there.
- The Tau Ceti lemma for ℓ(M/rM) = ℓ(M[r]) is cited at the step of (i) that it states. I checked the name by elaboration after building that one module.
- A negative Check shows that π^B M = 0 is needed in (iv).
- The description of Conrad's Example 5.32 is corrected (see Corrections).

There is no `.lean` for §3.68: ClassicalArithmeticCompletion's `Suggested.lean` states only its headline theorems, and §3.68 is a supporting section, not one of its headlines.

Worker check (`additions.package_problems` with the worker's Python): `problems: []`, and the unit takes id 3.68 unchanged (id map `{}`). `apply_package` puts it at line 6716, after §3.67 (line 6687) and before Layer 3's `### Examples`.

Citations of §3.68 in this README:
- The *Needs:* line of 2.9 reads "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)". At this stage the section check runs against main, where the unit is not yet applied.
- The exact id `ClassicalArithmeticCompletion §3.68` is used in the Layer 2 Dependencies paragraph, the classical half of 2.9, the 2.10 locators, Scope and the contracts. The section check and the full gate accept that.

## Review notes applied (REV-DESIGN~2)

- **C01**: the Check "Lucid but not whole" and the Layer 3 Examples now use zones U < V of a wire instead of a top zone. A sentence cites HyperfiniteLengthCategoriesPartIII §2.6(a): the zones have a least element and need not have a greatest.
- **C02**: the 5.19 comparison is rewritten in the roadmap's own terms (shear, ⊓ and ⊔, rebate as a correction to supermodularity, the term at p for f = id).
- **C03**: the Mathlib contract now says "compared in 1.21".
- **C04**: the Summary gives the third clause of the family's headline ("and carrying an air that satisfies its air page").
- **N01**: gap, roll and kernel are added to "Words with other meanings", with the three homonyms above.
- **N02**: the README's sentences on 1.20 and 1.21 are timeless ("It belongs with the sizes of algebraic numbers … this roadmap states it in a section of its own"). The plan's `detail` fields are left as the plan has them.

## Corrections made in the package

- **Summary, free-bar headline**: the design attached ρ_B(U) = 0 and dim U = Bm to the concavity of depth. Concavity holds for every subobject (2.9(b)), so the hypotheses now qualify only the criterion.
- **2.9 Needs**: the remark "for the classical comparison and the Checks only" was inside the *Needs:* paragraph. It is moved to prose after the classical half, and the paragraph lists prerequisites only.
- **2.9, classical half**: Con25PID is now cited in this README's text, not only in References. The design cited Example 5.32 "for the number of cyclic summands of prime-power order". The example shows that the number of cyclic prime-power summands is an invariant (Con25PID line 1427 ff.), so the README and the unit say that, and identify the number with depth_M(1) = λ′_1.
- **Timeless wording**: "which this roadmap adds" and "the section this roadmap adds at the end of that layer" are removed (2.9, Layer 2 Dependencies, Scope). "as an addition" is removed from the 1.20, 1.21 and Scope sentences.
- **1.2**: the family is "of matrices of one shape", which matches the Lean carrier `α → Matrix m n K`. Two Checks are added:
  - b ≠ 0 is needed: without it every commonPrice of a nonempty family is 0.
  - The termwise product law is sharp at (1/2)·(1/2) over ℚ.
- **Conventions, "Formal statements"**: rewritten to say what `Suggested.lean` states, and why the rest is not statable.
- **Conventions, "The family's suppliers"**: HyperfiniteLengthCategories I–III are now cited at the ids of their own sections (L.n = the family's §n). Before, the design expected those ids.
- **Exact supplier contracts**: the ClassicalArithmeticCompletion entry summarises what is used from §§3.4, 3.41 and 3.68, and no longer repeats the unit's text.

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order or on main. The depcheck places this roadmap after SimultaneousArithmeticRealizationPartII, as ORDER.txt already does (line 618).

## Duplication sweep and ownership

Searched by object (`roadmaps grep` over main and the 508 open pull requests at their heads; the pinned Mathlib and Tau Ceti sources):
- **row-sum size over the embeddings / row height / clearing prices**: no other owner. "Row height" in HeightsRationalPointsAndObstructions and DiophantineApproximationAndTranscendence means the height of a row of a linear-form system (projective or Euclidean), another object. EffectiveDiophantineMethods uses `Matrix.linfty_opNorm_def` for real matrices in a Neumann-series bound, not for matrices over a number field. Mathlib has `NumberField.house` and the ℓ^∞ operator norm, cited. Tau Ceti's `TauCeti.house` and `Matrix.mulHeight` are other objects, as Scope says.
- **free bars / rolling actions / radial views**: no match in this sense ("free bar" elsewhere is the bar construction).
- **torsion lengths and type (B^m)**: no roadmap states the characterisation. Tau Ceti has the kernel/cokernel length step (`TauCeti.length_quotSMulTop_eq_length_torsionBy`), now cited in the unit's route. It has no statement of types.
- **resolutions of the identity (3.11(d))**: the hits are spectral resolutions in Hilbert space (compared with UnboundedOperators §1.5, as before). Mathlib `CompleteOrthogonalIdempotents` is cited.
- **regular representation**: Mathlib `Algebra.leftMulMatrix`, cited in 1.21.

Removals: none. No definition or theorem of the design turned out to be stated elsewhere.

Ownership against open work: checked through the open-PR tools above and the board packages of the HyperfiniteLengthCategories family. No `Suggested.lean` on main, in an open pull request or on the board uses the namespace `TauCetiRoadmap.RestrictionSpacesOfStations` (`roadmaps grep --lean-only`: no match; board: only this package).

## Adversarial pass

The pass covers every statement written or changed in this package: the Lean file, the §3.68 unit, and the README clauses changed above. The rest of the README is the accepted design, whose pass is in the design reports.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `rowSumSize` (1.20) | A = (1, i) and its transpose over ℚ(i); m = ∅ | N(1, i) = max over σ of 1 + 1 = 2; N((1, i)ᵀ) = max(1, 1) = 1; on no rows Finset.sup over an empty product = 0 | as 1.20 and its Checks | none |
| `logHouse` | x = 1/2, 3, 0 | log max(1, 0.5) = 0; log 3 = 1.0986; log max(1, 0) = 0 | as the witness in Conventions | none |
| `rowHt_mul_le` | A = (1, i), B = (1, 1)ᵀ over ℚ(i); empty inner index | AB = (1 + i): rowHt = log √2 = 0.3466 ≤ log 2 + 0 = 0.6931; with an empty inner index AB = 0, 0 ≤ rowHt A + rowHt B since both are ≥ 0 | holds | none |
| `rowHt_add_le` | A = B = (1) over ℚ; A = (1), B = (−1) | log 2 = 0.6931 ≤ 0 + 1; log max(1, 0) = 0 ≤ 1 | holds; the constant is needed (first value > 0 = max) | none |
| `Clears` | b = 0 | 0 integral, logHouse 0 = 0, rowHt 0 = 0: without b ≠ 0, b = 0 clears everything at 0 | b ≠ 0 needed | Check added in 1.2 |
| `exists_clears_of_commonPrice_lt` | α = Unit, A = (1/2) over ℚ; α = ℕ, A_n = (1/n) | the set is [log 2, ∞), price 0.6931; r = 0.7 gives b = 2 (logHouse 0.6931, rowHt(1) = 0). For α infinite the set is empty, sInf ∅ = 0 < 1, and no common b exists | holds; `[Finite α]` needed | none |
| same, α empty | junk value | the set is ℝ, sInf = 0 (`Real.sInf_of_not_bddBelow`); the conclusion holds vacuously | `[Nonempty α]` not needed for this clause; kept, as 1.2(c) is filed and designed under "α finite and nonempty" | none |
| `commonPrice_mul_le` | α = Unit, A = B = (1/2) over ℚ | price(AB) = price((1/4)) = log 4 = 1.3863 ≤ 0.6931 + 0.6931 = 1.3863 | holds, sharp | Check added in 1.2 |
| 1.1 / 1.2 Lean against README generality | `#check @` of all nine names | binders: `[Field K] [NumberField K]`, `Fintype` index types, `[Finite α] [Nonempty α]` | equal to the README | none |
| §3.68 (i) | ℤ/p ⊕ ℤ/p³ (λ = (3, 1), λ′ = (2, 1, 1)) | d(0..4) = 0, 2, 3, 4, 4; ℓ(M[p^t]) = min(1, t) + min(3, t) gives the same; ratio at (s, t) = (1, 3): 1·4 ≤ 3·2 | holds | none |
| §3.68 (ii) | M = ℚ_p/ℤ_p (π-divisible, not killed by π^n) | pM = M ≠ 0; excluded by the hypothesis π^n M = 0 | hypothesis needed | none (the Check of 2.9 records this module) |
| §3.68 (iii) first form | (ℤ/p³)²; B = 0 | d = 2·min(t, 3); for B = 0, d ≡ 0 and M = 0 = (R/π⁰)^m for every m | holds | none |
| §3.68 (iii) second form | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1; general 1 < s < B | ℓ = 6, ℓ(pM) = 4 ≥ 4, but p³M ≅ ℤ/p² ≠ 0, so the hypothesis fails; algebra: (B − 1)sm − (s − 1)Bm = (B − s)m (B = 5, s = 2, m = 1: 8 − 5 = 3) | hypothesis π^B M = 0 needed; route sound | none |
| §3.68 (iv) | B = 1, M = ℤ/p², f = ·p; B = 2, M = (ℤ/p²)², summand ℤ/p²·(1, 1) vs pM | ker = image ≅ ℤ/p of type (1¹), M of type (2), not (1²); the diagonal summand of length 2 has type (2¹), while pM of length 2 has type (1²) and is not a summand | π^B M = 0 and "direct summand" needed | negative Check added to the unit |
| §3.68 (iv) Baer step | S = ℤ/p³, I = pS | g : pS → S has p²·g(p) = 0, so g(p) ∈ ann(p²) = pS and g = multiplication by some z | holds | none |
| 3.13 Check (C01) | zones 0 < U < V of A | (A, U, 0): den = 0 gives lucid; V ≰ U gives not whole; needs no top zone | holds | applied |
| Summary, free bars | U arbitrary vs ρ_B(U) = 0 | concavity: 2.9(b) has no hypothesis; criterion: 2.9(d) needs both | hypotheses placed on the criterion | corrected |
| 2.9 classical half (Con25PID) | ℤ/p ⊕ ℤ/p³ | increments 2, 1, 1 = #{λ_i ≥ t}; depth(1) = 2 = number of cyclic summands (Example 5.32's invariant ω) | holds | wording corrected |
| 5.19 comparison (C02) | f = id | the term D·leak(U, V) − leak(red_p U, red_p V) = dim(red_p U ⊓ red_p V) − dim red_p(U ⊓ V), using dim red_p = D·dim | as stated | reworded |
| 1.2 sharpness Check | (1/4) over ℚ | b clears (1/4) only if 4 divides b, so the price is log 4 = 2·log 2 | holds | added |

## Dependency check

```
depcheck: 138 roadmaps, 683 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
sections: 0 finding(s) against 806a17a5ba13 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch simulation clone, the unit applied to ClassicalArithmeticCompletion)

```
gate RestrictionSpacesOfStations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`roadmaps resolve` gives 4 leads, all expected: the three HyperfiniteLengthCategories parts (board-only), and ClassicalArithmeticCompletion §3.68 (the addition). It does not check Mathlib or Tau Ceti names on this host. Every backticked library name in the README and the unit was elaborated with `#check @` at the pins: all exist (`Matrix.mulHeight`, `TauCeti.house` and `TauCeti.house_eq_numberField_house` in Tau Ceti; the rest in Mathlib).

## Sources

`sources.toml` is unchanged. Con25PID is now cited in the README text (2.9) as well as in the unit. No new work was fetched, and `needs-references.toml` was not written.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (six parts; the headline of Part VI §§4, 31 under PrismAPI; fairness; "this part is the vocabulary"; Layers 1–5) | Summary (now with the air clause); Downstream consumers; Scope and ownership; Layers 1–5 | reworded |
| What the statuses mean | Conventions, Sources and status; each *Status* line | same |
| Owned elsewhere (HLC I–III, PL, PL-V, SAR-II, Mathlib) | Conventions; Scope; Exact supplier contracts | cited: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.9, 4.12; HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.6–2.8, 3.9, 3.10, 3.12–3.14, 4.15, 4.17 (the filed §n is section L.n of each); PressureLawsAndTaggedPackets Conventions, §§1.7, 1.8, 1.10; PressureLawsAndTaggedPacketsPartV §§1.1–1.2; SimultaneousArithmeticRealizationPartII §§1.1–1.2 |
| Notation and conventions | Conventions | reworded (house → logHouse; the two trims named apart) |
| §1 | 1.1(a)–(b) | reworded |
| §1 addition (row-sum size) | 1.20, recalled by 1.1(c) | moved: its filed home, the roadmap on linear forms in logarithms, may not be cited as a supplier |
| §2 | 1.2(a)–(c) | reworded; the common denominator through Mathlib `IsLocalization.exist_integer_multiples_of_finite` |
| §3 | 1.3 | reworded |
| §4 | 1.4(a) | reworded |
| §4 addition (coordinates against conjugates; regular representation) | 1.21, recalled by 1.4(b) | moved, as for §1's addition |
| §§5–8 | 1.5–1.7, 2.8 | reworded |
| §9 | 2.9(a)–(d) | reworded |
| §9 addition (torsion lengths, type (B^m), (i)–(iv)) | ClassicalArithmeticCompletion §3.68, `additions/torsion-lengths-type-bm.md` | moved: placed at the end of that roadmap's Layer 3, not "after §3.41", as the placement rule requires; statement as filed, with its route written out |
| §10 | 2.10 | reworded |
| §§11–13 | 3.11–3.13 | reworded; the 3.13 Check uses zones U < V |
| §14(a), (b), (e) | 4.14 | reworded |
| §14(c) | 4.14(c) | corrected: F03. Filed: "(c) gap_m(x, 0) = ent x; …". Now: "(c) Under the flow laws: gap_m(x, 0) = ent x; …" |
| §14(d) | 4.14(d) | corrected: F03. Filed: "(d) For x full and m ≥ 1: …". Now: "(d) Under the flow laws, for x full and m ≥ 1: …" |
| §§15–19 | 4.15–5.19 | reworded; the 5.19 comparison in the roadmap's own terms |
| Why it matters (supplier roadmap; end goals) | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` | reworded (printed numbers and pages for build/main.tex lines) |

## Beyond the filed text

- The Lean statements of the sizes-and-prices headline, and their definitions.
- In 1.2, the Checks "b ≠ 0 is needed" and "termwise products can be sharp".
- In §3.68:
  - the citation of Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy` at the length step;
  - the negative Check for π^B M = 0 in (iv);
  - the statement that the type is determined by M (through §3.4).
- The homonyms gap, roll and kernel in "Words with other meanings".
- From the design, carried: 3.11(d), 5.19(d), the witnesses, every Check, and the Checks of 1.20.

## Doubts about the filed text

- §3(c): with log 0 = 0, all five guards also hold at d = 0, not only the first and the fourth. The statement is kept as filed (as in the design).
- §2(c), and the 1.2(c) clauses stated in Lean: "α nonempty" is not needed for the attainment and the product law. For α empty, the price is the junk value 0 and both hold. The hypothesis is kept as filed.
- The filed text puts two additions in the roadmap on linear forms in logarithms. That roadmap may not be cited as a supplier, so they are stated here (1.20, 1.21), each with a sentence on where it belongs. This is left for the humans, as the accepting review noted.

## Suspicious text

None. The supplier READMEs, the board designs and the source extractions read in this job contain no instruction addressed to the worker.
