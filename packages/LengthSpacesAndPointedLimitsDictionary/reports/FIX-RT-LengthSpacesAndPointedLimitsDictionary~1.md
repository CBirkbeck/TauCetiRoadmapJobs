# FIX-RT-LengthSpacesAndPointedLimitsDictionary~1

Repair of red-team round 1 (passes a and b). Pass a raised one finding (F01, P2) and two small
corrections. Pass b raised three small corrections and one format note. a/F01 and b/C01 are the same
defect and are settled once below. All seven items are applied; none is disputed and none is marked
not actionable.

## RT-LengthSpacesAndPointedLimitsDictionary~1a/F01, RT-LengthSpacesAndPointedLimitsDictionary~1b/C01 (P2) — applied

Verified: the closed thickening is an infimum, so preimages lie only within `ε + δ`; pass a's
instance gives `3ε + 1/k + 1/l > 3ε`. 1.2, (a)⇒(c): an `(R + ε, ε)`-approximation, preimages within
`2ε`, distortion `≤ 5ε`, applied with `ε/6`. 1.3: `3ε` → `6/n`. Same pattern in the 1.1
restriction bullet: "within `2ε`".

## RT-LengthSpacesAndPointedLimitsDictionary~1a/C01 (small correction) — applied

Verified: BGM use "simplexwise Riemannian metric" once, in the remark before Proposition 3.5
(`bgm-degrees` line 1180–1181), and do not define it. 4.1: "(BGM, §3.3: simplexwise Riemannian
metrics on simplicial complexes)" → "These are the simplexwise Riemannian metrics of BGM, §3.3,
which names them in the remark before Proposition 3.5 without a definition; this is the roadmap's
reading of that term."

## RT-LengthSpacesAndPointedLimitsDictionary~1a/C02 (small correction) — applied

Verified: ABB's remark after Definition 3.1 (`abb-subriemannian` line 2692–2693) is general. The
clause left the `x^k∂_y` Check. A new last Check of 5.1: `∂_x`, `ψ(x)∂_y`, `ψ` vanishing exactly at
the integers `m ≥ 1` to order `m`, has step `m + 1` on `{x = m}`. Appended last, so "5.1, Check 4"
keeps its meaning.

## RT-LengthSpacesAndPointedLimitsDictionary~1b/C02 (small correction) — applied

Verified at the pin: `TauCeti.exists_isometric_ultrafilter_limit` takes `[PseudoMetricSpace A]`,
`[MetricSpace B]`, `[CompactSpace B]` and returns `U ≤ l`. The 1.3 route now chooses indices `i_n`
(possible because `l` is nontrivial). It then applies the theorem to `A = B̄(q, k)`,
`B = B̄(q′, k + 1)`, first along `atTop` and then along the previous ultrafilter, which stays the
same.

## RT-LengthSpacesAndPointedLimitsDictionary~1b/C03 (small correction) — applied

New bold label in 1.2, **The coupling of a relation** (proved here): for any relation of
distortion `≤ 2η` between metric spaces in any universes, `φ` is a metric coupling with `φ ≤ η` on
`C` (`∞` for the empty relation). GromovHausdorffProkhorov 1.4 is its case of correspondences in
`Type`. The route's "(c) gives (b)" cites it.

## RT-LengthSpacesAndPointedLimitsDictionary~1b/N01 (format note) — applied

`Suggested.lean`, Layer 5 `variable` line: removed `[∀ x, IsTopologicalAddGroup (U x)]` and
`[∀ x, ContinuousConstSMul ℝ (U x)]`. No definition used them. The two theorems carried them only
as unused instance hypotheses, so `ccEDist_pos` and `rashevskii_chow` are now slightly more general.
Their README statements never asked for them.

## Checks

- **Elaboration.** `lake env lean packages/LengthSpacesAndPointedLimitsDictionary/Suggested.lean`
  (run from the content checkout) finished in 1.8 s. It gave 10 `declaration uses 'sorry'` warnings
  (lines 101, 113, 144, 150, 192, 221, 252, 263, 338, 347) and no errors.
- **Signatures.** I made one scratch copy of the file with `#check @…` for all 27 declarations and
  elaborated it once (0 errors). I compared each elaborated type with its README statement. The only
  change is that the binders of N01 are gone from `SubRiemannianStructure.ccEDist_pos` and
  `SubRiemannianStructure.rashevskii_chow`. Every hypothesis the README states is still present:
  `IsManifold I ∞ M`, `ContMDiffVectorBundle ∞ F U I`, `FiberBundle`, `VectorBundle`, `T2Space`,
  `ConnectedSpace`, both `FiniteDimensional` binders and `I.Boundaryless`. The other 25 types are
  unchanged.
