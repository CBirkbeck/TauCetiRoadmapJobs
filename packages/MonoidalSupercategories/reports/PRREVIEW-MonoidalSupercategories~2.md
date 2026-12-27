# Review of MonoidalSupercategories (pull request #9587 at 6fcce81)
**Verdict:** needs changes

**Summary.** A perfect Frobenius pairing on a finite free module does not, over the allowed base rings, imply the homogeneous basis claimed in §0.4. The Lean file also admits the symmetric-category structure itself, so its successful elaboration is not an acceptance test on constructed data. There are two small corrections and no format notes; the earlier characteristic-two error is repaired. The claimed private permission to integrate an external formalization remains for a human to verify.

## R01 (P2) — Finite freeness and a perfect pairing do not imply a homogeneous basis over a general ring.

The dual homogeneous bases promised in §0.4 need an additional hypothesis. In `TauCetiRoadmap/MonoidalSupercategories/README.md`, lines 178–181, the text says “free of finite rank” and then “whose pairing is **perfect**, so `A` has dual homogeneous bases.” Take `k = ℚ × ℚ` and `A = ℚ⁴ × Λ_ℚ(x,y)`, with the first factor purely even, `x,y` odd, and trivial integer grading. Its underlying `k`-module is free of rank four. The trace is the coordinate sum on `ℚ⁴` and the coefficient of `xy` on the exterior factor. It is even and supersymmetric; its two Gram matrices are `I₄` and `[[0,0,0,1],[0,0,1,0],[0,−1,0,0],[1,0,0,0]]`, with determinants `1` and `−1`, so the pairing is perfect. But the parity dimensions at the two factors of `k` are `(4,0)` and `(2,2)`. A homogeneous `k`-basis would give the same parity dimensions at both, which is impossible.

For the homogeneous-basis assertion, require a finite homogeneous `k`-basis; perfectness then supplies its homogeneous dual. BSW-F Remark 10.8, arXiv v3 p. 49, explicitly supplies homogeneous bases as part of its ring-valued setting. Keep the basis-independent Casimir and trace-change statements at their stated perfect-pairing generality.

## R02 (P1) — The Koszul symmetry is admitted data on which the later signatures depend.

The acceptance file assumes the structure it is supposed to construct. In `TauCetiRoadmap/MonoidalSupercategories/Suggested.lean`, lines 68–69, `SuperModuleCat.symmetricCategory : SymmetricCategory (SuperModuleCat k) := sorry` supplies the braiding maps themselves, not merely a proof about existing maps. The component theorem at line 78 and the product, opposite, odd-transformation and monoidal-data declarations below depend on it. In particular, the pinned unsigned braiding gives `+1` on two odd lines, whereas the stated component theorem requires `−1` over `ℤ` (`Mathlib/CategoryTheory/GradedObject/Braiding.lean`, lines 44–49). The signature check cannot establish this missing construction.

Use an actual definition if it can be supplied by the permitted simple native constructions. Otherwise keep the Koszul construction and its dependent prototypes in the README, name the unavailable constructions in the module docstring, and omit the admitted instance and the signatures depending on it. The independent Frobenius trace-change theorem can remain. This partly repairs, but does not close, the earlier R01 about the acceptance file.

## C01 — The exterior-algebra declarations repeat the README’s sign Check.

The two admitted theorems at `TauCetiRoadmap/MonoidalSupercategories/Suggested.lean`, lines 100 and 109, compute precisely the example already retained in the Check of README §0.2, lines 165–167. They are useful sanity checks but are not headline acceptance targets. Keep that mathematical example in the README; its duplicate signatures and their otherwise unused `ExtOne` and `ξ` support need not occupy the acceptance file. Neither theorem closed with plain `rfl` or `simp`; the correction concerns their role, not their proof length.

## C02 — The opening still puts the supplied end result after the definitions.

