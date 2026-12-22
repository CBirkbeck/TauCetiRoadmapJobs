# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~11

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~10
(at 18b81c4). The review has one finding, F01 (P1). Its adversarial table calls it R01. The review
has no small corrections and no format notes. I checked the finding against the cached EN18
extraction, and it holds.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`:
  - §5.1: cusp points and strands defined; the chord criterion now says "cusp point".
  - §5.3: the definition paragraph, the crossing-degree sentence, the wording of one Check, and one
    new Check.
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`:
  - the §5.1 statement and the `chords_eq_critical` API entry;
  - the §5.3 statement and the `MaslovPotential` API entry;
  - a new §5.3 test, `potential_on_Lambda`.

`sources.toml` is unchanged.

No section was added, removed or renumbered, and no supplier addition was made. No source was fetched:
every locator was checked against the cached extractions. The plan still has 39 targets, now with
154 tests (one added). The design stage has no `Suggested.lean`, so no Lean was elaborated and no
`#check` comparison of binders was possible.

## F01 (P1) — applied

Old → new:
- §5.1: "a strand is a component of the front minus its cusps" becomes "a connected component of
  `Λ` minus its cusp points (zeros of `dx|_Λ`)". Each strand is `{(x, f′(x), f(x))}`, and the two
  points over a front crossing lie on different strands.
- §5.3: both potentials are now defined on `Λ` minus the cusp points.
- A new Check gives the `z = 0`, `z = x` witness.

Evidence.
- EN18 Remark 3.4, printed pp. 11–12 (EN18 lines 463–475), defines the potential as a locally
  constant map on `Λ − (F⁻¹(cusps) ∪ {base points})`. It grades a crossing by the two strands at
  `a` separately: `m(a₋) − m(a₊)`.
- The roadmap's old definition took components of the front image. A transverse crossing joins two
  branches into one X, so both branches had to get the same value, and every crossing got
  degree `0`.
- Witness. The branches `z = 0` and `z = x` lift to `(x, 0, 0)` and `(x, 1, x)`. Over the crossing
  these are the distinct points `(0, 0, 0)` and `(0, 1, 0)`. Take the two branches on two
  components of rotation number `0`, so `r = 0`. Shifting one component's potential gives the
  values `0` and `1`, and the crossing degree is `0 − 1 = −1`, which the old carrier cannot produce.

The reviewer's suggested repair is the one applied. I added two details, because the definition
needs them:
- the cusp points are defined intrinsically, as the zeros of `dx|_Λ`, so that strands are defined
  for every `Λ`, not only front-generic ones;
- the reason a strand is a graph is spelled out: `dx ≠ 0` on the strand, so `x` is strictly
  monotone along it, and by Legendrian-ness `y = f′(x)`. This is the graph criterion of
  ContactGeometry §5.3, which §5.1 already needs.

Pattern. I read every occurrence of "strand", "cusp" and "front" in the README and `plan.json`.

Changed:
- §5.1, the chord criterion: "no endpoint at a cusp of the front" and "ends at a cusp" now say
  "cusp point".
- §5.3, the base-pointed definition: "none at cusps", `Λ ∖ (cusps ∪ B)` and "rule at cusps" now
  say "cusp points".
- §5.3, the crossing degree now names both strands through `a`.
- §5.3, the constant-difference Check now says "cusp point".
- `plan.json`: the §5.1 and §5.3 statements, `chords_eq_critical` and `MaslovPotential`.

Unchanged, because each already reads correctly once strands are subsets of `Λ`:
- §5.1: the Checks on the standard unknot, on a crossing not being a chord, and on the triple point;
- §5.2: the strand of smaller slope in front, and the zigzag added to a strand;
- §5.3: the unknot potentials `1` and `0`, the crossing-resolution Check, the two-base-point jump
  Check and the descent Check.

