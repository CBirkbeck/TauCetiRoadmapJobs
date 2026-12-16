# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 77fcae4)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `0c812c7`, with the pull request's title and description read against this head. The one changed line repairs the previous small correction: §8.6 now cites AutomorphicGaloisRepresentationsPartII §AG2.0.4 for `AlgHeckeChar.galoisChar`, as the contract row does, and that section on `main` states the character, its Hodge–Tate numbers and its local compatibility. There are no findings; there is one small correction, on the description (it has no entry for this roadmap, and one layer citation of the same object stays in Layer 8's Dependencies), and no format note. The human reviewers have the same two factual points on the main source's status and licence.

## C01 — The description has no entry for this roadmap, whose Layer 8 Dependencies still cite the object of §AG2.0.4 by the layer AG2.0

The description says that citations naming a single section's title or object "now name that section, except where an entry below says otherwise", and its list has no entry for EllipticCurveModularityImaginaryQuadratic, although the pull request changes three citations in its README (§0.3 `solvable_preparation`, §8.6 and the contract row for §8.6). A reader of the description therefore learns neither that this README changes nor that one citation of the same object is kept by layer: Layer 8's Dependencies (line 2278) still read "the all-prime avatar/local dictionary of AG2.0", which is the object of §AG2.0.4 (the `l`-adic character of an algebraic Hecke character with its compatibility at `v ∤ l`). The layer citation is not wrong, since §AG2.0.4 lies in AG2.0.

Either add an entry, for instance "EllipticCurveModularityImaginaryQuadratic: no layer is divided. Its citations of AutomorphicGaloisRepresentationsPartII Layers AG2.7 and AG2.0 in the *Needs:* paragraph of `solvable_preparation` (§0.3), in §8.6 and in the supplier contract for §8.6 name §AG2.7.9 and §AG2.0.4; Layer 8's Dependencies keep the layer citation AG2.0, and the citations of AG2.4–AG2.7 and AG2.P stay layer citations", or write "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in line 2278 and add the entry without its last clause.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: §8.6 reads "AutomorphicGaloisRepresentationsPartII §AG2.0.4's `AlgHeckeChar.galoisChar` realize the same algebraic characters at every coefficient prime". The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.6 `cm_elliptic_realization`, as it uses §AG2.0.4 `AlgHeckeChar.galoisChar` | E: y²=x³−x over K=M=ℚ(i); ψψᶜ=‖·‖⁻¹ | §AG2.0.4: r(‖·‖)=ε_ℓ, HT_τ(ε_ℓ)={−1}; so r(ψ)r(ψᶜ)=ε_ℓ⁻¹ with HT sum 0+1=1; det H¹(E)=ε⁻¹ (§8.6) | both sides ε_ℓ⁻¹; Hodge–Tate numbers {0,1} at each τ | none |
| §8.6, the two CM branches | y²=x³−x (M=ℚ(i)=K); y²=x³+1 (M=ℚ(√−3)⊄K=ℚ(i)) | M=K: isobaric sum, not cuspidal; M⊄K: [KM:K]=2, induction from ℚ(ζ₁₂) | agrees with the text of §8.6 | none |

The rows for the untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4, `AlgHeckeChar.galoisChar` | yes, on main (this branch's copy of that README is main's) | yes: the unique `r_{l,ι}(χ)` for algebraic χ over any number field, `galoisChar_local` at v∤l, `hodgeTate_galoisChar`, `galoisChar_norm` | the changed item; was "AG2.0's" |
| §8.6 | AutomorphicGaloisRepresentations §3.13 | yes, "Geometric characters and algebraic Hecke characters" | yes | unchanged item |
| §8.6 | AbelianSchemesAndArithmeticModuli A6 | yes, "Layer A6: Arithmetic Hom and exports" (A6.1–A6.9) | yes, as a layer citation | unchanged item |

- Source locators checked against the text: none anew; the changed line is a citation of another roadmap and carries no source locator. The seeded targets lie outside the changed text.
- Cross-roadmap citations resolved: the 3 of the table.
- Library declarations opened: none; the diff touches no Lean statement. `AlgHeckeChar.galoisChar` is a target name of §AG2.0.4, not a pinned declaration, and §8.6 cites it as such.
- Elaboration: `Suggested.lean` elaborates with three `declaration uses sorry` warnings (lines 45, 73, 88) and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on `import Mathlib` is not raised.
- Pull request text: title and description read in full (the live description, not only its quoted beginning). "against `main` it changes 91 READMEs": 91 counted at this head. The folder's change against `main` is 3 lines of the README, no heading, layer or Lean declaration added or removed; every file changed outside this folder lies in a roadmap folder named as the pull request's own.
- Open pull request #5417 also changes this README; the overlap report gives the two heads as merging cleanly, and the description's merge-order block names it.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems; nothing shared with the changed text, which states no object and only narrows a citation.

Source independence: changed passages only; the one changed line is a citation of another roadmap with no source prose, 0 passages shared. Largest share `openai`, about 43 of about 91 locators. Contents were not compared: the diff adds, removes and reorders no layer.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

## Not verifiable

- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: the sentence that cites them is unchanged.

## Source issues

- none

## For the human reviewers

- Scope: the source with the largest share of the locators, and the source of the headline `imaginary_quadratic_modularity`, is a 2026 preprint held in a GitHub repository (first entry of the README's References), with no journal reference.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