The earlier C01 is partly repaired: README lines 10–13 now say “The roadmap is written for Frobenius Heisenberg categories” and name their basis and Grothendieck-ring theorems. Put that end goal and the chain through signed diagrams, envelopes and products into the first two sentences of the Summary, as required for a supplier roadmap. No additional downstream claim is needed.

## Verified sound

The entries below record computations, including negative controls; they do not treat elaboration with `sorry` as proof.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: native/BE tensor comparison | All 16 choices of four parities | Exponents `gh+(f+h)(g+k)` and `fg+hk+fk` agree modulo 2 in 16/16 cases | Twist preserves composition | none |
| 0.1 Koszul symmetry | Two odd rank-one modules over `ℤ`, then `𝔽₂` | Signed swap `−1`; unsigned swap `1`; both become `1` over `𝔽₂` | Distinguishes the structures | R02 concerns admitted data |
| 0.2 Tensor superalgebra | Exterior generators in opposite tensor factors | Forward product `ξ⊗ξ`; reverse product `−ξ⊗ξ`; their difference `2ξ⊗ξ ≠ 0` over `ℤ` | Check true | C01 concerns acceptance-file duplication |
| 0.3 Superbimodule maps | Odd identity `ΠA → A`, odd `a`, even `v`, `b=1` | `f(a·Πv)=−av`; `−a f(v)=−av` | Left-action sign agrees | none |
| 0.4 Perfectness Check | `ℤ[x]/(x²)`, traces `b` and `2b` | Gram determinants `−1` and `−4`; first invertible over `ℤ`, second not | Check true | none |
| 0.4 Homogeneous bases | `k=ℚ×ℚ`, `A=ℚ⁴×Λ(x,y)` | Pairing determinants `(1,−1)`; parity dimensions `(4,0)` and `(2,2)` | Perfect and free, no homogeneous basis | R01 |
| 0.4 Trace-change headline | `ℚ[x]/(x²)`, `t(a+bx)=b`, `t′(a+bx)=3a+2b` | `z=2+3x`, inverse `1/2−3x/4`; `t(z(a+bx))=3a+2b` | Central, even degree-zero unit works | none |
| 0.5 Symmetric superalgebra | One odd generator over `ℤ` and `𝔽₂` | Commutator quotient `ℤ[x]/(2x²)` retains `x²`; intended quotient kills it; over `𝔽₂` commutators impose nothing | Earlier R02 repaired | none |
| 1.1 Supernaturality | Identity functor on `Λ_ℤ(x,y)`, odd components `ax+by` | Signed commutators vanish; unsigned commutators give `2a xy` and `2b xy` | Odd transformations separated from ordinary naturality | none |
| 1.2 Functor supercategory | Unit source, targets `k` and `Πk` | Enriched Hom and component transformations both have even rank `0`, odd rank `1` | Small-source construction agrees | none |
| 1.3 Π data | Superspaces, odd `f` | `Πf=−f`, `ξ=−1`; `Πζ=−ζΠ` | BE convention retained | none |
| 1.4 Envelope and its universal property | Purely even unit category; odd transformation `x` | `Hom(k,Πk)` has ranks `(0,1)`; extension components are `x` and `−x` | Inclusion not evenly dense; signed extension required | none |
| 1.5 Associated category | `ξ=−1` on free `ℤ`-superspaces | Corrected `ζ̂∘Π̂ζ̂=−1`; printed composition gives `1` | `E₁D₁` recovers the chosen ξ | none |
| 2.1 Super interchange | Unit endomorphisms `x,y` in the exterior example | `x⊗y=xy`; `y⊗x=−xy`; `2xy≠0` | Ordinary interchange excluded | none |
| 2.2 Monoidal Π data | Odd parity object of superspaces | `β_π=−id`; on `1⊗1`, value `−1`, not `1` | Central parity sign agrees | none |
| 2.3 Monoidal envelope | All 1,024 parity/shift interchange cases; 512 associativity cases | Both exponents agree in every case; `a=c=1,b=d=p=q=0` gives tensor coefficient `−1` | Envelope formula consistent | none |
| 2.4 Monoidal comparison | `π=Πℤ`, `ξ=−1` | Corrected `l(ζ̂⊗ζ̂)=−1=ξ`; printed odd–odd sign yields `1` | `ED` preserves ξ | none |
| 2.5 Strictification | Left-tensor endofunctor on finite superspaces | `L(k)(k)=k`, `L(Πk)(k)=Πk`; evaluation comparison sends each basis vector to itself | Evaluation detects both parities | none |
| 2.6 Nonstrict extension | Identity and parity-sign functors on `I_π` | Both restrict to identity; on an odd arrow values are `f` and `−f`; comparison components `1,−1` | Uniqueness is relative, up to isomorphism | none |
| 3.1 2-supercategories | Regular `(k,k)`-bimodule; identity superfunctor | `k⊗ₖk → k` sends `a⊗b` to `ab`; both unit composites send `a` to `a` | Balanced composition and even units agree | none |
| 3.2 Transformation operations | Codiscrete zero-2-cell example, `m=(12), n=(23)` | `nm=(132)` and `mn=(123)` | Global strict 2-category claim fails | Correctly excluded in README |
| 3.3 2-envelope | Unit 1-morphism with its formal parity shift | `ζζ=−1`; an odd modification extends with coefficients `1,−1` | Same homwise sign as 1.4 | none |
| 3.4 Associated 2-supercategory | Two formal odd cells represented by even identity maps | Corrected horizontal square gives `ξ=−1`; printed rule gives `−ξ=1` | Vertical/horizontal corrections compatible | none |
| 3.5 Comparison theorems | Π-superspaces and identity transformation | `E₁D₁(ξ)=−1=ξ`; transformed identity component `1`; printed composite gives opposite ξ | Corrected constructions match comparison | none |
| 4.1 `(Q,Π)` envelope | Odd `f`, integer shifts `0` and `3` | In both shifts `Πf=−f`; unsigned formula gives `f` | Integer grading adds no sign | none |
| 4.2 Graded comparisons | Degrees `2,−2`, both parities odd | Composite degree `0`; interchange sign `−1`; forgetting degrees retains `−1` | Graded convention compatible | none |
| 4.3 Karoubi/projective comparison | `e=diag(1,0)` in `M₂(k)` | `e²=e`; right ideal `eM₂(k)` has dimension `2`; its endomorphism ring is `k` | Right-module handedness agrees | none |
| 4.4 Grothendieck group and ring | Unit category over a field | `[k^(1\|2)]=1+2π`; parity sends it to `2+π`; applying twice returns `1+2π` | `π²=1`; homogeneous-isomorphism quotient would force `π=1` | none |
| 4.4 Grading and Krull–Schmidt | Degree/parity shifts of `k`; `k⊕k` | `[Q³Πk]=q³π`; two simple summands give class `2`; even degree-zero end ring of `k` is `k` | Shift and decomposition tests agree | none |
| 5.1 Presentations | Two disjoint odd generators; invert a scalar `2` | Signed interchange gives `xy=−yx`; adjoining inverse gives `2·(1/2)=1` over `ℤ[1/2]` | Quotient and inverse-matrix interpretation agree | none |
| 5.2 String diagrams | One exchange, then two exchanges of odd coupons | One exchange gives `−y⊗x` on both sides; two exchanges give coefficient `+1` | Signed reverse tensor is required | none |
| 5.3 Gradings | `deg(x)=1`, homogeneous relation `x²=0` | Degree pieces have dimensions `1,1,0,…`; nonhomogeneous `x²=x` would put nonzero `x` in degrees `1,2` | Supplier’s homogeneity condition is essential | none |
| 5.4 Pivotal presentation theorem | Diagrams with zero, one and two odd coupons | Rotation factors `1,1,−1`; two rotations give `1`; `(x²)^∨=−(x^∨)²` | Signed mate rule agrees | none |
| 5.5 One-object pivotal comparison | Finite-dimensional vector spaces, chosen dual basis | Unit `Σeᵢ⊗eᵢ*`; evaluation `δᵢⱼ`; both snake composites send `eⱼ` to `eⱼ` | Adjunction and ExactPairing have same orientation | none |
| 6.1 Module supercategories | Tensor action on quotient by the ideal `(x²)` | `x·x=0` in quotient; identity action sends `a` to `a`; left tensoring preserves zero relations | Quotient action descends | none |
| 6.2 Scalar extension | Odd scalar `s=η`, odd morphism `f=ξ`, other factors identities | Both prescribed composites give `−η⊗ξ`; unsigned scalar movement gives `+η⊗ξ` | Scalar sign required | none |
| 6.2 Completed product/projectives | Purely even `A=B=k×k` | External objects have dimension matrices `pqᵀ`; `diag(1,1)` has rank `2` and is a sum of two such objects | Additive completion is necessary | none |
| 6.3 Symmetric product | Evaluate two odd colours in superspaces | One crossing sends `v⊗w` to `−w⊗v`; inverse crossing returns `v⊗w` | Even interchange is invertible | none |
| 6.4 Localization | Invert even homogeneous `x`, degree `1` | `deg(x⁻¹)=−1`; `xx⁻¹=1`; inverting zero forces `1=0` | Universal construction allows the zero quotient | none |
| 6.5 Free symmetric category | `A=k`, word lengths `0,1,2` | Endomorphism ranks `1,1,2`; at length `2`, basis `1,s` with `s²=1` | Wreath presentation passes boundary cases | none |

