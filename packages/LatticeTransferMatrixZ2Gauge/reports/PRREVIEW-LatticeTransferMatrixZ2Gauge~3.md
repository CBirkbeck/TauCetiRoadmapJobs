# Review of LatticeTransferMatrixZ2Gauge (pull request #5261 at d8ae0cb)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 48 lines changed since `888735d`: the new eigenvalue statement of 2.3, the definition of the open box and its two bullets, the reworded tree bound and the Gibbs-measure sentence of 2.1 were each recomputed and hold, and the new context locators into Nachtergaele–Sims and Hastings–Koma were read at the text. There are no findings; two small corrections (Layer 1 is still restricted to `Fin n` and `ℝ`; the description does not mention the new references and statements) and one format note, none blocking. Lieb–Robinson (1972) could not be read, and the scope questions of the previous review stay with the human reviewers.

## C01 — Layer 1 is still stated for `Fin n` and `ℝ` although the library objects it uses are defined for any finite index type and any `RCLike` field

`connected_bounds` and `connected_le_exp` (1.1 and 1.2) take `T : Matrix (Fin n) (Fin n) ℝ`, while `Matrix.IsHermitian.eigenvalues` and `Matrix.IsHermitian.eigenvectorBasis` (`Mathlib/Analysis/Matrix/Spectrum.lean`) are stated for `[Fintype n] [DecidableEq n] [RCLike 𝕜]`, and the eigenbasis expansion uses nothing more. A consumer whose transfer matrix is complex Hermitian, or indexed by configurations rather than `Fin n`, would have to reprove both. The form with `{n 𝕜 : Type*} [Fintype n] [DecidableEq n] [RCLike 𝕜]`, `x : n → 𝕜` and `RCLike.re (star x ⬝ᵥ ((T ^ k) *ᵥ x))` elaborates at the pin; the real `Fin n` case, which is what 2.3 uses, is then an instance.

## C02 — The description names two references and no eigenvalue statement, and the head has five references and two new statements

The description says "References: Wegner (1971), Osterwalder–Seiler (1978)". The head also cites Lieb–Robinson (1972), Nachtergaele–Sims (2006) and Hastings–Koma (2006), as context for Layer 1, and `Suggested.lean` now states `z2Transfer_isHermitian` and `z2Transfer_eigenvalues`, with six of the earlier declarations marked as sanity checks. Text that would be right: "References: Wegner (1971), Osterwalder–Seiler (1978); for context only, Lieb–Robinson (1972), Nachtergaele–Sims (2006), Hastings–Koma (2006)", and in the Layer 2 line "the eigenvalues of `z2Transfer` (`z2Transfer_eigenvalues`), which place it in the setting of `connected_le_exp`".

## N01 — In 2.4 the letter `R` is both a set of plaquettes and a side of the rectangle

The tree bound (line 65) is stated "for a set `R` of plaquettes" with `(1 + a) ^ |R|`, and two lines below `R ≤ A` is the side of the flat `R × T` rectangle. Another letter for the set of roots would do.

## Previous findings

- none: the previous report, of `888735d`, had no finding (no R-numbered remark). Its small corrections and format notes at this head:
- C01 (earlier) — repaired: "under the counting measure on configurations the plaquette variables are independent and uniform, so under the Gibbs weight `z2Weight` they are independent with mean sign `tanh β`".
- C02 (earlier) — repaired: "Under the surjectivity of §2.1".
- C03 (earlier) — not repaired: 1.1 and 1.2 still take `T : Matrix (Fin n) (Fin n) ℝ`; written again as C01 above.
- C04 (earlier) — repaired: the six declarations are marked "(sanity check)" and listed as Checks of 2.3; the comparison is stated as `z2Transfer_eigenvalues`.
- C05 (earlier) — repaired: 2.4 defines the links, plaquettes and incidence of the box, what "open" means, and the rectangle as the `R T` unit squares of `[0, R] × [0, T] × {0}`.
- N01 (earlier) — repaired: the Conventions give `z2Sign` and the formula of `wilsonExpect`, as in the Lean file.
- N02 (earlier) — partly repaired: the tree bound is stated for `t'` over sets whose components meet a given set; the route still has no reference, and the text says so. Nothing further is asked.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 `z2Transfer_isHermitian` | entries | off-diagonal entries both `e^{−β}`; real matrix equal to its transpose | holds; needs `ext`, `fin_cases`, `simp` (not one tactic) | none |
| 2.3 `z2Transfer_eigenvalues` | general `β`; `β = 0`; `β < 0` | trace `2e^β = 2cosh β + 2sinh β`; det `e^{2β} − e^{−2β} = 4 cosh β sinh β`; `β=0`: `{2, 0}`; `2cosh β ≠ 2sinh β` always, so `i0` unique | holds for every real `β` | none |
| 2.3 "satisfies the hypotheses of `connected_le_exp`" | `β > 0`, `l1 = 2 sinh β` | `hl1`: `0 < 2 sinh β`; `hgap`: `2 sinh β < 2 cosh β`; `hlow`: `0 ≤ 2 sinh β ≤ l1` for the one `j ≠ i0` | all three hold | none |
| 2.3 line "At `n = 1`" | direct | `⟨−|T|−⟩ = 4 sinh β`, `⟨+|T|+⟩ = 4 cosh β`; ratio `tanh β` | holds | none |
| Conventions: `z2Sign`, `wilsonExpect` | against the Lean bodies | `z2Sign 0 = 1`, `z2Sign 1 = −1`; quotient formula identical to the definition | agree | none |
| 2.1 sentence on the two measures | one plaquette, one link | counting: `P(u=0) = 1/2`; Gibbs: `P(u=0) = e^β/(2 cosh β)`, mean sign `(e^β − e^−β)/(e^β + e^−β) = tanh β` | true | none |
| 2.4 tree bound as reworded | `Δ = 0`, one plaquette; roots empty; general induction | `1 + t' ≤ 1 + a` as `t' ≤ a`; empty roots: `1 ≤ 1`; general: connected sum `F ≤ t'(1+a)^Δ ≤ a`, total `≤ (1+F)^|R|`; monotone in `0 ≤ t ≤ t'` | holds | N01 |
| 2.4 open box, 12 neighbours | interior plaquette; single cube `A=B=C=1` | 4 links, each in at most 4 plaquettes, distinct plaquettes share at most one link: `4·3 = 12`, attained in the interior; cube: 4 | holds, sharp | none |
| 2.4 open box, minimal area | cube with `R=T=1`; `R = 0`; general projection | cube: `S` is the bottom face (1) or the other five (5), both `≥ 1`; `R=0`: `0 ≤ |S|`; vertical plaquettes project to cancelling edge pairs, planar chain is unique, `|S| ≥ R T` | holds | none |
| Layer 1 context sentence | Nachtergaele–Sims, Hastings–Koma at the locators | Theorem 2 with (13): gap gives `e^{−μ d}` decay of the connected correlation (nondegenerate ground state); Theorem 2.8, (2.19): exponential case; Theorem A.2: Lieb–Robinson bound, exponential interactions | supports the sentence | none |

