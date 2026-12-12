# Review of AutomorphicSpectralTheory (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `61d121e`. Accepted, with no finding: the change is a merge of `main`, which rewrites seven supplier citations by the ids the suppliers' headings carry ("VonNeumannAlgebras Layer 4" for "V4" in four needs lines, "AdelicAlgebraicGroups §§0.1–0.3" for "AA.0.1–AA.0.3" in §1.10a) and reorders the needs line of §0.50; each rewritten citation resolves to a section that states what is used, and no statement changed. The pull request's own change to this folder (§§4.5a and 6.4a) is as it was. No small correction; the three format notes of the previous review remain, none blocking, and nothing is left for a human to decide.

## N01 — In §4.5a (line 2237) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## N02 — In the source lines of §7.0b and §7.3, "Theorem E, pp.19–20" of [BH16] would be "p.20"

In the arXiv text of [BH16] the global results and Theorem E begin on the page numbered 20; page 19 is the end of the global notation. The other locators of the line are right. The line is `main`'s text.

## N03 — In the needs line of §7.0a, restriction of scalars is in AdelicAlgebraicGroups §1.4, not in the sections cited

The line cites "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients". Measures and quotients are there; restriction of scalars and its local factors are stated in §1.4 of that roadmap. Adding §1.4 to the citation would make it exact. The line is untouched by this change.

## Previous findings

The previous review (of `61d121e`) had no finding and no small correction. Its three format notes:

- N01 ("there is `k`") — not repaired: "Then there is `k` with `Σ_{τ∈K̂_∞}Σ_π m(π)d(π,τ)(1+λ_π²+λ_τ²)^{−k}<∞`" (line 2237). Written again as N01.
- N02 ([BH16] Theorem E, pp.19–20) — not repaired: "Theorem E, pp.19–20" stands at lines 3586 and 3726. Written again as N02.
- N03 (restriction of scalars in §7.0a) — not repaired: "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients" (line 3553). Written again as N03.

## Verified sound

The diff changes no statement; the rows are for the statements the changed needs lines belong to and for the one statement a remark touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.10a degree and modulus convention, whose citation of AdelicAlgebraicGroups changed | `a=ϖ_v` at a place of degree `d`; a principal idele; `q=2`, `d=1` | `deg(ϖ_v)=−d·v(ϖ_v)=−d`, `|ϖ_v|_𝔸=q^(−d)=q^(deg a)`; principal divisor has degree 0, so `|a|_𝔸=q^0=1`; `q=2,d=1`: `1/2` both sides | consistent with the product formula | none |
| §1.10a volume conversion `vol(F\𝔸_F)=q^(g−1)` for `vol(𝒪_v)=1` | `g=0` (`ℙ¹`), `g=1` | `#𝔸/(F+∏𝒪_v)=#H¹(𝒪)=q^g`, `#(F∩∏𝒪_v)=q`, so `vol=q^g/q`; `g=0`: `1/q`; `g=1`: `1`; formula gives `q^(−1)`, `q^0` | agrees | none |
| §0.9 complex trace, whose citation changed | rank-one `|u⟩⟨v|`, conjugate-first inner product | basis formula gives `Σ⟨e_i,u⟩⟨v,e_i⟩=⟨v,u⟩`; cyclicity `Tr(AB)=Tr(BA)` on rank ones: `⟨v,u⟩⟨v′,u′⟩`-type scalars agree | consistent with VonNeumannAlgebras Layer 4 (V4.Core: `Tr(x)=Σ⟨e_i,xe_i⟩`) | none |
| Order of §0.50 and §1.10a after the reordered needs line | needs lines of §§0.50, 1.10a, 1.10b | 0.50←1.10a (function-field case only); 1.10a←suppliers only (no §0.50); 1.10b←1.10a, 0.50: no cycle | forward reference, no cycle | none |
| §4.5a "In particular" | `k≥0`; trivial `G`, `k=−1` | `k≥0`: count `≤S(1+R²+λ_τ²)^k`; `k=−1`: `1≤(1+R²)^{−1}` fails | holds for `k≥0` | N01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `61d121e`.

