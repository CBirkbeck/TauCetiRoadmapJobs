# Review of KatoEulerSystems (pull request #7284 at 79dc593)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7bd4391`. Accepted: the two changed sentences were read against `AutomorphicLFunctionsAndLocalFactors` at this head, together with the untouched 4.2, which uses the same citation; the scope paragraph now cites the section that states the boundary nonvanishing, and no statement, target or Lean declaration changes. There is no finding; one small correction (the supplier-contract sentence now gives §AL.3.6.3 a title that belongs to §AL.3.6) and two format notes on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — The supplier-contract sentence names §AL.3.6.3 twice, the second time with the title of §AL.3.6

Under "From AutomorphicLFunctionsAndLocalFactors and GL2AutomorphicRepresentationsAndTransfer" (README line 3461) the head reads "§AL.3.6.3, “Rankin–Selberg nonvanishing on the boundary”, in §AL.3.6.3, “Poles, functional equations and the closed boundary”". A reader who looks for a section of the second title under that number does not find it: in the supplier, "Poles, functional equations and the closed boundary" is the heading of §AL.3.6, and §AL.3.6.3 is "Rankin–Selberg nonvanishing on the boundary". (The sentence on `main` said "in Layer AL.3" with the same title, which was not the layer's title either; Layer AL.3 is "Rankin–Selberg theory and function-field factors".)

Write "in §AL.3.6, “Poles, functional equations and the closed boundary”", or drop the clause, since §AL.3.6.3 already locates the statement.

## N01 — Untouched text: README, 4.10 (the proof, "lowers the weights by `2r`", line 1920): "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the Frobenius weights by `2r`" would be unambiguous. The sentence is `main`'s text, which this pull request does not touch; it belongs in a separate pull request.

## N02 — Untouched text: README, 4.1a (second Check): the coefficient `a₅ = −1` has no locator

The Check states `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. The LMFDB label 38.3.b.a would do, as 4.1 does for 243.2.a.d. It belongs in a separate pull request.

## Previous findings

The previous review of this folder (of another pull request, at `cdbdb5a`) had no finding and no small correction. Its two format notes concern text this change does not touch and are carried as N01 and N02.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| Scope paragraph (line 3344): boundary nonvanishing "supplied by … §AL.3.6.3" | the supplier's headings at this head | `#### AL.3.6.3 Rankin–Selberg nonvanishing on the boundary` exists; Layer AL.3 is titled "Rankin–Selberg theory and function-field factors" | the new citation is exact; the old one named a layer with a section's title |
| Supplier contract (line 3461): "in §AL.3.6.3, “Poles, functional equations and the closed boundary”" | the supplier's headings | that title is `### AL.3.6`; §AL.3.6.3 has the other title | mislabelled pointer: C01 |
| Supplier contract: "zero-freeness of finite partial Rankin–Selberg L-functions on `Re(s) ≥ 1` … with the stated pole exception and regular nonzero removed factors" | §AL.3.6.3 as stated | supplier: `L^S(s,π₁×π₂)` has no zeros on `Re(s)≥1`; poles only at `1+it` with `π₂≅π₁∨⊗|det|^(−it)`; removed finite factors nonzero and regular | agrees |
| 4.2 (untouched, cites the same section): zero-free region `Re(s) ≥ (k+1)/2` for f; `r = k−1` usable for `k ≥ 3` | `k = 2, 3, 4`; ranks 2 and 1 | `L(s,π_f) = L(f,s+(k−1)/2)`: `Re(s) ≥ 1` ↔ `Re ≥ (k+1)/2`. `k−1 ≥ (k+1)/2` ⇔ `k ≥ 3`: k=2: 1 < 3/2; k=3: 2 = 2 (edge); k=4: 3 > 5/2. Ranks unequal, so no pole | holds; `k = 2` correctly excluded and sent to Rohrlich |
| 4.2 against Kato, Theorem 13.5 (seeded sample) | Kato2004 lines 4262–4272, printed pp. 226–227 | (1) no zero on `Re(s) ≥ (k+1)/2` (Jacquet–Shalika); (2) k even, S finite: finitely many χ with `L_S(f,χ,k/2) = 0` (Rohrlich) | hypotheses and pages as the README gives them |
| 4.2, Check at `k = 3`: "`r = 2` is on the edge line" | k = 3 | `(k+1)/2 = 2 = k−1` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed sentence) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, at this head | yes: no zeros of `L^S(s,π₁×π₂)` on `Re(s) ≥ 1`, unitary cuspidal inputs over a number field | this pull request changes no line of §AL.3.6.3 |
| Scope and ownership (same sentence) | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, at this head | yes: `L(s,π_f) = L_f(s+(k−1)/2)` with bad-prime factors, `k ≥ 2` | heading "Classical and unitary L-function normalization", as quoted |
| Supplier contracts (changed sentence) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | second mention carries §AL.3.6's title: C01 |

- Folder change against the merge base: 2 insertions, 2 deletions in `README.md`; no heading, layer, item or Lean declaration removed, added or retitled; the record is kept.
- Supplier sections opened at this head: 2 (§AL.3.6.3, §R16.5.3); README lines that cite §AL.3.6.3: 5 (4.2 twice, 4.10's needs, scope, contracts), all by section, none by layer.
- Source locators checked against the text: 1 (Kato, Theorem 13.5, pp. 226–227). Of the seeded sample only 4.2 lies in text the change affects.
- Dependency check: `depcheck: 52 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77. The three elaborated signatures are unchanged and none lost a binder; the file is untouched, so no probe was repeated.
- Files changed outside the folder: 25 READMEs, each in a roadmap folder that is the pull request's own; none elsewhere. `metadata.toml` has `core = true`.
- Pull request text: the title and the first bullet ("Replace whole-layer and multi-layer citations … with the specific results each roadmap uses") describe this folder's change; no sentence is contradicted here, and the change removes no section, declaration or supplier.
- Another open pull request (RiemannHypothesisForDirichletLFunctions, #3027) conflicts with this one in other folders; `TauCetiRoadmap/KatoEulerSystems/README.md` is not among the conflicting files.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared (the change adds no object; the boundary nonvanishing stays owned by AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 and is cited, not restated).
- Downstream use: not repeated (a review of a change that alters no statement).

Source independence: changed passages only: 2 changed sentences compared with 1 source (Kato2004, Theorem 13.5) and with the supplier's headings, none shared beyond the quoted section titles; largest share Kato2004, roughly 90 of about 265 locators (rough count); contents not compared, since no layer is added, removed or reordered.

Research link: the cited boundary nonvanishing is the Jacquet–Shalika (1976) input to Kato's (2004) Theorem 13.5(1) and Proposition 13.7, which make the zeta-element module non-torsion and feed Theorems 12.4–12.5 on Selmer bounds for modular forms. Based on the README (4.2, 7.1) and Kato2004 §13.

Scope: mainstream mathematics — the change adds no section, target or source and only sharpens two citations; the roadmap's headline source is Kato, Astérisque 295 (SMF, 2004), venue read from its running head; Jacquet–Shalika, Invent. Math. 38 (1976), as the README gives it, text not read.

## Not verifiable

- Jacquet–Shalika 1976 and Rohrlich 1988, cited in 4.2 through Kato's Theorem 13.5: paywalled, recorded as uncertified; read only as Kato states them.
- The other open pull request's text of this folder was not available in the checkout provided; that it does not conflict here rests on the computed list of conflicting files.

## Source issues

- none

## For the human reviewers

- none
