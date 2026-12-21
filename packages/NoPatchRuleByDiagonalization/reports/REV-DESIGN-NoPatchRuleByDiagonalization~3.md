<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41683#issuecomment-7925487528 -->
Review (codex) of 8ac6d3f

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources; no copied prose found. Largest share OAI26lib: all 16 target sections, versus OAI26's single manuscript-comparison section. Contents/module organization compared: independent, with reading → values → phases → diagonal dependencies.

**Research link:** OpenAI (2026), OAI26lib D/Final.lean and FF/NoPatch.lean, supplies the diagonal/no-patch input for tensor-price constructions. The README places its residue and dyadic forms on routes through PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula to divisor-class, rank and Tate–Shafarevich statements; that motivation is carried as filed.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance tests for this OpenAI formal development. Its Flavor, Soup, GrammarSocket, Final and NoPatch files carry the central notions and headlines. The field is mathematics, specifically combinatorics and circuit complexity; the foundation uses pinned finite types, multisets, rational linear algebra, ZMod and AddCircle.

1. **F01** (P2) The supplier citation omits the filed generality of exposed flows.

   An implementer following the design cannot recover the scalar flows or the arbitrary exposed lists specified in the filed text, §4(b), board issue 40685. Conventions, line 21 of `packages/NoPatchRuleByDiagonalization/design/README.md`, assigns flows and open lifts to PlanarPricesInPositiveCharacteristic §2.2; the supplier's “Flows and open lifts” paragraph, `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, line 145 at pull request 7654, defines only ℚ²-valued flows exposed on a list of distinct stubs. ArithmeticTensorPricesPartII §8.1, its “Patch rule” paragraph, likewise introduces its disk identity only for distinct stubs. The filed definition instead permits values in ℚ or ℚ² and any list of darts, with the disk identity and open-lift predicate defined for that list; distinct stubs are their intended applications, not a restriction on their definition. OAI26lib, D/Disk.lean, Flow, Disk and OpenLift (extraction lines 58–70), confirms that distinction: `boundary` is an unrestricted list, and Flow is defined for an additive commutative group. The design's 2.1, lines 147–159, and the corresponding target in `design/plan.json` do not supply the missing definition. This is a departure from the filed text even though the retained distinct-stub theorems are true.

   For a concrete witness, use one vertex with ports 0 and 1 paired and ports 2 and 3 fixed. The list [0,1] exposes nonstubs. The scalar assignment (1,−1,0,0) has vertex sum 0 and meets the reversal conditions outside the list. Its plane-valued version ((1,0),(−1,0),(0,0),(0,0)) has total area 0 and boundary area 0. Indeed every exposed plane flow has the form (a,−a,0,0), so this map is a disk and lifts openly along [0,1] under the filed definitions. The supplier's definition cannot be applied to this list. Restore in 2.1 the defining equations for ℚ- and ℚ²-valued flows on arbitrary dart lists, and the disk and open-lift predicates on such lists; record them in the plan and scope. Retain the supplier citation for the distinct-stub specialization and retain that hypothesis in 2.1(a). This restores the witness without changing any existing theorem or section number.

**Summary.** The previous blocking finding is repaired. One P2 finding remains: the design does not carry the filed definition of flows with rational or rational-plane values on arbitrary exposed dart lists, since its cited supplier defines only the distinct-stub, rational-plane case. The sampled statements, the diagonal assembly and the repaired examples pass the checks below. There is one small correction and no format notes.

## C01 — The companion Lean file is described as present although it is still prospective.

The substantive part of the previous C04 is repaired: Conventions, line 26, no longer commits the package to reproducing the suppliers' definitions. It still begins “The companion Lean file states”, although this design contains no `Suggested.lean`. Start the sentence “At the package stage, the companion Lean file will state …” and use “will name” for the missing-carrier explanations. No Lean file is requested at this stage.

## Verified sound

The review covers all 16 numbered design targets, including the 15 seeded targets, all 13 numbered filed sections, all 27 cross-roadmap prerequisites in the numbered sections' Needs lines, the plan's target statements and prerequisites, and both recorded sources. The untouched parts were compared with the previous review's computed rows; the sampled targets, repairs and newly identified scope distinction were checked afresh. No maintainer notes were supplied. No design, plan or manifest entry was changed.

**Previous review, finding by finding.**

