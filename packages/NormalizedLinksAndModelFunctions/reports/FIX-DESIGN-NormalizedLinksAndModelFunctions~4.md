# Repair report: FIX-DESIGN-NormalizedLinksAndModelFunctions~4

Files changed: `packages/NormalizedLinksAndModelFunctions/design/README.md`,
`packages/NormalizedLinksAndModelFunctions/design/plan.json` (27 targets, 73 → 74 tests, 0 gaps) and
`packages/NormalizedLinksAndModelFunctions/sources.toml`. There was one review
(`REV-DESIGN-NormalizedLinksAndModelFunctions~3`). It raised one finding (listed as F01; its body and
adversarial table call it R01), two small corrections and no format note. All three are true and all
three are applied.

## F01 (P2) — applied

5.7, third bullet: "a log-smooth pair `(Y, D)` adapted to `v` with …" → "a log-smooth pair `(Y, D)` with …",
plus an *As corrected here* note (JM Definition 3.5 defines "adapted" only for quasi-monomial `v`). The
route builds the pair from a log resolution of `∏_j (𝔞_j + 𝔪ⁿ)`. New Check: the arc valuation. Plan and
manifest updated.

## C01 (small correction) — applied

5.6, BFJ08 instance: "the group of functions that are integral affine on the faces of some `|Δ(π)|`" →
"the group of the functions `g ∘ ρ_π`, `g` affine on each face of `|Δ(D_π)|` with value `ord_E(D)/ord_E(𝔪)` at
each vertex `E`" (BFJ08 Definition 1.12 cited). Route: the function of `D_k` is `−log|𝔟_k|`. Plan api
updated.

## C02 (small correction) — applied

Conventions: "for `X` normal projective these are the models of BFJ16 §2.4" → "for `X` smooth projective
and `k` of characteristic zero …". The same attribution occurs in 5.4's BFJ16 bullet: added "(regular, as
it has a regular model; BFJ16 takes `X` smooth)", and the matching plan hypothesis of 5.4.

## Evidence

**F01.** JM Definition 3.5 (`JM` line 799): a log-smooth pair is adapted to a *quasi-monomial* `v` when
`v ∈ QM(Y, D)`; the notion is not defined for other valuations. JM Corollary 4.10 (`JM` lines 1104–1107)
prints "adapted to `v`" for every `v ∈ Val_X`; its proof (`JM` lines 1108–1115) only produces, for one ideal
`𝔞`, a log resolution of `𝔞 + 𝔪ⁿ` with `π(D)` in the closure of the centre and `r_{Y,D}(v)(𝔞) = v(𝔞)`, and
never mentions adaptedness. The counterexample is LocalUniformization §6.3's own Check (read at its open
head): the arc valuation has `rr + trdeg = 1 + 0 < 2`, so it is not quasi-monomial, while every point of a
`QM(Y, D)` is (5.4, `QM(Y, D) = π^ℶ(Sk(Y, D))`). The review's smallest change (delete the three words) is
what the bullet now says. Two supporting additions, both inside 5.7: the route now proves the bullet for a
finite set of ideals at once (a basic neighbourhood, 1.6), since JM's proof treats one ideal and leaves the
rest to "immediate"; and the source slip is recorded where the README records JM Remark 4.11's, and in the
manifest's JM `version_note` (with `Definition 3.5` and "Corollary 4.10 with its proof" added to its
locator). The plan's "dense with adapted pairs" now reads "every v is approximated by r_{Y,D}(v) for
log-smooth pairs with π(Supp D) ⊆ {c(v)}‾"; its locator reads "Theorem 4.9; Corollary 4.10 (with its proof)
and Remark 4.11 as corrected".

Pattern search: "adapted" and "good pair" occur nowhere else in the README or plan; JM Corollary 4.10 is
cited only in 5.7. No other statement applies a source notion beyond the range where the source defines it
(the other source corrections, BdFFU Proposition 2.4 (b) in 5.6, JM Remark 3.4 in 5.4 and JM Remark 4.11 in
5.7, are already marked).

**C01.** BFJ08 Definition 1.12 (`BFJ08` lines 572–575) takes `r_π^* Aff(π)_ℤ`, functions pulled back by the
retraction; the proof of Proposition 1.14 (`BFJ08` lines 609–622) identifies `Div(π)_ℤ` with the functions
affine on each face with value `ord_E(Z_π)/ord_E(𝔪)` at the vertex `E`. In the roadmap's coordinates
`w_i = a_i v(D_i)` of 5.6 with `𝔞 = 𝔪`, the vertex of `E` is `ord_E/ord_E(𝔪)`, so the value prescribed there is
the value of that point on `D`, and `g ∘ ρ_π` is BFJ08's function. The review's example
`(log|(u)| + 1)²` is non-constant on `V`, while every `g ∘ ρ_π` for the one-vertex blow-up of `0` is a
constant: the new wording excludes it. The route sentence now ties the group to the `log|𝔟|`: for
`𝒪(−D_k) = 𝔟_k·𝒪`, the third bullet of 5.6 gives `v(𝔟_k) ∘ ρ_π = v(𝔟_k)`, and `v(𝔟_k)` restricted to the skeleton
is the function of `D_k`. "Integral affine" occurs nowhere else.

