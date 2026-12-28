# Review of ShimuraCompactifications (pull request #9810 at 71c17c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `8c4420f`. The change is one supplier addition, §6.19 (iterated Frobenius and Verschiebung), appended at the end of Layer 6. Its two identities, its degree, epimorphism and uniqueness clauses, its induction route and its four Checks were recomputed on `G_m`, `G_a`, elliptic curves, étale groups, `α_p` and `μ_p`, and the two Tau Ceti declarations it names elaborate at the pin with the types it describes. Accepted with no finding. Three format notes are on §6.19; one small correction and one format note are on untouched text, for a separate pull request. None blocks, and nothing is left for a human to decide.

## C01 — Untouched text: Layer 6's opening says the Klingen correspondence closes the layer, but §§6.18 and 6.19 follow it

The opening of Layer 6 (line 1821) says that the compactified Klingen correspondence "closes the layer". At this head 6.16–6.17 are followed by 6.18 (already so at `8c4420f`) and now by 6.19, so a reader looking for the layer's last sections is sent to the wrong place. A separate pull request could say that the Klingen correspondence (6.16–6.17) is followed by the Frobenius and Verschiebung of commutative group schemes (6.18–6.19). A supplier addition may not edit that old line, so this pull request cannot make the change.

## N01 — §6.19's route uses two Tau Ceti lemmas that its *Needs:* line does not name

At the pin, Tau Ceti's `F_n` is the relative Frobenius along the `n`-fold Frobenius of `S`. `AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius_add` identifies it with the composite that §6.19 defines, and `AlgebraicGeometry.Scheme.Hom.finrank_comp` gives "ranks multiply along composites". Adding both names to the line at 2270–2272 would point an implementer to them.

## N02 — §6.19 writes the twist `G^(p)`, `G^(pⁿ)` and `[pⁿ]_(G^(pⁿ))`, where 6.15 and 6.18 write `G^{(p)}` and `[p]_{G^{(p)}}`

This is the same object in one layer, so one notation would do.

## N03 — The third Check of §6.19 (line 2278) holds for every elliptic curve, not only a supersingular one

For an ordinary curve too, `deg F_n = pⁿ` and `deg [pⁿ] = p^(2n)`, so `deg V_n = pⁿ`. Either drop "supersingular", or say what the supersingular case adds: there `V_n` is purely inseparable, while for an ordinary curve `V_1` is étale.

## N04 — Untouched text: §0.22 gives Mathlib's `TotalAddMonoidAlgebra` API without its namespace and leaves the carrier off its *Needs:* line

The previous review's two format notes on §0.22 are not repaired. The bare `coeff_mul`, `nonUnitalSemiring`, `semiring` and `single_mul_single` (lines 655–658 and 687) are `TotalAddMonoidAlgebra.*`, and the *Needs:* line (798–818) does not list `TotalAddMonoidAlgebra`, the type the section is built on. This is for a separate pull request.

## Previous findings

