# Review of HeightsRationalPointsAndObstructions (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `784cd2c`. The change is the supplier addition §2.30, on direct images of twisted modules along finite locally free morphisms. Its four clauses (the weight is kept, ranks multiply by the degree, the projection formula, base change) were recomputed and hold, its two Checks are true and test something, its supplier citations resolve to sections that state what it uses, and both Lieblich locators support the weight-one case it generalises. There is no finding. There are five small corrections and two format notes, none blocking; they are those of the previous review, which read this same head, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §2.30 cites the whole of SchemeAndStackFoundations Layer 0, although its own route names the one section it uses, §0.32

As written, §2.30 waits for every section of that layer, including the G-ring and Frobenius sections it never uses, and the line carries a description in prose where an id belongs. In §2.30 (line 1439) the *Needs:* line ends "SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms: ranks and the projection formula)", while the route of the same paragraph says "by SchemeAndStackFoundations §0.32". That section (SchemeAndStackFoundations README, line 2661 at this head) states the rank, projection-formula and base-change facts used. The fix is "SchemeAndStackFoundations §0.32" on the *Needs:* line.

## C02 — The README's supplier lists do not record what §2.30 takes

Layer 2's `### Dependencies` paragraph (line 1456) names SchemeAndStackFoundations §§0.8–9 and 2.22 and no section of AlgebraicModuliForArithmeticGeometry; the SchemeAndStackFoundations entry of `## Exact supplier contracts` lists §§0.8–9, 1.13–17, 2.3, 2.11, 2.15, 2.22 and 3.1–7, not §0.32. A reader of the contracts misses the new edge. A sentence at the end of each would do, for instance "Section 2.30 uses SchemeAndStackFoundations §0.32 and AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2."

## C03 — The base-change clause of §2.30 does not say whether X̃ is noetherian

