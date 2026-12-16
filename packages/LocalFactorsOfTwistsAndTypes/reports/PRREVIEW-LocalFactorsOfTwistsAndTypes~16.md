# Review of LocalFactorsOfTwistsAndTypes (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `2eed295`. The corrected citations are right. 4.1 (iii) is Zelevinsky's §3.1, pp. 180–181, and Proposition 3.4 treats the two-block parabolics. In 6.4, Henniart's Théorème 1.1 (1993, p. 340) assumes generic twists of rank `n − 1` only, the ranks `1 ≤ r ≤ n − 1` with supercuspidal twists are the Remarque after the Corollaire, and Lemme 3.5 is on pp. 347–348. Henniart 2002, §§1.4 and 1.9, recalls them as cited, and the restricted gloss of ThetaKernelsForUnitaryDualPairs §3.47 matches what §3.47 states. There is no finding, so the verdict is accepted, with one small correction (the description does not say in which order this part and #3027 merge) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say in which order this part and #3027 merge, although their heads conflict in this README

#3027 also changes 6.4 and the sections around it. At its head, 6.4 gains *Origin*, *Method of the formal proof* and *Corollary of* paragraphs directly under the heading, so one of the two pull requests has to be rebased on the other, and a reviewer of either cannot tell which. The hunks this part carries for 4.1 (iii), 6.4, the §3.47 gloss and the two References entries match #3027's head word for word, so the natural order is this part first. A sentence in the description would settle it, for example: "Once this part merges, #3027 is rebased on it; the corrections here appear in #3027 with the same wording."

## N01 — Zelevinsky's paragraph 3.1 is cited without a section sign

In the route of 4.1 (line 448) and in the References (line 953), "3.1" is cited without a section sign. In the References list ("Theorems 4.2, 6.1, 9.3 and 9.7, 3.1, Propositions …") it reads as a Theorem 3.1, which the paper does not have: its §3.1 characterises `⟨Δ⟩` by this Jacquet module, and the first theorem of §3 is 3.5. Writing "§3.1" in both places would avoid this.

## N02 — "proved by Lemme 3.5" in 6.4 (line 654) compresses Henniart's §3.5

§3.5 derives the Remarque from Théorème 1.1 together with Lemme 3.5. The lemma only passes from supercuspidal twists of ranks `≤ n − 1` to generic twists of rank `n − 1`. "Deduced from Théorème 1.1 by Lemme 3.5" would say this exactly.

## Previous findings

