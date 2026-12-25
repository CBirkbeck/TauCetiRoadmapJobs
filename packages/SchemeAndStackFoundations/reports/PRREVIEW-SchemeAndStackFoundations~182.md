# Review of SchemeAndStackFoundations (pull request #8113 at 0f6964b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `e30fd47`. The change is one supplier addition, §5.14 (dilatations of a section `x` of `L` along `r : T → S` by a section `δ` of a line bundle on `T`), at the end of Layer 5; the folder's text is the one the previous review read. I recomputed clauses (a)–(e), the flatness route (it holds with no noetherian hypothesis), both Checks, the five Mayeux–Richarz–Romagny locators and every Tau Ceti and Mathlib name the section cites. There are no findings. Accepted with three small corrections and two format notes, none blocking; the previous review raised the same five, and this head leaves them as they were. Nothing is left for a human to decide.

## C01 — §5.14 is also the id that another open pull request gives to a different new section in Layer 5

The DonaldsonThomasTheoryDictionary pull request adds "§5.14 Segre classes of cones and of closed subschemes" after §5.13 of this README, and the two heads conflict there. The second to merge renumbers its addition and its citations. The description of this pull request already says so; if this one is second, the citations to move are those of TwistedBundlesAndHermitianPencilsPartIII (its 21.1, 21.2, 21.4 and 22.4, their Needs and Dependencies lines, and the supplier contracts).

## C02 — §5.14 cites Mayeux–Richarz–Romagny by page, but this README's References have no entry for the paper, and the pages are the arXiv version's

Line 10084 cites "Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Proposition 2.6 (p. 5) …", and the `## References` list does not name the paper, so a reader of this README cannot find it. The pages are the printed pages of arXiv:2001.03597v4 (checked there); the journal version (Algebr. Geom. 10 (2023), 729–753) is paginated differently. An entry in the list's form, as the consumer already has, settles both: "A. Mayeux, T. Richarz and M. Romagny, *Néron blowups and low-degree cohomological applications*, Algebr. Geom. 10 (2023), 729–753; page references to arXiv:2001.03597v4."

## C03 — The "dilatation" of §5.14 is the cited source's dilatation only where `δ, x` is locally a regular pair, and the text does not say so

A reader who knows the source's term may carry over its results (the divisor stays a nonzerodivisor on the dilatation, Lemma 2.4; the dilatation is open in the blow-up) to an object for which they fail. With the second Check's data, `x = 0` and `δ = t` on `𝔸¹`, the source's Definition 2.1 with `I = J = (t)` gives `O[I/J] = k[t]`, so its dilatation is `X`; the object of §5.14 is `Spec k[t, u]/(tu)`, where `t·u = 0` and `u ≠ 0`. By (d) the two agree for a regular pair. One sentence before "Compare the Néron blowups" would do, for instance: "Where `δ, x` is locally a regular pair, (d) identifies this with the dilatation of `P` with centre `D ×_S T₀` along `P ×_T T₀` of Mayeux–Richarz–Romagny, Definition 2.1; without that hypothesis the two differ, as in the second Check, where theirs is `X`."

## N01 — Three letters carry two meanings each in §5.14

`a` is the test morphism `Z → X` and the unit of (b); `u` is the test section and the tautological section of (a); `N` is the line bundle `p_X^*L ⊗ p_T^*Δ⁻¹` and the exponent of the first Check. Renaming one of each pair would help.

## N02 — The Downstream consumers list does not record who uses §5.14

Earlier additions are recorded there with their users. One sentence at the end of that list would do the same: TwistedBundlesAndHermitianPencilsPartIII uses §5.14 in its 21.1, 21.2, 21.4 and 22.4.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.14 definition, types of the equation | general | `p_T^*δ·u` lies in `p_T^*Δ ⊗ N = p_X^*L`, as `p_X^*x` does | well typed | none |
| 5.14(a), existence | `x = 0`, `δ = t`, `X = S = T = 𝔸¹`; `Z = Spec k`, `a = c = 0`, test section 1 | `Y = Spec k[t,u]/(tu)`; `0 = 0·1`; unique lift `(t,u) = (0,1)` | holds | none |
| 5.14(a), affine over `X` for `r` affine | first Check, `r = id` | `k[t,v] → k[t,u]`, `v ↦ t^N u`: affine | holds | none |
| 5.14(b), rescaling | first Check, unit 2, char `k ≠ 2` | `t^N u = (2t^N)(u/2)`: new `y = u/2` | holds | none |
| 5.14(c), good locus | first Check with `t` inverted | `k[t,t⁻¹,u] ≅ k[t,t⁻¹,v]`, `u = v/t^N` | holds | none |
| 5.14(c), zero scheme of `y` | first Check; `x = 0`, `δ = t` | `k[t,v,u]/(t^N u − v, u) = k[t]`; `k[t,u]/(tu,u) = k[t] = D ×_S T` | holds in both | none |
| 5.14(d), regular pair | `O = k[t,v]`, `δ = t^N`, `x = v`; `x = 0` (outside hypothesis) | `O[u]/(t^N u − v) = k[t,u] = O[v/t^N]`; mod `δ`: `(k[t]/t^N)[u] = (O/(δ,x))[u]`; `x = 0`: `k[t,u]/(tu) ≠ k[t]` | holds; fails only outside hypothesis | none |
| 5.14(d), `y` a nonzerodivisor | general; first Check | `y = x/δ` in `O[1/δ]`, `x` nonzerodivisor there, `δ` a unit; `u` in `k[t,u]` | holds | none |
| 5.14(e), `x` regular on `P` and `P ×_T T₀` | `x = tv`, `δ = t` on `k[t,v]` (`D` not flat) | `0 → O_X → L → L|_D → 0` exact after base change iff `Tor₁(L|_D, −) = 0`; here `Y = k[t,v,u]/(t(u−v))`, `u − v` is `t`-torsion | hypothesis needed and used | none |
| 5.14(e), Tor step and induction | first Check, `I = (t^N, v)`, `A = k[t]` | `I^n/I^(n+1) ≅ (k[t]/t^N)^(n+1)`; `Tor_q^A = 0` for `q ≥ 2`; `Tor_q(I^(n+1)) ≅ Tor_(q+1)(I^n/I^(n+1)) = 0`, `q ≥ 1` | holds | none |
| 5.14(e), colimit | general | `δ^(−n)I^n ⊂ δ^(−n−1)I^(n+1)` is multiplication by `δ` on `I^n → I^(n+1)`; union is `O[x/δ]` | holds | none |
| 5.14(e) needs `x` regular | `x = 0`, `δ = t` | `u ≠ 0`, `t·u = 0`: not flat | second Check records it | none |
| 5.14(e), finiteness of `b` | first Check | `k[t] → k[t,u]`: separated, finitely presented | holds | none |
| Second Check against the source's dilatation | `x = 0`, `δ = t`; Definition 2.1, `I = J = (t)` | source: `X`; here `Spec k[t,u]/(tu)` | differ | C03 |
| Comparison with `TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff` | read at the pin | `a ∈ I`, `V(a)` pulls back to an effective Cartier divisor ⇒ (unique lift to `Spec R[I/a]` ⇔ `I` and `(a)` pull back equally) | as the README says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.14 | no other roadmap | — | — | its Needs line names only Mathlib and Tau Ceti declarations, each opened at the pin |

