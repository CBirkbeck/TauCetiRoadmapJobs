# Review of SingularRicciFlows (pull request #4719 at 8c149ca)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no finding. The new statement of §7.2 (a time, depending only on the least sphere area of the initial metric, by which the first homotopically essential surgery has happened) and the induction of §7.3 that replaces the unproved parameter-uniform target for reducible manifolds were checked step by step against Morgan–Tian, Chapter 18, and recomputed; they hold. There are one small correction and one format note, neither blocking, and two facts for the human reviewers (the route for §7.3 items 3 and 7 is the roadmap's own and is in no cited source).

## C01 — The induction of §7.3 treats `𝓜₀` as connected, and item 3 does not assume it

Item 3 is stated for a closed orientable `𝓜₀`, which may be disconnected, while the induction (line 944) sets `M = 𝓜₀` and, when `π₂(M) ≠ 0`, takes `t*` from the statement of §7.2, whose hypothesis is "let `M` be connected". A reader applying the route to a disconnected initial slice has no `t*`.

The gap closes with what the induction step already says: by §5.3's uniqueness the flow of a disjoint union is the disjoint union of the flows of the components. Add "for connected `𝓜₀`; in general apply it to each component, as in the induction step" to the sentence that states what is proved.

## N01 — The `*Needs:*` line of §7.3 omits §1.5

The `π₂(M) ≠ 0` step of the induction uses §1.5 (the slice of a surgery spacetime at a surgery time is open in the post-surgery manifold, line 961); the line at 979 lists §§1.2, 1.4, 3.3, 4.1, 4.3–4.4, 5.3, 7.1–7.2.

## Previous findings

- R01 — repaired: "and in cases 1, 3 and 4 it is a `κ₀`-solution (Bamler–Kleiner 2022, Lemma C.1(a); the last sentence of Bamler–Kleiner 2019, Theorem 3.2, says cases (a)–(c) … and is corrected here)"; the Check now says "only outside case 2".
- R02 — repaired: "For reducible `M` this roadmap does not claim the parameter-uniform form"; §7.2 states the "uniform time of the first essential surgery" with `t* = ((1 + W₂(g₀)/4π)⁴ − 1)/4`, and §7.3 proves items 3 and 7 "by induction on the number `n(M)` of prime summands".
- R03 — repaired: "The definitions of Layer 1 and the theorems of §5.3 are invariant … Two statements use this particular `ρ`: the identity `ρ = R^{−1/2}` of §1.2 … and the hypothesis that the scale has not decreased in §4.3's Bryant-like geometry".
- C01 — repaired: "With `ψ` a smoothing of the distance from a fixed point with controlled derivatives (the distance itself is not smooth, as Definition 2.1 requires)".
- N01 — repaired: "Bamler–Kleiner 2022, §§6.5–6.6 and Appendix A" and "on spacetimes (§6.6)".

## Verified sound

| Statement | Instances tried | Values computed (README / source or own computation) | Result | Change |
|---|---|---|---|---|
| §7.2 uniform time of the first essential surgery (Morgan–Tian Def 18.6, Claim 18.8, §2.4, Lemmas 18.10, 18.11, Claim 18.12, Prop 18.9, Prop 15.12, Lemma 2.22) | `u = 1 + 4t`; round `S²(1) × S¹`; `T = t*` | `w₂ = (W+4π)u^{3/4} − 4πu`: `w₂′ = 3(W+4π)u^{−1/4} − 16π = −4π + 3w₂/u`; `w₂(0) = W`; `w₂ < 0` iff `t > t*`. `W = 4π`: `t* = 15/4 ≥ 1/2` (actual extinction) | true; equals source formula at `T₀ = 0` | none |
| same, comparison at surgery times | trivial sphere with tube between two cuts; punctured `RP³` cut off | one side a ball, so one component ≃ `X`, rest `S³`; punctured-`RP³` sphere trivial only if `X = RP³`, where `π₂ = 0` | source's proof uses only triviality of the spheres in `X` (`Amath-0607607` line 17799) | none |
| same, topology | `A # B`; `X′ # (S² × S¹)`; `X` removed | separating essential: both sides not homotopy balls, each has fewer summands; non-separating: one fewer; removed: only `S³` left | as stated | none |
| §7.3 induction for items 3 and 7 | `S³` (n = 0); `S² × S¹` (n = 1, `π₂ ≠ 0`); `L # L′` (n = 2); irreducible aspherical | `S³`, space forms: base case, extinct; `S² × S¹`: components at `t₁` are `S³`; `L # L′`: components `S³`, `L`, `L′`, each base case | well-founded; restriction to `[t₁, ∞)` is a singular flow since the canonical neighbourhood assumption is slice by slice (§1.3) | C01 |
| §7.3 embedding of a closed component in a surgery slice | compact `C ⊆ 𝓜_{t₁}` | `C ⊆ {t ≤ t₁, R ≤ max_C R} ⊆ V_j` for large `j` (§3.3); image open and compact in an open subset of the post-surgery manifold, so a component | as stated | N01 |
| Conventions 3, invariance of `ρ` (BK22 §5 after (5.3); BK19 after Lemma 3.32) | cylinder `S²(1) × ℝ`; unit `S³` | `R/|Rm|`: `2/2 = 1`; `6/(2√3) = √3`; source claims invariance for §5.1's discussion and the main results of §1.3 | as stated | none |
| §2.3 classification, `κ₀` clause (BK22 Lemma C.1(a)) | unit `S³/Γ` | `|Rm|² = 2·3·2 = 12`, `r = 12^{−1/4} ≈ 0.537`, `κ ≤ 2π²/(|Γ| r³) ≈ 127/|Γ| → 0` | cases 1, 3, 4 only; Check agrees | none |
| §3.1 Check (Kleiner–Lott Def 2.1) | distance function | not smooth at the point and cut locus; smoothing with controlled derivatives meets the definition | as stated | none |
| §5.1 locators (BK22 §§6.5, 6.6) | — | §6.5 begins before Definition 6.11's flow equations, §6.6 "Maps between Ricci flow spacetimes" holds Lemma 6.23 | as stated | none |

