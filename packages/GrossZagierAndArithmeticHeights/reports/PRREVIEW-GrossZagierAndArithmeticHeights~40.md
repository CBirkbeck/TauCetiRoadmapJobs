# Review of GrossZagierAndArithmeticHeights (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted. The folder has not changed since the last review, which accepted it; this round read the pull request's title and description as they stand now against the folder's change. There are no findings, one small correction carried over (the description still does not say that three citations in this folder were replaced or removed, not narrowed) and no format notes. The fingerprint classification could not be checked, and nothing is left for a human to decide.

## C01 — The description says the layer citations were narrowed to the sections used, but in three sections of this roadmap the citation was replaced by a Mathlib one or removed

The first bullet of the description now reads "Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used by each proof where those results are stated. Some supplier summaries still cite whole layers." The added qualifier limits the claim, but a reader still expects every former citation of a layer of AutomorphicLFunctionsAndLocalFactors on a needs line to survive as a list of its sections, and in `TauCetiRoadmap/GrossZagierAndArithmeticHeights/README.md` three do not. The needs line of §6.2 (line 1608) cited Layer AL.0 for Mellin transforms and now cites Mathlib `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` (both in `Mathlib/Analysis/MellinTransform.lean` at the pin). The needs lines of §8.8 (line 4668) and §8.9 (line 4702) cited Layer AL.3 and now cite nothing from that roadmap. Each change is right for the statements concerned: none of the three uses a Rankin–Selberg statement.

One more sentence in that bullet would cover it, for example: "Where a section uses nothing of the cited layer the citation is removed (`GrossZagierAndArithmeticHeights` §§8.8 and 8.9), and §6.2 there cites Mathlib's `mellin` in place of Layer AL.0."

## Previous findings

The previous report, of `26b4db1`, had no findings (R-numbered remarks) and no format notes. Its one small correction:

- C01 — partly repaired: the first bullet now adds "where those results are stated. Some supplier summaries still cite whole layers", but does not state the Mathlib replacement in §6.2 or the removals in §§8.8 and 8.9; written again as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.2 needs line: Mathlib `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` supply Mellin transforms and their differentiation | f(t)=e^(−t); s=1, s=2 | `mellin f s`=∫₀^∞ t^(s−1)e^(−t)dt: 1=Γ(1), 1=Γ(2); theorem's hypotheses hold with b=0, any a>Re s, giving derivative on Re s>0, Γ's half-plane | the pinned declarations state what the line cites them for | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

- Change since the previous review: 0 lines in the folder; the head is the one the previous review read. No section changed, so no table of supplier citations of changed sections is owed.
- Pull request's text: the folder's 80-line change against the merge base (42 insertions, 38 deletions, all in the README) read hunk by hunk beside the title and description. The title and first bullet describe it, except as in C01; "Some supplier summaries still cite whole layers" is true of this folder (the Dependencies paragraphs and the supplier table keep the groups AL.4.2 and AL.3.6 and §AL.0.2). No heading, layer, target, supplier roadmap or Lean declaration is added or removed. The merge-order paragraph names the one open pull request whose head conflicts with this one (in PeriodsAndSpecialValues, not in this folder).
- Cross-roadmap citations resolved at this head: all 25 sections of AutomorphicLFunctionsAndLocalFactors that the change cites (§§AL.1.2.1 to AL.4.2.4) exist under headings of those ids.
- Library declarations opened: `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` in `Mathlib/Analysis/MellinTransform.lean` at the pin.
- Elaboration: `Suggested.lean` elaborates with the `sorry` warning on line 43 as its only message; its one declaration is unchanged.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included. Rerun: `depcheck: 165 roadmaps, 965 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record: the README at the merge base and at this head have the same 11 layers and the same headings; `core = true` is present.
- Filed text: none found.

Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, RankOneConverse; nothing shared (no passage changed since the previous review, and no open pull request drops an id this README cites).

Source independence: changed passages only: 0 passages compared with 0 sources, because no passage changed since `26b4db1`; largest share gz86, 146 of about 260 locator lines, as counted in the previous reviews; contents not compared again because no layer was added, removed or reordered.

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
