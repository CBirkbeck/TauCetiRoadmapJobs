<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42239#issuecomment-7939385711 -->
Review (codex) of abdc44e

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, OAI26lib, across its named files; no non-mathematical prose copying found. Largest share OAI26lib, 42 of 43 Locator lines; §7.4 gives its own derivation. Contents compared with the formal modules and their section headings: independently grouped mathematical layers, with the substantive order explained by the cited dependencies.

**Research link:** The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in compression for the diagonal no-patch argument. The README connects that argument through planar tensor prices to divisor classes and function-field BSD, and through its dyadic route to zeros, rank and Ш. This records the stated research chain, not independent certification of its end results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

1. **F01** (P2) The overview includes empty objects in claims that require nonempty assemblies.

   The overview gives stronger claims than the definitions and §1.3, so a reader cannot apply its existence claim as written. In `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`, the Summary, line 5, describes kits by saying their “assemblies with at most one root are panels”; the Layer 1 introduction, line 140, says “a balanced multiset with at most one root is a configuration at exactly one input.” Take the one-record kit of §1.1, with b = 1, and its empty multiset. Its socket multiset and its reverse are both empty, and its root count is 0 ≤ 1. Nevertheless it has zero configurations at either input, since a configuration requires one root. Its empty realisation also has zero vertices carrying terminal 0, whereas a panel requires exactly one. Section 1.3's own negative control, line 188, already excludes this example. OAI26lib, D/GrammarKnit.lean, `Knit.sound` (lines 44–47) requires a nonempty vertex type, and `existsUnique_valid` (lines 136–149) requires m ≠ 0.

   Insert “nonempty” before “assemblies” in the Summary and “nonzero” before “balanced multiset” in the Layer 1 introduction. These two edits exclude the empty witness; the singleton {r} still has one root and exactly the input x = 1, as §1.1 computes. The statement of §1.3, the corresponding plan target and the scope list already have the correct hypothesis and need no change. This is one repeated missing-hypothesis issue in commentary, not a defect in the theorem of §1.3.

**Summary.** Both previous findings and the previous small correction are repaired. One P2 finding remains: two overview sentences omit the nonempty hypothesis and consequently include the empty assembly or multiset. The fifteen sampled targets were checked against the formal source or, for the original partition identity, its stated derivation; both dependency checks pass. There are no small corrections or format notes.

## Verified sound

Read the design's 14 layers and 43 numbered targets, their routes and 52 Checks, and compared the plan's statements and hypotheses. No maintainer review notes were supplied. The previous adversarial table's rows with explicit values were used for unchanged material; the repaired passages, the new seeded sample, the headlines and the surrounding overview were checked again. The fresh computations below include the defect in R01. Random-trial provenance is excluded from the verification claim below.

The previous findings were checked individually:

| Previous remark | Status | Repaired passage and verification |
|---|---|---|
| F01, the recoding example's claimed sharpness | repaired | §3.2, line 320: “The bound is one of the injective construction, not of the matching pattern”. The sentence now explicitly gives the two-key encoding (0,1) at all four ports. Both encodings have 0 matching ordered pairs out of 16; the injective one uses 8 keys and the other 2. The Layer 3 Examples, line 343, and plan test `injective_code_8P` agree. |
| F02, infinite-family gluing outside the finite-map carrier | repaired | §0.3, line 86: “a port map on a set S, finite or not: an involution of the darts S × {0, 1, 2, 3}”; connectivity is explicitly by finite chains. Line 92 says it is a supplier port map “when I is finite”. Sections 5.3(i) and 10.2(a)–(b) now use that carrier; 0.3(c), 5.3(ii) and 10.2(c) retain finiteness. The plan agrees. |
| C01, “onto” suggesting surjectivity | repaired | §4.1(a), line 359: “a projection of the unweighted kit of L⁺ to that of L”. The Layer 4 opening, scope list and plan agree. With no states at the sole record, the full kit has 0 records and the deck 1; the projection exists and is not surjective. |