The rows for the statements the change does not touch stand as in the previous review, of `5353de1`.

- Source locators read against the text this round: 14, in 3 sources (Morgan–Tian: Lemma 2.22, Proposition 15.12, Definitions 18.4 and 18.6, Proposition 18.7, Claim 18.8, §2.4 of Chapter 18, Proposition 18.9, Lemmas 18.10 and 18.11, Claim 18.12; Bamler–Kleiner 2022: §5 after (5.3), §§6.5–6.6; Bamler–Kleiner 2019: Lemma 3.32 and the remark after it).
- Seeded sample: of its targets the change touches §1.2 (through Conventions 3), §3.1, §5.3's use in §7.3 and §4.4's use in §7.3; each was read against the passage that cites it.
- Cross-roadmap citations resolved on main: GeometricTopology §8.2 (Kneser and Milnor, uniqueness up to order), §8.6 (Poincaré conjecture); Poincare3D §9.5 (least sphere area and its variation, Morgan–Tian Lemmas 18.10–18.11), §4.2.
- Elaboration of `Suggested.lean` (unchanged since the previous review): `sorry` the only warnings (two). No Lean statement changed.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap is not yet in the merge order and is placed after its last supplier. No change outside the folder.
- Pull-request text: title and description agree with the head (a new roadmap; suppliers Poincare3D and RicciFlow; consumer DiffeomorphismGroupsOfThreeManifolds); the description does not mention the parameter-uniform form, so the change leaves it true.
- Ownership of the new statement: no roadmap on main or open pull request other than this one states a uniform time for the first essential surgery; Poincare3D §9.5 owns the sphere-area inequality it uses and is cited.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main), as in the previous review; the change adds one owned statement (uniform time of the first essential surgery), which none of them states; least sphere area and its variation: Poincare3D §9.5, cited; prime decomposition and the Poincaré conjecture: GeometricTopology §§8.2, 8.6, cited. Nothing with two owners.

Source independence: changed passages only; 5 passages compared with 3 sources (Morgan–Tian, Bamler–Kleiner 2022, Bamler–Kleiner 2019), none copied (the route of §7.2 shares with Morgan–Tian's proof of Proposition 18.9 the formulas the mathematics forces and is arranged differently). Largest share Bamler–Kleiner 2019, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3, 4 and 8.

## Not verifiable

- Ye 1993, Ehrlich 1974, Bryant's 2005 notes, Kleiner–Lott 2008 §§87–91, Bamler's papers A–D: not opened this round; the passages citing them are unchanged since the previous review.
- The new route of §7.2 and §7.3 is in no source; it was checked by argument and computation, not against a published proof.
- Journal numbering of the cited papers: only the arXiv versions the README cites were read.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged `^{h′}` on one line of §7.3 where a code span opened on the previous line wraps across the line break; the flagged text is inside code spans.

## Source issues

- **Error** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.2, printed page 8: the source says the solution is a κ₀-solution in cases (a)–(c), which include the round spherical quotients; it should be every case other than (b), as in Bamler–Kleiner 2022, Lemma C.1(a); affects a stated result.
- **Gap** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) at Theorem 3.30, printed page 17: the source proves the uniform extinction bound by pointing to Theorem 2.16(b) of its reference BK17a, which has no such item in arXiv v1; it should give or cite the argument; affects a stated result.
- **Gap** in Bamler–Kleiner 2017 (arXiv:1712.06197v1) at the proof of Theorem 2.16(3), printed page 14: the source asserts a time, uniform over surgery flows from the given initial data, after which components are aspherical or spheres, citing two papers without argument; it should derive the uniformity for reducible manifolds; affects a stated result.
- **Gap** in Bamler–Kleiner 2023 (arXiv:2108.03302v2) at Theorem 2.6(4), printed page 5: the source states the assertion for every compact manifold modelled on Nil but argues only the non-Haken case, where Lemma 2.7 applies; it should assume non-Haken or treat the Haken case; affects nothing.
- **Misprint** in Bamler–Kleiner 2022 (arXiv:1709.04122v2) at Definition 5.6, printed page 28: the source bounds the closeness norm by δ, which is not a parameter of the definition; it should be ε; affects nothing.
- **Misprint** in Bamler–Kleiner 2019 (arXiv:1909.08710v1) after Definition 3.26, printed page 16: the source asserts continuity of a quantity named with the subscript "injrad" that is not defined; it should be the initial condition scale; affects nothing.

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Lemma B.1.
- §7.2's uniform time of the first essential surgery and §7.3's induction for items 3 and 7 are the roadmap's own route, in no cited source (the README says so, lines 830 and 945); this review checked them and found no error.
