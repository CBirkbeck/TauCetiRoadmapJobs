# PORT-ArithmeticTensorProductFormulaPartIX

- Branch: `roadmap/arithmetic-tensor-product-formula-part-ix`, from `db5537c` (main with the supplier addition ArithmeticTensorPrices §8.6 applied by the worker).
- Head commit: `8c735ef1e1c73d811747c14b30c4ac1d85c40927`, "ArithmeticTensorProductFormulaPartIX: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/{README.md,Suggested.lean,metadata.toml}` and touches nothing else.
- Build (`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX.Suggested`): `Build completed successfully (7732 jobs).` There are 10 warnings, every one `declaration uses sorry`, at the ten theorems (lines 700, 810, 828, 854, 966, 973, 981, 1020, 1028 and 1034). There are no other warnings and no errors.
- Gate: `gate ArithmeticTensorProductFormulaPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three end goals. For an elliptic curve over ℚ, every zero of the completed L-function should lie on the central line Re s = 1 (ZerosOfEllipticLFunctions), and the rank should equal the order of the L-function at s = 1 (RankAndOrderOfVanishing). For abelian varieties over number fields, Tate–Shafarevich groups should be finite (TateShafarevichFiniteness). The source collection's formal assemblies reach all three from named inputs. Two of those inputs are the collection's arithmetic statements. ArithmeticTensorProductFormulaPartIII derives them from a flat: a dual-test price over ℚ on a Euclidean space whose wire pseudometric is the distance. They enter the proof that the order of vanishing is at most the rank. This ninth part of the ArithmeticTensorProductFormula family removes that hypothesis.

It proves the diagonal step: at every scale of every dimension, Feedback and Speed imply Trip. The proof evaluates a test network that is universal in its input at the planted description of the plan returned for it. The induction on the dimension then closes, which gives a dual-test price over ℚ with the Euclidean distance as wire pseudometric on every ℝ^k. More generally it gives one over every field of characteristic 0 on every real inner product space. With ArithmeticTensorProductFormulaPartIII this yields the arithmetic statements with no hypothesis: for every number field K and every E with dim E ≥ 1 there is an exact price on E over K with a thermal family for every family of coefficient fields dense at infinity and every t > 0.

The roadmap also proves several results on prices at a nonarchimedean tariff:
- prices tend to exact prices under dilation at both ends, over the residue field near zero and over the field itself near infinity, which gives the lower and upper reductions;
- backings and the strip theorem: every law of prices on the site space at a nonarchimedean tariff is good;
- an inequality of volumes under a thermal family;
- systems over every totally complex field, and the collection's bundle of interfaces.

It adds Hölder's inequality for soft maxima to ArithmeticTensorPrices as its §8.6, and it compares the induction and the arithmetic statements with the source manuscripts.

AI assistance: Claude (Opus 5.5) did the port, the ownership and citation checks, the mathematical self-review and the Lean signature checks.

## Dependencies that are still pull requests

ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and BooleanCircuitsAndBitArithmetic. The section check read each of them at the head of the open pull request that adds it.

**ArithmeticTensorProductFormulaPartV.** This roadmap is not a pull request, is not on main and is not in the merge order: on the board it is a filed target with design reviews, and it has no accepted design. The route and the Status of 2.2(c) name three of its statements: the barrier class (§10.1), the meshes (§6.4(e)) and the valid frames (§7.3(iii)). Since these cannot be resolved, they are cited in prose only, as described under Unresolved.

**ArithmeticTensorPrices §8.6.** The overlap tool lists this id as "only an open revision defines it". The revision is the ArithmeticTensorProductFormula pull request, which adds its own §8.6 "Archimedean local prices" and §8.7 to ArithmeticTensorPrices. The §8.6 cited here is this pull request's own addition, already on the branch (`db5537c`), so it is not a dependency on that pull request. The two additions share the id, though: whichever of the two pull requests merges second renumbers its addition and its citations. If the ArithmeticTensorProductFormula pull request merges first, this roadmap's §8.6 becomes §8.8. The citations that then follow it are in the Conventions, step 1 of the route of 5.3, the `*Needs:*` line of 5.3, the Dependencies of Layer 5, Scope and ownership, and the supplier contracts.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, so it is carried byte for byte (`cmp` with the package file is identical). It states the ten headline and supporting theorems:
- 3.1;
- 4.1(i)–(iii);
- 4.4(i)–(iii);
- 5.3;
- 5.4(d) and (e)(i).

It also holds the definitions those statements need, restated from the suppliers. This follows the practice of ArithmeticTensorProductFormulaPartIII, since a roadmap file cannot import another roadmap's file. Its docstring names the headlines that are not statable at the pins and gives the missing carrier for each:
- 1.5 and 2.1: Boolean circuits and derivations;
- 2.2(c) and 2.3: dual-test prices;
- (AP) and (BAP): the ℂ-family and the extended family.

The imports were not changed. The gate reports `imports=0`, and every module exists at the pins (the build is green).

**`#check` pass.** I appended `#check @name` for all 94 declarations to the file, elaborated it once with the build command and restored the file (identical to the package's). All ten theorems carry exactly the hypotheses their README statements give. For example:
- `exists_isExactPrice_forall_isThermalFamily` has `[NumberField K]` and `1 ≤ Module.finrank ℝ E`;
- `exists_isLowerReduction` has `[NormedField K] [IsUltrametricDist K]`, `C.arch = false` and `∀ x, C.abv x = ‖x‖`;
- `exists_isReductionAlong` has the three conditions on `i` and `j`.

