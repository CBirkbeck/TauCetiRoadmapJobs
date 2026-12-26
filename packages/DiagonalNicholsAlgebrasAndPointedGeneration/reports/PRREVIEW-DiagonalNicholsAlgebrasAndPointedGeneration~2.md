# Review of DiagonalNicholsAlgebrasAndPointedGeneration (pull request #6822 at 643919a)
**Verdict:** needs changes

**Summary.** Changes are needed because the comparison with Cartan braid automorphisms omits the generic-parameter hypothesis of its supplier; small roots of unity make the proposed comparison unavailable. The five earlier blocking findings are repaired. There are three small corrections and no format notes; one source-notation question and the unread references remain for author or human verification.

## R01 (P2) — The Cartan braid-operator comparison needs the supplier's generic-parameter hypothesis

The comparison in §1.4 admits parameters for which its proposed target operators are not supplied. In `TauCetiRoadmap/DiagonalNicholsAlgebrasAndPointedGeneration/README.md`, lines 176–179, it says “For symmetric Cartan data” the diagonal operators specialize to those of QuantumEnvelopingAlgebras §2.1. That supplier explicitly assumes generic q (`TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md`, lines 571–574), and uses divided powers. Symmetry alone does not imply that assumption. For symmetric type A₂ at q=−1, the diagonal coefficients are q₁₁=q₂₂=1, q₁₂=q₂₁=−1. Thus q̃₁₂=1 and the defining minimum gives m₁₂=0, whereas the Cartan entry gives −a₁₂=1. The diagonal reflection fixes α₂; the Cartan reflection sends it to α₁+α₂. Also q−q⁻¹=0, so the supplier's double normalization is unavailable. In the symmetric bicharacter of symmetrizable B₂ at q=i, the divided-power denominator [2]ᵢ=i+i⁻¹ is zero.

State this comparison under the generic-parameter hypotheses of QuantumEnvelopingAlgebras §2.1, identifying the Cartan datum and coefficient specialization, and cite that section in §1.4's `*Needs:*` line. Keep the general diagonal operators and their small-order cases at their existing generality.

## C01 — The odd-dimensional paper has different authors

The reference at `TauCetiRoadmap/DiagonalNicholsAlgebrasAndPointedGeneration/README.md`, lines 466–468, attributes arXiv:2411.02304 to Andruskiewitsch, Angiono and García Iglesias. Its title page names Nicolás Andruskiewitsch, István Heckenberger and Leandro Vendramin. Replace the author list; the paper's Theorem 1.1 supports the separately scoped context in §4.3.

## C02 — The algebra roadmap is missing its core classification

`TauCetiRoadmap/DiagonalNicholsAlgebrasAndPointedGeneration/metadata.toml`, line 1, contains only `topic = "math.QA"`. Its targets are algebra, so add `core = true` after that line; otherwise workers choosing core roadmaps skip it.

## C03 — Three surviving source pointers do not identify the intended printed result

In `TauCetiRoadmap/DiagonalNicholsAlgebrasAndPointedGeneration/README.md`, replace the TeX line range at lines 270–271 with the definition after Theorem 3.1 and Proposition 3.3, printed pages 16–17 of arXiv:1104.0268v4. Replace the TeX label in §4.2, line 370, with Theorem 3.1, equation (44); the equation numbers already used in §2.1 also make the “prefixed eqn:” wording at line 244 unnecessary. Finally, the reference at line 454 needs Theorem 19 alongside Theorem 16 of arXiv:math/0605795: Theorem 16 covers rank four, while Theorem 19 covers the higher ranks promised in §1.3. These are locator corrections, not changes to the targets.

## Questions for the author

- In §2.1, lines 203–204, what source definition identifies G′₄ and G′₆ with all nontrivial fourth and sixth roots? I found the primed notation in Angiono's equation (57) and Lemma 4.8(ii), but no definition in arXiv:1104.0268v4. Its Lemma 4.8(ii) proof uses q³≠1, which is not automatic for a nontrivial sixth root. Please identify the intended set and its locator; I could not certify this interpretation from the text read.

## Verified sound

Earlier findings, checked against this head before the full review:

