# Review of AdicSpacesPartII (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change merges two sentences of Layer R0's Dependencies paragraph so that the note on PerfectoidSpaces reads as a downstream application, not a need. Its mathematics checks out: *affinoid-fibre-product* does take sheafiness as a hypothesis, R0 does discharge it for rings of noetherian type, and PerfectoidSpaces on `main` does discharge it for perfectoid inputs (P2.6) and sousperfectoid inputs (P3.17a.3), and applies the theorem in P2.15 and P3.17a.4. The dependency check and the elaboration are clean, and no layer or item of the README on `main` is lost. Accepted with no findings, three small corrections and two format notes, none blocking. Three of those five concern untouched text and belong to a separate pull request. Nothing is left for a human to decide.

## C01 — The description says the consumer note leaves the paragraph, but for this roadmap it is reworded in place

A reader of the description would look for a note removed from a *Needs:* paragraph and find none. The description lists `AdicSpacesPartII` under "a forward pointer or consumer note leaves the *Needs:* paragraph". At the head the note on PerfectoidSpaces P2 and P3.17a.3 is still in Layer R0's Dependencies paragraph (README lines 8073–8075), now worded as a clause about downstream applications. Text that would be right: "`AdicSpacesPartII`: in Layer R0's Dependencies paragraph, the note on PerfectoidSpaces P2 and P3.17a.3 is reworded in place as a downstream application, not a need."

## C02 — PerfectoidSpaces P3.17a.3 proves the sheafiness; the application of *affinoid-fibre-product* is in P3.17a.4

Someone who follows the pointer to the "applications downstream in PerfectoidSpaces P2 and P3.17a.3" (Layer R0, Dependencies, line 8074) will not find *affinoid-fibre-product* used in P3.17a.3. On `main`, P3.17a.3 proves that sousperfectoid pairs are stably uniform and sheafy, and its *Needs:* cite nothing from R0.7. The theorem is applied in P2.15 (*perfectoid-fibre-product-universal-property*, sheafiness from P2.13 and P2.6) and in P3.17a.4 (sousperfectoid spaces, whose *Needs:* cite *affinoid-fibre-product*). One possible wording: "the applications downstream in PerfectoidSpaces P2.15 and P3.17a.4 establish it for perfectoid and sousperfectoid inputs (P2.6, P3.17a.3)". The same pointer appears in the untouched paragraph of *affinoid-fibre-product* (line 3339) and could take the same edit.

## C03 — Untouched text: `Suggested.lean`, 87 of the 96 `example`s are admitted with `sorry`

An admitted example tests nothing: it compiles whether or not the statement is true. Examples: the locally spectral examples at lines 108–166, the adicness examples at lines 209–225, and the example at line 318, which also admits the Huber-ring instance on `ℂ_p` inside its statement (line 319). The statements I evaluated are true (see the table). These could become README Checks; examples that are real targets could become named theorems; short ones could be proved. For a separate pull request.

## N01 — Untouched text: README, "From the analytic suppliers" (lines 11002–11004), links RigidAnalyticGeometry, PadicFunctionalAnalysis and RestrictedPowerSeries by a pinned commit

All three are on `main`, so the links show a stale version. Relative links (`../RigidAnalyticGeometry/README.md` and the like) would track the current text.

## N02 — Untouched text: `Suggested.lean`, `IsAdicRing.ideal` (line 184) picks its ideal with `Classical.choose`, and `IsAdicRing.adicCompletion` (line 197) puts a `letI` for the topology in its statement

