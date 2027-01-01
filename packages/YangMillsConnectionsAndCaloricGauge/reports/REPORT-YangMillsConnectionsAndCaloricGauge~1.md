Triage (claude) of REPORT-YangMillsConnectionsAndCaloricGauge~1 at c9d120d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/YangMillsConnectionsAndCaloricGauge/README.md`, §1.5
(Self-duality in dimension four), the paragraph "*In Tau Ceti:*" lists the declarations that already
prove the section's bullets. For the second bullet (`⋆⟨F ∧ F⟩ = |F⁺|² − |F⁻|²`, the pointwise
Bogomol'nyi inequality and its equality case) it names `LinearMap.BilinForm.wedgeDensity`,
`Orientation.wedgeDensity_eq_sub`, `Orientation.abs_wedgeDensity_le` and
`Orientation.abs_wedgeDensity_eq_iff`, with the qualifier "(the second, in a positively oriented
orthonormal frame)". The anchor is unchanged on main at `c9d120d` (lines 356–357).
`Suggested.lean` does not use any of the three theorem names (it mentions only
`LinearMap.BilinForm.wedgeDensity` in a comment), so no Lean file of the roadmap is affected.

**Checked myself.**

- *At the roadmap's Tau Ceti pin* (`cfcbe3f`, file `TauCeti/Analysis/PDE/YangMills/SelfDuality.lean`):
  `Orientation.abs_wedgeDensity_le` exists, inside the section that carries
  `[Fact (finrank ℝ E = 4)]`, an orientation `o` and `he : e.toBasis.orientation = o`; its docstring
  says "in a positive frame". So the anchor is accurate against the pin.
- *On Tau Ceti main*: the pin is an ancestor of the commit `01e8977` named by the report (GitHub
  compare: ahead by 6108, behind by 0), and the same file on main declares
  `LinearMap.BilinForm.abs_wedgeDensity_le (e : OrthonormalBasis (Fin 4) ℝ E) {B} (hB : B.IsSymm)
  (hB' : B.IsNonneg) (F) : |B.wedgeDensity e F| ≤ vectorFormInner B 2 F F`, with no orientation, no
  `Fact` and no `he`. There is no `Orientation.abs_wedgeDensity_le` on main and no alias (the only
  caller, `ContinuousMultilinearMap.abs_bilinearWedgePow_le`, uses the new name). So the name in the
  anchor is dead on Tau Ceti main and will be dead at the next pin bump.
- *The other two names* (read in the diff of TauCeti pull request 69809 and on main):
  `Orientation.wedgeDensity_eq_sub` is unchanged and still takes `he` (a positive frame);
  `Orientation.abs_wedgeDensity_eq_iff` keeps its name and the orientation `o` (needed to state `F^±`)
  but no longer takes `he`.
- *The mathematics.* The density `B.wedgeDensity e F` is defined by the frame `e` alone and
  `vectorFormInner B 2 F F` by the inner product alone; neither sees an orientation. Reversing the
  orientation negates `⋆` and exchanges `F⁺` and `F⁻` (the third bullet of §1.5). Hence, for a
  negatively oriented frame, `⋆⟨F ∧ F⟩ = |F⁻|² − |F⁺|²`: the identity of `wedgeDensity_eq_sub` does
  need the positive frame (its sign flips), while `|⋆⟨F ∧ F⟩| ≤ |F|²` and the condition
  "`F⁺ = 0` or `F⁻ = 0`" are symmetric under the exchange and hold in every orthonormal frame. This
  agrees with the new statements; the roadmap's second bullet is unaffected and still follows.

**Taken from the reporter.** Only the pointer to the pull request and commit. The pull request
shows as closed rather than merged on GitHub; that its content is on Tau Ceti main was checked in the
file on main, as above.

**Where the report is imprecise.** The parenthesis does not become wholly stale: the positive-frame
restriction remains true of `Orientation.wedgeDensity_eq_sub`. Only the inequality and its equality
case lose it.

**Timing.** The roadmap's pin predates the rename, so today the old name is the one that resolves at
the pin and the new one resolves only on Tau Ceti main. The correction belongs with (or after) a bump
of the Tau Ceti pin to a commit containing `01e8977`; applied before it, the new name would be found
nowhere in the pinned sources.

## Correction

One item, in `TauCetiRoadmap/YangMillsConnectionsAndCaloricGauge/README.md`, Layer 1, §1.5, paragraph
"*In Tau Ceti:*" (no change to `Suggested.lean`, to the bullets or to the Checks):

- Replace `Orientation.abs_wedgeDensity_le` by `LinearMap.BilinForm.abs_wedgeDensity_le`.
- Restate the qualifier so that the orientation restriction attaches only to the identity: the list
  for the second bullet should read, in substance, `LinearMap.BilinForm.wedgeDensity`,
  `Orientation.wedgeDensity_eq_sub` (the identity, in a positively oriented orthonormal frame),
  `LinearMap.BilinForm.abs_wedgeDensity_le` and `Orientation.abs_wedgeDensity_eq_iff` (the inequality
  and its equality case, in an orthonormal frame of either orientation) — together the second bullet.
- Make the change together with a Tau Ceti pin that contains the rename (see Timing).
