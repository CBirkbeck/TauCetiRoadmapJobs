# Review of AlgebraicGromovWittenTheory (pull request #1998 at f646504)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 6 lines changed since `bd1ac42` found no false statement and no unsound dependency. The only change is the gloss on the source line of §8.1, which now describes Fulton–Pandharipande's equations (65)–(66) correctly, so the one small correction of the previous review is repaired. There is no finding, no small correction and no format note; two licence facts are left for the human reviewers.

## Previous findings

The previous review, of `bd1ac42`, raised no finding (no R-numbered point). Its one small correction at this head:

- C01 — repaired: "Equation (65) restricts the parameters to the unit and divisor directions. Equation (66) retains the divisor parameters through `q_i = e^{y_i}`. Interpret its monomial `∏ᵢ q_i^{∫_β T_i}` as `Q^β`".

## Verified sound

| Statement | Instances | Roadmap side | Independent value | Result |
|---|---|---|---|---|
| §8.1 source line, gloss on (65) (changed) | general `X` with divisor basis `T₁..T_p` | parameters restricted to the unit and divisor directions | fulton-pandharipande lines 2669–2672: `Φ_ijk` evaluated at `(y₀, y₁, …, y_p, 0, …, 0)` | true |
| §8.1 source line, gloss on (66) (changed) | same | divisor parameters kept through `q_i = e^{y_i}`; monomial `∏ q_i^{∫_β T_i}` read as `Q^β` | lines 2683–2691: `Γ_ijk = Σ_{β≠0} I_β(T_iT_jT_k) q₁^{∫_βT₁}⋯q_p^{∫_βT_p}`, `q_i = e^{y_i}`; `β ↦ (∫_β T_i)_i` is injective on numerical curve classes | true |
| §8.1 small product against the source, `ℙʳ` (Check 3, cited by the changed line) | `r = 1`, general `r`, `β = d·line` | `H^{r+1} = Q·1`; `H ⋆ H = Q·1` on `ℙ¹` | lines 2703–2713: invariant nonzero only for `i+j+k = r+(r+1)d`, `d ∈ {0,1}`, value 1; `T^{r+1} = q`; `q ↔ Q^{line}` | agree |
| §8.1 at Novikov order zero | `q_i = 0` | classical product recovered (§8.2) | lines 2700–2702: `A^*X` recovered at `q_i = 0`; setting `y_i = 0` instead gives `q_i = 1`, which the new gloss no longer suggests | agree |

The rows for the untouched statements stand as in the previous review, of `bd1ac42`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.1 (changed source line) | no other roadmap | — | — | the changed lines cite only Fulton–Pandharipande; the section's `*Needs:*` (§§0.1–0.2, 1.2, 4.5, 5.3, 6.1) is this roadmap's own and unchanged |

- Source locators checked against the text: 1 (Fulton–Pandharipande §10, (65)–(66), printed page 47, arXiv alg-geom/9608011v2); equation numbers, section and page agree. The sampled target 8.3 cites the same source at (48)–(49) and Thm. 4, unchanged since the previous review.
- Library declarations: none touched by the change. `NovikovSeries.mapRingHom`, named in the untouched paragraph before the changed line, occurs at the pin (used in `TauCeti/RingTheory/NovikovSeries/OrbitZeta.lean`).
- Cross-roadmap citations: none in the changed lines; none resolved anew.
- Automatic checks: all passed at this head, the targeted build included. Dependency check output: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicGromovWittenTheory/Suggested.lean` exits 0 with no output. The file is unchanged: one import, one docstring, no declaration, so the `#check` comparison and the one-tactic probe have nothing to act on; no `set_option`, no sorry'd data.
- Pull-request text: title and prose agree with this head (a new roadmap; the change adds no supplier, removes no section and no declaration). No correction.
- Overlap check: read GromovWittenTheory, VirtualFundamentalClassPartII, StableReduction; nothing shared. No open pull request changes this roadmap or drops an id it cites; ownership is as in the previous review.
- Source independence: changed passages only; 1 passage compared with 1 source (Fulton–Pandharipande), none shared beyond the formula `q_i = e^{y_i}` and the monomial; largest share iritani-2008, 10 of 51 locators as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: the headline targets are the virtual class of Behrend 1997 and Behrend–Fantechi 1997, the axioms, splitting and WDVV of Kontsevich–Manin 1994 and Behrend–Manin 1996, the descendant comparison of Kontsevich–Manin 1998, and the quantum `D`-module of Iritani 2008 used for mirror theorems; rests on the README's References and the texts read.

## Not verifiable

- Fulton, *Intersection Theory*: not open access; cited in References without a locator.
- Dubrovin 1996 and Behrend–Fantechi 1997: cited in References without a locator in the layers, so nothing to check.

## Source issues

- none

## For the human reviewers

- **Licence.** `kock-psi-notes` is an unpublished set of notes read from its author's page (README §§6.1, 6.2, 6.5); each statement it supports is also cited to Kontsevich–Manin 1994 or 1998.
- **Licence.** The pull-request description discloses that the roadmap and its text were drafted with OpenAI Codex under the author's direction.
