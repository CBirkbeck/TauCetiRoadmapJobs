# Repair report: FIX-PKG-TwistedBundlesAndHermitianPencilsPartIII~2

Review settled: REV-PKG-TwistedBundlesAndHermitianPencilsPartIII. It has three findings (F01–F03),
two small corrections (C01, C02) and no format notes. Its tables call the findings R01–R03; they are
F01–F03 here.

Files changed:

- `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`
- `packages/TwistedBundlesAndHermitianPencilsPartIII/additions/proper-excision.md`
- `packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml` (one folder added to the OAI26lib locator)

`Suggested.lean`, `metadata.toml`, `additions.json`, `design/plan.json` and the other two units are
unchanged.

## F01 (P2) — not actionable in this package: the section check refuses every §-signed citation of TwistedBundlesAndHermitianPencilsPartII until that roadmap is on main or in an open pull request

No edit. The citations stay in the form `TwistedBundlesAndHermitianPencilsPartII 1.2` on the *Needs:*
lines and in the Dependencies paragraphs. The finding is right that house style wants `§`. But that
repair fails a blocking gate of this package, and its factual claim that the edges are lost does not
hold. Evidence:

- **Gate.** Part II is not on content main and has no roadmap pull request (`roadmaps list` shows
  only #7673, #7685 and #7710 of the family). It is only a board package, line 308 of the merge order.
  I ran the section check on two scratch copies: the unchanged README as a
  control, and a copy with `§` restored on two lines.
  - The control copy gave `0 finding(s) against daa34787d2ff`.
  - With `§` on the two `§§1.2 and 3.1` lines only, it gave
    `sections: 18 finding(s) against daa34787d2ff`. The findings were blocking lines such as
    `UNRESOLVED: …/README.md:643: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name`.
    The 18 lines cover every Part II citation on a *Needs:* line: those of 20.5, 21.1, 21.3,
    21.4, 22.3, 23.1, 23.2 and 25.1. Line numbers in this section are those of the README before
    this round's edits.
- **Edges.** In that probe the tool also reported lines that were still bare (673, 729, 730, 766, 767,
  840, 1042, 1263–1266) as `TwistedBundlesAndHermitianPencilsPartII §<id>`. So it reads a bare id
  after the roadmap's name as that roadmap's section once the name resolves. This roadmap's own ids
  are 17.1–25.1, so no bare Part II id (1.1–4.3) can be taken for one of its own.
- **Dependency check.** It gives `74 roadmaps, 270 edges, 0 problem(s)` for the bare README and for a
  copy with all 34 bare citations signed (18 on *Needs:* lines, 16 in Dependencies paragraphs).

Settling this needs Part II to become readable: a content pull request for it, or a gate that reads
board packages. Neither is in this package. Board packages DimensionModulesAndDefinableSubspaces and
ContinuousRankLatticesAndFiltrationsPartIV use the same bare form for a supplier that exists only as
a board package. The signs go back once Part II's pull request exists; the citations to change are
the 18 on the *Needs:* lines of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1, and the
16 in the Dependencies paragraphs of Layers 2 and 3.

## F02 (P2) — applied

`additions/proper-excision.md`, route of §F.2.8:

- Old: "topological invariance (§F.0.4) leaves only `K_x̄` in degree 0".
- New: "topological invariance (§F.0.4) identifies `RΓ(g⁻¹(x̄), g^*K)` with the complex `K_x̄`, in
  its own degrees: the fibre adds no higher direct images".

Same pattern in that route: "bijective on stalks" became "quasi-isomorphism"; "the cohomology of the
geometric fibre" became `RΓ(g⁻¹(x̄), g^*K)`; "cartesian" became "homotopy cartesian". The D⁺
statement is unchanged. No other place repeats the slip: the README's §F.2.8 contract and the routes
of 17.4 and 18.2 apply the statement to `ℤ/n` only.

## F03 (P2) — applied

The 20.4 Check now opens "If the base curve C has a place". It allows e ≥ 1 evaluations at distinct
places "for any e ≥ 1 such that C has e places", and gives `0 ≤ 0·e`.

New negative-control Check: over ℝ the conic `u² + v² + w² = 0` is a base curve with no place. A
dilated family over it, even one with deg Δ = 0, has no evaluation and so no travel.

Same pattern, two other places:

- Layer 2 Examples: "when the base curve has a place (as ℙ¹ always does)".
- Layer 3 Examples: the constant family of U is taken "over ℙ¹, which has places".

## C01 — no edit (remark)

The remark is correct. §5.14 stays this package's id: it is the next free id of SchemeAndStackFoundations
Layer 5 on main, and the worker's check refuses any other. Pull request #6898 and the board package
DonaldsonThomasTheoryDictionary also add a §5.14. The second to merge renumbers its addition and its
citations. This package cites §5.14 in 21.1, 21.2, 21.4, 22.4, Conventions (iv), Downstream
consumers, Scope and ownership and Exact supplier contracts.

## C02 — applied

I checked the claim at OAI26lib commit 25d68c0. In `NumberTheory/Transcendence/Geo/Proj/Line.lean`,
`LineBundle.Reg` means that every germ of the section lies in the line bundle's sheaf, and
`regAt_zero` proves that the zero section satisfies it (extraction lines 42–44 and 95–98). In
`SurfaceDeformation/Sprout.lean`, the fields `reg` and `lift` ask exactly this of `y` and `u`
(lines 25–35).

- 21.1 Locator: "asks y regular … only for regular u; under the hypotheses of 21.2 it has the same
  objects" became: sections are ambient functions satisfying the sheaf-membership predicate Reg
  (which the zero section satisfies), not the regularity of Conventions (iii). So the lifting and
  uniqueness clauses are the universal property.
- 22.3 Locator: "rather than over all dilatations" became "which are the dilatations of 21.1 with
  sections represented through its predicate Reg".
- `sources.toml`: `Geo/Proj` added to the OAI26lib folder locator.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §F.2.8 route, x̄ ∉ Z | X = X′ = Spec k̄, g = id, Z = ∅, K = ℤ/2 placed in degree 1 | K_x̄: H¹ = ℤ/2, H⁰ = 0; RΓ(g⁻¹x̄, g^*K): H¹ = ℤ/2, H⁰ = 0; the map is the identity on H¹; the Z-corners are 0 | square homotopy cartesian; the old sentence would put the stalk in degree 0, which is false here | sentence rewritten |
| §F.2.8 route, x̄ ∉ Z, inseparable fibre | g = Spec k(t^(1/p)) → Spec k(t), x̄ over the generic point | g⁻¹(x̄) = Spec(k(t^(1/p)) ⊗ k(t)^sep), one point, universally homeomorphic to x̄; RΓ = K_x̄ by topological invariance | quasi-isomorphism, as stated | none |
| §F.2.8 route, x̄ ∈ Z | normalisation ℙ¹ → nodal cubic, x̄ the node, K = ℤ/n | stalks: K = ℤ/n, Ri_*i^*K = ℤ/n, Rg_*g^*K = RΓ(2 points) = (ℤ/n)², corner on E = (ℤ/n)²; the right map is the identity | homotopy fibre of ℤ/n → (ℤ/n)² ← (ℤ/n)² with an isomorphism on the right is ℤ/n: cartesian | wording only |
| 20.4 Check | C = ℙ¹_k, any k, place 0, e = 1; C = ℙ¹ with places 0, ∞, e = 2 | deg Δ = 0 ≤ 0·1 and ≤ 0·2; φ at 0 is allowed (travels do not separate φ's point from the σ_i) | travel of cost 0 | Check qualified |
| 20.4 negative control | k = ℝ, C : u² + v² + w² = 0 | smooth (gradient 2(u, v, w) vanishes only at 0), irreducible, C(ℝ) = ∅ (a sum of real squares is 0 only at 0); number of places 0, so no evaluation and no e ≥ 1 | no travel for any κ, though deg Δ = 0 | Check added |
| Layer 2 Examples | ℙ¹; the real conic | places 0, ∞ give cost 0; no place gives no travel | as now stated | qualified |
| Layer 3 Examples | U smooth, constant family of U over ℙ¹, identity data at n = 1 | travel from (U, R_S, 0) with e = 1 at place 0; all groups with ℤ/1 are 0 | sufficient at n = 1 | "over ℙ¹" added |
| 21.1 Locator | zero section of O on Spec ℝ | Reg: true (`regAt_zero`); nonzerodivisor: false | the two notions differ, as now stated | note rewritten |
| 21.1 Locator | Sprout fields against 21.1 | w ↔ s∘f = r∘b; eq ↔ f^*x = b^*δ·y; reg ↔ y a section of f^*L ⊗ b^*Δ⁻¹; ext ↔ uniqueness; lift ↔ existence for every Z | same universal property | none further |
| 22.3 Locator | Deep against 22.3 | C a base curve; good(δ) nonempty; δ = (r^*g)^N on V ⊇ bad(δ); f affine; b flat and locally of finite type; Sprout; E cut out by y; (n : k) ≠ 0 excludes n = 0 and n = char k | same quantifiers | note rewritten |

## Suggested.lean

No declaration changed and none exists. The file states no theorem; its docstring says why. The
`#check @name` comparison has nothing to compare.

## Checks

Elaboration, run from the content checkout on the final file:
`lake env lean packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` exited 0 with no
output. Both imports had their object files, so nothing was built.

Dependency check on the final README:

```text
depcheck: 74 roadmaps, 270 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 0 finding(s) against daa34787d2ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failure was listed for this round.

## For the maintainer

- No name that another roadmap cites has changed. No section id, no Lean name and no supplier
  citation changed.
- The §F.2.8 unit changed only in its route. The worker's placement check reads its heading and id,
  which are unchanged.
- F01 waits on TwistedBundlesAndHermitianPencilsPartII getting a content pull request. Then its 34
  bare citations take `§` again: 18 on the *Needs:* lines of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1,
  23.2 and 25.1, and 16 in the Dependencies paragraphs of Layers 2 and 3.
- The OAI26lib files read for C02 were fetched through the sources service into a scratch manifest.
  The package manifest's OAI26lib entry keeps its key, URL and hash; only its folder locator gained
  `Geo/Proj`.
- Ownership against open pull requests: no new construction was introduced, so no new check was
  needed.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| §18 (its Needs: proper excision, ECF §F.2.1 "with the addition") | EtaleCohomologyFoundations §F.2.8 unit | moved, as before. The route sentence now agrees with the filed stalkwise argument ("the geometric fibres of g are universally homeomorphic to a point"); the statement is as filed |
| §20 | 20.4 Checks; Layer 2 Examples | same for §20(a)–(d); only a Check and an example outside the filed text changed |
| §21 | 21.1 Locator | same for §21(a); only the Locator note on the source's representation changed |
| §22 | 22.3 Locator | same for §22(c); only the Locator note changed |

The Layer 3 example touches no filed statement.

## Beyond the filed text

- The negative-control Check of 20.4 (a base curve over ℝ with no place has no travel).
- The source description of the predicate Reg in the Locators of 21.1 and 22.3, read at OAI26lib
  commit 25d68c0.

## Doubts about the filed text

None new.
