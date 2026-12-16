# Review of DeligneInterpolationCategories (pull request #6419 at 30018ba)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The one change since the previous review is the sentence of §4.2 that the previous format note asked for: finite length of `X^n` is now derived from the bound on strict chains of subobjects before the estimate `length(X^n) ≤ N^n`, and I checked that count. Two points for a human are carried from the previous review.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | ClassicalGroups §§6.1–6.2 | yes, on main | yes | `GLₙ ↓ GLₙ₋₁`; `SOₙ ↓ SOₙ₋₁` and `Spₙ ↓ Spₙ₋₂` |
| 4.2 | TannakianCategories §4.4 | yes, on main | yes | super fiber functor over a nonzero commutative super algebra with finite projective values; moderate growth = every `X^{⊗n}` of finite length and `length(X^{⊗n}) ≤ Nⁿ`; cited for the definitions only |

Dependency check: `depcheck: 36 roadmaps, 139 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read TemperleyLieb (main and its open revision), TannakianCategories, NonsymmetricTannakaReconstruction, FusionArithmeticAndLifting, DistinguishedObjectsAndQuasiHopfIntegrals, BraidedFusionWittAndCores, BasedRingsAndFusionGradings; nothing shared beyond what is cited from its owner. The changed sentence adds no object; the growth implication of §4.2 is still stated in no other roadmap, and TannakianCategories §4.4 states the converse direction.

## Previous findings

- N01 — repaired: "For any strictly increasing chain of subobjects of X^n, each successive nonzero subquotient has nonzero residue-field image … at most N^n strict steps. Deduce that X^n has finite length".

The previous review had no finding (R) and no small correction (C).

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 4.2 strict chains in `X^n` have at most `N^n` steps (changed) | chain `A_0 ⊊ … ⊊ A_m ⊆ X^n`; `X = k^{1|1}`, `n = 1, 2, 3` | exactness: `Σ dim(ω(A_i/A_{i−1})⊗K) ≤ dim(ω(X)⊗K)^{⊗n} = N^n`, each term `≥ 1`, so `m ≤ N^n`; example: `N = 2`, bounds `2, 4, 8`, lengths `2, 4, 8` | true | none |
| 4.2 finite length from the chain bound (changed) | ascending and descending chains | both stabilise after at most `N^n` strict steps, so `X^n` is Noetherian and Artinian; a composition series is a strict chain, so `length ≤ N^n` | true | none |
| 4.2 total dimension is multiplicative (used by the change) | `k^{1|1} ⊗ k^{1|1}` | `k^{2|2}`: total `4 = 2·2`; superdimension `0` would give bound `0`, false; the text says "total even-plus-odd" | true | none |
| 4.2 moderate growth as the supplier defines it (cited) | TannakianCategories §4.4 | definition has two clauses, finite length and `≤ Nⁿ`; the head now proves both | agree | none |

The rows for the untouched statements stand as in the previous review, of `9ac708e`.

- Source locators checked against the text: none new; the diff changes no locator, and EGNO Remark 9.12.6 and Theorems 9.12.10, 9.12.13 stand as read before.
- Library declarations opened at the pin: none new; the change names none.
- Cross-roadmap citations resolved: 2 rows above, both on main, both state what is used.
- Automatic checks: all passed on this head; the dependency check is clean; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with no message; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Headlines: unchanged; none is statable at the pins, and the module docstring says so headline by headline.
- Pull request text: the description states this change ("§4.2 proves the strict-subobject-chain bound and finite length before the simple-constituent estimate") and names this head; nothing contradicts the head.

Source independence: changed passages only; 1 passage compared with 2 sources (EGNO Remark 9.12.6; TannakianCategories §4.4 as the restatement of Deligne 2002), none shared; largest share EGNO, 24 of 35 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 and Deligne 2007 were not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik and Comes–Wilson as read.

## Not verifiable

- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; the locators agree with those TannakianCategories §4.4 on main gives, and the steps of the route were checked by computation.
- Deligne, La catégorie des représentations du groupe symétrique S_t (2007), §8.3: no legal copy read; confirmed only through Comes–Ostrik's reference before their Definition 6.7.

## Source issues

- none

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex", that no Lean ran locally, and gives the contributor's e-mail address; the README does not carry that line.
- **Not tested.** Deligne 2007, the primary source for the symmetric-group category and its universal property, could not be read; §2.1 was checked by computation and against Comes–Ostrik only.
