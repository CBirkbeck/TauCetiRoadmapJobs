# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #4687 at b7dd0db)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `0a7d567`. Accepted, with no finding and no format note. The one changed line, the citation of LFunctions §§5.5, 6.13 for the Mellin representation on `Re s > 1` in the remark after 3.2 (e), was resolved against LFunctions as this head leaves it (its text changed since the last review; both sections still state the representation on `Re s > 1`) and at the heads of the open revisions; the identities of 3.2 and 4.4 (c) that the sentence is compared with were recomputed; the description agrees with the head. One small correction concerns text this pull request does not touch; the human reviewers are told only that the main published source could not be read.

## C01 — Untouched text: 4.4 (c) says the odd theta transformation "is stated here", while LFunctions §6.8 states it as the kernel law over ℚ

A reader of 4.4 (c) (`README.md`, line 819) and of the remark after 3.2 (e) (lines 439–441) would conclude that no roadmap states the theta transformation for odd characters. LFunctions §6.8, `heckeMellinTotal_inv`, gives for every presentation at its conductor, over every number field, a unique constant `W` in the kernel law of the total kernel under `u ↦ 1/u`; §6.11 gives `|W| = 1` and §6.9 identifies `W` with the root number. The Checks of §6.8 give the series of the odd character mod `4∞` as `2 Σ_{m≥1} χ₄(m) m e^(−πym²)` with scale `4`. At `K = ℚ` and that scale, with `y = 4t²`, the law is `θ_χ₄(1/(4t)) = θ_χ₄(t)`, which is 4.4 (c) with `ε(χ₄) = 1`: both sides are `0.0858508338` at `t = 0.3` and `0.1256309965` at `t = 0.7`.

The sentence the pull request changed is true as it stands (the sections it names, §§5.5 and 6.13, hold only the Mellin representation). The smallest repair, for a separate pull request, would be a clause in 4.4 (c) naming LFunctions §6.8 `heckeMellinTotal_inv` (with §6.11) as the general form for both parities, and saying what keeps it from serving 3.2 (a) directly: LFunctions states no identification, at `K = ℚ`, of the total kernel of a Dirichlet character's presentation with `θ_χ` of 3.1 beyond the Check for `χ₄`.

## Previous findings

- The previous review (at `35b48f9`) had no finding. Its small correction is C01 above, restated because the folder's text is unchanged since; it concerns untouched text. Its remark that the description agrees with the head still holds at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed line: LFunctions §§5.5, 6.13 give the Mellin representation on `Re s > 1` | LFunctions README at this head and at `0a7d567` | head §5.5 `exists_mellin_completedHeckeLFunction` ("on `Re s > 1`"); §6.13 `unitaryCompletion_eq_mellin` ("For `Re s > 1`"); base: §5.4 and §6.8 hold them | resolves |
| "they do not give … (b) on `0 < Re s ≤ 1`" | §5.5, §6.13 at head | both stated for `Re s > 1` only; §6.13's continuation is of the canonical completion, not an absolutely convergent integral on `Re s > 0` | true |
| 3.2 (b)/(d): `∫θ_χ(u)u^{s−1/2}du/u = Γ_j(s)L(s,χ)` | `χ₄` (`j = 1`); `s = 2, 0.8, 0.5` | `0.0728902260`, `0.1418096913`, `0.1733673117` on both sides | holds, also on `0 < s ≤ 1` |
| 3.2 (a) and 4.4 (c) | `χ₄`, `t = 0.3, 0.7` | `θ(1/(4t)) = θ(t)`: `0.0858508338`; `0.1256309965` (so `ε(χ₄) = 1`) | holds |
| 3.2 (e) | `j = 1`, `s = 2` | `Γ_1(2) = 1/(4π) = 0.0795775 = Γ_ℝ(3)/2`; times Catalan `0.9159656` gives `0.0728902` | holds |
| Normalisation, 3.2 (b) against §5.5 | `χ₄` | §5.5 witness is `2t^{Tr p/n}(F(t²) − a₀)` against `t^s dt/t`; 3.2 uses `u^{s−1/2}du/u`; the sentence claims no common normalisation | no conflict |
| HalfIntegralWeightModularForms §4.1 (cited in the changed sentence) | README on `main` | Fricke identity stated "for primitive even `ψ`" with `g(ψ)` | agrees with the sentence |
| C01: LFunctions §6.8 at `K = ℚ` | `χ₄`, scale `4`, `y = 4t²` | kernel law becomes `θ_χ₄(1/(4t)) = θ_χ₄(t)`; values as in the row above | gives 4.4 (c) for odd `χ₄` |

- Cross-roadmap citations resolved: LFunctions §§5.4, 5.5, 6.8, 6.9, 6.11, 6.13 at this head, §§5.4, 6.8 at `0a7d567` and on `main`; the same §§5.5, 6.13 with the same two theorems at the heads of the eight open pull requests that carry this change; HalfIntegralWeightModularForms §4.1 on `main`. The other open revision of this roadmap (#3533) keeps `main`'s wording of the line and merges cleanly with this head; the three open pull requests that conflict with this one conflict in LFunctions and ModularCurves, not in this folder. No id this README cites is dropped by an open pull request, and this one drops none.
- Description against the head: "the Mellin representation is cited at LFunctions §§5.5, 6.13" agrees; no layer, heading, supplier or Lean declaration of this folder changes; the family index files are unchanged; nothing outside the folders the pull request names is changed.
- Library declarations: none newly cited; `Suggested.lean` unchanged. The six elaborated signatures were compared with their README statements: no section binder lost.
- Source locators: none in the changed passage. 3.2's Origin names Davenport and Montgomery–Vaughan ch. 10 (see Not verifiable).
- Dependency check: `depcheck: 45 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings (lines 40, 50, 60, 72, 86, 97), nothing else; single `import Mathlib`, no `set_option`.
- Record: the 4 layers of the README at the merge base are kept with their ids and titles; no heading or item removed.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences; nothing shared with the changed passage (their Mellin transforms are of Riesz sums and ramps, none states the theta series of a Dirichlet character). The odd theta transformation is shared with LFunctions §6.8, owner LFunctions (C01, untouched text).

Source independence: changed passages only; 1 passage (a citation of two supplier sections) compared with 2 supplier sections, none shared; largest share Montgomery–Vaughan, 11 of 17 mentions of a published source, text not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the README presents the roadmap as the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions: zero-free regions with logarithmic-derivative bounds, primes ≡ 1 in logarithmic windows, zero density for quadratic twists after Jutila 1975 and Heath-Brown 1995, compared in Layer 4 with Montgomery–Vaughan 2007. Rests on the README.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), chapter 10 (Origin of 3.2): paywalled at the publisher; no legal copy read.
- Davenport, *Multiplicative Number Theory* (Origin of 3.2, cited without a locator): paywalled at the publisher; no legal copy read.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan has the largest share of the README's source mentions (11 of 17) and could not be read legally; the changed passage cites no published source.
