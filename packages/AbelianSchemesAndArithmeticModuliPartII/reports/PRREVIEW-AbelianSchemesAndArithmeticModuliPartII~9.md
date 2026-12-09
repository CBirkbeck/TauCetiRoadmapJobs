# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `b1afaa5`. Checked: the new unit B2.25, its three Checks, its citations, and the three closing sentences that point to it. B2.25's definition of a basic block is equivalent to Pila's Definition 3.2, its covering theorem matches Pila's Theorem 3.5 (author copy, printed pp.5–6), the three Checks hold, and the ShimuraVarieties §§3.4b–3.4d and LogicAndDefinabilityInNumberTheory §§6.14–6.16 citations resolve. The previous review's one finding is repaired. Accepted with one small correction (the README does not record whether B2.25 or B2.6 depends on the other, or which one owns the block covering) and two format notes. None of them blocks, and nothing is left for a human to decide.

## C01 — B2.25 calls itself the block decomposition behind B2.6, but B2.6 still asks for its own decomposition, and no *Needs:* line or ownership bullet records which unit rests on the other

An implementer cannot tell which unit has to carry the Pila–Wilkie parametrization and determinant arguments. Pila proves Theorem 3.5 only by pointing into the proof of Pila–Wilkie, Theorem 1.10.

- B2.25 says it "is not derived in this unit", and its *Needs:* line (line 1502) lists only ShimuraVarieties §§3.4b–3.4d.
- B2.6 still says "Also construct the parameter-uniform block decomposition that yields this corollary" (line 1102), and its *Needs:* line (line 1119) does not list B2.25.
- The two decompositions have different shapes. B2.6 requires rationality and a height bound only in ℝᵃ. B2.25 requires them in every coordinate, which is B2.6's shape with ℝᵇ = ℝ⁰.
- The ownership bullet at line 3192 names B2.6 and not B2.25.
- The consumer reads the relation one way: LogicAndDefinabilityInNumberTheory's scope at this head assigns the machinery to B2.6, "whose covering statement is" B2.25.

One sentence in B2.25 would settle the direction. Either "B2.6 derives its semirational decomposition from this covering", with B2.25 added to B2.6's *Needs:* line, or "this is the case b = 0 of B2.6's decomposition", with B2.6 added to B2.25's *Needs:* line. The bullet at line 3192 would also gain "B2.25 owns the rational block covering".

## N01 — The link definitions at the end of the references follow the new Pila09 entry with no blank line, so they render as text of that entry

A CommonMark renderer reads the definitions (line 3600 onward) as continuation text of the Pila09 item (line 3599). As a result, every `[GH][GH]`-style citation in the README shows as bracketed text: 19 of them for GH alone. The same happened at the merge base, after the Gao–Survey entry. A blank line after the Pila09 entry restores all of these links.

## N02 — B2.25 defines the height of a rational number in prose, but Mathlib already has it

Naming Mathlib's `Height.mulHeight₁`, with `Rat.mulHeight₁_eq_max` for the formula max(|num|, den), would tie the convention to the library's carrier. LogicAndDefinabilityInNumberTheory §6.12, its consumer, already cites the second name.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B2.25 height convention | 0, −2/3, 4/2, (1/2, −3) | H(0)=max(0,1)=1; H(−2/3)=3; 4/2=2/1 gives 2 (unreduced would give 4); H(1/2,−3)=3; Pila09 §1 and Mathlib `Rat.mulHeight₁_eq_max` agree | agrees |
| B2.25 basic block vs Pila09 Def. 3.2 | (0,1); region under eˣ over (0,1); graph of exp; κ=0 | (0,1) with A=(0,1): block. Region: block with A=(0,1)×(0,3), not semialgebraic. Graph: not. κ=0: a point | equivalent |
| Same, "A regular everywhere" vs Pila's "regular at points of U" | A ⊇ U semialgebraic | Replace A by reg¹_κ(A): semialgebraic, open in A, contains U, dimension κ, regular throughout; the converse is immediate | equivalent |
| B2.25 covering vs Pila09 Thm 3.5(1),(2) | n=0; Z=∅; T=1; Z_t={t}; Z_t=(0,1) | n=0: one point fibre, c=1. Z=∅: no family. T=1: at most 3ⁿ points. {t}: W=Z, c=1. (0,1): one fibre | agrees; c uniform in t |
| Check 1 | Z=(0,1)×ℝᵐ | W=Z with μ=0; fibre (0,1), A=(0,1); one fibre, so 1 ≤ c·T^ε once c ≥ 1 | true |
| Check 2 | T=1.5, T=10, ε=1/2 | ⌊1.5⌋−1=0 points; T=10: 9 points against 10^{1/2}=3.16; the ratio grows like T^{1/2} | true |
| Check 3 | P(x,eˣ)=0 on (0,1) | Entire, so it vanishes identically. y-degree 0 is impossible; otherwise eˣ is algebraic over ℝ(x), which is false | true |
| "behind B2.6" (C01) | B2.6 with b=0 | B2.6 is rational in ℝᵃ only, B2.25 in all n coordinates; no *Needs:* edge either way (lines 1119, 1502) | C01 |
| Downstream-consumers sentence | LogicAndDefinability §§6.14–6.16 at head | All three route sentences and *Needs:* lines cite B2.25; §6.13 cites its definition | true |
| Dependencies and supplier-contract sentences | ShimuraVarieties §§3.4b–3.4d on main | 3.4b defines an o-minimal expansion of the real field; 3.4c covers cells; 3.4d gives dimension in `WithBot ℕ∞`; this PR does not change them | true |

