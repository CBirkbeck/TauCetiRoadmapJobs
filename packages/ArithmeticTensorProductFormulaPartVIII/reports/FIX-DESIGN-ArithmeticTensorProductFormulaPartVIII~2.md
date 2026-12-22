# FIX-DESIGN-ArithmeticTensorProductFormulaPartVIII~2

Repair of the design after the review `REV-DESIGN-ArithmeticTensorProductFormulaPartVIII` of b64d8aa (verdict needs_changes: two P2 findings, five small corrections, three format notes). Both findings are right and both are applied. Every small correction and format note is applied too. Files changed: `packages/ArithmeticTensorProductFormulaPartVIII/design/README.md`, `packages/ArithmeticTensorProductFormulaPartVIII/design/plan.json` and `packages/ArithmeticTensorProductFormulaPartVIII/sources.toml`.

## F01 (P2) — applied

Verified: ArithmeticTensorProductFormulaPartIII §2.1 (open pull request #7833, head 28e3d98, a new roadmap folder earlier in the merge order) defines a flat over a field on a metric space of sites. It is a dual-test price of ArithmeticTensorPricesPartII §8.4 whose wire pseudometric is the distance, and (F_d) is (F_E) for E = ℝ^d. That is word for word the statement 0.7 wrote out, and its downstream list names this roadmap. The filed text cites "Part III §2" (preamble, and the Needs of filed §§8 and 10).

Change:
- 0.7: "(F_d) is the statement that … written out here" → "(F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 …".
- The Needs and Dependencies of 0.7, 0.8, 8.2, 10.1, 10.2 and 14.2 (every user of (F_(k+1))) cite it.
- New contract subsection; the Scope and Conventions follow.
- Plan: gap `flats-statement` removed, supplier added.

## F02 (P2) — applied

Verified: ArithmeticTensorPrices §3.1 (main) says complex x, y are P-close if x − y = 2^P·g + e, with g a Gaussian integer and |e| ≤ 2^(−P). It also gives symmetry, monotonicity, the sum of two, and the real case g ∈ ℤ.
- If x − y is real, taking real parts gives an integer g, so for rationals the relation is exactly |x − y − 2^z·d| ≤ 2^(−z).
- The converse is trivial: an integer d is a Gaussian integer.

Change:
- 0.2 defines Near_z as P-closeness of ArithmeticTensorPrices §3.1 at P = z; the integer form is an equivalent.
- (i) cites symmetry and monotonicity there.
- Needs, Dependencies and a new contract subsection cite it; the Scope sentence moves to "left to other roadmaps".
- Plan: supplier and prerequisite added, gap detail narrowed.

## Small corrections and format notes

All applied; none is disputed.

- **C01**: the README key EU becomes OAI26, the manifest's key, in the Conventions, 4.2, 7.5 and the References.
- **C02**: I read Speed/Radix/Step.lean myself through its repository page at 25d68c0, using the sources service on a scratch manifest, so the package manifest gets no new key.
  - It has `structure Frame`, and `lemma frame` with 256 ≤ t, b = t^128 and n = t·m.
  - `def run` returns a truth value, B + B calls in Call(b, 4w) and t child calls in Call(m, w).
  - `lemma run_verify` assumes `Nat.clog 2 n ≤ w`, and the conclusion is iff `u = f.witness c ∧ c.Valid`.
  - Changes: the "not read" remarks are dropped from 7.4, `Frame` is added to its locator, and the OAI26lib version note in `sources.toml` says how the file was read.
- **C03**: Parts IV, V, VI, VII and IX are now described as planned.
  - A new Conventions bullet, "The planned parts", says what each is planned to state, taken from the filed text's list of subjects.
  - Every "home is …" sentence of Layer 0 now reads "planned home".
  - Present-tense claims are made planned in the Summary, the Flats convention, 0.7, 10.2, 14.2, the downstream consumers and the Scope.
- **C04**: the three units for ExpanderGraphsPartII and ChernoffBoundsForBoundedSums now read as they will in their suppliers.
  - The status lines are dropped.
  - Each unit's needs line uses the supplier's own ids ("Needs line: 5.1; 5.2; Tau Ceti …; Mathlib …"), and so do the cross-references inside the units. A sentence before the units says that bare numbers in them are the supplier's.
  - The Chernoff unit numbers its clauses (1) and (2). The sample-without-replacement fact (`TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`) moves into the route of (2), and 7.2's reference changes from clause (3) to clause (2).
  - The plan's `gaps[].detail` for the three units says the same, for the package lane.
  - These needs lines are plain prose, not `*Needs:*` labels, so this README's section check does not read the suppliers' bare ids as its own. The package writes the units with real `*Needs:*` labels.
- **C05**: 9.2's *Needs:* line, its Dependencies sentence and its plan prerequisites gain §§3.1 and 3.2.
- **N01**: the Clause labels bullet now says that clause letters run through a layer, so 14.2(c) is clause (c) of Layer 14, and that the other parts cite a clause by layer and letter. The three examples are kept.
- **N02**:
  - The Conventions sentence "nothing was built … is not checked" becomes: the library's declarations are cited as text at the commit named, and a citation vouches for a statement and its route, not for the absence of `sorry` or axioms.
  - "read as far as the section says" is dropped from T2, and "by statement", "read for its main lemmas" and "not read" are dropped from the locator and status lines of 5.1, 5.2, 6.2, 7.4 and 10.2.
  - "read as text, not built" in the References becomes "cited as text at that commit".
- **N03**: the Check now reads "at w ≥ 1 the two readings give the same valid targets for every src only when dst is an involution". Witness: for a non-involution, take src the indicator of dst⁻¹(i) at an i with dst⁻¹(i) ≠ dst(i).

## Checks

Dependency check, after the edits:

```text
candidate: ArithmeticTensorProductFormulaPartVIII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 292 edges, 0 problem(s)
```

No UPWARD or CYCLE line. ArithmeticTensorPrices (ORDER line 520) and ArithmeticTensorProductFormulaPartIII (line 525) both stand before BooleanCircuitsAndBitArithmetic (line 547).

Section check, after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 28e3d98)
sections: 0 finding(s) against d98fc5a08b32 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Negative control, on a scratch copy only: I changed the two new citations to `ArithmeticTensorProductFormulaPartIII §2.97` (0.7) and `ArithmeticTensorPrices §3.97` (0.2). The check then reported exactly two UNRESOLVED lines, "… §2.97: not in the README" and "… §3.97: not in the README". So it reads the new citations against the Part III head and main.