- Sample: all 15 requested sections checked; their source and supplier locators are recorded below. Additional checks included §0.4, strictification and the source-sign corrections.
- Pinned declarations opened include `GradedObject.Monoidal.braiding` (Mathlib `CategoryTheory/GradedObject/Braiding.lean:44`), `LinearMap.IsPerfPair` (`LinearAlgebra/PerfectPairing/Basic.lean:39`), `MonoidalSingleObj` (`CategoryTheory/Bicategory/SingleObj.lean:44`), `Bicategory.conjugateEquiv` (`CategoryTheory/Bicategory/Adjunction/Mate.lean:393`), and Tau Ceti’s tensor-enrichment, Frobenius, pivotal, Krull–Schmidt and split-K₀ declarations listed below.
- Supplier citations: 17 section-level entries resolved on main, including the explanatory citations of TwoKacMoodyAlgebras §0.4 and PivotalSpherical’s Conventions; table below.
- Automatic checks: the targeted build, dependency check, section check and supplier-gap check passed. The genuine admitted-data failure is R02; no failed check was set aside. Dependency output: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: the original `Suggested.lean` and a copy with all 13 `#check @…` signatures succeeded, with `sorry` warnings only. `OddSupernaturalTrans` retains both supercategory instances; `MonoidalSupercategoryStruct` retains its instance. No binder loss was found.
- One-tactic probes: all four sorried theorems were tried with `rfl` and `simp`; none closed. The two exterior examples are nevertheless README Checks, not headline theorems. Exhaustive sign computations covered 1,024 interchange, 512 associativity and 16 comparison cases.
- Repository/text checks: this is a new folder; no outside-folder change or inherited unit was removed. The description matches its addition and suppliers. `metadata.toml` has `topic = "math.CT"` and `core = true`; there are no changed existing fingerprints to classify.
- Filed text: none found.