- The previous review, of the parent pull request #3027 at an earlier head, had no finding. Its C01 (that description omitted two corrected credits), N01 (*Origin* labels without locators) and N02 (the 6.2 heading against a retitled section) concern text this split does not carry. At this head, 3.3 (b) and 4.2 read as on `main`, the folder has no *Origin* label, and 6.2 still states the multiplicativity its heading names. None of the three applies.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.1 (iii), locator Zelevinsky §3.1, pp. 180–181 | `Δ = [ν^{−1/2}, ν^{1/2}]`, `d = 1`, `GL₂`; one-term `Δ = [ρ]` | `Z(Δ) = 1` (Zel80 §3.2: `ν^{k/2}ρ∘det`, `k = 1`, `ρ = ν^{−1/2}`); `r_B(1) = δ_B^{−1/2} = ν^{−1/2} ⊗ ν^{1/2}` = clause; `[ρ]`: `r = ρ` | holds; §3.1 at Zel80 lines 635–650, pp. 180–181 | none (N01 form) |
| Gloss: Prop. 3.4, p. 181, two-block parabolics | `GL₂` trivial, `l = 1`; `ρ` cuspidal on `GL₂`, `Δ = [ρ, νρ]`, `l = 1` | `⟨[ν^{−1/2}]⟩ ⊗ ⟨[ν^{1/2}]⟩ = ν^{−1/2} ⊗ ν^{1/2}`, agrees with §3.1; `m = 2 ∤ 1`: Jacquet module `0` | holds; Zel80 lines 664–686 | none |
| 6.4: Théorème 1.1 is generic twists of rank `n − 1` only, no central-character hypothesis | `n = 2`; `n = 3` | `n = 2`: rank `1`, every character generic and supercuspidal, Théorème = Remarque. `n = 3`: twists `χ₁ × χ₂`, `χSt`, supercuspidal of `GL₂` only; no `ω` hypothesis (p. 340, page image) | holds | none |
| 6.4: Remarque = supercuspidal twists, ranks `1 … n − 1`, for generic `π_i` | `n = 3`, `τ = χSt` | `γ(π × χSt) = γ(π × χν^{−1/2})·γ(π × χν^{1/2})` (multiplicativity, Lemme 3.5's mechanism), so rank-1 twists cover generic rank-2 ones; Remarque assumes generic `π, π′` | holds; p. 340 | none (N02 wording) |
| 6.4: Corollaire is the supercuspidal case | `π`, `τ` supercuspidal, `r < n` | `L(π × τ) = L(π^∨ × τ^∨) = 1` (Hen02 §1.4 Remarque), so `γ = ε`; Corollaire: `ε`-equality, ranks `1 … n − 1` | holds; Hen02 lines 98–121 | none |
| 6.4: Lemme 3.5, pp. 347–348 | label and conclusion | Label and hypotheses at the foot of p. 347 (page image), conclusion "for every generic `τ` of `G_{n−1}`" at the top of p. 348 | holds | none |
| 6.4 and route: Hen02 §1.9 Corollaire, p. 592 | statement | generic `π, π′ ∈ A(n)`, `γ` equal for `r = 1 … n − 1`, `ρ ∈ A₀(r)` ⇒ `π = π′`; cites [3, Thm 1.1] | holds; Hen02 lines 208–213 | none |
| 6.5 (affected: cites the Corollaire) | `n₀ = 1`; `n = 2` | `n₀ = 1`: property 1. `n = 2`: supercuspidal `π`, `π″`, `γ` equal against all characters, `ω` equal by 3 ⇒ `π″ ≅ π` by the Corollaire (`r = 1`) | consistent with the changed 6.4 | none |
| Downstream gloss, ThetaKernelsForUnitaryDualPairs §3.47 | `ν` ramified; `ν` unramified, `ν(ϖ) ≠ 1`; `ν = 1` | First two: `α_w/β_w ∉ |·|^ℝ`, segments unlinked, `Z(Δ_α) × Z(Δ_β)` irreducible; `ν = 1` excluded, lower strata can contribute (§3.47 Check) | matches §3.47 *irreducibility* bullet | none |
| Headline `satake_bound_gl` (unchanged) | `n = 2`, trivial representation; `n = 1` | `θ(T₁) = q + 1 = q^{1/2}(q^{1/2} + q^{−1/2})`, `θ(T₂) = 1 = α₁α₂`; bound `q^{±1/2}` attained. `n = 1`: `|α| = 1` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.5.2 *segment-representations* | yes, on main | yes: `Z(Δ)`, `L(Δ)`, multisegments, `Z(𝔪)`, `L(𝔪)` | Needs line unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.2.2 *geometric-lemma* | yes | yes: filtration of `r_Q ∘ i_P` | unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.3.3 *casselman-criterion* | yes | yes, for (v) | unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives* | yes | yes: derivatives `D^r` | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes: Whittaker uniqueness, no central-character hypothesis | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes | yes: Whittaker realisation | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.2.3 | yes | yes: integrals `Ψ_j`, convergence, `L` as generator | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1–AL.3.3.2 | yes | yes: factors under induction; functional equation defining `γ`, `ε` | unchanged |
| 6.4 | SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives* | yes | yes for derivatives; the Kirillov model comes from the mirabolic filtration of the same section | untouched route wording |
| Downstream consumers | ThetaKernelsForUnitaryDualPairs §3.47 | yes, at this head and on main (§3.47 unchanged by this pull request) | yes: irreducibility for `ν` ramified or `ν(ϖ) ≠ 1` | consumer, not a Needs |

- Source locators checked against the text: 9. Zelevinsky 1980 §3.1, §3.2 and Proposition 3.4 (Zel80 lines 635–686, printed pp. 180–182). Henniart 1993 Théorème 1.1, Corollaire and Remarque (p. 340), and §§3.3–3.5 with Lemme 3.5 (pp. 346–348), from OCR checked against page images of pp. 340 and 347. Henniart 2002 §1.4 (pp. 589–590) and §1.9 Corollaire (p. 592).
- Henniart 1993, listed as not readable in earlier reviews, is on GDZ (scan of Inventiones vol. 113, the article at pp. 339–350). The roadmap's manifest does not record it, nor Zelevinsky 1980 or Henniart 2002; this review edits no manifest.
- Cross-roadmap citations resolved: 10 table rows (SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors on main at `c37ec46`; ThetaKernelsForUnitaryDualPairs at this head and on main). PR #3027's head carries the same wording for every changed line.
- Base against head: 7 layers, none removed or retitled; no heading added or removed; `Suggested.lean` unchanged (four declarations). `#check @name` on all four in a scratch copy gives the same types as before. Nothing changed outside the pull request's own folders.
- Automatic checks: all passed. The dependency check printed `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 123.
- The seeded sample falls in the change at 4.1 (route, locators: rows above) and, as affected text, at 6.5 (row above); the other sampled targets are untouched and unaffected by the change.

Overlap check: read SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors, BaseChangeAndGaloisRepresentationsForUnitaryGroups, ThetaKernelsForUnitaryDualPairs and FiniteReductiveGroups. The changed passages share two objects with them. The local converse theorem has its owner here (6.4; on main, AutomorphicLFunctionsAndLocalFactors states none), and BaseChangeAndGaloisRepresentationsForUnitaryGroups cites it. The Zelevinsky classification is owned here (4.1; on main, SmoothRepresentationsOfLocalGroups states none), and ThetaKernelsForUnitaryDualPairs §3.47 cites it. Nothing else is shared.

Source independence: changed passages only; 5 passages (the 4.1 locator sentence, the 6.4 attribution, the 6.4 route parenthesis, and the two References entries) compared with 3 sources (Zelevinsky 1980, Henniart 1993, Henniart 2002). Nothing is shared beyond theorem labels and page numbers. In the change, Henniart 1993 has the largest share (4 of 9 locators); in the whole README, [FormalProof] has the largest share. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layers 4 and 6 state the Zelevinsky classification (1980), the local converse theorem (Henniart 1993; Jacquet–Liu 2018; Chai 2019) and the characterisation of the local Langlands correspondence for `GL_n` by `ε`-factors of pairs (Henniart 1993, 2002). Layers 3 and 7 give Satake bounds used in Rallis inner products (Harris–Kudla–Sweet 1996). This rests on the README and on Zelevinsky 1980, Henniart 1993 and Henniart 2002, which I read.

## Not verifiable

- none: every source the changed passages cite was read (Zelevinsky 1980 and Henniart 2002 on Numdam, Henniart 1993 on GDZ).

## Source issues

- none

## For the human reviewers

- none
