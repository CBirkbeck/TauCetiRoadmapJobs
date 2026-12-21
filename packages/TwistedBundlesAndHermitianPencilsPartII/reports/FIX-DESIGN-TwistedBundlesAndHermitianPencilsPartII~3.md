# Repair report: FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartII~3

One review is settled here: REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII~2. It has:
- one finding, F01 (P2). Its adversarial table calls the same item R01;
- four small corrections, C01–C04;
- one format note, N01.

All six are applied.

Files changed:
- `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`
- `packages/TwistedBundlesAndHermitianPencilsPartII/design/plan.json`

`sources.toml` is unchanged.

## F01 (P2) — applied

**Old.** The 2.2 Check said that projecting the quadric from a point is "branched along a conic", for every algebraically closed k.

**New.**
- The fibre is cut out by s²·F(P) + s·B(P, v) + F(v).
- In characteristic ≠ 2 the branch locus is the conic B² = 4·F(P)·F(v).
- In characteristic 2, B is alternating, so the cover is separable but branched along the line B(P, v) = 0.
- For a general flag (2.2(a)), S is a sheet of degree 2 in every characteristic.

**New negative control.** The quadric t² + xt + yw in characteristic 2 is added as a Check, with the matching `plan.json` test `quadric_char_two_flag_must_be_general`.

**Pattern sweep.** I re-checked every Check and Example of a section with no hypothesis on the characteristic. These hold in characteristic 2 too, so none changed:
- the O(2) Check;
- the T² − x² control (in characteristic 2 its spectral cover is the double plane (T − x)², with the same double line D_X);
- the Layer 2 quadric Example;
- the Checks of 2.1, 2.3, 3.1, 3.2 and 4.3.

## C01 (small correction) — applied

**Old.** "Placed after the sections other roadmaps earlier in the merge order add…", which covered ResolutionInPositiveCharacteristic. That roadmap is at line 461 of the merge order, after TwistedBundlesAndHermitianPencils (line 307).

**New.** "RankGapsOnThickCrosses, earlier in the merge order, adds AlgebraicModuliForArithmeticGeometry §§1.8–1.10, and ResolutionInPositiveCharacteristic adds SchemeAndStackFoundations §4.26."

The reviewer's wording "an open roadmap" is left out, because the README must stay timeless.

## C02 (small correction) — applied

In 3.1:
- (a): a gauge is a pair (L_g, t_g), and its isomorphism classes form the commutative monoid.
- (c): the ink is a pair, not only its class, because the marks are sections of L_g.
- The API bullet now reads "Isomorphism classes of gauges form a commutative monoid; pullback induces a monoid homomorphism".

`plan.json` 3.1 and the API entry `Gauge.instCommMonoid` are mirrored.

Verified: Aut(L, 0) = Γ(S, O^×), and on Spec k that is k^×. So a class does not determine L_g up to unique isomorphism.

## C03 (small correction) — applied

3.2(d) gains "; one may take B = ℙ¹_k, φ = (1 : 0) and ψ = (0 : 1)", mirrored in `plan.json`.

This is what the route builds:
- ℙ¹_k is smooth, projective and integral of dimension 1;
- at φ the pencil restricts to base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A;
- ψ is symmetric.

## C04 (small correction) — applied

In the SchemeAndStackFoundations §4.28 addition:
- **Old Needs line:** "§§4.13 and 5.9 (ampleness and Serre vanishing on projective schemes), and the references above".
- **New Needs line:** "§4.13 (Serre's criterion); Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`".

The `plan.json` gap detail is mirrored.

Evidence:
- §4.13 on main states Serre's criterion (`…_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`).
- §5.9 is the intersection pairing.
- `IsAmple` is at `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140`.
- The statement of (a) already carries StacksVarieties Lemma 0FD9.

## N01 (format note) — applied

- **Convention (i).** Old: "were filed for schemes in universe 0, the universe in which the formal library states them". New: "The formal library states the statements §§7–16 … for schemes in universe 0".
- **Downstream consumers.** Old: "(the statement filed there as its §7)". New: "(its §7)".

No other "filed" remains in the README or in `plan.json`.

## Checks

