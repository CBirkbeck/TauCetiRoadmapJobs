# Review of ArithmeticTensorPrices (pull request #7833 at 0bce930)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `8ad636a`. I checked the added §11.4 and its declaration `AdelicHeightInequality` again at this head; the folder is the same, byte for byte, as at the head the previous review read. The mathematics is sound: the predicate reads the same in the README and in Lean, both implications to the predicates of 11.1 hold, and both Checks are true. The one finding is unchanged: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. The change adds no such citation, and the repair asks for no text, only the merge order the description already gives. Four small corrections and two format notes from the previous review stand, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite: a roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, at the merge base and at this head alike, among them the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374) and the Dependencies of Layers 3 and 4 (lines 324, 366). No folder of that name is in the tree of main; the roadmap is open as #6836, where its §1.3 (placed tensors) is at line 78 of its README. The added 11.4 needs only 2.1, 8.3 and 11.1, so the change adds no such edge.

The smallest repair changes no text: this pull request merges after #6836, as its merge-order paragraph already says. Rewriting the citations would touch every layer from Layer 3 on, and is not asked.

## C01 — 11.4 cites no source, so the Conventions' sentence that ATG or ACT locates every statement outside its list (line 28) is untrue of it.

Line 28 lists the sections that cite no published source and adds "Elsewhere ATG or ACT locates a statement". 11.4 is not in that list and cites neither. ArithmeticTensorProductFormulaPartIII 4.1 already gives a locator for the same predicate: OAI26lib HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor.

One sentence in 11.4 would do, in the form 11.1 uses: "No published source is cited; OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the predicate for exact prices, as context only." Line 28 is old text that a supplier addition leaves alone; its list can take 11.4 at the roadmap's next revision.

## C02 — Scope and ownership still says that implications among the predicates of Layer 11 are not in this roadmap, while 11.4 proves two.

Line 932 lists "implications among the predicates of Layers 11 and 12" under "Not in this roadmap, and treated in ArithmeticTensorPricesPartII". 11.4 now proves here that the adelic height inequality implies both predicates of 11.1, so a reader planning from the Scope section looks for them in the wrong roadmap.

The Scope section is not one of the lists a supplier addition may extend. A clause in 11.4 keeps the text consistent: "These two implications are proved here; the other implications among the predicates of 11.1 and 12.1 are those Scope and ownership leaves to ArithmeticTensorPricesPartII." Line 932 can follow at the next revision.

## C03 — The Check "The added infinite rate" is over ℚ, where the one infinite place has weight 1, so it cannot tell the rate a_w from the Lean rate β_w = n_w·a_w.

Over ℚ, a_∞ = log₂‖T‖_∞ and arch(T) = 1·log₂‖T‖_∞ are equal by definition, so the Check passes even when the rate is weighted by mistake, which is the slip the Lean normalisation invites.

A version that can fail: over ℚ(√2), T = (1, 1) has ‖T‖_w = √2 at both real places, each of weight 1/2. The rates a_w = 1/2 give Σ_w n_w·a_w = 1/2 = arch(T); rates already multiplied by the weights, a_w = 1/4, give 1/4.

## C04 — The description says no file outside the new folder changes and nothing else in the supplier folders changes, but this folder gains a section and a Lean declaration.

The validation sentence says that the diff of files lying outside the new roadmap's folder has no path at all, although the pull request changes three other roadmaps' folders. The supplier paragraph says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes", and in this folder the pull request also appends `AdelicHeightInequality` to `Suggested.lean`. A reader who trusts the count would not open the Lean file.

This text would be right: "Supplier additions: ArithmeticTensorPrices §11.4, with its declaration `AdelicHeightInequality` at the end of that roadmap's Lean file; [the other two folders]. Outside the new folder only these additions change."

## N01 — The README's lists do not record 11.4.

The Dependencies of Layer 11 (line 822) stop at 11.3, and the downstream consumers (lines 904–916) do not name ArithmeticTensorProductFormulaPartIII, which cites §§2.1, 8.3, 9.2, 11.1 and 11.4. A sentence at the end of each list would do.

## N02 — `AdelicHeightInequality` is a definition that no statement of the Lean file uses.

So the module docstring's "with the few definitions they need" and the Conventions' "Every headline statement is in the Lean file, with the definitions it needs, and nothing else is" (line 29) no longer describe the file. A clause in 11.4 saying that the predicate is stated in Lean for its consumers would keep the record straight; the old lines can follow at the next revision.

## Previous findings

The previous review read this pull request at da1e5c2. Since then only one line of ArithmeticTensorProductFormulaPartIII's README changed; this folder and the description are as they were.

