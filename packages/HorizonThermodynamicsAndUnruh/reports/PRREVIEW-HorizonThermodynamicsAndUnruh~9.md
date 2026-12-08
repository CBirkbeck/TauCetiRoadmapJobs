# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 1b1b51e)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one changed line adds §4.15 (Reeh–Schlieder) of `RelativisticQuantumFieldTheory` to the *Suppliers* line of 1.4, which is what the previous format note asked for, and the citation resolves on main. There are no small corrections and one format note, not blocking; the two questions about Unruh (1976) stay open because the article could not be read, and the scope question stays with the human reviewers.

## N01 — The pull request's description still lists only §3.3 and §4.2 for 1.4

The description says 1.4 is planned "using `RelativisticQuantumFieldTheory` §3.3 and §4.2"; the *Suppliers* line of 1.4 (line 41) now also names §4.15. The supplier roadmap is the same, so nothing is wrong; adding "and §4.15" to the description would make the two agree.

## Questions for the author

- In 1.3 (line 32) the words "thermal bath of scalar photons of temperature `a / 2π`" stand in quotation marks as the article's own. Are they verbatim from the sentence after Eq. (3.10), p. 885 of Unruh (1976)? If the phrase is a paraphrase, drop the quotation marks. I could not check: the article is behind the publisher's paywall and no legal copy was found.
- For the same reason the locators "§II, Eqs. (2.1)–(2.2), p. 878" (1.1) and "§III, Eq. (3.10), p. 885" (1.3) are recorded as unverified, not as wrong.

## Previous findings

The previous report had no finding and no small correction; its one format note:

- N01 — repaired: "*Suppliers:* `RelativisticQuantumFieldTheory` §3.3 (…), §4.2 (…), and §4.15 (Reeh–Schlieder); `VonNeumannAlgebras` (`V10.KMS`, …)". The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 *Suppliers* line, §4.15 (changed) and step 3, which it serves | §3.3, §4.2, §4.15 of the supplier on main; faithfulness of `ω₀` on `M(W_R)` | Headings 3.3, 4.2, 4.15 exist. §4.15 states Reeh–Schlieder for every nonempty open region, free massive scalar in its examples; §4.2 Check: net's vacuum cyclic for every region. Cyclic for `A(O)`, `O ⊂ W_L` bounded, gives separating for `M(W_R)` | citation resolves; step 3's use is supported | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `5d11cd5`.

- Source locators checked against the text: none (the diff adds none).
- Library declarations opened at the pin: none (the diff cites none).
- Cross-roadmap citations resolved on main: RelativisticQuantumFieldTheory §3.3, §4.2, §4.15 (three headings and the Reeh–Schlieder statement and example read).
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; the automatic checks all passed; no file changed outside the folder.
- Pull request text read against this head: no sentence contradicted (N01 for §4.15).
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; Reeh–Schlieder by RelativisticQuantumFieldTheory §4.15; the wedge algebra and the wedge theorem have no other owner; `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 1 passage (the *Suppliers* line of 1.4) compared with 0 sources (it cites a roadmap, no external text); largest share Unruh 1976, 2 of 6 locators, not readable; no layer added, removed or reordered, contents not compared.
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