**C02.** BFJ16 §2.4 (`BFJ16` lines 365–369) fixes a smooth connected projective `X`, its models being the
normal projective `S`-varieties; §1.1 (`BFJ16` lines 227–232) assumes residue characteristic zero. The
roadmap's own definition of a model (MN (2.2.1)) is unchanged. Pattern: 5.4's third bullet states BFJ16's
SNC-model constructions for `X` normal projective under the heading "in their settings". The statement is
true at that generality, because an SNC model is regular and `X ≅ 𝒳_K` is open in it, so `X` is regular;
the added clause says so and names BFJ16's setting. The other BFJ16 attributions already name smoothness
(4.4: "BFJ16 Corollary 2.4 for `X` smooth projective in residue characteristic zero"; 5.6: "a projective
model of a smooth projective `X` over `K` with residue characteristic zero"). 4.3 states `𝒟(X)` for `X`
normal proper with its own route (Nagata compactification, normalization) and does not attribute that
setting to BFJ16, so it is unchanged.

## Adversarial pass (statements added or changed)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 5.7 third bullet (corrected) | trivial `v` on `𝔸²_ℚ`; `ord_p` on `Spec ℚ[u]`; the arc valuation with `γ = e^s − 1`; `Spec ℚ` | trivial: `{c(v)}‾ = X`, `(X, ∅)`, `r(v) = v`; `ord_p`: `D = {p}`, identity resolution, `r(v) = v`; arc: `𝔞 = (w)`, `v(w) = 1`, `v(𝔪) = 1`, `n = 1`, blow-up of `0`, centre `w′ = 1` off the strict transform of `w = 0`, `r(v) = ord_E`, `ord_E(w) = 1 = v(w)`; `Spec ℚ`: one point | holds | none |
| 5.7 with "adapted" (the wrong variant) | arc valuation | value group `ℤ`, residue field `ℚ`: `1 + 0 < 2`, not quasi-monomial, in no `QM(Y, D)` | fails | the new Check |
| 5.7 route chain | arc valuation, `𝔞_1 = (w − u)`, `𝔪 = (u, w)` | `v(w − u) = ord_s(γ(s) − s) = 2`, `v(𝔪) = 1`, `n = 2`: `v((w − u) + 𝔪²) = min(2, 2) = 2`; equality case gives `2 ≤ r(v)(w − u) ≤ 2` | holds | none |
| 5.7 route, density of `Z` | `𝔪 = 0` (trivial `v`); `𝔪 ≠ 0` | `Z = ⋃ V(𝔞_j)` with `𝔞_j ≠ 0` in an integral `X`; `Z ⊆ V(𝔪) ≠ X` | nowhere dense in both | none |
| 5.7 route, "resolves each factor" | product `𝔟₁𝔟₂·𝒪_{Y,y}` principal and monomial | invertible product in a local domain has invertible factors; a factor of a monomial in primes of a UFD is a unit times a monomial | holds | none |
| 5.6 BFJ08 instance (corrected) | blow-up of `0` in `𝔸²`; then the blow-up at `E ∩ {w′ = 0}` | one vertex: `g` constant, `log|𝔪| = −1 = g_{−E} ∘ ρ`; segment `E–E′`, `D = E′`: `g(E) = 0`, `g(E′) = 1`, equal to `v(u², w) − v(𝔪)` at the vertices (`1 − 1`, `2 − 1`) | holds | none |
| 5.6 route addition | `𝔟_k = (u², w)`, `D_k = E + 2E′` | function of `D_k`: `1` at `E`, `2` at `E′`, equal to `v(𝔟_k)` there; `v(𝔟_k) ∘ ρ_π = v(𝔟_k)` since `(u², uw′) = u(u, w′)` is principalized | holds | none |
| Conventions, BFJ16 models | `ℙ¹_K` with `ℙ¹_R`; a normal projective surface with a cone point | `ℙ¹_R` is normal, flat, projective in both senses; the cone surface has models in the roadmap's sense and none in BFJ16's (not smooth) | attribution now exact | C02 |
| 5.4 BFJ16 clause | `X` with a singular point; `ℙ¹_K` | no SNC model exists (its generic fibre would be regular); `ℙ¹_R` regular, `X` regular | holds | none |
| 5.7 new Check | `γ ∈ sℚ[[s]]` transcendental over `ℚ(s)` | `f(s, γ(s)) ≠ 0` for `f ≠ 0` (else `γ` algebraic); `v(u) = 1`, values in `ℤ`; residue field `ℚ`; centre the origin since `γ(0) = 0` | holds | none |

## Checks run

- **Dependency check** (after the last edit):

      candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
      depcheck: 47 roadmaps, 209 edges, 0 problem(s)

  No UPWARD and no CYCLE line. The edge count is unchanged (209); no supplier was added.
- **Citations resolver** on the README: no cross-roadmap citation and no Lean name found nowhere. It notes
  that Lean names outside TauCetiRoadmap were not checked on this host; no library name was added or
  changed this round.
- `plan.json` parses and round-trips as `json.dumps(indent=1, ensure_ascii=False)` with a final newline;
  `sources.toml` parses (14 entries). No README line exceeds 110 characters.
- There is no `Suggested.lean` at the design stage, so no `#check` comparison and no elaboration was run.
- Ownership against open pull requests: no construction was added this round. LocalUniformization §6.3 was
  read at its open head for the new Check, which cites it as the existing 5.4 and the Layer 5
  Dependencies line already do.

## For the maintainer

- No name, id or section that another roadmap could cite changed. No supplier was added or removed.
- The source slip in JM Corollary 4.10 ("adapted to `v`" for every valuation) is recorded in the README at
  5.7 and in the JM entry of `sources.toml`.
- The review's "For the human reviewers" items (the shared range with LogCalabiYauPairs §§3.1–3.3, and the
  `operator-local` licence class of eleven sources) list no finding and were not acted on.
