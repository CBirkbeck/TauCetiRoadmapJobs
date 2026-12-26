# Review of HopfBiGaloisFoldings (pull request #6838 at f7b8be9)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The finding of the previous review is repaired (the first worked example again restricts its claim about `Vec_K` and `kK` to nonabelian `K`), and so are both small corrections (§1.4 now lists §0.3 among its needs; the thesis pages in §1.3 and the References agree with the description). There are no small corrections and no format notes. One point is left to the human reviewers: Lentner's thesis, whose locators the change rearranges, still could not be read here, so those locators are unchecked.

## Previous findings

- R01 — repaired: "For nonabelian K, its representation category Vec_K distinguishes the function Hopf algebra from kK and detects the order uv in the coproduct." Recomputed on `S₃` and `C₃` below; the repair introduces no new problem.

The previous small corrections are repaired: the `*Needs:*` line of §1.4 reads "§§0.3, 1.1–1.3; HopfCentralQuotients §0.1; …" (§0.3 needs only Mathlib, so no cycle; the section check reports none); §1.3 and the References now give the thesis as Definitions 1.4–1.5 (p. 33), Theorem 1.6 (p. 36), Definition 1.9 (p. 37), Lemma 1.11 and Corollary 1.12 (pp. 38–39), which is what the description says.

The pull request's title and description agree with this head: a new roadmap, 17 sections in five layers (3+4+4+4+2), the three open suppliers named with their sections, the thesis pages as the README has them.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Worked example 1, `Vec_K` against `Rep(kK)`, nonabelian `K` | `S₃`; `C₃` as the excluded case | `S₃`: `Rep(kS₃)` has a simple of dimension 2, `Vec_(S₃)` has only invertible simples; fusion `δ_u⊗δ_v=δ_(uv)` noncommutative. `C₃`: `k^K≅kK`, now outside the claim | holds | none |
| Worked example 1, order `uv` in the coproduct | `S₃`, `u=(12)`, `v=(123)` | `uv≠vu`, so `e_u⊗e_v` occurs in `Δ(e_(uv))` and not in `Δ(e_(vu))`; with `vu` the tensor product of `Vec_K` would be reversed | holds | none |
| 1.4, use of §0.3 (now listed in its needs) | `K=S₃`, `K=C₃` | `S₃`: `K_ab=C₂`, characters `{1,sgn}` span the 2-dimensional algebra of functions on `S₃/A₃`; `C₃`: 3 characters span `k^K`. §0.3 gives separation and the count `|Hom(Σ,kˣ)|=|Σ|` for finite abelian `Σ` | holds; need is real | none |
| 1.3, antipode (its Source line changed) | `H=k`, `A=k^K`, `K=S₃` | `S(e_t)=e_(t⁻¹)`; `∑_(uv=t)S(e_u)e_v=∑_(uv=t)e_(u⁻¹)e_v` is `0` for `t≠1` and `∑_u e_u=1=ε(e_1)·1` for `t=1`; `S` maps `B_t→B_(t⁻¹)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `57dc96f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | HopfologicalAlgebra §1.2 | yes, on main | yes | bijectivity of the antipode of a finite-dimensional Hopf algebra (Larson–Sweedler) |
| 1.4 | HopfCentralQuotients §0.1 | yes, at its open head | yes | finite group of central grouplikes: Hopf ideal, quotient, coinvariants, `dim H/|A|`, faithful flatness |

- Source locators checked against the text in the changed passages: 0 (the only locators the change touches are the thesis's; see Not verifiable). The rearranged locators agree with one another in §1.3, the References and the description.
- Library declarations: none in the change; `Suggested.lean` is unchanged since the previous head.
- Cross-roadmap citations resolved: the 2 rows above; §0.3 of this roadmap read for the new need of §1.4.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 154 roadmaps, 795 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with HopfCentralQuotients, CoalgebraFiltrationsAndChevalley and PrincipalDiagonalHopfLiftings read at their open heads. No file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, ReducedYetterDrinfeldPrimeRibbonCategories, CoalgebraFiltrationsAndChevalley, DiagonalNicholsAlgebrasAndPointedGeneration, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, ConcreteFusionCategories as in the previous reviews; the change adds no object; central group-algebra quotient: HopfCentralQuotients §0.1 (cited, read again at its open head); nothing else shared.

Source independence: changed passages only; 3 passages compared (the worked example, the Source line of §1.3, the References entry), none with a source text: they hold locators and the roadmap's own computation, and the one source they cite, the thesis, could not be read; largest share ALS, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–3 are the folding construction of Lentner (thesis 2012; J. Algebra 2014) as used by Angiono–Lentner–Sanmarco (2023) to classify pointed Hopf algebras over nonabelian groups; Layer 2 is the Hopf case of invertible bimodule categories of Femić–Mejía Castaño–Mombelli (2014). Rests on the sources read.

Scope: mainstream mathematics — Angiono–Lentner–Sanmarco, Proc. London Math. Soc. 127 (2023) 1185–1245; Lentner, J. Algebra 419 (2014) 1–33; Femić–Mejía Castaño–Mombelli, J. Pure Appl. Algebra 218 (2014) 2096–2118; venues verified in Crossref metadata. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Lentner, *Orbifoldizing Hopf- and Nichols-Algebras* (LMU dissertation, second corrected version, February 2013): the locators the change rearranges (Definitions 1.4–1.5 on p. 33, Theorem 1.6 on p. 36, Definition 1.9 on p. 37, Lemma 1.11 and Corollary 1.12 on pp. 38–39) and the sentence that the cotensor maps `ι` of Definition 1.9 run opposite to `δ` were not checked: the sources service does not classify the host of the linked copy, and no other legal copy was found. The wider statements are targets of this roadmap, so no stated result rests on these locators.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the thesis is cited by its own locators in §§1.3, 1.4, 2.4 and the References, linked on the LMU repository (edoc.ub.uni-muenchen.de); the review could not read it, so those locators and page numbers are unchecked.