Other checks run locally:
- The worker's `design.validate_plan` returns no problems. The summary is "15 layers, 38 targets, 47 tests, 12 gaps (12 for suppliers)", one gap fewer because `flats-statement` is gone.
- The README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) find nothing.
- The manifest validation of `sources.toml` finds no problems.
- The worker's check found that the OAI26lib `version_note` was 1003 characters, over the limit. It is now 723 characters. The list of the thirty-one Speed file names is replaced by the folder (Speed, with its subfolders Radix, Box and Assemble), the declaration names read in Step.lean are dropped, and SpeedSpec, which was named twice, is now named once. Nothing else in the manifest changed.
- The design has no `Suggested.lean`, so nothing was elaborated.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main d98fc5a | yes | definition; symmetry; P′ ≤ P; sum of two; real case g ∈ ℤ |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head #7833 at 28e3d98 | yes | flat over ℚ on E; (F_d) = (F_E) at E = ℝ^d; its consumers list names this roadmap |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.2 definition via ArithmeticTensorPrices §3.1 | z = 0, x − y = 1/2; z = 1, x = 0, y = 1 | z = 0: g = 0 or 1 with e = ±1/2, and complex g = a ± i would need (x − y − a)² + 1 ≤ 1, so g real; z = 1: x − y = −1, with g = 0 e = −1, g = −1 e = 1, both > 1/2 | equivalent to the integer form; not 1-close, as the 0.2 Check says | none beyond F02 |
| 0.2 Check "transitivity costs a bit" under the cited definition | z = 2: 0, 1/4, 1/2 | d = 0 errors 1/4, 1/4; 0 vs 1/2: d = 0 gives 1/2 > 1/4, d = ±1 gives 7/2 or 9/2 | holds | none |
| 0.2(i) monotonicity cited | z = 3 → z′ = 1, x − y = 8 + 1/8 | 8 = 2·4 ∈ 2ℤ and 1/8 ≤ 1/2 | holds | none |
| 0.7 (F_d) as Part III's | d = 0, 1, 2, k + 1 ≥ 2 | (F_0): zero price on a point (Part III Check); (F_2): ArithmeticTensorPricesPartII §8.4(d); orientation and speed classes use d = k + 1 ≥ 2 | same statement as before | citation only |
| 10.1 route with Part III's flat | k = 1, L = M_F = 1, diodes at ±e_0 | ρ = √2: (chain) η ≥ 0.414, (edge) η ≥ 0.586 | still refutes η < 1/2 | none |
| 9.2(iv) needs | meter of (K, H) and ticks | meters from 3.1(a), ticks from 3.2(b) | needs complete | C05 |
| Chernoff unit (2), renumbered | I = {0, 1}, one k, x = 1_{0}, z = {0}, t = 1, v = 0 | μ = 1/2; identity 1/2 > 1/4; transposition −1/2 ≤ 1/4 | some σ, not every σ | numbering only |
| Chernoff unit route of (2) | K empty; |z_k| = |I| | K empty: nothing to prove, |K| = 0 ≤ e^v for every v; z_k = I: the sum is |I|·μ_k for every σ, gap 0 ≤ v + t²·|I|·(b − a)²/8 since |K| ≥ 1 forces v ≥ 0 | holds | none |
| ExpanderGraphsPartII units with bare ids | the same statements | r = 2, A = 1, one vertex: 1 + 1 = 2 = r·|S|; n = K = 1, m = 16, r = 4, A = 2: 80.3 ≤ 85.3 | unchanged | none |
| 0.4 Check (N03) | n = 3, w = 1, dst a 3-cycle, src = (0, 0, 1) | readings (1, 0, 0) and (0, 1, 0); indicator src at i = 0: dst⁻¹(0) = 2 ≠ 1 = dst(0) | differ, as stated | wording |

