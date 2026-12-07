# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #4687 at 35b48f9)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `0a7d567`. Accepted, with no finding and no format note. The changed line's citation of LFunctions §§5.5, 6.13 for the Mellin representation on `Re s > 1` was checked at this head, at the merge base and at the heads of the open revisions of LFunctions, the identities of 3.2 and 4.4 (c) it is compared with were recomputed, and the description agrees with the head. One small correction concerns text this pull request does not touch (LFunctions §6.8 already states the odd theta transformation over ℚ); the human reviewers are told only that the main published source could not be read.

## C01 — Untouched text: 4.4 (c) says the odd case "is stated here", but LFunctions §6.8 already has it as the kernel law over ℚ

A reader of 4.4 (c) (line 819) and of the remark after 3.2 (e) (lines 439–441) would conclude that no roadmap states the theta transformation for odd characters. In fact LFunctions §6.8 `heckeMellinTotal_inv` gives a unique constant `W` with `F_D(χ, 1/u) = W u^(1/2 + Tr p/n) F_{D⁻¹}(ψ, u)` for every presentation at its conductor over every number field. §6.11 gives `|W| = 1`, and §6.9 identifies `W` with the root number. The Checks of §6.8 give the twisted theta series of the odd character mod `4∞` as `2 Σ_{m≥1} χ₄(m) m e^(−πym²)`, with scale `4`.

Take `K = ℚ` and the series at that scale, `G(y) = Σ_{n≥1} χ₄(n) n e^(−πn²y/4)`. Then `G(1/u) = u^(3/2) G(u)`: both sides are `0.32550525` at `u = 0.7` and `0.58796608` at `u = 2`. With `y = 4t²` this is `θ_χ₄(1/(4t)) = θ_χ₄(t)`, which is 4.4 (c) with `ε(χ₄) = 1`. This is not new in this pull request: §6.8 on `main` already had the law with `W(χ)`.

The smallest repair would be a clause in 4.4 (c) naming LFunctions §6.8 `heckeMellinTotal_inv` (with §6.11) as the general form for both parities. It would say what keeps it from serving 3.2 (a) directly: LFunctions states no identification, at `K = ℚ`, of the total kernel of a Dirichlet character's presentation with `θ_χ` of 3.1. The only one it gives is the Check for `χ₄`. This belongs in a separate pull request.

## Previous findings

- The previous review had no finding. Its format notes N01–N04 and its question on Jutila and Heath-Brown concern text this pull request does not touch; they stand as written there and are not repeated.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed line: LFunctions §§5.5, 6.13 give Mellin on `Re s > 1` | LFunctions README at head and at `0a7d567` | head §5.5: `exists_mellin_completedHeckeLFunction`; §6.13: `unitaryCompletion_eq_mellin`, `unitaryPartialCompletion_eq_mellin`; base: same in §5.4, §6.8 | agrees |
| Normalisation, 3.2 (b) against §5.5 card | `χ₄`, `s = 2` | `Γ_1(2)L(2,χ₄) = G/(4π) = 0.0728902`; card `4^{s/2}Γ_ℝ(3)L = 0.583122`; ratio `2·4^{s/2} = 8` | different normalisations, sentence claims none |
| 3.2 (b)/(d) Mellin = `Γ_j L` | `χ₄` (j=1), `χ₅` (j=0); `s = 2, 0.8, 0.5` | `χ₄`: `0.0728902260`, `0.1418096913`, `0.1733673117` both sides; `χ₅`: `0.1123970357`, `0.2496347163`, `0.3155623122/…123` | holds, also on `0 < s ≤ 1` |
| 3.2 (a) | `χ₄`, `χ₅`, `t = 0.3` | `|θ(1/(qt))| = |θ(t)|`: `0.0858508338`; `0.1990317261` | holds |
| 3.2 (c) | `χ₄`, `χ₅` | full integral vs twice tail from `q^{−1/2}`: `0.1733673117 = 0.1733673117`; `0.3155623122 = 0.3155623122` | holds |
| 3.2 (e) | `j = 1`, `s = 0.8` | `Γ_1(0.8) = 0.190704944588 = Γ_ℝ(1.8)/2` | holds |
| 4.4 (c), root number | quartic odd `χ` mod 5, `χ(2) = i`, `t = 0.3` | `ε = 0.850651 + 0.525731i`; `θ_χ(1/(5t)) = 0.134733 + 0.004081i = εθ_χ̄(t)`; `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i` | holds; conjugate convention excluded |
| HalfIntegralWeightModularForms §4.1, even case (cited in the changed sentence) | `ψ = χ₅`, `t = 1`, `z = iy` | Fricke law rescales to `θ_χ₅(1/(5u)) = θ_χ₅(u)`, `g(χ₅) = √5`; both `0.1990317261` at `u = 0.3` | agrees with 4.4 (c) |
| C01: LFunctions §6.8 kernel law at `K = ℚ` | `χ₄`, `G(y) = Σχ₄(n)n e^{−πn²y/4}` | `G(1/u) = u^{3/2}G(u)`: `0.3255052532` at `u = 0.7`, `0.5879660810` at `u = 2`; so `W = 1` | gives 4.4 (c) for odd `χ₄` |

- Cross-roadmap citations resolved: LFunctions §§5.5, 5.4, 6.8, 6.9, 6.11, 6.13, 8.1 at this head and §§5.4, 6.8 at `0a7d567`; HalfIntegralWeightModularForms §4.1 on `main` (Fricke identity for primitive even characters only); LFunctions §§5.5, 6.13, same content, at the heads of the seven open pull requests stacked on this one. Both roadmaps are on `main`. The other open revision of this roadmap (#3533) keeps `main`'s wording of the line, so the two merge cleanly; no id this README cites is dropped by an open pull request, and this one drops none.
- Description against the head: "the Mellin representation is cited at LFunctions §§5.5, 6.13" agrees; no layer, heading, supplier or Lean declaration of this folder changes.
- Library declarations: none newly cited; `Suggested.lean` unchanged. The six elaborated signatures were compared with the README statements: no section binder lost.
- Source locators: none in the changed passage. 3.2's Origin cites Davenport (no locator) and Montgomery–Vaughan ch. 10; neither can be read legally.
- Dependency check: `depcheck: 51 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean`, six `declaration uses sorry` warnings at lines 40, 50, 60, 72, 86, 97, nothing else.
- Record: 4 layers at the merge base, all kept with their ids and titles. No heading or Lean declaration is removed, added or restated. Nothing outside the pull request's named folders is changed.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes and RiemannHypothesisStatementsAndConsequences. None of them states the theta transformation or the Mellin representation of `θ_χ`. Their Mellin transforms are of Riesz sums. Nothing shared with the changed passage. The odd theta transformation is shared with LFunctions §6.8 (C01, untouched text).

Source independence: changed passages only. One changed passage, a citation of two supplier sections, was compared with those sections; it shares no source wording. The largest share is Montgomery–Vaughan, 11 of 17 mentions of a published source. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the README presents the roadmap as the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions. These are zero-free regions with logarithmic-derivative bounds, primes ≡ 1 in logarithmic windows, and zero density for quadratic twists after Jutila 1975 and Heath-Brown 1995. Layer 4 compares them with Montgomery–Vaughan 2007. This rests on the README.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), chapter 10: the publisher's copy is paywalled; not fetched again.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9: Springer, paywalled; not fetched again.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan has the largest share of the source mentions (11 of 17) and could not be read legally. The changed passage cites no published source.
