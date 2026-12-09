# Review of AbelianSchemesAndArithmeticModuliPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `b1afaa5`. Checked: the new unit B2.25 (its definition of a basic block, its covering theorem, its three Checks and its *Needs:* line) against Pila's Definition 3.2 and Theorem 3.5 in the author copy, and the three closing sentences that point to it against ShimuraVarieties §§3.4b–3.4d and LogicAndDefinabilityInNumberTheory §§6.14–6.16 at this head. The definition is equivalent to Pila's, the theorem is Pila's parts (1) and (2), and the Checks hold. Accepted with one small correction (the README does not say which of B2.6 and B2.25 rests on the other) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — B2.25 calls itself "the parameter-uniform block decomposition behind B2.6", while B2.6 still asks for its own decomposition and neither *Needs:* line names the other

An implementer cannot tell from the text which unit carries the parametrization and determinant arguments, nor whether B2.6 is to be derived from B2.25.

- B2.25 "is not derived in this unit", and its *Needs:* line (line 1502) lists ShimuraVarieties §§3.4b–3.4d only.
- B2.6 (line 1101) still says "Also construct the parameter-uniform block decomposition that yields this corollary", with rationality and the height bound in ℝᵃ only; its *Needs:* line (line 1119) does not list B2.25. B2.25 bounds every coordinate, which is B2.6's shape with b = 0, so as written neither statement contains the other.
- The ownership bullet of the scope section (line 3192) names B2.6 for "parameter-uniform semirational block counting" and does not mention B2.25.

The sentence is true in the usual route: applying B2.25 to Z regarded as a family of subsets of ℝᵃ over the parameters ℝʳ×ℝᵇ gives blocks covering the points with rational π₁, which is how the semirational statement cited in B2.6 (GH, proof of Lemma 5.2) is obtained. Saying so would settle it: in B2.25, "B2.6 derives its semirational decomposition from this covering, applied with the ℝᵇ coordinates as parameters", with B2.25 added to B2.6's *Needs:* line, and "B2.25 owns the rational block covering" added to the bullet at line 3192.

## N01 — The link definitions after the references list are glued to the new Pila09 entry

`[ConradTrace]: …` and the definitions after it (line 3600 on) follow the Pila09 item (line 3599) with no blank line, so a CommonMark renderer reads them as continuation text of that item and the reference-style links of the README (`[GH][GH]` and the like) stay unresolved. The same held before the change, after the Gao–Survey entry; a blank line after the Pila09 entry repairs it.

## N02 — B2.25 states the height of a rational number in prose where Mathlib has the carrier

Mathlib's `Height.mulHeight₁` is this height on ℚ (`mulHeight₁_eq_max` in `Mathlib/NumberTheory/Height/NumberField.lean` gives max(|num|, den)), and the consumer, LogicAndDefinabilityInNumberTheory §6.12, already names it. Naming it in B2.25 would tie the two units to one convention.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| B2.25 height | 0; −2/3; 4/2; (1/2, −3) | 0=0/1 gives 1; −2/3 gives 3; 4/2 reduced 2/1 gives 2 (unreduced 4); tuple gives max(2,3)=3. Pila09 §1: max(\|a\|,\|b\|); Mathlib: max(natAbs num, den) | agree |
| B2.25 basic block against Pila09 Def. 3.2 | (0,1)⊂ℝ; {0<x<1, 0<y<eˣ}; graph of exp; κ=0; ∅ | (0,1): block, A=(0,1). Region: block with A=ℝ², not semialgebraic. Graph: not a block. κ=0: discrete and connected, one point. ∅ has dimension ⊥, excluded | equivalent |
| "A regular at each of its points" against Pila's "regular in U, in A and in U∩A" | A semialgebraic of dimension κ containing U | README ⇒ Pila directly (U∩A=U). Pila ⇒ README: replace A by its regular locus of dimension κ, semialgebraic, containing U | equivalent |
| B2.25 covering against Pila09 Thm 3.5 (1), (2) | n=0; Z=∅; Z_t={t}, n=m=1; Z_t=(0,1); T=1 | n=0: one point fibre, c=1. ∅: no family needed, 0 ≤ cT^ε. {t}: W=Z, one fibre. (0,1): one fibre. T=1: at most 3ⁿ points. Same parameter t in fibres as Pila's y | agrees; c depends on Z, ε only |
| Check 1 | Z=(0,1)×ℝᵐ, W=Z, μ=0 | Fibre (0,1), connected, dimension 1, regular, A=(0,1); count 1 ≤ c·T^ε for c=1 | true |
| Check 2 | T=1, 1.5, 2, 10; ε=1/2 | Points 1/b, 2≤b≤T: 0, 0, 1, 9 = ⌊T⌋−1; height of 1/b is b ≤ T. 9 > c·√10 fails only for c ≥ 2.85; (T−2)/T^ε → ∞ | true |
| Check 3 | P(x,eˣ)=0 on a subinterval of (0,1) | Zariski closure of a 1-dimensional semialgebraic set in ℝ² is a proper algebraic set, so P≠0 exists; analytic identity on ℝ; eˣ transcendental over ℝ(x). Dimension ≥2 impossible in a curve | true |
| "behind B2.6" (C01) | B2.6 with b=0; B2.25 over parameters ℝʳ×ℝᵇ | b=0: B2.6's decomposition is B2.25's shape. Parameters ℝʳ×ℝᵇ: B2.25 gives blocks in ℝᵃ. No *Needs:* edge at lines 1119, 1502 | true; relation unstated (C01) |
| Downstream-consumers sentence | LogicAndDefinabilityInNumberTheory §§6.14, 6.15, 6.16 at this head | Each route sentence and each *Needs:* line cites B2.25; §6.13 identifies its basic blocks with B2.25's | true |
| Dependencies and supplier-contract sentences | ShimuraVarieties §§3.4b, 3.4c, 3.4d, on main and at this head | 3.4b: o-minimal structures and definable sets; 3.4c: cells; 3.4d: dimension in `WithBot ℕ∞`, dim ∅=⊥. Headings present in both; the pull request's ShimuraVarieties change adds units only | true |