The previous review of this folder (at the head of another pull request) had no finding. Its two format notes on §0.22 are not repaired: they lie in untouched text that this change does not affect, and are N04 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.19: `V_n ∘ F_n = [pⁿ]_G` | `G_m`, `G_a` over `𝔽_p`, `n = 2`; supersingular `E/𝔽_p`, `a_p = 0`, `n = 2` | `G_m`: `F_2 = z^(p²)`, `V_2 = id`, `[p²] = z^(p²)`. `G_a`: `0 = 0`. `E`: `E^(p²) = E`, `F_2 = π² = [−p]`, `V_2 = [−p]`, composite `[p²]` | true | none |
| 6.19: `F_n ∘ V_n = [pⁿ]` on `G^(pⁿ)`, by the stated induction | `n = 1` (6.18); `n = 2` | `F′F_1V_1V′ = F′[p]V′ = [p]F′V′ = [p][p] = [p²]`; uses that `F′` is a homomorphism, which is stated | true | none |
| 6.19: `F_n` finite locally free of degree `p^(ng)` | `g = 0` (constant `ℤ/ℓ`); `G_a^g`; elliptic `E`, `n = 2` | `ℤ/ℓ`: `F_n` an isomorphism, rank `1 = p⁰`. `G_a^g`: `𝒪[x]` over `𝒪[x^(pⁿ)]` has rank `pⁿ` per coordinate, total `p^(ng)`. `E`: `p · p = p²` | true; Tau Ceti `finrank_comp` gives the product | N01 |
| 6.19: `F_n` an fppf epimorphism; `V_n` unique (smooth) | smooth `G`; `μ_p` over `𝔽_p` (not smooth) | smooth: rank `p^(ng) ≥ 1`, so `F_n` is surjective and an fppf cover. `μ_p`: `F = 0`, `[p] = 0`, so `V = 0` and `V = id` both give `V ∘ F = [p]` | true; smoothness needed, as Check 4 says | none |
| 6.19 Check, `G_m` | `S = Spec 𝔽_p`, any `n` | `F_1 = z^p = [p]`, so uniqueness gives `V_1 = id`; `V_n = id` | true | none |
| 6.19 Check, `G_a` | `S = Spec 𝔽_p` | `[p] = 0` and `F` is an epimorphism, so `V = 0`; `V_n = 0`, `[pⁿ] = 0` | true | none |
| 6.19 Check, supersingular elliptic curve | supersingular and ordinary `E/k`, char `p` | both: `deg F_n = pⁿ`, `deg [pⁿ] = p^(2n)`, `deg V_n = pⁿ` | true, not specific to supersingular | N03 |
| 6.19 Check, `α_p` | `α_p = Spec 𝔽_p[x]/(x^p)` | `F_1: x ↦ x^p = 0`; `[p] = 0` (inside `G_a`); `End(α_p) = 𝔽_p ≠ 0`, so `V` is not unique | true | none |
| 6.19: Tau Ceti has `F_n` as a homomorphism (`iterateRelativeFrobeniusCommGrpHom`) | `#check` at the pin | `(G : CommGrp (Over S)) → G ⟶ (Over.pullback (S.iterateFrobenius p hS n)).mapCommGrp.obj G` | matches | none |
| 6.19: Tau Ceti has degree `p^g` of `F_1` (`finrank_relativeFrobenius_of_smoothOfRelativeDimension`) | `#check` at the pin | `[SmoothOfRelativeDimension n π] → finrank (relativeFrobenius π p hS) = fun _ ↦ p ^ n` | matches, for any smooth `π` | none |
| 6.18 (cited by 6.19): `F` finite locally free of degree `p^g` for smooth `G` | Stacks Lemma 50.19.5 (Tag 0FW2), Stacks book line 202852 | relative Frobenius of a smooth morphism of relative dimension `d` is finite syntomic; Tau Ceti gives the rank `p^d` | true | none |
| Layer 6 opening (C01): Klingen "closes the layer" | heading order at the head and at `8c4420f` | head: 6.16, 6.17, 6.18, 6.19, Examples; base: 6.16, 6.17, 6.18, Examples | false at both | C01 |
| 8.55 (the one Lean statement, untouched) | elaboration at this head | one `sorry` warning at line 46, nothing else | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.19 | ShimuraCompactifications §6.18 (own section) | yes | yes | one-fold `F`, `V`, both identities, naturality, base change, degree `p^g`, uniqueness |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom` | yes, `Frobenius/Twist.lean` | yes | `F_n` as a homomorphism of commutative group schemes |
| 6.19 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` | yes, `Frobenius/Smooth.lean` | yes | rank `p^g` of `F_1` |

Downstream use: AbelianDualityAndLifting §3.5 (a) for `n ≥ 1` (the use this addition serves), 5 clauses: `V_n` with `V_n ∘ F_n = [pⁿ]` → 6.19; `F_n ∘ V_n = [pⁿ]` → 6.19; naturality and base change → 6.19 (from 6.18); `F_n` an fppf epimorphism and `V_n` unique → 6.19 at constant relative dimension `g`, which suffices because a smooth group scheme's relative dimension is locally constant on `S`; rank `p^(ng)` → 6.19.

