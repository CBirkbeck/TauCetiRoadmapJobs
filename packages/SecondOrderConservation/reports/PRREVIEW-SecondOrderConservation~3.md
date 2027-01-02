# Review of SecondOrderConservation (pull request #10924 at 5cec995)
**Verdict:** accepted

**Summary.** All ten previous findings are repaired. The new arithmetic and forcing hypotheses exclude the counterexamples, and the oracle argument now supplies coded prefixes before using induction with the new set. Two small corrections and one format note remain, none blocking. The cited source texts still need human verification.

## C01 — The module outline still suggests oracle truth at every level.

The description of `Truth.lean` in the conventions, line 33, says “partial `Σ⁰ₙ` satisfaction predicates (with oracle parameter `A`)”. Section 0.3, line 96, now gives all levels for set-free formulas and an oracle version at level one. Say “set-free partial truth at every level and Σ⁰₁ truth for oracles with coded initial segments”.

## C02 — The diagonal fibre indices need the query-free translation.

In §2.2, line 211, “apply … to both codes” skips a change of code type. The indices in `TauCeti/Computability/Inseparable.lean`, lines 152–164, are ordinary `Nat.Partrec.Code` values. The bridge in `TauCetiRoadmap/SecondOrderArithmetic/README.md`, line 232, takes single-oracle codes. Apply it to `(diagonalFiberCode b).toSingleOracleCode` for b = 0, 1. The domains agree by `eval_toSingleOracleCode` in `TauCeti/Computability/SingleOracle/Code.lean`, line 852.

## N01 — The two local reduct instances lack docstrings.

In `Suggested.lean`, lines 425 and 691, a brief docstring identifying the canonical PRA reduct on each instance would also make the description’s “0 missing docstrings” apply to the local instances.

## Previous findings

- R01 — repaired: Lines 79, 98 and 145 and Lean line 538 require bounded induction. Line 161 drops the invalid finite pair.
- R02 — repaired: Lines 192 and 195 assume RCA₀ and test the index against the length in the definition of the generic set.
- R03 — repaired: Lines 96 and 225 require coded prefixes of every internal length and obtain them from β and the old oracle.
- R04 — repaired: Line 177 restricts the singleton to a first-order arithmetically definable set, including ∅.
- R05 — repaired: Line 178 requires a parameter-free bounded definition of a nonstandard element.
- R06 — repaired: Line 161 takes the code after prenexing and applying `pushNot`.
- R07 — repaired: Lines 12 and 161 limit the ¬Con(PA) illustration to level one.
- R08 — repaired: Lines 98, 211 and 282 use the diagonal halting domain and the two distinct fibre domains. C02 identifies the library conversion.
- R09 — repaired: Lean lines 451, 458 and 639 state induction-to-bounding, induction duality and ACA₀ conservation.
- R10 — repaired: Lean lines 698–704 give precisely the traces of M-finite sets on the cut and require RCA₀ plus Σ⁰₁ separation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 IΣₖ → BΣₖ | ℕ, k=1,2, y=x+1 for x<2 | induction true, witnesses 1,2, least strict bound 3 at both levels | k=0 excluded | R09 |
| 0.1 IΣₖ ↔ IΠₖ | k=0,1, x<2 in ℕ | base true, step fails at 1, both induction implications true | bounded matrix in both | R09 |
| 0.2 numeral cut | tagged countermodel, then ℕ | 0+1=(1,0) ≠ (1,1) violates zero-add. In ℕ, successor 1, range ℕ | former excluded | R01 |
| 0.3 supplied table | 2+1=3, proposed sums 3 and 4 | checker true then false, existential truth true | witness required | supplied table |
| 0.3 oracle satisfaction | A={1}, lengths 1,2 | prefixes 0,01 give MSB codes 2,5. Index 1 first visible at length 2, membership true | level one | R03, C01 |
| 0.3 nonstandard definition | e₀ outside K, least internal trace a | all standard T(e₀,n) false, T(e₀,a) true, no earlier witness | a nonstandard | R01, R08 |
| 1.1 class restriction | Γ₁=∅, Γ₂={0=0} | one true entailment restricts to zero obligations | true | direct proof |
| 1.1 transitivity | three copies of RCA₀, 0≠1 | entailments true → true → true | true | direct proof |
| 1.1 Πₖ₊₁ to Σₖ | k=1, ∃x x=0 | Σ₁ true, Π₂ lift true | same sentence | direct proof |
| 1.1 Πₖ₊₁ to Πₖ | k=1, ∀x x=x | Π₁ true, Π₂ lift true | same sentence | direct proof |
| 1.1 Σₖ₊₁ to Σₖ | k=1, ∃x x<x | Σ₁ false, Σ₂ lift false | same sentence | direct proof |
| 1.1 Σₖ₊₁ to Πₖ | k=1, ∀x x<1 | Π₁ false at 1, Σ₂ lift false | same sentence | direct proof |
| 1.1 sound extension | T₂ adds ∀x 0+x=x to revised base | 0+1=1 true in both theories, witness 1 for ∃x 0+x=1 | preserved | R01 |
| 1.2 diagonal | k=1,2, d=substNum(c,c) | P(d)=1 forces π by soundness and ¬π by construction. Thus P(d)=0, π true, entailments false then true | Πₖ after substitution | R06 |
| 1.2 dual example | PA+¬Con(PA), k=1,2 | new Σ₁ consequence false in ℕ, Π₂ lift likewise false, so Π₂ conservation fails | example limited to k=1 | R07 |
| 1.3 ACA₀ conservation | ∀X (0∈X → 0∈X) and ∀X 0∈X | both theories entail first, neither entails second since ∅ is available in countermodels | agrees | R09 |
| 1.3 singleton | ∅, then standard cut ω in nonstandard PA | membership base false for ∅. For ω base and step true, conclusion false | ω excluded | R04 |
| 1.3 K₂ hull | nonstandard bounded-definable b | b belongs to K₂. Collection would inject b+1 into b, excess 1. Set-free failure survives expansion | BΣ₂ false | R05 |
| 2.1 generic set and forcing | stems empty, 1, 10, index 0 | length test false,true,true. Bit 1 forced by last two, union contains 0 | agrees | R02 |
| 2.2 fibre domains | constant outputs 0,1 | ordinary and translated domain pairs (1,0),(0,1). Equal-stage tie makes both race predicates false | WKL₀ separator, none in REC | R08, C02 |
| 2.3 prefixes | β=1001…, A starts 01 | even bits 10, interleaving with A gives 1001, code 25, G(0)=1 | no induction with G used | R03 |
| 2.3 Hájek specialization | n=2, y=x below 2 | 2≤2 true, least bound 2 in base and extension | same theories as general instance | direct proof |
| 3.2 coded model | standard cut, Y={2}, then Y={2,c} for nonstandard c | both pullbacks {2}, cardinalities 1,2, strict bound 3 for both traces | exact trace family | R10 |
| 3.3 PRA reduct | 2<3 and 3<3 | monus(3,3)=0, monus(4,3)=1. Reduct gives true,false | both local instances agree | N01 |
| 3.3 sharpness | least internal trace p, minimal PR cut | T(e₀,p) true, no standard witness. At x=p no trace level p, at nonstandard x′ predecessor also nonstandard | both disjuncts false | R08 |

