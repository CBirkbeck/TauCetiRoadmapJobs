# Review of MetaplecticAutomorphicForms (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `0bcebc6`. The previous report had no finding; four of its six small corrections are repaired and the repairs are correct: 3.45b now carries the local Langlands hypothesis and a route through Atobe–Gan's Proposition 6.1, which I recomputed (`l=1`, so the parameter would contain a character, and `S₇` contains none); 2.8a and 3.45 have locators that match Kudla and Li; 2.8a cites the owner of real Fourier inversion; the consumer paragraph names 2.8a. No finding. Three small corrections (one sentence of the description that the head contradicts, one consumer sentence the new hypothesis leaves incomplete, one carried remark on untouched text) and two format notes remain; none blocks, and nothing is left for a human to decide.

## C01 — The description says this README does not conflict with #3027; at this head it does, at the end of the references

The description's paragraph on #3027 says "The two heads do not conflict in that README." Merging the head of #3027 (`447e487`) into this head gives a content conflict in `TauCetiRoadmap/MetaplecticAutomorphicForms/README.md`: both append to `## References`, and both add an entry **Li89** (this head with the GDZ link and DOI, #3027 without). The order the description states (#3027 is rebased on this pull request) settles it; the sentence would read "The two heads conflict at the end of the references, where both add Li89; the rebase keeps one entry."

## C02 — The Downstream consumers paragraph says a parametrization for `Sp₆` instantiates the hypothesis of 3.41, and 3.45b now has one too

After this change 3.45b assumes a parametrization of the tempered representations of `Sp₆(F)` with the γ-factor property and the parameter `S₇` for Steinberg, which is not the hypothesis of 3.41 (generic representations, the properties Gan–Savin use). The sentence on ModularityAndLanglandsExtensions (line 3488) still reads "instantiates the hypothesis of 3.41", so a reader of the paragraph does not learn that the Steinberg vanishing LocalLanglandsCorrespondenceForG2 consumes is conditional. "the hypotheses of 3.41 and 3.45b" fixes it.

## C03 — Untouched text: the supplier contracts have no row for AnalyticNumberTheoryPartII, which 2.8a now also cites

Carried from the previous report (its C06), and not this pull request's text. The table under `## Exact supplier contracts` has no AnalyticNumberTheoryPartII row although §§5.3g–5.3h are cited in a dozen *Needs:* lines, now including 2.8a's; the AutomorphicLFunctionsAndLocalFactors row names AL.0 headings that roadmap does not have. A separate pull request would bring the table in line with the *Needs:* lines.

## N01 — The third Check of 3.45 (line 1131) uses 3.18, which the *Needs:* line does not list; "3.18 (Check only)" would record it.

## N02 — The second Check of 2.8a (line 539) is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library.

## Questions for the author

- Which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and the proof of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Previous findings

