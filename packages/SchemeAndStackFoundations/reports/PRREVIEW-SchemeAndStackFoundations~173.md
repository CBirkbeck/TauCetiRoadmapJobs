# Review of SchemeAndStackFoundations (pull request #7915 at 77b9f38)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 82 changed lines since `8894460`. The change appends two sections to the end of Layer 4. §4.26 embeds a blow-up in projective space by sections generating the twisted centre, and treats the blow-up of a smooth rational point. §4.27 is the Enriques–Severi–Zariski connectedness of zero schemes. Both are correct as stated and every Check holds; the one source the change cites matches Stacks Lemma 33.48.3; and neither Mathlib, Tau Ceti nor another roadmap already states them. The review is accepted with four small corrections (an id collision with another open pull request, an incomplete *Needs:* line in §4.27, an imprecise pointer to Tau Ceti's `m = 2` case, a redundant hypothesis) and one format note, none of them blocking. Nothing is left for a human to decide.

## C01 — §4.26 is also the id that #7690 gives its own addition to this layer

ResolutionInPositiveCharacteristic's pull request #7690 appends a different §4.26 (*Ideal sheaves monomial along a strict normal crossings support*) in the same place, and the two heads conflict in this README. The second to merge renumbers its addition and its citations. If #7690 merges first, §§4.26–4.27 here become §§4.27–4.28, and TwistedBundlesAndHermitianPencilsPartII's citations of them follow (2.1, 2.2, its Dependencies, its scope paragraph and its supplier contracts). The description already says this.

## C02 — The *Needs:* line of §4.27 omits most of what its two parts rest on

*Needs:* lines are read mechanically for scheduling, and this one lists only §4.13 and the ample class.