| Previous remark | Repaired passage in the design | Verification and disposition |
|---|---|---|
| F01, second planar route | Downstream consumers, line 479: “does not use the reading modulo m and rests instead on ArithmeticTensorPricesPartII §8.1” | Repaired. PlanarPricesInPositiveCharacteristic §6.3, second route, uses ArithmeticTensorPricesPartII §§9.2(b) and 2.3(b). Its dependency chain is 9.2 → 9.1 → 8.4 → 8.3(a) → 8.2(c) → 8.1; the extra 9.0 prerequisite of 9.1 also depends on 8.4. Thus it still uses the dyadic diagonal inputs. The suppliers' Conventions and §6.3 expressly identify those inputs. |
| C01, duplicate residue API | 1.2, line 62: “whose API states (b)(i) below in that reading”; 3.1(b), line 213: “they are integers, as the API of that section states” | Repaired. Both statements occur in PlanarPricesInPositiveCharacteristic §2.1's API. The scope and supplier entries carry the same citation. |
| C02, zero legs | 3.2, line 252: “in the dyadic reading the rule with s = 0 allowed would be false”; “Modulo m the clause s > 0 is inherited, not forced” | Repaired. Negative dyadic values cannot be sums of positive powers of 2; modulo m, r copies of the empty piece give any residue r. Computed examples below. |
| C03, later parts | Conventions, line 25: “Parts II–X are planned as roadmaps of their own that continue this one” | Repaired. The same sentence grounds the classes and inputs in the earlier suppliers. The plan describes the later parts as filed/planned consumers. No Needs line depends on them. |
| C04, formal statements | Conventions, line 26: “each headline statement that is statable at the pins with a few simple definitions” | Partly repaired. The prohibited commitment to duplicate supplier definitions is gone; the nonexistent-file wording remains C01 above. |
| N01, opening sentence | Summary, line 3 now has a sentence for the two arithmetic goals and a second for their routes and the other named goals | Applied; the goals and their conditional status are unchanged. No further style request. |

The earlier repair patterns also remain repaired: 3.3's unique-realization example assumes a ≠ b and c ≠ d; 3.2 allows integer weights and imposes their bound through smallness; 3.3–3.4 permit arbitrary Δ until compression; 2.1 permits b = 0. The comparison of soups retains the explicit explanation for adjoining a zero-charge coordinate. The distinct-stub restriction found in this round is a separate, previously uncorrected instance of narrowing a filed carrier.

**Sources and locators.** OAI26lib was read at commit 25d68c0. In this report D and FF have the meanings fixed by the design's Conventions. Extraction line numbers below identify the cached text; source locators in the design itself remain filenames and declaration names. Formal source files have no printed theorem pages. No flagged-unverified locator was found in the design or plan.