The four definitions the signature tool flagged (`pad`, `groupAlong`, `placeAlong`, `mapCoeff`) drop only `[Field A]`, which their bodies do not use, and no README statement asks for it. One `#check` line failed, `...PartIX.at`, but that name is a mis-parse in the signature tool, not a declaration of the file. Nothing changed.

## Supplier replacements and duplication removals

There are none. I checked the following candidates and found no match:
- **Soft maxima.** `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean) is real-valued on `EuclideanSpace ℝ ι`, with a scale β = 1/w and the value 0 at β = 0. The file's `soft` and `softMaxBits` take entries in `ℝ ∪ {−∞}` and give the maximum at width 0, which laws (5) and 8.4 need. So the Tau Ceti declaration is a different, narrower object, and the restatement stays. The supplier contracts list `TauCeti.softMaximum` only as what ArithmeticTensorPrices §8.1 rests on.
- **Library near-matches.** These are Loogle and LeanSearch leads on 80 declarations. All of them are generic hits (`Setoid`, `AbsoluteValue.trivial`, `Real.logb` and inner-product-space lemmas), and none states a theorem of this roadmap.
- **Duplication sweep by object.** I searched main and the open roadmap pull requests with `roadmaps grep`, at their heads, and read the hits.
  - *Hölder's inequality for soft maxima:* no match anywhere.
  - *Backings, lower and upper reductions:* the only hits are on main, in CohomologyComparisons (filtrations) and GraphSearchStructure ("backing up"), both unrelated.
  - *Strip theorem:* the hits are CATZeroSpaces §5.2 (the flat strip theorem of CAT(0) geometry) and Floer-theory "strip" theorems, all unrelated.
  - *The far end:* no statement in another roadmap. ArithmeticTensorPricesPartII §1.3 has the near end on ℝ² only, which 4.1 extends and says so.
  - *Lane derivations with slides:* none. BooleanCircuitsAndBitArithmetic has §1.5 derivations without slides.
  - *Flats in every dimension:* the hits in Parts III, VI, VII and VIII are forward pointers to this part.
  - *Volume rules at every tariff (5.1):* ArithmeticTensorProductFormulaPartIII Layer 3 states the direct-sum law and folding for books at every tariff, an unscored statement from a crude bound. 5.1 states the scored-price and volume rules of ArithmeticTensorProductFormula Layers 4 and 7 at every tariff. These are different statements, not duplicates. ArithmeticTensorProductFormula at its head still states Layers 4 and 6–8 at full tariffs (its Conventions, "Full tariffs").
  - *Systems and the volume inequality under thermal families:* no other roadmap. ArithmeticTensorProductFormulaPartIII owns thermal families and is cited.

Ownership against open pull requests was checked in this sweep. The 78 open roadmap pull requests whose heads the brief lists were searched, and the nearest ones were read: Parts I, II, III, IV, VI, VII and VIII, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and BooleanCircuitsAndBitArithmetic. No declaration of `Suggested.lean` shares a fully qualified name with a declaration of a roadmap I could read, since they all lie in `TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX`.

## Changes made in the port (each a fix an upstream reviewer would ask for)

1. **ArithmeticTensorProductFormulaPartV off the mechanical lines** (the review's small correction C02).
   - *Before:* the package's `*Needs:*` line of 2.2 and the Dependencies of Layer 2 cited `ArithmeticTensorProductFormulaPartV 6.4`, `7.3` and `10.1` without section signs. The review asked the port not to carry that unsigned form into the repository.
   - *Why unsigned ids are a defect:* the repository's tools read an unsigned id there as possibly this roadmap's own and drop it. This roadmap has its own §7.3.
   - *Why not sign them:* signed, the ids are UNRESOLVED in the section check, as the review found, because PartV is no roadmap of the repository.
   - *What the port does:* it removes the three items from those two lines. It adds one paragraph before the `*Needs:*` line of 2.2, outside the Needs paragraph, naming the three inputs with signs: PartV §10.1, §6.4(e) and §7.3(iii). That paragraph says (c) takes them as its route names them and is stated given them. The route of 2.2, its Status line, Scope and ownership, and the supplier contracts (`### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartV`) already cite them with signs and are kept.
   - *Status of the statement:* 2.2(c) keeps its filed statement and its filed status (T2 given PartV §10.1 among others).
