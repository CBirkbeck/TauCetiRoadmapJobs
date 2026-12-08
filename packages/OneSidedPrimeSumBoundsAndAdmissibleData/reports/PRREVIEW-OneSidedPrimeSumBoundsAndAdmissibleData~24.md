# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `0773b4c`, together with a reading of the title and of the visible part of the description against this head. The one small correction of the previous review is repaired: the *Needs:* line of 7.3 now names PadicMeasuresIwasawaAlgebras §6.5a, which states the equality of length and valuation of the zeroth Fitting ideal that the comparison with lengths uses, and the citation is sound. The title and the visible part of the description agree with the folder. There is no finding and no small correction; five format notes, none blocking. The points left to the human reviewers are those of the previous review.

## N01 — In the *Proof route* of 6.2 the letters `ψ`, `a`, `b` and `E` each carry two meanings

Unchanged since the previous review (lines 1250–1286): `ψ(t; a, r)` is Chebyshev's function while `ψ` also runs over the characters modulo `q`; `a`, `b` and `E(t)` are a residue class, a residue modulo `d` and the exceptional term, and elsewhere the scales of the data and the field `E`. `Ψ(t; a, r)` and `u` for the residue modulo `d` would separate them.

## N02 — The layer guide gives algebraic numbers "Arakelov degrees"

Unchanged (lines 69–70): in 7.2 (e) the degree belongs to the fractional ideal that the number generates. "norms and Weil heights of algebraic numbers and the Arakelov degrees of the ideals they generate" would match.

## N03 — The module docstring of `Suggested.lean` is silent on Layer 7

Unchanged: the docstring lists layer by layer what the file does not state and says nothing of Layer 7. One line would complete the list.

## N04 — Untouched text: three points of notation in the table of symbols, 3.7 and 7.4 (e)

Unchanged: the subscript of `c_ss` is unexplained; 3.7 writes the modulus `q₀d` as `m` three lines before `m` is the number of lifts; 7.4 (e) reuses `C_q` for an arbitrary constant.

## N05 — The family index describes the *Needs:* line of an index section more narrowly than 7.3 now has it

The family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 258–260) says that an index section may carry "a `*Needs:*` line that names the statements it lists". The *Needs:* line of 7.3 now also names a supplier section, PadicMeasuresIwasawaAlgebras §6.5a, which is an input of the listed paragraph and not a statement that 7.3 lists. "…that names the statements it lists and the sections they use" would cover it.

## Questions for the author

- Does the description, in the part on the six further changes of the reviewers' list, say for this roadmap that Layer 1, 1.1 and 7.3 are retitled under their numbers, that 7.3 becomes an index of 1.1, and that PadicMeasuresIwasawaAlgebras §6.5a and AInfCohomology §AI.1.3, §AI.6.7 are suppliers it did not cite on `main`? The table of newly cited general roadmaps lists only "6.2: ZerosOfLFunctions" for this roadmap, and says that it covers the changes of its own section only; the quoted description is cut before the part in question, so I could not read whether these changes are stated there.

## Previous findings

- The previous review (of `0773b4c`) had no finding.
- C01 (the equivalence with lengths rests on a section no *Needs:* line lists) — repaired: "*Needs:* 1.1; PadicMeasuresIwasawaAlgebras §6.5a (over a discrete valuation ring, `len_O(Q) = v_O(Fitt₀(Q))` for every finitely generated `Q`, …)", in 7.3, the section that owns the comparison.
- N01 (letters in the *Proof route* of 6.2) — not repaired: the paragraph is unchanged; N01 above.
- N02 (layer guide, "Arakelov degrees … of algebraic numbers") — not repaired; N02 above.
- N03 (docstring silent on Layer 7) — not repaired; N03 above.
- N04 (`c_ss`, `m` in 3.7, `C_q` in 7.4 (e)) — not repaired, in text the change does not touch; N04 above.

<details><summary>What was checked</summary>

