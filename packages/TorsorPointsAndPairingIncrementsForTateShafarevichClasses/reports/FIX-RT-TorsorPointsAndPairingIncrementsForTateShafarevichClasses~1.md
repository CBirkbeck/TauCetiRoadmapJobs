# FIX-RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1

Repair of red-team round 1: pass a (accepted: C01–C03, N01–N03) and pass b (needs changes: F01, C01–C05, N01–N02). One finding (b/F01) is applied. Every small correction and format note is applied except one pair (a/C03 = b/C01), which is disputed below with the gate's output.

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1b/F01 (P2) — applied

The finding is right. On the rendered PDF page 3 (printed p. 3), the second paragraph of the proof of Lemma 1.3 decomposes "over k̄₀", with an overline. The text layer drops it (OAI26TSF line 111). The README paragraph after the route of 2.2 claimed a decomposition over the ground field. Old → new: "applies Poincaré reducibility over the ground field, whose simple factors need not be geometrically simple" → "applies Poincaré reducibility over an algebraic closure of the ground field and then defines the factors, the maps and the line bundles over one finite extension, which it does not name (OAI26TSF, proof of Lemma 1.3, p. 3). The route above obtains geometrically simple factors directly over the endomorphism field …". Pattern search: no other sentence in README.md or Suggested.lean attributes the ground-field decomposition to the manuscript. The Checks of 2.2 and 2.3 on the Weil restriction are statements about mathematics and stay. The "Source issues" gap that pass a records at this place comes from the same text-layer misreading.

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1a/C03, RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1b/C01 (small correction) — disputed

Both reviews offer this as a choice, and both say that keeping 2.3, 2.4 and 3.3–3.5 here is accurate. The move is not possible from a board package. The package section check (`gate --sections`, `sections.check_overlay`) writes only this README into a clone of main and applies no `additions/` unit. A citation of the new ids is therefore blocked. Probe copy, with 2.2's Needs citing the planned ids:

```text
UNRESOLVED: …/README.md:145: SatoTateGroups §8.9: not in the README
UNRESOLVED: …/README.md:145: SelmerIwasawaCohomology §2.29: not in the README
sections: 2 finding(s) against 18206f1ca23f (… UNRESOLVED and HELD … block)
```

`additions.package_problems`, however, requires exactly that citation. The sections stay in the suppliers' generality, each with its "belongs with" sentence; the sentences now name the supplier ids in full (a/N02).

## Small corrections and format notes applied (no dispute)