| earlier finding | passage at this head | disposition |
| --- | --- | --- |
| R01, missing relations and guards | §2.1: “The exhaustive catalogue is below”, followed by (40)–(68), lines 202–237 | repaired: all 29 formulas and guards are present; the primed-root interpretation remains a question above |
| R02, computational target | §2.3: “Prove that the reflection orbit is finite” and “this finite-orbit and finite-graded-piece theorem”, lines 282–287 | repaired: mathematical assertions replace the procedure |
| R03, absent headline | `Suggested.lean`, lines 30–36: `pointed_generation`, with native Hopf, pointedness and abelian-grouplike hypotheses | repaired; elaborates |
| R04, duplicated symmetric construction | §0.2: “compare this construction with QuantumEnvelopingAlgebras §1.0”, lines 91–96 | ownership repaired; the added braid comparison has the new hypothesis defect R01 |
| R05, incorrect Yetter–Drinfeld supplier | §0.1 cites NonsymmetricTannakaReconstruction §5.4; §0.3 says “finite-double factorization and cross relation only” | repaired; both suppliers opened |

Earlier C01 is settled by the explicit sanity-check designation in the module docstring; the five one-tactic probes still close. Earlier C02 is settled by consuming the supplier results. Earlier C03 is partly repaired, with the remaining printed-locator corrections in C03 above. Earlier N01 is repaired. The earlier questions now have an explicit intermediate quotient and an odd-dimensional-paper reference.

The following values were recomputed. Degrees use the ordered indices i,j,k,l; a zero relation is tested as a homogeneous expression intended to vanish in the quotient, not asserted to vanish in the tensor algebra.