- Earlier findings: the previous review had none; its three small corrections and two format notes are unrepaired at this head (the folder's text is unchanged) and stand above.
- Source locators: 5 of 5 read in MRR20 (arXiv:2001.03597v4): Definition 2.1 (printed p. 3, MRR20 line 148), Lemma 2.5 (p. 4, line 198), Proposition 2.6 (p. 5, line 230; test schemes on which the divisor is regular), Proposition 2.9 (p. 6, line 289), Proposition 2.16 (p. 11, line 490; flatness under (i) locally noetherian or (ii) locally of finite presentation). Each holds as cited; the consumer's README gives the same locators. The seeded sample lies in untouched text the change does not affect.
- Library declarations opened at the pins: `TauCeti.AlgebraicGeometry.totalSpace` (AlgebraicGeometry/VectorBundle/Geometric/Basic.lean), `totalSpaceHomEquiv` (VectorBundle/TotalSpace.lean: maps over `X` to the total space ≃ sections of `q^*E`), `InvertibleSheaf` (LineBundle/Basic.lean), `Ideal.affineBlowup` (RingTheory/Ideal/AffineBlowup/Basic.lean), `Ideal.adjoinRootEquivAffineBlowup`, `Ideal.affineBlowupQuotEquivPolynomial` (AffineBlowup/RegularPair.lean, hypothesis `IsWeaklyRegular R [a, g]`), `RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv` (RingTheory/Regular/AssociatedGraded.lean), `existsUnique_comp_affineBlowup_eq_iff` (AlgebraicGeometry/Blowup/Dilatation.lean); Mathlib `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsAffineHom`. Neither library has the global dilatation.
- Record: 77 insertions, 0 deletions; no layer, section or item of the README at `e30fd47` is removed or retitled; no list line added; `main` has no §5.14.
- Automatic checks: all passed. Dependency check: `depcheck: 134 roadmaps, 667 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3`. No supplier gap. No change outside the four folders that are the pull request's own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0, 66 `sorry` warnings and nothing else. The file is unchanged by the pull request; §5.14 is not a headline and its supplier sections of this layer carry no declaration, so none is owed. Fingerprints: no unit changes.
- Pull request's text: for this folder it says that §5.14 is added at the end of a layer, that nothing else changes here, and that the id is shared with the Segre-class section; all three hold at this head.
- Downstream use: TwistedBundlesAndHermitianPencilsPartIII 21.2 (existence of dilatations), 6 clauses: existence → §5.14(a); `f` affine for `r` affine → (a); `b` flat without noetherian hypothesis → (e); `b` separated of finite type → (e); `y` regular → (d) with (e); good locus and `{y = 0} = D ×_S T` → (c). Its 21.1 uses the uniqueness of (a) and (b).
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. The only shared id is §5.14 with DonaldsonThomasTheoryDictionary (C01).

Source independence: changed passages only; 8 passages compared (the definition, (a), (c), (d), (e), the two halves of the route, the comparison sentence) with 2 sources (MRR20 at its five locators; the Tau Ceti docstrings of Blowup/Dilatation.lean and AffineBlowup/RegularPair.lean), none shared beyond formulas; largest share of the changed locators MRR20, 5 of 5; arrangement not compared, since no layer is added, removed or reordered.

Research link: §5.14 states over an arbitrary base the dilatations (Néron blowups) of Mayeux–Richarz–Romagny (2023), which generalise those of Bosch–Lütkebohmert–Raynaud and serve integral models and torsors; the roadmap is the scheme and stack base of the arithmetic roadmaps its Summary names. Rests on the README's Summary and MRR20 §§1–2.

Scope: mainstream mathematics — the added §5.14 is the dilatation of Mayeux–Richarz–Romagny, Algebraic Geometry 10 (2023) 729–753 (venue from the arXiv record and the DOI 10.14231/AG-2023-026), with flatness stated more generally. No cited author is the pull request's author. The rest was accepted on main.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Misprint** in MRR20 at the proof of Lemma 2.15, p. 10 (arXiv v4): the source says the morphism called `u` is flat over `S∖S₀`, while the statement names it `f`; it should be `f`; affects nothing.

## For the human reviewers

- none
