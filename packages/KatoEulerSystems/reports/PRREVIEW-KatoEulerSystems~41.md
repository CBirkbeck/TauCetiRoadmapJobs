# Review of KatoEulerSystems (pull request #7284 at b41d2ab)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `7ae4c71`. Accepted: the change in this folder is the merge of `main`, which brings in `main`'s generated `STATUS.md` and `PROGRESS.md` and nothing else; `README.md` and `Suggested.lean` are as the previous review read them, and the two supplier sections the pull request's own edit cites still exist and state what is used. There is no finding and no small correction; two format notes on untouched text are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: README, 4.10 (the proof, "lowers the weights by `2r`", lines 1919–1920): "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the Frobenius weights by `2r`" would be unambiguous. The sentence is `main`'s text, which this pull request does not touch; it belongs in a separate pull request.

## N02 — Untouched text: README, 4.1a (second Check, line 1550): the coefficient `a₅ = −1` has no locator

The Check states `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. The LMFDB label 38.3.b.a would do, as 4.1 does for 243.2.a.d. It belongs in a separate pull request.

## Previous findings

The previous review (at `7ae4c71`) had no finding (no R-numbered remark) and no small correction. Its other remarks:

- N01, N02 — not addressed (untouched text of `main`); carried above as format notes.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.2 (untouched; cites the sections the pull request's edit names): zero-free region `Re(s) ≥ 1` of §AL.3.6.3 becomes `Re(s) ≥ (k+1)/2` for f | k = 2, 3, 4; ranks (2,1) | `L(s,π_f)=L(f,s+(k−1)/2)`: 1+(k−1)/2 = 3/2, 2, 5/2 = (k+1)/2; pole needs `π₂≅π₁∨⊗|det|^(−it)`, impossible for ranks 2 ≠ 1 | holds; supplier text unchanged |
| Supplier contract (line 3460): "§AL.3.6.3, “Rankin–Selberg nonvanishing on the boundary”: zero-freeness … on `Re(s) ≥ 1` …" | supplier heading and statement at this head | heading `#### AL.3.6.3 Rankin–Selberg nonvanishing on the boundary`; states no zeros of `L^S(s,π₁×π₂)` on `Re(s)≥1`, simple poles only at `1+it`, removed factors nonzero, regular | number, title and content agree |
| Generated `STATUS.md` (changed, from `main`): weight-two constant term of `F^(2)` is `−B₂(a₀/N)/2`, against the general `N^(1−k) ζ(a₀, 1−k)` | k = 2; N = 1, a₀ = 1 | partial zeta `ζ(a₀ mod N, −1) = −N·B₂(a₀/N)/2`; times `N^(−1)`: `−B₂(a₀/N)/2`; N=1: `ζ(−1) = −1/12 = −B₂(1)/2` | agrees with the README 3.2 Check (line 970): `dlog g` has constant term `B₂(a/N)/2`, and `dlog g = −F^(2)` |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2, 4.2 Needs, 5.x Needs, Scope, supplier contracts (lines 1563, 1605, 1973, 3344, 3460; untouched since `7ae4c71`) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, at this head | yes: no zeros of `L^S(s,π₁×π₂)` on `Re(s) ≥ 1` for unitary cuspidal inputs over a number field, with the pole exception | the supplier changed in six other places since `7ae4c71`; §AL.3.6.3 is not among them |
| same passages | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, at this head | yes: `L(s,π_f)=L_f(s+(k−1)/2)` with bad-prime factors | supplier unchanged since `7ae4c71` |

- Change since `7ae4c71` in the folder: `STATUS.md` and `PROGRESS.md` only (30 insertions, 28 deletions), both generated and identical to `main`'s; against `main` the folder differs by `README.md` alone, 2 insertions and 2 deletions (the two citation sentences the previous reviews read). No heading, layer, item or Lean declaration removed, added or retitled.
- Supplier sections opened at this head: 2 (§AL.3.6.3, §R16.5.3). Of the seeded sample, no target lies in a changed passage; 4.2 was recomputed as the statement the changed citations serve.
- Source locators checked against the text: 0 new (no changed passage carries one).
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 70 roadmaps, 271 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77; the file is untouched and its three elaborated signatures are unchanged.
- Files changed outside the folder: only roadmap folders that are the pull request's own and its fingerprint-change record; nothing else differs from the merge base. `metadata.toml` has `core = true`.
- Pull request text: the title and the first bullet (narrowing citations of `AL.0`–`AL.5` to the sections used) describe this folder's change; no sentence is contradicted at this head; no section, declaration or supplier is removed. The merge-order paragraph names the other open pull request whose head conflicts with this one (in other folders) and gives an order.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared (the change adds no object; the boundary nonvanishing stays owned by AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 and is cited, not restated).
- Filed text: none found.

Source independence: changed passages only: the change since `7ae4c71` adds no prose of the roadmap's own (two generated files from `main`), so 0 passages compared with 0 sources; largest share Kato2004, roughly 90 of about 265 locators (rough count, as in the previous review); contents not compared, since no layer is added, removed or reordered.

Research link: the cited boundary nonvanishing is the Jacquet–Shalika (1976) input to Kato's (2004) Theorem 13.5(1) and Proposition 13.7, which make the zeta-element module non-torsion and feed Theorems 12.4–12.5 on Selmer bounds for modular forms. Based on the README (4.2, 7.1) and Kato2004 §13.

Scope: mainstream mathematics — the change adds no section, target or source and only sharpens two citations; the roadmap's headline source is Kato, Astérisque 295 (SMF, 2004), venue read from its running head; Jacquet–Shalika, Invent. Math. 38 (1976), as the README gives it, text not read.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made (the check failed or ran out of time; not a defect of the pull request), so the kinds given in the pull request's fingerprint-change record were not checked.
- Jacquet–Shalika 1976 and Rohrlich 1988, cited in 4.2 through Kato's Theorem 13.5: paywalled, recorded as uncertified; read only as Kato states them.

## Source issues

- none

## For the human reviewers

- none