| statement | instances tried | left/construction value | right/comparison value | result; change |
| --- | --- | --- | --- | --- |
| 0.1 lattice bicharacter and its two laws | q₁₂=2,q₂₁=3,q₁₁=q₂₂=1 | χ(e₁+e₂,e₁)=3; χ(e₁,e₁+e₂)=2 | 1·3=3; 1·2=2 | agrees |
| 0.1 inverse and braid relation | asymmetric pair; triple i,j,k | c² on x₁⊗x₂ has scalar 6; triple scalar qᵢⱼqᵢₖqⱼₖ | inverse uses qⱼᵢ⁻¹; reverse braid word has same triple scalar | excludes an involutive or transposed convention |
| 0.1 zero rank and negative exponents | empty I; −e₁,e₂ | empty product 1; χ(−e₁,e₂)=1/2 | multiplicative identity 1; χ(e₁,e₂)⁻¹=1/2 | agrees |
| 0.2 tensor Hopf algebra and symmetrizer | rank one q=−1; rank two 2,3 | mixed coefficient of Δ(x²):0; degree-two determinant −5 | 1+q=0; 1−q₁₂q₂₁=−5 | x² primitive; rank-two mixed kernel zero |
| 0.2 pairing and derivations | symmetric rank one q=−1; n=2 | derivative coefficient (2)₋₁=0; pairing on x² is zero | x² lies in radical; quotient basis 1,x | agrees with symmetric supplier |
| 0.3 Cartan minimum | q̃=1; qᵢᵢ=−1,q̃=2 | minimum 0; values at n=0,1 are −1,0 | m=0; m=1 | agrees; qᵢᵢ=1,q̃=2 has no minimum in char.0 |
| 0.3 double conventions | Eᵢ,Fⱼ; i≠j and i=j | commutator 0; Kᵢ−Lᵢ | Ang11 Definition 2.1: 0; Kᵢ−Lᵢ | separate toral generators retained |
| 1.1 reflections | A₂; apply s₁ twice | α₁↦−α₁; α₂↦α₁+α₂ | second application gives α₁,α₂ | involution; changing object required |
| 1.2 PBW and Hilbert series | rank zero; one root of order 3; q=1 | 1; 1+t+t²; Σₙtⁿ | dimensions 1,3,∞ | finite roots do not imply finite dimension |
| 1.3 arithmetic-root classification | disconnected rank two, q₁₁=−1,q₂₂=1,q̃=1 | positive roots {α₁,α₂}; heights 2,∞ | finite root set; infinite Nichols dimension | separates classification from dimension |
| 1.4 Cartan comparison | A₂ parameter q=−1 | diagonal m₁₂=0; s₁α₂=α₂ | classical −a₁₂=1; s₁α₂=α₁+α₂ | R01 |
| 1.4 divided-power normalization | B₂, d=(1,2), q=i | [2]ᵢ=i−i=0 | proposed E₁²/[2]ᵢ! has zero denominator | R01 |
| 1.4 Cartan-vertex condition | A₂, q primitive fifth root | (q²)¹q⁻²=1 | required scalar 1 | Cartan condition agrees |
| 2.1 relation (40) | root α, height N | degree Nα; self-braiding qα^(N²)=1 | (qα^N)^N=1 | power convention agrees |
| 2.1 relation (41) | m=1 | degree 2i+j | degree (m+1)i+j=2i+j | formula and guard match source |
| 2.1 relation (42) | qᵢᵢ=−1, non-Cartan vertex | degree 2i; Δ(xᵢ²) mixed coefficient 0 | Nᵢ=2; 1+qᵢᵢ=0 | agrees |
| 2.1 relation (43) | qᵢᵢ=qⱼⱼ=q̃ᵢⱼ=−1 | χ(i+j,i+j)=−1; square degree 2i+2j | root height 2; same degree | extra-vertex guard retained |
| 2.1 relation (44) | §4.2, q of order 5 | qⱼⱼ=−1; q̃ᵢⱼq̃ⱼₖ=1; degree i+2j+k | q̃ᵢₖ=1; q̃ᵢⱼ≠−1; same degree | all guards hold |
| 2.1 relation (45) | add degrees of two factors | (2i+j)+(i+j)=3i+2j | every expanded word:3i+2j | formula and alternatives match |
| 2.1 relation (46) | add degrees | (2i+j+k)+(i+j)=3i+2j+k | expanded words:3i+2j+k | both alternatives match |
| 2.1 relation (47) | three summands | i+j+k | bracket and product each i+j+k | denominator guard q̃ᵢₖ≠1 present |
| 2.1 relation (48) | three factors, five alternatives | (i+j)+(i+j+k)+j=2i+3j+k | expanded words:2i+3j+k | all five guards match |
| 2.1 relation (49) | four factors | 2(i+j)+(i+j+k)+j=3i+4j+k | expanded words:3i+4j+k | source formula agrees |
| 2.1 relation (50) | iterated bracket | (i+j+k)+2j=i+3j+k | expanded words:i+3j+k | comma repaired |
| 2.1 relation (51) | three factors | (2i+j)+(2i+j+k)+(i+j)=5i+3j+k | expanded words:5i+3j+k | source formula agrees |
| 2.1 relation (52) | both summands | i+2j+2k | i+2j+2k | 1+q̃ⱼₖ nonzero retained |
| 2.1 relation (53) | three outer j factors | i+4j+k | expanded words:i+4j+k | source formula agrees |
| 2.1 relation (54) | two factors | (i+j)+(i+j+k)=2i+2j+k | expanded words:2i+2j+k | source guard agrees |
| 2.1 relation (55) | three summands | i+2j+k | both other terms:i+2j+k | coefficients match source |
| 2.1 relation (56) | four factors | (i+j+k+l)+k+j+k=i+2j+3k+l | expanded words:i+2j+3k+l | source guard agrees |
| 2.1 relation (57) | three bracket factors | (i+j+k)+(i+j+2k+l)+(j+k)=2i+3j+4k+l | expanded words:2i+3j+4k+l | formula matches; primed-root meaning unverified |
| 2.1 relation (58) | three bracket factors | (i+2j+k)+(i+2j+k+l)+(j+k)=2i+5j+3k+l | expanded words:2i+5j+3k+l | source formula agrees |
| 2.1 relation (59) | both summands | i+2j+2k+l | i+2j+2k+l | both alternatives match |
| 2.1 relation (60) | three summands | 3i+j+k | other terms:3i+j+k | coefficients match |
| 2.1 relation (61) | two factors | (2i+j+k)+(i+j+k)=3i+2j+2k | expanded words:3i+2j+2k | source formula agrees |
| 2.1 relation (62) | bracket versus square | i+(i+j)+j=2i+2j | 2(i+j)=2i+2j | cleared denominator and guards agree |
| 2.1 relation (63) | bracket versus square | i+(3i+2j)=4i+2j | 2(2i+j)=4i+2j | coefficient and denominator guard agree |
| 2.1 relation (64) | recursive root vector | (3i+2j)+(i+j)=4i+3j | displayed root degree:4i+3j | nonmembership guard retained |
| 2.1 relation (65) | two factors | (2i+j)+(3i+2j)=5i+3j | expanded words:5i+3j | source guard agrees |
| 2.1 relation (66) | recursive root vector | (4i+3j)+(i+j)=5i+4j | displayed root degree:5i+4j | nonmembership guard retained |
| 2.1 relation (67) | three factors | (3i+j)+2(2i+j)=7i+3j | expanded words:7i+3j | inner braided convention made explicit |
| 2.1 relation (68) | bracket versus square | (2i+j)+(4i+3j)=6i+4j | 2(3i+2j)=6i+4j | a,b,ζ and denominator transcribed correctly |
| 2.2 presentation and intermediate quotient | rank one q=−1 | omit (40):k[x]; impose it:k[x]/(x²) | dimensions ∞ and 2 | quotient distinction correct |
| 2.3 finite pieces and base change | rank-one q=−1; degree d≥0 | dim T(V)ᵈ=1; reflection orbit one bicharacter | finite pieces; extended quotient dimension 2 | no algorithm required |
| 3.1 least missing relation | k[x]→k[x]/(x²), q=−1 | Δ(x²)=x²⊗1+1⊗x² | reduced coproduct 0 | minimal element primitive |
| 3.1 nonminimal negative control | x³ in same kernel | reduced coproduct x²⊗x+x⊗x² | nonzero in k[x]⊗k[x] | minimality essential |
| 3.2 finite pre-Nichols rigidity | exterior algebra q=−1; rank zero | dimensions 2 and 1; quotient kernel 0 | B(V) dimensions 2 and 1 | conclusion agrees |
| 3.2 primitive-power exclusion | root height N | χ(Nα,Nα)=qα^(N²)=1 | nonzero primitive generates polynomial algebra in char.0 | finite-dimensional contradiction |
| 3.3 pointed generation | k[C₂]; H=k | adjoin grouplikes has dimension 2; respectively 1 | dim H=2; respectively 1 | headline holds in controls |
| 3.3 abelian hypothesis | group algebra k[S₃] | (12)(23)≠(23)(12) | `hab` requires equality | excluded; no implicit commutativity assumed |
| pointed predicate | k[C₂]; matrix coalgebra M₂(k)* | simple subcoalgebra dimensions 1; respectively 4 | required dimension 1 | true; false |
| 4.1 quantum linear spaces | orders 2,3; q̃₁₂=1 | basis exponents 0≤a<2,0≤b<3:6 | product of heights 2·3=6 | agrees |
| 4.2 A₂ | q order 3 or 5 | three root heights 3 or 5 | dimensions 27 or 125=N³ | agrees |
| 4.2 super rank three | q order 5 | self-braidings q,−1,q⁻¹,−1,−1,−1 | heights 5,2,5,2,2,2; product 400 | agrees |
| 4.2 missing extra relation | degree i+2j+k | self-braiding q·q⁻¹·q⁻²·q²=1 | new primitive would have infinite polynomial powers | explains necessary relation (44) |
| 4.3 characteristic boundary | trivial braiding over F₂,F₃ | Δ(xᵖ) mixed binomial coefficients 0; dimensions 2,3 | xᵖ primitive; finite polynomial quotient | char.0 argument cannot extend |
| 4.3 two liftings | C₄, gx=−xg | Δ(x²)=x²⊗1+g²⊗x² | Δ(1−g²)=(1−g²)⊗1+g²⊗(1−g²) | relation is a Hopf relation |
| 4.3 nonisomorphism | μ=0 versus μ=1 | both dimensions 8; radical dimensions 4 versus 2 | semisimple quotients have dimensions 4 versus 6 | distinct algebras, hence distinct Hopf algebras |
| Lean quantum integer/geometric identity | n=0; q=0,n=2; q=1,n=2 | sums 0,1,2; products 0,−1,0 | qⁿ−1:0,−1,0 | no division or lost boundary case |
| Lean commutator | u=v=1; q=0,1,−1 | 1−q:1,0,2 | algebraMap(1−q):1,0,2 | scalar normalization agrees |
| all five Lean sanity theorems | one tactic each | both product laws:`simp`; geometric:`mul_geom_sum`; two evaluations:`simp` | five closed goals | already marked sanity checks; no renewed padding remark |

