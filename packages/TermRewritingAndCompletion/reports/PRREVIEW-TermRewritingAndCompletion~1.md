# Review of TermRewritingAndCompletion (pull request #3377 at ecee142)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: target 3.3 (the lexicographic path order is monotone and stable) and the first two API facts of 1.1 are statements that the supplier WellQuasiOrdersAndKruskal already lists as its own API in §4.1 and §3.1, so they have two owners. The mathematics of every statement was recomputed and holds, including the count of 65 overlaps of the ten group rules (15 trivial, 50 joinable) and both precedence Checks. There are four small corrections and no format notes; the human reviewers are asked about the lecture slides cited for Layer 3, which could not be read.

## R01 (P2) — Target 3.3 and the first two API facts of 1.1 restate what WellQuasiOrdersAndKruskal §4.1 and §3.1 already state as their own API

Two roadmaps would each prove the same facts about the same definitions, and an implementer cannot tell which proof is the library's. WellQuasiOrdersAndKruskal at its head states, in the API of §4.1 (README line 374), that `LpoLT prec` "is monotone and stable (3.1), and has the subterm property", with the same route for monotonicity that 3.3 gives here (the lexicographic clause at index `i`, the other arguments below by the first clause); its 4.5 needs both facts in its route, so that roadmap must prove them. Its §3.1 API (line 215) states that `Rewrites R` is monotone and stable, which is closure under contexts and under substitution, the first two bullets of 1.1 here (lines 77–82). The scope section here (lines 477–479) says so itself: "Its §4.1 lists monotonicity and stability of the path orders in the API of the definitions, without a Lean statement". A supplier's API fact is consumed, not stated a second time with a Lean signature. Nothing in this roadmap uses 3.3: the termination half of 4.2 goes through the supplier's `wellFounded_rewrites_of_lpoLT`. The monotone half is also short: on a scratch copy it closes in ten lines from the constructors `lex`, `subterm` and `arg`.

The smallest change: in 3.3 cite WellQuasiOrdersAndKruskal §4.1 for the statement instead of "Prove", remove `lpoLT_isMonotoneTermRel_and_isStableTermRel` from `Suggested.lean`, and drop 3.3 from the "owns" sentence of the scope section and "monotone and stable" from the headline list of the summary (it may stay there as a fact taken from the supplier). In 1.1, attribute closure under substitution and under contexts to WellQuasiOrdersAndKruskal §3.1; variable rewriting stays as this roadmap's. Transitivity and irreflexivity (3.2) are rightly owned here: the supplier's §4.1 declares transitivity not a target.

## C01 — The Check of 1.3 calls a six-point relation a relation "on five points"

In the first Check of 1.3 (line 142) the relation `a → b → b' → d`, `a → c → c' → d` has the six points `a, b, b', c, c', d`. The claim made of it is right: it terminates, its only peak is at `a` and closes at `d`, and the reducts of `b` in at most one step are `b, b'` while those of `c` are `c, c', d`, so the hypothesis of `Relation.church_rosser` fails. Write "six points", or use the five-point relation `a → b → b' → d`, `a → c → d`, which separates the two statements as well.

## C02 — "The critical pairs of even one rule form an infinite set" is not true of every rule

In 2.1 (line 177) the sentence reads as a statement about any single rule. A rule between constants `c → d` has exactly one critical pair, `(d, d)`, whatever `σ` and `τ` are, and a rule `x → c` with a variable left side has none (the paragraph above says so). "Can form an infinite set (for instance `f(x) → x` over infinitely many terms)" is true.

## C03 — The Check of 4.2 refers the orders with `⁻¹` below `·` to the Check of 3.1, whose argument does not apply to them

In the second Check of 4.2 (line 404) the conclusion is right: for `1 ≺ ⁻¹ ≺ ·`, `⁻¹ ≺ 1 ≺ ·` and `⁻¹ ≺ · ≺ 1` the rule `(x·y)⁻¹ → y⁻¹·x⁻¹` does not decrease. But the Check of 3.1 argues from "`⁻¹` is not below `·`", so that `y⁻¹ <lpo x·y` fails; with `⁻¹ ≺ ·` that comparison holds (by the precedence clause, `y <lpo x·y`). What fails instead is the last step: `y⁻¹·x⁻¹ <lpo x·y` needs the lexicographic clause, and neither `y⁻¹ <lpo x` nor (`y⁻¹ = x` and `x⁻¹ <lpo y`) holds, while `·` is not below `⁻¹` for the precedence clause at the root. Replace the pointer by that one sentence.

