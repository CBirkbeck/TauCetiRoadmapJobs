# Review of PhiGammaModulesAndIwasawaCohomology (pull request #7285 at c60d14a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `d021023`. The change is one sentence of the scope text, which now points to LocallyAnalyticDistributions §§0.3, 1.3 and 3.3 instead of its Layers 0–3; the three sections were read at this head and hold the analytic charts, the operations on distributions and the Mellin comparison the sentence names, and the title and description agree with the head. Accepted, with no finding and no small correction; three format notes on untouched text, none blocking, and two facts for the human reviewers.

## N01 — Untouched text: `README.md`, References, the entry for Berger-Wach-2004 does not list Lemme I.3.2 and Proposition III.1.2, which the route of §6.4 cites

## N02 — Untouched text: `README.md`, References, the key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With the Wach-1996 entry beside it, a reader may take the 2004 paper for joint work. A matter of taste.

## N03 — Untouched text: `Suggested.lean`, the Layer 6 bullet of the module docstring names the existence, good-basis and Iwasawa-interface theorems but not the open-disc comparison and the crystallinity criterion

They need the same absent carriers; one added clause would say why they are not stated.

## Previous findings

The previous review (of the pull request that added §§6.4–6.6, since merged) had no finding. Its remarks, at this head:

- C01 (old anchor of the heading of §6.0) — no longer applies: the heading "6.0 Wach modules" is `main`'s at the merge base, and this change does not touch it.
- N01, N02, N03 — not repaired, in untouched text the change does not affect: the References entry still reads "Exemple I.3.3, Remarque I.3.1, Propositions II.1.1, II.2.1, II.3.1, III.2.1 and III.2.2 and §III.4"; the key is unchanged; the docstring still reads "Layer 6's Wach existence, good-basis and Iwasawa-interface theorems need the embedded Wach lattices". They are N01–N03 above.

## Verified sound

The diff changes no statement; the rows are for the statements the changed sentence cites.

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| LocallyAnalyticDistributions §3.3, multiplicativity of the distribution Mellin transform | `λ = δ_a`, `μ = δ_b`, `κ` a character | left: `M(δ_a * δ_b)(κ) = M(δ_{ab})(κ) = κ(ab)`; right: `κ(a)κ(b)` | equal; convolution goes to the product, as the changed sentence's "Mellin comparison" needs | none |
| LocallyAnalyticDistributions §3.3, change of generator `γ′ = γ^u` | `κ(γ) = 1 + t`, `u ∈ ℤ_p^×`; `u = 1`; `u = −1` | `1 + t′ = κ(γ^u) = (1+t)^u`; `u = 1`: `t′ = t`; `u = −1`: `t′ = −t/(1+t)`; inverse `t = (1+t′)^{1/u} − 1` | agrees with the section's formula and with the generator changes of §2.7 here | none |
| LocallyAnalyticDistributions §1.3, pushforward and multiplication by a function | `μ = δ_x`, `f : X → Y`, `g ∈ LA(X, K)` | `(f_*δ_x)(h) = h(f(x)) = δ_{f(x)}(h)`; `(gδ_x)(h) = g(x)h(x)` | the "distribution operations" of the sentence are there | none |
| The sentence against §2.7 of this roadmap at `p = 2` | `G = ℤ_2^× = {±1} × (1 + 4ℤ_2)` | open subgroup `≅ ℤ_2`, `Δ` of order 2, two components; §3.3's hypothesis "compact abelian with an open `ℤ_p^d` subgroup" is §2.7's | same generality on both sides; no group excluded by the narrower citation | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, paragraph on measures and character spaces | LocallyAnalyticDistributions §0.3 | yes, at this head (*Polydiscs, charts and compact manifolds*) | yes: finite polydisc charts, a common radius on a compact manifold, independence of the atlas, products and strong duality | a boundary sentence, not a `*Needs:*` line |
| the same | LocallyAnalyticDistributions §1.3 | yes (*Pushforward, convolution and multiplication*) | yes: pushforward, external product, convolution, multiplication by an analytic function | — |
| the same | LocallyAnalyticDistributions §3.3 | yes (*The Mellin transform of distributions*) | yes: the Mellin transform of the Layer 0 carrier, identified with the scalar Mellin map of §2.7 here; functoriality, twists, finite coefficient extension | §3.3 there needs §2.7 here; this roadmap needs nothing from it (the only mention of that roadmap in the README is this sentence) |

- Source locators checked this round: none; the changed sentence has no locator, and no target of the seeded sample falls in it.
- Cross-roadmap citations resolved: 3 (the rows above), at this head; the pull request changes only the Dependencies paragraphs and the consumers paragraph of that roadmap, not the three sections.
- Record: 8 layers at the merge base and at the head; no heading removed, retitled or added; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as its only warning. The two elaborated signatures were compared with the README in the earlier review and the file is unchanged.
- Changes outside the folder: none beyond the seven roadmap folders that are the pull request's own.
- The pull request's text: the title and the first sentence of the description ("Replace whole-layer citations to LocallyAnalyticDistributions with the sections that supply each consumer's actual input") describe this folder's change; nothing in it is contradicted by the head, and the change removes no section, declaration or supplier.
- Other open changes to this roadmap: #3027 conflicts with `main` itself in this README (three conflicted regions against `main` and against this head alike) and leaves the changed sentence as `main` has it, so this change adds no conflict of its own.

Overlap check: read PadicHodgeTheory, NoncommutativeAndEquivariantIwasawa, WachLatticesOverTheCyclotomicTower, LocallyAnalyticDistributions; the compact abelian character space and the scalar Mellin isomorphism are owned here (§2.7) and cited by LocallyAnalyticDistributions §3.3, which owns the manifold charts, the operations on distributions and the identification of its carrier with §2.7's; nothing else shared by the change.

Source independence: changed passages only. 1 passage compared; it cites no source and was set beside the headings and labels of LocallyAnalyticDistributions §§0.3, 1.3 and 3.3, none shared beyond the names of the subjects. Largest share: KPX, 90 mentions of the key in the README. Contents not compared: the diff adds, removes or reorders no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao; Layer 6's Wach modules (Wach 1996, Berger 2004) and their comparison with `D_cris` underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). This rests on the README's References.

Scope: mainstream mathematics — the change adds no section, no target and no source, so it passes without more. The roadmap on `main` states theorems of Kedlaya–Pottharst–Xiao, Wach (Bull. Soc. Math. France 124, 1996) and Berger (Compositio Math. 140, 2004), venues as its References give them, not re-verified this round.

## Not verifiable

- The seeded sample was not read against its sources: none of its targets lies in the changed sentence or is affected by it.
- The venues in the `Scope:` line are the README's; no source was opened this round.

## Source issues

- none

## For the human reviewers

- The pull request's author shares a name with an author of three sources of untouched text on `main` (Loeffler–Zerbes, a preprint, cited in §4; LLZ-2010 and LLZ-2011 in the References). This change adds nothing that rests on them.
- #3027 also changes this README and already conflicts with `main` in it; the sentence changed here is not among its changes, so it must take this wording when it merges `main`.
