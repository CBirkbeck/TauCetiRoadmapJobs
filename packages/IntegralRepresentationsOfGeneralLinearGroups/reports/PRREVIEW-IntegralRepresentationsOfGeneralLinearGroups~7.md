# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3298 at 2e0177e)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 769 changed lines since `30bd232`. I checked that this head repairs the previous review's one finding (7.6 (a) now cites LocalFactorsOfTwistsAndTypes §2.1 (b), (d) for the bijection, in its statement, Origin, proof route, *Needs:* line and supplier list), recomputed the two new Checks of 7.4 and 7.7, and recomputed instances for every statement of the new Layer 7 and for the **In standard terms** paragraphs of Layers 1–6; the locators into Tadić (1986) and Casselman (1980) were read in the text. No statement of the change is false and no finding remains: accepted, with three small corrections and one format note, none blocking. One point is left to the human reviewers: Green (1955), the literature source cited most, could not be read.

## C01 — The description lists the suppliers each roadmap gains, but not the ones this roadmap gains

A reader of the description learns of new suppliers for ten other roadmaps and would conclude that this one gains none. At the merge base the section "Results taken from other roadmaps" said "No section takes a result from a roadmap outside this family". At this head Layer 7 takes results from RepresentationTheory/ClassicalGroups (§§0.4, 3.3, 4.1–4.3, 6.1), ReductiveGroups (Layer 7c), SmoothRepresentationsOfLocalGroups (§§SR.0.3, SR.2.1, SR.2.2, SR.2a.1, SR.3a.1, SR.3.3, SR.4.1–SR.4.3), SmoothRepresentationsOfLocalGroupsPartII (§4.1), AutomorphicSpectralTheory (§7.0b), and, in the family RiemannHypothesisForDirichletLFunctions, IntegralWeylModulesOfGeneralLinearGroups (Conventions, §§0.1, 3.1, 3.2), FiniteReductiveGroups (§§5.2, 5.4, 5.6 (b), 5.11) and LocalFactorsOfTwistsAndTypes (§2.1 (b), (d)); README lines 2050–2057 list them. All are on main.

A bullet of the same form as the others would do: "IntegralRepresentationsOfGeneralLinearGroups gains suppliers outside the family ShortGRH, all on main and named only by its Layer 7 and the paragraphs that refer to it: …", with the list above.

## C02 — The Origin lines of 7.4 and 7.5 still attribute results to Carter (1985) and Shintani (1976) without a theorem or page

The Origin lines of 7.6 and 7.8 now carry locators, and I confirmed them (see the table). Two attributions of the same kind remain bare: "the product of the Steinberg character and a character of a torus (Carter (1985))" in 7.4 (line 1734) and "Shintani's norm map and lift (Shintani, J. Math. Soc. Japan 28 (1976)" in 7.5 (line 1774). A reader cannot find either result in a book of several hundred pages or check that it is the identity 7.4 (c) or the lift of 7.5 (a). I could not read either text, so I do not propose the numbers; adding the proposition or section meant would make the two lines checkable like the others.

## C03 — 7.4 (b) states the values of the Steinberg character of `GL_n(k)` without naming the section on main that states them

7.4 (b) (line 1755) reads 4.3 (a), (e) as "the vanishing of `St_n` off the semisimple elements" and a value formula, and cites only SmoothRepresentationsOfLocalGroupsPartII §4.1, which gives the alternating sum and the degree. The standard statement it is compared with is FiniteReductiveGroups §4.6 (b) on main: `St_G(s) = ε_G ε_{C°(s)} |C°(s)^F|_p` for semisimple `s`, and `St_G(g) = 0` otherwise. The two agree: for multiplication by `z` on `k′^d`, the centraliser is `GL_d(k′)`, so §4.6 (b) gives `(−1)^{n−d}·Q^{d(d−1)/2}`, and 7.4 (b) gives `(−1)^n·∏_{0≤i<d}(−Q^i) = (−1)^{n+d}·Q^{d(d−1)/2}`.