Pinned Tau Ceti evidence: `CategoryTheory/Enriched/TensorProduct.lean:97,120` supplies the actual tensor enrichment and its reversed-order composition; `Algebra/Algebra/Frobenius/Basic.lean:95,241` supplies symmetric nondegeneracy and the finite-dimensional field trace-change theorem, not the graded ring-valued centrality result here; `Algebra/Algebra/Frobenius/Symmetric.lean:28` supplies the existence predicate. `CategoryTheory/Monoidal/Pivotal/Basic.lean:76,236` and `CategoryTheory/Monoidal/Rigid/DualFunctor.lean:358` supply the pivotal structure and right-dual comparison. `CategoryTheory/Preadditive/KrullSchmidt/Semiperfect.lean:173`, `CategoryTheory/Preadditive/KrullSchmidt/Uniqueness.lean:217`, `CategoryTheory/GrothendieckGroup/Split.lean:396` and `CategoryTheory/GrothendieckGroup/Monoidal/Basic.lean:132` cover the cited decomposition, equivalence and multiplication facts. The new parity action and super comparisons are distinct targets.

Earlier-review dispositions, checked against this head:

| earlier remark | current passage | disposition |
|---|---|---|
| R01, missing acceptance file | Suggested lines 31–34: “the envelopes, the associated `Π`-supercategories and the comparison theorems” | partly repaired: file and explanations exist; admitted data remains, current R02 |
| R02, characteristic-two claim | README 201: “When `2` is invertible in `k`” | repaired; the integer negative control is present |
| C01, end goal | README 10–13 names Frobenius Heisenberg basis and Grothendieck-ring theorems | partly repaired; current C02 |
| C02, claimed source arrangement | README 16: “The comparison theorems are those of Brundan–Ellis” | repaired; it identifies results, not an organizational template |
| C03, levels of equivalence | README 28: “as an equivalence of categories”; 32–34: “For strict targets” and “with supermodifications” | repaired |
| C04, Krull–Schmidt hypotheses | README 598: “Let `k` be a field and the Hom spaces of `A` finite-dimensional” | repaired; graded statement separately uses degreewise finiteness |
| C05, no section ids | README headings 0.1 through 6.5 | repaired: 35 numbered sections with needs |
| C06, pivotal-library comparison | README 719: “through `TauCeti.pivotalCategoryOfRightRigid`” | repaired with the one-object theorem |
| C07, understated description | Description’s “What it builds” includes Frobenius, symmetric algebra, diagrams, pivotality and Layer 6 | repaired |
| N01, undefined completeness | README 265–266: “every object of `A` is the target of an odd isomorphism” | repaired; the 2-categorical definition is also present |
| N02, Layer 5 sources | README 621–624 cites BE (1.2)–(1.3), Definition 2.1 and the two presentation/coherence suppliers | repaired |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EnrichedCategories §1.1.1 | main, line 84 | yes | unit-graded enriched transformations; odd degree is added here |
| 1.1 | EnrichedCategories §1.2.1 | main, line 112 | yes | braided tensor/opposite constructions |
| 1.1 | EnrichedCategories §1.3.1 | main, line 128 | yes | enriched equivalences |
| 1.2 | EnrichedCategories §3.2.1 | main, line 193 | yes | small-source enriched functor category; closed complete base required |
| 4.4 | GrothendieckEulerForms §1.4 | main, line 383 | yes | biadditivity and product maps |
| 4.4 | GrothendieckEulerForms §2.1 | main, line 426 | yes | split Grothendieck group |
| 4.4 | GrothendieckEulerForms §2.6 | main, line 542 | yes | integer-shift action |
| 4.4 | TwoKacMoodyAlgebras §0.4 | main, line 254 | yes | purely even comparison; actual proof inputs are pinned Krull–Schmidt results |
| 5.1 | TwoKacMoodyAlgebras §0.2 | main, line 203 | yes | free linear 2-computads |
| 5.1 | TwoKacMoodyAlgebras §0.3 | main, line 233 | yes | quotient presentations, homogeneous relations and inverse matrices |
| 5.1 | DiagrammaticCoherence §0.1 | main, line 166 | yes | tensor signatures |
| 5.1 | DiagrammaticCoherence §0.2 | main, section 0.2 | yes | congruences and quotients |
| 5.1 | DiagrammaticCoherence §0.3 | main, section 0.3 | yes | interpretations |
| 5.2 | DiagrammaticCoherence §2.1 | main, line 720 | yes | progressive planar comparison; signed extension owned here |
| 5.4 | DiagrammaticCoherence §4.1 | main, line 849 | yes | rigid coherence; super mates added here |
| 5.4 | DiagrammaticCoherence §5.1 | main, line 921 | yes | pivotal coherence; bicategorical and signed extensions added here |
| 5.5 | PivotalSpherical Conventions | main, line 68 | yes | primary right duals and monoidal double-dual isomorphism |

