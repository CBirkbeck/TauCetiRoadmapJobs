# Review of SecondOrderConservation (pull request #10924 at 40d4df9)
**Verdict:** needs changes

**Summary.** Changes are needed because the eight basic axioms admit a countermodel to the proposed Σ⁰₁-conservativity theorem, and the abstract forcing truth lemma fails on arbitrary structures. The oracle truth predicate needs a coding hypothesis, two examples fail, and several proof steps and headline signatures need repair. There are ten findings, three small corrections and one format note. Human reviewers still need to check the source texts, which were unavailable.

## R01 (P1) — The eight basic axioms do not imply even the true atomic sentence 0 + 1 = 1.

This refutes `isSigma01Conservative_of_standardModel` in Suggested.lean, lines 517–524, and §1.1, line 145. Take T₁ to be the basic axioms and T₂ to add ∀x, 0 + x = x, as in §1.2, line 161. The standard model satisfies T₂. On ℕ × {0,1} with set family {∅}, interpret zero by (0,0), one by (1,1), addition by (m,i) + (n,j) = (m+n,i), multiplication by (mn,0), and order by m < n and i = j. Successor increments the first coordinate and preserves the tag. I verified all eight axioms and 0 + 1 = (1,0) ≠ (1,1) in Lean using `TauCeti/SecondOrderArithmetic/Subsystems/Basic.lean`, lines 336 and 367–410. The equation belongs to Σ⁰₁ by `IsArithLevel.of_isSigma00`.

The same example defeats the numeral cut in §0.2, line 79, and bounded absoluteness in §0.3, line 98. The range skips (1,0) since `Syntax/L2.lean`, lines 384–387, interprets numeral 1 by the constant. Add 0 + 1 = 1 to the base for these claims and the finite separation. This identifies the numeral chain with the successor orbit, on which the recursion axioms give standard arithmetic and standard initial segments. For the finite separation, changing one to (1,0) still falsifies 0 + x = x at (0,1). The PA application already has the extra equation.

## R02 (P1) — The forcing truth lemma fails on the arbitrary L₂-structures allowed in §2.1.

The generic set at line 195 uses `SeqAt` alone, but forcing at line 196 also tests the length. Use the two-element carrier {0,1} with the indicated constants, addition constantly 1, multiplication constantly 0, strict comparison interpreted as inequality, and sets {∅}. Take a singleton forcing order with V = 1 and length 0. Every n is ≤ 0. In `TauCetiRoadmap/SecondOrderArithmetic/Suggested.lean`, lines 759–761 and 1366–1420, every pair is 1. The triple k = m = n = 0 canonically codes 1 since 0 codes no triple. Its β-membership holds precisely at 1. The only index and value below 0 are both 1, so `IsBinarySeqCode 1 0` and the self-prefix test hold.

Yet `SeqAt 1 0 1` holds too. The unique filter decides every formula and puts 0 in G, while 0 < 0 is false, so no condition forces 0 ∈ G. Require RCA₀ for this coding interface, as in SecondOrderArithmetic §2.3, or assume explicit entry-range and prefix-coherence laws sufficient for the truth lemma.

## R03 (P2) — First-order PA does not give coded prefixes for an arbitrary oracle.

In §0.3, lines 94–96, the stated finite-prefix form cannot recover even x ∈ A for unrestricted A. In a nonstandard PA model let A be the standard cut and let B add one nonstandard element b to A. Both have exactly the same coded prefixes. A prefix of nonstandard length for either would code the standard cut below a nonstandard bound smaller than b, contradicting induction with the code as a number parameter. Hence the existential prefix test gives the same answer at b for both oracles, while membership differs.

State the PA biconditionals for set-free formulas and require coded initial segments of every internal length for the oracle version, with the corresponding arithmetic base. In §2.3 use the prefixes constructed at line 225 to justify this application before deriving induction with G.

## R04 (P2) — An arbitrary singleton set family need not admit the ACA₀ extension in the example.

