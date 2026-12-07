# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `619b15a`, and a check of the pull request's title and description against this head. The one change, in 0.2, is the repair of the previous small correction: the pointer now says that the criterion and the method of the formal proof of 6.2 use the transform of the remainder, which is what 6.2 shows. The title and the description agree with the folder's change against main. There is no finding and no small correction; six format notes, all carried from the previous review, none blocking. One scope question is left to the human reviewers.

## N01 — In the *Proof route* of 6.2 the letters `ψ`, `a`, `b` and `E` each carry two meanings

In one paragraph (lines 1157–1194) `ψ(t; a, r)` is Chebyshev's function and `ψ` also runs over the characters modulo `q`, and `a`, `b`, `E(t)` are a residue class, a residue modulo `d` and the exceptional term, while elsewhere they are the scales, the field `E` or the functions `E_ψ`. `Ψ(t; a, r)` for the prime sum and `u` for the residue modulo `d` would separate them.

## N02 — The layer guide gives algebraic numbers "Arakelov degrees"

Line 68 lists "norms, Arakelov degrees and Weil heights of algebraic numbers"; in 7.2 (e) the degree belongs to the fractional ideal that the number generates. "norms and Weil heights of algebraic numbers and the Arakelov degrees of the ideals they generate" would match 7.2 (e).

## N03 — The table of symbols, line 134, leaves the subscript of `c_ss` unexplained

"(written `c_ss` as in [ShortProof])" would explain it.

## N04 — 7.4 (e), line 1613, reuses `C_q` for an arbitrary constant

In (c) and (d) `C_q` is the constant the item produces; in the hypothesis of (e) any constant is meant, and "for some constant `C`" would say so.

## N05 — The module docstring of `Suggested.lean` is silent on Layer 7

The docstring lists, layer by layer, what the file does not state, and says nothing of the comparisons of Layer 7, which include 7.2 (e) and 7.3 (e). One line for Layer 7 would complete the list.

## N06 — 3.7, line 814, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there", and the next sentence uses `m` for the number of lifts. "its modulus" in place of the first `m` would remove the clash.

## Previous findings

- The previous review (of `619b15a`) had no finding (no R01).
- C01 of that review — repaired: 0.2 now reads "*The transform of the remainder*, which the criterion and the method of the formal proof of 6.2 use"; 6.2's *Method of the formal proof* does use it, and its *Needs:* line rightly omits 0.2.
- N01–N06 of that review: not taken up (untouched text); they stand above under the same numbers.

<details><summary>What was checked</summary>

- The change since `619b15a`: one sentence of 0.2, rewrapped over two lines. Its claim was checked against 6.2: the paragraph *Method of the formal proof* there applies the Tauberian theorem to `v ↦ R_q(e^v)` with "the transform of 0.2" as the identity the theorem asks; the *Proof route* and the *Needs:* line of 6.2 do not use 0.2. The other pointer to these uses (0.1, "see 0.2 and 6.2 for where these are used", of `c_q`) stays true: Step 3 of the route of 6.2 uses `c_q = G_q(1)`.
- The transform identity that the sentence introduces was recomputed (table below).
- The title and the description against the folder's change from the merge base (236 changed lines of the README, no heading removed or added, `Suggested.lean` unchanged): the row "OneSidedPrimeSumBoundsAndAdmissibleData | 6.2: ZerosOfLFunctions" (the README at the merge base does not name ZerosOfLFunctions; at this head only the *Origin*, the *Proof route* and the *Needs:* line of 6.2 and the layer's summary do); "OneSidedPrimeSumBounds 7.2, 7.3" among the derivations written in comparison layers (7.2 (e), 7.3 (e) are the added statements; ArakelovGeometryAndAbelianHeights was a supplier of 7.2 already); the citation of §7.3 (e) by CompositeThetaLiftsAndShortForms 6.1 (present at its head); "no section of a proof layer is removed, renumbered or reordered" and "no Lean declaration is removed or restated" (true of this folder). The *Needs:* line of 6.2 no longer lists 0.2, ZeroFreeRegionsAndPrimesInShortWindows §2.1 and §1.4 and RiemannHypothesisStatementsAndConsequences §8.4a; both roadmaps remain suppliers of other sections, so no supplier is dropped and the description leaves nothing out.
- The automatic checks all passed. The dependency check reports no problem. `Suggested.lean` elaborates with three `sorry` warnings and nothing else. The pull request changes no file outside the ShortGRH family's folders and index.
- The seeded sample falls in the change at 0.2 only; the changed sentence carries no source locator.
- Not verifiable: the part of the description after the heading "Dependencies and the target list", which the quoted text cuts; the umbrella counts in it are generated outside this folder.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.2, the transform of the remainder (the statement the changed sentence introduces) | `Re s > 2`, `D(s) = Σλ_q(n)n^{−s}` | `∫₁^∞ R_q(y)y^{−s}dy = D/(s(s−1)) − 1/(φ(s−1)²) − c_q/(s−1)`; with `D = s/(φ(s−1)) + G_q`: `(G_q/s − c_q)/(s−1)` | agree |
| 0.2, convergence | 0.1 (c) at `y = 1` | `|R_q(e^v)| ≤ |R_q(1)| + 13(e^v − 1)`; integrand `O(e^{(2−Re s)v})`, integrable for `Re s > 2` | holds |
| 0.2 pointer against 6.2 | *Method*, *Proof route*, *Needs:* of 6.2 | *Method* cites "the transform of 0.2"; route proves `c_q = G_q(1)` itself; *Needs:* has no 0.2 | consistent |
| Description row "6.2: ZerosOfLFunctions" | count of the name in the README | merge base 0; head 5, all in 6.2 and its layer summary; *Needs:* of 6.2: ZerosOfLFunctions §8.7 | agree |
| Record against the merge base | layers, headings, Lean declarations | 8 and 8 layers; 0 headings removed, 0 added; 0 declarations changed | kept |

The rows for the untouched statements stand as in the previous review, of `619b15a`.

- Source locators checked: 0 (the change adds or alters none).
- Library declarations opened: 0 new (the change names none); those of the previous review stand.
- Cross-roadmap citations resolved: CompositeThetaLiftsAndShortForms 6.1 and its overview cite §7.3 (e) here (head); the family index cites §§6.3, 6.4 here; no open pull request drops an id this README cites, and this pull request drops none.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD and no CYCLE line.
- Automatic checks: all passed. Elaboration: `sorry` the only warning (lines 83, 97, 106). `Suggested.lean` is unchanged, so the one-tactic probe and the signature comparison were not rerun.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows, CompositeThetaLiftsAndShortForms, the ShortGRH index (all at head); `R_q` and its prime number theorem are owned here (0.1, 6.2) and referred to from ZeroFreeRegionsAndPrimesInShortWindows §4.2; nothing else shared.
- Source independence: changed passages only; 1 passage compared with 1 source ([ShortProof] names only, no prose of it in the sentence), none shared; largest share of the locators is [ShortProof], not reread this round; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); Layer 7 ties the route's objects to Arakelov degrees, Weil heights, Fitting ideals and the explicit formula for Riesz sums. Rests on the README's overview and References.

## Not verifiable

- The description after "Dependencies and the target list": cut in the quoted text, and its umbrella counts are generated outside this folder.
- That [ShortProof] states no comparison of the colength predicate with lengths, elementary divisors or Fitting ideals (7.3 Origin, untouched wording): its text was not read this round.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalisation in a public repository; the README cites no refereed publication for the route itself (README, References).
