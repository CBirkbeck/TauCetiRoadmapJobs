# Review of GlobalAndLocalRegisters (pull request #9167 at 53ac7d2)
**Verdict:** needs changes

**Summary.** Changes are needed because the Check in 1.4 says that no ticket is honoured at an oversized world, whereas the empty additivity ticket is always honoured. The repair is one sentence; the price-reader existence theorem and the four Lean target statements are unaffected. There is one small correction and two format notes, all carried forward from the previous review. The availability of four suppliers and attribution of adapted formal statements remain for human review.

## R01 (P2) — The empty additivity ticket is honoured even at an oversized world

The Check “The contract at the empty set” in `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, line 166, confuses an absent guarantee with a guarantee of failure: it says “no ticket is honoured there”. Take a joint j with no blocks, at the cold mode. This is allowed by SimultaneousFeasibilityOfPrices §1.7(g), and its add(j) is requested for every book by 1.3. The product block has empty context, zero starts and test 0 (§1.4(a) of that supplier). Blanket with d = 0 forces its cost to be zero, so Adds(p, j) reads |0 − 0| = 0 ≤ 1/M. Thus add(j) is honoured at every world, including worlds with more than M tickets. The supplier definitions are in `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/README.md`, lines 166, 226 and 236–238, at pull request #8975, head a3ca37f. The roadmap's own empty-query Check, line 139, gives the same zero value.

Replace the disputed clause with “no additional ticket guarantee is imposed there”. This agrees with OAI26lib, EllipticRank/FQ/Reader.lean, exists_reader: the oversized-world branch chooses a blanket, capped state without asserting that it fails any ticket.

## C01 — The description presents four suppliers as non-prerequisites

The description says: “Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite.” HyperfiniteLengthCategories and its Parts II, III and V are suppliers in `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, lines 12 and 620–649, but are neither on main nor in the description's list of open prerequisite pull requests. Their board designs supply 79 of the 122 cross-roadmap Needs items. The supplier-addition sentence also says “new sections” where the change adds one section.

Use: “It also depends on HyperfiniteLengthCategories and its Parts II, III and V, whose accepted board designs precede this roadmap in the merge order. Those suppliers must be available before this roadmap is implemented. The supplier addition is DeligneWeightsAndPurity §0.20, appended to Layer DWP.0.”

## N01 — The HyperfiniteLengthCategories citations omit section signs