| Target | Source text opened | Result |
|---|---|---|
| 1.1 | D/Flavor.lean, Flavor, cash, modulus, Expands, lines 15–47; D/Clip.lean, expands_prod, lines 304–336; D/GrammarExpand.lean, alternatives, lines 399–414 | Two readings; m ≥ 2; integer exponents; dyadic real equality versus residue equality with every exponent zero. Exactly the two explicit reading splits outside Flavor were found across the 76 D files. DSLRealize is readable in the cached committed GitHub page, closing the previous limitation. |
| 1.2 | D/Near.lean, Near, err, trans, trans_budget, sum, sum_budget, diag, lines 26–125 | Error domains, count bound, strict budget inequalities and modulus lower bound agree. The additional circle comparison uses the pinned declarations below. |
| 1.3 | D/Scale.lean, Scale and exists_large, lines 39–73 | A bundled B with equation B(i)=2^(iT) is equivalent to the design's defined B. The scale inequalities and construction agree. |
| 1.4 | D/DSL.lean, Makes, Codec, Easy, Fast and the standard codecs, lines 44–173; D/SoupFast.lean, Emissions and Emits, lines 61–74 | One derivation serves the entire set of output bits; integer digits may have separate derivations. Constants are free. Slot count, amount bound and max(4,w) agree. |
| 2.1 | D/Map.lean, Map, Env, Adj and Preconn, lines 28–81; D/Disk.lean, area, Flow, Disk, OpenLift, Limited and Panel, lines 45–84 | Panel includes b=0; the area and empty-map checks agree. The broader Flow/Disk/OpenLift domain is not carried by the cited supplier: R01. |
| 2.2 | D/Map.lean, Adj and Part; D/SeparatorSpec.lean, arcs and Sparse, lines 38–48; PlanarMaps §§1.1–1.2 and LaplacianSpectraAndSpanningTrees §11.3 | The section correctly labels its comparison as derived here, not as a source theorem. Distinct nonempty connected branch sets give the minor; ordered arcs count each edge twice. |
| 3.1 | D/Soup.lean, Soup, Valid, val, pinCounts, val_by_pin, Paired, Host and val_eq_one_add, lines 74–216; D/SoupFast.lean, FastData, lines 87–106 | Finite sums, exponent interval, reversed cable indexing and pin regrouping agree. The source's nonempty coordinate type is explicitly compared with the supplier's wider type. |
| 3.2 | D/PatchLocal.lean, LocalRule, Small, Matched and partition, lines 29–83; D/PatchSpec.lean, Piece, Bounds, CanExpand and PatchRule, lines 36–83 | Integer weights; positivity of s; K,M,L,H,w quantifier order; both width bounds; all boundary inputs; exponent window: agree. |
| 3.3 | D/GrammarSocket.lean, tab_involutive, InBal, Bal, Map.Match, bal_tab and Map.Match.unique, lines 149–257; D/GrammarKnit.lean, Knit and Kit, lines 34–52, 154–156; D/GrammarProject.lean, Deck and full, lines 312–338 | Balance is swap-invariance, not fixed-point-free matching. Keys and charge coordinates need not be finite. Heat is free data and is retained through the named “kit with heat”. |
| 3.4 | D/GrammarKnit.lean, Valid, Cfg, cost, Valid.nodup, CostGate and bundleValue; D/GrammarProject.lean, coeff, lines 436–437; D/GrammarSpec.lean, Slab, Tiny, Compression and HasCompression, lines 40–124 | Repeated slab indices are allowed; j ≤ 0; Δ is finite in compression; all record, key, charge, size and exponent bounds agree. |
| 3.5 | D/PhaseALoom.lean, Loom, Woven, Weavable, Inputs, Checks, Valid and val, lines 44–93 | The mark condition is multiset equality, not merely coverage. Charge, size and exponent bounds agree; finite validity and uniqueness of input follow as stated. |
| 4.1 | D/DiskSpec.lean, lines 22–57; D/SeparatorSpec.lean, lines 74–141; D/SeparatorGraded.lean, Budget, grades and Numeric, lines 24–49, 232–246; D/MesoSpec.lean, MesoScheme and HasMeso, lines 74–94 | All seven classes match the supplier. Numeric adds two amounts per operation. Meso key/test inputs use the specified codecs. Panel certificates require b>0. |
| 4.2 | D/Final.lean, PhaseA, lines 28–31; D/SoupFast.lean, PhaseB, lines 116–119; D/Host.lean, Fast and HostDiagonal, lines 64–73 | Thresholds precede scales and data in the phases; HD chooses the host at each scale before the soup and has no threshold. |
| 4.3 | D/HostSimulate.lean, Host.stepFlavor, lines 457–462; D/GrammarStep.lean, PatchImpliesCompression.stepFlavor, lines 709–717; D/PhaseA.lean, CompressionImpliesPhaseA.stepFlavor, lines 143–144; D/PhaseBOutput.lean, Recut.stepFlavor, lines 540–547 | I2 takes PC, OL, SR, CS; I3 takes SR, MS; I1 and I4 take no such class. Their conclusions and dependence on the reading agree. |
| 5.1 | D/Final.lean, diagonal_impossible, lines 37–47 | Exactly the max-threshold choice, F-before-A-before-B order and sum of two quarter-errors stated in the design. |
| 5.2 | FF/NoPatch.lean, no_patch, lines 23–35; D/Final.lean, NoCrossing.assemblyStep, lines 50–59; ExtendedRiemannHypothesis/Price/TensorHeight.lean, noCrossing, lines 41–48 | no_patch supplies the seven classes and four inputs for a reading parameter. The crossing assembly is dyadic and is left with its existing owner. |

For the proof-status claims in 4.1, the assembly declarations were also opened: D/DiskRouting.lean, HasOpenLift.assemblyStep and SparseGenus.assemblyStep (lines 388 and 838); D/SeparatorTree.lean, HasNames.assemblyStep (499); D/DiskPanel.lean, HasPanelCert.assemblyStep (305, with HasNames); D/SeparatorConstruction.lean, HasSeparator.assemblyStep (97–104); D/SeparatorNumeric.lean, Numeric.assemblyStep (32); D/SeparatorMeso.lean, HasMeso.assemblyStep (85, with Numeric). This verifies what the source text states, not a fresh build of that development.

OAI26 §16 begins on printed page 77, with the comparison described in the design continuing on page 78 (extraction lines 3578–3594). Its contents, printed page 6, give a different organization. CONTENTS.md at the cited commit does not list either of the two additional manuscript titles mentioned in the design. They are reported as absent, not used as sources.

