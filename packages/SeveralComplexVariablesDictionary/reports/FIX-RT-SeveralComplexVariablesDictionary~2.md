# FIX-RT-SeveralComplexVariablesDictionary~2: red-team round 2 repaired

Both passes of round 2 raise one finding, the same one: the second elementary fact of §4.1 is false
for `n = 0`. It is settled once below. The small corrections and the format note of both passes are
applied (none disputed); they are listed after the finding.

## RT-SeveralComplexVariablesDictionary~2a/F01, RT-SeveralComplexVariablesDictionary~2b/F01 (P2) — applied

Verified. For `n = 0` every germ admitted by §4.1 is `f = zᵏ·u` with `u(0) ≠ 0` and `k ≥ 2` (`f ≢ 0`,
since otherwise `df ≡ 0`; `k ≥ 2` since `f′(0) = 0`), so `V = {0}`, a `0`-dimensional submanifold of
`ℂ`: its regular locus is `{0} = V`, not `V ∖ {0} = ∅`.

Old (§4.1, second bullet): "`V` has pure dimension `n` … and its regular locus is `V ∖ {0}` near `0`."
New: "`V` has pure dimension `n` (ComplexKahlerGeometry §3.4). For `n ≥ 1` its regular locus is
`V ∖ {0}` near `0`, by the first bullet and `df ≠ 0` off `0`. For `n = 0`, `f` is `zᵏ` times a unit
with `k ≥ 2`, and `V = {0}` is a point, regular as an analytic set, although `f` is not reduced."
Added the negative-control Check `f = z²`, `n = 0`.

Pattern: searched the README, `Suggested.lean` and the three addition units for the regular locus,
"singular at", "smooth away from" and `n = 0`. The filed definition ("smooth away from `0`") is true
for `n = 0` (vacuously); §4.2 already assumes `n ≥ 1`; the `n = 0` Checks of §§4.3–4.4 (`zᵏ` on `ℂ`)
assert nothing about the regular locus; `Suggested.lean` states nothing about it. No other occurrence.

## Small corrections and the format notes

- **~2a/C01, ~2b/C01 (curve selection locator)** — applied. HL73 Lemma (1.3.3) ("lemme des petits
  chemins", printed p. 325; HL73 line 325, page header "UN THÉORÈME DE ZARISKI 325" at line 312)
  added to the curve selection target of §4.3, to the HL73 entry of `## References` and to the HL73
  locator in `sources.toml`. HL73 states it for a semianalytic set and a point of its closure,
  with a real analytic path from `[0, ε)` lying in the set for positive times.
- **~2b/C02 (role of the transversality in the route of §4.3)** — applied. The boundary
  `{ρ₀(y) = r²}` of the set over `I` is now said to be a hypersurface because `d(r² − ρ₀)` has the
  component `2r dr ≠ 0`, and the transversality is credited with the submersion on the boundary
  (`dr` is nonzero on `ker(2r dr − dρ₀)` exactly when `dρ₀|T F_δ ≠ 0`). Pattern: in the family over
  `t`, a parenthesis now says that the transversality gives both the hypersurface and the submersion
  there, since `∂ρ_{χ(t)}/∂t = χ′(t)(ρ₁ − ρ₀)` vanishes for `t ∉ (0, 1)`.
- **~2b/N01 (curve selection trivially true for `a ∈ A`)** — applied: the target now takes `a` in the
  closure of `A ∖ {a}` and gives `p(s) ∈ A ∖ {a}` for `0 < s < δ`, with the one-line reduction to
  HL73's form (`A ∖ {a} = A ∩ {|· − a|² > 0}` is semianalytic at `a`). Both uses in the route (the
  critical set of `ρ₀` on a stratum other than `{x}`, the set where `dρ₀`, `dρ₁` are negative
  multiples) are sets not containing `x`, so they are unaffected; the cusp Check still applies
  (`A ∖ {0} = A`). The phrase "CNPP06 applies in this form" became "CNPP06 applies it".
- **~2a/N01 (layer-form needs citations of the three added units)** — no change, as the note asks.

