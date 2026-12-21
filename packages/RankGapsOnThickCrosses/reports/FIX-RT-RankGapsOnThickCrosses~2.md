# FIX-RT-RankGapsOnThickCrosses~2

Repair of red-team round 2, passes a and b. Both passes accept the roadmap and raise no finding
(no R or F item). Between them they list five small corrections and six format notes. Two of the
corrections overlap with notes of the other pass and are settled once below. Every item has its own
section, although only disputed items need one.

Files changed: `packages/RankGapsOnThickCrosses/README.md` only.

Unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json`
and every unit under `additions/`.

## RT-RankGapsOnThickCrosses~2a/C01 (small correction) — applied

Verified against the head of the open pull request that adds
`TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`:
- its first part is the ℓ-adic Kummer theory of `H²(X, 𝔾_m)` and cites no section of this roadmap;
- it plans Hermitian pencils for its Part II, and twisted bundles on this roadmap's cochain model
  for its later parts (its "Section ids" paragraph);
- it places carried classes, pair classes and pointings in "TwistedBundlesAndHermitianPencils,
  Part IV … the first part of it that uses them" (its Scope and ownership).

Old → new:
- Summary: "continuations RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencils …" →
  "RankGapsOnThickCrossesPartII and the later parts of TwistedBundlesAndHermitianPencils, whose
  first part treats the ℓ-adic Kummer theory of the Brauer group, …".
- Downstream consumers: the line for the first part is deleted. Its inputs (§§2.2, 2.8 and the
  Conventions) go to the Part IV line, which now reads "Layer 1, §§2.1–2.3 and 2.7–2.8 and the
  Conventions, for its pair classes, pointings and positive-rank twisted bundles".
- Not in this roadmap, *Readout*: "subject of the proposed TwistedBundlesAndHermitianPencils" →
  "… TwistedBundlesAndHermitianPencilsPartIV".

Same pattern: the opening of Downstream consumers called every listed roadmap a continuation "of
this one". It now reads "of this roadmap or of the series that TwistedBundlesAndHermitianPencils
opens". No other place names that roadmap; I grepped the README, `Suggested.lean` and the units.

## RT-RankGapsOnThickCrosses~2a/C02 (small correction) — applied

Verified. In characteristic 3, `(t + 1)³ − (t + 1) − 1 = t³ + 1 − t − 2 = t³ − t − 1`. The cubic
takes the value 2 at each of `0, 1, 2`, so it is irreducible. The translation therefore fixes the
closed point `V(t³ − t − 1)`, and also the generic point.

Old → new (§1.3 Check): the title "need not fix any point" → "need not fix its rational points".
I added the parenthesis "(it fixes the closed point `t³ − t − 1`, since … in characteristic 3)".

I kept the author's example and took the reviewer's first option. The marked points of a panel are
rational points, so a statement about rational points is the relevant contrast.

## RT-RankGapsOnThickCrosses~2a/C03 (small correction) — applied

Verified. §1.3 requires a tilt of a panel to fix the marked points. In the conic panel of §1.3 the
marked points are `t/s = u` with `u⁸ = 1`. Over `𝔽₃` the Frobenius `u ↦ u³` fixes `u` exactly when
`u² = 1`. So it fixes `±1` and moves the other six points.

Old → new (Layer 1, first Example):
- "conics defined over a finite field `𝔽`" gains "with the eight marked points `𝔽`-rational".
- "The `p^n`-power Frobenius over `𝔽` is the tilt" → "For `p^n` a power of `#𝔽`, the `p^n`-power
  Frobenius over `𝔽` is the tilt".
- A closing sentence works the conic panel of §1.3 out: `𝔽 = 𝔽₉`, and `n₀ = 2` serves in §1.4(ii).

Same pattern: two other places use a Frobenius over a field of definition, and both are sound.
- The route of §1.4(ii) descends the sections `σ`, so the marked points are rational over the
  model's field.
- The §1.4 Check is a coordinate flag, not a panel, so it has no marked points to fix.

## RT-RankGapsOnThickCrosses~2a/N01, RT-RankGapsOnThickCrosses~2b/C02 (format note; small correction) — not actionable in this package: whichever change merges second renumbers its addition