In the first example after §1.3, line 177, take the sole set to be the standard cut of a nonstandard PA model. It contains zero and is successor-closed but omits every nonstandard element. Thus the atomic membership induction instance already fails, and every ω-extension retains the counterexample to `setInd`. Use the displayed {∅} or require the sole set to be arithmetically definable in the first-order model.

## R05 (P2) — The K₂ example needs a nonstandard definable element.

Line 178 does not follow for an arbitrary nonstandard PA model M. Take a proper elementary extension of ℕ. Every uniquely parameter-free definable element of M is standard, since the same existence and uniqueness sentence holds in ℕ and its witness transfers back. Thus K₂(M,∅) = ℕ, and its Δ⁰₁ expansion satisfies BΣ⁰₂. Specify the model of §0.3 with a nonstandard parameter-free Σ⁰₀-definable element, as at line 123.

## R06 (P2) — The diagonal sentence must be put in the promised syntactic class before its code is taken.

In §1.2, line 161, the literal negation of an existential is not a prenex Π⁰ₖ formula. In `TauCeti/SecondOrderArithmetic/Syntax/Basic.lean`, lines 168–172, it has an outer implication to falsum with a negated universal as antecedent. This is neither an unbounded universal nor the existential pattern in `Syntax/Hierarchy.lean`, lines 293–309. When the existential is unbounded it is not a bounded matrix either. First prenex the positive existential with the conjunction, then apply `pushNot` to obtain θ, and take c to be the code of that normalized θ. Substitution then produces the required Π⁰ₖ witness with the indicated code.

## R07 (P2) — Adding ¬Con(PA) cannot witness Π⁰ₖ-conservativity over PA for k ≥ 2.

The proposed converse example at lines 12 and 161 adds a Σ⁰₁ sentence, hence already a Π⁰₂ sentence by `IsArithLevel.lift` in `TauCeti/SecondOrderArithmetic/Syntax/Hierarchy.lean`, lines 293–303. It is false in ℕ, so PA does not entail it, whereas the extension does. Restrict this particular example to k = 1.

## R08 (P2) — The cited computation trace gives halting domains without the output tests used in §2.2.

Line 211 uses two bounded traces distinguishing outputs 0 and 1. `TauCetiRoadmap/SecondOrderArithmetic/README.md`, line 232, translates an oracle program’s domain. Two programs returning different constants on every input have identical domains. The identification with the diagonal fibres needs a choice of programs and enumeration.

Use `TauCeti.rePred_mem_diagonalFiber` and `TauCeti.computablyInseparable_diagonalFiber` in `TauCeti/Computability/Inseparable.lean`, lines 167–174. Apply the cited §3.1 bridge to the two c.e. sets with empty oracle, eliminate empty-oracle atoms and pack witnesses into single numbers. Use the resulting bounded matrices in the race at line 211. Their domains are disjoint in ℕ, which suffices there. Likewise specify the empty oracle and the diagonal input for the domain trace at lines 98 and 282.

## R09 (P2) — The acceptance test omits the induction-to-bounding half of the headline chain.

Lines 7 and 65–71 promise both implications and the induction equivalences. Suggested.lean, lines 438–441, states only bounding-to-induction. The other implication and the induction duality elaborate with the same hypotheses at the pin, as does the separate Π¹₁ conservation result of §1.3, line 171. Include the missing headline signatures. These probes needed no extra carriers.

```lean
example {N : Type w} [L2.Structure N] {M : TauCeti.SecondOrder.Model N}
    (hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd 0) {k : ℕ}
    (hk : 1 ≤ k) (h : M ⊨ sigma0kInd k) : M ⊨ sigma0kBound k := by sorry
example {N : Type w} [L2.Structure N] {M : TauCeti.SecondOrder.Model N}
    (hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd 0) {k : ℕ} :
    (M ⊨ sigma0kInd k ↔ M ⊨ pi0kInd k) := by sorry
example : IsPi11Conservative ACA0 (basicAxioms ∪ ⋃ k, sigma0kInd k) := by sorry
```