- **Part (a).** It cites Stacks Lemma 33.48.3 (0FD9, p. 2929), whose proof ends by contradicting either Lemma 33.48.1 (0FD7, the vanishing of `H⁰(X, L^{⊗−n})`) or Lemma 33.48.2 (0FD8). Both rely on the finiteness of coherent cohomology on proper schemes, which is §2.6 here. The text of (a) names only 33.48.2.
- **Part (b).** Its route uses two facts the line does not cite:
  - `L` stays ample on `X_k̄`: Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.pullback`, along the affine morphism `X_k̄ → X`.
  - A normal, connected, locally Noetherian scheme is integral: Stacks, Lemma 28.7.7 (033N), the step that §0.8's *rational_point_component* takes.

The repair is to add §§0.8 and 2.6 and `LineBundleClass.IsAmple.pullback` to the line, and to name Lemma 33.48.1 beside 33.48.2.

## C03 — The sentence "For `m = 2` the second statement is Tau Ceti's …" in §4.26 overstates the match

The two Tau Ceti theorems differ from §4.26's second statement in their hypotheses:

- `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` assumes that `X → Spec k` is smooth of relative dimension 2 on the whole of `X` (and it allows any closed point whose residue field is étale over `k`).
- §4.26 assumes smoothness only at `x`.

The case `m = 2` follows from the two declarations once they are applied to an open neighbourhood of `x` on which `X` is smooth of relative dimension 2, since blowing up commutes with that restriction. Writing "follows from … applied to such a neighbourhood" would make the sentence exact.

## C04 — In §4.27(b), "projective" adds nothing

A proper `k`-scheme with an ample invertible sheaf is already projective: Stacks, Lemma 29.40.4 (01VT), which the proof of Lemma 33.48.2 uses for exactly this. The word could be dropped, or kept as a reminder.

## N01 — Downstream consumers does not name the user of §§4.26–4.27

The paragraph names FlatCohomologyOfHenselianAndCompleteRings as the user of §§4.23–4.25 but nobody for §§4.26–4.27. One sentence would keep it current: TwistedBundlesAndHermitianPencilsPartII uses §4.26 in its 2.1 and §4.27 in its 2.2(f).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.26 (i): embedding and restriction of `𝒪(1)` | `X = 𝔸²_k`, `I = (x, y)`, `H = 𝒪`, `t = (x, y)` | `X′ = {x·T₁ = y·T₀} ⊂ 𝔸² × ℙ¹`; `𝒪(1)` restricts to `b^*𝒪 ⊗ 𝒪(−E) = 𝒪(−E)` | holds (Check 1) | none |
| §4.26 (i): the twist is needed | `ℙ²_k` blown up at `P`, `H = 𝒪(1)`, two lines through `P` | `Γ(I) = 0`; `Γ(I(1))` is 2-dimensional; restriction is `H − E`, square `1 − 1 = 0`: a pencil, not very ample | holds (Check 2) | none |
| §4.26 (i): degenerate ideals | `I = 𝒪_X`; `I = 0` | `I = 𝒪`: `X′ = X`, `E = ∅`, a section of `ℙⁿ_X → X` with `𝒪(1)` restricting to `H`; `I = 0`: `X′ = ∅`, all `t_i = 0` | holds | none |
| §4.26 route: change of local generator | `e ↦ w·e`, `w` a unit | new isomorphism = `w^{−j}` times the old one in degree `j`; fixes every `a/fⁿ` on `D₊(f)`; scales degree-one sections by `w^{−1}` | glues to `𝒪′(1) ≅ 𝒪(1) ⊗ b^*H`; EGA II 3.1.8(iii) | none |
| §4.26 (ii), `m = 1` | `X = 𝔸¹`, `I = (t)`; `X = 𝔾_m`, `I = (t − 1)` | Rees algebra `k[t][U]`, `X′ = X`, `E = Spec k = ℙ⁰`; `t` is a nonconstant unit on every nonempty open of `𝔾_m`, so no open is `𝔸¹` | holds (Checks 4–5) | none |
| §4.26 (ii), `m = 2`: `b` not smooth | chart `(u, t) ↦ (u, ut)` of `Bl₀𝔸²` | fibres over `(0,0)`, `(1,0)`, `(0,1)`: a line, a point, empty; the chart is `𝔸²`, smooth | holds (Check 3) | none |
| §4.26 (ii), general `m` | `x` `k`-rational; étale `g : V → 𝔸^m` with `g⁻¹(0) = {x}` | closure of `x` is integral with function field `k`, hence a point; `b⁻¹V` is étale over `Bl₀𝔸^m`; `E = Proj k[T₁..T_m] = ℙ^{m−1}` with `𝒪(−E)` restricting to `𝒪(1)` | holds | none |
| §4.26 (ii): pointer to Tau Ceti for `m = 2` | the two Tau Ceti theorems | `[SmoothOfRelativeDimension 2 f]` on all of `X`; closed `x` with étale residue field; `toInvertibleSheaf` is the ideal `𝒪(−E)`, restricting to `𝒪(1)` | holds after restricting to an open | C03 |
| §4.27 (a) against its source | Stacks Lemma 33.48.3 (0FD9), p. 2929 | source: proper over `k`, `L` ample, `s` regular, depth ≥ 2 at closed points, `X` connected; README: the same five hypotheses and conclusion | matches | none |
| §4.27 (a): controls | `ℙ² ⊔ ℙ²` with `𝒪(1)` and a coordinate; `ℙ¹` with `𝒪(2)` and `xy`; `ℙ²` with `𝒪(2)` and `xy` | two disjoint lines (not connected); two points (depth 1); two lines meeting at `[0:0:1]` (connected, reducible) | Checks true | none |
| §4.27 (a): `Z(s)` empty? | `Z(s) = ∅` | then `s` trivialises `L`, `𝒪` is ample, so `X` is quasi-affine and proper, hence finite; contradicts `dim 𝒪_{X,x} ≥ 2` | `Z(s) ≠ ∅` | none |
| §4.27 (b) | `ℙ²_k`, `s = x`; `k` imperfect | `X_k̄` normal and connected, hence integral (033N); closed points have dimension ≥ 2; `(S₂)` gives depth 2; `L_k̄` ample (affine pullback) | holds; "projective" is implied (01VT) | C02, C04 |
| §4.27: inputs of the route | proof of Stacks 0FD9 | contradicts 33.48.1 (`H⁰`) or 33.48.2 (`H¹`); both need coherent cohomology of proper schemes (§2.6) | *Needs:* lists only §4.13 | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableReduction §4.1 | yes, on main | yes: the blow-up of a finite-type ideal is the relative Proj of the Rees algebra, with `𝒪(1)` the invertible ideal `I·𝒪 = 𝒪(−E)` | already a supplier of Layer 4; StableReduction needs nothing from this roadmap |
| §4.26 | §0.3 (own) | yes | yes: *relativeProj_closedImmersion* (a graded surjection gives a closed immersion pulling `𝒪(1)` back to `𝒪(1)`) | the composite through `Sym(𝒪^{n+1}) → Sym(I·H)` is one step more |
| §4.26 | §0.8 (own) | yes | yes: `etale_coordinates` (Tau Ceti `SmoothOfRelativeDimension.exists_etale_affineSpace`) | |
| §4.26 | §4.11 (own) | yes | not used by the statement or the route | harmless |
| §4.27 | §4.13 (own) | yes | yes: normal implies `(S₂)` (Tau Ceti `satisfiesSerreS_two_of_forall_isIntegrallyClosed`) | |

- Source locators checked: 2 of 2 in the change (Stacks 33.48.3 (0FD9) p. 2929 and 33.48.2 (0FD8) pp. 2927–2928, in the cached Stacks book). For the routes: Stacks 28.7.7, 29.40.4, 31.33.13 and 54.3.1, and EGA II Prop. 3.1.8(iii) (pp. 51–52) and (8.1.1) (pp. 152–153). Seeded sample: none of the 15 sampled targets falls in or is affected by the change.
- Library declarations opened at Tau Ceti f98bd9c3:
  - `isProjective_blowupToBase` (Blowup/Projective.lean:68)
  - `isPullback_blowupMap_of_flat` (Blowup/Pullback.lean:231)
  - `etale_coordinateBlowupChartMap` (Blowup/EtaleCoordinates.lean:113)
  - `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (Blowup/Point/Smooth.lean:40)
  - `exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (Blowup/Point/ExceptionalCurve.lean:127)
  - `LineBundleClass.IsAmple` (LineBundle/Ample.lean:140) and `IsAmple.pullback` (:256)
  - `IsEffectiveCartier.toInvertibleSheaf` (EffectiveCartierDivisor/Invertible.lean:339)
- Cross-roadmap citations resolved: StableReduction §4.1 on main; own §§0.3, 0.8, 4.11, 4.13. The consumer's uses in TwistedBundlesAndHermitianPencilsPartII 2.1, 2.2(f) and its supplier contracts match the two sections.
- Automatic checks: all passed at this head. Dependency check: "80 roadmaps, 308 edges, 0 problem(s)". Section check: "0 finding(s) against 8894460201b2".
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 in 54 s with 66 `sorry` warnings and nothing else. The change does not touch the file.
- Fingerprints: no unit of the folder changes; no record file is needed.
- Headline theorems: unchanged. The added sections are not headlines and carry no Lean.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.1(a), the embedding of `R = Bl_b T` over `T`. 5 clauses:
- the scheme `T`: a consumer surface;
- the ideal of the closed point `b`, of finite type: §4.26 hypothesis, `T` Noetherian;
- `f^*H` invertible: §4.26;
- `t_i ∈ Γ(T, f^*H)` generating `I_b·f^*H`: the consumer's route;
- a closed immersion into `ℙ^N_T` with `𝒪(1)` restricting to `p^*f^*H ⊗ 𝒪(−E)`: §4.26 (i).

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.2(f), `D_X = Z(p^*x)` connected. 6 clauses:
- `X` proper over `k`: `p` finite onto `ℙ²_k`;
- `p^*H` ample: the consumer's Stacks 0892;
- `p^*x` regular: `p` flat;
- depth ≥ 2 at closed points: `(f₁, f₂)` stays regular in the flat local ring `𝒪_{X,ξ}`;
- `X` connected: a hypothesis;
- the conclusion: §4.27 (a).

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations (§F.7), StableReduction (Layer 4), ModularCurves, AdicCoefficientsAndComparisonsPartII, StackPointsAndResidualGerbes and FunctorOfPoints, and by search EtaleDualityAndPerverseSheaves and the open heads.
- Shared: blow-ups as a relative Proj with `𝒪(1) = 𝒪(−E)`, owned by StableReduction §4.1 and cited by §4.26.
- EtaleCohomologyFoundations §F.7 is étale weak Lefschetz, a different statement from §4.27.
- No roadmap, open or on main, states the twisted embedding, the smooth-point blow-up or the connectedness of zero schemes.
- The one id clash is with #7690 (C01).

Source independence: changed passages only. 6 passages (the statement, route and Checks of §4.26 and of §4.27) were compared with 3 sources: the Stacks book (whole book, 8-word runs), 11 cached OAI26lib Lean files on blow-ups and very ampleness, and the Tau Ceti Blowup docstrings. No 8-word run is shared with the Stacks book. The only shared runs elsewhere are stock phrases and declaration names of 7 words or fewer. Largest share: the Stacks project, 2 of 2 locators in the change. The arrangement was not compared, because the change adds, removes and reorders no layer.

Research link: SchemeAndStackFoundations is the scheme-theoretic base of the arithmetic roadmaps (README Summary: de Jong's alterations, Grothendieck duality, the Weil bound). The two classical results it adds (Stacks §§31.33, 33.48, 54.3; EGA II §§3.1, 8.1) are inputs that TwistedBundlesAndHermitianPencilsPartII 2.1–2.2 use toward the Tate conjecture for divisors over finite fields. This rests on both READMEs and the sources.

Scope: mainstream mathematics — the change adds classical scheme theory to a roadmap on main. §4.27(a) is Stacks Lemma 33.48.3 (0FD9), read at p. 2929. §4.26 rests on EGA II (Publ. Math. IHÉS 8, 1961; Numdam scan), Prop. 3.1.8(iii) and §8.1, read there, and on Stacks Lemmas 31.33.13 and 54.3.1.

## Not verifiable

- none: every locator the change gives was read in the cached Stacks book.

## Source issues

- **Misprint** in stacks-project at Lemma 33.48.2 (0FD8), proof, p. 2928: the source takes the section `s` in `H⁰` of `𝒪(1)` on the projective line while working on `X = ℙⁿ_k`; it should be `H⁰(ℙⁿ_k, 𝒪(1))`; affects nothing.
- **Misprint** in stacks-project at Lemma 54.3.1 (0AGQ), p. 4507: the word "with" in the statement is misspelled; it should read "with exceptional divisor `E`"; affects nothing.
- **Misprint** in stacks-project at Section 54.3 (0AGP), opening sentence, p. 4507: "the" stands for "to" before "formally define"; it should read "to formally define"; affects nothing.
- **Misprint** in stacks-project at Lemma 33.48.1 (0FD7), proof, p. 2927: "the" stands for "to" before "show"; it should read "nothing to show"; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
