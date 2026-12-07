# FIX-RT-IntegralClosureOfIdealsAndReductionsPartII~1

Repair of red-team round 1 (passes a and b) of `packages/IntegralClosureOfIdealsAndReductionsPartII`.

Both reviews accept the roadmap and raise no finding (no R or F item). Between them they list seven
small corrections (a/C01–C03, b/C01–C04) and four format notes (a/N01, a/N02, b/N01, b/N02). a/N01
and b/C01 are the same item and are settled in one section. I checked each against the sources and
applied every one, so no item is disputed. Each item has its own section below. Neither review's
"For the human reviewers" section was acted on.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1a/C01 (small correction) — applied

Rationality of `v̄_I` for every ideal. Verified: by the criterion and power law of §7.6 and the
base's §1.5, `v̄_I(x) ≥ p/q` iff the same holds modulo every minimal prime `P`. So `v̄_I(x)` is the
minimum of the `v̄_{I(R/P)}(x̄)`, which are rational or `∞` by §§12.2 (a), 12.3 when `I ⊄ P`, and
`0` or `∞` when `I ⊆ P`. HS states the unrestricted range after Definition 6.9.3 (huneke-swanson
line 6460).

- §12.3: the formula is kept under "in no minimal prime"; rationality is now stated for every ideal,
  with this reduction as its route; *Needs:* gains base §1.5.
- New Check: `k[x, y]/(xy)`, `I = (x)` gives `v̄_I(x) = 1`, `v̄_I(y) = 0` and `v̄_I(x + y) = 0`.
- §7.6 Check: "rational" → "rational or `∞`".
- `Suggested.lean`: `hI` is dropped from `asymptoticSamuelFunction_eq_top_or_exists_div`, and its
  docstring now reads "for every ideal".

## RT-IntegralClosureOfIdealsAndReductionsPartII~1a/C02 (small correction) — applied

HS Lemma 5.4.4 was stated nowhere. Verified at huneke-swanson line 4881. Its two parts are used
separately: part (1) in §12.6 (c), part (2) in §12.5 (b).

- New item §12.5 (i) (Katz) states both parts with hypotheses, and the §12.5 route proves them.
- The routes of §12.5 (b) and §12.6 (c) now cite the part they use. The §12.5 (b) route also names
  `I` and spells out the contradiction (`dim R = ht m ≤ j`).
- §12.5 *Needs:* gains §5.2.
- The new item takes the next free letter (i), so no existing id moves.
- §12.2 (b): the route now states the content of HS Lemma 10.2.1 and Proposition 10.2.3
  (huneke-swanson lines 8786, 8861) in one clause each.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1a/C03 (small correction) — applied

§12.6 (b) restricted HS Theorem 10.4.2 without saying so. Verified: HS prints Theorem 10.4.2 for an
arbitrary prime `P` (huneke-swanson line 9188).

- "stated here for `P ⊇ I`" → "corrected here to `P ⊇ I`: for `P ⊉ I` the localization `I_P` is the
  unit ideal, of analytic spread `1`".
- The first Check now gives the instance: `I = (x)`, `P = (y)` in `k[x, y]`, where
  `ℓ(I_P) = 1 = dim R_P`, but the only Rees valuation is `ord_x`, with centre `(x)`.
- Pattern: §12.6 (c), (d) (HS Theorem 5.4.6, Proposition 5.4.7, printed for every ideal) now say so
  too. This matches §§6.5, 7.3, 9.6, 12.2, 12.7.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1a/N01, RT-IntegralClosureOfIdealsAndReductionsPartII~1b/C01 (small correction) — applied

*Needs:* lines. §7.5 gains base §1.1, §10.1 gains §5.2 and §13.2 gains §12.10.

- Pattern: I scanned every route's section references against its *Needs:* line with a script. It
  found no other omission (the remaining hits were HS section numbers, forward mentions and a
  statement pointer in §9.6).

## RT-IntegralClosureOfIdealsAndReductionsPartII~1a/N02 (format note) — applied

§7.3 (b). Verified at huneke-swanson line 6256: HS's (2) is the README's third condition. The
parenthesis now reads "the first and third conditions are HS Theorem 6.8.3 (1) and (2); the second,
with all ring maps, is proved here".

## RT-IntegralClosureOfIdealsAndReductionsPartII~1b/C02 (small correction) — applied