## R10 (P2) — The semiregular-cut signature stops before the coded model of WKL₀.

Suggested.lean, lines 418–421, only supplies a cut. The assertion about its coded subsets in the headline at line 10 and §3.2, line 269, is essential to Friedman's theorem. Add that implication too. This probe elaborated using the existing reduct and the same separation equivalence as the other WKL₀ signatures.

```lean
example {M : Type} [Arithmetic.PRALang.Structure M] (hM : M ⊨ Arithmetic.PRA)
    {I : Set M} (hI : Arithmetic.PRALang.IsSemiregularCut I) :
    letI : arith.Structure M := Arithmetic.PRALang.toArithStructure
    ∃ S : arith.Substructure M, (S : Set M) = I ∧
      ∃ A : TauCeti.SecondOrder.Model S,
        (∀ X : Set S, X ∈ A.sets ↔ ∃ Y : Set M, Arithmetic.PRALang.IsMFinite Y ∧
          X = Subtype.val ⁻¹' Y) ∧ A ⊨ (RCA0 ∪ sigma01Sep) := by sorry
```

## C01 — Seven admitted statements reduce to definitions or immediate specializations.

In Suggested.lean, lines 476–509, the six conservativity rules closed with single `exact` terms applying the hypotheses, with `IsArithLevel.lift` or `lift_same` for the four level changes. Line 652 closed with `exact WKL0_sigma0kBound_isPi11Conservative (n := 2) (by decide)`. Keep them as README consequences or mark them as sanity checks.

## C02 — The evaluation table should be an explicit argument of the bounded checker.

At line 96, say that the Σ⁰₀ predicate checks a supplied evaluation table and the Σ⁰₁ definition quantifies over that table. This distinguishes it from a uniform bounded truth predicate U(e,x) for all one-variable bounded formulas, which would fail on the code of ¬U(x,x).

## C03 — The description counts public declarations only.

The verification paragraph says “72 declarations, 0 missing from `README.md`”. There are 76 including the four private helpers at lines 83, 88, 93 and 282. Say “72 public declarations” to make the count reproducible.

## N01 — The reduct is installed with a local instance inside the signature.

