# Review of LFunctions (pull request #4687 at 3b31ce5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `608f067`, which this round used to read the pull request's title and description against the head. The mathematics the description states for LFunctions (Layer 3 on the completed series, the Gauss sums for a primitive residue character, the kernel law with its own constant `W`, the interface change, the list of new declarations) agrees with the README and the Lean file, and no finding remains. There is one small correction, not blocking: the description's closing paragraph says three other pull requests conflict with this one in this folder, and they no longer do. One item is left for the human reviewers: the most-cited source, Neukirch, could not be read.

## C01 — The description says #4186, #4189 and #4349 carry an older text of this folder and conflict with it; at their present heads they carry this head's files unchanged

A reader of the last paragraph of the description expects a conflict to be resolved by rebasing before any of the three merges, and there is none to resolve. The description says: "#4186, #4189 and #4349 carry an older text of this pull request's changes to `LFunctions` and `ModularCurves` and conflict with it in both folders", and earlier "their heads conflict with this one". I compared `TauCetiRoadmap/LFunctions/README.md` and `TauCetiRoadmap/LFunctions/Suggested.lean` at the head of each of the eight open pull requests that touch this folder (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) with this head: all sixteen files are identical to this head's, line for line. The same holds for `TauCetiRoadmap/ModularCurves/README.md` at #4186, #4189 and #4349, so the sentence about a different text of §0.10 there is out of date as well.

The text that would be right, for example: "#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 carry this pull request's text of `LFunctions` unchanged and change nothing of their own in the folder; they merge after this one." The two sentences on conflicting heads and on the older text of §0.10 would then go.

## Questions for the author

- Does `mellin_heckeMellinKernel` need `primitiveConductor K χ = 𝔪`? The Check of §6.8 computes both sides as `0` at the modulus `(2)`, and for `𝔞` prime to `𝔪₀` the unfolding seems to read only the finite conductor and `χ_u` on ideals prime to `𝔪₀`. I did not carry the general unfolding through, so this stays a question (carried from the review of `608f067`; the folder has not changed).

## Previous findings

- C01 — repaired, then overtaken: the description now has "#4186, #4189 and #4349 carry an older text of this pull request's changes … each is rebased on this pull request before it merges", but those heads now carry this head's files; see C01 above.

The review of `608f067` had no finding (R) to account for.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| `heckeMellinTotal_inv` (∃! `W`), as the description states it ("exactly one `W` satisfies it") | trivial character of `ℚ`; `F ≡ 0` control | `F(u) = ½θ(iu)`, `θ(i/u) = u^(1/2) θ(iu)`, weight `1/2 + 0`, so `W = 1`; unique since `F(u) → ½ ≠ 0` | sound; Lean statement is `∃! W : ℂ, ∀ u > 0, …`, as described |
| `grossencharacterFEPair_completed` ("ends in the completed series of the card") | trivial `ℚ`, `s = 2` | pair's `Λ(1)`: `∫ ∑_{m≥1} e^(−πm²u) du = π⁻¹ζ(2) = π/6`; right side `1^(1) · Γ_ℝ(2) · ζ(2) = π⁻¹ · π²/6 = π/6` | sound; Lean right side is conductor power × `gammaFactor` × `LSeries coeff`, not `unitaryCompletion` |
| Gauss sums for a primitive residue character specialise to the ray-class case (description, Layer 5) | `χ₄`, `y = 1/4`; `ℚ(i)` mod `(1+i)³` | `τ = i − (−i) = 2i`, `|τ| = 2 = √4`; `(𝓞/(1+i)³)ˣ` has order `4`, units `±1, ±i` distinct (`N(1−i) = 2`, `N(2) = 4 < 8`), `ρ(i) = −i ≠ 1` | sound; `gaussSum K 𝔪₀ ρ y` takes an ideal and a `MulChar`, as described |
| "no declaration is removed" (description, `Suggested.lean`) | declaration sets at the merge base `0a7d567` and at the head, with namespaces | 181 against 188 names; 7 added, the 7 the description lists; `norm_rootNumber` was in `namespace Grossencharacter`, is now written `Grossencharacter.norm_rootNumber`, statement unchanged | true |

