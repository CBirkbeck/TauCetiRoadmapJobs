# Review of ShimuraCompactifications (pull request #9810 at f3fbafb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `8c4420f`. The change to this folder is one supplier addition, §6.19 (iterated Frobenius and Verschiebung), appended at the end of Layer 6; the folder is unchanged since the head the previous review read. Both identities, the degree, epimorphism and uniqueness clauses, the induction route and the four Checks of §6.19 were recomputed on `G_m`, `G_a`, elliptic curves, étale groups and `α_p`, and the two Tau Ceti declarations it names were opened at the pin. Accepted with no finding; two small corrections (one on untouched text, one on the pull request's description) and four format notes (one on untouched text), none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: Layer 6's opening says the Klingen correspondence closes the layer, but §§6.18 and 6.19 follow it

The opening of Layer 6 (`TauCetiRoadmap/ShimuraCompactifications/README.md`, line 1821) says that the compactified Klingen correspondence "closes the layer". At this head 6.16–6.17 are followed by 6.18 (already so at `8c4420f`) and now by 6.19, so a reader looking for the layer's last sections is sent to the wrong place. A supplier addition may not edit that old line, so this is for a separate pull request: say that the Klingen correspondence (6.16–6.17) is followed by the Frobenius and Verschiebung of commutative group schemes (6.18–6.19).

## C02 — The description still lists a supplier addition to SchemeAndStackFoundations, which this head no longer makes

The description says the general statements are added to their owners, among them "tangent modules of a group scheme over a base in SchemeAndStackFoundations", and its line "Supplier additions:" names `TauCetiRoadmap/SchemeAndStackFoundations`. At this head the pull request changes four folders (AbelianDualityAndLifting, AbelianSchemesAndArithmeticModuli, GroupSchemesOverABase, ShimuraCompactifications) and nothing in SchemeAndStackFoundations: the head's last commit removed that addition. The text that would be right drops the clause on tangent modules and the folder from the list, leaving three supplier additions; the sentence about this folder ("iterated Frobenius and Verschiebung in ShimuraCompactifications") is correct as it stands.

## N01 — §6.19's route uses two Tau Ceti statements that its *Needs:* line does not name

At the pin, Tau Ceti's `F_n` is the relative Frobenius along the `n`-fold Frobenius of `S`, not the composite §6.19 defines. `AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius_add` (`TauCeti/AlgebraicGeometry/Frobenius/Twist.lean`) identifies the two, and `AlgebraicGeometry.Scheme.Hom.finrank_comp` (`TauCeti/AlgebraicGeometry/Morphisms/Flat/Rank.lean`) is "ranks multiply along composites". Adding both names to the line at 2270–2272 would point an implementer to them.

## N02 — §6.19 writes the twist `G^(p)`, `G^(pⁿ)` and `[pⁿ]_(G^(pⁿ))`, where 6.15 and 6.18 write `G^{(p)}` and `[p]_{G^{(p)}}`

The same object in one layer; one notation would do.

## N03 — The third Check of §6.19 (line 2278) holds for every elliptic curve, not only a supersingular one

For an ordinary curve too, `deg F_n = pⁿ`, `deg [pⁿ] = p^(2n)` and so `deg V_n = pⁿ`. Either drop "supersingular", or say what the supersingular case adds: there `V_n` is purely inseparable, while for an ordinary curve `V_1` is separable.

## N04 — Untouched text: §0.22 gives Mathlib's `TotalAddMonoidAlgebra` API without its namespace and leaves the carrier off its *Needs:* line

The bare `coeff_mul`, `nonUnitalSemiring`, `semiring` and `single_mul_single` (lines 655–658 and 687) are declarations of the `TotalAddMonoidAlgebra` namespace (`Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean`), and the *Needs:* paragraph of §0.22 does not list `TotalAddMonoidAlgebra`, the type the section is built on. For a separate pull request.

## Previous findings