**Adversarial computations.** Values were recomputed for the sample, headline statements and R01. Symbolic values below avoid constructing the enormous scales. A boundary case does not prove a general theorem: the source comparison and the stated derivation were checked separately.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights and multiplication | e=−1; a=1,b=−1 | ω_d(−1)=1/2, ω_m(−1)=0; dyadic 2·1/2=1; residue 0·0=0<ω_m(0)=1 | Correct distinction | None |
| 1.1 expansion, both directions | x=3; ((1,1),(0,1)); singleton (0,1); empty family | First sum 3 dyadically, forbidden exponent modulo 2; singleton sum 1≠3 but 1≡3 mod 2; empty sum 0, allowing exactly x=0 or m∣x respectively | Correct | None |
| 1.2 circle and negative errors | μ=3,x=13/5; ε=−1 | nearest multiple 3; distance 2/5≤2/5 but >3/10; absolute values ≥0>−1 | Correct | None |
| 1.2 repaired residue composition | μ=3; u=7,u′=1,u″=6/5 | first error 0 with z=2; second error 1/5; composite error abs(7−6/5−6)=1/5≤0+1/4 | Supplier API applies | None |
| 1.2 count and strict budgets | μ=4, two terms 1; μ=2, chain 0,1/2,1 | sum distance 2>1 at k=n=l=0; two half-errors sum to 1>1/2 when a=b=c=1; with a=b=c+1 sum is 2^(−c) | Hypotheses necessary in the displayed examples | None |
| 1.2 diagonal bound | μ=1,2,3; difference 1 | minima over integer z: 0,1,1 respectively; at μ=2,z=1 the absolute difference is 1 | Excluding m=1 is essential | None |
| 1.3 scales | f=10^5000,u=2f,T=2^(4f); T=f+1 | log₂(T^f)=4f²<T; for the second choice f log₂(f+1)>16000f>f+1 | First a scale, second not | None |
| 1.4 formats | M=0,1,5; integer −1; empty emissions | digit counts 0,0,3; image indicator on 000,…,111 is 1,1,1,1,1,0,0,0; −1 has all digits 1; zero slots sum to 0 at cost 0 | Correct; four-input minimum covers the 3-bit test | None |
| 1.4 monotonicity | widths 0→1; costs 0→1 | max(4,0)=max(4,1)=4; slot bound 0≤1; amount bounds 1≤2 | Correct | None |
| 2.1 area and boundary | square vectors in port order, order 0,2,1,3, reversed | vector sum (0,0); respective areas 2,0,−2 | Sign and ordering checked | None |
| 2.1 filed general boundary, R01 | one vertex, α=(0 1), stubs 2,3, exposed list [0,1] | scalar flow (1,−1,0,0), sum 0; plane total area 0=boundary area; both exposed darts are nonstubs | Filed/source definitions apply; supplier specialization does not | R01 |
| 2.1 empty map and panels | V=∅,b=0; one vertex with four stubs,b=0 or 1; V=∅,b=1 | empty areas 0=0 and arcs 0≤200k; one-vertex flows for b=0 and b=1 vanish, areas 0=0; empty map has 0 witnesses for required terminal 0 | Correct degeneracies | None |
| 2.2 combinatorial comparison | α=(0 1)(2 3) or (0 2)(1 3), σ=(0 1 2 3) | σα has cycles (0 2),(1),(3), or (0 3 2 1); Euler values 1−2+3=2 and 1−2+1=0 | Correct | None |
| 2.2 connectedness and limitation | empty map; second one-vertex map | empty port connectivity true versus triple condition 0≠0 false; interlaced flow area=2(x₁y₂−x₂y₁), giving 2 at x=(1,0),y=(0,1) and nonzero on any one-form kernel for a suitable y | Nonempty comparison hypothesis and non-limitation by 1 justified | None |
| 2.2 minors | path u–v–w, blocks {u,v},{w}; blocks {u,w},{v} | first gives 2 arcs,1 edge≤100(2+k); second has 0 paths inside {u,w} joining its two vertices | Correct | None |
| 3.1 regrouping and pin headline | cap 1, two rows (e,wt)=(0,1),(−1,−1), no charges; C=(3,−1) | c=(2,−1), including empty multiset; S_d=3/2,F_d=5/2=1+3/2; S_m=2,F_m=3=1+2 | Correct in both readings | None |
| 3.1 empty coordinates and cable reversal | add one coordinate with threshold/charges 0; reverse a cable twice | new inequality 0≤0; group charge-support contribution 0; reversal k↦n−1−k twice gives k; N L endpoint incidences give N L/2 cables, hence 2^(n N L/2) wirings | Values, sparsity and fastness preserved | None |
| 3.2 local weights and junk messages | one state of weight 2 or −1; width 0, boundary number 1 | closed values 2 or −1; 2 fails abs(wt)≤1 at every width, −1 passes at width 0; number 1≥2^0 matches no state, Z=0 | Correct | None |
| 3.2 repaired zero-leg check | Z=−1; dyadic; m=2,3,5 | zero-leg piece value 1; dyadic sum is 0 or positive, never −1; residue counts r=1,2,4 give r+1 divisible by m; r≤1 at w=0 for m=2 and r≤4 at w=1 for m=3,5 | Correct distinction | None |
| 3.2 residue exponent window | e=0, w>0, L,H>2M | (−L+M)w<0<Hw; exponent 0 lies in [−Lw,(H+M)w] | Narrow width 1000w applies | None |
| 3.3 socket headline and examples | sockets (01,10,22,33); (00,00,00,11); (01,10,22,22); unmatched 01 | numbers of realizing involutions: 1,4,2,0. First involution (0 1), fixing 2,3; second identity plus the three transpositions on {0,1,2} | Both directions and uniqueness condition tested | None |
| 3.3 full kit | paired socket ((k,h),(k′,h′)) | reversal ((k′,h′),(k,h)); projections (k′,k) and (h′,h) | Underlying assembly and message matching preserved | None |
| 3.4 finite configurations | repeated record at two vertices of a proposed configuration | sockets at the two port-0 darts are equal; injectivity would require two vertices equal. Thus multiplicity≤1 and at most 2^k configurations for k records | Correct | None |
| 3.4 empty bundle and coefficients | r=0,j=0; accepted c(τ)=1,j=−1,−2 | empty product 1, bundle κ(0,0)∈{0,1}; distance from 1 to 0 is 1>2^(−N B(z) B(1)); coefficients at j=−1 are 1,1 and at j=−2 are 1/2,0 | Nonnegative limits and reading distinction follow | None |
| 3.4 slab and infinite Δ | one vertex, two states with (bit,wt)=(0,1),(1,−1); Δ=ℕ and empty records | slab values 1,−1; empty-record kit has 0 configurations and bundle 0; gate τ=0,g=l=0 exists on ℕ | Correct; no finite-Δ restriction needed for a kit | None |
| 3.5 looms | no marked labels; empty multiset; all labels (p,β) marked, test true, charges/exponents 0 and weights 1 | first two have 0 marked labels<N and 0 valid configurations; last has exactly 1 valid multiset for each input, N marks and value 1 | Coverage, finiteness and input uniqueness tested | None |
| 4.1 OL, SR, NS, PC | one stubbed vertex; three-vertex path; empty map; b=0 certificate on a nonempty panel | square lift area 2=2; path partition gives 2≤400 arcs; empty map has 1 passing labeling; b=0 panel forces both 1 and 0 passing labelings if PC were extended | Clauses and PC positivity consistent | None |
| 4.1 CS, GA, MS | a=0,1; constant amounts x=y=2^4096; stated mesoscopic fuel | K(0)=1,K(1)=9·1025^32768; x+y=2^4097≤2^(4096^32); f(n)^32=2^(10^24·32^(n+1)·T)=f(n+1), f(0)≥4096 | Correct; construction's exponential K recorded | None |
| 4.2 fastness versus smallness | the two type caps, zero-row soup with cap set to type-A limit | cap ratio B(10^20+10^899)>1; sparse counts 0; type-A cap inequality true, type-B false; B(1000)≤B(30000), B(10^200)≤B(10^600) | Fastness implication does not imply smallness implication | None |
| 4.3 supplier inputs and class hypotheses | any input P supplied without hypotheses, compared with H⇒P | for P=true, H=false or true, H⇒P=true in both cases; with H=true, H⇒P and P have equal truth values | Forward comparison and converse after supplied classes are correct | None |
| 5.1 diagonal headline | T≥max(T_A,T_B), μ=2 or 3 | total error 1/4+1/4=1/2; minimum abs(1−μz)=1; would require 1≤1/2 | Correct contradiction; host fixed before both soups | None |
| 5.2 every-reading headline | dyadic; m=2,3 | supplied implications send PR=true to CP=true, PA=true, PB=true while HD=true; preceding bound becomes 1≤1/2 in all cases | PR=false follows from the named supplied inputs | None |
| Repaired second-route sentence | PlanarPricesInPositiveCharacteristic §6.3's dyadic route | dependency reachability to ArithmeticTensorPricesPartII §8.1: yes; use of residue inputs §2.4 on that route: no | Repaired sentence true | None |