At Suggested.lean line 428, a section-local instance using `PRALang.toArithStructure` would keep `letI` out of the theorem statement and preserve the intended reduct.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 arithmetic and induction | φ(x) is x < 2, no parameters | base true, step false at 1, conclusion false, implication true | matches | — |
| 0.1 collection | y = x, z = 0, 2 | empty range admits w = 0, range {0,1} needs w ≥ 2 | matches | — |
| 0.1 Parsons | ∀x < t ∃y, y=x, t=0,2 | true twice, collected bounds 0,2 suffice | matches | — |
| 0.1 BΣₖ₊₁ ↔ BΠₖ | k=0, pairs (1,0),(0,1), junk 3 | codes 2,1, guard false at 3, both coordinates bounded for valid codes | matches | — |
| 0.1 IΣₖ₊₁ → BΣₖ₊₁ → IΣₖ | ℕ, k=0,1, φ(x,y) is y=x+1, x<2 | induction true, least strict bound 3, lower induction true | first arrow missing in Lean | R09 |
| 0.1 IΣ, IΠ, LΣ, LΠ | ℕ, x≥2 and x<2 | least witnesses 2 and 0, induction premises fail at base and step respectively | all four schemes true | R09 |
| 0.2 numeral range | two copies, tags 0,1 | numeral 1 = (1,1), successor of zero = (1,0) outside range | fails | R01 |
| 0.2 overspill and underspill | standard cut, nonstandard b, x ≤ b and x ≥ 1 | first true at b outside, second true at 1 inside | matches | — |
| 0.2 Exp and width | x=0,3, digits (2,1), w=2 | powers 1,8, s=6<16, extracted digits 2,1 | matches | — |
| 0.2 Friedman criterion | polynomial cut at nonstandard a | Exp-domain contains 0, omits a, successive powers cofinal on domain, induction false | three false | — |
| 0.2 bounded range | b=0,2, f(x)=x² in ℕ | images ∅,{0,1}, strict bounds 0,2, collection true | matches | — |
| 0.2 finite coding and pigeonhole | X={0,2}, k=3,m=6,n=133 | divisors 7,19 pass, 13 fails, 3 inputs into 2 outputs force a collision | matches | — |
| 0.3 evaluation and oracle truth | A=ω, B=ω∪{b}, b nonstandard | coded prefix sets equal, b∈A false, b∈B true | fails without coding | R03, C02 |
| 0.3 LK and definability | reflexive equality, least halting trace in PA countermodel | equality needs zero premises, each standard trace false, least accepting trace nonstandard | PA suffices | R01, R08 |
| 0.3 elementary hull | ℕ, no parameters | each n uniquely defined by x=n, hull ℕ, subtraction 5−3=2 stays inside | matches | — |
| 0.4 IΣₙ versus BΣₙ₊₁ | n=0, K₁ with definable nonstandard b | under collection, b+1 inputs have distinct indices below b, excess 1 | contradiction yields separation | — |
| 0.4 BΣ₁ versus IΣ₁ | powers cut at a | a<a² inside, 2ᵃ above all standard powers, BΣ₁ true by underspill, induction fails at a | matches | — |
| 0.4 BΣₙ versus IΣₙ | n=2, x=0 and nonstandard x | zero steps reach only 0, nonstandard budget covers every standard construction, unreached predicate true then false | matches | — |
| 1.1 analytical classes | 0=0, ∃X 0∈X, ∀X 0∈X | memberships (Π,Σ)=(1,1),(0,1),(1,0) | matches | — |
| 1.1 ω-preservation | {∅} ⊂ {∅,{0}} | ∃X 0∈X goes false→true, ∀X 0∉X true→false, 0=0 stays true | directions correct | — |
| 1.1 class restrictions and composition | Γ empty, then {0=0}, k=0 | implications vacuous then true, equality lifts to both level-1 classes | immediate | C01 |
| 1.1 sound extension | T₂ adds ∀x 0+x=x | 0+1=1 true in every T₂ model, false in two-copy T₁ model | refuted in Lean model | R01 |
| 1.1 M[G] and countable extension | M=REC, G=∅, ψ(X,Y) says X=Y, choose G=X for each request | REC[∅]=REC, REC[X]=REC for computable X, both stages countable | matches | — |
| 1.2 RCA₀ extension and first-order part | ℕ with {∅} expands to REC | IΣ₁ and RCA₀ respectively true, both entail 0≠1, neither entails 0=1 | matches | — |
| 1.2 lifted separations | n=1 induction side, n=2 bounding side | BΣ₂ false in first expansion, true in second, IΣ₂ false in second | set-free failures persist | — |
| 1.2 Σ¹₁ failure | X={0} | absent in {∅}, present in REC | matches | — |
| 1.2 Σₖ versus Πₖ | k=1,2, normalized diagonal | true Σₖ sentences already axioms, π true but unprovable, literal outer negation has implication head | normalize code | R06 |
| 1.2 finite pair | x=1 in tagged model | T₂ entails 0+1=1, T₁ does not | fails | R01 |
| 1.2 converse illustration | k=2 | ¬Con(PA) belongs to Π₂, false in ℕ, true in extension | fails | R07 |
| 1.3 ACA₀ expansion and PA | ℕ, definable sets | ARITH contains {0}, both theories entail 0≠1 and refute 0=1 | matches | R09 |
| 1.3 singleton example | sole set ω in nonstandard PA | base true, successor step true, conclusion false | fails | R04 |
| 1.3 K₂ example | proper elementary extension of ℕ | hull ℕ, BΣ₂ true versus claimed false | fails | R05 |
| 2.1 prefix order and filters | binary stems 0,01 | 01 ≤ 0, reverse false, filter containing 01 contains 0 | matches | — |
| 2.1 truth lemma | singleton order, code 1, length 0 | pair=1, SeqAt(1,0,1) true, 0<0 false, membership true, forcing false | fails | R02 |
| 2.2 subtree and witness | full tree restricted to stem 01 | one node at length 2, bit 1 forced, bit 0 refuted, both fixed on extensions | matches | — |
| 2.2 induction preservation and extension | computable all-zero branch on its singleton-path tree | G=∅, REC[G]=REC, IΣ₁ true before and after | matches | — |
| 2.2 Harrington and first-order part | countable RCA₀ extension, 0≠1 and 0=1 | old and new number parts identical, values true and false on both sides | matches | — |
| 2.2 Σ¹₁ failure | indices returning constants 0 and 1 | domains both total, fibre memberships (1,0),(0,1), WKL separator exists, REC separator absent | bridge needed | R08 |
| 2.3 topped models | computable A, empty tuple | join ∅, Δ₁(∅)=REC, computable T retained | matches | — |
| 2.3 low path | strings 01,10 and nonpair e=3 | codes 5<6, nonpair adds no constraint, leftmost guess 0 | valid pairs only | R03 |
| 2.3 Hájek bounding | n=2, old witness y=x, x<2 | least bound 2 before and after, n=2 instance equals general specialization | matches | C01 |
| 2.3 Hájek induction | n=1,2 | RCA₀ already includes IΣ₁, level 2 existential over Π₁ translates to existential over Σ₂, still Σ₂ | matches | — |
| 3.1 PR syntax and equations | zero arity, x=2,y=3 | no projection at 0, add=5, mul=6, pred(0)=0, monus=0, powTwo(3)=8 | matches | — |
| 3.1 interpretation and expansion | (2,3),(3,3) | monus(3,3)=0, monus(4,3)=1, translated order true then false in standard expansion | matches | — |
| 3.1 finite sets | R outputs 1,2,0 below 3 | X={0}, binary code 1, raw count 3, normalized count 1 | overcount harmless | — |
| 3.2 semiregularity and coded subsets | standard cut of nonstandard PRA, singleton {2} | count 1, strict bound 3, trace {2}, full carrier fails properness | model signature missing | R10 |
| 3.2 n-bigness | y=0,1 | g₁=3,5 respectively, [1,2) works for ∅, one point cannot meet both [2,3),[3,4) | matches | — |
| 3.2 dominance and existence | b=0, c standard then nonstandard | constant c defeats standard case, all standard values below nonstandard c, standard cut includes 0 and excludes c | matches | — |
| 3.3 Friedman | ∀x ∃y y=x+1 and ∀x ∃y y<x | witness 3 at 2 in both, no witness at 0 in either | matches | — |
| 3.3 PRA separation | nonstandard a, standard trace levels 0,1 | v₀=a+1, v₁=2a+3, both inside, no nonstandard level inside, BΣ₁ true | matches | — |
| 3.3 sharpness | minimal PR cut at nonstandard p | φ false at p, ψ fails below each nonstandard x′ at x′−1, both prenexings false, IΣ₁ forces disjunction | trace input | R08 |

