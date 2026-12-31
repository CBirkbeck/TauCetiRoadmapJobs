Triage (claude) of REPORT-BanachSpaceTheory~1 at 0c7c5a9
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/BanachSpaceTheory/README.md` §6.2 (layer B6), third
paragraph: "for compact Hausdorff `K, L` and a bounded bilinear `B : C(K) × C(L) → 𝕜`, there are
probability measures `μ, ν` with `|B(f, g)| ≤ κ_𝕜 ‖B‖ ‖f‖_{L²(μ)} ‖g‖_{L²(ν)}`" (cited to
Albiac–Kalton 8.1.3). The quantification is over all compact Hausdorff `K, L`, with no
nonemptiness hypothesis in the sentence, in the paragraph, or in §6.2.

**No convention excludes the empty space.** I searched the README for "nonempty", "non-empty" and
"empty". No convention makes compact spaces nonempty. On the contrary, the roadmap treats empty
spaces as in scope and says so where it matters: §5 on the dual of `C(K)` says "Include empty and
already compact `X`", and the extreme-point statement begins "For nonempty `K`, … handle empty
spaces separately". In Lean, `CompactSpace K` does not imply `Nonempty K`, and the pinned
statements of `TauCetiRoadmap/BanachSpaceTheory/Suggested.lean` over compact spaces
(`banach_stone`, `hasDunfordPettisProperty_continuousMap`, `exists_unique_vectorMeasure_regular`)
carry no `Nonempty` instance. So the sentence, read as the roadmap reads its other statements,
covers empty `K` and empty `L`.

**The counterexample, checked by hand.** Let `K = ∅` (compact Hausdorff) and `L` any compact
Hausdorff space. Then `C(K)` is the zero space, and `B = 0` is a bounded bilinear form on
`C(K) × C(L)` with `‖B‖ = 0`. A probability measure `μ` on `K` must have `μ(K) = 1`, but the only
measure on the empty space is `0`, with `μ(∅) = 0`. So no `μ` exists, and the existential
conclusion fails although the inequality itself would hold trivially. The same holds with `L = ∅`
and `K` arbitrary. The statement is therefore false as written exactly when `K` or `L` is empty.

**Nonemptiness is the only missing hypothesis.** For nonempty `K` and `L` the statement is the
classical measure form (Dirac measures exist, so the set of probability measures is a nonempty
weak-* compact convex set, which is what the separation argument needs). The other statements of
§6.2 are unaffected: the finite-family compact-space form is an inequality with no existential
(for empty `K` the left side is `0`), and `π₂(T) ≤ κ_𝕜 ‖T‖` for `T : C(K) → L¹(μ)` holds
trivially for `T = 0`.

**Not checked.** `Suggested.lean` does not pin the measure form (its B6 statements are
`cotype2_summing_bound` and `summingENorm_one_le_of_lp_one`), so no Lean statement there is
affected. I did not read the reporter's merged declarations in the linked pull request, nor the
wording of Albiac–Kalton 8.1.3; the verdict rests on the counterexample above, not on either.
From the reporter I take only the location of the sentence, and that the declarations they
merged assume `[Nonempty K] [Nonempty L]`.

## Correction

Layer B6, §6.2 of `TauCetiRoadmap/BanachSpaceTheory/README.md`, the measure-form sentence
(third paragraph, beginning "From it derive the measure form by the Hahn–Banach separation
argument"): restate it for **nonempty** compact Hausdorff `K, L`:

> for nonempty compact Hausdorff `K, L` and a bounded bilinear `B : C(K) × C(L) → 𝕜`, there are
> probability measures `μ` on `K` and `ν` on `L` with
> `|B(f, g)| ≤ κ_𝕜 ‖B‖ ‖f‖_{L²(μ)} ‖g‖_{L²(ν)}` (Albiac–Kalton, 8.1.3)

It would fit the roadmap's practice elsewhere to add a line to the **Checks** of §6.2 recording
why the hypothesis is needed: if `K` or `L` is empty then `B = 0`, the inequality is trivial, and
no probability measure exists on the empty space.

Nothing else changes: the matrix inequality, the finite-family compact-space form, the `π₂`
bound for `T : C(K) → L¹(μ)`, Grothendieck's theorem and `Suggested.lean` stand as written.
`TauCetiRoadmap/BanachSpaceTheory/STATUS.md` lists the measure form as the remaining item of B6;
its wording names no spaces and needs no correction, though its status may now be out of date
given the reporter's merged commit.