Cross-roadmap citations were resolved at main, except the new supplier CoalgebraFiltrationsAndChevalley at pull request #6418, head 831061e. A range below is one citation, with each section in the range opened.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | HopfologicalAlgebra §7.3 | main | yes | diagonal bicharacter ambient |
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | main | yes | general left-left Yetter–Drinfeld category |
| 0.1 | CoalgebraFiltrationsAndChevalley §3.1 | #6418 | yes | tensor and Nichols objects |
| 0.2 | CoalgebraFiltrationsAndChevalley §3.1 | #6418 | yes | braided tensor algebra and Nichols quotient |
| 0.2 | QuantumEnvelopingAlgebras §§1.0, 1.4 | main | yes, with its stated coefficient hypotheses | symmetric radical quotient, derivatives and paired halves |
| 0.2 | NonsymmetricTannakaReconstruction §5.4 | main | yes | braided ambient |
| 0.3 | HopfBraidingAndDoubles §3.1 | main | yes | finite-double comparison only |
| 1.4 | QuantumEnvelopingAlgebras §2.1 | main | only for generic parameter | prose citation; missing from Needs; R01 |
| 3.2 | CoalgebraFiltrationsAndChevalley §3.1 | #6418 | yes | canonical pre-Nichols-to-Nichols map |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | main | yes | YD realization |
| 3.3 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3 | #6418 | yes | pointedness, diagram, primitive layer, filtered generation |
| 4.1 | HopfologicalAlgebra §7.3 | main | yes | one-generator and Taft examples |
| 4.1 | CoalgebraFiltrationsAndChevalley §3.2 | #6418 | yes | bosonization |
| 4.3 | CoalgebraFiltrationsAndChevalley §3.3 | #6418 | yes | characteristic-p control |

