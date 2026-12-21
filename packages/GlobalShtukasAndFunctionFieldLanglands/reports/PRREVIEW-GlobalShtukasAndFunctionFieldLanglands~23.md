# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `79dc593`: six citation lines of the README. The three small corrections of the previous review are all repaired: the supplier contract now places *Curve additive analysis* in §AL.0.6.1, the five `*Needs:*` lines of §§2.1, 6.1, 6.2, 6.3 and 7.11 carry the ids §AL.3.10.3, §AL.3.10.13 and §AL.3.10.14 of the targets they name, and the description states the order with #6711. Each new id was opened in AutomorphicLFunctionsAndLocalFactors at this head and states what the citing line uses. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its three small corrections are accounted for here.

- C01 — repaired: the contract line now opens "§AL.0.6.1, *Curve additive analysis* (…); §AL.3.10, *Curve arithmetic and the unramified pure realization*, including *Curve bundle slopes and Harder–Narasimhan filtrations*, …".
- C02 — repaired: §2.1 reads "§AL.3.10.8, *Two-leg unramified shtukas* (…), and §AL.3.10.13, *Leveled shtukas and ramified rank induction*"; §§6.1–6.3 and 7.11 read "§§AL.3.10.3 and AL.3.10.13 … its unramified specialization in §AL.3.10.14".
- C03 — repaired: the description's merge-order paragraph now says that, with #6711, whichever merges second retains both the narrowed L-function citations and the scheme-foundation dependencies in the Layer 2 dependency summary.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.1 Needs: compatible full N-trivializations from §AL.3.10.13 | D = 0; D ≠ 0 with legs off `supp(D)` | §AL.3.10.13: rank-r two-leg shtukas with compatible D-trivializations, legs outside `supp(D)`; D=0 reduces to §AL.3.10.8's `TwoLegShtuka`; README §2.1 API bullet cites §§AL.3.10.8, AL.3.10.13 | agree | none |
| §§6.1, 6.2, 6.3 Needs: GL_r correspondence, pair factors, temperedness from §§AL.3.10.3, AL.3.10.13; unramified case §AL.3.10.14 | r = 1; D = 0 | §AL.3.10.13 Check: rank one at any D is modulus reciprocity; irreducible, finite-order determinant, weight 0; §AL.3.10.14 opens "the `D=0` specialization of that induction"; §AL.3.10.3 carries multiplicity one and the converse theorem | states what is used; "its unramified specialization" is accurate | none |
| §7.11 Needs: norm-twist laws from §AL.3.10.3 | trivial line; tame character; Artin–Schreier break m | §AL.3.10.3: `ε(D⊗|·|^s) = q_v^(−(a(D)+n(ψ)dim V)s) ε(D)`; exponents `n(ψ)`, `1+n(ψ)`, `m+1+n(ψ)`; README §7.11 proof uses these twists and the pair factors of §AL.3.10.13 | agree | none |
| Supplier contract, *From AutomorphicLFunctionsAndLocalFactors* | heading of each named target | *Curve additive analysis* = `#### AL.0.6.1`; the ten §AL.3.10 targets named = §§AL.3.10.2–AL.3.10.8, AL.3.10.11–AL.3.10.13; pure realization = §AL.3.10.14 | every target under its own section | none |

The rows for untouched statements stand as in the previous review, of `79dc593`.

Citations of other roadmaps on the changed `*Needs:*` lines (supplier read at this head; it is on `main`, and this pull request's changes to its folder since `79dc593` touch none of §§AL.0.6.1, AL.3.10.2–AL.3.10.15):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.8 | yes | yes: `TwoLegShtuka`, base change, central translations, Hecke correspondences, partial Frobenii | unchanged |
| §2.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: compatible D-trivializations of two-leg shtukas | id added |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.3, AL.3.10.13 (and §AL.3.10.14) | yes | yes: correspondence at every level, pair factors, temperedness; multiplicity one and converse; `D=0` specialization | |
| §6.1 | DeligneWeightsAndPurity §5.5 | yes | yes: finite geometric monodromy, rank-one normalization | untouched part of the line |
| §6.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.3, AL.3.10.13 (and §AL.3.10.14) | yes | yes | as §6.1 |
| §6.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.3, AL.3.10.13 (and §AL.3.10.14) | yes | yes: irreducible, weight 0, uniqueness | |
| §6.3 | DeligneWeightsAndPurity DWP.7 (§§7.8, 7.12, 7.15) | yes | yes | untouched part of the line |
| §7.11 | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.3, AL.3.10.13 (and §AL.3.10.14) | yes | yes: norm twists and product formula; all-place L/ε of pairs | |
| §7.11 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.2, SR.3.1, SR.5.2 | yes | yes | untouched part of the line |

- Source locators checked: none new; the change alters citation tokens only, and the one sampled section it touches (§2.1) keeps its source line, verified in the previous review (VL Remark 2.2(b), printed p. 53). The README flags no locator as unverified.
- Supplier sections opened at this head: §AL.0.6.1, §AL.3.10.3, §AL.3.10.8, §AL.3.10.13, §AL.3.10.14 of AutomorphicLFunctionsAndLocalFactors, with all headings §AL.3.10.2–AL.3.10.15 listed.
- The record: 8 layers at the merge base and at this head; no heading, item or declaration removed, added or retitled; `Suggested.lean` unchanged; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 66 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no message; the file has no declaration.
- Files outside the folder: only README files of the pull request's own other folders and its fingerprint-change record.
- Pull request text: title and description agree with this folder's change (a revision of a roadmap on `main`, citations narrowed, no section, declaration or supplier removed); the #6711 order is stated.
- Automatic checks: all passed. Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII, SheafTheoreticSmithTheory and AutomorphicLFunctionsAndLocalFactors; nothing shared (the two-leg GL_r carriers and the GL_r correspondence stay with AutomorphicLFunctionsAndLocalFactors §§AL.3.10.8 and AL.3.10.13, which this roadmap cites).

Source independence: changed passages only; the six changed lines alter citation ids and the phrase naming §AL.3.10.14, no prose drawn from a source; 0 passages to compare. Largest share VL, not recounted; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are V. Lafforgue's global parameterization (2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (2002), Xue's finiteness and smoothness theorems and Yun–Zhang's work on shtukas and L-functions (2017, 2019). Rests on the README's statement of purpose and its sources VL, GeL, LL, Xue-I, Xue-S, YZ.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31 (2018); L. Lafforgue, Invent. Math. 147 (2002); Yun–Zhang, Ann. of Math. 186 (2017); venues as verified from Crossref records in the earlier review of this roadmap. The change repoints citations and adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made, because the head conflicts with `main` (a trial merge conflicts in `TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md` and `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, not in this folder); the kinds in the pull request's record file were not checked.

## Source issues

- none

## For the human reviewers

- none