- Filed text: none found.
- All 13 sampled sections examined. Three works attempted, zero full-text locators verified. The three publisher records and two book contents lists were accessible.
- Pinned Tau Ceti, 12 anchors in `SecondOrderArithmetic/` — `Syntax/L2.lean` 64, 384, 401, `Syntax/Hierarchy.lean` 77, 293, 327, `Syntax/Semantics.lean` 563, 705, `Subsystems/Basic.lean` 98, 123, 148, 183.
- Other pin checks include `TauCeti/ModelTheory/SequentCalculus/Completeness.lean` 146, `Soundness.lean` 52 and Mathlib `ModelTheory/Syntax.lean` 467, 548, 598, `Complexity.lean` 70, `Satisfiability.lean` 99, 239, 277. Five name matches concern other carriers.
- 27 external section citations resolved below. Targeted build and supplier-gap check passed. No fingerprint transitions or outside changes. Logic metadata has `core = true`.
- Direct Lean elaboration succeeded with 32 sorry warnings only. All 76 `#check @name` types compared, zero lost binders. Seven of 32 one-tactic probes closed. The two-copy model checked without admissions.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`
- `sections: 0 finding(s) against 56b665dd031e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SecondOrderArithmetic §0.1 | yes | yes | 40–42, syntax, semantics and embeddings |
| 0.1 | SecondOrderArithmetic §0.2 | yes | yes | 48–54, prenex levels |
| 0.1 | SecondOrderArithmetic §0.3 | yes | yes | 62–74, schemes |
| 0.1 | SecondOrderArithmetic §2.1 | yes | yes | 161 for RCA₀. Weaker base in pinned Arithmetic.lean 118–525 |
| 0.1 | SecondOrderArithmetic §2.2 | yes | yes | 167, quadratic pairing, weaker-base calculation by semiring laws |
| 0.1 | SecondOrderArithmetic §2.5 | yes | yes | 198–200, guard and level one |
| 0.2 | SecondOrderArithmetic §2.1 | yes | yes | 161, ordered arithmetic |
| 0.2 | SecondOrderArithmetic §2.2 | yes | yes | 167–169, β-coding generalized here |
| 0.2 | SecondOrderArithmetic §2.3 | yes | yes | 175–177, sequences generalized here |
| 0.2 | SecondOrderArithmetic §2.4 | yes | yes | 183–187, recursion in RCA₀ |
| 0.2 | SecondOrderArithmetic §2.5 | yes | yes | 197–200, bounded comprehension |
| 0.3 | SecondOrderArithmetic §3.1 | yes | yes | 232, domain trace for empty oracle |
| 0.3 | ComputabilityTheory §3.1 | yes | yes | 752–760, jump noncomputability |
| 1.1 | SecondOrderArithmetic §0.2 | yes | yes | 48–54, hierarchy and duality |
| 1.1 | SecondOrderArithmetic §0.3 | yes | yes | 62–74, base theories, no automatic completeness |
| 1.1 | SecondOrderArithmetic §0.4 | yes | yes | 84–86, downward Löwenheim–Skolem |
| 2.1 | SecondOrderArithmetic §2.3 | yes | no | 175–177 require RCA₀ for sequence laws, R02 |
| 2.2 | SecondOrderArithmetic §2.5 | yes | yes | 197–200, complement bounded comprehension |
| 2.2 | SecondOrderArithmetic §2.6 | yes | yes | 209, WKL₀ |
| 2.2 | SecondOrderArithmetic §3.1 | yes | partly | 232–233, REC and domains, R08 |
| 2.2 | SecondOrderArithmetic §3.4 | yes | yes | 271, separation over RCA₀ |
| 2.2 | ComputabilityTheory §5.1 | yes | yes | 1009–1018, diagonal fibres |
| 2.3 | SecondOrderArithmetic §2.4 | yes | yes | 186, exponentiation |
| 3.1 | SecondOrderArithmetic §2.4 | yes | yes | 185–186, composition and recursion |
| 3.2 | SecondOrderArithmetic §2.6 | yes | yes | 209, coded WKL |
| 3.3 | SecondOrderArithmetic §3.1 | yes | yes | 232, domain trace |
| 3.3 | ComputabilityTheory §3.1 | yes | yes | 752–760, diagonal jump |

