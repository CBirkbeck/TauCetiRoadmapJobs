# Review of SecondOrderConservation (pull request #10924 at 453896b)
**Verdict:** accepted

**Summary.** Accepted for human review. The outline now limits oracle truth to Σ⁰₁ with coded prefixes, and the proof of nonconservation converts both diagonal fibre indices without changing their domains. No findings, small corrections or format notes remain. The earlier request for human verification of the three published texts still stands.

## Previous findings

The review of `5cec995` had no open blocking findings. Its three remaining remarks are resolved.

- C01 — repaired: README line 33 distinguishes set-free truth at every level covered by §0.3 from the finite-prefix oracle case used in §2.3.
- C02 — repaired: README line 211 applies `toSingleOracleCode` to both indices and cites `eval_toSingleOracleCode` for domain preservation.
- N01 — repaired: The docstrings at Suggested.lean lines 425 and 692 identify the canonical arithmetic reduct in both local scopes.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 set-free truth | ℕ, ∃x ∀y (x+y=y), then replace y on right by 0 | x=0 works first. For y=1 no x works second. Formula and Σ⁰₂ satisfaction both give true, false. | agrees | C01 |
| §§0.3, 2.3 oracle truth | ∃x (x=2 ∧ x∈A), A={2} or ∅ | Length 2 gives 00 for both. Length 3 gives 001 and 000. Prefix test and membership give true, false. | level one suffices | C01 |
| §2.2 code translation | diagonal outputs 0, 1, 2, divergence | Ordinary domain pairs (1,0), (0,1), (0,0), (0,0). Empty-oracle pairs (1,0), (0,1), (0,0), (0,0). | identical | C02 |
| §2.2 separation | hypothetical first witness stages (1,3), (3,1), (2,2) | Race predicates give (1,0), (0,1), (0,0). Overlap always 0. Separator sentence entailed by WKL₀, false in REC. | Σ¹₁ conservation fails | C02 |
| §§3.1–3.3 local reduct instances | standard PRA, 0<0 and 0<1 | 1∸0=1 and 1∸1=0. Both reducts give false, true, matching strict order. | both equal by rfl | N01 |

The rows for untouched statements stand as in the previous review of `5cec995`.

- Filed text: none found.
- Six changed lines, zero new external locators. Five supplier citations in §2.2 and three connected references in §0.3 verified below.
- Six pinned declarations in `TauCeti/Computability/` at `Inseparable.lean` 152, 162, 167, 174 and `SingleOracle/Code.lean` 757, 852. Three in `TauCeti/SecondOrderArithmetic/Subsystems/Basic.lean` 176, 183, 197.
- Title and description agree with the addition. Logic has `core = true`. No outside changes or fingerprint transitions.
- Automatic checks passed, including the targeted build, text and supplier-gap checks. Direct elaboration gave only 29 `sorry` warnings.
- All 80 `#check` signatures and two local instances elaborated. Both reduct equalities closed by `rfl`. None of the 29 admissions closed by `rfl`, `infer_instance` or `simp`.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`
- `sections: 0 finding(s) against 56b665dd031e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | SecondOrderArithmetic §2.5 | yes | yes | 200, finite-prefix comparison over RCA₀ |
| 0.3 | SecondOrderArithmetic §3.1 | yes | yes | 232, computation traces |
| 0.3 | ComputabilityTheory §3.1 | yes | yes | 752–760, diagonal halting |
| 2.2 | SecondOrderArithmetic §2.5 | yes | yes | 197, bounded comprehension |
| 2.2 | SecondOrderArithmetic §2.6 | yes | yes | 209, WKL₀ |
| 2.2 | SecondOrderArithmetic §3.1 | yes | yes | 232–233, single-oracle domains and REC |
| 2.2 | SecondOrderArithmetic §3.4 | yes | yes | 271, separation over RCA₀ |
| 2.2 | ComputabilityTheory §5.1 | yes | yes | 1009–1026, ordinary indices and inseparability |

Overlap check: read SecondOrderArithmetic and ReverseMathematics on main and #6810, HigherRecursionTheory on main, ShoenfieldAbsoluteness #10161, AdmissibleSets #6756 and FirstOrderInterpretability #10625. SecondOrderArithmetic owns the trace bridge and separation equivalence. ComputabilityTheory owns the fibre indices. No competing owner of the conservation argument.

Source independence: changed passages only. Compared the two README edits with two supplier roadmaps and the two docstrings with the local reduct definition. No borrowed prose found. DM has 45 of 81 source mentions. No layer changed order or scope. The earlier contents comparison was limited to chapter headings. Full texts of DM, S and H remain unverified.

Research link: Simpson (2009), chapter IX, connects first-order parts and weak König’s lemma to conservation for Hilbert’s program. Dzhafarov and Mummert (2022), chapters 5–7, treat the arithmetic, induction and forcing used in reverse mathematics. Evidence from publisher contents and README lines 7–10.

Scope: mainstream mathematics — Reverse mathematics and arithmetic model theory. Publisher records verified for [Simpson, Cambridge University Press 2009](https://assets.cambridge.org/97805218/84396/frontmatter/9780521884396_frontmatter.pdf), [Dzhafarov–Mummert, Springer 2022](https://link.springer.com/book/10.1007/978-3-031-11367-3) and [Hájek, Oxford University Press 1993](https://academic.oup.com/book/54466). No author matches ericastor. No personal repository is cited. Layer 0 directly extends pinned L₂ and induction.

## Not verifiable

- The previous review lacked full texts for DM (Springer preview), S (Cambridge book record only) and H (Oxford denied access). No changed passage adds a book locator.

## Source issues

- none

## For the human reviewers

- Check DM, especially §§6.3 and 7.6–7.7, against the detailed contents and prose. The publisher’s chapter list allowed only a coarse comparison. S and H also require text and locator checks.