Source sample, using the explicitly cited arXiv v3 versions and their printed pages:

| sampled target | locator opened | support and qualification |
|---|---|---|
| 0.5 | No external locator supplied | Tensor-algebra quotient gives the stated square-zero universal property; `ℤ[x]/(2x²)` separates the alternative |
| 1.3 | BE Definitions 1.6–1.7, p. 6; Corollary 3.3, p. 17 | Π data and the negative supernaturality sign |
| 1.4 | BE Definition 1.10, p. 7; Lemma 4.1, p. 18; Theorem 4.3, p. 19 | Completeness criterion and Hom superequivalence; (4.2) has the index misprint below |
| 2.1 | BE Definition 1.4, pp. 4–5; Example 1.5, p. 5 | Tensor superfunctor, coherence and endofunctor examples |
| 2.3 | BE Theorem 1.15 and Definition 1.16, p. 9; Lemma 4.7, pp. 21–22 | Envelope signs and strict-target extension; formula exhaustively checked |
| 3.1 | BE Definitions 2.1–2.2, pp. 12–15; equivalence paragraph, p. 16 | General commutative ground ring, even coherence, SBim and Whitehead criterion |
| 3.3 | BE Definition 3.1, p. 16; Definition 4.4 and Lemma 4.5, pp. 19–20; Lemma 4.7, pp. 21–22; Theorem 4.9 and Remark 4.10, p. 23 | Strict-target extension supported; extension to supermodifications is explicitly proposed and made a target here |
| 3.5 | BE Theorem 5.3, pp. 26–27; Theorem 5.5 and Corollary 5.6, p. 30 | Corrected associated constructions; global 2-category overclaim is not imported |
| 4.1 | BE Definition 6.8, p. 33; BSW-F Definitions 2.1–2.2, p. 4, (2.15), p. 6, (2.17)–(2.18), pp. 6–7 | Independent integer shifts; BSW-F unsigned Π formula corrected |
| 4.4 | BE §1.5, pp. 9–10, §6, pp. 31–37; BSW-F (2.10)–(2.12), p. 5 | Even degree-zero K₀ convention; finiteness supplied by pinned Krull–Schmidt results |
| 5.1 | BE (1.2)–(1.3), pp. 4–5; cited supplier sections in table | General signed presentations extend the suppliers; no claim that BE supplies their full syntax construction |
| 5.2 | BE (1.3), p. 5; DiagrammaticCoherence §2.1 | Signed independent-feature interchange; reverse tensor sign recomputed |
| 5.3 | TwoKacMoodyAlgebras §0.3, reached through §5.1 | Homogeneous relations give homogeneous quotients; no separate external locator is asserted |
| 5.5 | PivotalSpherical Conventions and pinned one-object/duality declarations | Exact pairing orientation and pivotal natural monoidal isomorphism agree |
| 6.2 | BSW-F opening §6, p. 31; after Definition 6.3, p. 34; (6.15), p. 35 | Scalar extension/product; roadmap explicitly adds completion needed for the general projective comparison |

