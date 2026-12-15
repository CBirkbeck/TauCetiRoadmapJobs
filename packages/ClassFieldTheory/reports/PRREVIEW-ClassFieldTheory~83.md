# Review of ClassFieldTheory (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `17bb72a`, and a first reading of the pull request's title and description as they now stand. The two small corrections of the previous review are repaired: §7.2 and §11.3 each carry a Source line whose six Milne locators were read against the text and are right, and the Hilbert-symbol sentence of §7.2 now says that the value `1` is the nonzero element of `ZMod 2`. No finding. Accepted, with one small correction (a count in the description that disagrees with the description's own count) and five format notes, four of them carried over; nothing is left for the human reviewers.

## C01 — The description counts the compactification sections as 19 in two places and as 18 in "How it was checked"

A reader of the paragraph **How it was checked** cannot tell whether one of the sections on the compactification route was not read by a second reader, or whether the number is from an earlier state of the pull request. The opening paragraph says "The other 19, in seven roadmaps, state the toroidal compactifications … and what the routes of those statements use", the table lists 19 such sections (GrossZagierAndArithmeticHeights 6.79; GrossZagierAndArithmeticHeightsPartII 12.14, 12.15; PELModuliPartII 7.11, 10.1, 10.2; ShimuraCompactifications 9.1–9.6; ModularCurvesPartII 18.1–18.3; LatticePackingsAndPerfectForms 5.8–5.10; ComplexManifolds 1.6), and the paragraph **Whole-layer citations** says "the other 19 new sections"; but **How it was checked** says "The 18 sections on the compactifications and their route were each written, read by a second reader …". Write "The 19 sections", or name the one section that was not read that way. In the same paragraph, "All ten roadmaps were then compared" has no antecedent now that twelve roadmaps gain definition sections; "The ten roadmaps named in this sentence" or the like would say which.

What the title and description say of this folder is right at this head: the table row (7.2 and 11.3, the two headings the change adds), the count of 57 sections in seventeen roadmaps (the table's rows sum to 57), and the citations bullet (AnalyticNumberTheoryPartI §§2.7 and 2.17a, IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 and FunctionFieldArithmeticPartII §10.14 each cite ClassFieldTheory §11.3 or FunctionFieldArithmetic §4.11, in the text and in the `*Needs:*` line). The folder gains no supplier and no Lean declaration changes, so nothing of that kind is left unstated.

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2's reciprocity bullet (line 1085) and §11.3's Galois character (line 1600) compose with "the unique isomorphism" of the Galois group with `{±1}`. Tau Ceti has this map as `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`); naming it would tell an implementer that it exists.

## N02 — Downstream consumers omits the roadmaps that need §11.3

The sentence added there names FunctionFieldArithmetic §4.11 for §7.2. AnalyticNumberTheoryPartI §§2.7 and 2.17a and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2, which need §11.3 at this head, appear only in §11.3's closing paragraph.

## N03 — Untouched text: `README.md`, Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2, which §13.2's `*Needs:*` line cites, and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3.

## N04 — Untouched text: `README.md`, §§11.2 and 13.3, Tau Ceti's relative norm of classes

The norm of §13.3 lifts `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`), which neither section names; naming it would tell an implementer that the descent to ideal classes exists.

## N05 — The description has one bullet twice

Under **Citations in other roadmaps**, the bullet that begins "CrystallineCohomology §§CR.6.4–CR.6.5 also state what their frames and admissible lifts use beyond F1.17–F1.18" stands twice, word for word. One copy suffices.

## Previous findings

The previous review, of `17bb72a`, had no finding. Its remarks:

- C01 — repaired: §7.2 ends "Source: Milne, *Class Field Theory*, III Theorem 3.1, p. 107, its case `r = −2` …, III Theorem 4.4(d), p. 113, and Remark 4.5, p. 114"; §11.3 cites V Proposition 5.2, Theorem 5.3 and Example 3.11.
- C02 — repaired: "is `1` in `ZMod 2`, its nonzero value (classically `(a, d)_K = −1`)".
- N01 — not repaired: both sections still say "the unique isomorphism"; written again as N01.
- N02 — not repaired: Downstream consumers names only FunctionFieldArithmetic §4.11; written again as N02.
- N03 — not repaired (untouched text); written again as N03.
- N04 — not repaired (untouched text); written again as N04.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §7.2 Hilbert-symbol bullet, changed clause | `ℚ₂`, `d = a = −1`; lemma at the pin | `−1 ≠ x²+y²` in `ℚ₂`, so `η_{ℚ₂(i)}(−1) = −1`; lemma: `Art(a) = τ ↔ localSymbol … = 1` in `ZMod 2`; classical `(−1,−1)₂ = −1` | agree; the three readings in the sentence coincide |
| §7.2 Source, III Thm 3.1, `r = −2` | `ℂ/ℝ` | `H_T^{−2}(G, ℤ) = G^ab = ℤ/2`; `H_T^0(G, ℂˣ) = ℝˣ/ℝ_{>0} = ℤ/2` | agree with the parenthesis |
| §7.2 Source, III Thm 4.4(d) | `K = ℚ₃`, `a = −1`, `b = 3` | `(−1, 3) = 1` iff 3 a norm from `ℚ₃(i)`; unramified, `v(3) = 1` odd: not a norm; symbol `−1`, `η(3) = −1` | agree with the bullet and its Check |
| §11.3 Source, V Thm 5.3(a),(b) | `ℚ(i)/ℚ`, idele `−1` | `η_∞ = −1`, `η₂ = −1`, `η_ℓ = 1` for odd ℓ: product 1; index of `ℚˣ·N` is `|Gal| = 2` | agree with items 1–2 |
| §11.3 Source, V Ex. 3.11 (item 4) | `d = −1`; `d = 5` | Milne: conductor `∞·(4)` and `(5)`; item 4: finite part `(D)`, real place iff `D < 0`: `(4)·∞`, `(5)` | agree |

The rows for the untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: `artinHomAway` | unchanged line |
| §11.3 | GlobalNumberFields Layers 2, 7, 8, 9, 10 | yes (main, Completed) | yes: moduli and ray class carriers, ray-class dictionary, adele base change, Hecke and ray class characters, `ratModulus` | unchanged line |
| §7.2, §11.3 (prose) | FunctionFieldArithmetic §4.11 | at this head | yes: built from §7.2's local characters; names §11.3 as the number-field case | consumer, not a need |

- Source locators read against the text: 6, all in Milne's *Class Field Theory* (III Thm 3.1, p. 107, milne-cft line 4822; III Thm 4.4(d), p. 113, line 5119; III Rem. 4.5, p. 114, line 5140; V Ex. 3.11, p. 159, lines 7121–7165; V Prop. 5.2, p. 178, line 8075; V Thm 5.3, pp. 178–179, lines 8123–8133). Printed pages read from the running heads. The seeded sample falls in the changed passages at §§7.2 and 11.3 only.
- Library declarations opened: `localArtinMap_quadratic_eq_hilbertSymbol` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Quadratic.lean`), whose conclusion is `localSymbol … = 1` in `ZMod 2` and whose docstring gives the classical value `−1`.
- Cross-roadmap citations resolved: 3 rows above; the description's four citing sections opened at this head (AnalyticNumberTheoryPartI lines 1336, 1344, 1569; IdelicReciprocityCountsAndCyclotomicClassGroups lines 1553, 1568; FunctionFieldArithmeticPartII lines 9102, 9120).
- Record check: since `17bb72a` only `README.md` changes, by 10 insertions and 1 deletion; no layer, item or heading removed or renumbered; against main the folder adds two headings and removes none, and the supplier list is unchanged.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): ten `declaration uses sorry` warnings and nothing else; no `set_option`; binders not re-checked since no declaration changed.
- Pull request text: the live title and description (head `711d69a`) read in full; the table's rows sum to 57 sections in 17 roadmaps, 38 in twelve and 19 in seven; every changed file lies in a folder the description names.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification; nothing shared. Another open pull request (the one marking the core roadmaps) also changes this folder and merges cleanly with this head.

Source independence: changed passages only. The 3 added passages (two Source lines, one clause) were compared with 1 source, Milne's *Class Field Theory*, at the six locators above; none shared, the parentheses being one-clause statements in the roadmap's own words. Largest share: Milne's notes. Contents not compared again: no layer was added, removed or reordered.

Research link: §11.3 is the quadratic idele class character that AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F·L(s, η)`; item 5 matches §13.3, the input that Andreatta, Goren, Howard and Madapusi Pera (2018) use toward the averaged Colmez conjecture. This rests on the README and on agmp.

## Not verifiable

- The description's statements about how the work was checked (who read which section) are not statements about the head and were not checked.

## Source issues

- none

## For the human reviewers

- none