Naming FiniteReductiveGroups §4.6 (b) in 7.4 (b), on its *Needs:* line and in the supplier list would tell the reader which standard statement 4.3 (a), (e) are being identified with. The roadmap already cites that roadmap's §§5.2–5.11, so no supplier is added.

## N01 — Untouched text: three sentences of the README narrate the library's history (1.2 line 261, 2.3 line 491, 6.8 line 1547)

The sentences beginning "On Tau Ceti's main branch, later than the revision pinned here" describe a state of the library rather than a fact at the pin, and the declarations they name are not in the pinned Tau Ceti. This is for a separate pull request: drop them, or restate them as `*In Tau Ceti:*` lines once the pin has the declarations.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 7.6 (a) bijection, as the case of LocalFactorsOfTwistsAndTypes §2.1 (b), (d) | `GL_N`, vertex of `GL_N(𝒪)`, `P = ℬ` | `G_{x,0+} = 1 + ϖM_N(𝒪)`; `J = G_{x,0+}(𝒩 ∩ GL_N(𝒪))` = integral matrices unitriangular mod `𝔭` = `I₁` (6.1 (a)); `M_{x,0+} = 𝒯₁` | holds; §2.1 (b), (d) are stated for every smooth `π` |
| 7.6 (a) `pr_𝒩∘U_t = ρ_𝒩(t)∘pr_𝒩` | `GL_2`, `t = diag(ϖ, 1) ∈ T⁺` | `t⁻¹·[[1,0],[c,1]]·t` has lower entry `ϖc ∈ 𝔭`; `[𝒩₀ : t𝒩₀t⁻¹] = q = δ_ℬ(t)⁻¹` | holds |
| 7.6 (c) `ξ_θ` against the normalised series | general `N` | `δ_ℬ^{1/2} = ∏\|t_i\|^{(N−1)/2−i}`; times `\|t_i\|^{(N−1)/2}` gives exponent `N−1−i`, the exponent of `ξ_θ` | holds |
| 7.4 (a) and its new Check | `n = 1`; `n = 2` at `1` and at an elliptic element | dim 1: `μ + 1 = 0`; at `1`: `μ − (q+1) + 1 = 0`, `μ = q = St_2(1)`; elliptic: `μ = −1 = Ind_B 1 − 1` | holds; `(−1)^{n−1}` gives `−q` |
| 7.4 (b) values of `St_n` | `g = 1`; elliptic in `GL_2`; FiniteReductiveGroups §4.6 (b) | `(−1)^n(−1)^n q^{n(n−1)/2}`; `(−1)²·(−1) = −1`; `(−1)^{n+d}Q^{d(d−1)/2}` both sides | holds (C03) |
| 7.4 (c) `R_T·St` | `m = 1`; `m = 2` at `1` | `θ = θ`; `−(q−1)·q` vs `−\|GL_2(k)\|/(q²−1) = −q(q−1)` | holds |
| 7.7 (a) Satake on exponents | element with `ϖ` at place `i`; `T_j` | `ξ_θ = q^{−(N−1−i)}θ_i(ϖ)`, `δ_ℬ^{1/2} = q^{i−(N−1)/2}`, quotient `q^{−(N−1)/2}θ_i(ϖ)`; `j(N−j)/2 − j(N−1)/2 = −j(j−1)/2` | holds |
| 7.7 (b) and its new Check | trivial representation of `GL_2(F)` | `t_1 = q+1`, `t_2 = 1`; `P_x = X² − (q+1)X + q`, roots `1, q`; `𝒮(T_1) = q^{1/2}(q^{1/2}+q^{−1/2}) = q+1`; wrong parameter gives `q^{1/2}(q+1)` | holds |
| 7.7 (c) spherical vector in every subrepresentation | `GL_2`, `θ_0/θ_1 = \|·\|^{∓1}` | `\|θ_0(ϖ)\| = q\|θ_1(ϖ)\|`: socle is a character of `det`, spherical; reversed order: socle Steinberg, excluded by the ordering | holds |
| 7.8 (b) strings | trivial `GL_2`; unitary character of `GL_1`; complementary series `GL_2` | top `q`, `m = 2`: `\|c\|² = q² = q^{N+m−2}`; `1 = q^0`; tops `q^{1/2±s}`: `q^0 < q^{1±2s} < q²`, product `q²` | holds; Tadic1986 lines 162–173 |
| 7.8 (c) ⇒ 6.8 (a), (b) | string of length `m`, `c = c₀q^{−i}` | top: `\|c\|² > q^{N+m−3} ≥ q^{N−2}`; `\|c₀\|² = q^{N−k+2i} = q^{N+m−2}` gives `k = 2i+2−m ≤ i+1` | holds |
| 7.2 (a) ring homomorphism | `𝟙 ∗ 𝟙` at `1 ∈ GL_2(k)` | stable subspaces `1 + (q+1) + 1`; `Ind_{0,2} + Ind_{1,1} + Ind_{2,0} = 1 + (q+1) + 1` | holds |
| 7.3 (a) `C_η = −R_{T_{(n)}}` | `n = 1` | `(β_ημ)∗𝟙` at `x`: `0·1 + η(x)·(−1) = −θ̃(x)`; `R_{T_{(1)}}(θ) = θ` | holds |
| 7.3 (c) degree of `Ξ_c` | `r = 3`, degrees `(1, 2)`; `r = 2` irreducible | index `q²+q+1` times `q−1` `= q³−1 = (q−1)(q²−1)(q³−1)/((q−1)(q²−1))`; `q−1` | holds |
| 7.5 (a), (b) norm and descent | `(δσ)²`; induced trivial character | `δσ(δ)σ²`; `\|Γ\|` on `GL_m(k′)`, `0` on the other cosets, so cosets of generators are unchanged when `k′ ≠ k` | holds |
| 5.4 **In standard terms** | `σ ≠ 1`, `l` prime | `σ` generates, `det Nm_σ(δ) = ∏_i σ^i(det δ) = N_{k′/k}(det δ)` | holds |
| 3.1 **In standard terms** | general | `D − λ_κ(N−1−i) − D = −λ_κ(N−1−i)`, the weight `−w₀λ_κ` | holds |
| 6.4 **In standard terms** | `ρ_𝒩(t)` invertible | `pr_𝒩` injective on `V^{I₁}` gives `U_t` injective for every `t ∈ T⁺`; converse by the route of 7.6 (a) | holds |
| 6.1 and Summary: roots of `P_x` | against 7.7 (b) | both say Satake parameter times `q^{(N−1)/2}`; `(q^{1/2}, q^{−1/2})·q^{1/2} = (q, 1)` | consistent |
| 7.9 (a) interlacing | sum of the two identities | `λ_κ(i) − λ_κ(i+1) = γ(i+1) + κ′(i+1) = κ(i+1) ≥ 0` | holds |
| Headline theorems | `Suggested.lean` (unchanged) | declares nothing; its docstring names each headline and the missing carriers; Layer 7 adds no headline | consistent |