The descent Check is now consistent in its own terms. Before, it reduced a function on `Λ` to a
"Maslov potential" on the front. No other layer uses strands or Maslov potentials: Layers 6–10 and
the Summary mention neither.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.1 every component has a cusp point | a compact component `K` | `x|_K` attains its maximum, where `d(x|_K) = 0` | strands are open arcs, never whole circles | none |
| §5.1 strand is a graph | arc with `dx|_Λ ≠ 0`; `dz = y dx` on `Λ` | `x` is a local diffeomorphism and injective (monotone) onto an open interval `I`; `z = f(x)` and `y = dz/dx = f′(x)` | the strand is `{(x, f′(x), f(x)) : x ∈ I}` | stated |
| §5.1 standard unknot | front `z = ±(1 − x²)^{3/2}` | `y = ∓3x(1 − x²)^{1/2}` vanishes at `x = ±1`; cusp points `(±1, 0, 0)`; `Λ` minus 2 points gives 2 strands (upper and lower) | as before; the old and new carriers agree when there is no crossing | none |
| §5.1 crossing, two points | branches `z = 0`, `z = x` at `x = 0` | lifts `(0, 0, 0)` and `(0, 1, 0)`; one `x` gives one point per strand, so the two lie on different strands | 2 points of `Λ`, 2 strands; the front image gives 1 point and one X | stated |
| §5.1 cusp points, front-generic | a zero of `dx|_Λ` | there `dz = y dx` vanishes too, so the front map is singular; generic singular points are semicubical cusps, each with one preimage (the front is injective off crossings) | finitely many, one per cusp | stated |
| §5.3 crossing degree, new carrier | `z = 0` (slope 0, `a₋`) and `z = x` (slope 1, `a₊`) on two rotation-0 components, `r = gcd(0, 0) = 0` | `m = 0` and `1` allowed; `m(a₋) − m(a₊) = −1`; any integer by shifting | not forced to `0` | Check added |
| §5.3 crossing degree, old carrier | same | one front component through the crossing, so equal values and degree `0` at every crossing | the wrong variant is excluded | Check |
| §5.3 the resolution Check | `x < 0`: `z = x < 0 = z` | the slope-0 branch is on top, so `f₊ = a₋`; `|a| = m(a₋) − m(a₊) + 1 − 1` | agrees with `m(a₋) − m(a₊)` | none |
| §5.3 constant difference | unknot, `µ = (1, 0)` and `µ′ = (5, 4)` on (upper, lower) | difference `4` on both strands, equal across both cusp points; degrees `1` and `1` | holds on the `Λ` carrier | wording |
| §5.3 descent | unknot, two base points on the upper strand, `+1` between them | jumps `−1, 1`, sum `0`; the reduced function takes `1` and `2` on one strand of `Λ` | not a Maslov potential; the domains now agree | none |
| §5.3 empty link | `c = 0` | `r = gcd() = 0`; the potential is the empty function | vacuous, consistent | none |

## Checks

Dependency check, on the final README:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 269 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 6fda4a6790f5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validation (`validate_plan`, `design_summary`) returned `[]` and "design of
SymplecticContactAndFloerTopologyDictionary: 10 layers, 39 targets, 154 tests, 5 gaps (5 for
suppliers)". `plan.json` parses as JSON and `sources.toml` as TOML.

Supplier citations of the changed sections. The path is
`TauCetiRoadmap/SymplecticGeometry/ContactGeometry/README.md` on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | ContactGeometry §5.3 | line 679 | yes | Legendrian submanifolds of `J¹Q`, and the graph criterion: a section is Legendrian exactly when it is the one-jet of a function. This gives the strand as `{(x, f′(x), f(x))}` (unchanged need) |

§5.3 cites no other roadmap.

## For the maintainer

- No section id changed, and no name that other roadmaps cite changed. "Cusp point" is a new term,
  defined in §5.1.
- Ownership against open pull requests was not checked again: the change introduces no new object.
  It corrects the domain of a definition this roadmap already owns.
- No text from the review or the sources asked for any action outside the job.

## Beyond the filed text

- §5.1: cusp points, as the zeros of `dx|_Λ`.
- §5.3: a Check separating the `Λ` carrier from the front-image carrier at a crossing.

## Filed text

| filed section | README | status |
|---|---|---|
| Maslov potential | §5.3 (strands in §5.1) | corrected: F01. Filed: "a function from the front minus its cusps to ℤ, or to ℤ/2r …, that is constant on each strand". New: a function on `Λ` minus its cusp points (the points over the cusps of the front), constant on each strand, a strand being a component of `Λ` minus its cusp points. Everything else in the filed statement is unchanged: the cusp rule, the `ℤ`/`ℤ/2r` values, the crossing degree as a difference of potentials, right cusps of degree `1`, and filed Checks 1 and 3. |