**Pinned declarations and object search.** The plan's pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Opened:

| Declaration | File and line at the pin | Relevant content |
|---|---|---|
| AddCircle normed structure; AddCircle.norm_eq | `Mathlib/Analysis/Normed/Group/AddCircle.lean`, 45, 70 | Normed additive quotient; norm is abs(x−round(p⁻¹x)p), including p=0. The design uses positive p=μ≥2. |
| round_le | `Mathlib/Algebra/Order/Round.lean`, 160 | Rounded integer minimizes distance among integers. |
| norm_add_le | `Mathlib/Analysis/Normed/Group/Basic.lean`, 101–103 | Generated additive triangle inequality for a normed group. |
| Nat.clog | `Mathlib/Data/Nat/Log.lean`, 336 | Upper logarithm; returns 0 at n=0,1. |
| Int.testBit | `Batteries/Data/Int.lean`, 19–21 | Negative successor complements the natural-number bits; −1 therefore has every bit true. |
| ZMod | `Mathlib/Data/ZMod/Defs.lean`, 138–140 | ZMod 0 is ℤ; positive n uses Fin n. Here m≥2 avoids the zero case. |
| Multiset | `Mathlib/Data/Multiset/Defs.lean`, 69 | Lists modulo permutation, allowing multiplicity. |
| finprod and generated finsum | `Mathlib/Algebra/BigOperators/Finprod.lean`, 98–103 | Finite-support operations, otherwise 1/0; the roadmap supplies finiteness for its uses. |
| LinearMap | `Mathlib/Algebra/Module/LinearMap/Defs.lean`, 84–86 | Bundled semilinear map, specialized to ℚ-linear maps here. |
| Filter.atTop | `Mathlib/Order/Filter/AtTopBot/Defs.lean`, 43–44 | Intersection of principal upper-set filters. |
| TauCeti.PermutationTriple.IsConnected | `TauCeti/Combinatorics/PermutationTriple/Basic.lean`, 450–451 | Nonzero number of darts and transitivity; does not accept the empty triple. |

