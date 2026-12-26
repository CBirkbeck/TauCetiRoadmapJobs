# Review of ClassicalSerreModularity (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted on incremental re-review: the folder is unchanged since the head the previous review read, and no finding remains. The description now states the same-line overlap with pull request #7280 correctly, which settles the one small correction of the previous review; there are no small corrections and no format notes. Nothing is left for a human to decide beyond the final approval.

## Previous findings

- The previous review, of this same head, had no R-numbered finding. Its C01 (the merge-order text omitted #7280) is repaired: the description's last paragraph says the later merge keeps “both the `Layers` qualifier and the narrowed §AL.3.7.2 citation” on the `R33.1/rank-two-unitary-irreducibility` prerequisite line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Strong multiplicity one for isobaric sums, as cited by the two lines the pull request changes (prerequisite line of `R33.1/rank-two-unitary-irreducibility`, and the supplier table) | Over ℚ: `1 ⊞ 1` against `1 ⊞ χ`, χ quadratic; and `1 ⊞ χ` against `χ ⊞ 1` | At `p` with `χ(p) = −1`: `(1 − T)²` against `(1 − T)(1 + T) = 1 − T²`, different on a set of density 1/2; the second pair gives the same multiset `{1, χ(p)}` everywhere | Not almost-everywhere equal, so no false identification; the unordered pair is one representation; a sum of two characters has 2 constituents, a cuspidal `Π` has 1 | none |

The rows for the untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, heading at line 1799, at this head | yes: over a number field, almost-everywhere equality of unramified components determines the multiset of cuspidal constituents with multiplicities and norm twists | the proof applies it to cuspidal `Π` on `GL₂` over a CM field against `ψ₁ ⊞ ψ₂`; a number field, so the hypotheses cover the use |

- Change read: 0 folder lines since `26b4db1`; against the merge base `c1c913c`, 2 lines replaced in `README.md` (lines 601 and 694), both `AL.3` → `§AL.3.7.2`; no heading, layer, target, source or Lean declaration added or removed.
- Supplier section opened: 1 (§AL.3.7.2, statement, hypotheses and needs line read at this head). Source locators newly checked: 0, since no changed passage carries one and none of the seeded sample falls in the two changed lines. Library declarations newly opened: 0.
- Pull request text: title and the full quoted description read against this head and against the head of #7280, where the same prerequisite line (line 604) carries `Layers AG2.0, AG2.3 and AG2.6` and still `AL.3`; the description's last paragraph describes exactly that overlap. The first bullet covers this folder's change. No sentence contradicted.
- Changes outside the folder: only the roadmap folders the pull request owns and its fingerprint-change record.
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Run again here: `depcheck: 164 roadmaps, 905 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: succeeds, the only output the `sorry` warnings at lines 81 and 120. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Overlaps: no cited id dropped by an open pull request, none dropped by this one. The lead on `AlgebraicModularFormsAndSerreWeights R15.3` (line 484) lies in text the pull request does not change and was resolved by the previous review through that roadmap's alias paragraph for R15.1–R15.5.
- Filed text: none found.

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, GL2ModularityLifting; nothing shared: they import the classical lifting inputs from this roadmap, and strong multiplicity one for isobaric sums is owned by AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 and only cited here.

Source independence: changed passages only; 0 passages compared with 0 sources, since the two changed lines are citations of a supplier section and carry no source wording. No layer added, removed or reordered, so the arrangement was not compared again; the earlier review records [KW-II] as the largest share, 20 of 121 locators.

Research link: Layer R33.1 supplies rank-two irreducibility and the unitary-tower inputs to the Khare–Wintenberger proof of Serre's conjecture (2009), beside Skinner–Wiles' ordinary lifting theorems (1999); the changed target rests on strong multiplicity one for isobaric sums (Jacquet–Shalika) and on Barnet-Lamb–Gee–Geraghty–Taylor (2014). Rests on the README summary and [BLGGT] Theorem 5.5.2.

Scope: mainstream mathematics — the change is a correction of a citation and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam by the earlier review; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made, so the kinds given in the pull request's fingerprint-change record were not assessed.
- Source texts and the untouched supplier contracts were not read again in this zero-line re-review; the limits of the earlier reviews stand.

## Source issues

- none

## For the human reviewers

- none