Additional source comparison: EGNO Theorem 2.8.5, printed pp. 36–38, constructs strictification by right-module endofunctors as used in §2.5. BSW-F (4.1)–(4.4), p. 11, Lemma 5.3, p. 22, and Remark 10.8, p. 49, were opened for the trace claim. Its (5.13)–(5.16), p. 23, and §3 support the pivotal diagram and free-symmetric tests.

Headline coverage: the README’s acceptance results are the envelope Hom superequivalences, the Π/associated comparisons, monoidal comparison and strictification, the strict-target 2-envelope comparison, their graded forms, the parity/shift K₀ structure, the pivotal presentation/comparison theorems, and the completed-product projective comparison. The graded central-unit trace-change theorem is stated in Lean. The remaining results need the missing super/Π/envelope, presentation or pivotal-bicategory constructions; the docstring identifies these groups, rather than replacing their conclusions by a weaker theorem. R02 concerns its attempt to prototype some of their carriers through admitted data.

Downstream use: envelope comparison, taken from the Summary and BE Theorem 4.3, 5 clauses: source supercategory → §1.1; small functor supercategory → §1.2; Π target → §1.3; envelope and restriction → §1.4; signed extension on transformations and Hom superequivalence → §1.4. The missing Π-envelope carrier prevents a native comparison signature at the pins; no arbitrary predicate substitutes for it.