The previous review (at `71c17c1`) had no finding. Its one small correction and four format notes are not repaired, the folder being unchanged since that head; they are C01 and N01–N04 above, each checked again at this head.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.19: `V_n ∘ F_n = [pⁿ]_G`, by the stated induction | general `n`; `G_m`, `G_a` over `𝔽_p`, `n = 2` | `V_1 V′ F′ F_1 = V_1 [pⁿ⁻¹] F_1 = V_1 F_1 [pⁿ⁻¹] = [p][pⁿ⁻¹]`. `G_m`: `F_2 = z^(p²)`, `V_2 = id`, `[p²] = z^(p²)`. `G_a`: `0 = 0` | true | none |
| 6.19: `F_n ∘ V_n = [pⁿ]` on `G^(pⁿ)` | `n = 1` (6.18), `n = 2`, general `n` | `F′ F_1 V_1 V′ = F′ [p] V′ = [p] F′ V′ = [p][pⁿ⁻¹]`; sources and targets match: `F′ : G^(p) → G^(pⁿ)`, `V′ : G^(pⁿ) → G^(p)` | true | none |
| 6.19: `F_n` finite locally free of degree `p^(ng)` | `g = 0` (constant `ℤ/ℓ`); `G_a^g`; elliptic `E`, `n = 2` | `ℤ/ℓ`: `F_n` an isomorphism, rank `1 = p⁰`. `G_a^g`: rank `pⁿ` per coordinate, `p^(ng)` in all. `E`: `p · p = p²` | true; each twist smooth of dimension `g` by base change | N01 |
| 6.19: `F_n` an fppf epimorphism; `V_n` unique (smooth) | smooth `G`; `α_p` over `𝔽_p` (flat, not smooth) | smooth: rank `p^(ng) ≥ 1` everywhere, so surjective, flat, finitely presented: an fppf cover. `α_p`: `F_1 = 0 = [p]`, `V = 0` and `V = id` both satisfy `V ∘ F_1 = [p]` | true; smoothness needed | none |
| 6.19 Check, `G_m` | `S = Spec 𝔽_p`, any `n` | `F_1 = z^p = [p]`, so `V_1 = id` by uniqueness, `V_n = id`, `V_n F_n = z^(pⁿ) = [pⁿ]` | true | none |
| 6.19 Check, `G_a` | `S = Spec 𝔽_p` | `[p] = 0`, `F` an epimorphism, so `V_1 = 0`; `V_n = 0 = [pⁿ]` | true | none |
| 6.19 Check, supersingular elliptic curve | supersingular and ordinary `E`, characteristic `p` | both: `deg F_n = pⁿ`, `deg [pⁿ] = p^(2n)`, `deg V_n = p^(2n)/pⁿ = pⁿ` | true, not specific to supersingular | N03 |
| 6.19 Check, `α_p` | `α_p = Spec 𝔽_p[x]/(x^p)` | `F_1 : x ↦ x^p = 0`; `[p] = 0` inside `G_a`; `End(α_p) ∋ 0, id`, distinct | true | none |
| 6.19: "Tau Ceti has `F_n` as a homomorphism" | declaration opened at the pin | `iterateRelativeFrobeniusCommGrpHom (G : CommGrp (Over S)) : G ⟶ (Over.pullback (S.iterateFrobenius p hS n)).mapCommGrp.obj G` | true, up to `iterateRelativeFrobenius_add` | N01 |
| 6.19: "Tau Ceti has the degree `p^g` of `F_1`" | declaration opened at the pin | `[SmoothOfRelativeDimension n π] : (π.relativeFrobenius p hS).finrank = fun _ ↦ p ^ n` | true | none |
| 6.18 (cited by 6.19) | statement read at the head | one-fold `F`, `V`, both identities, naturality, base change, degree `p^g`, uniqueness for smooth `G`: all that 6.19's induction uses | covers the use | none |
| Layer 6 opening: Klingen "closes the layer" | heading order at the head and at `8c4420f` | head: 6.16, 6.17, 6.18, 6.19, Examples; base: 6.16, 6.17, 6.18, Examples | false at both | C01 |
| 8.55 `proper_flat_globalFunctions_baseChange` (the one Lean statement, untouched) | elaboration at this head | one `sorry` warning at line 46, nothing else | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.19 | (this roadmap) §6.18 | yes | yes | no other roadmap is cited by the changed section |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom` | yes, `Frobenius/Twist.lean` | yes | `F_n` as a homomorphism of commutative group schemes |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` | yes, `Frobenius/Smooth.lean` | yes | rank `p^g` of `F_1` |