- The automatic checks all passed at this head. The check that supply runs in one direction read 47 roadmaps and 201 edges and reports no problem: no upward citation and no cycle. `Suggested.lean` elaborates with three `sorry` warnings (lines 85, 99, 108) and nothing else; the file is unchanged since `0773b4c`.
- The changed passage, the *Needs:* line of 7.3: PadicMeasuresIwasawaAlgebras is on `main`, and its §6.5a (Fitting ideals and lengths over discrete valuation rings) proves `length(Y) = v(Fitt⁰(Y))` for every finitely generated module over a discrete valuation ring, with no hypothesis on the characteristic or the residue field; that is the statement the line attributes to it. The paragraph *In standard terms* of 1.1 (lines 351–354) cites the same section for the same equality, and the supplier contracts already name it (line 1731). The edge stands in the comparison layer, so no section of Layers 1–6 gains a dependency.
- Citations of the touched section: the family index cites §7.3 as an index, which it still is; no roadmap cites a letter of 7.3.
- No layer, heading or Lean declaration changes since `0773b4c`; the record against the merge base is as in the previous review (8 layers, Layer 1, 1.1 and 7.3 retitled under their numbers).
- The files changed outside the folder since `0773b4c` are in the folders of the ShortGRH family and its index, which are the pull request's own; the only change to the index is a sentence on CompositeThetaLiftsAndShortForms §6.1. Nothing outside the family is changed.
- Title and description, visible part: "the 25 roadmaps of the family" (this folder and 24 others: 25); the row "OneSidedPrimeSumBoundsAndAdmissibleData | 6.2: ZerosOfLFunctions" (the README on `main` does not name ZerosOfLFunctions; the head cites §8.7 in 6.2, its *Needs:* line and the supplier contracts); "OneSidedPrimeSumBounds 7.2" among the derivations written in comparison layers (7.2 (e), from ArakelovGeometryAndAbelianHeights §1.1, §1.3); "the bounds for quotients through the zeroth Fitting ideal are identified where they are introduced" (1.1 (i), (j) and its paragraph *In standard terms*). The head contradicts none of them.
- Seeded sample: none of its targets lies in the changed line; 1.1, which the changed line cites, is unchanged, and its citation of §6.5a was resolved as above.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `len_O(Q) = v_O(Fitt₀(Q))`, as cited from PadicMeasuresIwasawaAlgebras §6.5a | `Q = 0`; `O/π²`; `(O/π)²`; `O × O/π` | `0 = v(O)`; `2 = v(π²)`; `2 = v(π²)` (annihilator would give 1); `∞ = v(0)` | holds; agrees with the supplier's Checks |
| 1.1 *In standard terms*: `M ⊸_z N ⇔ len_O(M/(M ∩ N)) ≤ v_O(z)`, the comparison 7.3 lists | `M = ℤ_p²`, `N = pℤ_p ⊕ ℤ_p`, `z = p`, `1`, `0` | length 1; `v(p) = 1 ≥ 1` and `diag(p, 1)` exists; `v(1) = 0 < 1` and `1 ∉ (p)`; `z = 0`: `∞ ≥ 1`, zero matrix | holds |
| *Needs:* line of 7.3 | the three bullets of 7.3 and the named supplier | 1.1 (g), (h), (i), (j) and the paragraph exist; §6.5a on `main` states the equality for finitely generated modules | resolves |

The rows for the untouched statements stand as in the previous review, of `0773b4c`.

- Source locators checked: 0 (the change adds none into a source text).
- Library declarations opened at the pins: 0 new; the supplier's `*Lean:*` name for the equality, `TauCeti.length_eq_idealOrderIsoENat_fittingIdeal_zero`, was read in §6.5a, not opened.
- Cross-roadmap citations resolved: 1, PadicMeasuresIwasawaAlgebras §6.5a (on `main`); citations of §7.3 and §1.1 by the family index and CompositeThetaLiftsAndShortForms read at this head.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`.
- Elaboration: `sorry` the only warning (3 declarations); no statement changed, so the signatures stand as compared in the previous review.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows, CompositeThetaLiftsAndShortForms and the ShortGRH index, at this head; the equality of length and valuation of `Fitt₀` over a discrete valuation ring is owned by PadicMeasuresIwasawaAlgebras §6.5a and cited here; the determinant criterion and its forms on `Fitt₀` are owned here (1.1) and cited by CompositeThetaLiftsAndShortForms; nothing else shared.
- Source independence: changed passages only; 1 passage (the *Needs:* line of 7.3) compared with 0 source texts, as it carries no locator into a source, and with the supplier section it cites, none shared beyond the formula; largest share of the locators is [ShortProof], not read this round; no layer is added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); 6.2 also rests on the prime number theorem in ray classes with an error term. Rests on the README's overview and References.

## Not verifiable

- The part of the description after the point at which the quoted text is cut, where the six further changes of the reviewers' list are set out: whether it states the new titles of Layer 1, 1.1 and 7.3 and the suppliers that 1.1 and 7.3 newly cite could not be read (see the question above).
- "[ShortProof] proves (a)–(g) and states no comparison with the Fitting ideal" (1.1, method) and "the form in which [ShortProof] states it" (1.3 (c)): no copy of [ShortProof] at the cited commit is held among the operator's local texts; unchanged text.

## Source issues

- none

## For the human reviewers

- Decision applied (colength as the zeroth Fitting ideal, identified where introduced): 7.3 is an index; its statements (a)–(d) and Checks of `main` stand in 1.1, and its *Needs:* line now names the supplier of the equality with lengths.
- Scope: the route follows [ShortProof], a Lean formalisation in a public repository; the README cites no refereed publication for the route itself (README, References).
- Not tested: [ShortProof], the source with the largest share of the locators, was not read this round; wording and arrangement were not compared with it (the change adds no locator into it and no layer).