The rows for untouched statements stand as in the previous review of `40d4df9`.

- Filed text: none found.
- Ten findings and 126 changed lines checked. Three works attempted, zero full-text locators verified.
- Eight pin checks in `TauCeti/SecondOrderArithmetic/` include `Subsystems/Arithmetic.lean` 124, `Subsystems/Basic.lean` 123, 127, 148, `Syntax/L2.lean` 384 and `Syntax/Hierarchy.lean` 378, 597, `Syntax/Semantics.lean` 705.
- Six more in `TauCeti/Computability/` at `Inseparable.lean` 152, 162, 167, 174 and `SingleOracle/Code.lean` 757, 852. Mathlib `ModelTheory/ElementarySubstructures.lean` 113 transfers first-order theories only.
- 26 Needs references and four further supplier citations resolved. Targeted build, text and supplier-gap checks passed. No outside changes or fingerprint transitions. Logic has `core = true`.
- Direct elaboration succeeded with 29 `sorry` warnings only. All 80 `#check @name` types and two local instances checked, zero lost binders. None of 29 admissions closed by `rfl`, `infer_instance` or `simp`.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`
- `sections: 0 finding(s) against 56b665dd031e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SecondOrderArithmetic §0.1 | yes | yes | 40–42, embeddings |
| 0.1 | SecondOrderArithmetic §0.2 | yes | yes | 48–54, prenex hierarchy |
| 0.1 | SecondOrderArithmetic §0.3 | yes | yes | 62–70, schemes |
| 0.1 | SecondOrderArithmetic §2.1 | yes | yes | 161, RCA₀ arithmetic. Weaker base in pinned Arithmetic.lean 120–129 |
| 0.1 | SecondOrderArithmetic §2.2 | yes | yes | 167, quadratic pairing |
| 0.1 | SecondOrderArithmetic §2.5 | yes | yes | 198–199, level one and guard |
| 0.2 | SecondOrderArithmetic §2.1 | yes | yes | 161, ordered arithmetic |
| 0.2 | SecondOrderArithmetic §2.2 | yes | yes | 167–169, coding generalized here |
| 0.2 | SecondOrderArithmetic §2.3 | yes | yes | 175–177, sequences |
| 0.2 | SecondOrderArithmetic §2.4 | yes | yes | 186, recursion |
| 0.2 | SecondOrderArithmetic §2.5 | yes | yes | 197, bounded comprehension |
| 0.3 | SecondOrderArithmetic §3.1 | yes | yes | 232, empty-oracle trace |
| 0.3 | ComputabilityTheory §3.1 | yes | yes | 752–760, diagonal jump |
| 0.3 | SecondOrderArithmetic §2.5 | yes | yes | 200, comparison in RCA₀ only |
| 1.1 | SecondOrderArithmetic §0.2 | yes | yes | 53–54, negation and prenexing |
| 1.1 | SecondOrderArithmetic §0.3 | yes | yes | 62–74, base theories |
| 1.1 | SecondOrderArithmetic §0.4 | yes | yes | 86, downward Löwenheim–Skolem |
| 1.3 | SecondOrderArithmetic §0.2 | yes | yes | 54, prenex induction |
| 1.3 | SecondOrderArithmetic §3.4 | yes | yes | 281, definable expansion example |
| 2.1 | SecondOrderArithmetic §2.3 | yes | yes | 175–177, prefix laws under RCA₀ |
| 2.2 | SecondOrderArithmetic §2.5 | yes | yes | 197, bounded comprehension and complements |
| 2.2 | SecondOrderArithmetic §2.6 | yes | yes | 209, WKL₀ |
| 2.2 | SecondOrderArithmetic §3.1 | yes | yes | 232–233, domains and REC, with C02 |
| 2.2 | SecondOrderArithmetic §3.4 | yes | yes | 271, separation over RCA₀ |
| 2.2 | ComputabilityTheory §5.1 | yes | yes | 1009–1026, fibre indices and inseparability |
| 2.3 | SecondOrderArithmetic §2.4 | yes | yes | 186, powers of two |
| 3.2 | SecondOrderArithmetic §2.6 | yes | yes | 209, path and WKL₀ |
| 3.2 | SecondOrderArithmetic §3.4 | yes | yes | Suggested.lean 1858–1860, equivalent separation signature |
| 3.3 | SecondOrderArithmetic §3.1 | yes | yes | 232, trace |
| 3.3 | ComputabilityTheory §3.1 | yes | yes | 752–760, jump |