Downstream use: presentation (§2.2, opening Summary), 5 clauses: finite-dimensional diagonal V → §0.1; finite arithmetic roots → §1.1; Nichols quotient → CoalgebraFiltrationsAndChevalley §3.1; exact relation ideal → §2.1; canonical graded Hopf comparison → §2.2. Module docstring names this headline and its missing native YD/Nichols carriers.

Downstream use: finite pre-Nichols rigidity (§3.2, opening Summary), 6 clauses: finite abelian Γ → §3.2; characteristic-zero algebraically closed field → Conventions; YD category → NonsymmetricTannakaReconstruction §5.4; S₀=k and generation by S₁ → §3.2; finite dimension → §3.2; canonical isomorphism S→B(S₁) → CoalgebraFiltrationsAndChevalley §3.1 and §§3.1–3.2 here. Module docstring names the missing carriers.

Downstream use: pointed generation (§3.3, opening Summary), 7 clauses: algebraically closed characteristic-zero field → Conventions and explicit Lean binders; finite-dimensional Hopf algebra → Mathlib `HopfAlgebra`, `FiniteDimensional`; pointedness → `IsPointedCoalgebra` using native subcoalgebra atoms; abelian grouplikes → explicit `hab`; skew primitives → `Coalgebra.IsSkewPrimitiveElem`; diagram/graded dual route → CoalgebraFiltrationsAndChevalley §§3.1–3.3 and §3.3 here; algebra generation → native `Algebra.adjoin = ⊤`. The actual signature elaborates; all ten `#check @...` signatures retain their required binders. The headline does not close by `simp`.