Headlines from lines 7–10 are the Kirby–Paris chain and both strictness families, the RCA₀ and ACA₀ extensions and first-order parts, Harrington and both Hájek families, semiregular cuts, Friedman and the sharpness separations. The missing signatures are in R09–R10. The pin lacks WKL₀ and sequence coding. The separation formulation is equivalent over RCA₀ by SecondOrderArithmetic §3.4, Suggested.lean 1858–1860.

Downstream use: Harrington and Hájek (§§2.2–2.3), 5 clauses: Π¹₁ and semantic direction → §1.1, base and separation → SecondOrderArithmetic §§0.3, 3.4, countable extension → §2.2, BΣₙ for n≥2 and IΣₙ for n≥1 → §2.3, old parameters → §§1.1, 2.3. Lean application accepted the level bound.

Downstream use: first-order part of WKL₀ (§2.2), 4 clauses: arbitrary arithmetic sentence → §0.1, embedding → SecondOrderArithmetic §0.1, WKL₀ to RCA₀ → §2.2, both directions for IΣ₁ → §1.2. Lean required only the sentence.

Downstream use: Friedman (§3.3), 5 clauses: arbitrary arithmetic sentence and Π⁰₂ test → §0.1 and SecondOrderArithmetic §0.2, WKL₀ entailment → SecondOrderArithmetic §§0.1, 3.4, canonical interpretation → §3.1, cut and coded model → §3.2, consequence → §3.3. Lean accepted the sentence, class proof and entailment.

