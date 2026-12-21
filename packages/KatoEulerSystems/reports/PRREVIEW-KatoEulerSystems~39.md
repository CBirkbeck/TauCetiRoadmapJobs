# Review of KatoEulerSystems (pull request #7284 at 7ae4c71)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `79dc593`. Accepted: the one small correction of the previous review is repaired (the supplier-contract sentence now names §AL.3.6.3 once, with its own title), the repair introduces no new problem, and no statement, target or Lean declaration changes. There is no finding and no small correction; two format notes on untouched text are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: README, 4.10 (the proof, "lowers the weights by `2r`", line 1920): "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the Frobenius weights by `2r`" would be unambiguous. The sentence is `main`'s text, which this pull request does not touch; it belongs in a separate pull request.

## N02 — Untouched text: README, 4.1a (second Check, line 1550): the coefficient `a₅ = −1` has no locator

The Check states `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. The LMFDB label 38.3.b.a would do, as 4.1 does for 243.2.a.d. It belongs in a separate pull request.

## Previous findings

The previous review (at `79dc593`) had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: line 3460 now reads "§AL.3.6.3, “Rankin–Selberg nonvanishing on the boundary”: zero-freeness of finite partial Rankin–Selberg L-functions on `Re(s) ≥ 1` …"; the clause with §AL.3.6's title is gone.
- N01, N02 — not addressed (untouched text of `main`); carried above as format notes.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| Supplier contract (line 3460): "§AL.3.6.3, “Rankin–Selberg nonvanishing on the boundary”: zero-freeness … on `Re(s) ≥ 1` … with the stated pole exception and regular nonzero removed factors" | the supplier's headings and §AL.3.6.3 at this head | heading `#### AL.3.6.3 Rankin–Selberg nonvanishing on the boundary`; states: no zeros of `L^S(s,π₁×π₂)` on `Re(s)≥1`, poles only at `1+it` with `π₂≅π₁∨⊗|det|^(−it)`, removed factors nonzero and regular | number, title and content agree |
| Same sentence, last clause: "In 4.2 the other representation is the trivial `GL₁` character, so the unequal-rank pole exception is empty" | ranks (2,1) | a pole needs `π₂≅π₁∨⊗|det|^(−it)`, impossible for ranks 2 ≠ 1 | true |
| 4.2 (untouched, cites the changed contract): zero-free on `Re(s) ≥ (k+1)/2`; `r = k−1` usable for `k ≥ 3` | k = 2, 3, 4 | `L(s,π_f)=L(f,s+(k−1)/2)`: `Re(s)≥1` ↔ `Re≥(k+1)/2`; k=2: 1 < 3/2; k=3: 2 = 2; k=4: 3 > 5/2 | holds; Kato2004 Theorem 13.5(1), lines 4262–4263, printed pp. 226–227 |

The rows for untouched statements stand as in the previous review, of `79dc593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts (changed sentence) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, at this head | yes: no zeros of `L^S(s,π₁×π₂)` on `Re(s) ≥ 1` for unitary cuspidal inputs over a number field, with the pole exception | §AL.3.6.3 is unchanged since `79dc593` |
| Supplier contracts (same paragraph) | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, at this head | yes: classical and unitary L-function normalization | heading as quoted |

- Change since `79dc593`: 1 insertion, 1 deletion in `README.md`, one sentence of the supplier contracts; against the merge base the folder differs by 2 insertions and 2 deletions; no heading, layer, item or Lean declaration removed, added or retitled.
- Supplier sections opened at this head: 2 (§AL.3.6.3, §R16.5.3); README lines citing §AL.3.6.3: 5 (lines 1563, 1605, 1973, 3344, 3460), all by section number with the section's own title.
- Source locators checked against the text: 1 (Kato2004, Theorem 13.5); of the seeded sample no target lies in the changed sentence.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 66 roadmaps, 250 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: 0 problems.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77; the file is untouched and its three elaborated signatures are unchanged.
- Files changed outside the folder: only roadmap folders that are the pull request's own and its fingerprint-change record; the diff against `main` outside those is empty. `metadata.toml` has `core = true`.
- Pull request text: the title and the first bullet ("Replace whole-layer and multi-layer citations … with the specific results each roadmap uses") describe this folder's change; no sentence is contradicted at this head; no section, declaration or supplier is removed. The description names the other open pull request that conflicts with this one in other folders and gives an order.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared (the change adds no object; the boundary nonvanishing stays owned by AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 and is cited, not restated).
- Filed text: none found.

Source independence: changed passages only: 1 changed sentence compared with 1 source (Kato2004, Theorem 13.5) and with the supplier's heading, none shared beyond the quoted section title; largest share Kato2004, roughly 90 of about 265 locators (rough count); contents not compared, since no layer is added, removed or reordered.

Research link: the cited boundary nonvanishing is the Jacquet–Shalika (1976) input to Kato's (2004) Theorem 13.5(1) and Proposition 13.7, which make the zeta-element module non-torsion and feed Theorems 12.4–12.5 on Selmer bounds for modular forms. Based on the README (4.2, 7.1) and Kato2004 §13.

Scope: mainstream mathematics — the change adds no section, target or source and only sharpens two citations; the roadmap's headline source is Kato, Astérisque 295 (SMF, 2004), venue read from its running head; Jacquet–Shalika, Invent. Math. 38 (1976), as the README gives it, text not read.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made, because the head conflicts with the branch it merges into, so there is no merge to check; the kinds given in the pull request's fingerprint-change record were not checked.
- Jacquet–Shalika 1976 and Rohrlich 1988, cited in 4.2 through Kato's Theorem 13.5: paywalled, recorded as uncertified; read only as Kato states them.

## Source issues

- none

## For the human reviewers

- none