The closure TorsionCohomologyInfrastructure §0.7 uses. Verified on main: that section takes
coefficients `a_k ∈ I^k` in a finite algebra.

- §6.2: the closure of the image of `I` is that closure. For `S` integral over `R` it equals `(IS)‾`,
  because `S[ISt] = R[Jt][S]` is integral over `R[Jt]` and the criterion of §6.2 then applies over
  both rings.
- New Check: for `R = k`, `S = k[x]`, `I = R`, the two closures are `k` and `k[x]`.
- The scope paragraph is reworded to match.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1b/C03 (small correction) — applied

§12.8, first Check. Verified with HS Example 10.4.6 and §12.9. The Check now names
`v₁ = ord_{(X,Y)}` and `v₂ = ord_{(X,Z)}`, and adds `IJ ⊆ (X, Y, Z)²`. It derives
`RV(IJ) = {v₁, v₂, ord_{(X,Y,Z)}}` from the facets `a + b = 1`, `a + c = 1` and `a + b + c = 2` of
the Newton polyhedron of `IJ = (X², XY, XZ, YZ)`.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1b/C04 (small correction) — applied

Kodiyalam–Verma. Verified at kodiyalam-verma line 16: Theorem 1 characterizes analytically
unramified local rings by Rees algebras of submodules of free modules. The scope bullet now says
this, with multi-Rees algebras as the case `M = I₁ ⊕ ⋯ ⊕ I_r ⊆ R^r`.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1b/N01 (format note) — applied

EGA III range. (2.3.5)–(2.3.7) are all about projective birational morphisms being blow-ups
(ega-iii-1 lines 3921, 3940, 3956), and the reference list and `sources.toml` already give that
range. The scope paragraph now says (2.3.5)–(2.3.7) as well.

## RT-IntegralClosureOfIdealsAndReductionsPartII~1b/N02 (format note) — applied

§12.4. HS Corollary 10.2.4 is printed for every ideal (huneke-swanson line 8880). The citation now
says "stated there for every ideal and corrected here", pointing to the existing third Check
(`I = 0` in a domain).

## Adversarial pass on the changed and new statements

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §12.3 rationality, `asymptoticSamuelFunction_eq_top_or_exists_div` without `hI` | zero ring; field, `I = 0`, `x = 1`, `x = 0`; `k[x,y]/(xy)`, `I = (x)`, `x`, `y`, `x+y`; `k[ε]/(ε²)`, `I = (ε)`, `x = 1`, `x = ε`; `k[x]`, `(x²)`, `x` | no minimal prime: min over none `= ∞ = ⊤`; `ord(1) = 0`: `0 = 0/1`, `x = 0`: `⊤`; `min(∞,1) = 1`, `min(0,∞) = 0`, `min(0,1) = 0`, direct `ord(xⁿ) = n`, `ord(yⁿ) = 0`; mod `(ε)`: `0`, and `ε² = 0`: `⊤`; `1/2` | true; hypothesis not needed |
| §6.2, closure of the image of `I` equals `(IS)‾` for integral `S` | `R = k`, `S = k[x]`, `I = R` (not integral); `ℤ_p ⊆ ℤ_p[√p]`, `I = (p)`; `I = 0`; `I = R`, `S` integral; `n = 0` | `k` vs `k[x]`, differ; `pS` vs `(pS)‾ = pS` (DVR); nilradical vs nilradical; `S` vs `S`; `(J⁰)‾ = C = S` vs `S` | true; integrality needed |
| §12.5 (i), first claim | `k[[x,y]]/(xy)`, `I = (x)`: `Ī = (x) ∩ (x, y) = (x)`, `Ass = {(x)}` | `p = (x)`, `P/p = 0`, associated to `0` in `k[[y]]` | holds |
| §12.5 (i), second claim | same ring, `p = (y)`, `P = m` minimal over `(x, y)`; `n = 1`, `n ≥ 2`; `k[x,y]`, `p = 0`, `I = (x)`, `P = (x, y)` (not minimal over `I`) | `(xⁿ)‾ = (xⁿ)`; `n = 1`: `R/(x) = k[[y]]`, `m` not associated; `n ≥ 2`: `m = ann(xⁿ⁻¹)` mod `(xⁿ)`; `Ass((xⁿ)) = {(x)}`, `(x, y)` absent | holds only for large `n`; minimality needed |
| §12.5 (b) route via (i) | HS's argument: `j = dim R̂/q < dim R`, `I` a parameter ideal of height `j` | `m` minimal over `I` gives `ht m ≤ j` (Krull), against `ht m = dim R > j` | sound |
| §12.6 (b), `P ⊇ I` | `k[x,y]`, `I = (x)`; `P = (y)`, `(x)`, `(x,y)` | `ℓ(R_P) = 1 = dim`, centre `(x) ≠ (y)`: printed fails; `ℓ = 1 = dim`, centre `(x)`; `ℓ = 1 < 2`, not a centre | correction right |
| §12.6 (c), (d) markings | `I = R`, `dim R = 1` | `ℓ(R) = 1 = dim R`, `R/R = 0` has no associated prime | printed forms fail |
| §12.4 marking | `I = 0` in `k[x]` | `Ass(R/0̄) = {0}`; a Rees valuation ring, e.g. `k[x]_(x)`, has centre `(x) ≠ 0` (a DVR over `R` has nonzero centre) | printed form fails |
| §12.8 first Check | `I = (X,Y)`, `J = (X,Z)` | `v₁(IJ) = min(2,2,1,1) = 1`, `v₂(IJ) = min(2,1,2,1) = 1`, `v₁(X) = v₂(X) = 1`, `ord_m(X) = 1 < 2 = ord_m(IJ)`; facets `a+b ≥ 1`, `a+c ≥ 1`, `a+b+c ≥ 2` and three coordinate facets | `RV(IJ)` has three members |
| §12.2 (b), HS Lemma 10.2.1 clause | `k[x,y]`, `I = (x,y)`, `a = x`, `b = y`, `V = ord_{(x,y)}` from `k[x/y, y]` at `(y)` | `v(x) = 1 = v(I)`, and `V` is `k[x, y/x]` localized at `(x)`; `R[I/y][y/x] = R[I/x][x/y]` | holds |
| §12.2 (b), HS Proposition 10.2.3 clause | `t = n v₀(I) − v₀(r) > 0`, `m` with `v₀(c) < tm` | `v₀(crᵐ) < mn v₀(I)`; `crᵐ ∈ I^{mn}V` for `V ≠ V₀` | holds |
| §7.3 (b) wording | HS 6.8.3 read | HS (2) = README third condition | agrees |