The "Questions for the author" of pass b (whether Kashiwara's theorem of §1.6 is meant on
non-paracompact complex contact manifolds) is not a finding; nothing was changed for it. It is noted
for the maintainer below.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.1 bullet 2, `n = 0` | `f = z²`; `f = z³(1 + z)` | `V = {0}`, `dim V = 0 = n`, regular locus `{0} = V`; `k = 2`, `k = 3`; `z²` divisible by the square of the non-unit `z` | true as repaired | the clause restricted to `n ≥ 1`, the `n = 0` case stated |
| §4.1 bullet 2, `n ≥ 1` | cusp `x² + y³`; `A₁` with `n = 1` (`xy`) | `df ≠ 0` at `y ∈ V ∖ {0}`, so submanifold there; singular at `0` by bullet 1; regular locus `V ∖ {0}` | true | none |
| §4.1 new Check | `f = z²` on `ℂ` | `df = 2z dz` zero only at `0`; `V ∖ {0} = ∅ ≠ V` | true; separates the old bullet from the new | added |
| Curve selection, new form | `A = [0, 1)`, `a = 0`; `A = {a}`; cusp `v² = u³, v > 0` | `p(s) = s ∈ A ∖ {0}`; `A ∖ {a} = ∅`, `a` not in its closure, hypothesis fails (and the conclusion would be impossible, so the hypothesis is needed); `p(s) = (s², s³) ∈ A ∖ {0}` | true | form changed (~2b/N01), locator added |
| Route, set over `I` | boundary `{ρ₀ = r²}` in `I × F_δ`, `r > 0` | `d(r² − ρ₀) = 2r dr − dρ₀`, `dr`-component `2r ≠ 0`: hypersurface; `(dρ₀(v)/2r, v) ∈ ker`, `dr = dρ₀(v)/2r ≠ 0` iff `dρ₀(v) ≠ 0`; if `dρ₀|T F_δ = 0` the kernel is `{0} × T F_δ`, `dr = 0` on it | true | wording (~2b/C02) |
| Route, family over `t` | `φ(t, y) = ρ_{χ(t)}(y) − r²` | `∂_t φ = χ′(t)(ρ₁ − ρ₀)(y) = 0` for `t ≤ 0`, `t ≥ 1`; so `dφ ≠ 0` and `dt ≠ 0` on `ker dφ` both need `d_y ρ_{χ(t)}|T F_δ ≠ 0` | true | parenthesis added |

No Lean statement changed; the Checks of §§4.3–4.4 on `zᵏ` and the cusp were recomputed against the
repaired §4.1 and agree (`k` points, `χ = k`; the cusp is singular at `0`).

## Checks run

- `lake env lean packages/SeveralComplexVariablesDictionary/Suggested.lean` (from the content
  checkout): exit 0; seven warnings "declaration uses `sorry`" (lines 113, 126, 136, 155, 179, 194,
  208), no error. The file is unchanged in this round, so the `#check @name` comparison of the
  signatures recorded for this head stands: no declaration lost a binder.
- Dependency check:

      depcheck: 122 roadmaps, 558 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
      sections: 0 finding(s) against 1784ab0d6999 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Gate failures listed for this job: none.

## For the maintainer

- No Lean name, section id or supplier citation changed; `additions.json`, the three units,
  `design/plan.json` and `metadata.toml` are untouched. No other roadmap is affected.
- Ownership: the pinned Mathlib and Tau Ceti have no curve selection lemma (searched by name and
  phrase); the target stays this roadmap's, as round 1 settled.
- Pass b asks whether Kashiwara's theorem of §1.6, stated on every complex contact manifold, is
  meant under the paracompactness of the gluing of §1.5 (KS12 Proposition 2.1.3). Not a finding of
  this round; left for the author.

## Beyond the filed text

- §4.1: the Check `f = z²`, `n = 0`, and the statement of the `n = 0` case of the regular locus.
- §4.3: the HL73 Lemma (1.3.3) locator, and the curve selection target in the form "`a` in the
  closure of `A ∖ {a}`, arc in `A ∖ {a}`" (the target itself was added in round 1).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Isolated hypersurface singularity | §4.1 | same: the filed definition is untouched; the added (non-filed) bullet on the regular locus is restricted to `n ≥ 1` after ~2a/F01, ~2b/F01, and a Check for `n = 0` is added |
| Milnor fiber | §4.3 | same: the filed statement is untouched; the route's wording and the curve selection target (round-1 additions) changed after ~2b/C02, ~2b/N01 and the C01s |