The repaired patterns were searched throughout the README and plan. No remaining matching-pattern sharpness claim was found. Every use of an infinite glued family names the enlarged carrier; statements involving its finite multiset or total area retain finiteness. The remaining uses of “onto” describe actual bijections or the explicitly surjective two-state example. The new infinite-family definition agrees with OAI26lib, D/Map.lean, `Map`, `Reach`, `Preconn` (lines 35–37, 77–81), and D/DiskWindow.lean, `glue`, `glue_preconn_iff` (lines 103–131).

All source files below were read from the cached author-repository text at commit 25d68c0, under the existing OAI26lib manifest key. These are formal source files with declaration locators, not numbered theorems on printed pages. No additional source fetch or manifest change was needed. No locator was marked unverified; §7.4 expressly identifies itself as an original statement.

| Sampled target | Source declarations opened, with extraction lines | Result of the comparison |
|---|---|---|
| 0.4 Substitution keeps panels | D/DiskWindow.lean, `Subs` 45–51, `Subs.pull` 72–85, `Subs.exists_iff`, `Subs.unique` 87–98, `glue_subs` 189–221 | Finite family, same b and port counts, unchanged terminal windows, open lift of old and disk of new all retained. The direction of substitution agrees. |
| 1.2 A panel has one root | D/GrammarKnit.lean, `roots_eq_of_panel` 130–134; `Knit.pos` 43 | Positive b provides terminal 0. Counting its unique vertex gives precisely one root. |
| 1.3 Balanced multisets with at most one root | D/GrammarKnit.lean, `existsUnique_valid` 136–149 | Balance, root count ≤ 1 and nonzero multiset all present in the numbered theorem. The introduction loses the last premise: R01. |
| 2.1 Projections of unweighted kits | D/GrammarProject.lean, `Knit.Proj` 39–47 | Same b and charge domain; terminal, bit, charge, heat and reversal compatibility retained. No injectivity or surjectivity field. |
| 2.4 The unique-lift criterion | D/GrammarProject.lean, `equiv_fiber` 97–125, `bijective_cfg` 127–140 | One fixed x; every finite realisation of every configuration below; unique realised lift of that assignment. Quantifier order agrees. |
| 3.2 Matching patterns and recoding | D/GrammarProject.lean, `code_one`, `code_two` 175–217, `SameMatches`, `Socket.recode`, `match_iff` 219–255 | Source gives the four-port form. Its finite-range encodings also give the arbitrary-slot form with bounds 2#D + 2#D_P and 2#D_P. Corrected example no longer claims optimality of the matching bound. |
| 4.1 The full kit over its deck | D/GrammarProject.lean, `Socket.pair`, `pair_swap`, `Deck`, `full`, `proj`, `match_full` 302–356 | Paired keys and state messages agree; matching includes self-partners. Cheap weights are supplied by the inherited definition of a deck. |
| 4.3 Bundle values regrouped over structural configurations | D/GrammarProject.lean, `Grammar.sum_pi_fiber` 422–434, `CostGate.coeff`, `Deck.bundle_eq` 436–455 | Source proves the bundle specialisation. The stated arbitrary commutative-ring functional follows by the same finite fibre regrouping, using the cited Mathlib product-of-sums identity. |
| 5.2 Counting a socket | D/GrammarZipper.lean, `sockets_count`, `Bal.count_eq` 63–83 | Uniqueness is among all record–port pairs, including other ports of the same record. Both uniqueness assumptions in the consequence are retained. |
| 7.4 Factorisation along any partition | Own derivation; D/GrammarZipper.lean, `factor` 434–453 is the related window case | Finite vertex and block sets, arbitrary fibres, adequate finite message set, and reversal at crossing partners suffice. Reindexing finite state choices by their crossing messages proves both sides equal. No claim of a general source theorem was made. |
| 8.2 Counting lists and multisets | D/GrammarZipper.lean, `finite_card_list`, `finite_card_soup`, `card_lists`, `card_soups` 599–667 | Cardinal bounds and injection hypotheses agree. The latter two source conclusions use `Nat.card`; their explicit injections into finite bounded lists also prove the roadmap's finiteness clause. |
| 9.3 Bounds for descriptors | D/GrammarReplace.lean, `Desc.card`, `small`, `k_le`, `size_pos`, `terms_zero`, `k_pos`, `card_desc` and finite instance 118–142 | Nonempty windows, distinct ports and cap bound supply all inequalities. The count is of multisets admitting layouts, not of chosen layouts. |
| 11.1 Exhibits and their existence | D/GrammarReplace.lean, `Exhibit`, `exhibit` 357–372 | Family finite, flattening equation and fitting involution agree. Source existence assumes `HasOpenLift`; 11.1(a) keeps it. The additional unconditional form cites PlanarPricesInPositiveCharacteristic §2.2(a). |
| 12.1 Alternatives and catalogs | D/GrammarReplace.lean, `Alt`, its statistics, `Catalog`, `J`, `Tag`, `win` 463–499 | Substitution, equality of observations, heat, cheap rules, exponent and charges retained. Labels 1 through n merely relabel `Fin n`. |
| 12.3 The expanded deck is a deck | D/GrammarReplace.lean, `bal_after` through `valid_after` 520–609 | All equivalences and both inverse identities agree. Assembly uses an exhibit constructed from the given tag multiset, not the class-dependent existence theorem; no OL hypothesis is required. |

