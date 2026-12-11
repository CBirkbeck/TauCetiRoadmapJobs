# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 069e2a6)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `7dd32de`, and a reading of the pull request's title and description against this head. Accepted: the previous small correction is repaired exactly, the changed sentence is true of both roadmaps it names, and no sentence of the title or description about this folder is contradicted by the head. There is no finding and no small correction; two format notes on untouched text are carried over and do not block. Nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 — repaired: "§1.6 states what CMRankZeroConverse §6.3 needs for the cube-sum curves over `ℚ(ζ₃)`, and §4.6 what its §§4.1–4.2 need for the two theta newforms …" (Downstream consumers, line 754).
- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Line 754: "§1.6 states what CMRankZeroConverse §6.3 needs" | CMRankZeroConverse §6.3 Needs line and its contract for the `j=0` descent, at this head; `y²=x³+1` | Contract: char 0, `ζ∈k`, `End_k(E)≅ℤ[ζ₃]`, `(x,y)↦(ζx,y)`; §1.6 states each clause; `(ζx)³=x³`; `j=0⇒a₄=0`, `Δ=−432b²≠0` | Pass; token still declared there, so "needs" is exact | None |
| Line 754: "§4.6 what its §§4.1–4.2 need" | CMRankZeroConverse §§4.1–4.2 Needs lines and the theta-induction contract | Contract: `A/K`, endomorphisms over `K`, any order, `f_ψ`, `f_ψ̄`, `M_{f_ψ}(1)⊗L≅Ind η̄`, no descent to `ℚ`; §4.6 has the same five clauses | Pass | None |
| Line 754: "EllipticCurveModularityTotallyReal §4.3 uses §1.4" (unchanged clause, same sentence group) | that roadmap at this head | §4.3 cites §1.4, part 4, in its statement and its Needs line | Pass | None |
| Description: "§2.2 states reciprocity only for automorphisms fixing the reflex field", inverse product | §2.2 "Normalized idele and torsion dictionary" | `σ∈Aut(ℂ/E*)`; `f=NΦ(t)⁻¹`, arithmetic Artin | Pass | None |
| Description: counts touching this folder | table of new units; diff against the base | 24 units = 1+1+3+2+1+6+1+1+1+1+6 in 11 suppliers; 19 READMEs and 3 Lean files changed; 8 token-kept declarations = 1+2+1+2+1+1 | Pass | None |
| Description: why §1.5 is skipped | README at this head | "ModularCurvesPartII §§1.1–1.5" and "AutomorphicGaloisRepresentations §1.5" occur in old lines, as another roadmap's section number | Pass | None |

The rows of the previous review for the untouched statements (§§1.4, 1.6, 4.6 and the two headline theorems) stand as in the previous review, of `7dd32de`.

No section changed in this round adds or alters a `*Needs:*` citation; the changed sentence is a consumer list line. Its citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | CMRankZeroConverse §6.3 | yes, `main` | yes: its Needs line asks for the `j=0` descent to the coefficient field | still declared there as a supplier gap; the sentence says "needs", not "uses" |
| Downstream consumers | CMRankZeroConverse §§4.1–4.2 | yes, `main` | yes: both Needs lines ask for theta induction for an arbitrary CM curve over `K` | as above |

- Source locators read against the text: 0; the changed sentence cites no source, and no sampled target lies in the change.
- Library declarations opened at the pin: 0 new; the change names none.
- Cross-roadmap citations resolved: 3 (CMRankZeroConverse §6.3 and §§4.1–4.2, EllipticCurveModularityTotallyReal §4.3), each at this head; both roadmaps are on `main`.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with `sorry` warnings only (lines 72 and 95). Dependency check output: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed or retitled, three are added (§§1.4, 1.6, 4.6), no Lean declaration changes. Nothing changes outside the folders the pull request names as its own.
- Title and description: every sentence about this folder was read against the head (the three new units and what they close, the tokens CMRankZeroConverse keeps, the skipped id 1.5, the contract ArithmeticKTheoryPartII keeps and its reason, the open pull requests editing this README); none is contradicted, and the revision is stated as an addition of three units with nothing moved or renumbered.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, ImaginaryQuadraticClassNumber; nothing shared. The one open pull request whose head conflicts in this README is named in the description, with an order.

Source independence: changed passages only; 1 passage (the consumer sentence) compared with 0 sources, since it cites none; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in the previous review.

## Not verifiable

- The locators of the seeded sample (0.1, 1.2, 2.2, 2.3, 2.4, 3.2, 3.3, 4.1–4.3, 5.2, 5.4) were not re-read: none lies in the changed sentence, and 1.4, 1.6 and 4.6 were checked in the previous review, where 1.4 and 1.6 cite no source.

## Source issues

- none

## For the human reviewers

- none