Object searches in both pins found no competing host/soup, four-port patch-rule, kit/bundle or loom construction. The hits for HasSeparator in `Mathlib/CategoryTheory/Generator/Basic.lean` concern categorical generators, and local-rule hits in `Mathlib/Data/Finset/Empty.lean` concern proof search. These are unrelated objects. Every backticked identifier attributed in the README is a library name or filename; no undeclared own Lean identifier is asserted.

**Supplier and overlap audit.** The four supplier roadmaps were opened now: ArithmeticTensorPricesPartII at pull request 6991, PlanarPricesInPositiveCharacteristic at pull request 7654, and PlanarMaps and LaplacianSpectraAndSpanningTrees on main. Table locators are the suppliers' repository-relative READMEs. Their content, not the resolver's result, is the evidence. The two open suppliers add new roadmaps; they are not dependencies on revisions of existing main roadmaps.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Scales; route step 2 already uses arbitrarily large ones. |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Derivability, presentations and fastness; the design supplies easy/emitted terminology. |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes for retained theorems | Port maps and distinct-stub area identity; not the full filed domain, R01. |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | Yes | Yes for retained theorems | Flows/open lifts on distinct stubs, limited/sparse maps; b≥1 panels. General flows are missing, R01. |
| 2.2 | PlanarMaps §1.1 | Yes | Yes | Finite darts, fixed-point-free α, rotation σ, cells and face convention; lines 204–229. |
| 2.2 | PlanarMaps §1.2 | Yes | Yes | Connectedness inherited from permutation triples; lines 264–275. |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | Yes | Yes | Connected nonempty disjoint branch sets; lines 978–982. |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | Yes | Yes | Connected partitions, arcs, sparsity and the two one-vertex examples. |
| 3.1 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Hosts, soups, wiring, validity, smallness and fastness; zero-coordinate comparison explicit. |
| 3.1 | PlanarPricesInPositiveCharacteristic §2.1 | Yes | Yes | Residue values and integrality, first API bullet. |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Small rules, patches, quantifiers and bounds. Wider integer weights coincide after smallness. |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.1 | Yes | Yes | Residue expansion, clause (v). |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Disk pieces, and masks in (f) for out-of-width leg values. |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Finite-Δ kits, configurations and assembly; new sockets/decks and arbitrary Δ explicitly distinguished. |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Gates, slabs and compression bounds. |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | Yes | Yes | Clause (iii), residue bundle coefficients and left side. |
| 3.5 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Scales, processors and inherited underlying formats. |
| 3.5 | PlanarPricesInPositiveCharacteristic §2.2 | Yes | Yes | Environments and local tests. |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Underlying maps and scale. |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | Yes | Yes | Clauses (a)–(g) supply all seven classes. |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | (a),(d),(e), with the same dyadic quantifiers. |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.4 | Yes | Yes | (a_m),(d_m),(e_m). |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | (a),(c),(d),(e) are inputs without the additional class hypotheses. |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | Yes | Yes | Class hypotheses discharged in the converse. |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | Yes | Yes | Residue versions of the four inputs. |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Dyadic inputs; (b) and route step 1 give the crossing consequence. |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | Yes | Yes | Failure modulo every m≥2. |