## C04 — The description cites slide 5 of the ISR slides, which the README does not cite

The description says "slides 5, 17 and 84 for what they assert about the iterative path order"; the README cites slides 7, 17 and 84 only (3.1–3.3). Write "slides 17 and 84", or cite slide 5 in 3.3 for what it supports.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `Rewrites` | compared constructor by constructor with the supplier's §3.1 definition at its head | `root`, `arg` identical, same `variable` line | verbatim | R01 for the API bullets |
| 1.2 `eqvGen_rewrites_iff` | universes; `α` empty; `E` with variable left side; three group axioms | `M : Type (max u w)` = universe of `L.Term α`; term model `Term/↔*` lies there; `x·1`, `x` both irreducible yet convertible | holds; Check true | none |
| 1.3 Newman | six-point relation; `A,B,C,D` system; Mathlib `church_rosser` hypothesis (Logic/Relation.lean:905) | `b →= {b,b'}`, `c →* {c,c',d}`: disjoint; `A,B,C,D`: peaks at `B`, `C` close, `A ≠ D` normal | holds; Check true but miscounts points | C01 |
| 2.1 `CriticalPair` | `f(x) → y` root self-overlap; `A,B,C,D`; `c → d`; `x → c` | `(z, y)` not joinable; nontrivial pairs `(A,C),(C,A),(B,D),(D,B)`; `c → d`: only `(d,d)`; `x → c`: none | definition as intended | C02 |
| 2.2 critical pair lemma | both directions; variable left side `l₁ = x`; extra right variables; `R = ∅` | variable case: `c →* l₁σ' → r₁σ'`, `b →* r₁σ'`; root/root gives pair `(c, b)`; empty `R`: both sides true | holds for arbitrary `R` | none |
| 2.3 Knuth–Bendix criterion | three group axioms; `A,B,C,D` | pair `(1·z, x⁻¹·(x·z))`, normal forms `z ≠ x⁻¹·(x·z)`; `B → C → B` non-terminating | holds; Checks true | none |
| 3.1 `LpoLT` and Check | precedence `1 ≺ ·` alone; `1 ≺ · ≺ ⁻¹` | `y⁻¹ <lpo x·y` false, so `y⁻¹·x⁻¹ <lpo (x·y)⁻¹` false; true with `· ≺ ⁻¹` via `lex` on `y⁻¹`, `x⁻¹` | verbatim copy; Check true | none |
| 3.2 strict order | route cases `i<j`, `j<i`, `i=j`; `f ≺ f`; non-transitive precedence | `f(x) <lpo f(x)`; `1 <lpo x·x <lpo x⁻¹` but not `1 <lpo x⁻¹` | holds; both hypotheses needed | none |
| 3.3 monotone and stable | arbitrary precedence; scratch proof of the monotone half | closes with `lex f _ ts i`, `subterm`, `arg` in ten lines; supplier §4.1 API states both | true, but supplier's | R01 |
| 4.1 `groupRules` | two membership probes by `simp`; Klop 1987 Table 12; Klop 1990 Table 5 | `1·x → x` and `(x·y)⁻¹ → y⁻¹·x⁻¹` members; ten rules agree with rules 1,2,3,4,8,9,10,11,12,15 | as sourced | none |
| 4.2 convergence | all 22 non-variable positions × 10 rules, unified after renaming; six linear precedences | 65 unifiable overlaps, 15 trivial, 50 with equal normal forms, 10 root self-overlaps; orders `1≺·≺⁻¹` and `·≺1≺⁻¹` decrease all rules, other four fail | holds; counts confirmed | C03 |
| 4.3 word problem | universe `w` free; `x·y` vs `y·x`; `x·1` vs `x` | 1.2 applies at `Type` (`Language.group`, `ℕ`); both `x·y`, `y·x` irreducible; `x·1 → x` | holds | none |

