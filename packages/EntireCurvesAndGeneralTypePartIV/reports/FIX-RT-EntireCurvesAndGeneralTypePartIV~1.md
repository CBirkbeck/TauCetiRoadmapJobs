# FIX-RT-EntireCurvesAndGeneralTypePartIV~1: repair report

Reviews: RT-EntireCurvesAndGeneralTypePartIV~1a (needs_changes: one finding F01 (P2), corrections C01–C03) and RT-EntireCurvesAndGeneralTypePartIV~1b (accepted: corrections C01–C04, format note N01). No two items overlap. Only `README.md` changed. `Suggested.lean`, `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-EntireCurvesAndGeneralTypePartIV~1a/F01 (P2) — applied

Downstream consumers: "17.1(d), 17.2 and 17.3 … any subset of ℂ^N ∖ {0}" → "17.2 and 17.3 … any subset of ℂ^N ∖ {0}, and 17.1(d) about discs in any closed homogeneous set." The reviewer's witness, recomputed, is now a negative-control Check of 17.1(d): S = {(w, w²) : w ≠ 0}, X = (z, z²), no pair (p, X̃).

## RT-EntireCurvesAndGeneralTypePartIV~1a/C01 (small correction) — applied

18.4, first bullet: I_x is named "the ideal of the Remark of EntireCurvesAndGeneralType §2.2", which the base design states. §2.2 is added to the Needs line of 18.4, to the Dependencies of Layer 18, to the supplier contracts (one line) and to the Scope list.

## RT-EntireCurvesAndGeneralTypePartIV~1a/C02 (small correction) — applied

The 18.3 route no longer cites "(18.2, Checks)" or "step 1 of 18.2". It derives in place h(cq)·cq = b(a(cq)) = c^(ee′)·h(q)·q, and a(q) ≠ 0 from b(0) = 0. The route no longer uses 18.2, so 18.2 is not added to the Needs line.

## RT-EntireCurvesAndGeneralTypePartIV~1a/C03 (small correction) — applied

18.1: "a condition that is empty at points off pts" → after "Lean: `Cone.HasLocalDerivativeBound`": a predicate at every y that holds vacuously at points y ≠ 0 off pts (pts ∪ {0} is closed) and is used only at points of pts.

## RT-EntireCurvesAndGeneralTypePartIV~1b/C01 (small correction) — applied

EntireCurvesAndGeneralType §4.5 (where Φ_(δ,φ) is defined, confirmed in the base design) is added to the Needs line of 20.1 and to the Layer 20 Dependencies: "§§4.4, 6.1, …" → "§§4.4, 4.5, 6.1, …". A route-against-Needs scan of every section found no other omission.

## RT-EntireCurvesAndGeneralTypePartIV~1b/C02 (small correction) — applied

Step 2 of the (62) route: "gives D and a neighbourhood W of χ(ξ_0)" → "gives D and a neighbourhood of χ(ξ_0), which contains an open neighbourhood W of χ(ξ_0)". U′ = U ∩ χ^(−1)(W) is then "an open set containing ξ_0, as χ is continuous".

## RT-EntireCurvesAndGeneralTypePartIV~1b/C03 (small correction) — applied

"§10.1 has distance-decreasing maps between balls and ball quotients" → "§10.1 states that holomorphic maps from the disc and from the punctured disc to the quotient of a ball by a torsion-free lattice are distance-decreasing and that the quotient is hyperbolically embedded in its compactification" (checked on main).

## RT-EntireCurvesAndGeneralTypePartIV~1b/C04 (small correction) — applied

19.3 Check: "(EntireCurvesAndGeneralType §6.5, Examples)" → "(EntireCurvesAndGeneralType Layer 6, Examples)", where the base design has the framed map (1, ξ). The other supplier Checks, Examples and Remark citations (base §§1.2, 1.4, 2.1, 4.1, 4.7, 5.2, 5.4) were checked and exist.

## RT-EntireCurvesAndGeneralTypePartIV~1b/N01 (format note) — applied differently

Brody (Trans. AMS 235, 1978) was refused by ams.org (HTTP 403), so I added no reference with an unverified locator and withdrew the request; the note says none is required. Instead, the Remark of 17.1 now states the classical lemma meant and how maps from ℂ and 𝔻 lift.

## Checks run

- `lake env lean packages/EntireCurvesAndGeneralTypePartIV/Suggested.lean` (from the content checkout): exit 0, four warnings "declaration uses `sorry`" (lines 204, 231, 246, 255: the four headline theorems), no errors. No `TauCeti.*` module had to be built.
- `#check @name` for all 22 declarations, in one scratch copy elaborated once: every elaborated type matches its README statement and the supplied `signatures.md`; no binder was lost; nothing changed (the file was not edited).
- Dependency check (the brief's command), output:

      depcheck: 45 roadmaps, 152 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Full package gate on a scratch git copy (README, `Suggested.lean`, `metadata.toml`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- `roadmaps resolve` on the README: the same two leads as before. EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartIII are board packages, not on main or in open roadmap pull requests. Lean names found nowhere: none.
- Sources: no source added; `needs-references.toml` not left behind (the one request for Brody 1978 was withdrawn, see N01).

## Supplier citations added or changed

The base design was read read-only at the head of its board design pull request (commit 69b1681), the same text both reviews used.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 18.4 | EntireCurvesAndGeneralType §2.2 (Remark) | yes | yes | kernel of k[X] → B, X_i ↦ x_i·T, is the homogeneous prime I_x; (M, I_x) is a projective variety with function field K |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | c·y ∈ pts for c ≠ 0; already on the Needs line |
| 20.1 | EntireCurvesAndGeneralType §4.5 | yes | yes | definition of Φ_(δ,φ)(y, B) as in the Conventions |
| 19.3 (Check) | EntireCurvesAndGeneralType Layer 6, Examples | yes | yes | framed map (1, ξ), u_1 = (0, 1), B = 1, for the presentation (ξ, T − X, 1) |
| 17.1 (Remark) | EntireCurvesAndGeneralType §1.2 (Remark) | yes | yes | maps ℂ → ℙ^M(ℂ) lift to ℂ^(M+1) ∖ {0}; used in no statement |
| Scope (boundary) | BallQuotientsAndComplexHyperbolicLattices §10.1 | yes (main) | yes | torsion-free Γ; disc and punctured-disc maps distance-decreasing; hyperbolic embedding |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Downstream sentence on 17.1(d) | S = {(w, w²) : w ≠ 0}, X = (z, z²); S = ℂ² ∖ {0} | p = c·z^k with k ≥ 1; z/z^k is holomorphic at 0 only for k = 1; X̃ = (1/c, z/c) ∈ S iff z = 1/c; homogeneous ℂ² ∖ {0}: p = z, X̃ = (1, z) ∈ S | the old sentence is false, the new one is true | sentence repaired, Check added |
| 17.1(d), new Check | as above; (2, 2) vs (1, 1) | (1, 1) ∈ S, 2·(1, 1) = (2, 2) ∉ S (2 ≠ 4); S ∪ {0} = graph of w ↦ w², closed | Check true, separates homogeneous from non-homogeneous S | added |
| 18.1 Lean clause | conic cone y_0y_2 − y_1² at y = (0, 1, 0); ℂ² at y = 0; y_1y_2 = 0 at y = 0 | (0, 1, 0): value −1 ≠ 0, off the closed set pts ∪ {0}, predicate vacuous; ℂ² at 0: no derivative bound near 0, predicate false; axes at 0: D = 0 works, predicate true | the clause is true; at y = 0 the predicate is not vacuous, as the reviewer says | clause rewritten |
| 18.3, opening of the route | Veronese a (e′ = 2), b (e = 1), h = y_0; e′ = 0 | h(cy) = c·y_0 = c^(2·1−1)·h(y); for e′ = 0, h(cq) = c^(−1)·h(q) and c → 0 give h(q) = lim c·h(cq) = 0 (vacuous case); b(0) = 0 for e ≥ 1 | identities hold for every c ≠ 0 | route made self-contained |
| 18.4, I_x | x = (1, t, t²) | kernel of Y_i ↦ x_i·T is (Y_0Y_2 − Y_1²), the I_x of the base's §2.2 Remark and §4.7 Checks | same ideal | citation added |
| 20.1, step 2 | n = 1, U = ℂ, q = ξ, W an open disc about χ(ξ_0); W = {χ(ξ_0)} ∪ (open set not containing it) | U′ open ⇒ U′ ∖ {q = 0} dense in U′, continuity of φ ∘ χ gives ≥ −D at ξ = 0; with a non-open W, U′ can have isolated points where density fails | open W needed and sufficient | W taken open |
| Remark of 17.1 (N01) | Y = ℙ¹ (S = ℂ² ∖ {0}); Y a point (punctured line); smooth plane quartic | ℙ¹: entire curve (1, z), discs (1, Rz) have FS = R², unbounded; point: FS = 0; quartic: no entire curve (Liouville on the universal cover), bounded by (59) | consistent with (59) and its Checks; line bundles on 𝔻 trivial, so disc maps lift | Remark extended |
| Boundary sentence (BallQuotients §10.1) | read §10.1 on main | torsion-free Γ; disc → X_Γ and Δ* → X_Γ distance-decreasing; X_Γ hyperbolically embedded in (S*_Γ)^an | matches | sentence corrected |

## For the maintainer

- No Lean name changed and no section id changed; no other roadmap is affected.
- The base EntireCurvesAndGeneralType is still a board design under review (board design PR head 69b1681). This round adds citations of its §2.2 Remark, §4.5 and Layer 6 Examples. If that design renumbers, they move with it.
- Ownership against open pull requests: no new construction or target was added in this round, so ownership needed no new check. The boundary claims were re-read: BallQuotientsAndComplexHyperbolicLattices §10.1 on main.
