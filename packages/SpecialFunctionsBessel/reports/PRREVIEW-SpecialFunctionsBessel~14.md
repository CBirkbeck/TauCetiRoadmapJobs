# Review of SpecialFunctionsBessel (pull request #3436 at dcb44a4)

**Verdict:** accepted

**Summary.** An incremental re-review of 8 changed lines since `5e626c9`: accepted. The change truncates six decimals in the Checks of 10.6; all eleven decimals of those Checks were recomputed to 40 digits and each is now the leading digits of its value. There is no finding, no small correction and no format note; the one format note of the previous review is repaired. Nothing is left for a human to decide.

## Previous findings

- N01 (format note; the previous review had no finding and no small correction) — repaired: "`3.19657…`, `6.31234…`, `9.44446…`; the corrected expansion at `m = 1, 2, 3` gives `3.19708…`, `6.31235…`, `9.44446…`", and `0.20386…`, `6.31603…` in the third Check; all are truncations.

## Verified sound

Values computed in 50-digit decimal arithmetic: power series for `J_{±ν}`, `Y_ν` by DLMF 10.2.3 (at integer order as the mean of `Y_{n±ε}`, `ε = 10⁻¹²`; control `Y_0(1) = 0.0882569642`, `Y_1(2.5) = 0.1459181380`), derivatives by `C′_ν = (C_{ν−1} − C_{ν+1})/2`, zeros by bisection, the expansion 10.21.50 through its `α⁻⁵` term.

| Statement | Instances | Computed | README at the head | Result |
|---|---|---|---|---|
| Check 1 of 10.6: zeros of 10.21.49 at `ν = 0`, `λ = 2` | first three positive zeros of `J₁(x)Y₁(2x) − Y₁(x)J₁(2x)` | `3.1965783808`, `6.3123495103`, `9.4444649254` | `3.19657…`, `6.31234…`, `9.44446…` | leading digits agree |
| Check 1 of 10.6: corrected expansion (`α = mπ`, 10.21.51 at `μ = 4`) | `m = 1, 2, 3` | `3.1970810964`, `6.3123554288`, `9.4444653151` | `3.19708…`, `6.31235…`, `9.44446…` | leading digits agree |
| Check 2 of 10.6 (untouched, cites the changed values): 10.21.52 at `ν = 0`, `λ = 2` | `m = 2, 3, 4` | `3.1970810964`, `6.3123554288`, `9.4444653151` | "the same three values … one index too high" | true: `p = 3/16` and the same `q`, `r` on both sides |
| Check 3 of 10.6: zeros of 10.21.49 at `ν = 0.3`, `λ = 2` | first three positive zeros | `0.2038669035`, `3.2043734251`, `6.3160347282` | `0.20386…`, `3.20437…`, `6.31603…` | leading digits agree |
| Check 3 of 10.6: 10.21.52 at `ν = 0.3`, `λ = 2` | `m = 2, 3` | `3.2046942973`, `6.3160384596` | `3.20469…`, `6.31603…` | leading digits agree; the count is right for `ν > 0` |

The rows of the previous review for untouched statements stand as in that review, of `5e626c9`.

- Source locators checked against the text: 5 (DLMF 10.21.48–10.21.52 with the standing assumption `ν ≥ 0`, `x > 0`, `λ > 1`, `DLMF-10.21` lines 2251–2406). None of the fifteen targets of the seeded sample falls in the changed passage; the README flags no locator as unverified.
- Library declarations opened at the pin: none needed; the change touches no Lean statement and no library name.
- Cross-roadmap citations resolved: none in the changed passage; its `*Needs:*` line (6.4, 10.5) is internal and unchanged.
- README at the merge base against the head: 11 layers, none removed, retitled or added; the diff against the merge base is these 8 lines of the README and one line of `Suggested.lean`.
- Dependency check: `depcheck: 35 roadmaps, 262 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changed outside the folder. The automatic checks all passed.
- Elaboration of `TauCetiRoadmap/SpecialFunctionsBessel/Suggested.lean`: 50 warnings, all "declaration uses `sorry`", no error. No declaration changed since `5e626c9`, so the signature comparison and the one-tactic probe of the previous review stand.
- Pull request text read against the head: the description states both changes (the parenthesized integral of 5.1 and the truncated decimals of 10.6, "which ended in an ellipsis but were rounded"); "Only this line of `Suggested.lean` changes" holds; the title names only the first change, which the description completes.

Overlap check: read SpecialFunctionsConfluent, SpecialFunctionsStruve, SpecialFunctionsAiry (main, their scope sections, as in the previous review); the changed passage shares nothing with them. The one shared object stands as before: the Schläfli form of `Y_ν` on `Re z > 0`, owned as a definition by AnalyticNumberTheoryPartI §3.23b, with the agreement owned here in 5.1.

Source independence: changed passages only; 3 passages (decimal values in three Checks, which the mathematics forces) compared with 1 source (DLMF §10.21), none shared; largest share DLMF, about 725 of 990 locators as counted in an earlier review; no layer added, removed or reordered, so the contents were not compared again.

Research link: 10.3 states the Lorch–Szegő higher monotonicity of zero differences (Andrews–Askey–Roy 1999, Theorem 4.15.1); 6.3 and 9.1 rest on Olver's (1974) error-bound theory; AnalyticNumberTheoryPartI and SpecialFunctionsStruve consume the Bessel kernels and Schläfli's integrals. Rests on the README's sources and the cited roadmaps.

## Not verifiable

- The description's sentences that a maintainer's review of another pull request found the integral pattern and that the values were recomputed with mpmath: neither was read or rerun; the values were recomputed independently here.

## Source issues

- **Error** in DLMF-10.21 at 10.21.52 (§10.21(x)): the source says the `m`th positive zero of the derivative cross-product 10.21.49 has `α = (m − 1)π/(λ − 1)` for all `ν ≥ 0`; it should be restricted to `ν > 0`, since at `ν = 0` that formula gives the `(m − 1)`th zero (at `λ = 2`: `3.19708` at `m = 2` against the first zero `3.19657`); affects a stated result.

## For the human reviewers

- none
