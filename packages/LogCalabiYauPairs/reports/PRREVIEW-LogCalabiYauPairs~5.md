# Review of LogCalabiYauPairs (pull request #4246 at 78e9b88)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises. The route of §5.3, item 4, no longer uses the classification of minimal irrational ruled surfaces; each step of the new route was checked and each input is a cited section or a declaration present at the pins. The field-fibre properties of toric schemes are now cited from Tau Ceti declarations that exist at the pin, and Enriques' ruledness theorem from NeronModelsAndSemistableAbelianVarietiesPartII §6.4, which states what is used. There is one small correction (the folder still has no `Suggested.lean`) and two format notes, none blocking; the same questions as before are left for a human.

## C01 — The Lean statement of §8.3 is still a fenced block of the README, so nothing builds it

The folder holds `README.md` and `metadata.toml` only. The block under "Lean interfaces" was elaborated as a file at this head's pins: `sorry` is the only warning, and its type has the hypotheses `hL`, `hD`, `hprim` and the conclusion `LinearIndependent ℤ D ∧ s ^ 2 ∣ n`, as §8.3 states. The contributing guide allows prototypes embedded in the markdown, so this does not block; moving the block unchanged into `Suggested.lean`, with the bullets above it as the module docstring, would let the build keep it true as the libraries move.

## N01 — A code span in the new route of §5.3 is not closed

In item 4 of §5.3 (line 1217) the text reads "birational to `` `ℙ¹_{k(C)}) ``, hence isomorphic to it": the closing parenthesis stands where the closing backtick should, so the rest of the sentence renders as code up to the next backtick. Write `` `ℙ¹_{k(C)}` ``.

## N02 — Two library names in the passages around the new citations differ from the declarations at the pin

§4.2 (line 855) and the ShimuraCompactifications contract write `TauCeti.Toric.finiteFanScheme`, the name that roadmap proposes; the declarations the change now cites (`geometricallyIntegral_finiteFanSchemeToSpec`, `rayGenericPoint`) are about `TauCeti.Toric.Fan.finiteFanScheme` (`TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.lean`), so a reader who searches for the first name finds nothing. In the Mathlib contract, `RatFunc.Luroth.eq_adjoin_generator` gives generation by one element for every intermediate field; that the generator is transcendental for a nonconstant field is `RatFunc.Luroth.transcendental_generator` in the same file. Naming both would match the sentence.

## Previous findings

- R01 — repaired: "The reduced image of the resolution in `Y × C` therefore projects properly and quasi-finitely to `Y`"; then Leray, `R¹f_*𝒪_Y = 0`, and `H¹(F, 𝒪_F) → H¹(Z, 𝒪_Z)` surjective. No classification of ruled surfaces is used.
- C01 — not repaired: the folder holds `README.md` and `metadata.toml`; the theorem of §8.3 is a block of the README. Written again as C01.
- N01 — no longer applies: the pull request adds nothing to SchemeAndStackFoundations or ShimuraCompactifications; its one supplier section is NeronModelsAndSemistableAbelianVarietiesPartII §6.4, an id no other open pull request adds.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.3 item 4, statement | `E × ℙ¹` with `E × {0, ∞}`; nodal cubic in `ℙ²` | No node and `h¹(𝒪) = 1`; node and `h¹(𝒪) = 0`. | agrees | none |
| §5.3 item 4, route: `f : Y → C` exists | fibre of the resolution over a point of `Y`; `g(C) ≥ 1` | Fibre is a tree of rational curves; `k(C) ⊂ k(t)` forces `k(C)` rational, genus `0 ≠ g(C)`; so one image point, graph finite birational over normal `Y`. | agrees | none |
| §5.3 item 4, route: `R¹f_*𝒪_Y = 0` | Leray low-degree sequence; generic fibre | `h⁰(R¹f_*𝒪_Y) = h¹(𝒪_Y) − g(C) = 0` by §6.4; generic stalk `H¹(ℙ¹_{k(C)}, 𝒪) = 0`; torsion sheaf with no sections is zero. | agrees | none |
| §5.3 item 4, route: contradiction | cycle `Z` of `n = 1` (nodal curve) and `n ≥ 2` in a fibre `F` | `h¹(𝒪_Z) = h⁰(ω_Z) = h⁰(𝒪_Z) = 1`; `h¹(𝒪_F) = 0` by top-degree base change; surjection `0 → k` impossible. | agrees | none |
| §5.3 item 4, negative control | `E × ℙ¹`, `D = E × {0, ∞}`, `f` the projection to `E` | Components map onto `E`, lie in no fibre; no contradiction, `h¹ = 1 = g(E)`. | agrees | none |
| §4.2, field-fibre properties from Tau Ceti | zero cone only; fan of `ℙ¹` over `𝔽₂` | `Nonempty Φ.cones` holds, torus integral, no ray point; two rays give two distinct codimension-one points (`rayGenericPoint_injective`), a field is a Noetherian domain. | agrees | none |