Downstream use: signed diagram infrastructure for the Frobenius Heisenberg basis and Grothendieck-ring theorems, taken from the Summary and BSW-F, 6 clauses: coefficients and trace → §§0.2–0.5 (basis condition R01); monoidal actions → §§2.1, 6.1; shifts, idempotents and projectives → §§4.1–4.3; signed presentations and pivotality → §§5.1–5.5; scalar and symmetric products/localization → §§6.2–6.4; wreath presentation → §6.5. These are infrastructure clauses, not an assertion that this roadmap itself proves the Heisenberg basis theorem.

Downstream use: completed external product versus tensor-product projectives, taken from §6.2, 5 clauses: supercommutative base → §0.5 and §6.2; superalgebras → §0.2; projectives and parity/Karoubi completion → §4.3; signed Hom tensor product → §§1.1, 6.2; extension from regular modules through finite sums and retracts → §6.2. In the purely even `k×k` test the rank-two diagonal projective requires completion; the roadmap includes it. For BSW-F (6.15) itself, take `A=k`, `f=g=u(u−1)` and the block `m=n=1`: both cyclotomic algebras are `k×k`, giving that same example.

Overlap check: read TwoKacMoodyAlgebras and EnrichedCategories on main and in #6810, AbelianKacMoodyCategorifications in #9589, and TensorGroupActionsAndEquivariantization on main and in #6810/#7931; also DiagrammaticCoherence, GrothendieckEulerForms and PivotalSpherical on main. General enriched operations belong to EnrichedCategories; purely even presentations to TwoKacMoodyAlgebras; ordinary diagram coherence to DiagrammaticCoherence; ordinary split K₀ to GrothendieckEulerForms; pivotal monoidal structures to PivotalSpherical. This roadmap cites those owners and adds parity or bicategorical comparisons. TensorGroupActionsAndEquivariantization’s §4 construction `S(C)` and its algebra-module/crossed categories are the internal braided-category/VOA construction, not this roadmap’s general enrichment and Π-envelope theory. No competing owner of the new constructions was found in the supplied open work or readable board packages.

Source independence: 21 passages compared with 3 sources; no borrowed prose or example catalogue identified beyond formulas and standard terminology. Largest share: BE, 99 of 120 counted explicit locator introductions (grouped locators counted once; narrative cross-references excluded). Contents compared with BE: independent. BE’s §§2–6 run through 2-supercategories, Π structures, envelopes, associated constructions and grading; README Layers 1–3 regroup envelopes and comparisons by categorical dimension, with separate algebra, completion and presentation layers. Needs §§1.4→2.3, 1.5→2.4 and 2.4→3.4 account for that order.