- Previous finding (7.6 (a) restated a theorem of LocalFactorsOfTwistsAndTypes §2.1): repaired. Line 1867 now reads "`pr_𝒩` maps `V^{I₁}` bijectively onto `(V_𝒩)^{𝒯₁}` (LocalFactorsOfTwistsAndTypes §2.1 (b), (d), for `GL_N`, the vertex fixed by `GL_N(𝒪)` and `ℬ`)"; the Origin, proof route, *Needs:* line (1883) and supplier list (2055) name it.
- Previous small correction (Origin lines without locators): partly repaired. 7.6 has "Propositions 2.4 and 2.5, pp. 395–396", 7.8 has "Theorem D, pp. 338–339" and "Theorem 2.5, p. 346"; Carter and Shintani remain (C02).
- Previous format note on two missing Checks: repaired, both added and recomputed (rows 4 and 8). Previous note on untouched text: unchanged (N01).
- Literature locators read in the text: Tadic1986 lines 162–173 (Theorem D, pp. 338–339) and line 437 (Theorem 2.5, p. 346, attributed there to Bernstein); Casselman1980 lines 294–316 (Propositions 2.4, 2.5, pp. 395–396, for the Iwahori subgroup and admissible representations).
- Cross-roadmap sections resolved on main: LocalFactorsOfTwistsAndTypes §2.1 (b), (d) (also unchanged at the open head that revises that roadmap); ReductiveGroups Layer 7c; SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3, SR.2a.1 (*jacquet-lemma-smooth*), SR.3.3, SR.4.1–SR.4.3; SmoothRepresentationsOfLocalGroupsPartII §4.1; AutomorphicSpectralTheory §7.0b; FiniteReductiveGroups §4.6. LocalFactorsOfTwistsAndTypes cites no roadmap of this family, so the new citation makes no cycle.
- Record against the merge base: Layers 1–6 keep their ids, titles and statements; 0 headings removed, 10 added (Layer 7 and 7.1–7.9); no Lean declaration added, removed or restated. Changes outside the folder: only the other roadmap folders of the pull request and the family index.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 366 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no output (no declarations, so no `#check` comparison and no one-tactic probe applied).
- Overlap check: read FiniteReductiveGroups, IntegralWeylModulesOfGeneralLinearGroups, DeterminantsOfThetaLiftChains (main), DeligneLusztigTheory, LocalFactorsOfTwistsAndTypes, BaseChangeAndGaloisRepresentationsForUnitaryGroups (open and main); shared objects: the Iwahori–Jacquet bijection, owner LocalFactorsOfTwistsAndTypes §2.1 (now cited); the values of the Steinberg character, owner FiniteReductiveGroups §4.6 (b) (C03); Green's characters and Shintani descent, owner FiniteReductiveGroups §§5.2–5.11 (cited).