Both passes say that nothing in this package changes now. The overlap report agrees:
- SchemeAndStackFoundations §§0.32–0.34 are also added by an open revision of that roadmap;
- SchemeAndStackFoundations §2.26 is also added by the open pull request of
  TwistedBundlesAndHermitianPencils.

By the rule for two adders of one id, the second to merge renumbers its addition and its
citations. The worker does that at the port. No edit of this package settles it in advance.

## RT-RankGapsOnThickCrosses~2a/N02 (format note) — applied

Old → new:
- §6.1: "A *reservoir with data `(b, T, ρ)`* is" → "…, for `b ∈ ℤ` and `T ∈ ℕ`, is".
- §6.3: "*evaluation-good with data `(A, T)`* if" → "…, for `T ∈ ℕ`, if"; and "`m ≤ 4`" →
  "`m ∈ ℕ` with `m ≤ 4`".

These types agree with the rest of the roadmap:
- `b` is an integer bound (§2.6, and `HasBound` in the unit 1.8);
- §6.2(iii) already takes `b ∈ ℤ`;
- `t^T` needs `T ≥ 0`.

## RT-RankGapsOnThickCrosses~2a/N03, RT-RankGapsOnThickCrosses~2b/C01 (format note; small correction) — applied

Verified: badness is defined for a level (`L` is bad at `x`).

Old → new (§2.8 Check): "no class is bad anywhere" → "it is bad at no `x`, since `1^x = 1 = curv 1`".

## RT-RankGapsOnThickCrosses~2a/N04 (format note) — applied

Old → new (§2.8): "Through §2.7, this is a `μ_N`-gerbe …" → "Read through the bridge of §2.7,
which no statement of this section uses, this is a `μ_N`-gerbe …".

The sentence is the filed parenthetical "(Through (g): …)" and is an interpretation. Listing 2.7 in
the *Needs:* line would add a scheduling edge that no statement of §2.8 uses, so I marked the
sentence as an interpretation instead.

## RT-RankGapsOnThickCrosses~2b/N01 (format note) — applied

Old → new (§6.3 route, first bullet): "along `ι_{qA}` with `q = 1` and `K = H|_{D_{qA}}`" → "along
`ι_{qA}` with `K = H|_{D_{qA}}` and exponent 1 there". The letter `q` now means only the scale of
the board. No other place writes "`q = 1`" for the exponent of §3.1(vii); the only other
"`q = 2`", in §2.9, is a scale.

## RT-RankGapsOnThickCrosses~2b/N02 (format note) — not actionable in this package: it concerns the port

The note itself places the change at the port, "once the units are in their suppliers". In a
package the section check reads the suppliers on main without this package's units. A *Needs:*
line citing `SchemeAndStackFoundations §2.27` and the like therefore comes back `UNRESOLVED` and
blocks.

That is why the *Needs:* lines use the layer form, and the table "Where the inputs of each section
are stated" gives the numbers. When the port has applied the units, the numbers can replace the
layer form.

## Checks run

- `lake env lean packages/RankGapsOnThickCrosses/Suggested.lean`, run from the content checkout:
  exit 0, no output.
  - The file is unchanged and declares nothing, so the mechanical `#check @name` comparison had
    nothing to compare. Nothing changed.
  - The Lean file of the unit 1.8 is unchanged.
- Dependency check: `depcheck: 68 roadmaps, 250 edges, 0 problem(s)`. There is no UPWARD, CYCLE or
  `moved:` line.
- Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve`: four leads, the same as before the round. All are units of this package:
  SchemeAndStackFoundations §§2.27–2.29 and HeightsRationalPointsAndObstructions §2.30. No Lean name
  is unresolved.
- Ownership: the only ownership question this round touched was who uses the cochain model, pair
  classes and pointings. I read the text that answers it, the TwistedBundlesAndHermitianPencils
  README at its open head (above). No ownership changed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.3 Check, translation `t ↦ t + 1` | `𝔸¹` over `𝔽₃` | rational points `0 ↦ 1 ↦ 2 ↦ 0`; `t³ − t − 1` takes `2, 2, 2` at `0, 1, 2`, so it is irreducible, and `(t + 1)³ − (t + 1) − 1 = t³ − t − 1` | moves the rational points, fixes one closed point and the generic point | 2a/C02 |
| Layer 1 Example, Frobenius over `𝔽` | conic panel of §1.3, `p = 3` | `μ₈ ⊂ 𝔽₉^×` (`9 − 1 = 8`); `u³ = u` iff `u = ±1`; `u⁹ = u` on `𝔽₉`; points `(1 : u : u²)` | over `𝔽₃` the Frobenius moves six marks; over `𝔽₉` it fixes all eight; `n₀ = 2` | 2a/C03 |
| Layer 1 Example, general form | `#𝔽 = p^f`, `p^n` a power of it | the `p^n`-Frobenius over `𝔽` is `𝔽`-linear, fixes `𝔽`-points, rank `p^{2n}`, contractive (§1.4(i)) | a tilt of the panel | 2a/C03 |
| §2.8 Check | `N = 1` | `g^1 = 1` gives `g = 1` and `c = 1`; `g^x = 1 = curv 1` for every `x ∈ ℤ` | bad at no `x` | 2a/N03 |
| §6.1 reservoir data | `T = 0`; `b < 0` | `T = 0`: `E` evaluation-complete for `O`, `H¹(E) = 0` twice; `b ∈ ℤ` as in §2.6 and §6.2(iii) | well typed; §6.2(iii) supplies `b ∈ ℤ`, large `T ∈ ℕ` | 2a/N02 |
| §6.3 evaluation-good, `m` | `m = 0, …, 4` | `H^{3mT}` with `3mT ∈ {0, 3T, …, 12T}` | as before, now typed | 2a/N02 |
| §6.3 route, §3.1(vii) | `g = ι_{qA} : D_{qA} → X`, `K = H|_{D_{qA}}`, exponent 1 | `ι^*H ≅ K¹`, bound `1·(b + C′) = b + C′`, `C′ = C′(K)` depends on `A` | true | 2b/N01 |
| Downstream consumers, Part IV | TwistedBundlesAndHermitianPencils at its head, Scope | pair classes, pointings and Gabber's theorem in cochain form are all in its Part IV; its first part uses no section here | the line now matches | 2a/C01 |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2(h) lifting and levels | §2.8 | reworded: the filed parenthetical "(Through (g): …)" is kept and marked as an interpretation that no statement uses (2a/N04) |
| §6(a) pools, evaluation, reservoirs | §6.1 | reworded: the types `b ∈ ℤ`, `T ∈ ℕ` are stated (2a/N02) |
| §6(c) shadows and vacuum | §6.3 | reworded: `T ∈ ℕ` and `m ∈ ℕ` are stated (2a/N02); the route of the same section is clarified (2b/N01), with no filed statement changed |

No other filed section was touched. The §1.3 Check, the Layer 1 Example, the §2.8 Check, the
Summary's list of continuations, the Downstream consumers and the scope list are not filed text.
The filed text names no TwistedBundlesAndHermitianPencils.

## Beyond the filed text

- The worked field `𝔽 = 𝔽₉` and `n₀ = 2` in the first Example of Layer 1.
- The fixed closed point `t³ − t − 1` in the translation Check of §1.3.

## Doubts about the filed text

None.

## For the maintainer

- No Lean name changed, no section id changed, and no supplier edge changed. The units keep their
  ids and slugs.
- `design/plan.json` (summary field) still says "continuations RankGapsOnThickCrossesPartII and
  TwistedBundlesAndHermitianPencils", and still lists a consumer record for the first part of
  TwistedBundlesAndHermitianPencils. This round may edit only that file's `gaps` list, so both stay.
  The README is the roadmap.
- Questions the passes put to the author were left as asked; none is a finding:
  - §5.1: does the route's constant absorb the lower bound on `b` for nonzero bundles? The headline
    asserts only that some `C` exists. For a nonzero bundle of bound `b`, `M(b + C₀)` and
    `M^∨(b + C₀)` are both globally generated, so their degrees on a curve force `b ≥ −C₀`, and the
    existence statement stands.
  - Unit 2.27: the universe lift of `H^q`.
  - §2.7(iii): the carrier of SchemeAndStackFoundations §2.15.
- No text in the reviews or the sibling roadmaps asked for any action outside this job.
