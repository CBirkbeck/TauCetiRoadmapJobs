# Review of TemperleyLieb (pull request #10410 at b709440)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `48c660c`. I recomputed the one statement the diff changes (the uniqueness of TLCat.lift in §3.1a, with and without additivity, on the `𝔽₂` instance the description gives), opened Mathlib's `Functor.Linear` at the pin, read the passages of this README and of the consumers that use §3.1a, checked the fingerprint record and the description against the head, and ran the dependency check, the section check and the elaboration. Accepted: no finding, no small correction, one format note, and nothing is left for a human to decide.

## N01 — §3.1a states that linearity does not imply additivity over `𝔽₂` without the instance that shows it

The sentence added at line 546 of `TauCetiRoadmap/TemperleyLieb/README.md` is true, but the reader has to find the instance. A negative-control Check would record it: over `𝔽₂` with `δ = 0`, `V = 𝔽₂²` with `η = e₁⊗e₂ + e₂⊗e₁` and `E` its lift, the functor `f ↦ E f ⊗ E f` is strong monoidal and commutes with scalars (`r² = r`), yet sends `𝟙 + e₁` on two strands to `F(𝟙) + F(e₁) + 𝟙 ⊗ E e₁ + E e₁ ⊗ 𝟙`, whose last two terms do not cancel.

## Previous review

- The previous report on this folder (for another pull request) was an acceptance with no finding, small correction or format note: nothing to repair.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §3.1a: `Functor.Linear` over `𝔽₂` does not imply additivity | `R = 𝔽₂`, `δ = 0`, `V = 𝔽₂²`, `η = e₁⊗e₂ + e₂⊗e₁`, `F f = E f ⊗ E f` | snake: `(ε⊗1)(1⊗η)e₁ = e₁`; loop `ε(η) = 1 + 1 = 0`; `F(r f) = r² F f = r F f`; `F(𝟙 + e₁) − F𝟙 − Fe₁` sends `e₁⊗e₁⊗e₁⊗e₂` to `e₁⊗e₁⊗η ≠ 0` | sound | none |
| §3.1a: TLCat.lift_unique without `[G.Additive]` (the base's form) | same `F`, with `V' = F(of 1)`, transported pairing, `e = 𝟙` | loop of `V'` is `0·0 = 0 = δ`; hypotheses hold; `F ≅ lift` would make `F` additive; it is not | false at the base, as the change says | hypothesis added by the change |
| §3.1a: TLCat.lift_unique with `[G.Monoidal] [G.Additive] [G.Linear R]` | general `G`; `R = 0`; `δ = 0` | each Hom is free on matchings; a matching is a composite of tensors of `𝟙`, cup, cap, fixed by `he`; additive and scalar-commuting maps agree on a basis, so everywhere; `R = 0`: all Homs zero | sound | none |
| §3.1a: the `Additive` instance of TLCat.lift | lift as the linear extension from the matching basis | `map (f + g) = map f + map g` by linearity of the basis extension; the pin's `liftDiag` on TLCat carries the same instance | sound | none |
| §3.1a: `δ • 𝟙 (𝟙_ C)` acts on `V` as `δ • 𝟙 V`, needing `MonoidalPreadditive`, `MonoidalLinear` (untouched, re-wrapped) | `C = Mod_R` | `(δ • 𝟙_𝟙) ⊗ 𝟙_V = δ • 𝟙_V` under the unitor | sound | none |

- Library declarations opened at the pin: `CategoryTheory.Functor.Linear` (Mathlib/CategoryTheory/Linear/LinearFunctor.lean): one field, `map_smul`, no additivity and no `Additive` argument, as the change says; Tau Ceti's `liftDiag` with its `Additive` and `Linear R` instances (TauCeti/Algebra/TemperleyLieb/Category.lean). The pinned Tau Ceti has no `TLCat.lift` into a general target.
- Passages affected by the change, read: this README's uses of §3.1a (§§3.6, 8.1, 8.3–8.6: each applies TLCat.lift, none applies the uniqueness to a functor not known additive); SpidersAndWebs §§2.3 Check and 4.3 on main apply TLCat.lift_unique to equivalences and composites of lifts with additive functors, so the added hypothesis is available there.
- Supplier citations of the changed section: its *Needs:* line names §§2.6, 3.1, Tau Ceti and Mathlib only; no other roadmap is cited, so no citation table is owed.
- Merge-base comparison: no layer, heading or Lean declaration removed, retitled or added; `Suggested.lean` unchanged. The only file outside the folder is the pull request's own fingerprint record.
- Fingerprint record: one entry, §3.1a `strengthened`, read as written; the section now also asks for the `Additive` instance, so the kind is right.
- Description against the head: the title and the `𝔽₂` instance match the diff; the seeded sample has no target inside the changed passage, which carries no source locator.
- Automatic checks: all passed. `depcheck: 158 roadmaps, 1088 edges, 0 problem(s)`; `sections: 0 finding(s) against 48c660cd03f8`. Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read TemperleyLiebOperatorAlgebras, QuantumGroupsAtRootsOfUnity, SpidersAndWebs; nothing shared (TemperleyLieb §3.1a owns TLCat.lift and its uniqueness; SpidersAndWebs, QuantumGroups and NonsymmetricTannakaReconstruction cite it). The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 1 passage (§3.1a's sentence on additivity) compared with 0 sources, since it rests on the pinned Mathlib and no source; largest share chen-tl-categories; no layer added, removed or reordered, so the arrangement was not compared.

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
