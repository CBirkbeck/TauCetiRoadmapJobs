# Review of QuadraticFormInvariantsPartII (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `fd86bec`: `metadata.toml` gains `core = true`. Accepted: no finding. The key is right for a roadmap on Witt rings, the Milnor conjecture and cohomological dimension, the README and `Suggested.lean` are unchanged, the sections of NormResidueIsomorphism that this roadmap cites are unchanged since the previous review, and the new fingerprint record classifies this folder's units correctly as editorial. Two small corrections are carried from the previous review, both in untouched text and for a separate pull request; there is no format note, and nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean` module docstring, the item on Milnor's original form: Milnor K-theory of a field is at the pins, and that headline is statable

The docstring says that `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` is not statable because Milnor K-theory of a field is not at the pins (lines 47–49). The pinned Tau Ceti has `TauCeti.MilnorK`, `TauCeti.MilnorK.symbol`, `TauCeti.MilnorK.degree` and `TauCeti.MilnorK.symbol_mem_degree` in `TauCeti/RingTheory/MilnorK/Basic.lean`. Either state the isomorphism from the degree-`n + 1` part modulo two to `Iⁿ⁺¹/Iⁿ⁺²`, sending a symbol to the Pfister class, beside `exists_addEquiv_quotient_fundamentalIdeal_pow`, or correct the docstring. This is for a separate pull request.

## C02 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the contract sentence "What MotivesAndAlgebraicCycles must provide" (line 2090) ask MotivesAndAlgebraicCycles for Rost's cycle modules over a perfect field, their Gersten resolution, homotopy invariance and contraction, and the cycle-module form of the unramified mod-two Milnor sheaf; no section of that roadmap states them at this head. The repair is to state the cycle-module package in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, after §0.5b, and cite that section from 3.3; or to state it in this roadmap if it is special to it. This is for a separate pull request.

## Previous findings

- none: the previous report, of `fd86bec`, had no finding (R01, …). Its small corrections C01 and C02 concern untouched text, are not repaired and were not asked of this pull request; they are C01 and C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` under `topic = "math.NT"` | what the roadmap builds, against the list of core areas | Witt rings, Pfister forms, Milnor conjecture, `u`-invariant, cohomological dimension of fields: algebra and number theory; no `core = false` written | Key is right | none |
| 3.5 headline `exists_addEquiv_quotient_fundamentalIdeal_pow` (unchanged; the roadmap's statement resting on the cited NormResidueIsomorphism §7.5) | `F = ℝ`, all `n`; `F = 𝔽₃`, `n = 0, 1` | `ℝ`: `W = ℤ`, `I = 2ℤ`, `Iⁿ⁺¹/Iⁿ⁺² = ℤ/2 = Hⁿ⁺¹(ℤ/2, 𝔽₂)`; `⟨⟨−1,…,−1⟩⟩ = 2ⁿ⁺¹ ↦ (−1)ⁿ⁺¹ ≠ 0`. `𝔽₃`: `W = ℤ/4`, `I/I² = ℤ/2 = F×/F×²`; `I² = 0 = H²` (cd 1) | Agrees | none |
| Fingerprint kind of 3.4 (`editorial`) | text at the merge target against this head | Statement (Ext vanishing, hypotheses on `k`, `N`, `τ`) word for word the same; route gains the sheaf step it already used; supplier of the same field isomorphism re-homed from KTheoryFiniteLocalFields §3.0a to NormResidueIsomorphism §§0.5, 7.4 | Editorial holds | none |
| Fingerprint kind of 3.5 and 6.3 (`editorial`) | same comparison | 3.5: statement and Lean signature unchanged, norm-residue isomorphism now cited at §§7.3–7.5; 6.3: one citation moved to §7.3; both results are still supplied, with the same hypotheses (`m` invertible) | Editorial holds | none |
| Fingerprint kind of the other 61 units (`editorial`) | diff of the folder against the merge target | Their own text is unchanged; their fingerprints move only through the overview sentence naming the supplier and the Layer 3 and Layer 6 Dependencies | Editorial holds | none |

The rows of the previous review, of `fd86bec`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | NormResidueIsomorphism §§0.5, 7.4 | yes | yes | sections unchanged since `fd86bec` (the changes to that README since then lie in its overview, Layers 0.1, 2–5, consumers, scope and contracts) |
| 3.5 | NormResidueIsomorphism §§7.3–7.5; KTheoryFiniteLocalFields §3.0a | yes | yes | both unchanged since `fd86bec` |
| 6.3 | NormResidueIsomorphism §7.3 | yes | yes | unchanged since `fd86bec` |

- Changed lines read: 1 (`metadata.toml`); README and `Suggested.lean` are byte-identical to `fd86bec`.
- Source locators checked: none fall in changed text; the seeded sample has no target in a changed passage.
- Library declarations opened at the pin: `TauCeti/RingTheory/MilnorK/Basic.lean` (for C01).
- Cross-roadmap citations re-resolved at this head: NormResidueIsomorphism §§0.5, 7.3, 7.4, 7.5 (headings present, text unchanged); KTheoryFiniteLocalFields and MotivesAndAlgebraicCycles READMEs unchanged since `fd86bec`.
- Dependency check: `depcheck: 55 roadmaps, 196 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; notes are the bare `import Mathlib` and the inherited gap (C02). No change outside the pull request's own folders and record.
- Elaboration of `Suggested.lean`: exit 0, 19 `sorry` warnings and nothing else.
- Fingerprint record: 65 units of this folder, all recorded and read as editorial, none unclassified. Pull request text: its bullet on this roadmap still matches the head; no section, declaration or supplier changed since `fd86bec`.

Overlap check: read NormResidueIsomorphism, KTheoryFiniteLocalFields, LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants and RealSurfacePeriodIndex as in the previous review; ownership is unchanged (NormResidueIsomorphism owns the norm-residue isomorphism and the comparison, this roadmap the sheaf extension of 3.4 and the Witt-ring Milnor conjecture); nothing else shared. No other open pull request changes this folder.

Source independence: changed passages only; the one changed line is a metadata key and cites no source, so 0 passages compared; no layer added, removed or reordered, so shares and arrangement were not compared again.

Research link: Layer 3 states the Milnor conjecture on the Witt ring as Morel (2005) and Orlov–Vishik–Voevodsky (2007) prove it; Layers 4–6 give the inputs Dittmann–Pop (2023) use to characterise finitely generated fields, with Jannsen's Hasse principle (2016). Rests on the README overview and the cached texts.

Scope: mainstream mathematics — the change adds no target and no source. Headline sources: Morel, Rend. Sem. Mat. Univ. Padova 114 (2005); Orlov–Vishik–Voevodsky, Ann. of Math. 165 (2007); Jannsen, Ann. of Math. 183 (2016) (each venue read from the page header of the cached text); Dittmann–Pop, Ann. of Math. 198 (2023) (journal reference on the arXiv record); EKM, AMS 2008.

## Not verifiable

- `kato82`, `arason75`, `milnor70`: settled as uncertified and cited by locator only; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
