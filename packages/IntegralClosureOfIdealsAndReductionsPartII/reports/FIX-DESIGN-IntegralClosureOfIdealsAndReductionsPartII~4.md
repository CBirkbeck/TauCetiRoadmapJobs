# FIX-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~4

This round repairs the design (`packages/IntegralClosureOfIdealsAndReductionsPartII/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~3.
That review raised one finding and two format notes. The finding was checked against the source text and
by direct computation, and it is applied as the review proposed. Both format notes are applied as well.

## F01 (P1) — applied

What changed: §10.3 (e) "equidimensional exactly when `gr_m(R)` is" → "if `R` is equidimensional, so is
`gr_m(R)`", with the tangent-parabola Check. §10.3 (f), (g) (HS B.4.7, B.4.8) → §12.5 (g), (h). §12.5 (g)
is now proved by reduction to a complete local domain and (1) ⇒ (2) ⇒ (3) of §12.5 (c). `plan.json` 10.3
and 12.5 match.

**The finding is correct.** Take `R = k[x, y, z]_(x, y, z)/I` with `I = (z) ∩ (y, z − x²)`.

- `I = z·(y, z − x²) = (yz, z² − x²z)`, because `(y, z − x²)` is prime and does not contain `z`.
- The minimal primes of `R` are `(z)` and `(y, z − x²)`. Their quotients have dimensions `2` and `1`, so
  `R` is not equidimensional.
- `R` is essentially of finite type over a field, so it is universally catenary.
- The parabola is smooth at the origin with tangent line `y = z = 0`, so the initial ideal of
  `(y, z − x²)` is `(y, z)`. Initial forms multiply in the domain `k[x, y, z]`, so the initial ideal of `I`
  is `z·(y, z) = (yz, z²)`.
- Hence `gr_m(R) = k[x, y, z]/(yz, z²)`. Its radical is `(z)`, so it has one minimal prime, with
  quotient `k[x, y]` of dimension `2`.
- Cross-check in degree two: `m²/m³` has basis `x², xy, y², xz` (`yz = 0`, `z² = x²z ∈ m³`). That is four
  elements, the same as degree two of `k[x, y, z]/(yz, z²)`.

So the "if" half of HS Lemma B.4.6 (`huneke-swanson` line 18643) is false. Its proof (lines 18647–18661)
shows `dim S/Q = dim R/p` for every `Q` minimal over `t⁻¹` and every minimal `q ⊆ Q`, which gives only
"`R` equidimensional ⇒ `gr` equidimensional". The proof of B.4.7, case `y = 0` (lines 18675–18683), uses
the false half: "`gr` of `Ŝ` equidimensional, hence `Ŝ` is". The old route of §10.3 (f) ("use (e) for
`gr_{PR[X]}`") had taken over that step. The errata do not mention B.4.6 or B.4.7.

**Why the items moved instead of a forward reference.** The review offered two repairs. One keeps (f),
(g) in §10.3 and lets their routes cite §12.5. The other states them in §12.5 after Ratliff's
implications. In `plan.json`, target 12.5 already lists `target:10.3` as a prerequisite. A forward
reference would therefore add the edge 10.3 → 12.5 and create a target cycle. Layer 10 would also depend
on Layer 12. So the two statements moved to the end of §12.5 as (g) and (h). §12.5's existing (a)–(f),
which §§8.1, 12.6 and 13.2 cite, keep their letters. A pointer sentence in §10.3 says where they now live.

**No cycle inside §12.5.** The new order of proof is:

- (1) ⇒ (2) of (c) is §8.1 (a).
- (2) ⇒ (3) of (c) uses (b) (HS Theorem 5.4.5, lines 4897–4909: Lemma 5.4.4 and faithful flatness of the
  completion only) and HS's proof of B.5.1 (2) ⇒ (3) (lines 18712–18730: 5.4.5, 5.3.2, 4.10.5, 4.10.3,
  B.3.4, 4.8.6). These are §§6.5, 10.2 (e), (b), 10.1 (f) and the "algebras containing `R`" part of
  §8.1 (c). None of them cites B.4.6–B.4.8.
- (g) uses (1) ⇒ (2) ⇒ (3) of (c), §10.3 (b) and SchemeAndStackFoundations §0.21. That section's
  `excellent_examples` on main includes complete Noetherian local rings, so they are universally catenary.
- (h) uses (g), §10.3 (a) and §8.1 (a).
- (c) (3) ⇒ (1) uses (h).
- (d) uses (c) on the complete domains, §10.3 (d), then (h). (e) uses (d) and (g). (f) uses (d).

`plan.json` has no target cycle after the edit (checked with a depth-first search over the `target:`
prerequisites).

**The reduction in (g)** follows HS and is sound. Localize at `P = Q ∩ R`, which is formally
equidimensional. `QR̂[X]` is prime, and `R̂[X]/QⁿR̂[X] ≅ R[X]/Qⁿ` because `Qⁿ ⊇ PⁿR[X]` and
`R̂/PⁿR̂ = R/Pⁿ`. So the completion of `R[X]_Q` is that of `R̂[X]_{QR̂[X]}`. The minimal primes `pᵢ` of the
equidimensional `R̂` give quotients `(R̂/pᵢ)[X]` localized at `Q`, all of the same dimension
`dim R̂ + (0 or 1)`. So §10.3 (b) reduces to the complete local domains `R̂/pᵢ`.

**The route through Cohen's structure theorem**, the review's other suggestion, was not taken. Tau Ceti
has only the equal-characteristic presentation (`TauCeti.exists_surjective_mvPowerSeries_spanFinrank`,
`TauCeti/RingTheory/LocalRing/CoefficientField.lean`). No roadmap on main states the form "a complete
local domain is finite over a complete regular local subring": DeformationAndDerivedPatchingAlgebra §1.10
names Stacks 032D only as a proof source. That route would have needed a new supplier gap.

**Further edits:**

- The §10.3 route of (e) now states its own limit: a minimal prime of `R` need not lie under any `Q`.
- The §10.3 *Needs:* drops §8.1, which only the moved (g) used. It gains Mathlib's
  `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`, already named in route (a).
- The §12.5 *Needs:* and the Layer 12 Dependencies gain SchemeAndStackFoundations §§0.16, 0.21 and
  `TauCeti.Excellence.IsUniversallyCatenary`.
- `plan.json` 10.3: the statement, the locator ("Lemmas B.4.5, B.4.6 (one direction)") and the
  prerequisites changed (`target:8.1` out, the Mathlib lemma in). A new test is `tangent_parabola`.
- `plan.json` 12.5: the statement, the hypotheses, the locator and the prerequisites changed (§§0.16,
  0.21 and `TauCeti.Excellence.IsUniversallyCatenary` added).
- `sources.toml`: the errata note now lists B.4.6 and the proof of B.4.7 among the corrections the
  errata do not record.

**Same pattern elsewhere.** Every use of an associated graded ring was checked: §§8.2, 9.3, 9.6, 12.5 (f),
12.10 and 13.2. Only §12.5 (f) and §13.2 pass between `gr` and equidimensionality, and both use the true
direction: from formal equidimensionality of `R` to the dimension of the minimal primes of `gr_I(R)`, as in
HS Proposition 5.4.8. No other route infers anything about `R` from `gr`. (e) is now used nowhere. It
stays as a true statement, with the counterexample to its converse as a Check.

## Small corrections and format notes

Both format notes are applied; neither is disputed.

- **N01.** In the §5.5 route, "`aM = 0` forces `(ar)ⁿ = 0`" → "`aM = 0` forces `a·rⁿ = 0` (as
  `rⁿ ∈ M`)". This is exactly §5.3's condition `r ∈ √(0 : a)`: `rⁿ` lies in `(J + (r))ⁿT` because
  `1 ∈ T`.
- **N02.** In §10.3 (d), "with `S` equidimensional and catenary" → "with `S` equidimensional", with a note
  that HS Lemma B.4.5 also assumes `S` catenary. The route now gives the argument. A minimal `p` of `R`
  lies under a prime `q` minimal over `pS`; flat going down makes `q` minimal in `S`. Then
  `dim S/pS = dim S/q = dim S`, and the flat height formula (Mathlib's
  `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`) for `R/p → S/pS` and for `R → S` gives
  `dim R/p = dim S − dim S/mS = dim R`. Catenarity is not used. A non-catenary local domain `S`, such as
  Nagata's example, forces `p = q ∩ R = 0`, so `R` is a domain, in agreement with the statement.
  `plan.json` 10.3 records it.

## Checks

The dependency check, in full:

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line. The only supplier sections added to *Needs:* lines,
SchemeAndStackFoundations §§0.16 and 0.21, were already suppliers of the roadmap (§§8.1, 10.3).

- **Citations.** `roadmaps resolve` on the edited README reports no unresolved cross-roadmap citation and
  no unresolved Lean name.
- **Files.** `plan.json` parses and round-trips byte-exact (indent 1, non-ASCII literal, no trailing
  newline). It has 9 layers, 48 targets, 120 tests (119 + `tangent_parabola`) and no gaps; its `target:`
  graph is acyclic. `sources.toml` parses as TOML (13 sources).
- **Lean.** The design stage has no `Suggested.lean`, so nothing was elaborated and the `#check`
  comparison does not apply.
- **Gate failures.** None were listed for this job.
- **Ownership.** No new object was introduced: the two moved statements were this roadmap's own (§10.3)
  and remain so (§12.5). A search by object on main and at the open heads (`roadmaps grep`) for the
  structure theorem of complete local domains found no stated owner (above). No roadmap on main or in an
  open pull request cites this roadmap, so the move breaks no citation. The open pull requests' files
  were searched through `roadmaps grep`, not read in full.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §10.3 (e), one direction | `k[x, y]_(x, y)/(xy)`; `k[x, y]_(x, y)/(y² − x³)`; `k`; `k[ε]/(ε²)`; `k[[x, y]]/(x², xy)` | `gr = k[x, y]/(xy)`, minimal primes `(x)`, `(y)`, dimensions `1, 1`; `gr = k[x, y]/(y²)`, one minimal prime, dimension `1`; `gr = k`; `gr = k[ε]/(ε²)`, dimension `0`; `gr = k[x, y]/(x², xy)`, one minimal prime `(x)`, dimension `1` | holds | restated |
| converse of (e) | `k[x, y, z]_(x, y, z)/(yz, z² − x²z)` | `R`: dimensions `2`, `1`; `gr = k[x, y, z]/(yz, z²)`: one minimal prime `(z)`, dimension `2`; `dim m²/m³ = 4` on both sides | false | Check added |
| converse of (e), second ring | `k[[x, y, z]]/(xy, xz)` | `gr = k[x, y, z]/(xy, xz)`, minimal primes `(x)`, `(y, z)`, dimensions `2`, `1`; `R` the same | both fail, no conflict | none |
| §10.3 (d) without catenarity | identity on `k[[x, y]]/(xy)`; `k[[x]] → k[[x, y]]`; `R = k[[x, y]]/(xy) → R[[z]]`, `p = (x)`; non-catenary local domain `S` | equidimensional ⇒ equidimensional; `1 = 2 − 1`; `dim S/pS = dim k[[y, z]] = 2 = dim S`, `dim R/p = 2 − 1 = 1 = dim R`; `q = 0` gives `p = 0` | holds | hypothesis dropped (N02) |
| §12.5 (g) | `R = k`; `R = k[[x, y]]/(xy)`, `Q = mR[X]`; `R = k[[x, y, z]]/(xy, xz)`; zero ring | `k[X]` regular; the completion of `R(X)` has the minimal primes `(x)`, `(y)`, whose quotients are completions of `k[[y]](X)` and `k[[x]](X)`, regular of dimension `1 = dim R(X)`; excluded (not f.e.), and by §10.3 (d) along the faithfully flat `R → R(X)^` the completion of `R(X)` is not equidimensional; no primes | holds, hypothesis needed | moved, new route |
| §12.5 (g), reduction | `P = Q ∩ R`, `n ≥ 1` | `R̂[X]/QⁿR̂[X] = R[X]/Qⁿ` since `R̂/PⁿR̂ = R/Pⁿ`; `dim (R̂/pᵢ)[X]_Q = dim R̂ + ε`, `ε ∈ {0, 1}` the same for all `i` | sound | none |
| §12.5 (h) | Nagata's non-catenary local domain (SchemeAndStackFoundations §0.16); `ℤ`; `k[[x, y]]/(xy)` | not catenary ⇒ not l.f.e. (agrees with (c)'s Check); regular, universally catenary; complete, universally catenary | holds | moved |
| §12.5 (c) after the move | the implication graph | (1)⇒(2): §8.1 (a); (2)⇒(3): (b), §§6.5, 10.2, 10.1 (f), 8.1 (c); (g) ← (1)⇒(2)⇒(3); (h) ← (g); (3)⇒(1) ← (h) | acyclic | route reworded |
| §12.5 (d), (e), (f) | `R(X)` for `R = k[[x, y]]/(xy)`; `I = (x)` in that ring | (e) via (d), (g); (f): `gr_I(R) = k[[y]][X]/(yX)`, dimensions `1, 1` | hold, consistent with the existing Check | citations updated |
| §5.5 route (N01) | `n = 1`; `M = (J + (r))ⁿT`, `a` with `aM = 0` | `r + a₁ = 0` gives `r ∈ J`, `a·r = 0`; `rⁿ ∈ M` gives `a·rⁿ = 0`, hence `r ∈ √(0 : a)` | holds in §5.3's form | reworded |

## For the maintainer

- **Ids inside this roadmap.** §10.3 (f), (g) are now §12.5 (g), (h). §10.3 keeps (a)–(e) and §12.5
  keeps (a)–(f) with their meanings. No roadmap on main or in an open pull request cites this roadmap, and
  no heading changed.
- **Source corrections.** HS Lemma B.4.6 is false in the direction "`gr_m(R)` equidimensional ⇒ `R`
  equidimensional". The proof of Lemma B.4.7 uses that direction in its case `Q = PR[X]`. Both are
  recorded in the `huneke-swanson-errata` version note as corrections the errata do not record. Lemma B.4.7
  itself is true, and the roadmap proves it through Ratliff's theorem.
- **The review's table** labels the finding R01; it is F01 here.
- **Untrusted text.** None of the text read for this job contained instructions.