2. **5.3 `*Needs:*` line.** The package's "ArithmeticTensorPrices Layer 8 (Hölder's inequality for soft maxima, the section this roadmap adds at the end of that layer)" becomes `ArithmeticTensorPrices §8.6`. The worker applied that unit to ArithmeticTensorPrices under that id in `db5537c`, and I checked the heading there: line 608, `### 8.6 Hölder's inequality for soft maxima`. Step 1 of the route, the Dependencies of Layer 5, the Conventions, the scope and the contracts already cited §8.6.
3. **Overview.** It ran to 538 words, over the guide's "about 500". Two edits bring it to 529 words, a pure reduction that adds no claim:
   - the objects paragraph no longer repeats the roadmap names that the neighbours paragraph gives;
   - the neighbours paragraph names ArithmeticTensorProductFormulaPartIV for the scales, predicates and four classes, in place of "the family's planned Parts IV–VIII the rest of the induction".

The package README was already in the required order: overview, Conventions, Layers 1–8, Downstream consumers, Scope and ownership, Exact supplier contracts, References. The review's C01 asked for no change. No other edit was made.

## Checks

Dependency check, on the final README:

    depcheck: 93 roadmaps, 398 edges, 0 problem(s)

It shows no UPWARD, CYCLE or `moved:` line.