- Source locators checked against the text: 2 (Pila09 Definition 3.2, printed p.5, Pila09 lines 220–224; Theorem 3.5, printed p.6, lines 265–273), with the height and Z(ℚ,T) conventions of §1 (lines 43–57) and GH's use of the semirational corollary (GH lines 931–955).
- Library declarations opened at the pins: `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean`), `mulHeight₁_eq_max` for ℚ (`Mathlib/NumberTheory/Height/NumberField.lean`); Tau Ceti has o-minimal structures under `TauCeti/ModelTheory/OMinimal/` and no block or Pila–Wilkie statement, so nothing at the pins duplicates B2.25.
- Cross-roadmap citations resolved: 6 in the changed text (ShimuraVarieties §§3.4b–3.4d; LogicAndDefinabilityInNumberTheory §§6.14–6.16). The seeded sample names only citations in untouched text that the change does not affect; none falls in a changed passage.
- Record: against the README at the merge base the head removes or retitles no heading, layer or item and adds one unit, B2.25, under a new id. No change outside the pull request's own roadmap folders.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. ShimuraVarieties precedes this roadmap in the merge order; LogicAndDefinabilityInNumberTheory, named as a consumer only, follows it.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by the pull request): three `sorry` warnings (lines 69, 101, 111), nothing else.
- Previous review at this same head: it had no finding; its one small correction and two format notes concern text that has not changed, and are raised again above after re-checking.
- Pull request text against this folder: "B2.25" in the table of new units, "at the end of its layer", the closing sentences and the reference-list entry, the locators checked for B2.25 and "README files only" all agree with the head.
- Downstream use: LogicAndDefinabilityInNumberTheory §6.14 (uniform rational-point counting outside the algebraic part), 6 clauses: definable family in an o-minimal expansion of the real field → ShimuraVarieties §3.4b; ε and the constant → B2.25's c; rational points of height ≤ T → B2.25's height (Mathlib `Height.mulHeight₁`); algebraic part → its §6.11; positive-dimensional blocks lie in the algebraic part → its §6.13; zero-dimensional blocks are points → B2.25's definition.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, AbelianSchemesAndArithmeticModuli, AbelianVarietiesOverFiniteFields; nothing shared (none mentions o-minimal structures or blocks). Outside those lists, the basic block appears in LogicAndDefinabilityInNumberTheory §6.13: owner B2.25 here, the earlier roadmap; §6.13 identifies its notion with B2.25's and adds images, families and the containment in the algebraic part.

Source independence: changed passages only; 6 passages compared with 1 source (Pila09: the height convention, Definition 3.2, Theorem 3.5 and the three Checks against the examples of §3), none shared beyond formulas and standard names; arrangement not compared, as the change adds no layer.

Research link: B2.25 is the block-family refinement of the Pila–Wilkie counting theorem (Pila 2009, Theorem 3.5); B2.6, its semirational form, is the counting step in Gao–Habegger 2018 (proof of Lemma 5.2). Rests on the README's B2.6 and B2.25 and on Pila09 §3 and GH as read.

## Not verifiable

- The numbering and pages of Definition 3.2 and Theorem 3.5 in the published Selecta Mathematica version: paywalled, not read. The README cites the author copy by name.

## Source issues

- **Misprint** in Pila09 at Definition 1.3, printed p.2: the counting function is given as the cardinality of a set of K-points; it should be the cardinality of X(ℚ,T); affects nothing.
- **Misprint** in Pila09 at the heading of §4, printed p.6: it announces a proof of Theorem 1.3, which is a definition; it should name Theorem 1.7; affects nothing.

## For the human reviewers

- none