- Source locators checked against the text: 2. Pila09 Definition 3.2 (printed p.5, Pila09 lines 220–224) and Theorem 3.5 (printed p.6, lines 265–273); the height and Z(ℚ,T) conventions were also read in §1 (lines 43–57).
- Library declarations opened at the pins: `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean), `Rat.mulHeight₁_eq_max` (Mathlib/NumberTheory/Height/NumberField.lean), `TauCeti.OMinimalStructure` (TauCeti/ModelTheory/OMinimal/Basic.lean). Pinned Tau Ceti has no blocks and no Pila–Wilkie theorem, so nothing duplicates B2.25.
- Cross-roadmap citations resolved: 6 in the changed text (ShimuraVarieties §§3.4b, 3.4c, 3.4d on main; LogicAndDefinabilityInNumberTheory §§6.14, 6.15, 6.16 at this head). The seeded sample lies entirely in untouched text. Six of its citations were resolved on main for the record: AbelianSchemesAndArithmeticModuli A6.25, JacobianChallengePartII §§2.6, 5.3, 7.2, and FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2; ComplexComparisonPartII and DeligneWeightsAndPurity exist on main.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Merge order: ShimuraVarieties (line 114) before this roadmap (167), which comes before LogicAndDefinabilityInNumberTheory (354).
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 69, 101, 111) and nothing else. The pull request does not change the file, so the earlier `#check` comparison of signatures stands.
- Record: the head removes or retitles no layer, heading or item of the merge-base README; it adds one heading, B2.25. The diff outside this pull request's own roadmap folders is empty.
- Previous review, R01 (a citation of a roadmap on the dropped-names list, at README lines 52–53): repaired; the name no longer occurs anywhere in the folder.
- Downstream use: LogicAndDefinabilityInNumberTheory §6.14 uniform rational counting, 6 clauses: definable family → ShimuraVarieties §3.4b; ε and C(X,ε) → B2.25's c; rational points of height ≤ T → B2.25 with `Height.mulHeight₁`; algebraic part → LogicAndDefinability §6.11; positive-dimensional blocks in X_alg → §6.13 (Pila09 Proposition 3.4); zero-dimensional blocks are points → B2.25's definition.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli and AbelianVarietiesOverFiniteFields. None states o-minimal or block material, so they share nothing with the change. One object is shared with LogicAndDefinabilityInNumberTheory §6.13: the basic block. Its owner is B2.25 here, the supplier, earlier in the merge order. §6.13 defers to it and adds images, families and containment in X_alg. MordellLawrenceVenkateshPartII cites only B2.6.

Source independence: changed passages only — 6 passages compared with 1 source (Pila09: the height convention, Definition 3.2, Theorem 3.5, and the §3 examples against the three Checks), none shared beyond forced formulas and runs of at most 4 words. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: B2.25 is Pila's block-family refinement (Pila 2009) of the Pila–Wilkie counting theorem (Pila–Wilkie 2006). LogicAndDefinabilityInNumberTheory consumes it for its rational and bounded-degree counting. B2.6, its semirational relative, is the counting step in Gao–Habegger 2018, Lemma 5.2, and in Gao's mixed Ax–Schanuel. Basis: README B2.6/B2.25, Pila09 §§1, 3, GH line 931.

## Not verifiable

- The numbering and pagination of Definition 3.2 and Theorem 3.5 in the published Selecta version (15(1), 2009, 151–170) were not compared, because that version is paywalled. The README cites the author copy explicitly.

## Source issues

- **Misprint** in Pila09 at Definition 1.3, printed p.2: the counting function is written as the cardinality of the set of K-points; it should be the cardinality of X(ℚ,T); affects nothing.
- **Misprint** in Pila09 at Theorem 1.7, printed p.2: λ is taken in ℝ^d while Q⟨λ⟩ and the implied constant are indexed by k; it should read λ ∈ ℝ^k; affects nothing.
- **Misprint** in Pila09 at the headings of §§4–5, printed pp.6–7: they announce proofs of Theorems 1.3 and 1.2; they should name Theorems 1.7 and 1.6 (1.3 is a definition); affects nothing.
- **Misprint** in Pila09 at the proof of Theorem 3.5, printed p.6: the union of the positive-dimensional fibres is placed in the algebraic part of a fibre written with Z; it should be the algebraic part of X_{Z,y}; affects nothing.

## For the human reviewers

- none