Source independence: changed passages only. 7 passages (the Origin lines and statements of 7.6 and 7.8, the **In standard terms** paragraphs of 6.4 and 6.8, the two new Checks) compared with 2 sources (Tadic1986, Casselman1980) and with LocalFactorsOfTwistsAndTypes §2.1: none shared beyond names and formulas. Among the literature sources Green (1955) has the largest share, 7 dated citations; its text and contents could not be read. Layer 7 is arranged by this roadmap's own layers (7.1, 7.9 ↔ Layers 1–3; 7.2–7.5 ↔ Layers 4–5; 7.6–7.8 ↔ Layer 6), not by a source's contents.
Research link: Layer 7 identifies the route's objects with Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's comparison of Iwahori-fixed vectors with Jacquet modules (Casselman 1980) and Tadić's unitary dual of `GL_N` (Tadić 1986); rests on the README's Summary and Origin lines and on Tadic1986 and Casselman1980 as read.

## Not verifiable

- Green (1955), Trans. AMS 80, Theorems 2, 9, 12–14 (Origin of 7.2 and 7.3): the publisher's page refused access and no other legal copy was found.
- Shintani (1976), J. Math. Soc. Japan 28 (Origin of 7.5): the journal's open page offers no readable file.
- Carter (1985) (Origin of 7.4), Goodman and Wallach (2009), Theorem 8.1.1 (Origin of 7.9), Fulton and Harris (1991), §15.5 (3.2 **In standard terms**): books with no legal open copy.
- Bernstein, LNM 1041 (1984): checked only through Tadić's attribution of his Theorem 2.5 to it.
- Sampled sections 6.2 and the statements of 1.2, 1.3, 4.1, 4.3, 5.1, 6.5, 6.6 outside their new paragraphs are untouched text the change does not affect; only the new paragraphs were checked there.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the changed text and in the README (7 dated citations), could not be read; wording and arrangement were not compared with it. Layer 7 follows the roadmap's own layer order.