- Source sample: all 16 numbered sections read, including the 15 seeded targets and §0.3; all 29 relations compared with Ang11 Theorem 3.1, pp.14–16. Additional precise checks: Ang11 Definition 1.1, Proposition 1.2, (6)–(11), Theorem 1.13, Corollary 1.15, Definitions 1.16–1.17, Proposition 1.21/(17), Theorem 1.25, Definition 2.1, Proposition 2.3, Definition 2.6, Theorem 2.9, Lemma 3.2, Proposition 3.3, Proposition 4.1, Lemmas 4.2–4.12, Theorems 4.13 and 4.15; Hec04 Theorem 4/Figure 1; Hec05 Theorem 12/Table 2; Hec06 Theorems 16 and 19; Ang10 Theorem 3.9; Kh99 Definition 7/Theorem 2; Hec10 preprint Lemmas 6.5–6.6 and Theorem 6.11; AHV24 Theorem 1.1. Published-version and notation limits are recorded below.
- Native declarations opened at the pins: `IsGroupLikeElem` (`Mathlib/RingTheory/Coalgebra/GroupLike.lean`:40), `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`:48), `TauCeti.Subcoalgebra` (`TauCeti/Algebra/Coalgebra/Subcoalgebra/Basic.lean`:50), `mul_geom_sum` (`Mathlib/Algebra/Ring/GeomSum.lean`:238), and `TauCeti.quantumInteger` (`TauCeti/QuantumGroups/QuantumInteger/Basic.lean`:177). The latter is the symmetric quantum integer, not this roadmap's geometric sum. No native YD/Nichols carrier found at either pin.
- Cross-roadmap audit: 14 citations in the table, including the prose-only comparator; all five named suppliers opened. Main/open object searches and board-package searches found no second owner of this roadmap's headline results. No base roadmap exists to preserve or re-plan.
- Automatic checks: targeted build and supplier-gap check have no reported failure; dependency and section checks rerun successfully. The only failed text check is the two uses of “catalogue”, set aside below. No outside-folder change, sorried data, forbidden option or import, or fingerprint transition.
- Direct elaboration: original file succeeds with six `sorry` warnings only. A copy with the five one-tactic proofs and ten fully explicit `#check` commands succeeds with just the headline's `sorry`; no binder was lost. A separate `simp` probe leaves the genuine generation goal unsolved.
- Pull-request text: title and description match a new 16-section roadmap, the 29 relation families, native generation signature and added supplier citations. No removed base sections or undeclared outside-folder changes; the description's reference to a prior section-check failure is historical, not a claim that this head fails.
- Scope tests: the field is Hopf/quantum algebra. Angiono's presentation and generation results are refereed; Kharchenko's PBW theorem is in Algebra and Logic 38 (1999), Heckenberger's Lusztig operators in Journal of Algebra 323 (2010), as their papers/bibliographies record. The cited researchers are Angiono, Heckenberger, Kharchenko, Rosso, Andruskiewitsch, Vendramin and EGNO's authors; no cited manuscript or repository is attributed to jcguu95. Ang11's introduction connects the endpoints to pointed-Hopf classification and quantum groups. The starting level is the native tensor/Hopf/coalgebra APIs plus the explicitly cited YD/Nichols suppliers, not an isolated upper-level theory.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 140 roadmaps, 692 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CoalgebraFiltrationsAndChevalley (#6418 at 831061e)
sections: 0 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, NicholsObstructionsAndIntegralReduction, CoalgebraFiltrationsAndChevalley, ReducedYetterDrinfeldPrimeRibbonCategories, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories and QuantumEnvelopingAlgebras from the three closest lists, plus OddOrderNicholsSupport, HopfologicalAlgebra and NonsymmetricTannakaReconstruction. Owners: general YD/bosonization → NonsymmetricTannakaReconstruction §5.4; general Nichols quotient/coradical diagram → CoalgebraFiltrationsAndChevalley §§3.1–3.3; rank-one diagonal examples → HopfologicalAlgebra §7.3; symmetric half and Cartan operators → QuantumEnvelopingAlgebras §§1.0, 2.1; finite doubles → HopfBraidingAndDoubles §3.1; generic representation categories → GenericQuantumGroupTensorCategories; principal liftings → PrincipalDiagonalHopfLiftings; integral/nonabelian obstructions → NicholsObstructionsAndIntegralReduction; arithmetic rigidity → ArithmeticNicholsRigidity; reduced ribbon quotient → ReducedYetterDrinfeldPrimeRibbonCategories; odd-group support → OddOrderNicholsSupport. This roadmap owns general diagonal characteristic-zero roots, presentations and the abelian generation argument. The later roadmaps cite that ownership; the present lifting examples are controls, not a second lifting classification.