The rows of the previous review, of `888735d`, for the untouched statements (1.1, 1.2, `wilsonExpect_eq_tanh_pow`, `wilsonExpect_eq_exp`, 2.2, `wilsonExpect_le_of_minArea`) stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no changed section cites another roadmap | — | — | TightBindingAlphaModel (open) cites this roadmap's §2.1 and §2.3; both ids and the log-ratio statement of 2.3 are kept at this head |

- Source locators checked against the text: 3 (NachtergaeleSims2006 line 155 and line 176; HastingsKoma2006 lines 234–243; HastingsKoma2006 line 794), all in the arXiv v3 texts; the proof routes through a Lieb–Robinson bound read at NachtergaeleSims2006 line 323 and HastingsKoma2006 lines 408–413 and 563.
- Library declarations opened at the pin: none new; `Matrix.IsHermitian.eigenvalues` as in the previous review.
- Cross-roadmap citations resolved: 1 (TightBindingAlphaModel's `*Needs:*` on §2.1 and §2.3, at its open head).
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (14, one per theorem); no `set_option`, no sorried data.
- The two new declarations stand outside the `variable` block, so no binder can be lost; their types are as the README states them.
- One-tactic probe on the new statements: `simp` and `rfl` close neither `z2Transfer_isHermitian` nor `z2Transfer_eigenvalues`.
- Seeded sample: 2.3 is the one sampled target the change touches (rows above); 1.1, 1.2, 2.1, 2.2 and 2.4's abstract bound are unchanged.

Overlap check: read TightBindingAlphaModel and OpenTightBindingChain (open) and ConstructiveFieldTheoryPhi4 (main); `stringTension` is owned here and cited by TightBindingAlphaModel; nothing else shared.

Source independence: changed passages only; 1 passage (the context sentence of Layer 1) compared with 2 sources, none shared; largest share HastingsKoma2006, 2 of the README's 4 locators; arrangement not compared again (no layer added, removed or reordered). LiebRobinson1972, Wegner1971 and OsterwalderSeiler1978 unread.

Research link: Layer 1 is the finite transfer-matrix analogue of exponential clustering from a spectral gap (Nachtergaele–Sims 2006, Theorem 2; Hastings–Koma 2006, Theorem 2.8), both read; Layer 2 is the finite Z₂ case of the strong-coupling area law (Wegner 1971; Osterwalder–Seiler 1978), on the README's own description.

## Not verifiable

- Lieb–Robinson (1972), §3, p. 253: the publisher is paywalled and the open archive refused the request for the text; cited for context only.
- Whether the published numbering of Nachtergaele–Sims and of Hastings–Koma agrees with the arXiv versions read (v3 of each).
- Wegner (1971) and Osterwalder–Seiler (1978): as in the previous review, no legal copy; cited for the model only, without a locator.
- The description's sentence that a Tau Ceti pull request implements Layer 1: not read; the pinned Tau Ceti has no such declarations.
- Ownership against open pull requests was checked through the search of all open heads.

## Source issues

- none

## For the human reviewers

- **Scope.** No target carries a source locator: the README says the two gauge papers are "cited for the model only" (`TauCetiRoadmap/LatticeTransferMatrixZ2Gauge/README.md` line 33) and the three new ones "for context only" (line 18). The statements were rederived in review.
- **Scope.** The only named consumer, TightBindingAlphaModel (an open pull request), describes its combined framework as "new definitions and results proposed by this roadmap" (its README).
- **Scope.** The roadmap treats the gauge group Z₂ only and real matrices indexed by `Fin n`; whether a general finite or compact gauge group belongs here is a scope decision.
- **Not tested.** LiebRobinson1972, Wegner1971 and OsterwalderSeiler1978 could not be read; wording was compared only with NachtergaeleSims2006 and HastingsKoma2006.