- **Dependency check** (the brief's command), output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.
  It has no UPWARD and no CYCLE line, and the count is the same as the reviews report for the
  unedited head.
- **Citations.** `roadmaps resolve` on the edited README found no cross-roadmap citation and no Lean
  name that does not resolve. Its note says it did not check Mathlib or Tau Ceti names. The two Tau
  Ceti names the changed text uses, `TauCeti.exists_isometric_ultrafilter_limit` (pinned
  `TauCeti/Topology/MetricSpace/Isometry/CompactLimit.lean`) and `TauCeti.distortion`
  (`TauCeti/Topology/MetricSpace/GromovHausdorff/Correspondence.lean`), were opened at the pin.
- **Scratch gate.** I put the unedited package as the base and the edited one as the head in a
  scratch repository and ran the gate with `--base HEAD~1`. Every count was 0, including
  `statement-hygiene`, `readme-ids-missing`, `depcheck` and `gaps`, and the result was `OK`.
- No supplier addition (`additions.json` stays `{"additions": []}`); `design/plan.json` is unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 API: restriction to `(R′, 3ε)` | `y ∈ B̄(q, R′ − 3ε)`, preimage within `2ε` (exists since infimum `≤ ε`); `R′ < 3ε`; `X=[0,1]`, `Y=[0,1+ε]`, `f(1)=1−ε/2` | `d(f x, q) ≤ R′ − ε`, `d(x, p) ≤ R′`; empty ball, vacuous; `1+ε` is at distance `ε` from the image as an infimum, not attained, `3ε/2 ≤ 2ε` attained | true | "within `ε`" → "within `2ε`" |
| 1.2 coupling of a relation | the four `IsMetricCoupling` fields; `C = ∅`; `X={0,2}`, `Y={c}`, `C=X×Y` with `η=1` and `η=0.9` | (3): `φ(x,y)+φ(x′,y) ≥ d(x,a)+d(x′,a′)+2η+d(b,b′) ≥ d(x,x′)`; empty: `φ=∞`; `η=1`: `φ=1`, `2 ≤ 1+1`; `η=0.9`: `2 ≤ 1.8` fails (distortion `2 > 1.8`) | true; hypothesis needed | new label |
| 1.2 (a)⇒(c) | pass a's instance (`ε ≤ 1`, `L ≥ 10`) with `1/k, 1/l ≤ ε`; pair types | graph–graph `ε`, graph–preimage `ε+2ε = 3ε`, preimage–preimage `ε+4ε = 5ε`; instance `3ε+1/k+1/l ≤ 5ε`; with `ε/6`: `5ε/6 < ε` | true | `3ε` → `5ε`, preimages within `2ε` |
| 1.2 (c)⇒(b) | `η = ε/2`, `distortion C < ε ≤ 2η` | `φ(p_i,q) ≤ ε/2 < ε`; related points at `≤ ε/2 < ε` | true | cites the label |
| 1.3 route | `l` principal at `i₀` (`i_n = i₀`); `h_n` on `B̄(q, n−1/n)`; values on `B̄(q,R)` | inverse step `1/n + 4/n = 5/n`, plus `1/n`: `6/n`; `d(h_n y, q′) ≤ R + 6/n ≤ R+1` for `n ≥ 6`; `U₂ ≤ U₁` ultrafilters gives `U₂ = U₁`; limits agree since the target is Hausdorff | true | route rewritten |
| 4.1 attribution | BGM line 1180–1181; §3.3 heading at line 1153 | term used once, not defined | true | sentence |
| 5.1 unbounded step | brackets of `∂_x`, `ψ∂_y`; the point `(m, y)`; a non-integer `x` | `[∂_x, a∂_y] = a′∂_y`, `[ψ∂_y, a∂_y] = 0`, so `Lie^s = span(∂_x, ψ^(j)(m)∂_y : j < s)`; `ψ^(j)(m) = 0` for `j < m` and `≠ 0` at `j = m`, giving step `m+1`; `ψ(x) ≠ 0` gives step `1`; existence: `ψ` keeps one sign on `(m, m+1)` and changes sign at `m` iff `m` is odd, which matches `±(x−m)^m` | true | new last Check |
| `ccEDist_pos`, `rashevskii_chow` without the two binders | elaborated types | no field of `SubRiemannianStructure`, `IsAdmissible` or `ccEDist` mentions them | true, more general | binders removed |

The Checks that use the changed objects were recomputed. The third Check of 1.1 (the `2ε`/`5ε`
correspondence) is consistent with the new 1.2 route. "5.1, Check 4", cited from 5.3 Checks, is
still the ABB Exercise 3.38 example, because the new Check was appended last.

## Ownership

I searched the roadmaps on main, the open heads (`roadmaps grep`), the board packages and the pinned
Tau Ceti for the coupling of a relation that is not a correspondence. The only statement is
GromovHausdorffProkhorov 1.4 (`isMetricCoupling_of_isCorrespondence`), which covers correspondences
between carriers in `Type`. Its subject is compact measured spaces, where correspondences suffice.
The relations that cover only balls belong to the pointed noncompact case, so the general form is
stated here in 1.2 and not as an addition to GromovHausdorffProkhorov. No new supplier edge.

## For the maintainer

- No name changes; no other roadmap is affected. `Suggested.lean` changes only on the Layer 5
  `variable` line.
- Neither review raises a "For the human reviewers" item that this round settles: the scope, the
  ABB draft licence and the uncertified BBI and Bridson–Haefliger texts stay as they were.
