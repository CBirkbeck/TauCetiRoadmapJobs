# Review of GrossZagierAndArithmeticHeights (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted. The folder has not changed since the last review, which accepted it with no remarks, and this round read the pull request's title and description against the folder's change. There are no findings, one small correction (the description does not say that three citations in this folder were replaced or removed, not narrowed) and no format notes. The fingerprint classification could not be checked, and nothing is left for a human to decide.

## C01 — The description says the layer citations were narrowed to sections, but in three sections of this roadmap the citation was replaced by a Mathlib one or removed

A reader who takes the first bullet of the description at its word ("Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used by each proof") expects every former citation of a layer of AutomorphicLFunctionsAndLocalFactors to survive as a list of its sections. In `TauCetiRoadmap/GrossZagierAndArithmeticHeights/README.md` three do not. The needs line of §6.2 (line 1608) cited Layer AL.0 for Mellin transforms and now cites Mathlib `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` (both exist at the pin, in `Mathlib/Analysis/MellinTransform.lean`), and the Layer 6 Dependencies paragraph follows it. The needs lines of §8.8 (line 4668) and §8.9 (line 4702) cited Layer AL.3 and now cite nothing from that roadmap. Each change is right as far as the statements go: none of the three sections uses a Rankin–Selberg statement.

One more sentence in that bullet would cover it, for example: "Where a section uses nothing of the cited layer the citation is removed (`GrossZagierAndArithmeticHeights` §§8.8 and 8.9), and §6.2 there cites Mathlib's `mellin` in place of Layer AL.0."

## Previous findings

The previous report, of `b41d2ab`, had no findings, small corrections or format notes, so nothing is carried over.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.27: absolute convergence for Re(s)>k+1/2, by the shift of AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 and the self-pair series of §AL.3.6.4 | weights w₀=2k−1 (the newform), w₁=0 (the weight-one theta series); k=1 and k=2 | shift (w₀+w₁)/2=k−1/2; Re(s−k+1/2)>1 ⟺ Re(s)>k+1/2; k=1: 3/2; k=2: 5/2; centre s=k ↦ 1/2 | agrees with §6.27 and §0.3 | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

- Change since the previous review: 0 lines in the folder (`git diff b41d2ab 26b4db1` on the folder is empty); the two commits since touch four other roadmaps of the pull request and its fingerprint record.
- Pull request's text: every hunk of the folder's 80-line change against the merge base read beside the description. The title and the first bullet describe it, except as in C01; no heading, target, layer, supplier roadmap or Lean declaration is added or removed; the merge-order paragraph names the one open pull request whose head conflicts with this one (in PeriodsAndSpecialValues, not in this folder).
- Cross-roadmap citations resolved at this head: AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1, AL.3.6.1, AL.3.6.4 and AL.4.2.4 exist under those headings; §AL.3.6.4 states absolute convergence of the self-pair series on Re(s)>1 and §AL.4.2.4 the shift by (w₀+w₁)/2, which is what §6.27 uses.
- Library declarations opened: `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` in `Mathlib/Analysis/MellinTransform.lean` at the pin.
- Elaboration: `Suggested.lean` elaborates with the `sorry` warning on line 43 as its only message; its one declaration is unchanged.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included. Rerun: `depcheck: 159 roadmaps, 864 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record: the README at the merge base and at this head have the same 11 layers and the same headings; `core = true` is present.
- Filed text: none found.

Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, RankOneConverse; nothing shared (no passage changed since the previous review, and no open pull request drops an id this README cites).

Source independence: changed passages only: 0 passages compared with 0 sources, because no passage changed since `b41d2ab`; largest share gz86, 146 of about 260 locator lines, as counted in the previous reviews; contents not compared again because no layer was added, removed or reordered.

Research link: the README's summary and sources: the Gross–Zagier formula (Gross–Zagier 1986), its extension to Shimura curves over totally real fields (Yuan–Zhang–Zhang 2013) with explicit constants (Cai–Shu–Tian 2014), the Waldspurger period formula (Waldspurger 1985) and the anticyclotomic p-adic formula of Bertolini–Darmon–Prasanna (2013).

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Gross–Zagier, Invent. Math. 84 (1986), and Yuan–Zhang, Annals of Math. 187 (2018), venues read on the first pages of the cached texts; Yuan–Zhang–Zhang, Princeton University Press (2013), as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classification: no fingerprint report could be made for this head, so the kinds given in the pull request's record were neither confirmed nor guessed.

## Source issues

- none

## For the human reviewers

- none