Either could carry the datum as an argument or a named instance instead. This is form only.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed sentence, R0 Dependencies (l. 8073–8075) | its three claims against their targets | *affinoid-fibre-product* says "if `D` is sheafy" (l. 3330); R0.3 *completed-tensor-noetherian-stability* gives sheafy `D`; PerfectoidSpaces P2.6, P3.17a.3 give sheafiness | true; pointer P3.17a.3 vs P3.17a.4 (C02) |
| *affinoid-fibre-product* (cited) | `B = 0`; `B = C = A`; `L = ℚ_p(√p)`, `p = 2`; `ℤ_p → 𝔽_p` | `D = 0`, `Spa D = ∅`; `D = A`; `L⊗L = L[x]/(x²−p) ≅ L×L` since `2√p ≠ 0`; ideal of definition `pℤ_p ↦ 0` is adic | consistent |
| *completed-tensor-noetherian-stability* (cited) | `ℚ_p⟨T⟩ ⊗̂ ℚ_p⟨S⟩`; `ℂ_p ⊗̂_{ℚ_p} ℂ_p`; `C = A`; `B = 0` | `ℚ_p⟨T,S⟩`, strongly noetherian; `ℂ_p` not topologically finite type over `ℚ_p`, so not covered; `B`; `0` | "noetherian case" matches the hypotheses |
| PerfectoidSpaces P2.6 / P3.17a.3 (C02) | `ℚ_p⟨T⟩`; `ℚ_p`; `ℂ_p⟨T^{1/p^∞}⟩` | sousperfectoid and noetherian, sheafy by both routes; noetherian, not perfectoid (discrete); perfectoid, not noetherian | the two cases are distinct, as the sentence says |
| Example l. 108–114 (C03) | `ℕ` discrete; `ℝ`; `Empty` | `ℕ` covered by one-point spectral opens, not compact; only quasi-compact open of `ℝ` is `∅`, so no basis; vacuous | true, but admitted |
| Example l. 318 (C03) | `ℂ_p` | strongly noetherian (BGR 5.2.6); open subring `A₀ ⊇ pⁿO`: ideal `𝔪pⁿ` not finitely generated (sup of norms `|pⁿ|` not attained) | true, but admitted |

- Record: headings and layers are identical at the merge base and the head; the diff rewords one sentence and removes no layer, item, Check or Lean declaration.
- Cross-roadmap citations resolved on `main`: PerfectoidSpaces P2.6, P2.13, P2.15, P3.17a.3, P3.17a.4, and the back-citations of AdicSpacesPartII R0.7 at P2.15 and P3.17a.4. Internal: *affinoid-fibre-product*, *completed-tensor-noetherian-stability*, R0.2.
- Dependency check (head and merge base alike): `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 158 `sorry` warnings and nothing else. All eight imported Tau Ceti object files are present. Library declaration opened: `TauCeti.Huber.IsHuberRing` is a `Prop` class (`TauCeti/RingTheory/Huber/Basic.lean`).
- Automatic checks: three failed. All three are real and lie in untouched text (N01, C03, N02).
- Elaborated signatures: 20 flagged, of which 16 carry the flagged binder. Four (`IsAdicHom` and the three lifting predicates `Unramified_affinoid`, `Smooth_affinoid`, `Etale_affinoid`) drop binders that their bodies do not use. This is untouched text and is not raised.
- Overlaps: no id dropped either way. #4186, #4189, #4349, #4355 and #4396 carry the same sentence; #2772 keeps `main`'s wording and merges cleanly here. Ownership against open pull requests: the changed sentence states no construction.
- Downstream use: not run (review of a change); the changed sentence states no target.

Overlap check: read the scope of AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces and DiamondsAndVStacks. Two objects come up in the changed text. The conditional affinoid fibre product is owned here (R0.7) and cited by PerfectoidSpaces. Sheafiness of perfectoid and sousperfectoid pairs is owned by PerfectoidSpaces (P2.6, P3.17a.3). No object has a second owner.

Source independence: changed passages only: 1 passage compared (the reworded sentence), against 0 sources, because it cites and paraphrases none. Largest share of the README's citations: Huber96, 268 mentions, more than any other source. Contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer R0 states Huber's sheafiness theorem for rings of noetherian type and the existence of fibre products (Huber 1994, Thm 2.2, Prop. 3.7; Huber 1996 §1.2). Perfectoid geometry applies them (PerfectoidSpaces P2.15 and P3.17a.4, after Scholze 2012). Layer R1 is analytification and the rigid–adic comparison. Rests on the README summary and its References.

## Not verifiable

- none. The changed passage cites no source, and the seeded sample lies in untouched, unaffected text, so this review of the change does not check it.

Automatic checks set aside as false positives: the elaborated-signature scan flagged 16 declarations as having lost an `IsHuberRing` or `IsTateRing` binder, but their elaborated types carry it as an instance argument; the class just does not occur in the conclusion.

## Source issues

- none

## For the human reviewers

- none
