# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 5d11cd5)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The 12 changed lines address the three format notes of the previous review: 1.1 and 1.3 now carry separate equation and page locators into Unruh (1976), the Reeh–Schlieder citation of 1.4 points at `RelativisticQuantumFieldTheory` §4.15, where that theorem is a target, and the over-long docstring line is wrapped. There are no small corrections and one format note, not blocking; one question for the author, because the new Unruh locators and the phrase quoted from that article could not be read against the text. The scope question stays with the human reviewers.

## N01 — §4.15 of RelativisticQuantumFieldTheory is used in step 3 of 1.4 but is not on its *Suppliers* line

Step 3 of 1.4 (line 39) now rests on "Reeh–Schlieder, `RelativisticQuantumFieldTheory` §4.15", while the *Suppliers* line of 1.4 (line 41), the summary and the scope bullet list only §3.3 and §4.2 of that roadmap, as does the pull request's description. Adding "§4.15 (Reeh–Schlieder)" to the *Suppliers* line would make the list complete; the supplier roadmap is the same, so no dependency changes.

## Questions for the author

- In 1.3 (line 32) the words "thermal bath of scalar photons of temperature `a / 2π`" stand in quotation marks as the article's own. Are they verbatim from the sentence after Eq. (3.10), p. 885? 1.1 says the article parametrizes the worldline by `ρ` with `a = 1 / (2 √ρ)`, which suggests the article's temperature may be written in `ρ` and not in `a`; if the phrase is a paraphrase, drop the quotation marks. I could not check: the article is behind the publisher's paywall and no legal copy was found.
- For the same reason the locators "§II, Eqs. (2.1)–(2.2), p. 878" (1.1) and "§III, Eq. (3.10), p. 885" (1.3) are recorded as unverified, not as wrong.

## Previous findings

The previous report had no finding and no small correction; its three format notes:

- N01 — repaired (locators not verifiable against the text): 1.1 cites "§II, Eqs. (2.1)–(2.2), p. 878", 1.3 cites "§III, Eq. (3.10) and the sentence following it, p. 885".
- N02 — repaired: "since `ω₀` is faithful on `M(W_R)` by Reeh–Schlieder, `RelativisticQuantumFieldTheory` §4.15"; §4.15 on main states Reeh–Schlieder and, in its examples, that the free massive scalar field satisfies its hypotheses (N01 above for the *Suppliers* line).
- N03 — repaired: the docstring of `clausius_density` now breaks after "Clausius slope identity"; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 with the new description "constant `ρ`, `a = 1/(2√ρ)`" | `ρ = 1` (`a = 1/2`), `τ = 0`; `a = 0` | `x² − t² = 1/a² = 4ρ = 4`; at `τ=0`: `(cosh 0/a)² − 0 = 4`. `a = 0`: both sides `0` (division by zero), so first identity holds for all `a` | consistent | none |
| 1.3 `unruhTemperature a * (2π/a) = 1` (locator changed) | `a = 1/2`; `a = 0`; `a = −1` | `a=1/2`: `(1/(4π))·4π = 1`. `a=0`: `0·0 = 0 ≠ 1`, so `a ≠ 0` is needed. `a=−1`: `(−1/2π)(−2π) = 1`, `T<0`: positivity needs `0<a` | true as stated | none |
| 3.2 `clausius_density` (docstring rewrapped, statement unchanged) | generic; `kB = 0`; `G = 0` | `ħH/(2πkB)·kB c³/(4Għ) = Hc³/(8πG)`. `kB=0`: lhs `0`, rhs `Hc³/(8πG)`: hypothesis needed. `G=0`: `0 = 0` | true; docstring matches | none |
| 1.4 step 3, Reeh–Schlieder citation (changed) | §4.15 and §4.2 of the supplier on main | §4.15: density of local polynomial vacuum vectors for every nonempty open region; free massive scalar field satisfies the hypotheses. §4.2 Check: net's vacuum cyclic for every region | citation resolves to the theorem | N01 |
| References: DOI `10.1103/PhysRevD.14.870` (added) | Crossref record | "Notes on black-hole evaporation", W. G. Unruh, Phys. Rev. D 14 (4), first page 870, 1976 | matches the entry | none |

The rows for the untouched statements stand as in the previous review, of `09f7963`. The diff changes no Lean statement (one docstring line break).

- Source locators checked against the text: 0 of the 2 new ones (Unruh 1976 not readable legally); the added DOI's metadata was checked against Crossref.
- Library declarations opened at the pin: none new (the diff cites none).
- Cross-roadmap citations resolved on main: RelativisticQuantumFieldTheory §4.15 (Reeh–Schlieder target and the free-scalar example), §4.2 (cyclicity Check); VonNeumannAlgebras V10.KMS unchanged.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; the automatic checks all passed; no file changed outside the folder.
- Pull request text read against this head: no sentence contradicted; the description names §3.3 and §4.2 of RelativisticQuantumFieldTheory and not §4.15 (same supplier; N01).
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; Reeh–Schlieder by RelativisticQuantumFieldTheory §4.15; the wedge algebra and the wedge theorem have no other owner; `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 2 passages (the new source lines of 1.1 and 1.3) compared with 0 sources (Unruh 1976 not readable; 1.3 quotes nine words in quotation marks, see the question); largest share Unruh 1976, 2 of 6 locators; no layer added, removed or reordered, contents not compared.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975, named in 1.4), the operator-algebraic form of the Unruh effect (Unruh 1976, README references). This rests on the README; neither article was read. Layers 2 and 3 link to no result.

## Not verifiable

- The new locators of 1.1 (Unruh 1976, §II, Eqs. (2.1)–(2.2), p. 878) and 1.3 (§III, Eq. (3.10), p. 885), and the quoted phrase of 1.3: the article is available only on the publisher's paywalled page; no legal copy found, and I did not look further.
- The rest of the seeded sample: 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 2.1 (Hawking 1975, Bekenstein 1973), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975, no theorem number) are in paywalled journals, as earlier reviews found. None of these passages changed.
- The earlier questions on 2.1 (whether Bekenstein 1973 §III–IV supports `4ℓ² log 2`, and which statement of Hawking 1975 §4 gives `1/4`) stay open for the same reason.

## Source issues

- none

## For the human reviewers

- Scope: one target (1.4) is a theorem of mathematical physics, attributed to Bisognano–Wichmann 1975 without a theorem number; the other sixteen Lean statements are identities among free scalars or functions, marked as checks. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the five listed references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share of the locators) and Bisognano–Wichmann 1975 could not be read, so wording, arrangement and the two new Unruh locators were not compared with any source.
