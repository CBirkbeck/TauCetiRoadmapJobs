# Review of ArithmeticTensorProductFormula (pull request #7719 at d367250)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test remains unmet for the Hilbert-space uniqueness headline, README §11.5(7) and Suggested.lean `measure_eq_of_integral_hinge_eq`. Its cited formal theorem determines only the Bose measure on Site. No refereed source for the broader statement was found in searches for hinge-integral and stop-loss uniqueness on Hilbert spaces. Decision 1 covers the OpenAI development's statements, but coverage of this additional headline is not established.

The field is mathematics: tensor geometry, convex geometry and measure theory. The two headline sources are OpenAI's OAI26RHE, a December 2026 repository preprint, and OAI26lib, the accompanying openai/math Lean repository, not refereed venues. The manuscript identifies OpenAI as author; neither source's named author or owner matches CBirkbeck. Their tensor programme serves elliptic L-function zeros, rank equality and Tate–Shafarevich finiteness. Decision 1 meets the publication and fit tests for the results those developments carry.

The exception does not establish coverage of every added theorem. In OAI26lib, HeckeWeil/Prism/Root/Unique.lean at 25d68c0, `unique` quantifies over `Measure Site` and concludes equality with `bose 0` (extraction lines 188–192). README §11.5(7) instead compares arbitrary s-finite measures on every separable real Hilbert space; its locator explicitly describes only the Site result. Its proof sketch does not establish publication or formalisation of that generalisation. The earlier review's scope conclusion did not resolve this distinction.

The lowest rung is close to the pins: Mathlib's `ProbabilityTheory.stdGaussian` and Tau Ceti's `intrinsicVolume` provide its starting objects.

## For the human reviewers

- Does the roadmap belong in scope with the additional Hilbert-space uniqueness headline in §11.5(7), beyond the Site/Bose theorem covered by decision 1, without an identified refereed source for that generalisation?
