# FIX-RT-LengthSpacesAndPointedLimitsDictionary~2

This round repairs red-team round 2, passes a and b. Both passes accepted the roadmap with no
finding (P1 or P2). Pass a raised one small correction and one format note. Pass b raised one small
correction and two format notes. Pass a's N01 and pass b's C01 concern the same sentence, so they
are settled together below. All five items are applied, none is disputed and none is marked not
actionable. Only `packages/LengthSpacesAndPointedLimitsDictionary/README.md` changed.

## RT-LengthSpacesAndPointedLimitsDictionary~2a/C01 (small correction) — applied

Verified: lengths bound distances from above. 3.2 route: "has cone speed …, which bounds the cone
distance from below" → "has speed … for the warped metric, which is also its metric speed in `C(Z)`,
so its length is at least the cone distance of its endpoints and the Riemannian distance is at least
the cone distance".

## RT-LengthSpacesAndPointedLimitsDictionary~2a/N01, RT-LengthSpacesAndPointedLimitsDictionary~2b/C01 (small correction) — applied

1.3, first Check: "Properness cannot be dropped, and already completeness fails without it: the
constant sequence …" → "Properness cannot be dropped: without it a limit need not even be complete,
since the constant sequence `(ℝ, 0)` converges both to `(ℝ, 0)` and to `(ℚ, 0)` …", which claims
only what the example shows.

## RT-LengthSpacesAndPointedLimitsDictionary~2b/N01 (format note) — applied

5.1: the family of vector fields is now `𝒳`, the letter `Suggested.lean` already uses
(`iteratedBrackets I 𝒳 j`, `IsBracketGenerating I 𝒳`, `Lie^s_q(𝒳)`, `Lie_q(𝒳)`, `C^∞(M)`-combinations
of `𝒳`). `F` is now only the model fibre of 5.2. A grep of the README found no other use of `F` for
the family: 5.3, 5.4 and the Dependencies never name it.

## RT-LengthSpacesAndPointedLimitsDictionary~2b/N02 (format note) — applied

Conventions, "Limits along filters": after "uses the filter of right neighbourhoods of `0`" the
bullet now adds "; for rescalings indexed by the scale factor `c = t⁻¹` (next bullet) this is the same
limit, along the filter of `c → ∞` on the positive reals". This agrees with the "Rescaling" bullet,
2.2 and `isTangentCone_unique_of_tendsto` (`comap Subtype.val atTop`).

## Checks

- **Elaboration.** I ran `lake env lean packages/LengthSpacesAndPointedLimitsDictionary/Suggested.lean`
  from the content checkout. It finished in 5.3 s with 10 `declaration uses 'sorry'` warnings (lines
  101, 113, 144, 150, 192, 221, 252, 263, 338, 347) and no errors. The file itself is unchanged.
- **Signatures.** I made one scratch copy of the file with `#check @…` for all 27 declarations and
  elaborated it once: 0 errors. Each elaborated type matches its README statement. The renamed letter
  in 5.1 matches the binder `𝒳` of `iteratedBrackets` and `IsBracketGenerating`. The four
  declarations that `signatures.md` lists as possibly missing a section binder lost none: their
  `(x : M) → TopologicalSpace (U x)`, `AddCommGroup (U x)` and `Module ℝ (U x)` instances appear as
  anonymous binders, and `ccEDist_pos` and `rashevskii_chow` keep every hypothesis the README states.
  Nothing changed.
- **Dependency check** (the brief's command), output:

      depcheck: 24 roadmaps, 100 edges, 0 problem(s)

  It has no UPWARD and no CYCLE line, and its count is the one both reviews report for the unedited
  head.
- **Citations.** `roadmaps resolve` on the edited README found no cross-roadmap citation and no Lean
  name that does not resolve. The tool notes that it did not check Lean names outside
  TauCetiRoadmap. The changed text adds no Mathlib or Tau Ceti name.
- **Scratch gate.** I put the unedited package (README, `Suggested.lean`, `metadata.toml` at `HEAD`)
  as the base and the edited one as the head in a scratch repository, then ran `gate … --base HEAD~1`.
  Every count was 0, including `statement-hygiene`, `readme-ids-missing`, `depcheck` and `gaps`, and
  the result was `OK`.
- Every changed line is at most 100 characters.
- There is no supplier addition: `additions.json` stays `{"additions": []}`, and `design/plan.json`,
  `sources.toml` and `metadata.toml` are unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 smooth comparison, lower bound | metric speed of `t ↦ [r(t), z(t)]` from `d² = (r − s)² + 2rs(1 − cos min(π, d_Z))`; `Z = S¹` (cone `ℝ²`, warped manifold `ℝ² ∖ {0}`); `[1, 0]` and `[2, 0]`; `[1, 0]` and `[1, π/2]`; `[1, 0]` and `[1, π]` | `2rs(1 − cos(h|z′|)) ≈ h²r²|z′|²`, so the speed is `√(r′² + r²|z′|²)`; a curve of length `10` against cone distance `1`, so `length ≥ distance` holds and `length ≤ distance` fails; `√2` attained by the chord, which avoids `0`; cone distance `2`, Riemannian infimum `2` approached by curves near `0` and not attained | lower bound `d_Riem ≥ d_cone` true; the upper-bound clauses are unchanged and consistent | wording |
| 1.3 Check (properness) | constant `(ℝ, 0)` with limits `(ℝ, 0)` and `(ℚ, 0)` | map `B̄(0, R) → ℚ` sending `x` to a rational within `ε/2`: distortion `≤ ε`, and the image is `ε/2`-dense in `B̄_ℚ(0, R − ε)`; `ℚ` is incomplete and countable, so it is not isometric to `ℝ` | the Check now claims only what the example shows | wording |
| Conventions, filters | `t_n = 1/n`; the right neighbourhoods `(0, δ)` of `0` | `c_n = n → ∞`; `(0, δ)` maps under `t ↦ t⁻¹` onto `(δ⁻¹, ∞)`, a basis of `c → ∞` on `{c > 0}`, which is the Lean filter `comap Subtype.val atTop` | same limit | clause added |
| 5.1 notation | Heisenberg `X₁, X₂` with `𝒳 = {X₁, X₂}`; `∂_x, x^k∂_y` | `[X₁, X₂] = ∂_z ∈ iteratedBrackets I 𝒳 1`; `k!·∂_y` at length `k + 1`; the binders of the two Lean definitions are `𝒳` | the meaning is unchanged | letter |

The Checks of 1.3, 3.2 and 5.1 that use the changed objects still read as before. The second Check
of 1.3 (base points) and the 3.2 Check `Z = {a, b}` do not use the changed sentences. "5.1, Check 4",
cited from 5.3 and 5.4, is still ABB Exercise 3.38.

## Ownership

This round adds no construction and no citation, so no ownership question arises.

## For the maintainer

- No Lean name changed and no other roadmap is affected. `Suggested.lean`, `sources.toml`,
  `metadata.toml`, `additions.json` and `design/plan.json` are untouched.
- The source issues the reviews record (gms-convergence, Proposition 3.28, item (B4) and the proof of
  (A) ⇒ (B)) concern a source, not this roadmap. Its 1.6 already integrates over balls.
- This round settles none of the "For the human reviewers" items: the scope, the licence of the ABB
  draft, and the uncertified BBI and Bridson–Haefliger texts.
