# Review of SchemeAndStackFoundations (pull request #8113 at a6d41fb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `e30fd47`. The change is one supplier addition, §5.14 (dilatations of a section `x` of `L` along `r : T → S` by a section `δ` of a line bundle on `T`), at the end of Layer 5. I checked clauses (a)–(e), the route (including the flatness argument without noetherian hypotheses, which holds), both Checks, the five Mayeux–Richarz–Romagny locators and every Tau Ceti and Mathlib name the section cites. There are no findings. Accepted with three small corrections and two format notes, none blocking: another open pull request also adds a §5.14 to this layer; the source has no References entry, and its page numbers are the arXiv ones; the word "dilatation" is not said to differ from the literature's dilatation outside the regular case. Nothing is left for a human to decide.

## C01 — §5.14 is also the id that another open pull request gives to a different new section in Layer 5

The DonaldsonThomasTheoryDictionary pull request (#6898) adds "§5.14 Segre classes of cones and of closed subschemes" after §5.13 in this README. The second of the two to merge renumbers its addition and its citations. In the description's order for this folder, #6898 merges first. If it does, this pull request's §5.14 and every citation of it in TwistedBundlesAndHermitianPencilsPartIII must move to the next free id. Those citations are in that README's 21.1, 21.2, Needs and Dependencies lines and supplier contracts, and in its `Suggested.lean` module docstring.

## C02 — The new section cites Mayeux–Richarz–Romagny by page, but this README has no References entry for the paper, and the pages are those of the arXiv version

At line 10084 the section cites "Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Proposition 2.6 (p. 5) …". The `## References` list has no entry for this paper. Those page numbers are the printed pages of arXiv:2001.03597v4, where I checked all five. In the published article (Algebr. Geom. 10 (2023), 729–753), the same statements are on different pages. A reader of this roadmap holding the journal version cannot find "p. 5", and cannot find the paper at all from this README. An entry in the list's form would fix it, as the consumer's entry already does: "Mayeux–Richarz–Romagny 2023: A. Mayeux, T. Richarz and M. Romagny, *Néron blowups and low-degree cohomological applications*, Algebr. Geom. 10 (2023), 729–753; page references to arXiv:2001.03597v4."

## C03 — The section's "dilatation" agrees with the dilatation of the cited source only where `δ, x` is locally a regular pair, and the text does not say so

A reader who knows Mayeux–Richarz–Romagny's term may carry over results that fail for the object defined here. Their Lemma 2.4 says `δ` is a nonzerodivisor on the dilatation, and their Lemma 2.3 says the dilatation is an open subscheme of the blow-up. Take the second Check's data: `x = 0`, `δ = t` on `𝔸¹`. Their Definition 2.1, with centre `V(t, 0) = V(t)` along `V(t)`, gives `O[I/J] = k[t]` for `I = J = (t)`, so their dilatation is `X` itself. The object of §5.14 is `Spec k[t, u]/(tu)`, on which `t·u = 0` with `u ≠ 0`. The second Check contrasts this object with the blow-up of `(δ, x)`, but not with the source's dilatation. By (d) the two agree where `δ, x` is locally a regular pair. One sentence before "Compare the Néron blowups" would settle it, for instance: "Where `δ, x` is locally a regular pair, (d) identifies this with the dilatation of `P` with centre `D ×_S T₀` along `P ×_T T₀` in the sense of Mayeux–Richarz–Romagny, Definition 2.1. Without that hypothesis the two differ: in the second Check theirs is `X`."

## N01 — Three letters carry two meanings each in §5.14

`a` is the test morphism `Z → X` and also the unit of (b). `u` is the test section and also the tautological section of (a). `N` is the line bundle `p_X^*L ⊗ p_T^*Δ⁻¹` and also the exponent in the first Check (`δ = t^N`). Renaming one of each pair would help.

## N02 — The Downstream consumers list does not record the consumer of §5.14

Earlier additions are recorded there with their users (for example the paragraph on §§4.23–4.25). One sentence at the end of that list would do the same here: TwistedBundlesAndHermitianPencilsPartIII uses §5.14 in its 21.1, 21.2, 21.4 and 22.4.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.14 definition and (a), existence | `x = 0`, `δ = t`, `X = S = T = 𝔸¹`; test point `Z = Spec k`, `a = c = 0`, `u = 1` | `V(N) = Spec k[t,u]`, `Y = Spec k[t,u]/(tu)`; `a^*x = 0 = c^*δ·1`; unique lift `(t,u) = (0,1)` | holds | none |
| 5.14(a), affine over `X` when `r` affine | first Check, `r = id` | `Y = Spec k[t,u] → Spec k[t,v]` by `v ↦ t^N u`: a ring map, so affine | holds | none |
| 5.14(b), rescaling | first Check with `a = 2`, char `k ≠ 2` | `t^N u = (2t^N)(u/2)`: new `y = u/2 = (b^*a)⁻¹ y` | holds | none |
| 5.14(c), good locus | first Check, `t` inverted | `k[t,t⁻¹,u] ≅ k[t,t⁻¹,v]` by `v = t^N u`, `u = v/t^N` | holds | none |
| 5.14(c), zero scheme of `y` | first Check; `x = 0`, `δ = t` | `{u=0} = Spec k[t] = V(v) ×_S T`; for `x = 0`: `k[t,u]/(tu,u) = k[t] = D ×_S T` | holds in both | none |
| 5.14(d), regular pair | `O = k[t,v]`, `δ = t^N`, `x = v`; `x = 0` outside hypothesis | `O[u]/(t^N u − v) ≅ k[t,u] = O[v/t^N]`; mod `δ`: `(k[t]/t^N)[u]`; `x = 0`: `O[u]/(tu) ≠ O = O[0/t]` | holds; fails only outside hypothesis | none |
| 5.14(d), `y` a nonzerodivisor | first Check | `u` is a nonzerodivisor of `k[t,u]` | holds | none |
| 5.14(e), flatness | first Check (all hypotheses hold) | `k[t,u]` free over `k[t]` | holds | none |
| 5.14(e) needs `x` regular | `x = 0`, `δ = t` | `u ≠ 0`, `t·u = 0` in `k[t,u]/(tu)`: not flat | hypothesis needed; second Check records it | none |
| 5.14(e) needs `D` flat over `S` | `X = Spec k[t,v]`, `x = tv`, `δ = t`, `S = T = 𝔸¹` | `x` regular; `D = V(tv)` has `t`-torsion `v`; `Y = Spec k[t,v,u]/(t(u−v))`, `u − v` is `t`-torsion | hypothesis needed | none |
| 5.14(e), the route's Tor step | first Check, `I = (t^N, v)`, `A = k[t]` | `I^n/I^(n+1) ≅ (k[t]/t^N)^(n+1)`, flat over `A/δ`; `Tor_q^A` vanishes for `q ≥ 2`; induction gives `I^n` flat | holds | none |
| 5.14(e), finiteness of `b` | first Check (`s` finite type and separated) | `Spec k[t,u] → Spec k[t]`: finite type, separated, finitely presented | holds | none |
| Second Check against the source's dilatation | `x = 0`, `δ = t`; source Definition 2.1 with `I = J = (t)` | source: `O[I/J] = k[t]`, dilatation `X`; here: `Spec k[t,u]/(tu)` | differ | C03 |
| Comparison with `TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff` | statement read at the pin | `a ∈ I`, `V(a)` pulls back to an effective Cartier divisor ⇒ (unique lift to `Spec R[I/a]` ⇔ `I`, `(a)` pull back equally): as the README says | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.14 | no other roadmap | — | — | its Needs line cites only Mathlib and Tau Ceti declarations, each opened at the pin |

- Source locators: 5 of 5 checked in MRR20 (arXiv:2001.03597v4) at printed pp. 3, 4, 5, 6, 11, lines 148–159, 198–209, 230–257, 289–300, 490–498 of the extraction; each holds as cited. The venue Algebr. Geom. 10(6), 729–753 (2023) was read from the arXiv record.
- Library declarations opened at the pins: `TauCeti.AlgebraicGeometry.totalSpace` (AlgebraicGeometry/VectorBundle/Geometric/Basic.lean), `totalSpaceHomEquiv` (VectorBundle/TotalSpace.lean, whose sections are those of `q^*E`), `InvertibleSheaf` (LineBundle/Basic.lean), `Ideal.affineBlowup` (RingTheory/Ideal/AffineBlowup/Basic.lean), `Ideal.adjoinRootEquivAffineBlowup` and `Ideal.affineBlowupQuotEquivPolynomial` (AffineBlowup/RegularPair.lean, hypothesis `IsWeaklyRegular R [a, g]`), `RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv` (RingTheory/Regular/AssociatedGraded.lean), `existsUnique_comp_affineBlowup_eq_iff` (Blowup/Dilatation.lean); Mathlib `AlgebraicGeometry.Flat` (Morphisms/Flat.lean), `AlgebraicGeometry.IsAffineHom` (Morphisms/Affine.lean). No global dilatation is in Tau Ceti or Mathlib, and §5.14 adds no other duplication.
- Record: no layer, section or item of the README at `e30fd47` is removed or retitled (77 insertions, 0 deletions); old lines unchanged; no list line added.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 90 roadmaps, 386 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3`. Supplier-gap check: no gap. No change outside the folders named as the pull request's own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 `sorry` warnings only. The file is unchanged by this pull request, and §5.14 is not a headline, so no declaration is owed.
- Fingerprints: no unit of this folder changes fingerprint.
- Downstream use: TwistedBundlesAndHermitianPencilsPartIII 21.2 (existence of dilatations), 6 clauses: dilatation exists → §5.14(a); `f` affine for `r` affine → §5.14(a); `b` flat → §5.14(e); `b` separated of finite type → §5.14(e); `y` regular → §5.14(d) with (e); good locus and `{y = 0} = D ×_S T` → §5.14(c). Its 21.1 uses (a) uniqueness and (b), with `T′ = T` or `X′ = X`.
- Filed text: none found.

Overlap check: searched every roadmap on main and at the open heads, by object, for dilatations, Néron blowups and affine blow-up algebras. That search covers the closest-roadmap lists (PurityForFlatCohomology, EtaleCohomologyFoundations, StackPointsAndResidualGerbes, FunctorOfPoints, StableReduction, ModularCurves, JacobianChallenge). None owns the dilatation of §5.14. NeronModelsAndSemistableAbelianVarieties defers dilatations to this roadmap. PerfectoidQuotientsPartII §Q7.5 states only the ring identity, which §5.14 takes from Tau Ceti. The only shared id is §5.14 with DonaldsonThomasTheoryDictionary (#6898), raised as C01.

Source independence: changed passages only; 8 passages compared (the definition, (a), (c), (d), (e), the two halves of the route, the comparison sentence) with 2 sources (MRR20 at its five locators, and the Tau Ceti docstrings of Blowup/Dilatation.lean and AffineBlowup/RegularPair.lean); none shared beyond formulas. Largest share of the changed locators: MRR20, 5 of 5. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §5.14 states, over an arbitrary base, the dilatations (Néron blowups) of Mayeux–Richarz–Romagny (2023), which generalise Bosch–Lütkebohmert–Raynaud's Néron-model dilatations. Those authors use them for integral models with level structure and for torsors under Néron blowups. The roadmap as a whole is the scheme and stack base of the arithmetic roadmaps its Summary names. This rests on the README's Summary and on MRR20 §§1–3.

Scope: mainstream mathematics — the added §5.14 is the dilatation of Mayeux–Richarz–Romagny, Algebraic Geometry 10(6) (2023) 729–753 (venue read from the arXiv record), stated with its flatness in greater generality. No cited author is the pull request's author. The rest of the roadmap was accepted on main.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Misprint** in MRR20 at the proof of Lemma 2.15, p. 10 (arXiv v4): the source says the morphism is flat over `S∖S₀`, calling it `u`, while the statement names it `f`; it should be `f`; affects nothing.

## For the human reviewers

- none