All the other declarations of `Suggested.lean` are unchanged.

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` from the content
  checkout: no errors, 18 warnings, each "declaration uses `sorry`" (the 18 theorems). The one
  imported Tau Ceti module, `TauCeti.RingTheory.UniversallyCatenary`, was already built at the pin.
  52 GB were free.
- **Signatures.** I added a `#check @…` line for each of the 32 declarations to a scratch copy of the
  file and elaborated it once.
  - Only `asymptoticSamuelFunction_eq_top_or_exists_div` changed. It now elaborates as
    `∀ {R} [CommRing R] [IsNoetherianRing R] (I : Ideal R) (x : R), v̄ = ⊤ ∨ ∃ p q, 0 < q ∧ v̄ = p / q`.
  - That matches the README's §12.3 ("every ideal of a Noetherian ring").
  - No declaration lost a binder.
- **Dependency check** (the brief's command): `depcheck: 50 roadmaps, 252 edges, 0 problem(s)`. No
  UPWARD, CYCLE or `moved:` line. No supplier was added; the citations added are internal, plus
  TorsionCohomologyInfrastructure §0.7 (on main), which was already cited.
- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found
  nowhere.
- **Scratch gate.** I ran `gate` on a scratch repository holding the package's README, Lean file and
  metadata, against a base commit of their committed versions. Every count is 0, and it reports `OK`.
- **Ownership.** The one new statement is Katz's lemma (§12.5 (i)). Searches of the roadmaps on main
  and at the open heads for "Lemma 5.4.4", "Katz" with integral closure, and "associated to the
  closure of" find no other owner. The base, read at its open head, has no Ratliff or HS §5.4
  material (its "Not treated" paragraph leaves Rees valuations and the multiplicity theorem to later
  work). So the lemma is owned here with the rest of Layer 12.

## For the maintainer

- No Lean name changed. `asymptoticSamuelFunction_eq_top_or_exists_div` lost its hypothesis `hI`, so
  its statement is now stronger. No other roadmap cites it.
- The new item §12.5 (i) uses the next free letter, so every existing id keeps its subject.
- `design/plan.json` and `sources.toml` are unchanged. No supplier gap is needed.