The rows for statements the change does not touch stand as in the previous review, of `08eb500`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, added by this pull request | yes | vanishing plurigenera give a birational map to `C × ℙ¹` over an algebraically closed field of any characteristic, and `h¹(S, 𝒪_S) = g(C)`; item 2 gives the hypothesis |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution by point blow-ups of a birational map of smooth projective integral surfaces over an algebraically closed field |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski criterion, as in the previous review |
| §5.3 | SchemeAndStackFoundations §2.2 | yes, on main | yes | Leray spectral sequence with edge maps for a morphism of sites |
| §5.3 | SchemeAndStackFoundations §2.5 | yes, on main | yes | vanishing above the Krull dimension on a Noetherian space, used for `H²(C, ·)`, `H²(F, ·)` |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | quasi-coherent higher direct images and flat base change |
| §5.3 | SchemeAndStackFoundations §4.9 | yes, on main | yes | Stein factorisation of a proper morphism of Noetherian schemes with finite second map |
| §5.3 | SchemeAndStackFoundations §2.20, §5.10 | yes, on main | yes | dualising sheaf and adjunction, as in the previous review |
| §5.3 | JacobianChallenge §C.2 | yes, on main | yes | proper `f` to a locally Noetherian base, coherent sheaf flat over it: a bounded finite projective complex computes cohomology after every base change; flat base change |
| §5.3 | AlgebraicCurves §3.5 | yes, on main | yes | `g(k(X)) = 0`, `TauCeti.genus_ratFunc` |
| §5.3 | AlgebraicCurves §12E | yes, on main | yes | `dim H¹(X, 𝒪_X)` equals the function-field genus for a regular proper curve with exact constant field; covers `C` over `k` and the generic fibre over `k(C)` |
| §4.2 | ShimuraCompactifications §0.10, §0.12, §0.16–§0.18 | yes, on main | yes | unchanged; §0.22 is no longer cited (on main that id is a different section) |
| §4.2, §7.1 | AnalyticToricGeometryPartII §0.1 | yes, revised by this pull request | yes | still states that the character divisor has coefficient `⟨u, v_i⟩` at ray `i` |
| §7.1 | ShimuraCompactifications §0.16, §0.18 | yes, on main | yes | §0.16: the toric scheme of a finite fan over any commutative ring, so over every field; §0.18: the boundary union in a regular chart has ideal `(x_1⋯x_r)`, giving the components `D̄_j` and their transversal crossings |
| §7.1 | SchemeAndStackFoundations §5.9 | yes, on main | yes | the intersection number of invertible sheaves on a smooth projective surface over any field, in every characteristic; covers `H · D̄_j`, `D̄_j²` and `H²` with integer values |
| contract | ShimuraCompactifications §0.7 | yes, on main | yes | the face ideal commutes with coefficient change |

- Source locators checked against the text: 1 in the changed passages (Liedtke, Theorem 4.4, Lie09 lines 755–758: birationally ruled iff all plurigenera vanish, with `h¹(𝒪_S) = g(C)`).
- Library declarations opened at the pin: `RatFunc.Luroth.eq_adjoin_generator` (`Mathlib/FieldTheory/RatFunc/Luroth.lean`); `TauCeti.Toric.Fan.geometricallyIntegral_finiteFanSchemeToSpec`, `isNormalScheme_finiteFanScheme` (`TauCeti/Geometry/Toric/Algebraic/BaseChange/FieldFibres.lean`); `rayGenericPoint`, `rayGenericPoint_injective` (`BaseChange/InvariantDivisor.lean`); each confirmed with `#check`.
- Cross-roadmap citations resolved: 16 rows above; §6.4 read in full at this head; the supplier folders have reviews of their own.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; the changes outside the folder are the three supplier folders the pull request names (the earlier additions to SchemeAndStackFoundations and ShimuraCompactifications are withdrawn).
- Automatic checks: one failed, the folder lacks `Suggested.lean`; real, weighed in C01 as before. No gap token or contract "to be provided" in the README.
- Elaboration: no `.lean` file in the folder; the embedded block elaborated at this head's pins, `sorry` the only warning; its `#check` type compared with §8.3.
- Pull request text: title and description read against this head; they name the Tau Ceti finite-fan declarations, the revision of AnalyticToricGeometryPartII §0.1 and the new §6.4 with its two users; nothing to correct.

Overlap check: read K3Surfaces, LogPluricanonicalForms, EllipticSurfacesAndUniruledness; nothing new shared. Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4, cited by this roadmap and by K3Surfaces at this head; no roadmap on main states it. The field-fibre properties of toric schemes are Tau Ceti's.

Source independence: changed passages only: 2 passages compared with 1 source (Liedtke), none shared; largest share Hacking–Keel, 22 of about 113 locators, as in the previous review; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); §8.4 the classification of Mizuno (2024); Layer 10 the families of Mérindol (1982). Rests on the README's sources and the texts read.

## Not verifiable

- Looijenga 1981, Chapter I, (5.2) and (5.3); Looijenga 1982, appendix to Naruki; Kollár–Mori; Demazure II–IV; Sakai §4: as in the previous reviews, no legal copy; none of these locators changed.
- Mumford 1969 and Bombieri–Mumford 1977, cited by the new NeronModelsAndSemistableAbelianVarietiesPartII §6.4: not read here; that folder has a review of its own.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder has no `Suggested.lean`; one theorem is stated in a Lean block of `README.md` (under "Lean interfaces"), which the contributing guide permits. Whether that suffices here is yours to decide; C01 asks for the file.
- **Licence.** The tables of §8.4 restate fans and multiplicities from Mizuno, Selecta Math. 30 (2024), Theorem 3.31 and Appendix A; the pull request's author is that paper's author.
- **Scope.** §7.7 states the Torelli theorems over an algebraically closed field of any characteristic; Gross–Hacking–Keel, Theorem 1.8, is over `ℂ`. The README gives its own route.