The rows for the untouched statements stand as in the previous review, of `608f067`.

- Description against the head, sentence by sentence for LFunctions: Layer 3 (§3.2 series, `mellin_mellinKernel` in §3.3, the four canonical forms in §3.4, `completedDedekindZeta_eq_sum_completedPartialZeta` in §3.5, `completedPartialZeta_eq_partialZeta` in §3.8, Layer 3's opening naming §3.8 as its only user of Layer 2), Layer 5 (§5.4 retitled, §5.5 new, §5.3 for any primitive residue character), Layer 6 (§§6.5, 6.7, 6.8, 6.9, 6.11, 6.12, 6.13 as described), Interface, `Suggested.lean`: all agree with the head. Statements whose Lean signature changed against the merge base: `gaussSum` and its four theorems, `heckeMellinTotal_inv`, `grossencharacterFEPair`, `grossencharacterFEPair_completed`; each is stated in the description.
- Record against the merge base: no layer id removed or retitled; one heading retitled (§5.4, subject kept, stated in the description); six headings added, all named in the description.
- Cross-roadmap citations resolved this round: ZerosOfLFunctions on main names `Grossencharacter.heckeMellinTotal_inv` and `Grossencharacter.grossencharacterFEPair` among the declarations it consumes in its README, as the description says; ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows at this head cites "LFunctions §§5.5, 6.13" for the Mellin representation, and both sections exist with that content.
- Source locators checked against the text this round: 0 (no passage of the folder changed; the seeded sample falls in no changed passage). Library declarations opened this round: 0 new.
- Five names the citation resolver could not find (`Grossencharacter.idealShift`, `primitiveConductor`, `unitaryCancelling`, `meromorphicOrderAt_lFunctionC`, `exists_continuousOn_logDeriv`) are declared in this roadmap's own `Suggested.lean`.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` exited 0 with 117 `sorry` warnings and nothing else. Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`. No file changed outside the folders this pull request owns; since `608f067` the only change is in `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, and the two changed lines there do not mention LFunctions.
- Other open pull requests touching the folder: eight, each carrying this head's `README.md` and `Suggested.lean` unchanged (C01); no id this README cites is dropped by an open pull request, and this pull request drops no id another roadmap cites.

Overlap check: read ZerosOfLFunctions (main), RiemannHypothesisStatementsAndConsequences (main) and GlobalNumberFields (in Tau Ceti at the pin). Shared objects: the kernel law and the functional-equation pair, owned by LFunctions §§6.8–6.9 and consumed by ZerosOfLFunctions; conductors of Hecke characters, owned by GlobalNumberFields in Tau Ceti and consumed here.

Source independence: changed passages only; the folder has no changed passage since `608f067`, so 0 passages were compared this round (the previous review compared 5 with hecke-zetafunktionen-ii, none shared); largest share neukirch-ant, 63 of 84 source citations, text not readable (uncertified); arrangement not compared (no layer added, removed or reordered).

Research link: the changed layers carry Hecke's continuation and functional equation of Grössencharakter L-functions with a root number of absolute value one (Hecke 1920, §§5–6, (27)–(28), (44)–(45)), the analytic input of the zero-free regions that ZerosOfLFunctions and ShortGRH consume; rests on the README summary and hecke-zetafunktionen-ii.

## Not verifiable

- neukirch-ant (VII (5.3)–(5.9), (6.2)–(6.4), (7.7), (8.3)–(8.5), and the sampled sections that cite only it): uncertified (paywalled), cited by locator only.
- washington-cyclotomic (§4.2): uncertified.
- That the eight other pull requests merge without conflict was inferred from their copies of the two files being identical to this head's; no merge was run.

## Source issues

- none

## For the human reviewers

- Not tested: neukirch-ant has the largest share of the source citations (63 of 84) and is recorded as uncertified, so the wording of the passages that cite it (§§3.2–3.4, 5.3, 6.7, 6.8, 6.13) was not compared with it.