Source independence: 21 prose comparisons across 8 legally read texts, plus all 29 forced relation formulas; no copied prose identified. Ang11 has the largest share: all 29 equation locators and explicit citations in 8 of the 16 numbered sections. Its contents were read: PBW precedes roots there, doubles occupy its Lusztig section, and it has no counterpart to this roadmap's independent classification/control layers. The order presentation → rigidity → generation is forced by §§2.2, 3.2 and 3.3. The relation table enumerates one theorem's mathematical cases, not a source's expository table of contents.

Research link: Angiono's 2013 presentation and abelian pointed-generation theorems serve the lifting/classification programme for pointed Hopf algebras and quantum groups; his introduction states this connection. Heckenberger's 2009 arithmetic-root classification supplies its finite-root input. These are the roadmap's own stated endpoints, not an inferred application.

Scope: mainstream mathematics — Hopf algebra; Angiono, Journal für die reine und angewandte Mathematik 683 (2013), and JEMS 17 (2015); Heckenberger, Advances in Mathematics 220 (2009). Publisher records verify these venues and the headline presentation, PBW and classification literature; generation is Angiono's Theorem 4.15.

Publication evidence: [Angiono, Crelle 683 publisher contents](https://www.degruyterbrill.com/document/doi/10.1515/crelle-2013-masthead683/html), [Angiono, JEMS publisher page](https://ems.press/journals/jems/articles/11843), [Heckenberger, Advances publisher page](https://www.sciencedirect.com/science/article/pii/S0001870808002296). The personal-mathematics test uses the authors printed on the legally read papers, not a supposition about the contributor's identity. No maintainer scope exception is needed.

## Not verifiable

- The interpretation of G′₄∪G′₆ in Ang11 (57), p.15, and Lemma 4.8(ii), p.48: no definition found in the legal v4 text; question above.
- The published numbering of Heckenberger's Lemma 6.5/Theorem 6.12: the source service obtained arXiv:0710.4521v2, whose isomorphism theorem is 6.11 and whose 6.12 is a setting; no legal published full text found. Ang11 Theorem 2.9 independently states the operators and cites the published numbers.
- Rosso's unspecified “quantum-shuffle PBW construction”: no exact work/locator in the README; the service's search for the 1998 quantum-shuffle article returned an uncertified paywalled source. Angiono and Kharchenko's accessible PBW statements were checked, not that proof route.
- EGNO §§5.11 and 8.25: the source service found no readable legal text; AMS metadata was available, but the cited sections were not. The README uses them for motivation only.

Automatic checks set aside as false positives: “catalogue” in README lines 202 and 250 denotes the mathematical relation list, not process residue.

## Source issues

- **Misprint** in Ang11 at Theorem 3.1, equation (50), printed page 14: the source says the outer bracket's arguments without a separating comma; it should be the braided commutator of the inner bracket with x_j; affects nothing.
- **Misprint** in Ang11 at Theorem 3.1, equation (67), printed page 16: the source says the inner commutator without its braided subscript; it should be marked as a braided commutator consistently with the relation convention; affects nothing.
- **Misprint** in Ang11 at Lemma 4.12(v), printed page 50: the source says Q₃₃ contains q_ij to exponent 12 and q_ji to exponent 20; it should be exponent 20 for both, since the degree is 5α_i+4α_j; affects the proof.

## For the human reviewers

- The Rosso proof-route citation in README §1.2 identifies no particular text; neither it nor EGNO's motivational sections was independently read. Angiono and Kharchenko provide the checked PBW statements. Source access limits do not affect the verified scope decision.