Dependency check (`gate --candidate`):

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 262 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- **`roadmaps resolve`** gives two leads: AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27. Both are this roadmap's planned supplier additions (gaps `avb-spectral-covers` and `ssf-blowup-embedding`). There are no unresolved Lean names.
- **`plan.json`**: `validate_plan` returns `[]`. `design_summary` reports 4 layers, 10 targets, 34 tests (33 before) and 4 gaps. The file is still written with indent 1 and a trailing newline.
- **Lean**: at the design stage there is no `Suggested.lean`, so there was no elaboration and no `#check` audit.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SchemeAndStackFoundations §4.28 addition | SchemeAndStackFoundations §4.13 | yes, main | yes | Serre's criterion: normal ⇒ (S₂) |
| SchemeAndStackFoundations §4.28 addition | Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` | yes, pin | yes | ample line bundle class |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 quadric Check, characteristic ≠ 2 | F = t² + xt + yw, P = (0:0:0:1) | F(P) = 1, B(P, v) = 2t + x; the discriminant (2t + x)² − 4F(v) = x² − 4yw is unchanged by v ↦ v + sP | a smooth conic | sentence restricted to characteristic ≠ 2 |
| 2.2 quadric Check, characteristic 2 | same F over 𝔽̄₂ | ∂F = (t, w, y, x), so F is smooth; F(P) = 1; the fibre is s² + s·x + F(v); B(P, ·) = x ≠ 0 and B(P, P) = 0 | branch locus is the line x = 0; separable, since x ≠ 0 generically | characteristic-2 clause added |
| char-2 control, this flag | c_Y: x = y = 0; c_W: x = w = 0; the curve {x = 0} | both corners give t² = 0, a single double point; D_S = {t² = yw} has gradient (w, y, 0), so it is smooth, and k(D_S) = k(y/w)(√(y/w)), so it is purely inseparable over the line | no sheet; corner fibres not étale | new Check |
| char-2 control, y as first coordinate | D = {y = 0} | t² + xt = t(t + x); the two lines meet at (x:w:t) = (0:1:0), and y = 0 is the tangent plane there (∇F = (0, 1, 0, 0)) | D not smooth | in the Check |
| 3.1(a), pairs against classes | (O, 0) on Spec k; (O(1), x) on ℙ²_k | Aut(O, 0) = k^×; Aut(O(1), x) = {v ∈ k^× : vx = x} = {1} | a class is not rigid when t = 0 | ink is a pair; the monoid is on classes |
| 3.2(d), ℙ¹_k clause | d = 2: A the cone, Z the endpoint quadric | ℙ¹_k is smooth, projective, integral, dim 1; at φ, base(a^A) + (P_A − base(a^A)) + (T² − T²) = P_A; δ(φ) = 16, δ(ψ) = −16, both nonzero in characteristic ≠ 2 | holds | clause added |
| §4.28 (b) needs | X_k̄ normal, connected, dimension ≥ 2 | (S₂) gives depth ≥ min(2, dim O_{X,x}) = 2 at closed points of an integral X of finite type | §4.13 suffices; §5.9 is unused | needs line corrected |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (i) | Convention (i) | reworded (N01; the universe-0 case is kept beside the general one, as before) |
| §10 | 2.2 | statements unchanged; only a Check changed and a Check was added (F01), and the filed §10 has no Checks |
| §10 Needs, the addition after `bertini_smoothness` | SchemeAndStackFoundations §4.28 addition | statement same; Needs line corrected (C04) |
| §12 | 3.1 | reworded: a gauge is a pair, as filed, and its isomorphism classes form the monoid (C02) |
| §13 | 3.2 | (d) same as filed, plus an added clause (C03) from which the filed statement follows |
| closing paragraph, "Relation to Part III and to DCS" | Downstream consumers | reworded (N01) |

## Beyond the filed text

- The characteristic-2 negative control in the 2.2 Checks.
- The clause "B = ℙ¹_k, φ = (1 : 0), ψ = (0 : 1)" in 3.2(d). The filed route of §13(d) already builds it.
- Tau Ceti `LineBundleClass.IsAmple` on the Needs line of §4.28.

## Doubts about the filed text

None.

## For the maintainer

- **SchemeAndStackFoundations §4.26.** The Scope prose and the Placement line still name §4.26, which ResolutionInPositiveCharacteristic adds.
  - Only open pull request #7690 defines that id, and it is later in the merge order than this roadmap.
  - It is named for numbering only. No section needs it, and the dependency check shows no edge to it.
  - If this roadmap merges first, the worker's id rule fixes the final ids of §§4.27–4.28: the second to merge renumbers.
- **Pull-request description.** The reviewer suggests that the pull request's description name both open roadmaps, RankGapsOnThickCrosses and ResolutionInPositiveCharacteristic. I may not edit that text.
- **Names and ownership.** No section id, Lean name or name cited by another roadmap changed. No construction was added, so the repair raises no ownership question.
- **Sources.** Nothing was fetched, and no `needs-references.toml` was written.