- Source locators: §6.19 cites none and derives its statement from 6.18 by the induction it gives. Stacks Tag 0FW2 of 6.18 was checked in the cached Stacks book.
- Library declarations opened at the Tau Ceti pin by `#check`: `iterateRelativeFrobeniusCommGrpHom`, `Hom.iterateRelativeFrobenius_add`, `Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `Hom.finrank_comp`; docstrings of `Frobenius/Twist.lean`, `Frobenius/Smooth.lean` and `Morphisms/Flat/Rank.lean` read. The pin has no Verschiebung of general commutative group schemes (only elliptic curves and Witt vectors).
- Duplication: no roadmap on main or at the open heads states iterated Frobenius and Verschiebung of group schemes (searched "iterated Verschiebung", "n-fold Verschiebung", `V_n ∘ F_n`). FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 is one-fold and affine; SchemeAndStackFoundations lists only the scheme-level iterate.
- Record: 10 layers at the merge base and at the head; none removed or retitled; 27 insertions and 0 deletions; no old line changed; no list line added; `Suggested.lean` unchanged; `metadata.toml` has `topic = "math.AG"` and `core = true`. No unit's fingerprint changes.
- Automatic checks: every check passed at this head. My runs: `depcheck: 164 roadmaps, 1106 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`; `Suggested.lean` elaborates with the one `sorry` warning.
- Pull request text: the description's sentences on this folder ("iterated Frobenius and Verschiebung in ShimuraCompactifications"; new sections at the end of a layer, nothing else in the folder changing) agree with the head. No section is removed or renumbered, and no supplier is added or dropped here.
- Seeded sample: of the fifteen targets, only 6.18 is relied on by the change, and its Stacks locator was checked. The other fourteen lie in untouched text that the change does not affect.
- Filed text: none found.

Overlap check: checked AutomorphicBundles, PerfectoidShimuraVarieties and AbelianSchemesAndArithmeticModuli (on main and with this pull request's additions) for the added object, and also HodgeTateAndCanonicalSubgroups and FiniteFlatGroupsAndIntegralPadicHodgeTheory. Nothing is shared: iterated Frobenius and Verschiebung of commutative group schemes are owned here and consumed by AbelianDualityAndLifting. The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only. Four passages of §6.19 (the statement, the route, the sentence on Tau Ceti, the Checks) were compared with two texts: Stacks Lemma 50.19.5 (Tag 0FW2) with its proof, and the Tau Ceti docstrings of the three files above. Nothing is shared beyond declaration names and the phrase "as a homomorphism of commutative group schemes", which the object forces. Largest share of the locators: [Lan], 66 of 217 by an earlier review's count. Contents not compared: the change adds, removes and reorders no layer.

Research link: the roadmap's targets are the arithmetic toroidal and minimal compactifications of Pink (1990), Lan (2013) and Madapusi Pera (2019), which carry higher coherent cohomology (Pilloni 2020). §6.19 iterates the Frobenius–Verschiebung of 6.18, on which the boundary Hasse invariant of 6.15 rests. This rests on the README's Summary, §§6.15 and 6.18, and its references.

Scope: mainstream mathematics — headline targets in Pink (Bonner Math. Schriften 209, 1990), Lan (LMS Monographs 36, Princeton UP, 2013), Madapusi Pera (Ann. Sci. ÉNS 52, 2019), venues from the README's references; §6.19 iterates SGA 3 VII_A's Frobenius–Verschiebung (6.18). Author's work: [BHW], refereed (Ann. Inst. Fourier 73, 2023), unused by the change.

## Not verifiable

- SGA 3, Exposé VII_A §§4.1–4.3 (the main locator of 6.18, re-edition pp. 464–472) was not opened: 6.18 is untouched, and 6.19 cites no source.
- The other fourteen targets of the seeded sample lie in untouched text that the change does not affect; their locators were not opened.
- The venues of Pink, Lan, Madapusi Pera and [BHW] were taken from the README's references; the publishers' pages were not opened.

## Source issues

- none

## For the human reviewers

- none
