# FIX-RT-TwistedBundlesAndHermitianPencilsPartIII~2: repair of red-team round 2 (passes a and b)

Two reviews of head 6b97be4. Both have the verdict "accepted". Neither lists a finding (no F, R or P
item). Between them they make four small corrections (2a/C01, 2b/C01–C03) and five format notes
(2a/N01–N03, 2b/N01–N02). 2a/N03 and 2b/N01 make the same point. Each item was checked against the
sources, the pinned libraries and the suppliers. All are true. Each is applied below, or has a reason
recorded for making no change.

Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the
three units under `additions/` and `design/plan.json` are unchanged.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2a/C01 (small correction) — applied

Verified at the pin. `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`
(`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`, line 118, in namespace
`AlgebraicGeometry.Scheme.Hom`) says: if k is a perfect field, f : X → Spec k is locally of finite
type and every local ring of X is regular, then f is smooth. SchemeAndStackFoundations §4.13 on main
states regularity of the normalisation, not the step from regular to smooth.

Old → new: "regular (§4.13), hence smooth over the perfect k" now carries this declaration in 17.5's
route and in step (3) of 19.2. The declaration is added to:

- the `*Needs:*` lines of 17.5 and 19.2;
- the Layer 1 Dependencies;
- a new entry under "From Tau Ceti";
- Conventions (iv), where resolution of curves is listed;
- the Scope paragraph on (R₀).

The last two use the same "finite, regular, hence smooth" construction, so the pattern is repaired
there as well.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2a/N01 (format note) — applied

"A specified form" → "the formal library's form" in Conventions (v) and (vi). In Provenance, "the
formal library proves their specified forms 18.1, 19.1 and 23.3" → "the formal library proves its own
forms of them, 18.1, 19.1 and 23.3". The README has no other occurrence of "specified".

## RT-TwistedBundlesAndHermitianPencilsPartIII~2a/N02 (format note) — applied

§20.2 is added to the `*Needs:*` lines of 23.4 and 24.2. The Layer 3 Dependencies change to match:
"20.1, 20.3–20.5" → "20.1–20.5", and "24.2 uses §§20.2, 20.4 and 24.1".

The same pattern occurs in 20.4. Its definition of a travel speaks directly of a dilated family and of
paths, but its `*Needs:*` line read "§20.3" only. It now reads "§§20.1, 20.2 and 20.3", and the Layer 2
Dependencies match. None of these edges is new in substance, since each was already reached through
20.3 or 20.4, and none points upward.

23.3 still cites only §23.4. As Conventions (vi) sets out, a statement in the formal library's form
follows from its general form.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2a/N03, RT-TwistedBundlesAndHermitianPencilsPartIII~2b/N01 (format note) — applied differently

No edit. The note asks for no change: when two changes add the same id, the second to merge
renumbers its addition and its citations. SchemeAndStackFoundations §5.14 is still the next free id at
the end of Layer 5 on main, so it is the id the brief requires the unit to carry.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2b/C01 (small correction) — applied

The reviewer is right: the Check computed the echo of the basic dilatation, not depth. The general
sentence holds.

- With X = B × 𝔸¹, L = O and x = v, a test datum (a, c, u) of 21.1 determines a = (r∘c, c^*δ·u). The
  dilatation therefore represents the pairs (c, u) with u a section of c^*Δ⁻¹. That is the total space
  of Δ⁻¹ over C, with y its tautological section and E = {y = 0} its zero section.
- The fibrewise homotheties (y, λ) ↦ λy make the identity homotopic to the composite of the
  projection with the zero section. LefschetzPencilsAndVanishingCycles §2.5 (the homotopy lemma, T =
  𝔸¹) then makes restriction to the zero section bijective, both on the total space and on its part
  over good(δ).
- The two localisation sequences and the five lemma give the bijection on supports over bad(δ).

The Check now gives this argument after the basic computation and says it holds at every N ≥ 1.
§2.5 is already on 22.4's `*Needs:*` line.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2b/C02 (small correction) — applied