The additional prose citations resolve as well: 1.1's PlanarPricesInPositiveCharacteristic Layer 3 owns exact resolutions; 1.2's two nearness specializations are ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.1; the latter's API supplies the repaired composition claim. Conventions, Scope and supplier lists repeat those resolved references. No later Part is a prerequisite. No supplier addition or gap is declared.

The current main tree has no NoPatchRuleByDiagonalization roadmap to preserve or re-plan. The board-package index lists no additional package head to inspect. The overlap data reports no conflicting head, dropped cited id, revision-only citation or second copy; inspection of the named supplier sections agrees. Searches by objects across the open roadmaps and main locate the dyadic constructions in ArithmeticTensorPricesPartII and their residue specialization in PlanarPricesInPositiveCharacteristic, both already cited. RankGapsOnThickCrosses §2.9 uses “loom” for a product of twisted bundle classes, a different object from a multiset of port-map labels.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation, RankGapsOnThickCrosses and ArithmeticTensorPrices (main and the open revision's scope). Dyadic formats and inputs belong to ArithmeticTensorPricesPartII §8.1; residue formats/inputs/failure and the seven port-map classes belong to PlanarPricesInPositiveCharacteristic §§2.1–2.5; the two-error crossing rule belongs to ArithmeticTensorPrices §5.1 and is not owned here. This design owns the common reading parameter, widened carriers, sockets/decks, port-label looms and pin/diagonal assembly. RankTestsAndBlockApproximation's repertoire-nearness and RankGapsOnThickCrosses's twisted-class looms share no construction with this design.

**Mechanical dependency checks.** Both requested commands completed successfully. Their outputs were:

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 252 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 16 targets have Needs lines, and the plan matches those dependencies. No upward/cyclic supply, invented supplier gap, machine path, copied source passage or computational procedure was found in the design. The bit-language section defines a mathematical circuit-complexity predicate; it does not prescribe an executable algorithm. The five layers are organized around the assembly: 1.1/1.2 before values; 2.1 before kits; 3.3 before 3.4; values before 4.2/4.3; phases before 5.1. Nothing asks suppliers to consume this later roadmap.

**Headline statements and downstream use.** The Summary names four groups: diagonal and conditional failure (5.1), every-reading failure (5.2), pin regrouping (3.1(a)), and socket realization/uniqueness (3.3(a)). This is a design, with no `Suggested.lean`. Elaboration: **not available (this lane does not elaborate)**. Thus there are no sorried declarations to probe for padding, no import/binder comparison to run, and no elaboration warnings to report. The socket headline can be stated using finite types, ordered pairs, multisets and involutions with simple definitions. The host/soup headlines require the substantial scale, circuit, soup and host carriers absent from the pins; an abstract theorem on arbitrary propositions or bare coefficient sequences would not replace them. The package must make that distinction as Conventions intends. No metadata file is delivered at this design stage.

Downstream use: conditional failure (filed §12(a), design 5.1(b)), 6 clauses: reading → 1.1; patch rule → 3.2; compression → 3.4; five class hypotheses → 4.1 and PlanarPricesInPositiveCharacteristic §2.2; four implications → 4.3; common sufficiently large scale and contradiction → 1.3, 4.2, 1.2(b)(i),(iv).

Downstream use: failure in every reading (filed §12(b), design 5.2), 4 clauses: dyadic or m≥2 → 1.1; dyadic inputs → ArithmeticTensorPricesPartII §8.1(a),(c),(d),(e), via 4.3(a); residue input/failure → PlanarPricesInPositiveCharacteristic §§2.4–2.5, via 3.2; conditional assembly with its filed status → 5.1 and Conventions.

Downstream use: socket headline (filed §7(a), design 3.3(a)), 5 clauses: finite placement and four ports → 2.1 and the inherited port map; keys and sockets → 3.3; multiset balance → 3.3; realizing involution and existence iff balance → 3.3(a)(i); injective socket labeling and uniqueness → 3.3(a)(ii). Empty placement gives one empty map; the four-dart examples distinguish existence from uniqueness.

**Filed text comparison.** The table refers throughout to the filed text, board issue 40685, by its numbered sections. Its old PlanarPricesInPositiveCharacteristic §1(a), §1(b), §1(c), §2 and §3 content is now in that same roadmap's §§2.1, 2.4, 2.5, Layer 3 and subsequent planar-price layers; no citation was diverted to a different owner.

| Filed section | Design location | Status |
|---|---|---|
| §1, readings, nearness and places where readings act | 1.1–1.2 | Reworded; residue API additionally cited to its existing owner. |
| §2, scales | 1.3 | Definition cited: ArithmeticTensorPricesPartII §8.1; existence and route retained. |
| §3, bit language | 1.4 | Derivability/presentations cited to ArithmeticTensorPricesPartII §8.1; easy functions, emissions and standard presentations retained. |
| §4, port maps and flows | Layer 2 | Partly cited; general exposed-flow/disk/open-lift definitions NOT CARRIED, R01. Panels include b=0, retaining the earlier repair. |
| §5, soups and hosts | 3.1 | Data cited to ArithmeticTensorPricesPartII §8.1; the filed zero-coordinate comparison and values/pin formula retained. |
| §6, local rules and patch rule | 3.2 | Reworded; unrestricted integer weights retained following the earlier repair; patch rule unchanged. |
| §7, sockets, kits, decks, slabs and compression | 3.3–3.4 | Reworded; arbitrary Δ retained following the earlier repair. Heat carried as kit-with-heat and through decks/full kits. |
| §8, looms | 3.5 | Reworded; all bounds and multiset mark condition retained. |
| §9, OL/SR/NS/PC | 4.1 | Cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d), preserving named-statement status and routes. |
| §10, CS/GA/MS | 4.1 | Cited: PlanarPricesInPositiveCharacteristic §2.2(e)–(g), including the exact arithmetic operations and codecs. |
| §11, phases and four inputs | 4.2–4.3 | Reworded; quantifier order and class hypotheses retained; source proof status stated. |
| §12, conditional and assembled failures | 5.1–5.2 | Reworded; the filed conditional status of the route and the source's assembled theorem both retained. |
| §13, manuscripts | Scope and References | Moved and reworded; OAI26 is comparison only. |

