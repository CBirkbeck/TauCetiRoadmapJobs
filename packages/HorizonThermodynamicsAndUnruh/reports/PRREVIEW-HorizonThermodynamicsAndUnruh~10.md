# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 1b1b51e)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the last review; this round read the pull request's title and description against the head, and every clause of them agrees with it (the description now names §4.15 beside §3.3 and §4.2, which was the previous format note). There are no small corrections and one format note, not blocking; the two questions about Unruh (1976) stay open because the article could not be read, and the scope question stays with the human reviewers.

## N01 — The summary and the scope bullet name §3.3 and §4.2 only, where 1.4 also uses §4.15

The opening summary (line 3) and the first bullet of the scope section (line 82) place 1.4 "on `RelativisticQuantumFieldTheory` §3.3, §4.2", while the *Suppliers* line of 1.4 (line 41) and the description also name §4.15 (Reeh–Schlieder). Nothing is false, since the *Suppliers* line is complete; adding "§4.15" in the scope bullet would make the three agree.

## Questions for the author

- In 1.3 (line 32) the words "thermal bath of scalar photons of temperature `a / 2π`" stand in quotation marks as the article's own. Are they verbatim from the sentence after Eq. (3.10), p. 885 of Unruh (1976)? If the phrase is a paraphrase, drop the quotation marks. I could not check: the article is behind the publisher's paywall and no legal copy was found.
- For the same reason the locators "§II, Eqs. (2.1)–(2.2), p. 878" (1.1) and "§III, Eq. (3.10), p. 885" (1.3) are recorded as unverified, not as wrong.

## Previous findings

The previous report had no finding and no small correction; its one format note:

- N01 — repaired: the description now reads "using `RelativisticQuantumFieldTheory` §3.3, §4.2 and §4.15", as the *Suppliers* line of 1.4 does. The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4, as the description states it (`+2π`, V10.KMS, §3.3, §4.2, §4.15) | Conventions' dictionary at `β = 2π`; the supplier headings on main | `t ↦ α_{-βt}` at `β = 2π` is `α_{-2πt}`, the `σ_t` of step 3; headings 3.3, 4.2, 4.15 exist; §4.15 proves Reeh–Schlieder, free massive scalar in its examples | description and README agree | none |
| 1.5 `kmsStrip_reverse`, as the description names it | `F(z) = e^{iz}`, `β = 1`: `g(s) = e^{is}`, `h(s) = e^{is−1}`; strip membership of `−z` | `F(−(s − i)) = e^{−is−1} = h(−s)`; `F(−s) = e^{−is} = g(−s)`; `Im z ∈ [−1, 0]` gives `Im(−z) ∈ [0, 1]` | true; sign `+β ↦ −β` as described | none |
| 1.3 `unruhTemperature_mul_period` ("1.1–1.3" in the description) | `a = 2π`; `a = −1`; `a = 0` | `1 · 1 = 1`; `(−1/2π)(−2π) = 1`; at `a = 0` the product is `0 · 0 = 0 ≠ 1`, excluded by `a ≠ 0` | true with its hypothesis | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `1b1b51e`.

- Pull request text read against this head, clause by clause: title equals the README's title; the description's layer numbers (1.1–1.3, 1.4, 1.5, 2.1–2.2, 3.1–3.3), the name `kmsStrip_reverse`, the three supplier sections, `V10.KMS`, the exclusion of `TauCeti.CStarAction.IsKMSState` and the consumer `TightBindingAlphaModel` each match the README; no sentence contradicted, no change left unstated (a new roadmap of 285 added lines, nothing removed).
- Source locators checked against the text: none (the folder did not change).
- Library declarations opened at the pin: `IsKMSState` for C*-actions is present in Tau Ceti under `TauCeti/Analysis/CStarAlgebra/Action/`, as the description and 1.4 assume.
- Cross-roadmap citations resolved on main: RelativisticQuantumFieldTheory §3.3, §4.2, §4.15; VonNeumannAlgebras V10.KMS (four ids, all present).
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are earlier in the merge order.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and no other message; the automatic checks all passed; no file changed outside the folder.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; Reeh–Schlieder by RelativisticQuantumFieldTheory §4.15; the wedge algebra and the wedge theorem have no other owner; `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share Unruh 1976, 2 of 6 locators, not readable; no layer added, removed or reordered, contents not compared.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975, named in 1.4), the operator-algebraic form of the Unruh effect (Unruh 1976, README references). This rests on the README; neither article was read. Layers 2 and 3 link to no result.

## Not verifiable

- The locators of 1.1 and 1.3 into Unruh (1976) and the quoted phrase of 1.3: the article is available only on the publisher's paywalled page; no legal copy found.
- The rest of the seeded sample: 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 2.1 (Hawking 1975, Bekenstein 1973), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975, no theorem number) are in paywalled journals, as earlier reviews found. None of these passages changed.

## Source issues

- none

## For the human reviewers

- Scope: one target (1.4) is a theorem of mathematical physics, attributed to Bisognano–Wichmann 1975 without a theorem number; the other sixteen Lean statements are identities among free scalars or functions, marked as checks. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the five listed references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share of the locators) and Bisognano–Wichmann 1975 could not be read, so wording, arrangement and the Unruh locators were not compared with any source.