Research link: Brundan–Ellis (2017) develops these comparisons for super Kac–Moody categorification. Brundan–Savage–Webster (2021) uses the diagrams, completions and products for Frobenius Heisenberg basis and Grothendieck-ring theorems. This is supported by the README Summary and BE’s introduction and BSW-F §§2–6, Theorems 7.2 and 10.5.

Scope: mainstream mathematics — BE: Comm. Math. Phys. 351 (2017), verified from [Brundan’s publication page](https://pages.uoregon.edu/brundan/) and BSW-F’s bibliography; BSW-F: J. Algebra 578 (2021), [publisher record](https://www.sciencedirect.com/science/article/pii/S002186932100137X); EGNO: AMS Mathematical Surveys and Monographs 205 (2015), [AMS review](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/) and author’s text. All are algebra/category theory.

Scope evidence: the targets are mathematical categorical comparison and universal-property statements. The central notions and results have the refereed/book sources above. Ben Webster, identified by the PR description, coauthors BSW-F; those contributions have a refereed source, while the Ellis repository has a different owner and is supplementary. The lowest rung meets pinned graded objects, graded tensor products, enriched categories and bicategories directly. No scope exception is needed.

## Not verifiable

- Publisher-version pagination and possible subsequent printed errata for BE and BSW-F were not compared; the mathematical checks use the arXiv v3 editions explicitly cited by the README.
- The claimed permission by private email for integrating `apellis/string-diagrams-lean` cannot be independently checked; its public README and repository metadata identify Apache-2.0.
- The external formalization was not rebuilt or audited theorem by theorem; its module catalogue and the associated-category sign implementation were read. This does not certify the entire proposed integration.

## Source issues

- **Misprint** in BE at (4.2), arXiv v3 p. 18: the source says the component at `Πᵃλ` ends with the parity-shift isomorphism indexed by `b`; it should be indexed by `a`, matching that component’s source; affects the proof.
- **Error** in BE at (5.2), arXiv v3 p. 24: the source says odd–odd associated composition uses `+ξ`; it should be `−ξ` with the fixed convention `ξ=ζζ`; affects a stated result.
- **Error** in BE at the proof of Lemma 5.1, arXiv v3 p. 24: the source says supernaturality introduces a negative sign for an even morphism; it should be a positive sign; affects the proof.
- **Error** in BE at (5.5) and the proof of Lemma 5.4, arXiv v3 pp. 27–29: the source says vertical odd–odd composition uses `+ξ` and horizontal composition uses `−ξ`; it should be vertical `−ξ` and horizontal `+ξ` under its fixed convention; affects a stated result.
- **Error** in BE at Definition 2.2(iii) and Theorem 5.5, arXiv v3 pp. 15 and 30: the source says 2-natural transformations are the 2-cells of a strict 2-category; it should be a structure with specified composites and whiskerings without strict interchange; affects a stated result.
- **Misprint** in BE at Corollary 5.6, arXiv v3 p. 30: the source says the compared supercategories have names prefixed by `2-`; it should be Π-supercategories and the 2-supercategory associated to Π-categories; affects nothing.
- **Error** in BE at the construction after Theorem 6.13, arXiv v3 p. 36: the source says two odd shifts simplify using `ξ`; it should be `−ξ`, as the degree-zero specialization shows; affects a stated result.
- **Error** in BSW-F after Definition 2.1, arXiv v3 p. 4: the source says Π shifts morphisms without a sign; it should be multiplied by `(-1)^(p(f)+r+s)` for the stated BE Π-supercategory convention; affects a stated result.
- **Error** in BSW-F at (6.15), arXiv v3 p. 35: the source says the raw pair-object tensor product is equivalent to all tensor-algebra projectives; it should be an equivalence after additive parity and idempotent completion, as the rank-two diagonal example shows; affects a stated result.

## For the human reviewers

- `TauCetiRoadmap/MonoidalSupercategories/README.md`, lines 846–847, asserts private permission to integrate Ellis’s formalization. The public repository is Apache-2.0; the stated email permission was not available to verify.