Filed text: 13 sections compared; departures: R01.

**Source independence and scope.** The 15 sampled passages were compared with their source definitions/statements, plus five further passages: the 1.2 rounding route, 2.1's area/order discussion, 3.3's realization route, 4.3's assembly/class explanation, and the manuscript comparison in Scope. No copied prose or borrowed table/figure was found; shared formulas and forced mathematical terminology were distinguished from source expression. The most-used source is the formal library rather than a book: its module organization was compared with the design's five layers. Multiple modules are regrouped into each layer, and the dependency lines force the stated progression. The separate manuscript's contents also do not map onto those layers. The source is openly hosted in its publisher's repository, at the version the manifest identifies; no further source was fetched or manifest entry altered.

Source independence: 20 passages compared with 2 sources; no copied prose found. Largest share OAI26lib: all 16 target sections, versus OAI26's single manuscript-comparison section. Contents/module organization compared: independent, with reading → values → phases → diagonal dependencies.

Research link: OpenAI (2026), OAI26lib D/Final.lean and FF/NoPatch.lean, supplies the diagonal/no-patch input for tensor-price constructions. The README places its residue and dyadic forms on routes through PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula to divisor-class, rank and Tate–Shafarevich statements; that motivation is carried as filed.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance tests for this OpenAI formal development. Its Flavor, Soup, GrammarSocket, Final and NoPatch files carry the central notions and headlines. The field is mathematics, specifically combinatorics and circuit complexity; the foundation uses pinned finite types, multisets, rational linear algebra, ZMod and AddCircle.

## Beyond the filed text

The design adds the elementary weight API and negative controls; monotonicity of the bit formats; boundary-sum and comparison proofs; expanded area, socket, rule and gate examples; finiteness of configurations and loom values; uniqueness of a loom's input; 4.2(b)'s pin-form consequence; the explicit supplier comparisons in 4.3; and 5.1(a) as a separate diagonal theorem. The latest repair adds the zero-leg residue calculation, clarifies planned Parts and cites the residue API and corrected second route. These additions were reviewed above; none adds an unsupported theorem.

## Not verifiable

- Lean elaboration, one-tactic padding probes and elaborated binder checks: not available in this design lane, and no `Suggested.lean` exists.
- The external formal development was read as source text, not rebuilt. Its stated closed proofs and hypotheses were inspected; this review makes no independent kernel-validation claim about that repository.
- The complete arithmetic chains beyond the named immediate suppliers were not re-proved or audited end to end. The Summary retains the filed motivation and its stated conditional status.
- The originating operator's identity was not supplied; no personal-authorship match is inferred. The explicit maintainer decision covers the OpenAI-developed notions reviewed here.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring (no printed page): the source says its block-size bound K is polynomial in the shrink parameter; it should describe the supplied bound as exponential, 1025^(32768a)·(8a + 1), as D/SeparatorConstruction.lean, HasSeparator.assemblyStep gives; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8ac6d3f20f535804657e191d3f1b85090d21863c", "job": "REV-DESIGN-NoPatchRuleByDiagonalization~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