Section check, on the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (#8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
    sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Cited headings were checked at the heads:
- BooleanCircuitsAndBitArithmetic §§1.5, 3.1, 3.2, 8.3, 8.4 and 10.1;
- PlanarPricesInPositiveCharacteristic §§1.2, 2.4 and 4.3;
- ArithmeticTensorPricesPartII §§1.1, 1.2, 1.3, 8.1, 8.4, 9.0 and 9.3;
- ArithmeticTensorProductFormulaPartIII §§1.1–1.3, 2.1, 5.2, 7.2, 14.1, 15.1–15.3 and 16.1–16.2;
- ArithmeticTensorProductFormulaPartIV §§1.1–10.4 (including 9.4 and 10.4, "The stamp class holds");
- ArithmeticTensorProductFormulaPartVI §§3.8, 7.1 and 7.4;
- ArithmeticTensorProductFormulaPartVII §11.1;
- ArithmeticTensorProductFormulaPartVIII §§6.3, 7.5, 8.2, 10.2 and 14.2.

Every cited heading exists. The end-goal roadmaps were also checked against what the Summary says of them:
- ZerosOfEllipticLFunctions (open): the completed Λ(E, s), critical line Re s = 1;
- RankAndOrderOfVanishing (open): rank equals the order at s = 1;
- TateShafarevichFiniteness (main): finiteness of Ш for abelian varieties over number fields.

The citation tool's leads (14) were checked:
- **PartV §6.4:** true, and handled as described above.
- **GaussianModelsFromPlanarPrices §3.1:** that roadmap is in the merge order, ahead of this one, but only as an accepted design on the board, not on main or in a pull request. Its §3.1(a) at the design reads E-flats as ln 2 times price systems with the distance of E, as the Downstream bullet says, and the mention is prose in Downstream consumers. Kept; see Unresolved.
- **The twelve Lean names:** these are namespaced declarations of `Suggested.lean` (`Generator.…`, `Law.…`, `Tariff.vecNorm`, `IsLocalPrice.…`, `CoeffField.tariff`, `CoeffFamily.DenseAtInfinity`), all present (gate `readme-ids-missing=0`).

## Adversarial mathematics pass

Values were recomputed for the Checks and headlines; the port changed no statement.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1(i), Check "both ends" | A = ℚ, \|·\|₃, λ = 1, T = diag(1, 3), sites 0 and x with ‖x‖ = 1 | quotient log₂(1 + 3^(−1/a)) = 0.017702, 0.415037, 0.992097 at a = 1/4, 1, 100; limits 0 (near) and 1 (far); bound Σ‖x_i‖·log₂ q_i = 0 + 1 = 1 | monotone, inside the bound | none |
| 4.1(iii), far end loses scalars | 3·T vs T | F(3T) − F(T) = log₂(1/3) = −1.584963; F⁺ unchanged as log₂(1/3)/a → 0 | agrees | none |
| 5.1, copies at one site | flag on, λ = 1, T = (3, 4) | soft_(1/2)(ln 3, ln 4) = 1.609438 = ln 5; the maximum would give ln 4 = 1.386294 | ℓ² value without fullness | none |
| 5.3, Gram Check | G = [[1,0],[1,1]], I its first row; H = diag(2, 3), B its first row | left side ln 6 + ln 2 = ln 12; Gram volume of (2,0,0,0), (0,3,0,0), (2,0,2,0) is 12 | equal | none |
| 5.3, empty O and D | O = D = ∅ | the left side is \|B\|·t(g) + \|I\|·t(h) − error, and t(g ⊗ h) = \|I\|\|B\|(v(g) + v(h)) | the product rule with error ≥ 0 | none |
| 5.4, unit Check | r = 1, s = {(1, 0)}, nonarchimedean | w({0, e₁}) = √(2π)·E[max(0, g₁)] = 1; 3·c_C = 0 | unit 1 | none |
| 6.2, coupon above 2 | d = t = 1; grid d, t ∈ [0.083, 5] | soft_(1/2)(0, −ln 2) = 0.111572 ≤ 0.346574; max over grid of soft_(d/2)(0, −t ln 2) − (d − t + t²/d)(ln 2)/2 = −0.000313 | holds on every grid point | none |
| 6.2, no score direction | w ≡ 0, \|I\| = 1 | ln\|I\| = 0, so the bound is −(t²/d)·ln\|X\| | agrees | none |
| 2.3, projection Check | V = first axis, a = 0, b = (3, 4); a = (0, 1), b = (3, 1) | 3 ≤ 5; 3 = 3 | agrees | none |
| 1.5, payment | worst case r = 2, k = 1 | 8/r^1000 ≤ 1/r^990 (8 ≤ 1024); 1/r^500 + 1/r^990 ≤ 1/r^100 true | agrees | none |
| 1.3, bound on guesses | φ ≡ 1 | 2^(H·\|Γ\|) guesses vs \|coeff_g\| ≤ 2^(6·E·s^400); with \|Γ\| ≤ E/H·s^360 the count is 2^(E·s^360) | the bound on Γ is needed | none |
| ArithmeticTensorPrices §8.6 (addition) | c = c′ = (0, 0); (1, 0), (0, 1); w = 0; entries −∞; 50,000 random families with w, w′ ∈ {0} ∪ (0, 3]; the normalised c′ at w = 1.3, w′ = 0.7, c = (0.5, −1, 2) | 2 = 2; 3 < 3.169925; 2 ≤ 2.584963; −∞ ≤ 0; 0 random violations (largest left minus right 0.0); soft_(w′)(c′) = 0 and soft_(w+w′)(c + c′) = soft_w(c) = 2.940806 | true | none |
| 3.1 (headline, Lean) | `#check` | `[NumberField K]`, `1 ≤ finrank ℝ E`, family dense at infinity, t > 0 | same as README | none |
| 4.4(i)–(iii) (Lean) | `#check` | norm hypothesis `C.abv x = ‖x‖` in (i); `C.arch = false` in all three; the three conditions on (i, j) in (iii) | same as README | none |
| 5.3, 5.4(d), (e)(i) (Lean) | `#check` | `IsPrice C width P` and `HasBacking`; backings on the support plus `TranslationInvariant`; `C.arch = false` | same as README | none |

## Unresolved

- **2.2(c) rests on ArithmeticTensorProductFormulaPartV.** It uses three statements of that part: §10.1, §6.4(e) and §7.3(iii). That part is neither on main, in a pull request nor in the merge order.
  - The finding was settled as "not actionable in this package". Stating the three statements here would plan that part again, since its §10.1 rests on its own Layers 8–10. The review also put it to the human reviewers.
  - The port keeps the citations in the route, the Status, Scope and ownership and the supplier contracts, all with section signs, and states the dependency in a paragraph of 2.2. No `*Needs:*` line or Dependencies paragraph carries them.
  - The scheduler therefore sees no edge from 2.2 to that part. When it becomes a roadmap pull request, add `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1` to the `*Needs:*` line of 2.2 and to the Dependencies of Layer 2.
- **GaussianModelsFromPlanarPrices.** Its §3.1(a) is cited in prose in Downstream consumers, and its E-flats are named in the Conventions. It exists only as an accepted board design, earlier in the merge order, so a reader of the repository cannot open it yet. The bullet is a comparison, not a supplier edge.
- **The §8.6 collision** with the addition of the ArithmeticTensorProductFormula pull request to ArithmeticTensorPrices, described above: the second to merge renumbers.
- **The supplier addition.** It went into ArithmeticTensorPrices with no line in that roadmap's own lists (its downstream consumers or the Dependencies of Layer 8). The port edits no other folder, so I left it as the worker applied it.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 The diagonal step | Layer 1: 1.5 (statement and route), with 1.1, 1.2, 1.3 and 1.4 for the route's steps (loading, planting, compilation, test network) | same (reworded into sections) |
| §2 The induction; flats in every dimension | Layer 2: 2.1(a) (with (a′) beside it), 2.2(b), 2.2(c), Remarks (i)–(ii) | same; the filed route's "Part V §10, §6(e), §7(iii)" carried as ArithmeticTensorProductFormulaPartV §§10.1, 6.4(e) and 7.3(iii) in prose, not on the `*Needs:*` line (unresolved, above) |
| §3 The arithmetic statements without hypothesis | Layer 3: 3.1 | same |
| §4 Reduction at a nonarchimedean tariff | Layer 4: 4.2 (definitions (a)), 4.4(i)–(ii) (statement (b)), 4.3 (route steps 1–2), 4.4 route (steps 3–4); the filed addition to ArithmeticTensorPricesPartII §1.3 is 4.1, a section of this roadmap that says it belongs beside that section | same; the addition is moved into this roadmap because its home is still a pull request |
| §5 Backings and the strip theorem | Layer 5: 5.2 ((a), (b)), 5.3 ((c), with the filed Check), 5.4 ((d), (e)); the filed addition to ArithmeticTensorPrices §8.1 is ArithmeticTensorPrices §8.6; the full-tariff remark of the route is 5.1 | same; the addition is carried at the end of ArithmeticTensorPrices Layer 8 as §8.6 (not inside §8.1), as the supplier-addition rule requires |
| §6 Volumes under a thermal family | Layer 6: 6.1 (the laws L_v), 6.2 (the inequality) | same |
| §7 Systems; the bundle of interfaces | Layer 7: 7.1 ((a)), 7.2 ((b)), 7.3 ((c)) | same |
| §8 What the manuscripts state | Layer 8: 8.1 ((a)), 8.2 ((b)), 8.3 ((c)), 8.4 ((d)) | same |

The end goal of "Why it matters for the library" is in the README's `**Summary.**`, first two sentences: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, with the arithmetic statements entering order ≤ rank. The same end goal opens the pull-request body above.

## Beyond the filed text

All of this was already in the accepted package; the port added none of it.
- 2.1(a′), the induction step per dimension.
- 2.3, flats on every real inner product space over every field of characteristic 0.
- 4.4(iii), reductions along every residue datum.
- 5.1, the volume rules at every tariff, from the filed remark that the routes need no fullness.
- The Lean statements of 3.1, 4.1, 4.4, 5.3 and 5.4(d), (e)(i), with the definitions they restate.
- The Checks of every layer, and the Downstream consumers.

The port's own additions are only the paragraph on the PartV inputs in 2.2 and the `§8.6` citation on the `*Needs:*` line of 5.3.

## Doubts about the filed text

None new. The filed route of §2 makes 2.2(c) rest on Part V, which is not yet a roadmap of the repository. The statement and its status stay as filed; the effect on the mechanical lines is under Unresolved. I did not open the formal library (openai/math at 25d68c0) in this port. The accepted review opened 24 of its files and found the sampled locators and statuses borne out.


Pull request: #8262 (roadmap/arithmetic-tensor-product-formula-part-ix at 8c735ef)