§2.6a defines twisted modules over a noetherian base only, and §2.30 claims base change "along every X̃→X". For X̃ the spectrum of a polynomial ring in infinitely many variables the base-changed modules lie outside that definition. Both readings are true: f_𝒢 is affine, and the direct image of quasi-coherent modules along an affine morphism commutes with every base change (for schemes, Tau Ceti's `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, in `AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`). The README should choose: "along every X̃→X with X̃ noetherian", or say that the clause is about quasi-coherent modules on 𝒢 ×_X X̃.

## C04 — Untouched text: README, References, line 3099, the Lieblich entry gives arXiv math/0511244 the wrong title

§2.30 cites "Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1", and the reader's only way to the paper is this entry, "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that arXiv id is titled *Twisted sheaves and the period-index problem* on its first page (lieblich arXiv v4 line 6), and the locators of §§2.6a, 2.6c and 2.30 are in it. Only the title is wrong. For a separate pull request: correct the title and widen the locator to §§3.1 and 4.1.1.

## C05 — SchemeAndStackFoundations §0.32, which §2.30 cites, is added under that id by three other open pull requests as well

#4629, #7690 and #7710 each add a §0.32 to SchemeAndStackFoundations with another subject. The second to merge renumbers its addition and its citations; if that is this pull request, the citation of §0.32 in the route of §2.30 (and on its *Needs:* line once C01 is applied) follows the new id.

## N01 — §2.30 writes TeX-style braces outside code spans

`f_{𝒢*}` and `f_𝒢^*E` (line 1439) and `ζ^{2·2}` (line 1443): put them in code spans or write them in Unicode (ζ⁴ for the last).

## N02 — `TwistedModule.pushforward` is in code font, but `Suggested.lean` declares no such name

A reader cannot tell it from a declaration. Write it as a proposed name in prose, or declare it. RankGapsOnThickCrosses repeats the name in its supplier contract.

## Previous findings

The previous AI review read this same head and had no finding. Its five small corrections and two format notes are not repaired, since the head is unchanged: the *Needs:* line still reads "SchemeAndStackFoundations Layer 0 (its section on direct images …)" (C01); the Dependencies paragraph and contracts are as before (C02); "along every X̃→X" stands (C03); the reference still reads "Moduli of twisted sheaves" (C04); the id §0.32 is still shared (C05); the braces and the code-font name stand (N01, N02). Each was verified again and is carried above; none blocks.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main and at this head (README line 1908) | yes: `IsGerbe` with local nonemptiness and local isomorphism; gerbes stable under equivalence over the site | untouched by this pull request |
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main and at this head (line 1982) | yes: `AbelianBanding`, isomorphisms A(U)→Aut(x) compatible with restriction, so the μ_n-band restricts to 𝒢 ×_X X′ | untouched by this pull request |
| 2.30 | SchemeAndStackFoundations Layer 0; the route names §0.32 | §0.32 is added at this head (line 2661) | yes: *rank_pushforward* (constant rank r·m for finite flat finitely presented f of constant rank r), *affineProjectionFormula*, base change for affine f via Tau Ceti | whole layer cited (C01); id shared with other open additions (C05) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.30: weight kept | Bμ₃×X, i=2, X′=X⊔X; n=1; n=p in characteristic p | Direct image F₁⊕F₂, inertia acts by ζ² on each summand: weight 2. Degree-multiplied model: 2·2=4≡1 mod 3. n=1: weight 0 both sides. μ_p diagonalisable, grading kept. | holds | none |
| §2.30: rank d·r | d=2, r=1; d=0; Frobenius of 𝔸¹, r=2; degrees (2,1) on a two-point base | 2=2·1; 0=0·r; 2p=p·2; (2r, r) not constant, so constant degree is needed and is assumed | holds | none |
| §2.30: projection formula | E=O; X′=X⊔X, E of weight j | f_*(F′)⊗O=f_*F′; (F′₁⊗E)⊕(F′₂⊗E)=(F′₁⊕F′₂)⊗E, weight i+j on both sides | holds | none |
| §2.30: base change | X̃=Spec κ(x); X̃ non-noetherian | Fibre of f_*F′ at x = sections over the fibre 𝒢′_x; non-noetherian X̃: true for quasi-coherent modules, outside §2.6a's carrier | holds; carrier unstated | C03 |
| §2.30: 𝒢′ is a carrier of §2.6a | X′ finite over noetherian X | X′ noetherian; 𝒢′→X′ a gerbe (base change), band μ_n restricted | holds | none |
| §2.30: route | flat presentation U→𝒢 | U×_𝒢 𝒢′ = U×_X X′ → U finite locally free of the same degree; f_𝒢 representable, so I_𝒢′ = I_𝒢 ×_𝒢 𝒢′ | holds | none |
| §2.30 Check 1 | n=3, i=2, two-sheeted trivial cover | ζ^(2·2)=ζ⁴=ζ≠ζ² in μ₃; rank 1→2 | true; excludes the degree-multiplied model | none |
| §2.30 Check 2 | X′=∅ | f_*0=0, rank 0=0·r | true | none |
| Lieblich Lemma 3.1.3.5, proof (printed p. 10) | 𝔾_m-gerbe, weight one | Pushes a locally free twisted sheaf along the finite locally free 𝒴→𝒳 to a locally free twisted sheaf (lieblich arXiv v4 lines 416–418) | supports weight-one case | none |
| Lieblich Proposition 4.1.1.1, proof (printed p. 19) | field extension of degree d | rank m pushes to rank md (lines 858–859) | supports the rank clause | none |

- Source locators checked against the text: 2 (Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1, arXiv math/0511244v4). The README flags no locator as unverified; none of the fifteen seeded targets lies in or cites the changed text.
- Library declarations opened at the pin (Tau Ceti): `isIso_pushforwardBaseChange_app_of_isAffineHom` (`AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`), `isFiniteLocallyFree_pushforward` and `rank_pushforward_unit_apply` (`AlgebraicGeometry/VectorBundle/Pushforward.lean`), `pushforwardTensorPullbackIso` (`AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`). Neither pinned library has twisted modules on gerbes.
- Cross-roadmap citations resolved: 3 (table above).
- Record: 9 insertions, 0 deletions; no heading, layer, item or Lean declaration removed or retitled; §2.30 follows §2.29 and precedes the layer's Examples; `Suggested.lean` unchanged. The added lines hold no hidden characters, links, HTML or gap wording.
- Duplication: direct images of twisted modules with these clauses are stated in no other roadmap on main or open (searched by object); §2.6a uses the pushforward in a route but states none of the four clauses. The other open pull request changing this roadmap (#3027) does not conflict with this head in this folder.
- Dependency check: `depcheck: 80 roadmaps, 310 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9`.
- Elaboration of `Suggested.lean`: 7 `declaration uses sorry` warnings, no error. Of the automatic checks only the TeX-syntax scan failed (N01).
- Filed text: none found.

Downstream use: RankGapsOnThickCrosses §2.7, that Φ_a respects direct images along finite locally free maps, 5 clauses: gerbe 𝒢 ×_X X′ → AlgebraicModuliForArithmeticGeometry §§4.1, 4.2; twisted-module carrier → §2.6a; weight kept → §2.30; rank d·r → §2.30 through SchemeAndStackFoundations §0.32; projection formula and base change → §2.30 through SchemeAndStackFoundations §0.32 and Tau Ceti.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights, ArithmeticDynamics; nothing shared.

Source independence: changed passages only; 4 passages (statement, route, two Checks) compared with 1 source (Lieblich, arXiv math/0511244v4), none shared beyond the forced term "finite locally free"; largest share that source, 2 of 2 locators in the changed text; arrangement not compared, since no layer is added, removed or reordered.

Research link: §2.30 is the direct image of twisted sheaves along finite locally free maps that Lieblich (2008) uses to reprove Gabber's theorem and in period-index reductions; this README's §§2.6a–2.6d use it. Rests on the README's sections and on the source as read.

Scope: mainstream mathematics — the added §2.30 is stated in the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1 of Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008) 1–31. The venue was verified through its DOI's Crossref record, and the text read at arXiv math/0511244v4. The field is algebraic geometry. The author of the pull request is not the source's author.

## Filed text

Filed text: none found.

## Not verifiable

- The numbering of the published Compositio version of Lieblich's paper (paywalled); the locators were read in arXiv v4.

## Source issues

- none

## For the human reviewers

- none