- The previous report had no finding (no R item) and accepted. Its small corrections and notes at this head:
- C01 (3.45b thinly supported) — repaired: "the statement assumes a local Langlands parametrization … of the tempered representations of `Sp₆(F)`", with a proof input through AtobeGan2017, Proposition 6.1.
- C02 (2.8a, 3.45 without locators) — repaired: "(Kudla96, I.2, Proposition 2.3, p. 8 … and p. 9 …)"; "(Li89, Theorem A, p. 237, the stable range, when E is a field.)"
- C03 (overlap with #3027 unstated) — repaired in the description, which now states the overlap of 3.45 with §3.9a(ii) and an order; its sentence on conflicts is wrong (C01 here).
- C04 (consumer paragraph omits 2.8a) — repaired: "and the classical square-root model of 2.8a".
- C05 (2.8a cites §AL.0.3.1 for real inversion) — repaired: "AnalyticNumberTheoryPartII §5.3g (Fourier inversion at the real place)", also in the Layer 2 dependencies.
- C06 (supplier contracts, untouched text) — not repaired: C03 here.
- N01, N02 — not repaired: N01, N02 here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 3.45b proof input, Atobe–Gan index | `W` symplectic, `n=6`; `V` split quadratic, `m=6` | `W` is `−ε`-Hermitian, so `ε=+1`, `ε₀=1`; `l=6−6+1=1>0`; `l` odd, `κ=1` | as stated |
| 3.45b vanishing via Proposition 6.1 | `φ=S₇`, `χ_V=1` (normalized discriminant one) | Prop. 6.1 needs `φ⊃χ_V S₁`, a character; `S₇` irreducible of dimension 7 contains none | lift is zero |
| 3.45b, Theorem 4.1(1) values | `T` for `φ=S₇` | `T={κ−2}={−1}`; `m_down=6+1−(−1)=8`, `m_up=6+2+1−1=8`; sum `16=2(n+ε₀+1)` | "both first occurrences are 8" true |
| 3.45b hypothesis | Desideratum B.1(7); Prop. A.1 | B.1(7): `γ(s,π,χ,ψ)=γ(s,φ⊗χ,ψ_E)`; A.1 needs `π` tempered, `Θ≠0`, `l>0`: pole at `(l+1)/2=1`; Steinberg is tempered | hypothesis is what the route uses |
| 3.45b reduction to isometry groups | restriction of `c-Ind_R ω`; indices | restriction is a sum of `GSp₆`-conjugates of `ω`; `St|Sp₆` irreducible and conjugation-stable; indices `|F^×/F^{×2}|` finite | reduction holds |
| 2.8a locator: operator over `S` | Kudla's formula at `a=d=0`, `b=−1`, `c=1`, form `x₁y₂−y₁x₂` | exponent `−⟨xb,yc⟩=−xy`: `r(S)φ(x)=∫ψ(−xy)φ(y)dy=F_Sφ(x)`; `m(a)`: `|a|^{1/2}φ(xa)`; `n(b)`: `ψ(bx²/2)φ` | matches 2.8a |
| 3.45 locator | Li's stable range at `dim_E V=1`, `W` split of dimension 2 | Definition 5.1 needs an isotropic subspace of dimension `≥1`: the line `X`; type I, so `E` a field; characteristic `≠2` | Theorem A covers the field case |
| 2.8a *Needs:* | AnalyticNumberTheoryPartII §5.3g on `main` | section states `ψ_ℝ(x)=exp(2πix)`, self-dual measures and Fourier inversion at every place; 2.8a uses `F_S²f(x)=f(−x)` | supplies it |
| Downstream consumers (changed sentence) | QSeriesPartitionsAndMockModularForms at this head | cites 2.8a in 9 lines | sentence true |

The rows of the previous review, of `0bcebc6`, for the statements this change does not touch stand as they were.

- Source locators checked against the text: 6 (Kudla96 Proposition 2.3, printed p. 8, Kudla96 line 273, and the operators on printed p. 9, lines 301–305; Li89 Theorem A, printed p. 237, line 54, with Definition 5.1, line 405; AtobeGan2017 Proposition 6.1, line 891; Proposition A.1, line 1555; Desideratum B.1(7), line 1850; Theorem 4.1(1), lines 516–534).
- Library declarations opened at the pin: `LinearMap.isometryGroup` (`TauCeti/LinearAlgebra/SesquilinearForm/IsometryGroup.lean`), `LinearMap.BilinForm.isometryGroupEquivIsometryEquiv` (`TauCeti/LinearAlgebra/BilinearForm/Isometry.lean`), `TauCeti.FactorSet.range_inl_le_center_iff`; these renames are `main`'s text, merged in, not this pull request's.
- Cross-roadmap citations resolved: AnalyticNumberTheoryPartII §5.3g on `main`; the uses of 3.45b in LocalLanglandsCorrespondenceForG2 and of 2.8a in QSeriesPartitionsAndMockModularForms at this head.
- Record: against the merge base the folder changes by 71 insertions and 2 deletions; no layer, item or heading removed or retitled; four units added.
- Dependency check: `depcheck: 34 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass for this folder. `Suggested.lean` is unchanged from `main` and elaborates with four `sorry` warnings and nothing else. The pull request changes 37 files, each a README of one of its own roadmap folders.
- Pull request text: the table row, the sources sentence for 3.45 and 3.45b, the hypothesis of 3.45b, "README files only (37)" and the #3027 paragraph were read against the head; only the sentence of C01 is contradicted.
- Seeded sample: none of the fifteen targets lies in a changed passage or cites one.

Overlap check: read this roadmap at the head of #3027 (merged against this head), AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII and AutomorphicSpectralTheory as in the previous review; the only shared object is the unitary stable range, owned by this roadmap in both texts (3.45 here, 3.9a(ii) in #3027), with the order now stated in the description.

Source independence: changed passages only; 4 passages compared with 3 sources (the hypothesis and proof input of 3.45b with AtobeGan2017 Proposition 6.1, Proposition A.1 and Desideratum B.1(7); the locator sentence of 2.8a with Kudla96 I.2; that of 3.45 with Li89 §1), none shared beyond the formula `l=n−m+ε₀`. Largest share BFH90, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1) used by HodgeClassesForJacquetLanglands; 3.45a and 3.45b are the twist and first-occurrence inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12). Rests on the README and GS23b.

## Not verifiable

- GS23b, published version (Forum Math. Pi 11, e28): not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- AtobeGan2017, published version (Invent. Math. 210): read as arXiv v1, the version the README cites by number.
- The seeded sample's fifteen targets lie in untouched text and were not checked against their sources in this incremental round.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's 36 other roadmap folders as changes outside this folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