Adversarial computations use r for the one-record kit of §1.1. A second test kit has two records R and S, only R at terminal 0 with bit 1. Their four sockets are respectively ((0,0),(7,8),(2,2),(3,3)) and ((8,7),(4,4),(5,5),(6,6)); all eight sockets are distinct. Balance forces equal multiplicities of R and S. The only nonempty assembly with at most one root is one of each, with R's port 1 paired to S's port 0 and all other darts stubs. It is a panel: the unexposed stubs vanish, S's vertex sum kills the crossing flow and R's sum kills the terminal flow. Give the records separate part names, matching peers, rate 1 and cap 1. Its two singleton descriptors each have one port, giving a nontrivial instance of the exhibit bound. Heats 1 and 2 and charges 3 and 5 are used where statistics are evaluated.

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| Summary and Layer 1 introduction; 1.3 | Empty multiset of r, b = 1 | Socket counts 0 = reversed counts 0; roots 0 ≤ 1; valid-input count 0, asserted count 1; terminal-0 vertices 0, panel requirement 1 | R01: add nonempty/nonzero in the overview |
| 0.3(a)–(b), repaired carrier | Empty I; singleton with no ports; I = ℕ with singleton no-port windows | Empty connectivity true = true; singleton true = true; ℕ connectivity false = false, since 0 and 1 are unjoined; vertex cardinalities 0, 1, ℵ₀ | Pass; only last case is outside finite supplier maps |
| 0.3(b), infinite connected case | I = ℤ, two ports per singleton, pairing right port i with left port i+1 | Path from i to j has length abs(i−j) in both graphs; both connectedness predicates true | Pass |
| 0.4 | Its three-port old/new window example, a=(1,0), b=(0,1), c=(−1,−1) | Old total 1+(−1)=0, terminal area 0; inadmissible replacement total 1+1=2 versus 0 | Open-lift premise excludes the failing replacement |
| 1.2–1.3 | {r}; empty; {r,r} | Root counts 1,0,2; {r} has exactly one input (1); empty has none; {r,r} exceeds the ≤1 premise | Numbered statements pass |
| 2.1 | Compatible identity; incompatible map in its Check | Identity keeps every reversal; U ports 1,2 match, image sockets (1,1),(2,2) do not: true versus false | Compatibility discriminates |
| 2.4 | Full kit with zero, one, two all-zero-message states | Realised-lift counts 0,1,2 = configuration-fibre counts 0,1,2; bijection only in middle case | Pass |
| 3.1 | Identity refinement; two lifts each weight 1, g=1 | Identity sums 1=1; non-refinement gives 2 versus 1 | Bijectivity needed |
| 3.2 | Four disjoint off-diagonal sockets; all four replaced by (0,1); empty slots | Matching pairs 0=0 out of 16; key counts 8 versus 2; injective codes max 7<8; empty has 0 keys and no bound obligation | Previous F01 repaired |
| 4.1 | No local states; state with a non-self-reverse message at a stub | Record cardinalities upstairs/downstairs 0/1; malformed stub message gives false paired-socket matching = false message matching | Projection need not be onto; stub condition kept |
| 4.2 | Two matching states with weights 1,−1; one invalid stub state | Aggregate 1−1=0=closed sum; removing an invalid state leaves aggregate 1=closed sum, versus 2 if matching is ignored | Pass |
| 4.3 | Cancellation deck, g=1; empty family with g(0)=7 | 1+(−1)=0=w(c); empty sum over its sole empty family is 7=7 | Pass |
| 5.2 | Unique reverse sockets (7,8),(8,7), m=2R+2S; duplicate-slot negative control | Unique socket counts 2=record counts 2 on each side; two slots and two copies give 4 versus 2 | Unique-slot premise needed |
| 5.3(i), repaired carrier | Infinite family, all sockets self-reverse; one non-self-reverse socket at a non-port stub | First global and local matching true=true; modified family false=false | No finite multiset asserted for infinite family |
| 6.1–6.2 | One connected two-vertex window with no ports; multiplicities ≤2 | Balanced multiplicities (0,0),(1,1),(2,2); recovered type multiplicities 0,1,2; flattening returns the same pair. Disconnected all-stub control admits (1,0) | Connectivity needed; zipper passes |
| 7.1 | One fixed port and one two-port orbit, l=1 | 2×4=8=2³ boundaries, ≤2⁶=64; no ports gives 1=2⁰ | Pass |
| 7.2, 7.3 | Two singleton windows joined at one port; left messages/weights ((0,1),1),((1,0),−1); right ((1,0),1),((0,1),1),((1,0),1); l=2; others (0,0) | Closed sum 2−1=1; 16 boundary choices, contributions 2 at (0,1), −1 at (1,0), 0 at the other 14: sum 1. Omitting swap instead gives −1 | Pass with width 2, which permits all three states |
| 7.4 | Same local rules, separate blocks; one block; empty V; insufficient-message Check | Separate blocks 1=1; one block one empty boundary contributes 1=1; empty 1=1. Check with message (1,1) and M={(0,0)} gives 1 versus 0 | General partition formula passes; containment needed |
| 8.2(i) | Alphabet 2, n=2; all 42 pairs 0≤a≤5, 0≤n≤6 | Lists 7≤9, multisets 6≤9; empty alphabet count 1=1. All 42 bounds hold; list equality exactly n≤1 or a=0 | Pass |
| 8.2(ii)–(iii) | Two singleton alphabets, total size ≤1; empty index set | Families 3≤3³=27; empty index set has 1 family≤(m+2)^n | Pass |
| 9.3 | Two-record test deck, cap 1; cap 0 | Two descriptors, each size 1 and ports 1≤4; count 2≤3¹. At cap 0: 0 descriptors≤1 | Pass |
| 10.2(b)–(c), repaired carrier | Infinite copies of r's singleton descriptor; finite n copies | Infinite glued matching true=true dartwise; no finite multiset asserted. Finite union has n records = sum of n singleton descriptors | Pass |
| 10.3 | Configuration R+S; same part repeated | Only descriptor multiset {d_R,d_S} flattens to R+S; repeating d_R gives 2R, whose reverse crossing counts are 2 versus 0 | Uniqueness passes |
| 11.1–11.3 | Two-record test deck, separate singleton parts | Descriptor sum R+S=c; one fitting port transposition; size sum 2=2, terminal sum 1=b, mass sum 2+4=6, charge 3+5=8; rate×ports 1×2=2≤2 | Pass, nontrivial sharp port bound |
| 11.4 | Same deck with the local rules above, width 2 | Aggregate 1=boundary sum 2−1; boundary count 16≤2⁸=256 | Pass |
| 12.1 | Alternative of {r}, heat 1, exponent 7, bit 1; bit 0 | Observations {(0,1)}={(0,1)}; size 1; mass at q=2 is 2; bit 0 gives {(0,0)}≠{(0,1)} | Observation condition discriminates |
| 12.3 | Singleton descriptor with two alternative tags; 0,1,2 tags | old and new root counts 0=0,1=1,2=2; configuration iff count 1; τ(new(p)) has exactly the original tag counts | Assembly and equivalences pass |
| 13.1–13.2 | Two descriptors with 2 and 3 alternatives, unchanged singleton windows; zero alternatives at one part | 2×3=6 choices=6 distinct configurations over c; zero alternatives gives 0=0. Each selected expansion has size 2, mass 6 and charge 8, equal to the corresponding sums | Pass |

