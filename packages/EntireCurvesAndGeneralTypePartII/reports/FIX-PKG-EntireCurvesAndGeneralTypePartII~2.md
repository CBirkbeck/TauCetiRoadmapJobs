# FIX-PKG-EntireCurvesAndGeneralTypePartII~2

Repair of the review REV-PKG-EntireCurvesAndGeneralTypePartII (one finding F01, four small corrections C01–C04, two format notes N01–N02). Every item was checked against the README, `Suggested.lean` and the cached AAC26 files. All are right and all are applied. No target was added or removed, no statement of a target changed its hypotheses, and no Lean declaration changed its type.

## F01 (P2) — applied

Checked: the Check of 8.2 gives ω_(0,γ) = −2·FS on ℂ², so by (e) every constant is a supersolution at level 0 and φ_min,0 = −∞. "The later parts": "(§8(b)) … beyond its finiteness" → "(8.2(b)) … beyond φ_min,δ < +∞ for n ≥ 1 ((43)(i)); it can be −∞ (8.2, Checks)". No other sentence calls φ_min,δ finite.

## C01 (small correction) — applied

Checked in AAC26 HyperbolicCones/Cone.lean (extraction lines 18, 26, 34, 55, 74). version_note: "No identifier or line of it is reused" → "Apart from the names Cone, pts, eqn and smooth and a few statement lines the mathematics forces, no identifier or line of it is reused". Conventions (Sources): the restated `Cone`, `Cone.pts` and their fields are named as exceptions.

## C02 (small correction) — applied

Checked on ℂ², K = 0, δ = 3, φ = 1/2, |y| = 1/2: 8.2(a) holds, while the old wording needed FS < 1 and FS/16 > 0.607. Summary: "at every point … exceeds e^(−φ)" → "at every point y … its Gram determinant, divided by |y|^(2(n+1)), exceeds e^(−φ(y))".

## C03 (small correction) — applied

Checked: PartIII is a board target only; PartIV has no folder. Summary "use" → "The family's planned third and fourth parts are to use"; each Downstream consumers entry → "the planned third (fourth) part …, is to use"; "The later parts": both topics are "outside this roadmap", the subject of the planned parts. No "not yet": the README stays timeless.

## C04 (small correction) — applied

Checked: the route of (e) needs scale invariance only for ω(y; ·) to descend to 𝒯_y, and Lev(ψ; y; ·) = η·FS(y; ·) descends (EntireCurvesAndGeneralType §4.2(a)). The third Check of 8.3 gains: "ψ is not scale-invariant, but (e) applies to it at y: … Lev(ψ; y; ·) = η·FS(y; ·) is unchanged by adding multiples of y to its argument."

## N01 (format note) — applied

In `Suggested.lean`, only whole blocks moved; no declaration's text changed. The restated carriers now come first, under "Carriers restated from EntireCurvesAndGeneralType Layer 4". `Cone.IsAdmissible` (7.6(c)) moved to the end of the Layer 7 section. Layers 7, 8, 9 and 11 now follow in README order. The module docstring now says where each definition stands.

## N02 (format note) — applied

7.2, (33): "with X(z) ≠ 0 for z ∈ B(a, s) and E(X; B(a, s)) = … ≤ L" → "…, with the energy finite and E(X; B(a, s)) = … ≤ L". This matches the `IntegrableOn` hypothesis of `exists_sq_mul_norm_deriv_sq_div_le`.

## Checks

- Elaboration: `lake env lean packages/EntireCurvesAndGeneralTypePartII/Suggested.lean`, run from the content checkout, gives six warnings "declaration uses `sorry`" (lines 151, 163, 171, 183, 269, 283) and no error or other warning.
- Binders: a scratch copy of the file with `#check @name` for all 27 declarations elaborated. Every type is as before the move and as the README states. No declaration lost a binder; the theorems carry their hypotheses in their own signatures.
- Dependency check (`gate --depcheck … --movable`): `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Full package gate on a scratch repository (README.md, Suggested.lean, metadata.toml): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- sources.toml: the edited version_note is 965 characters (966 bytes), under the 1000 limit. No source was added; no text was missing, so needs-references.toml was not written.
- Citations lead list (scratch citations.md): the nine Lean names are this roadmap's own and are declared in `Suggested.lean` (confirmed by `#check`). EntireCurvesAndGeneralType §4.1 is the base roadmap's board design, which the review read; nothing changed here.
- additions.json, additions/ and design/plan.json are unchanged. Ownership is unchanged: no statement was added, so no new search against open pull requests was needed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | EntireCurvesAndGeneralTypePartIII §§12–16 | no (board target only) | n/a | named as a planned consumer, nothing consumed |
| Downstream consumers | EntireCurvesAndGeneralTypePartIV §§17–21 | no | n/a | named as a planned consumer, nothing consumed |
| 8.3 (third Check) | EntireCurvesAndGeneralType §4.2(a) (FS(cy; cV + ay) = FS(y; V), via the route of (e)) | board design (read by the review) | yes | the exact clause is listed under the supplier contracts |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Scope: φ_min,δ < +∞ for n ≥ 1, can be −∞ | ℂ², K = 0, δ = 0; ℂ², K = 0, δ = 3; n = 0 with pts ≠ ∅; pts = ∅ | δ = 0: every γ works (0 < 2 + e^γ), so inf = −∞; δ = 3: b = 1, γ > 0 works, so φ_min,3 ≤ 0 < +∞; n = 0: condition 0 < 0, so no supersolution and inf = +∞ (outside "n ≥ 1"); pts = ∅: every scale-invariant φ is one, so inf = −∞ | true | F01 sentence |
| Summary: Gram/\|y\|^(2(n+1)) > e^(−φ(y)) | ℂ², K = 0, δ = 3, φ = 1/2, \|y\| = 1/2 | need FS < 1 and FS > e^(−1/2) = 0.607; FS = 0.8 works; old wording needed FS > 9.7 | agrees with 8.2(a) | C02 |
| 8.3 Check (iv) via (e) | η = 0.5, 0.557, 0.6 | η + log(1 + η) = 0.905, 0.99976, 1.0700; ψ(y) = 1 − η = φ(y) − η; Lev(ψ; y; V + ay) = η·FS(y; V) | (e) applies; threshold ≈ 0.557 stands | C04 clause |
| (33) with finite energy | X = (1, 1/(1 − z)) on 𝔻; X = (1, z) | first: density 1/(\|1 − z\|²(1 + \|1 − z\|²)) not integrable, excluded in README and Lean alike; second: E = π·log 2, 1 ≤ c·π·log 2 | README and Lean agree | N02 |
| Suggested.lean reorder | 27 `#check @` types | identical to the types before the move | no statement changed | N01 |

## For the maintainer

- packages/EntireCurvesAndGeneralTypePartIII/target.md, which this job may not edit, repeats F01's error: "It proves nothing about φ_min,δ beyond finiteness." Its design should say instead that φ_min,δ < +∞ for n ≥ 1 ((43)(i)) and that it can be −∞ (8.2, Checks: ℂ², K = 0, δ = 0). Its §12 Monge–Ampère bound for φ_min,δ must carry hypotheses that rule out the value −∞.
- No Lean name or README id changed. Other parts of the family cite 8.2(a), 8.2(b), 8.2(e), 8.4(c), 8.4(d), (43) and (53), and all keep their ids and their statements.
- Licence: `Cone`, `Cone.pts`, `eqn` and `smooth` and the forced statement lines still coincide with AAC26 (Apache-2.0). The manifest and the Conventions now say so; whether to keep them is the human reviewers' question.