- R01 (the upward edge to SpectralPointsOfPlacedTensors): not repaired. The supplier is still absent from main and the 51 lines stand. It is R01 above.
- C01 ("Elsewhere ATG or ACT locates a statement", line 28, against a section with no locator): not repaired; C01 above.
- C02 ("implications among the predicates of Layers 11 and 12", line 932): not repaired; C02 above.
- C03 (the Check over ℚ): not repaired in this folder; C03 above. The consumer's own Check, in ArithmeticTensorProductFormulaPartIII 4.3, was changed to ℚ(√2); the Check of 11.4 was not.
- C04 ("nothing else in those folders changes"; the validation sentence that counts no changed path outside the new roadmap's folder): not repaired; C04 above.
- N01 and N02: not taken up; repeated above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, definition | ℚ, T = 2 at one site, H = 0 on nonzero tensors (flexible), s = {∞, 2} | δ > 0 forces Z_v = 0 for n ≥ 1; a_∞ ≥ 1, a_2 ≥ −1; least Σ n_v·a_v = 1 − 1 = 0 | holds, with equality | none |
| 11.4, s must contain ∞ (negative control) | ℚ, T = 2, s = {2} | Z = 0, a_2 = −1: \|2^n\|_2 = 2^(−n) ≤ 2^(−n); Σ = −1 < 0 | the clause "containing all infinite places" is needed and stated | none |
| 11.4 ⇒ height inequality of 11.1 | ℚ(i), T = (1, 1), s₀ = {(1 + i)}; s₀ empty | H(0) = −∞ ≤ n(H(T) − δ); a_w = log₂√2 = 1/2, n_w = 1; Σ_s = n_v·a_v + 1/2 = n_v·a_v + arch(T); s₀ = ∅ gives arch(T) ≥ 0 | holds | none |
| 11.4 ⇒ archimedean obstruction | α, γ > 0; ℚ(√2) (weights 1/2, 1/2), ℚ(i) (weight 1) | Σ_w n_w·(−α) = −α in both; −α ≥ 0 contradicts α > 0 | holds | none |
| Check "Z_v = 0 is consistent" | ℚ, T = 6 and T = (2, 3), s = {∞, 2, 3} | 6: 2.585 − 1 − 1.585 = 0; (2, 3): log₂√13 = 1.850, finite terms 0 and 0 | true | none |
| Check "The added infinite rate" | ℚ, T = (1, 1); ℚ(√2), T = (1, 1) | ℚ: a_∞ = 0.5 = arch(T); ℚ(√2): Σ n_w·a_w = 0.5 = arch, weighted variant 0.25 | true; over ℚ it cannot separate the variant | C03 |
| `AdelicHeightInequality` against 11.4 | finite and infinite branch, conclusion | finite: adicAbv^(1/[K:ℚ]) = \|·\|_v^(n_v) ≤ 2^(k·β_v), β_v = n_v·a_v; infinite: ‖·‖_w^(n_w) ≤ 2^(k·n_w·a_w) ⇔ ‖·‖_w ≤ 2^(k·a_w) as n_w > 0; Σ β_v = Σ n_v·a_v | agrees | none |
| `AdelicHeightInequality`, one-tactic probe | arbitrary H, T; `simp` with the definition, `rfl` | the goal unfolds to the two branches and stays open | not padding by that test | N02 |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from the tree of main; 51 lines name it at merge base and head | upward edge real, older than this change | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | SpectralPointsOfPlacedTensors §1.3, through the Conventions (powers T^⊗n of placed tensors) | at its open head ccb2323, README line 78; not on main | yes: placed tensors and their products | R01 |

- Change: 39 lines added, none removed; 11.4 stands after 11.3, before the Examples of Layer 11; the folder does not differ from the head the previous review read; the twelve layers of the merge base are kept; no file changes outside the four folders the pull request names; `metadata.toml` has `core = true`.
- Library opened at the pins: Tau Ceti `GlobalNumberFields.normAbs` (NumberTheory/NumberField/Global/Places/Basic.lean), normalizedAbsValue to the power 1/[K:ℚ]; no adelic height predicate in another roadmap or open pull request other than ArithmeticTensorProductFormulaPartIII 4.1 (functions on layouts), which cites 11.4 in its 4.3.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else; `#check @AdelicHeightInequality` shows K, a number field, X with decidable equality, H, S, T and no lost binder; no `set_option`.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#519) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 78 roadmaps, 278 edges, 1 problem(s)` (#519 is that roadmap's line in the merge order). Section check: `sections: 0 finding(s) against 8ad636a60614`. No unit's fingerprint changes.
- Seeded sample: the fifteen sampled targets lie in untouched text the change does not affect; not re-checked in this review of the change.
- Downstream use: ArithmeticTensorProductFormulaPartIII 4.3(i), 6 clauses: flexible price for the trivial absolute value → 8.3; places, n_v, ‖·‖_w, \|·\|_v → Conventions and `normAbs`; powers T^⊗n → SpectralPointsOfPlacedTensors §1.3; the predicate → 11.4; ⇒ height inequality → 11.4 with 11.1; ⇒ obstruction at every rate → 11.4 with 11.1.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors (§1.3) and ArithmeticTensorProductFormulaPartIII (4.1, 4.3); one object is near: the adelic height inequality, owned for functions on layouts by ArithmeticTensorProductFormulaPartIII 4.1 and for flexible prices of placed tensors by 11.4 here, which PartIII 4.3 cites. No id of another open pull request clashes with 11.4, and the four other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only. 7 passages compared (the definition, the two implication bullets, the closing remark, the two Checks, the Lean docstring) with 2 sources, ATG and ACT; none shared. The changed passages carry no source locator, so there is no largest share; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height field of the anchors in that collection's Lean library. This rests on the README and the previous review's reading of the library file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The OAI26lib file HeckeWeil/T/Exact/Anchor.lean was not opened again in this round; C01 gives its locator as ArithmeticTensorProductFormulaPartIII 4.1 states it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation, and the description's merge order puts that supplier first. Whether to hold this pull request for it is yours to decide.