Supplier citations of the changed needs lines, resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | VonNeumannAlgebras Layer 4 | yes (Layer 4 at line 919; V4.0.Fields at line 1214) | yes: measurable fields of separable Hilbert spaces on standard σ-finite bases from countable fundamental sections | changed by this pull request elsewhere; `main` has the same |
| §0.2 | VonNeumannAlgebras Layer 4 | yes (line 1214) | yes: square-integrable sections modulo a.e. equality and the complete direct-integral Hilbert space | none |
| §0.3 | VonNeumannAlgebras Layer 4 | yes (line 1214) | yes: essentially bounded operator fields, essential-supremum norm, the decomposable-operator criterion | none |
| §0.9 | VonNeumannAlgebras Layer 4 | yes (V4.Core, lines 921–930) | yes: the canonical trace, basis independence, cyclicity of trace-class products, Hilbert–Schmidt pairings | none |
| §0.9 | OperatorTheory/OperatorIdeals OI-B29–OI-B41, OI-B83 | yes (lines 567, 619, 857) | yes: nuclear gauge and trace-class family, Hilbert–Schmidt family, trace-class endpoint | on main |
| §0.50 | AutomorphicFormsOnReductiveGroups §§3.4–3.5 | yes (lines 575, 594) | yes: restricted tensor products, finite corners, Flath factorization | none |
| §0.50 | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes (lines 643, 1509, 2163, 2785) | yes: Hecke algebras, induction, admissible and spherical representations | none |
| §0.50 | AdelicAlgebraicGroups Layer 0 | yes (line 162) | yes: restricted products, their Borel structure and measures | the carrier and topology are Mathlib's, as that layer says |
| §0.50 | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes (line 412) | yes: restricted tensor realizations for `GLₙ` | none |
| §1.10a | AutomorphicLFunctionsAndLocalFactors AL.3.10.1 (Curve additive analysis), AL.0 | yes: that roadmap maps AL.3.10.1 to AL.0.6.1 (line 2428; heading at line 374, Layer AL.0 at line 51) | yes: completions, adeles, residue characters, the discrete cocompact additive quotient | the former id, kept valid by the supplier's table |
| §1.10a | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes (line 412) | yes | none |
| §1.10a | AlgebraicCurves Layers 0–5 and 9 | yes (lines 141–636, 1406) | yes: places, Riemann–Roch, local components, residues | on main |
| §1.10a | AdelicAlgebraicGroups §§0.1–0.3 | yes (lines 173, 246, 259) | yes: Borel structure and second countability, the restricted product of Haar measures, products, transport and changes of normalization | §0.2 takes the glued measure from AnalyticNumberTheoryPartII §5.3f |
| §1.10a | ReductiveGroups Layer 7 | yes (line 2993, structure theory) | yes: parabolics, Levis, unipotent radicals | none |
| §1.10a | ReductiveGroupsPartII RG2.0, RG2.4 | yes (lines 124, 5250) | yes: topologies on local points and integral points; Cartan and Iwasawa decompositions (RG2.4.4) | none |

- Change read: `README.md` only, 7 insertions and 7 deletions, all of them text that `main` now has (none of the seven lines is in the folder's diff against `main`). Against `main` the folder's diff is still `README.md`, 43 insertions and 3 deletions, two headings added (§4.5a, §6.4a), none removed; 8 layers before and after.
- Source locators checked against the text: none new (the change touches no locator); of the seeded sample no section is changed, and none is cited by a changed line.
- Cross-roadmap citations resolved: 15 rows above. "V4" stays in the prose of §§0.1–0.3, 0.9 and in the supplier table as the supplier's own label for the units of its Layer 4 (V4.Core, V4.0.Fields), which resolve.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 42, 84) and nothing else; the file is unchanged.
- Other changes of the pull request: the three-dot diff against `main` has no file outside `TauCetiRoadmap/`; the files listed as changed since `61d121e` outside the folder are `main`'s, brought in by the merge.
- Other open pull requests: #4628, #4629 and #4856 conflict in this README, #5417 merges cleanly, as in the previous review. No id cited here is dropped by one, and this pull request drops none.
- Pull request text: the title and the part of the description available name nothing this head contradicts for this folder; the folder's own change (§§4.5a and 6.4a) is what the previous review read against the description, and the merged citation rewrites are `main`'s and need no mention.

Overlap check: read AutomorphicSpectralTheoryPartII (main and open), AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison (main and this head); the change adds no object. Shared object as in the previous review: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier); Part II should cite it.

Source independence: changed passages only; the 7 changed lines are needs lines and one sentence of supplier citations, compared with 0 sources because they carry no source wording; largest share Yu22, 63 of 310 bracketed locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [AC89] (Arthur–Clozel), Chapter I, Lemma 6.5, p.54, and Chapter II, Theorems A and B, cited in §7.3: the text is not among the sources held; untouched by this change.
- [Mül98] Corollary 0.3: settled as uncertified (paywalled), as in the previous review.
- The pull request's description was available only in part; its sentence on this folder was read by the previous review and the folder's own change has not moved since.

Automatic checks set aside as false positives: the citation resolver reports four Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`, `SpecialFunctions.legendre_q`, `SpecialFunctions.point_pair_invariant`) although `Suggested.lean` declares them inside nested namespaces, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README; all six are in untouched text.

## Source issues

- none

## For the human reviewers

- none