Overlap check: read SecondOrderArithmetic and ReverseMathematics on main and #6810, SequentCalculusAndCutElimination on main, ShoenfieldAbsoluteness #10161, AdmissibleSets #6756 and FirstOrderInterpretability #10625. SecondOrderArithmetic owns L₂, schemes, sequence coding, WKL₀ and ω-models. ReverseMathematics owns combinatorial reversals, SequentCalculusAndCutElimination owns LK, ShoenfieldAbsoluteness owns the Baire-space translation. AdmissibleSets and FirstOrderInterpretability concern admissible sets and interpretation graphs respectively. No competing owner of these nonstandard conservation results found.

Source independence: 0 passages compared with the three unavailable source texts. Five interfaces compared with SecondOrderArithmetic §§0.1, 0.2, 0.3, 2.3 and 3.4. Largest share DM, 44 of 80 citation groups including repeated locators and whole-work citations. Springer's contents list chapters 5–7 in the order arithmetic, bounding, forcing. Layers 0–2 exchange the first two and split forcing from the low-basis argument. Layer 3 uses S. No chapter-by-chapter correspondence. Section-level wording and reuse remain untested.

Research link: Simpson (2009), chapter IX, connects first-order parts and weak König’s lemma to conservation for Hilbert’s program. Dzhafarov and Mummert (2022), chapters 5–7, treat the arithmetic, induction and forcing used in reverse mathematics. Evidence from publisher contents and README lines 7–10.

Scope: mainstream mathematics — Reverse mathematics and arithmetic model theory. Publisher records verified for [Simpson, Cambridge University Press 2009](https://assets.cambridge.org/97805218/84396/frontmatter/9780521884396_frontmatter.pdf), [Dzhafarov–Mummert, Springer 2022](https://link.springer.com/book/10.1007/978-3-031-11367-3) and [Hájek, Oxford University Press 1993](https://academic.oup.com/book/54466). No author matches ericastor. No personal repository is cited. Layer 0 directly extends pinned L₂ and induction.

## Not verifiable

- S, I.2.4, VII.1.11 and IX.1–IX.3. The Cambridge DOI resolved to a landing page without an accessible full text through the sources service.
- DM, §§5.1–5.3, 5.9–5.10, 6.1–6.3 and 7.6–7.7. The Springer DOI was paywalled. Only publisher metadata and chapter contents were available.
- H, pp. 185–196. Oxford Academic returned HTTP 403 for the chapter. Its theorem numbering and the scope of the low-basis argument remain unverified.

## Source issues

- none

## For the human reviewers

- Check DM, especially §§6.3 and 7.6–7.7, against the detailed contents and prose. The publisher’s chapter list allowed only a coarse comparison. S and H also require text and locator checks.