The unchanged exhaustive two-vertex zipper and small-involution counts are supported by round 1's computed rows: 664 connected maps, 32,920 socket cases and 59,976 balanced multisets, and 132 involution/width cases. Those enumerations were not rerun in this round; the fresh zipper and boundary witnesses above supplement them.

At the pins, opened the following declarations and their types/bodies:

| Declaration | Pinned file and line | Relevant content |
|---|---|---|
| `Multiset.map_univ_coe` | `Mathlib/Data/Multiset/Fintype.lean:194` | The image of the occurrence-indexed finite type is the original multiset, including repeated elements. |
| `Multiset.count_map` | `Mathlib/Data/Multiset/Filter.lean:328` | Counts the filtered preimage multiset. |
| `Multiset.nodup_map_iff_inj_on` | `Mathlib/Data/Multiset/MapFold.lean:456` | Requires the original multiset to be nodup; univ supplies it. |
| `Equiv.ofFiberEquiv` | `Mathlib/Logic/Equiv/Basic.lean:195` | Assembles fibre equivalences into a domain equivalence. |
| `Equiv.sigmaFiberEquiv` | `Mathlib/Logic/Equiv/Sum.lean:236` | Sigma of fibres is equivalent to the domain. |
| `Fintype.sum_sigma`, `Fintype.prod_sigma` | `Mathlib/Data/Fintype/BigOperators.lean:148` | Additive/multiplicative finite sigma decomposition. |
| `Fintype.sum_equiv`, `Fintype.prod_equiv` | `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:731` | Finite reindexing along an equivalence. |
| `Fintype.prod_sum` | `Mathlib/Algebra/BigOperators/Ring/Finset.lean:308` | Product of finite sums equals sum over choices. |
| `Finset.sum_comm` | `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean:119` | Additive declaration generated from `prod_comm`. |
| `Multiset.toList` | `Mathlib/Data/Multiset/Basic.lean:32` | Choice of a representative list; coercing it back gives the multiset at line 36. |
| `Nat.card` | `Mathlib/SetTheory/Cardinal/Finite.lean:42` | Cardinal-to-natural conversion; infinite types give zero, not finiteness. |