Downstream use: AbelianDualityAndLifting §3.5 (a) for `n ≥ 1` (the consumer this addition serves, read at this head), 5 clauses: `V_n` with `V_n ∘ F_n = [pⁿ]` → 6.19; `F_n ∘ V_n = [pⁿ]` → 6.19; naturality and base change → 6.19 (from 6.18); `F_n` an fppf epimorphism and `V_n` unique for smooth `G` → 6.19; rank `p^(ng)` → 6.19.

- Source locators: §6.19 cites no source and derives its statement from 6.18 by the induction it writes out, which was recomputed step by step. No locator of the seeded sample falls in changed or affected text.
- Library declarations opened at the Tau Ceti pin: `iterateRelativeFrobeniusCommGrpHom`, `Hom.iterateRelativeFrobenius_add`, `Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `Hom.finrank_comp`. The pin has Verschiebung only for elliptic curves, Witt vectors and formal groups, none for general commutative group schemes.
- Duplication: no roadmap on main or at the open heads states the iterated Frobenius and Verschiebung of group schemes (searched "iterated Verschiebung", "n-fold Verschiebung", `V_n ∘ F_n`, `Vⁿ`); the hits are Witt-vector Verschiebungen. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 and HodgeTateAndCanonicalSubgroups §0.27 are one-fold.
- Record: 10 layers at the merge base and at the head, none removed or retitled; 27 insertions, 0 deletions; no list line added; no hidden text in the added lines; `Suggested.lean` unchanged; `metadata.toml` has `topic = "math.AG"` and `core = true`; no unit's fingerprint changes.
- Placement: §6.19 follows 6.18, the layer's last unit, before `### Examples`, as a heading of the same level with the next free id; the two older occurrences of "6.19" in the README are locators into [Pink].
- Automatic checks: every check passed at this head. My runs: `depcheck: 168 roadmaps, 1164 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`; `Suggested.lean` elaborates with the one `sorry` warning.
- Pull request text: the sentence on this folder agrees with the head; the clause on SchemeAndStackFoundations does not (C02). No section of this folder is removed or renumbered and no supplier is added or dropped here.
- Filed text: none found.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and AbelianSchemesAndArithmeticModuli (with this pull request's additions), and also HodgeTateAndCanonicalSubgroups and FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared: the iterated Frobenius and Verschiebung of commutative group schemes are owned here and consumed by AbelianDualityAndLifting. The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; four passages of §6.19 (statement, route, the sentence on Tau Ceti, Checks) compared with two texts, the docstrings of the Tau Ceti files `Frobenius/Twist.lean` and `Frobenius/Smooth.lean`, none shared beyond declaration names; largest share [Lan], 66 of 217 locators by an earlier review's count; contents not compared: the change adds, removes and reorders no layer.

Research link: the roadmap's targets are the arithmetic toroidal and minimal compactifications of Pink (1990), Lan (2013) and Madapusi Pera (2019), which carry higher coherent cohomology (Pilloni 2020). §6.19 iterates the Frobenius–Verschiebung of 6.18, on which the boundary Hasse invariant of 6.15 rests. Rests on the README's Summary, §§6.15 and 6.18, and its references.

Scope: mainstream mathematics — headline targets in Pink (Bonner Math. Schriften 209, 1990), Lan (LMS Monographs 36, Princeton UP, 2013), Madapusi Pera (Ann. Sci. ÉNS 52, 2019), venues from the README's references; §6.19 iterates SGA 3 VII_A's Frobenius–Verschiebung (6.18). Author's work: [BHW], refereed (Ann. Inst. Fourier 73, 2023), unused by the change.

## Not verifiable

- SGA 3, Exposé VII_A §§4.1–4.3 (the main locator of 6.18) was not opened: 6.18 is untouched, and 6.19 cites no source.
- The fifteen targets of the seeded sample lie in untouched text that the change does not affect; their locators were not opened in this review.
- The venues of Pink, Lan, Madapusi Pera and [BHW] were taken from the README's references; the publishers' pages were not opened.

## Source issues

- none

## For the human reviewers

- none