- Source locators checked against the text: 17 (klop1990: §1, 1.3.1, 2.1.1 with Table 4, 2.2.1, 2.2.2, 2.2.3, Figure 3, Table 5, §2.1; klop1987: §2.1, §4, Table 12, Theorems 4.1, 4.2, the diagram after 4.1); all agree.
- Library declarations opened at the pins: 22 (Mathlib `Relation.church_rosser` Logic/Relation.lean:905, `ReflTransGen.cases_head` :526, `equivalence_join` :946, `Term.realize_subst` ModelTheory/Semantics.lean:122, `HomClass.realize_term` :229, `Group.ofLeftAxioms`, `MulEquiv.ulift`, `Multiset.wellFounded_isDershowitzMannaLT`; Tau Ceti `structureOfGroup`, `realize_one/inv/mul`, `mul/inv/oneOfStructure`, `structureOfGroup_ofStructure`, `MonoidHom.groupLanguageHom`, `Term.subst_subst`, `group.Term.realize_eq_lift`, Buchberger's criterion); all exist as cited. No Newman's lemma, critical pairs or path order at either pin.
- Cross-roadmap citations resolved: WellQuasiOrdersAndKruskal §3.1, §4.1, §4.3, §4.5 at its open head (four definitions verbatim, two theorem statements identical); GroebnerGeometry Layer 1, 1.4 on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is an open pull request that adds a new roadmap, named in the description.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings and nothing else; no `set_option`, no sorry'd data. `#check`-level signatures of the 16 declarations compared with the README: no lost binder, same generality.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`, `aesop`) on a scratch copy: none of the eight theorems closes.
- All eight headline theorems of the README are stated in `Suggested.lean`; none is declared not statable.
- Changes outside the folder: none (three files, all in the folder).

Overlap check: read WellQuasiOrdersAndKruskal, SimplyTypedLambdaCalculus, VarietiesOfAlgebrasAndMalcevConditions; monotonicity and stability of `LpoLT` and of `Rewrites` are shared with WellQuasiOrdersAndKruskal, owner WellQuasiOrdersAndKruskal (§4.1, §3.1) (R01); nothing shared with the other two (the first uses Mathlib's `Relation.church_rosser` and states no Newman's lemma, the second excludes equational deduction and its completeness theorem).

Source independence: 12 passages compared with 2 sources (klop1990, klop1987), none shared; largest share klop1990, about 10 of 21 locators; contents compared with klop1990: independent (Layer 1 draws on its §1.3 and §2.1, Layer 2 on §2.2, Layer 4 on §2.1.2, Layer 3 on none of it). The ISR 2026 slides (4 locators) could not be read.

Research link: Layers 2 and 4 are the critical pair lemma of Huet (1980) and the criterion and group completion of Knuth and Bendix (1970), used to decide word problems of equational theories through Birkhoff's (1935) completeness theorem; README and klop1990 §2.1–2.2.

## Not verifiable

- ISR 2026 basic track, Part 6, slides 7, 17 and 84 (3.1–3.3): the host given in the References failed the TLS handshake on two attempts through the sources service; no other copy was sought. The definition of 3.1 was checked instead against the supplier's Lean definition, which is identical.
- Knuth–Bendix 1970, Huet 1980, Kamin–Lévy 1980: cited through Klop and the slides only; not opened.
- The Prior formalization paragraph (traat-lean, cslib, equational_theories, atlas-lean, term-rewriting-lean, IsaFoR, the PVS development): the repositories were not opened, so the declaration names and commits given there, `LocallyConfluent.terminating_toConfluent` among them, are unchecked.
- Whether any declaration of `Suggested.lean` agrees in name and binders with one of those developments: not checked, for the same reason.

## Source issues

- none

## For the human reviewers

- Scope/licence: the only source cited for the definition and properties of the lexicographic path order (3.1–3.3) is a set of summer-school lecture slides (ISR 2026), unpublished and unreachable during this review; the supplier roadmap cites Gallier (1991), Definition 11.26, for the same order.
- Licence: the README credits five public Lean repositories as prior formalizations (traat-lean MIT, cslib Apache-2.0, three others); they were not opened, so independence of `Suggested.lean` from them was not tested.
- Scope: the two main sources (Klop 1990, Klop 1987) are CWI technical reports, read on the institute's repository.