The plan baseline matches `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Native multiset and finite-sum facts are cited inputs, not competing socket or panel carriers. Object searches found no port-map, socket, kit, cut-deck or zipper carrier of this theory at these pins. Tau Ceti's Fomin local rule in `TauCeti/Combinatorics/Young/Schensted/Symmetry.lean:75` concerns Young-diagram labels, not finite-state rules on port maps.

The three comparison citations were reopened on main: `TauCetiRoadmap/TemperleyLiebOperatorAlgebras/README.md:410` (§1.6; particularly the ice sum at lines 500–505), `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md:664` (§6.1, train cut ranks), and `TauCetiRoadmap/MeanFieldAndBeliefPropagation/README.md:350` (§2.2, nonnegative pairwise laws on trees). None states the arbitrary signed port-map factorisation of §7.4.

Overlap check: read NoPatchRuleByDiagonalization (pull request 7807), PlanarPricesInPositiveCharacteristic (7654), ArithmeticTensorPricesPartII (6991), RankTestsAndBlockApproximation (7661), and EdgeSeparatorsOfMinorSparseGraphs (7764); these are all entries in the three closest-roadmap lists, the main and results lists being empty. Finite maps and the original local-rule formats belong to ArithmeticTensorPricesPartII §8.1; the wider flow, kit and configuration interfaces to NoPatchRuleByDiagonalization §§2.1, 3.2–3.4; open lifts, induced maps and sparse minors to PlanarPricesInPositiveCharacteristic §2.2. Projections, zipper configurations and catalogs belong here; the other two scopes own no such object. No second copy, dropped cited id or conflicting open revision was found. The specified local ownership of windows and substitution in §§0.2–0.4 is retained; the stated relationship to the planned Part II does not introduce an upward prerequisite.

Supplier resolutions below use the current open base roadmap, `TauCetiRoadmap/NoPatchRuleByDiagonalization/README.md`, sections at lines 32, 145, 196, 263, 286, 315 and 376, and `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:140`, §2.2. In particular, the latter states open lifts at line 153 and sparse minors, including panels limited by zero, at line 154. Both suppliers precede this design's hypothetical position. The former round's board-only resolution of the base was not reused.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 0.3 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 0.4 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, costs, finite sums and bundle coefficients. |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, costs, finite sums and bundle coefficients. |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Finite-state integer local rules and matching at legs and stubs. |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, costs, finite sums and bundle coefficients. |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, costs, finite sums and bundle coefficients. |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Finite-state integer local rules and matching at legs and stubs. |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Finite-state integer local rules and matching at legs and stubs. |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Finite-state integer local rules and matching at legs and stubs. |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps; open lifts (a); sparse minors and panels limited by zero (b). |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, costs, finite sums and bundle coefficients. |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts allow cap zero and arbitrary names. |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Finite maps, flows, open lifts and panels; Layer 2 opening fixes connectivity. |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts allow cap zero and arbitrary names. |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR as named hypotheses. |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps; open lifts (a); sparse minors and panels limited by zero (b). |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR as named hypotheses. |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps; open lifts (a); sparse minors and panels limited by zero (b). |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts allow cap zero and arbitrary names. |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR as named hypotheses. |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps; open lifts (a); sparse minors and panels limited by zero (b). |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Finite-state integer local rules and matching at legs and stubs. |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, balance, realisation, assembly and full kits. |

Dependency-check output:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 260 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against dafb15fc54d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 39 cross-roadmap Needs citations resolve. The additional scope and contract citations of the base's §1.1, §4.3 and §5.2 resolve to readings, the compression input and failure of the patch rule respectively. The plan's self-owned windows record points to the fully stated §§0.2–0.4; it is not an outstanding supplier contract. No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED defect was reported. No supplier addition file is present in this design.

Headline inventory: unique lifts and refinement invariance (§§2.4, 3.1); aggregate weights and regrouping (§§4.2–4.3); the whole-window zipper (§§6.1–6.2); window and arbitrary-partition factorisation (§§7.2–7.4); unique descriptors (§§10.1–10.3); expanded-deck assembly and the choice bijection with accounting (§§12.3–13.2). These have explicit hypotheses and routes. This is a design, with no `Suggested.lean`; there are no sorried declarations to probe or binders/imports to elaborate. The README's backticked identifiers resolve to the pinned declarations above, a multiset expression or the word `sorry`, not undeclared proposed APIs.

Downstream use: unique-lift refinement, 5 clauses: compatible projection → §2.1; realised fibre → §2.3; bijection at fixed x → §2.4; cost and weight preservation → §§2.2, 3.1; arbitrary cost functional and bundle specialisation → §3.1(a)–(b).

Downstream use: partition factorisation, 5 clauses: windows and wiring → §0.3; compatible finite boundary set → §7.1; local rules and partition sums → NoPatchRuleByDiagonalization §3.2; window identity → §7.2; arbitrary blocks and an adequate message set → §7.4.

Downstream use: catalog replacement and accounting, 7 clauses: cut guarantee → §9.1; descriptors and uniqueness → §§9.2–10.3; exhibit and fitting wiring → §§11.1–11.2; substituting alternatives → §§0.4, 12.1; output assembly → §12.3; configuration-fibre bijection → §13.1; size, mass, charge and weight formulas → §13.2. These are the interfaces named by the filed motivation and downstream-consumer paragraph for Part VIII. The class-dependent existence statements are retained alongside their separately supplied unconditional forms.

Filed text: 13 sections compared; departures: none.

## Filed text

Compared the numbered statements in the filed text of board issue 40785. The statement-status convention T1 remains “Route detail: in full”; source declarations are still claimed as proved in the formal development, not weakened to conjectures. The base roadmap's changed numbering is followed by subject, and the supplied ownership decision places the window material locally. The earlier corrections affect added Checks or clarify the carrier, not the filed mathematical assertions.

| Filed section | Design location | Disposition |
|---|---|---|
| §1 | §§1.1–1.3 | reworded; original finiteness retained, stronger 2^n bound cited from the base |
| §2 | §§2.1–2.4 | reworded |
| §3 | §3.1(b), §3.2(a),(c), §3.3 | reworded; generalisations added beside the original forms |
| §4 | §§4.1–4.3(b) | reworded; “to” preserves the definition of projection without implying surjectivity |
| §5 | §§5.1–5.3, with §§0.2–0.3 | reworded; arbitrary-family matching retained |
| §6 | §§6.1–6.2 | reworded |
| §7 | §§7.1–7.3; comparison in §7.4 | reworded |
| §8 | §§8.1–8.2 | reworded; both finiteness and numerical bounds retained |
| §9 | §§9.1–9.3 | reworded |
| §10 | §10.1(a), §§10.2–10.3 | reworded; conditional original retained |
| §11 | §11.1(a), §11.2, §11.3(a), §11.4 | reworded; conditional originals retained |
| §12 | §§12.1–12.3 | reworded; assembly remains class-free |
| §13 | §§13.1–13.2 | reworded |

R01 concerns additional overview wording, not a departure from a filed theorem. Changes to the numbers of claimed random trials do not alter their mathematical statements; those particular trial counts are not independently certified here.

## Beyond the filed text

Layer 0 states the multiset and window inputs explicitly, including the finite-index involution form M6 and the arbitrary-set port-map carrier. The other additions are arbitrary-slot recoding (§3.2(b)), commutative-ring cost functionals (§§3.1(a), 4.3(a)), arbitrary-partition factorisation (§7.4), unconditional forms supplied separately in §§10.1(b), 11.1(b), 11.3(b), and additional Checks. They leave the original theorem forms in place.

Wording was compared at the fourteen sampled targets with source locators, plus §§0.3, 3.1, 4.2, 6.1, 7.2 and 13.1. The statements and routes describe the mathematics in prose rather than reproduce source comments or proof scripts. The formal library has no book contents page; its module and section headings were compared instead. The roadmap combines the numerical and disintegration sections into Layer 4, combines existence/presentation/uniqueness into Layer 10, and separates catalog soundness from the choice bijection. Dependencies force the substantive progression: §2.4 uses §2.3; §4.2 uses §2.3; §6.1 uses §5.2; §7.3 uses §§4.2, 7.2; §10.3 uses §10.2; §12.3 uses §§6.1–6.2 and §11.2; §13.1 uses §12.3. No chapter-based organisation, copied table, figure or exercise list was identified.

Source independence: 20 passages compared with 1 source, OAI26lib, across its named files; no non-mathematical prose copying found. Largest share OAI26lib, 42 of 43 Locator lines; §7.4 gives its own derivation. Contents compared with the formal modules and their section headings: independently grouped mathematical layers, with the substantive order explained by the cited dependencies.

Research link: The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in compression for the diagonal no-patch argument. The README connects that argument through planar tensor prices to divisor classes and function-field BSD, and through its dyadic route to zeros, rank and Ш. This records the stated research chain, not independent certification of its end results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No companion Lean file exists at this design stage, so no passing build, inferred-binder check or one-tactic padding probe is claimed. The Conventions' promise to encode all ten named headlines with simple definitions remains to be assessed on the actual acceptance file; catalog construction must not be replaced by an ad hoc stand-in.
- The particular random trials asserted in §§3.2, 7.2 and 7.4 are not reproducible from the design: seeds and complete trial data are absent. Their mathematical assertions were checked independently as recorded above; the stated trial counts are not evidence used for the verdict.
- OAI26lib was read as source text, not rebuilt. Its full import closure and final arithmetic applications were not independently certified.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "abdc44e0b4dd8711d07aeb20b0d1ab9bf80728f5", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