- a/C01: the elliptic Check of 2.4 now fixes the identification. It uses the sum of a divisor, the negative of the positive self-duality `a ↦ O((−a) − (0))` of AbelianSchemesAndArithmeticModuli §A2.3. In that self-duality it reads +a and 2P, with the same x. Both conventions recomputed: `2x = 2P`, so `x = P + T` and `t_x^*L₁ = O((−T))`.
- a/C02 and b/C05: the Summary no longer calls the roadmap the first part of a family. It says that the title names the manuscript's argument, that this roadmap carries only its reduction and descent part, and that torsor points and pairing increments are outside it. The folder name and the H1 stay: they are the board's name.
- a/N01 and b/N01: the sections that Checks use are added to the Needs lines and to the Dependencies paragraphs, the latter marked "for a Check". They are ASAM §A6.31 (2.3), HeightsRationalPointsAndObstructions §1.4 (3.1) and SelmerIwasawaCohomology §2.28 (3.2 and 3.5). §1.4 is added under the Heights supplier contract. 3.3's Check uses the same `y² = x³ − x` value but cites nothing. Heights §1.4 is not added there: Heights consumes SelmerIwasawaCohomology, which is the layer 3.3 belongs to.
- a/N02: "after its 8.8 / A3.13 / 2.28", "its 2.12" → `SatoTateGroups §8.8`, `AbelianSchemesAndArithmeticModuli §A3.13`, `SelmerIwasawaCohomology §2.28`, `SelmerIwasawaCohomology §2.12` (2.3, 2.4, 3.3, 3.4, 3.5).
- a/N03 and b/N02: the route of (iii) ⇒ (ii) in 2.2 now says that any finite extension carrying such an isogeny serves, the endomorphism field being one. This reconciles the second Check, which uses K = ℚ for E × E′. The third Check now reads "it suffices to pass to ℚ(i)". It adds that the endomorphism field of R contains ℚ(i) and is larger when E has complex multiplication not defined over ℚ(i).
- b/C02: in the symmetrisation step of 2.4, x is now a point over a finite extension K″ of K′, and `t_x^*L₁` is a bundle on `Y_{K″}`. The step ends: "such K″ and x always exist, so the first assertion is obtained over K″, with the base changes of Y and u".
- b/C03: `finite_weierstrass_sha_of_periodBound` is deleted from `Suggested.lean`. A scratch `example` proves it in one term, `((weierstrass_sha_tfae W).out 1 3).mpr ((((shaFiniteness_tfae.{u}).out 3 1).mp h : ShaFiniteness.{u}) K W.toAbelianVariety)`, and elaborates without error. 3.1(b) stays in the README. Updated to match: README 3.1's Lean line, the Conventions' "Formal statements", and the module docstring.
- b/C04: the OAI26CC `version_note` in `sources.toml` now says that the geometric-points carrier (`specClosure`, `specGalois`, `GeometricPoints` with its instances) is adapted from ShaAV.lean. The docstring of `GeometricPoints` says the same. `gates.manifest_text_problems` returns `[]`. Whether the Apache-2.0 header asks for more is left to the human reviewers, as both reviews put it.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| F01 paragraph (2.2) | rendered p. 3 of OAI26TSF | the decomposition is over `k̄₀`; the next paragraph descends to "a single finite extension" | true | new text |
| 2.2 route, any finite K serves | E × E′ over ℚ, E′ a quadratic twist; dimension 0 | K = ℚ: bound `1 · 1 · lcm(e, e′)`; endomorphism field is quadratic, bound `2 · lcm(e, e′)`, also valid; r = 0: bound `[K:k]` | true | clause added |
| 2.2 Check 3, endomorphism field of R | E over ℚ(i), not isogenous to E^σ; E with CM by M ≠ ℚ(i) | `End_ℚ(R) = End_{ℚ(i)}(E) = ℤ`, so R is simple; geometric CM is defined over ℚ(i)M ⊋ ℚ(i) | true | reworded |
| 2.4 symmetrisation over K″ | dimension 0; `O((P))` on E; higher dimension with `[−1]^*L₁ ⊗ L₁⁻¹ = φ(c)`, c ∉ 2Y(K′) | trivial bundle, K″ = K′; x = P (T = 0) is K′-rational; x is a solution of 2x = c, rational over a finite extension | true; ampleness under the translation automorphism; `φ_{t_x^*L} = φ_L` | statement exact |
| 2.4 elliptic Check, two conventions | `O((P))` | sum: `φ(a) ↦ −a`, `M ↦ −2P`; positive ι with ι(a) of sum −a: `φ(a) = ι(a)`, `M = ι(2P)`; both give 2x = 2P | same x | convention named |
| Summary | the title against Layers 1–3 | no layer states torsor points or increments; Downstream consumers says the same | true | reworded |
| Deleted 3.1(b) Lean | the elaborated example | one term from 2.2 (index 3 → 1) and 3.1(a) (index 3 → 1) | follows | deleted |

## Checks

- `lake env lean packages/…/Suggested.lean`: only `declaration uses 'sorry'` warnings, at lines 153, 191, 200 and 245, for the four remaining theorems. No error. All seven `TauCeti.*` imports had object files.
- `#check @name` for all 18 remaining declarations was run in one scratch copy, and each elaborated type was compared with its README statement. No declaration has lost a binder. `finite_sha_iff_exponentExists` and `weierstrass_sha_tfae` carry `[NumberField _]`, `pSelmer` and `sha` carry `[NumberField K]`, and `finrank_tateModule_pSelmer_of_periodBound` carries `PeriodBound →` and `[Fact (Nat.Prime p)]`. Nothing else changed in the Lean file.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)` (no UPWARD, no CYCLE).
- Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Run locally with the worker's tools: `depgraph.sign_problems` [], `additions.package_problems` [], `board.file_problems` [] for all five deliverables, `gates.manifest_text_problems` []. `roadmaps resolve` found no cross-roadmap citation and no Lean name missing everywhere. It reported that Lean names outside TauCetiRoadmap were not checked on this host; the elaboration covers them.
- No gate failures were listed in the brief.

## Ownership

No new object is introduced. The new Needs entries cite sections on main: ASAM §A6.31, HeightsRationalPointsAndObstructions §1.4 and SelmerIwasawaCohomology §2.28, each opened and found as cited. `overlaps.md` lists no open pull request that changes or drops a cited id.

## For the maintainer

- `design/README.md` (the accepted design, not editable in this job) still has the false sentence of b/F01 (its line 142), and `design/plan.json`'s summary still says "Part I of a family". The package README is corrected.
- The five sections 2.3, 2.4 and 3.3–3.5 can be ported verbatim to SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2 once the package check applies `additions/` units. The citations from 2.2, 3.1 and 3.2 would then change to the new ids.
- Removed declaration name: `finite_weierstrass_sha_of_periodBound`. No other roadmap cites it.
- No instruction was found in the reviews or sources.