In `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, the Needs lines and Dependencies paragraphs use forms such as “HyperfiniteLengthCategoriesPartIII 2.4”. Write “HyperfiniteLengthCategoriesPartIII §2.4”, consistently with the other suppliers. These are individually named single-section citations, not ambiguous lists following one singular section sign.

## N02 — The supplier's reference and consumer lists omit the addition's sources and consumer

DeligneWeightsAndPurity §0.20 cites ECD and Stacks inline, but its References and Downstream consumers lists have no corresponding entries for those sources and GlobalAndLocalRegisters. Entries there would make the addition discoverable from those lists.

## Verified sound

Earlier review: there were no findings to repair, and both reviews read the same head. C01 is not repaired: the description still says “everything else named in the README is a consumer, not a prerequisite”. N01 is not repaired: the Needs line of 4.11 still contains “HyperfiniteLengthCategoriesPartIII 2.4”. N02 is not repaired: the only added supplier unit remains §0.20, without the reference or consumer entries. The present R01 concerns a Check unchanged since that review. The earlier ECD source issue persists for the zero-ring case allowed by its Definition 3.1; taking an infinite cardinal bound repairs the displayed calculation.

The README's four headlines are levels of cardinality, existence of price readers, evaluation against good worlds, and the register signature. The delivery is a class here; its construction is assigned to Part V. The first headline's dependent-sum and function-type clauses are stated in Lean; the module docstring names the other headlines and their missing native carriers. The four HLC designs define those carriers only as roadmap targets, not as pinned APIs.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (e): levels and HasLevel | ℕ, ℝ; n = 0, 1 | #ℕ = ℵ₀ = ℶ₀; #ℝ = 2^ℵ₀ = ℶ₁ > ℶ₀ | agrees with ShelfSpace.Space and beth | none |
| 1.1(b), HasLevel.sigma | empty index; ℕ with singleton fibres | #Σ∅ = 0 ≤ ℶ₀; #Σℕ 1 = ℵ₀ = ℶ₀ | closure holds | none |
| 1.1(b), HasLevel.arrow | empty domain; ℕ → ℝ; Set ℝ | #∅→β = 1; #ℕ→ℝ = 𝔠 ≤ ℶ₂; #Set ℝ = 2^𝔠 > ℶ₁ | successor level is necessary in general | none |
| 1.1(d), general sigma headline | κ infinite; finite negative control κ = 2 | #Σ ≤ κ·κ = κ; two two-element fibres give 4 > 2 | infinitude is essential | none |
| 1.1(d), general arrow headline | κ infinite; finite negative control κ = 3 | κ^κ = 2^κ; 3³ = 27 > 2³ = 8 | infinitude is essential | none |
| 1.1(b), other closures | List 1; Multiset 1; subtype and image | #List 1 = #Multiset 1 = ℵ₀; subtype and image cardinalities are ≤ the original cardinal | supplied cardinal operations suffice | none |
| 1.1(c), (f): p-adic and ghost types | every prime p; ghost sequences indexed by ℤ | #ℂ_p = 𝔠 = ℶ₁; #A_inf ≤ 𝔠^ℵ₀ = 𝔠 | stronger clause kept beside filed clause | none |
| 1.2(a)–(c): admitted reads and lines | empty book; parity on {0,1,2} | admitted probes: none; fibres: {0,2}, {1}; both tests distinguish exactly these two classes | matches Qualified and Narrow | none |
| 1.2(d)–(e): codes | finite symbol space; slots of level 6 | lines ≤ ℶ₇; finite lists of codes ≤ ℶ₇; invariant table gives p(q) = p(render c) | invariance hypothesis retained | none |
| 1.3(a)–(b): price reader bounds | empty query; volume-zero token | quote = 0 from abs(quote) ≤ 0; 0 ≤ spend ≤ Γ³·0 = 0 | matches Frame.Reader and Bounded | none |
| 1.3(c): frames | no marks; two disjoint marked groups | no marks: zero weight equations; marked group sums each equal 1 | unmarked groups unrestricted | none |
| 1.4: existence headline | auxiliary level 6; two equal screens | codes level 7, digests 8, screens 9 ≤ 32; post(pre(post t)) = post t | source theorem and route agree | none |
| 1.4 oversized-world Check | empty joint j; card w > M | cost(product j) = 0; sum of costs = 0; 0 ≤ 1/M, so Holds(add j) = true | contradicts “no ticket” | R01 |
| 2.5: inputs and scales | A = 1; Γ = 1; discount d = 1/l | A ≺ J implies 1 ≺ J; Γ = 1 contradicts 1 ≺ Γ; 0 < 1/l, with l ≤ L moderate | hypotheses exclude degenerate scales | none |
| 2.6(a)–(e): evaluation headline | constant reader c; general observer with ν ≤ M | eval(c) = c; Good(s,w) gives card w ≤ ν ≤ M; 1/M < v(G)^(−n) for every standard n | comparison error is tiny | none |
| 3.7: registers and arrows | empty product; internally infinite arity; small finite arity | empty product volume 0; infinite fallback volume 0; small product volume = hsum =ₐ val(Σ res vol) | smallness is used | none |
| 3.8: signature headline | two components, subset {0} | subtotal = x₀; codiag = x₀+x₁; evalᵢ∘singleᵢ = 1; evalⱼ∘singleᵢ = 0 for j≠i | all 15 coherence identities match Wire | none |
| 3.8: excluded arity | internally infinite I | many = empty shape; eval₀∘diag = 0 instead of id on a nonzero register | small arity cannot be dropped | none |
| 3.9: bundles and fine products | nil; one key; one non-fine factor | count(nil) = cap(nil) = 0; cap(single k) = rate(k); count(prod) = count(x)+count(y) | claimed closure and negative control hold | none |
| 3.10: naming | ℤ/2 named by ℤ, representatives 0 and 1 | cast(code x) = x; code(1+1) = 0 ≠ code(1)+code(1) = 2 | code need not be additive | none |
| 3.10: validity and waiting | exact depth 0, wait at d = −1 | shifted depth = 1 > 0; for d ≥ 0, shifted depth = −d ≤ 0 | sign and nonnegative-delay condition agree | none |
| 3.10: additive-test negative control | indicator of 0 on ℤ/3; pairs (1,1), (1,2) | input observations both (0,0); differences give indicator values 1 and 0 | arbitrary exact maps need not be additive | none |
| 4.11: programs and depth completeness | selectors true/false; D = 0 | (f⊓⊤)⊔(g⊓⊥) = f; opposite selector gives g; D = 0 imposes y(0)=x only | matches Schematic and IDC | none |
| 4.11: legality | predicate “standard” at a horizon | true at every std(n); false at every k ≥ all std(n) | overspill excludes the wrong legal predicate | none |
| 4.12: readout and compilers | zero reader; hot compiler | eval(0) = 0, hence Readout(0,W) iff ∀i W(i,0); hot Fast(d,Z) gives Fast(0,Z) | all fields match Low/Compiler | none |
| 5.13: mill and mean | constant c on a nonempty small roll; empty register | mean c = res(card Ω)·c/res(card Ω) = c; dim U ≤ 0 forces U = ⊥ | denominator positive; empty case consistent | none |
| 5.13: cash | U = ⊥ | dim U = ask(⊥,N,test) = ht(⊥) = 0; cash inequality becomes 0 ≤ₐ S | accepted coupon supplies this constraint | none |
| 5.14: plant | zero command; waiting at d = 0; stereo(0,0) | mute(0)=red(zone x); colength 0; pull(U,0,U)=U; stereo mute = red U × red V | ten fields agree with Plant | none |
| 5.15: zoom and chute | identity zoom G′ = G | up = identity; fold∘spread = spread∘fold = id; drop preserves dim and ht with error 0 | direction and comparison scale agree | none |
| 5.15: direction of zoom | G′ < G; mass m; N = ceil(v(G)/m) | v(G) ≤ Nm < v(G)+m; moderate at G can fail at G′ | requiring G ≤ G′ excludes this | none |
| 5.15: delivery class | no inputs | product over an empty input type is inhabited by the empty family | class alone asserts no input exists | none |
| DWP 0.20(v) | ℚ dense in ℝ; empty space; indiscrete counterexample | 𝔠 = ℵ₀^ℵ₀; 0 ≤ 0^ℵ₀ = 0; singleton dense set gives 1 < #Y without Hausdorffness | separation assumption retained | none |
| DWP 0.20(vi) | ℚ̄ and algebraic closure of ℚ(t) | both cardinals ℵ₀; transcendence degrees 0 and 1; required strict cardinal inequality fails | countable equal-cardinality case excluded | none |
| DWP 0.20(vii) | k = 𝔽_p(t); characteristic-zero k | z=t^(1/p) has z^p=t∈k but z∉k; in characteristic zero q=1 | fixed field is the purely inseparable closure | none |
| ECD Remark 4.3 | zero perfectoid ring, dense subalgebra itself; λ = 1 | λ^ℵ₀ = 1; 2^(λ·ℵ₀) = 𝔠 ≠ 2 = 2^λ | final cardinal bound true; displayed simplification needs infinite bound | source issue below |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board design | yes | Samples and the plane ultrafilter |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | PR 7656, 4300cfd | yes | Two-sided ghost sequences |
| 1.1 | DeligneWeightsAndPurity §0.5 | this head; §0.5 unchanged | yes | Embeddings into `ℂ` extending a given embedding, and isomorphisms `ℚ̄_ℓ ≅ ℂ` |
| 1.1 | DeligneWeightsAndPurity §0.20 | this head; §0.5 unchanged | yes | Cardinalities through dense subsets, isomorphisms extending two embeddings, and fixed fields of automorphism groups |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | PR 7656, 4300cfd | yes | Reads, tests and recoverability |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | PR 8422, 9924448 | yes | Consequences of the flow laws |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 1.2 | SimultaneousFeasibilityOfPrices §1.3 | PR 8975, a3ca37f | yes | Laws on tables |
| 1.3 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | PR 8975, a3ca37f | yes | Tokens and forks |
| 1.3 | SimultaneousFeasibilityOfPrices §1.4 | PR 8975, a3ca37f | yes | Blocks, bundles and their prices |
| 1.3 | SimultaneousFeasibilityOfPrices §1.5 | PR 8975, a3ca37f | yes | The tower of scales |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | PR 8975, a3ca37f | yes | Rolls, coupons and palettes |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | PR 8975, a3ca37f | yes | The inventory contract |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | Tickets, worlds, readers, forms; the parameters |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | PR 8975, a3ca37f | yes | Laws on tables; Check only |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 1.4 | SimultaneousFeasibilityOfPrices §1.2 | PR 8975, a3ca37f | yes | Tokens and forks |
| 1.4 | SimultaneousFeasibilityOfPrices §1.4 | PR 8975, a3ca37f | yes | Blocks, bundles and their prices |
| 1.4 | SimultaneousFeasibilityOfPrices §1.6 | PR 8975, a3ca37f | yes | Rolls, coupons and palettes |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | PR 8975, a3ca37f | yes | The inventory contract |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | Tickets, worlds, readers, forms; the parameters |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | PR 8975, a3ca37f | yes | The tower of scales |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | PR 8975, a3ca37f | yes | Rolls, coupons and palettes |
| 2.5 | HyperfiniteLengthCategories 2.4 | board design | yes | Germs at bounded support; internal types |
| 2.5 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 2.5 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | Laws of orders of magnitude |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | Residue sums and averages at a scale |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | Tickets, worlds, readers, forms; the parameters |
| 2.5 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | Observers, nearness, the specification, ready |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | PR 8975, a3ca37f | yes | The inventory contract |
| 2.6 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | Laws of orders of magnitude |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | Tickets, worlds, readers, forms; the parameters |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | Observers, nearness, the specification, ready |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | Realisation and the evaluation calculus |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | PR 8975, a3ca37f | yes | The tower of scales; Check only |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.7 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 3.7 | HyperfiniteLengthCategories 3.6 | board design | yes | Internal maps, predicates, finiteness, the index |
| 3.7 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 3.7 | HyperfiniteLengthCategories 4.11 | board design | yes | Closure rules of legality |
| 3.7 | HyperfiniteLengthCategories 4.12 | board design | yes | Packing, quantifiers over testable types, sections, selection |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | The residue field and the residue map |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | Legal residue families; small types |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | Internal finitely supported measures |
| 3.7 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | Residue sums and averages at a scale |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.8 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 3.8 | HyperfiniteLengthCategories 3.6 | board design | yes | Internal maps, predicates, finiteness, the index |
| 3.8 | HyperfiniteLengthCategories 4.9 | board design | yes | Spaces, laws, plots, legal elements |
| 3.8 | HyperfiniteLengthCategories 4.10 | board design | yes | Legality on internal types |
| 3.8 | HyperfiniteLengthCategories 4.11 | board design | yes | Closure rules of legality |
| 3.8 | HyperfiniteLengthCategories 4.12 | board design | yes | Packing, quantifiers over testable types, sections, selection |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | Legal residue families; small types |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | Signatures |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.9 | SimultaneousFeasibilityOfPrices §1.4 | PR 8975, a3ca37f | yes | Blocks, bundles and their prices |
| 3.9 | SimultaneousFeasibilityOfPrices §1.6 | PR 8975, a3ca37f | yes | Rolls, coupons and palettes |
| 3.9 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | PR 7656, 4300cfd | yes | Reads, tests and recoverability |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | PR 8422, 9924448 | yes | Consequences of the flow laws |
| 3.10 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs |
| 3.10 | SimultaneousFeasibilityOfPrices §1.4 | PR 8975, a3ca37f | yes | Blocks, bundles and their prices |
| 3.10 | HyperfiniteLengthCategories 2.5 | board design | yes | Transfer and the quotation |
| 3.10 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | Realisation and the evaluation calculus |
| 4.11 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 4.11 | HyperfiniteLengthCategories 4.11 | board design | yes | Closure rules of legality |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | Legal residue families; small types |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | Length categories at a scale |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | Objects, elements and subobjects |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | Codiagonal, hyperfinite sums and joins |
| 4.11 | HyperfiniteLengthCategories 4.13 | board design | yes | Countable saturation, overspill, extension of sequences; Check only |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | Zones and their lattice; Check only |
| 4.12 | HyperfiniteLengthCategories 3.6 | board design | yes | Internal maps, predicates, finiteness, the index |
| 4.12 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 4.12 | HyperfiniteLengthCategories 4.9 | board design | yes | Spaces, laws, plots, legal elements |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | Laws of orders of magnitude |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | The residue field and the residue map |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | Legal residue families; small types |
| 4.12 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | Signatures |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | Length categories at a scale |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | Zones and their lattice |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | Hyperfinite products and meets |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | Tickets, worlds, readers, forms; the parameters |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | Observers, nearness, the specification, ready |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | The fallback and the master oracle |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board design | yes | Kernels; knotted, petit and boxed families; contexts; integrals over varying domains |
| 4.12 | RestrictionSpacesOfStations §2.8 | PR 9131, 6d21986 | yes | Rolls |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | Realisation and the evaluation calculus; Check only |
| 5.13 | RestrictionSpacesOfStations §5.17 | PR 9131, 6d21986 | yes | Reduction data and gauges |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | PR 8975, a3ca37f | yes | Rolls, coupons and palettes |
| 5.13 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | The residue field and the residue map |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | Residue sums and averages at a scale |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | Length categories at a scale |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | Zones and their lattice |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | Detection, length, rank–nullity and modularity for zones |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | The fallback and the master oracle |
| 5.13 | RestrictionSpacesOfStations §5.19 | PR 9131, 6d21986 | yes | Heights of a gauge: grading on pairs and flat zones; Check only |
| 5.14 | RestrictionSpacesOfStations §2.8 | PR 9131, 6d21986 | yes | Rolls |
| 5.14 | RestrictionSpacesOfStations §5.17 | PR 9131, 6d21986 | yes | Reduction data and gauges |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | Length categories at a scale |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | Zones and their lattice |
| 5.14 | SimultaneousFeasibilityOfPrices §1.3 | PR 8975, a3ca37f | yes | Laws on tables; Check only |
| 5.14 | SimultaneousFeasibilityOfPrices §1.7 | PR 8975, a3ca37f | yes | The inventory contract; Check only |
| 5.14 | RestrictionSpacesOfStations §5.18 | PR 9131, 6d21986 | yes | Reduction operations; Check only |
| 5.15 | HyperfiniteLengthCategories 3.8 | board design | yes | The horizon and testable index types |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | The horizon and the scales |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | Legal residue families; small types |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | Residue sums and averages at a scale |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | Length categories at a scale |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | Zones and their lattice |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | Hyperfinite products and meets |
| 5.15 | SimultaneousFeasibilityOfPrices §1.1 | PR 8975, a3ca37f | yes | Grids, shapes, contexts, clocks, tables and catalogs; Check only |

The table resolves each of the 122 cross-roadmap Needs items separately, including uses confined to Checks. “Board design” means `packages/<roadmap>/design/README.md`, not a merged API. Those four roadmaps are explicitly permitted earlier suppliers in the review's merge order. All other rows were read at the listed open heads or this head. The source and target types, scale conventions and hypotheses used by these clauses agree.

Downstream use: the delivery class, taken from filed §15(d) and the Summary, 6 clauses: input → 2.5; plant and mill → 5.14 and 5.13, using RestrictionSpacesOfStations §5.17; compiler pairing with cold budget A → 4.12(f), 5.15(a); zoom with G ≤ G′ and Γ nonmoderate at G′ → 5.15(b); high-to-low chute preserving dimensions, heights and operations → 5.15(c); yields and chutes for every input and zoom → 5.15(d). Its construction is owned by GlobalAndLocalRegistersPartV, located at OAI26lib FQ/Finish.lean, delivery. The module docstring correctly records that the class lacks native carriers at the pins.

Downstream use: levels for SimultaneousNearMinimizers, taken from Downstream consumers, 3 clauses: iterated-power-set bound → 1.1(a), (e), HyperfiniteLengthCategories §1.1; dependent sums → 1.1(b), (d), HasLevel.sigma; function spaces → 1.1(b), (d), HasLevel.arrow. All five elaborated declarations keep the required universes and hypotheses.

Downstream use: comparison on good worlds for InterpolationAtRetainedPlaces, taken from Downstream consumers, 5 clauses: input → 2.5; observer with fullness holding and width at most M → 2.6(e), HyperfiniteLengthCategoriesPartV §§1.1–1.2; bounded internal reader and evaluation → HyperfiniteLengthCategoriesPartV §1.4; good worlds → 1.3(c), 2.6; comparison modulo G-tiny quantities → HyperfiniteLengthCategoriesPartII §1.1 and 2.6(d)–(e). Missing native oracle and internal-universe carriers prevent a faithful short Lean signature; the docstring says so.

Overlap check: read RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and RestrictionSpacesOfStationsPartIII; the main-vocabulary and result-heading lists were empty. Shared objects have cited owners: shapes, bundles, palettes and the contract belong to SimultaneousFeasibilityOfPrices; gauges and rolling actions to RestrictionSpacesOfStations; internal types and length categories to the HLC family. Part II's cargo-delivery relation is not the delivery class here; Part III's expeditions and station-rebasing contracts are different objects. No second owner of this roadmap's new constructions was found. Main's PerfectoidSpaces P6.2 owns the completion special case, and BelyiMaps §10.5 the complex-field special case; both are explicitly compared, not claimed anew.

- Source sample: all 15 requested sections checked against the relevant declarations in 27 OAI26lib files at 25d68c0; source files were read, not executed. The manuscript comparisons at printed pages 130–131, 271–273, 277–283 and 290–292 were checked, including Theorem 10.14 and Definitions 10.4, 10.8–10.15, 10.19–10.20; ECD Remark 4.3 and Stacks Tags 09GU, 09GV, 030F and 030M were opened.
- Pinned declarations: 17 selected declarations inspected directly, including Mathlib/SetTheory/Cardinal/Defs.lean:290,345, Basic.lean:191,199,203, Aleph.lean:689,704,716,720, Order.lean:480; TauCeti/FieldTheory/IsAlgClosed/Embedding.lean:143,159, Automorphism.lean:149,175,193, Topology/Bases.lean:101 and NumberTheory/Padics/Complex/Basic.lean:226. The sum bounds require an arithmetic composition; the perfect-field fixed-field theorem does not already state the arbitrary-subfield clause.
- Cross-roadmap audit: 122 Needs items resolved, 79 against the four permitted board designs and 43 against repository heads; comparison-only citations to BooleanCircuitsAndBitArithmetic, PerfectoidSpaces and BelyiMaps were also resolved. No change outside the two named folders, no duplicated main roadmap, and core = true is appropriate.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks; none was set aside. Rerun dependency output: `depcheck: 151 roadmaps, 783 edges, 0 problem(s)`.
- Section-check output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStations (#9131 at 6d21986)`; `sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean verification: Suggested.lean elaborates, with exactly four sorry warnings; #check of all five declarations matches the README and loses no binder. On a probe copy, rfl, simp_all and one-lemma assumption search closed none of the four targets. There is one real definition, four theorem targets, no sorry'd data and no set_option.
- Filed text: 16 sections compared; departures: none. Filed §§1–15 of board issue 41566 remain in 1.1–5.15, and §16 remains in Relation to the manuscript. Filed supplier clauses (v)–(vii) are carried at DeligneWeightsAndPurity §0.20; its wider first-countable Hausdorff statement retains the filed metric case. The original weaker A_inf bound also remains beside the stronger bound.
- Beyond the filed text: 1.1(d)–(f), 2.6(e), the Checks and the Lean acceptance statements are additions. The generalisations retain the filed cases; R01 concerns an added Check. No fingerprint of an existing unit in this folder changes.

Source independence: 21 passages compared with 4 sources: the 15 sampled sections plus the Summary, Conventions, Relation to the manuscript, Scope, the supplier addition and Lean docstrings. An eight-word-run comparison found only titles, formula fragments and the descriptive phrase about a quotient by length-zero objects. Counting distinct locators in References, OAI26lib has the largest share, 27 of 50 (27 files, 18 manuscript section/theorem/definition locators, 4 Stacks tags, 1 ECD remark). Its file imports and the manuscript's contents were compared: no one-to-one chapter plan. The Needs edges force price readers → inputs → registers/signature → compilers → delivery; several library files are combined within each mathematical layer.

Research link: OpenAI (2026), OAI26lib FQ/Finish and OAI26TSF Theorem 10.14, connect the delivery vocabulary to the collection's arithmetic tensor programme. The README and filed text identify its use in assemblies for elliptic rank, elliptic L-function zeros and finiteness of Tate–Shafarevich groups, each from named inputs. The cardinality layer meets Mathlib directly.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the unrefereed OpenAI formal collection and meets the publication, personal-mathematics and fit tests. The central objects and headlines occur in FQ/ShelfSpace, Reader, Good, Wire and Delivery. The field is mathematics: cardinal arithmetic and nonstandard length structures. No cited author matches CBirkbeck; the lowest layer uses pinned Mathlib cardinal arithmetic.

## Not verifiable

- HyperfiniteLengthCategories and Parts II, III and V are readable as accepted board designs, but not as main or open-pull-request files; the mechanical checks do not establish their repository availability.
- OAI26lib's closed proofs were inspected as source text; its separate Lean development and transitive axiom dependencies were not rebuilt or audited.

## Source issues

- **Gap** in ECD at Remark 4.3, printed p. 20: the source simplifies 2^(λ·ℵ₀) to 2^λ without separating finite λ; it should replace λ by max(#A₀, ℵ₀) in this estimate; affects nothing.

## For the human reviewers

- HyperfiniteLengthCategories and Parts II, III and V are earlier in the permitted merge order but exist only as board designs. Confirm their integration order before implementation; 79 Needs items in this roadmap use them.
- Suggested.lean's HasLevel definition and two specialised theorems adapt Space, Space.sigma and Space.arrow from OAI26lib, EllipticRank/FQ/ShelfSpace.lean, with beth numbers and different universe binders. Confirm attribution and licence treatment for that adaptation.