## Beyond the filed text

- Citations of ArithmeticTensorProductFormulaPartIII §2.1 on the *Needs:* lines of 0.7, 0.8 and 14.2 (the filed text has "Part III §2" only on filed §§8 and 10 and in its preamble).
- Citation of ArithmeticTensorPrices §3.1 for the relation of 0.2.
- §§3.1 and 3.2 on 9.2's *Needs:* line.
- A Conventions bullet saying what the planned Parts IV, V, VI, VII and IX are to state, taken from the filed text's list of subjects.

## Doubts about the filed text

None new.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Preamble, "Owned elsewhere and not restated": Part III §2, flats and (F_d) | Conventions; 0.7; Scope; contracts | cited: ArithmeticTensorProductFormulaPartIII §2.1 (the design wrote it out in 0.7; the citation as filed is restored) |
| Preamble, "Owned elsewhere": Part IV §2, the two errors (Near_z) | 0.2 | moved by the design (Part IV is not citable); the relation is now cited: ArithmeticTensorPrices §3.1, the further rules stated in 0.2. The Part IV statement it covers is the same, for rationals. |
| §4 (comparison with the manuscripts) | 4.2 | reworded (key EU → OAI26) |
| §5 | 5.1, 5.2 | reworded (locator annotations) |
| §6 | 6.2 | reworded (locator annotations) |
| §7 and its addition to CB Layer 5 | 7.2, 7.4, 7.5; contracts | reworded. The addition's (1) is the same. Its (2) is cited: Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, in the route of the unit's (2). Its (3) is numbered (2). 7.4's locator lists Frame, frame, run, run_verify as filed. |
| §8 | 8.2 | same: the filed Needs citation "Part III §2" is carried as ArithmeticTensorProductFormulaPartIII §2.1 |
| §9 | 9.2 | same statement; Needs gains §§3.1 and 3.2 |
| §10 | 10.1, 10.2 | same: "Part III §2" carried as ArithmeticTensorProductFormulaPartIII §2.1; the remark on Part IX reworded as planned |
| §14 | 14.2 | same statement; the remark on Part IX reworded as planned |

## For the maintainer

- **Who owns Layer 0 is not settled here.** The reviewer's question, whether Parts IV and V cite 0.1–0.9 or Layer 0 moves to Part IV, is a family-wide decision and nothing in this package can settle it. Background:
  - The design of ArithmeticTensorProductFormulaPartIV is on another board branch (commit 8454ed25c, not yet accepted). It states scales, largeness, closeness of rationals, balance certificates, encodings, calls and paid functions itself, in its Layers 1–5.
  - This README's Scope says Layer 0 is stated here once and cited by the later parts.
  - Once one owner is chosen, the other text should cite it. If Part IV takes Layer 0, this roadmap has to move after Part IV in the merge order.
  - The closeness of Part IV's 2.1 should cite ArithmeticTensorPrices §3.1, as 0.2 now does.
- **New supplier edges.** ArithmeticTensorProductFormulaPartIII (an open pull request, earlier in the merge order) and ArithmeticTensorPrices (main). Part III must reach main before this roadmap's port.
- **Plan.** Gap `flats-statement` is removed; the plan has 12 gaps, 9 of them stated in this roadmap and 3 for supplier units. No name that other roadmaps cite was changed.
- **Package lane.** The three supplier units are to be written with real `*Needs:*` lines in the suppliers' own ids, as `gaps[].detail` says.
- Ownership against open pull requests: checked for flats and closeness against the open heads given (Part III, at #7833) and main. No other object was touched.