Overlap check: read SecondOrderArithmetic and ReverseMathematics on main and #6810, SequentCalculusAndCutElimination on main, ShoenfieldAbsoluteness #10161, AdmissibleSets #6756 and FirstOrderInterpretability #10625. The first three own L₂ coding and subsystems, combinatorial reversals and LK respectively. The others treat Baire-space absoluteness, admissible sets and interpretation graphs. No competing owner of the revised conservation results found.

Source independence: changed passages only. Zero passages compared with the three unavailable full texts. Five comparisons with SecondOrderArithmetic §§0.2, 2.3, 2.5, 3.1 and 3.4 found no copied prose. DM has 45 of 81 README source mentions counting joint citations separately. No layers added, removed or reordered. The previous comparison with DM’s contents found independent organization.

Research link: Simpson (2009), chapter IX, connects first-order parts and weak König’s lemma to conservation for Hilbert’s program. Dzhafarov and Mummert (2022), chapters 5–7, treat the arithmetic, induction and forcing used in reverse mathematics. Evidence from publisher contents and README lines 7–10.

Scope: mainstream mathematics — Reverse mathematics and arithmetic model theory. Publisher records verified for [Simpson, Cambridge University Press 2009](https://assets.cambridge.org/97805218/84396/frontmatter/9780521884396_frontmatter.pdf), [Dzhafarov–Mummert, Springer 2022](https://link.springer.com/book/10.1007/978-3-031-11367-3) and [Hájek, Oxford University Press 1993](https://academic.oup.com/book/54466). No author matches ericastor. No personal repository is cited. Layer 0 directly extends pinned L₂ and induction.

## Not verifiable

- DM, §§5.10, 6.1–6.3 and 7.6–7.7. Springer offers a subscription preview only.
- S, IX.1.3, IX.1.6 and IX.3.11. The Cambridge DOI led to a book page without accessible text through the sources service.
- H, pp. 185–196. [Oxford’s chapter record](https://academic.oup.com/book/54466/chapter/422568631) confirms pagination. The service returned HTTP 403 for the text.

## Source issues

- none

## For the human reviewers

- Check DM, especially §§6.3 and 7.6–7.7, against the detailed contents and prose. The publisher’s chapter list allowed only a coarse comparison. S and H also require text and locator checks.