Verified on the reviewer's instance. Take S = 𝔸¹_t, X = 𝔸²_(t,v), x = v, T = 𝔸¹_w with r constant at
t = 0, and δ = w:

- X ×_S T = Spec k[v, w], and the dilatation is k[v, w, u]/(wu − v) ≅ k[w, u], flat over k[w];
- y = u is regular;
- {u = 0} = Spec k[w] = D ×_S T.

In the route, flatness comes from §5.14(e). That clause needs s flat, x regular with D flat over S,
and δ regular. It needs no flatness of r and no noetherian T (the unit's Tor argument has neither).
r affine is used: f is affine because X ×_S T → X is a base change of r.

A sentence after the route says so. The statement keeps its filed hypotheses (filed §21(b)).

## RT-TwistedBundlesAndHermitianPencilsPartIII~2b/C03 (small correction) — applied

Neither 22.4's route nor its "Classes used" line invokes integral direct images. Echoes concern
supports, not the relative cochains of a pair. The formal library agrees: `lemma eventually_deep
[EtHomotopy] [IsAlgClosed k]` (OAI26lib, SurfaceDeformation/Sweep.lean, line 122 of the worker's
extraction) has no integral-base-change class, and no `variable` line of that file adds one.
`travel` takes `[EtIntegralBC.{0}]`, and it uses it through 22.2.

"RankGapsOnThickCrosses Conventions (iii)" is removed from:

- 22.4's `*Needs:*` line;
- the 22.4 clause of the Layer 2 Dependencies;
- the contract entry, where "(EB) … for 19.2, 22.2 and 22.4" → "for 19.2 and 22.2".

(EB) stays on 19.2 and 22.2. RankGapsOnThickCrosses is still a supplier of Layers 2 and 3, so no edge
of the merge order changes.

## RT-TwistedBundlesAndHermitianPencilsPartIII~2b/N02 (format note) — applied

The Summary's paragraph on suppliers gains one sentence: "AdicEtaleGeometry supplies approximation
over henselian pairs, and gains a section on its form uniform over a base." All three added sections
are now named there.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.5, "regular, hence smooth" | cusp y² = x³; nodal cubic; dim Y₀ = 0 | normalisation 𝔸¹ (k[t] ⊃ k[t², t³]), all local rings regular, k perfect ⇒ smooth; ℙ¹ over the nodal cubic; C = Spec k, a field, smooth | holds | Tau Ceti declaration cited |
| same, wrong variant | imperfect field: y² = x^p − t over 𝔽_p(t), p odd (the pinned file's own docstring) | regular, not smooth at y = 0 | excluded: k is algebraically closed in 17.5 and 19.2 | none |
| 19.2 step (3) | S = ℙ¹, U = 𝔾_m, U′ : s ↦ sⁿ | B = ℙ¹, regular and of finite type over the perfect k ⇒ smooth | holds | cited |
| 21.2 remark | r constant at t = 0, δ = w (above); r non-affine: T = ℙ¹ → S = X = pt, x = 1, δ = 1 | k[w, u] flat over k[w], {u = 0} = D ×_S T; Y = ℙ¹, not affine over X | flatness without r flat holds; f affine needs r affine | sentence added |
| 22.4 Check | r = id, δ = t^N; bad(δ) = ∅; n = 1; r constant to a bad point | total space of O over 𝔸¹ = 𝔸²_(t,u), H^q_(t=0) = H^(q−1)(𝔾_m) for q ≥ 2 on both sides; supports empty, echo trivial; all groups 0; δ = 0 on an open of the integral C, so good(δ) = ∅, excluded | holds at every N ≥ 1 | sentence added |
| 22.4 without (EB) | each step (1)–(6) | (1)–(3) algebra and approximation; (4) étale maps; (5) homotopy and localisation; (6) 22.1(b). No pushforward along an integral map | holds | need removed |
| 20.4, 23.4, 24.2 Needs | cycle test | 20.1, 20.2 < 20.4 < 23.4; 20.2 < 24.2 | no cycle (section check 0 findings) | ids added |
| Summary clause | AdicEtaleGeometry §A1.0.4 on main; §A1.17 the unit | approximate solutions over henselian pairs; uniform form over a base | true | sentence added |
| Conv. (v), (vi), Provenance wording | 18.1, 19.1, 23.3 against `Transport.descend`, `Transport.lift`, `travel` | review 2a's table: the hypotheses agree | "the formal library's form" is accurate | reworded |

## Checks run

- Elaboration: `lake env lean <absolute path>/Suggested.lean`, run from the content checkout. No
  output, exit status 0. The file is unchanged and declares nothing, so the mechanical `#check`
  comparison had no declaration to compare, and nothing changed.
- Dependency check: `depcheck: 87 roadmaps, 356 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull
  request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrosses
  (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (#7915 at ebd44f1)` and `sections: 0
  finding(s) against 5c17a186ecc2`.
- `roadmaps resolve` lists only the two ids this package adds itself (EtaleCohomologyFoundations
  §F.2.8 and AdicEtaleGeometry §A1.17). No Lean name is unresolved. The tool did not check Lean names
  outside TauCetiRoadmap on this host, so I checked the new Tau Ceti name by hand at the pinned
  checkout (file and line above).

## For the maintainer

- No id changed. No name that another roadmap cites changed.
- The new contract entry under "From Tau Ceti" names a pinned declaration. It adds no roadmap edge.
- The overlap report still lists SchemeAndStackFoundations §5.14 as also added by an open pull
  request and by the package DonaldsonThomasTheoryDictionary. The second of these to merge
  renumbers its addition and its citations.
- Ownership against open pull requests: no construction was added, so no new ownership question
  arises. The Tau Ceti declaration is a library fact.

## Beyond the filed text

- The Tau Ceti declaration `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk` is cited
  in 17.5, 19.2, Conventions (iv), Scope and ownership, the Layer 1 Dependencies, and a new contract
  entry.
- A sentence after the route of 21.2 says which hypotheses the route uses.
- The general argument is added to the first Check of 22.4.
- One sentence in the Summary names AdicEtaleGeometry.

## Doubts about the filed text

- Filed §21(b) assumes r flat and T locally noetherian. The route, through SchemeAndStackFoundations
  §5.14(e), uses neither. The statement stays as filed and is true; the README now says which
  hypotheses the route uses.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Conventions (status words, general forms) | Conventions (v), (vi); Provenance | reworded: "specified form" → "the formal library's form" (2a/N01) |
| §18 (Needs: SSF §4.13, "finite, regular, hence smooth") | 17.5 route and `*Needs:*`; Conventions (iv); Scope and ownership | cited: SchemeAndStackFoundations §4.13 kept for regularity. The step to smoothness that the filed Needs reads into §4.13 is cited to Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk` (2a/C01) |
| §19 | 19.2 step (3) and `*Needs:*` | same statement. The route cites the same Tau Ceti declaration (2a/C01) |
| §20 | 20.4 `*Needs:*` | same statement. Needs list §§20.1 and 20.2 directly (2a/N02, pattern) |
| §21(b) | 21.2 | same statement, filed hypotheses kept. A sentence says which hypotheses the route uses (2b/C02) |
| §22 (Needs: RGTC Conventions (iii) for §22 as a whole) | 22.2 and 22.4 | reworded: the filed need is carried at 22.2, the echoes on pairs whose route uses (EB). It is not listed for 22.4, whose route does not use it (2b/C03). The first Check of 22.4 is extended (2b/C01) |
| §23 | 23.4 `*Needs:*` | same statement; §20.2 listed (2a/N02) |
| §24 | 24.2 `*Needs:*` | same statement; §20.2 listed (2a/N02) |
| Why it matters (end goal) | Summary | same. The supplier paragraph adds AdicEtaleGeometry (2b/N02) |
