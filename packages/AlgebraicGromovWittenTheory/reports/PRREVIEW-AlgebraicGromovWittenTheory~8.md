# Review of AlgebraicGromovWittenTheory (pull request #1998 at bd1ac42)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 53 lines changed since `5aa032e` found no false statement and no unsound dependency; the previous review had no finding, and all four of its small corrections and three format notes are repaired. The new hypotheses of the dilaton and divisor equations and the two new Checks of §6.3 were recomputed and are true. One small correction remains (the gloss added to the new source line of §8.1 says the opposite of what the source does), no format note, and two licence facts are left for the human reviewers.

## C01 — The source line of §8.1 says the divisor parameters are set to zero, but Fulton–Pandharipande's (65)–(66) keep exactly those and set the others to zero

In §8.1 (lines 959–960) the new locator, §10, (65)–(66), p. 47, is the right one, but the gloss "with the divisor parameters set to zero to obtain the three-point product over `Λ_X`" misleads a reader who opens the source. Equation (65) evaluates the third derivatives at `(y₀, y₁, …, y_p, 0, …, 0)`: the parameters of the non-divisor classes are set to zero and the divisor parameters `y₁, …, y_p` are kept; (66) then turns them, by the divisor property, into the weights `q_i^{∫_β T_i}` with `q_i = e^{y_i}` (fulton-pandharipande lines 2669–2691). That source has no separate Novikov variable, so setting its divisor parameters to zero as well would give `q_i = 1` and the unweighted sum over all `β`, which is not a formal series. The roadmap's product over `Λ_X` is obtained from (66) by reading the monomial `q₁^{∫_β T₁}⋯q_p^{∫_β T_p}` as `Q^β`.

A sentence that would be right: "Source: Fulton–Pandharipande §10, (65)–(66), p. 47, where the non-divisor parameters are set to zero and the monomial `q^{∫_β T}` in the exponentiated divisor parameters plays the role of `Q^β`."

## Previous findings

The previous review, of `5aa032e`, raised no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 — repaired: "Layer 3 of this roadmap (§3.3) proves the valuative theorem for stable maps from these inputs."
- C02 — repaired: §4.5 now cites "Thm. 6, Lemma 7 and Props. 8–9, 'Checking the Axioms', pp. 7–15"; §8.1 now cites "§10, (65)–(66), p. 47". Both locators agree with the texts; the gloss added to the second is C01 above.
- C03 — repaired: "every proper evaluation morphism `ev : M → X` from a separated finite-type Deligne–Mumford stack, and every `α ∈ A_r(M)_ℚ` … `deg(ev^*γ ∩ α) = deg(γ · ev_*α) = 0`".
- C04 — repaired: §§6.2 and 6.3 open with "assume `β ≠ 0` or `2g-2+n > 0`", and §6.3 has the two negative-control Checks (`−1/24` on an elliptic curve, `1/12` on `ℙ¹`).
- N01 — repaired: the Conventions paragraph says which code-font names are proposed names of this roadmap and which of the supplier roadmaps.
- N02 — repaired: §2.3 `*Needs:*` now lists StableReduction §9.2, and the Layer 2 Dependencies list SchemeAndStackFoundations §§1.18–1.20, 4.1, 4.14–4.15 and StableReduction Layers 2–3 and §9.2.
- N03 — repaired: "whose Novikov-order-zero specialization is the numerical Chow ring".

## Verified sound

