# Review of SchemeAndStackFoundations (pull request #7915 at ebd44f1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 82 changed lines since `8894460`. The change appends §4.26 (the embedding of a blow-up in `ℙⁿ_X` by sections generating the twisted centre, and the blow-up of a smooth rational point) and §4.27 (connectedness of zero schemes of regular sections of ample sheaves) to the end of Layer 4. Both statements, their routes and all eight Checks were recomputed and hold; §4.27(a) agrees with Stacks Lemma 33.48.3 hypothesis for hypothesis; the cited Tau Ceti declarations exist at the pin; nothing in Mathlib, Tau Ceti or another roadmap already states either section. The folder's text is the one the previous review read, so its four small corrections and one format note stand unrepaired; none blocks. Accepted; nothing is left for a human to decide.

## C01 — §4.26 is an id that three other open pull requests also give to additions of their own

ResolutionInPositiveCharacteristic (#7690: *Ideal sheaves monomial along a strict normal crossings support*), TwistedBundlesAndHermitianPencilsPartV (#8268: *Deformation with fixed determinant*) and DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589: *Bertini theorems through a rational point and over finite fields*) each append a different §4.26 at the same place, and each conflicts with this head in this README. The second to merge renumbers its addition and its citations: if one of them lands first, §§4.26–4.27 here move up and the citations in TwistedBundlesAndHermitianPencilsPartII (its 2.1, 2.2, Layer 2 Dependencies, scope and supplier contracts) follow. The description names only #7690; it would be exact if it named #8268 and #8589 as well.

## C02 — The *Needs:* line of §4.27 lists less than its two parts use

The line names §4.13 and the ample class only, and it is the line the schedule is read from.

- Part (a) cites Stacks Lemma 33.48.3 (0FD9). Its proof ends by contradicting Lemma 33.48.1 (0FD7, `Γ(X, L^{⊗n}) = 0` for `n ≪ 0`) or Lemma 33.48.2 (0FD8); both use finite-dimensionality of coherent cohomology on a proper `k`-scheme, which is §2.6. The text names only 33.48.2.
- Part (b) uses that `L` stays ample on `X_k̄` (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.pullback`, which asks for an affine morphism, as `X_k̄ → X` is) and that a normal connected Noetherian scheme is integral (the step §0.8 takes for *rational_point_component*).

Adding §§0.8 and 2.6 and `LineBundleClass.IsAmple.pullback` to the line, and Lemma 33.48.1 beside 33.48.2, would make it complete.

## C03 — "For `m = 2` the second statement is Tau Ceti's …" in §4.26 claims more than the two declarations give

`AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` carries `[SmoothOfRelativeDimension 2 f]` for the whole of `X → Spec k`, while §4.26 assumes smoothness at `x` only (and concludes smoothness along `E` only). The `m = 2` case follows from the two declarations applied to an open neighbourhood of `x` that is smooth of relative dimension 2, blowing up being compatible with that restriction. "follows from … applied to such a neighbourhood" would be exact.

## C04 — In §4.27(b) "projective" is implied by the other hypotheses

Part (b) stands under the section's opening hypotheses: `X` proper over `k` with an ample invertible sheaf. Such an `X` is projective (Stacks, Lemma 29.40.4 (01VT), the step with which the proof of Lemma 33.48.2 begins). The word can go, or stay as a reminder marked as such.

## N01 — The lists do not yet mention the new sections

`## Downstream consumers` names the user of §§4.23–4.25 and nobody for §§4.26–4.27; one sentence would do: TwistedBundlesAndHermitianPencilsPartII uses §4.26 in its 2.1 and §4.27 in its 2.2(f). Likewise Layer 4's `### Dependencies` could say that §4.26 uses §§0.3 and 0.8 and §4.27 uses §4.13.

## Verified sound

Earlier findings: the previous review (at 77b9f38) had none; its C01–C04 and N01 are in text this head leaves as it was, and are written again above (C01 now with the two further pull requests).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.26 first statement | `𝔸²_k`, `I = (x, y)`, `H = 𝒪`, `t = (x, y)` | `X′ = {x·T₁ = y·T₀}`; `𝒪(1)` restricts to `b^*𝒪 ⊗ 𝒪(−E) = 𝒪(−E)` | holds | none |
| §4.26 first statement, twist | `ℙ²` at `[0:0:1]`, `H = 𝒪(1)`, `t = (x, y)` | `Γ(I) = 0`; `x, y` generate `I(1)`; `n = 1`; restriction `b^*𝒪(1) ⊗ 𝒪(−E)`, self-intersection `1 − 1 = 0` | holds | none |
| §4.26 degenerate centres | `I = 𝒪_X`; `I = 0` | `I = 𝒪`: `X′ = X`, `E = ∅`, a section of `ℙⁿ_X` with `𝒪(1) ↦ H`; `I = 0`: `X′ = ∅`, all `t_i = 0` | holds | none |
| §4.26 gluing step | `e ↦ w·e` | `a ⊗ (we)^j = w^j a ⊗ e^j`, so new map = `w^{−j}`·old in degree `j`; degree-zero fractions fixed; `𝒪′(1) ⊗ b^*H⁻¹ ≅ 𝒪(1)` | `𝒪′(1) = 𝒪(−E) ⊗ b^*H` | none |
| §4.26 second statement | `m = 1`: `𝔸¹`, `(t)`; `𝔾_m`, `(t − 1)` | `X′ = X`, `E = ℙ⁰_k`, `𝒪(−E)` restricted to `E` trivial `= 𝒪(1)` on `ℙ⁰`; units of `k[s]` are `k^×`, `t` transcendental | holds | none |
| §4.26 second statement | `m = 2`, chart `(u, t) ↦ (u, ut)` | fibres over `(0,0)`, `(1,0)`, `(0,1)`: `{u = 0}` a line; `(1, 0)` one point; `ut = 1, u = 0` empty | `b` not flat, chart smooth | none |
| §4.26 second statement, hypotheses | `x` `k`-rational, `X` smooth at `x` only | `x` closed (maximal in every affine open containing it); `g⁻¹(0)` étale over `k`, so discrete and reduced; `I` generated by `m` coordinates near `x` | finite type holds | none |
| §4.26 Tau Ceti pointer, `m = 2` | the two declarations at the pin | hypothesis `SmoothOfRelativeDimension 2 f` global; `IsRegularLocalRing` stalk with `ringKrullDim = 2` | needs restriction to an open | C03 |
| §4.27(a) against source | Stacks Lemma 33.48.3 | source: proper, `L` ample, `s` regular, depth ≥ 2 at closed points, connected ⇒ `Z(s)` connected; README: the same | matches | none |
| §4.27(a) controls | `ℙ² ⊔ ℙ²`, coordinate; `ℙ¹`, `𝒪(2)`, `xy`; `ℙ²`, `𝒪(2)`, `xy` | two disjoint lines; two points at depth 1; two lines meeting in `[0:0:1]` | Checks true | none |
| §4.27(b) | `ℙ²_k`, `s = x`; `k` imperfect | `X_k̄` integral of dimension ≥ 2, closed points of dimension `dim X ≥ 2`, `(S₂)` gives depth ≥ 2; `Z(s)_k̄ = Z(s_k̄)` connected | holds | C02, C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableReduction §4.1 | yes, on main (*Blowups as projective morphisms*) | yes: blow-up as relative Proj of the Rees algebra, `𝒪(1) = 𝒪(−E)` | already named in Layer 4's Dependencies |
| §4.26 | §0.3 (own) | yes | yes: a graded map onto in positive degrees gives a closed immersion | |
| §4.26 | §0.8 (own) | yes | yes: `etale_coordinates` at a smooth point | |
| §4.26 | §4.11 (own) | yes | not used by the statement or route | harmless |
| §4.27 | §4.13 (own) | yes | yes: normal implies `(S₂)` | |

- Source locators checked: 2 of 2 in the change (Stacks Lemmas 33.48.3 and 33.48.2, read in the Varieties chapter, with 33.48.1 for the route). No locator is flagged unverified. Seeded sample: none of the 15 sampled targets lies in or is affected by the change.
- Library declarations opened at the Tau Ceti pin: `isProjective_blowupToBase` (Blowup/Projective.lean), `isPullback_blowupMap_of_flat` (Blowup/Pullback.lean), `etale_coordinateBlowupChartMap` (Blowup/EtaleCoordinates.lean), `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (Blowup/Point/Smooth.lean), `exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (Blowup/Point/ExceptionalCurve.lean), `LineBundleClass.IsAmple` and `IsAmple.pullback` (LineBundle/Ample.lean).
- Cross-roadmap citations resolved: 1 (StableReduction §4.1, on main); the consumer's nine citations of §§4.26–4.27 in TwistedBundlesAndHermitianPencilsPartII match the sections.
- Automatic checks: all passed. Dependency check: `depcheck: 131 roadmaps, 646 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8894460201b2`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 66 `sorry` warnings and no other message; the change does not touch the file, and the added sections carry no Lean (the supplier's Layer 4 units of this kind have none).
- Record: 0 layers or items removed, 0 ids changed; no fingerprint changes, so no record file. `core = true` is set.
- Headline theorems: unchanged; the two sections are not headlines.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.1, embedding of the blow-up `R` of `T` at a point, 4 clauses: finite-type ideal of the point → §4.26 hypothesis; invertible `H` and sections generating `I·H` → the consumer's route; closed immersion into `ℙ^N_T` with `𝒪(1) ↦ b^*H ⊗ 𝒪(−E)` → §4.26 first statement; smoothness of `R` and `E ≅ ℙ^{m−1}` → §4.26 second statement.

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.2(f), connectedness of a divisor, 5 clauses: proper connected `X` → consumer hypothesis; ample `L` → consumer; regular section → consumer (flatness); depth ≥ 2 at closed points → consumer, or §4.13 for normal `X`; conclusion → §4.27(a).

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII, and StableReduction Layer 4; shared: the blow-up as a relative Proj with `𝒪(1) = 𝒪(−E)`, owned by StableReduction §4.1 and cited, not restated. A search of every roadmap on main and at the open heads for the Enriques–Severi–Zariski lemmas finds them only in this pull request; EtaleCohomologyFoundations' weak Lefschetz is a different statement.

Source independence: changed passages only; 4 passages (the statement and route of §4.27, the statement and route of §4.26) compared with 2 sources (the Stacks Varieties chapter §33.48; the docstrings of the cited Tau Ceti blow-up files), none shared beyond the list of hypotheses of Lemma 33.48.3, which the mathematics forces; largest share in the change: the Stacks project, 2 of 2 locators; arrangement not compared, the change adding, removing and reordering no layer.

Research link: the roadmap is the scheme-theoretic base of the arithmetic-geometry roadmaps (README Summary). The added classical results (Stacks project, Varieties §33.48; blow-ups as in EGA II) are used by TwistedBundlesAndHermitianPencilsPartII 2.1–2.2 toward the Tate conjecture for divisors on surfaces over finite fields (both READMEs).

Scope: mainstream mathematics — the change adds classical scheme theory to a roadmap on main. §4.27(a) is Stacks Lemma 33.48.3 (0FD9), read at its tag. §4.26 rests on EGA II (Publ. Math. IHÉS 8, 1961; Numdam scan), Prop. 3.1.8(iii) and §8.1, read there, and on Stacks Lemmas 31.33.13 and 54.3.1.

## Not verifiable

- none

## Source issues

- **Misprint** in stacks-project at Lemma 33.48.2 (0FD8), proof, second paragraph: the source takes the section `s` in `H⁰` of `𝒪(1)` on the projective line while working on `ℙⁿ_k`; it should be `H⁰(ℙⁿ_k, 𝒪(1))`; affects nothing.
- **Misprint** in stacks-project at Lemma 33.48.1 (0FD7), proof, condition (3): "the" stands where "to" is meant before "show"; it should read "nothing to show"; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
