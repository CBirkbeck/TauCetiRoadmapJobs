# Review of TemperleyLieb (pull request #10410 at 109f617)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines added since `b709440`: one negative-control Check in §3.1a, the instance the previous review's format note suggested. I recomputed it (the self-duality on `𝔽₂²`, its loop value, the scalar law and the failure of additivity of the tensor-square functor, and that the hypotheses of TLCat.lift_unique hold for it), and reran the dependency check, the section check and the elaboration. Accepted: no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report had no finding (no R-numbered remark) to account for. Its one format note, N01 (the `𝔽₂` instance behind "does not imply it" was not recorded), is answered: §3.1a now ends with a Check giving that instance, at lines 572–578 of `TauCetiRoadmap/TemperleyLieb/README.md`.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §3.1a Check: `V = 𝔽₂²`, `η = e₁⊗e₂ + e₂⊗e₁`, dual `ε`, is a self-duality with loop `δ = 0` | both zigzags on `e₁`, `e₂`; the loop | `(ε⊗1)(1⊗η)e₁ = 0·e₂ + 1·e₁ = e₁`; `(1⊗ε)(η⊗1)e₁ = e₁`; same for `e₂`; `ε(η) = 1 + 1 = 0` | sound | none |
| §3.1a Check: `F f = E f ⊗ E f` is strong monoidal and commutes with scalars | `r ∈ {0, 1}`; tensorator by the middle swap of `Vect` | `F(r f) = r²·F f`, and `0² = 0`, `1² = 1`; tensor square is monoidal on a symmetric category | sound | none |
| §3.1a Check: `F` is not additive on `𝟙 + e₁` (two strands) | `E e₁ = η∘ε`; vector `(e₁⊗e₁)⊗(e₁⊗e₂)` | `F(𝟙+e₁) − F𝟙 − Fe₁ = 𝟙⊗ηε + ηε⊗𝟙`; value `e₁⊗e₁⊗η + ε(e₁⊗e₁)(…) = e₁⊗e₁⊗η ≠ 0` | sound | none |
| §3.1a Check: TLCat.lift_unique without `[G.Additive]` fails for `G = F` | `V' = F(of 1) = V⊗V`, transported pairing, `e = 𝟙` | loop of `V'`: `ε(η)·ε(η) = 0 = δ`; hypotheses hold; conclusion `F ≅ lift` would make `F` additive (the lift is); it is not | false without the hypothesis, as the Check says | none |

The rows for untouched statements stand as in the previous review, of `b709440`.

- Library declaration opened at the pin: `CategoryTheory.Functor.Linear` (Mathlib/CategoryTheory/Linear/LinearFunctor.lean) has the single field `map_smul` and no additivity; the linear-map packaging there takes `[F.Additive]` separately.
- Changed passage: one Check, no statement, no source locator, no supplier citation and no Lean declaration; the seeded sample has no target in it. §3.1a's *Needs:* line is unchanged and cites no other roadmap, so no citation table is owed.
- Fingerprint record: one entry, §3.1a `strengthened` against `main`; the section requires the added hypothesis and the `Additive` instance, so the kind is right. The added Check changes no requirement.
- Merge-base comparison: no layer, heading or Lean declaration removed, retitled or added; `Suggested.lean` unchanged; nothing changed outside the folder except the pull request's own fingerprint record.
- Description against the head: the title and the `𝔽₂` instance agree with §3.1a and with the Check; nothing the head contradicts.
- Automatic checks: all passed. `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; `sections: 0 finding(s) against 48c660cd03f8`. Elaboration of `TauCetiRoadmap/TemperleyLieb/Suggested.lean`: five `sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read TemperleyLiebOperatorAlgebras, QuantumGroupsAtRootsOfUnity, SpidersAndWebs; nothing shared (TemperleyLieb §3.1a owns TLCat.lift and its uniqueness; the others cite it). The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 1 passage (the Check of §3.1a) compared with 0 sources, since it is a computation resting on the pinned Mathlib and no source; largest share chen-tl-categories; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–7 state Goodman–Wenzl's tensor-ideal theorem (2003). Layer 8 gives the `n = 2` case of the `SL_n` spider comparison of Cautis–Kamnitzer–Morrison (2014) and the sign-twisted `Rep(SL₂)` of EGNO §8.27.5 (2015), used by QuantumGroupsAtRootsOfUnity §10.6. Rests on the README's references and EGNO as read.

Scope: mainstream mathematics — Temperley–Lieb categories (quantum algebra). Headline sources: Goodman–Wenzl, Comm. Math. Phys. 234 (2003); Ridout–Saint-Aubin, Adv. Theor. Math. Phys. 18 (2014); Cautis–Kamnitzer–Morrison, Math. Ann. 360 (2014), all via Crossref; EGNO, AMS Math. Surveys Monogr. 205 (2015), from the publisher's notice in the copy. The change is a correction and adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The description's clause that Tau Ceti proves the `Additive` instance of the lift in a pull request of the library: the pinned Tau Ceti has no `TLCat.lift` into a general target, and the library's pull request was not read.

## Source issues

- none

## For the human reviewers

- none