| Statement | Instances | Roadmap side | Independent value | Result |
|---|---|---|---|---|
| §0.2 numerical descent (changed; sample 0.1/5.3 depend on it) | `γ ∈ CH^r(X)_ℚ` numerically trivial, `α ∈ A_r(M)_ℚ`, `ev` proper | `deg(ev^*γ ∩ α) = deg(γ·ev_*α) = 0` | `ev^*γ ∩ α ∈ A_0(M)`, `M` proper since `X` is projective; `ev_*α ∈ A_r(X)`; VirtualFundamentalClass §2.5 states `f_*(f^*c ∩ α) = c ∩ f_*α` for proper maps of separated DM stacks | true |
| §6.2 dilaton (changed; sample) | point, `(g,n) = (1,1)`; `ℙ¹` at `(1,0,0)` | factor `2g−2+n` under `β ≠ 0` or `2g−2+n > 0` | `⟨τ₁τ₁⟩₁ = 1·⟨τ₁⟩₁ = 1/24`; excluded `(1,0,0)` gives `1/12` against `0`; km-1998 line 280 has the same factor | true; hypothesis is exactly existence of type `(g,n,β)` |
| §6.3 divisor (changed) | `E`, `(1,0,0)`; `ℙ¹` `(0,2,0)` | display under the same hypothesis | km-1998 lines 240–244, eq. (12); excluded cases give `−1/24` and `1` against `0` | true |
| §6.3 Check 1 (new) | `E`, `g=1`, `β=0`, one point insertion | `−1/24` | vdim `0+1+0 = 1`; class `c₁(E^∨⊠T_E) = −λ₁` on `M̄_{1,1}×E`; `∫ −λ₁ · ev^*pt = −1/24` | true |
| §6.3 Check 2 (new) | `ℙ¹`, `⟨τ₁(1)⟩_{1,0}` | `χ(ℙ¹)/24 = 1/12` | class `−λ₁ + 2H`; `∫ ψ₁(−λ₁+2H) = 2·(1/24) = 1/12`; km-1998 line 204, eq. (9): `deg c_δ(V)·∫ψ₁` | true |
| §8.1 small product (source line changed; sample 8.3 cites the same source) | `ℙʳ` | `H^{r+1} = Q` | fulton-pandharipande lines 2703–2713: `T^{r+1} = q`; (65) keeps `y₁..y_p`, (66) gives `q^{∫_β T}` | statement true; gloss wrong, C01 |
| §4.5 (source line changed) | — | Thm. 6, Lemma 7, Props. 8–9, pp. 7–15 | behrend-1997 lines 198, 334, 407, 444; "Checking the Axioms" begins line 209, file pages 7–15 | locator right |
| §2.3 stabilization (Needs changed) | — | StableReduction §9.2 | main has "9.2 Pointed stabilization" in Layer 9 "marked stabilization and stable pointed reduction" | resolves |

The rows for the untouched statements stand as in the previous review, of `5aa032e`.

- Source locators checked against the text: 5 (Behrend 1997 Thm. 6, Lemma 7, Props. 8–9 and the section heading; Fulton–Pandharipande §10 (65)–(66), p. 47; Kontsevich–Manin 1998 eq. (9), eq. (12), Lemma 1.5.3). All agree.
- Library declarations: none touched by the change; none opened anew.
- Cross-roadmap citations resolved on main: StableReduction §9.2 and Layers 2–3; SchemeAndStackFoundations §§1.18, 1.19, 1.20, 4.1, 4.14, 4.15 (which defines `StableCurves.Mbar g n`); VirtualFundamentalClassPartII §9.1 (which defines *RelativeSpaceOfMaps*); VirtualFundamentalClass §§2.2, 2.5. All exist with the cited subject.
- Automatic checks: all passed at this head, the targeted build included. Dependency check output: `depcheck: 48 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicGromovWittenTheory/Suggested.lean` exits 0 with no output. The file is unchanged: one `import Mathlib`, one docstring, no declaration, so the `#check` comparison and the one-tactic probe have nothing to act on; no `set_option`, no sorry'd data.
- Pull-request text: title and prose agree with this head (a new roadmap; the change adds no supplier, removes no section and no declaration). No correction.
- Overlap check: read GromovWittenTheory, VirtualFundamentalClassPartII, StableReduction, VirtualFundamentalClass; nothing shared. No open pull request changes this roadmap or drops an id it cites; ownership is as in the previous review (GromovWittenTheory the symplectic invariants, VirtualFundamentalClassPartII the general obstruction theory, StableReduction leaving the moduli object and its properness to this roadmap).
- Source independence: changed passages only; 5 passages compared with 3 sources (Behrend 1997, Fulton–Pandharipande, Kontsevich–Manin 1998), none shared beyond formulas and standard names; largest share iritani-2008, 10 of 51 locators as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: the headline targets are the virtual class of Behrend 1997 and Behrend–Fantechi 1997, the axioms, splitting and WDVV of Kontsevich–Manin 1994 and Behrend–Manin 1996, the descendant comparison of Kontsevich–Manin 1998, and the quantum `D`-module of Iritani 2008 used for mirror theorems; rests on the README's References and the texts read.

## Not verifiable

- Fulton, *Intersection Theory*: not open access; cited in References without a locator.
- Dubrovin 1996 and Behrend–Fantechi 1997: cited in References without a locator in the layers, so nothing to check.

## Source issues

- **Gap** in km-1998 at Theorem 1.2, p. 3: the source says the comparison of the two cotangent lines is given by a sketch, with the virtual-class step deferred to a later work of one author; it should be a proof using pullback of virtual classes to the boundary strata; affects the proof.

## For the human reviewers

- **Licence.** `kock-psi-notes` is an unpublished set of notes read from its author's page (README §§6.1, 6.2, 6.5); each statement it supports is also cited to Kontsevich–Manin 1994 or 1998.
- **Licence.** The pull-request description discloses that the roadmap and its text were drafted with OpenAI Codex under the author's direction.
