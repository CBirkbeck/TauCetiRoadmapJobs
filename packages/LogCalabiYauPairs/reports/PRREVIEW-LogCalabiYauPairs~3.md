# Review of LogCalabiYauPairs (pull request #4246 at 08eb500)

**Verdict:** needs changes

**Summary.** Needs changes, for one point: the rewritten route of §5.3, item 4, now rests on the classification of minimal irrational ruled surfaces as `ℙ¹`-bundles, which no target, supplier section or library declaration provides. Everything else that changed is correct: the two supplier contracts formerly written as gaps are now real sections (ShimuraCompactifications §0.22, SchemeAndStackFoundations §5.13) that state what is used, and the earlier small corrections are repaired. There is one small correction (the folder still has no `Suggested.lean`) and one format note; the same question as before is left for a human.

## R01 (P2) — The route of §5.3, item 4, uses the classification of minimal irrational ruled surfaces, which nothing in the plan supplies

An implementer of item 4 must prove that a smooth projective surface without `(−1)`-curves that is birational to `C × ℙ¹` with `g(C) ≥ 1` is a `ℙ¹`-bundle over `C`. The route says so (lines 1209–1210): "If `g(C) ≥ 1`, a minimal model is a `ℙ¹`-bundle over `C` (Liedtke, Theorem 4.5 (1))". The source does state this (Lie09 lines 761–764), but a citation is not a supplier: the item's needs line (lines 1230–1231) names §5.1 and SchemeAndStackFoundations §5.13, which give the contractions and the birational ruling only; §5.2 proves part (2) of the same theorem, the rational case, and not part (1); and a search of the roadmaps on main for geometrically ruled surfaces, minimal ruled surfaces and the Noether–Enriques theorem finds no owner. The paragraph after the list says that item 4 rests on the ruledness theorem alone, which the route as written contradicts.

Either of two changes repairs it. (a) State part (1) as a target of §5.2 beside the rational classification, with its own route and needs, and cite §5.2 in the needs line of §5.3. (b) Use a route that needs no classification, only what §5.13 already states. The map `Y ⇢ C` is a morphism `f` when `g(C) ≥ 1` (a common resolution from NeronModelsAndSemistableAbelianVarietiesPartII §4.0 maps to `C`, and its exceptional curves over `Y` are rational, so they are contracted in `C`). Since `f_*𝒪_Y = 𝒪_C`, the Leray sequence gives `h⁰(R¹f_*𝒪_Y) = h¹(𝒪_Y) − g(C) = 0` by §5.13; the sheaf `R¹f_*𝒪_Y` is torsion because the generic fibre has genus zero, so it vanishes, and `H¹(F, 𝒪_F) = 0` for every fibre `F`. A boundary cycle `Z` lies in one fibre and has `h¹(𝒪_Z) = h⁰(ω_Z) = 1` by item 1, while `H¹(𝒪_F) → H¹(𝒪_Z)` is surjective on a curve: a contradiction. I checked each step of (b); it uses the equality `g(C) = h¹(𝒪_Y)`, which the present route obtains and then does not need.

## C01 — The Lean statement of §8.3 is still a fenced block of the README, so nothing builds it

The folder holds `README.md` and `metadata.toml` only. The block under "Lean interfaces" (lines 3661–3686) was elaborated as a file at this head's pins: `sorry` is the only warning, and its type has the hypotheses `hL`, `hD`, `hprim` and the conclusion `LinearIndependent ℤ D ∧ s ^ 2 ∣ n`. The contributing guide allows prototypes embedded in the markdown, so this does not block; moving the block unchanged into `Suggested.lean`, with the four bullets above it as the module docstring, would let the build keep it true as the libraries move (the pins changed between the last head and this one).

## N01 — The two section numbers this pull request adds to its suppliers are also taken by other open pull requests

SchemeAndStackFoundations §5.13 is "Homotopy invariance for vector bundles" at the heads of #4172 and #4349 (and is added by six further open pull requests), and ShimuraCompactifications §0.22 is "Formal series on a monoid with finite decompositions" at the head of #5133. The second to merge renumbers its addition and its citations.

## Previous findings

The previous report had no finding (P1 or P2); its small corrections and format notes are accounted for here.

- C01 — not repaired: no `Suggested.lean`; "The lattice conclusions of §8.3 can already be prototyped using `TauCeti.IntegralLattice`", still as a block of the README. Written again as C01.
- C02 — repaired: "Prove the **wall theorem** (Looijenga 1982, appendix; Mérindol, Théorème 4.5 (1))", and the same locator in the References; read at Mer82 lines 541–548.
- C03 — repaired: the signature ends with `hprim` and has no evenness hypothesis; both conclusions recomputed without it (table).
- C04 — repaired: Layer 7 lists "RootSystems §§1.1–1.3, §3.1, §§4.1–4.2"; Layers 8 and 9 name the two `TauCeti.DynkinType` declarations their sections cite.
- N01 — repaired in part: `namespace TauCetiRoadmap.LogCalabiYauPairs`; the imports stay individual modules, which is the right form.
- N02 — repaired: the References now list Deligne (3.1.4), (3.1.5.2), Liedtke, Definition 7.5 (Lie09 line 1070), and say that the author's copy of Hacking–Keel uses dots.
- N03 — repaired: `Chow.K0.det` and `Chow.K0.toG0_bijective` in §9.5 and in the contract.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Lean statement of §8.3 without evenness | `n = 1, 2, 8, 9`; `δ = 0` | `n = 1`: `−2+1+1 = 0`, `s = 1`; `n = 2`: `D_0·D_1 = 2`, disc `2`, `s = 1`; `n/s²`: `8/4 = 2`, `9/9 = 1`; `δ = 0 = 2·0` excluded by `hprim`. | agrees | none |
| §5.3 item 4, statement | `E × ℙ¹` with `E × {0, ∞}`; nodal cubic in `ℙ²` | No node and `h¹ = 1`; node and `h¹ = 0`. | agrees | none |
| §5.3 item 4, route | fibre after one blow-up; cycle `Z` in a fibre `F` | Two `(−1)`-curves meeting once; `h¹(𝒪_Z) = 1` against `h¹(𝒪_F) = 0`. Lie09 lines 755–766. | true, input unowned | R01 |
| §4.2 and §7.1 with ShimuraCompactifications §0.22 | zero cone; first quadrant; fan of `ℙ¹` | No ray divisor; two axes with distinct generic points; `div(t) = D_+ − D_−`. | agrees | none |
| §9.3 wall theorem, locator | root `e_1 − e_2` | Value `A_1 − A_2` vanishes exactly when the root is effective (Mer82 lines 546–548). | agrees | none |
| Dependencies of Layers 7, 8, 9 | each name against the sections of its layer | §7.6 cites §§1.1–1.3, §3.1, §§4.1–4.2; §8.4, §9.2 cite the two declarations; no section cites §3.3. | agrees | none |

The rows for statements the change does not touch stand as in the previous review, of `b749460`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.2 | ShimuraCompactifications §0.22 | yes, added by this pull request | yes | normal, geometrically integral, prime ray divisors, for a nonempty finite rational fan over a field |
| §4.2 | AnalyticToricGeometryPartII §0.1 | yes | yes | the character divisor has coefficient `⟨u, v_i⟩` at ray `i` |
| §5.3 | SchemeAndStackFoundations §5.13 | yes, added by this pull request | yes | birational to `C × ℙ¹` and `h¹(𝒪_S) = g(C)` when all positive plurigenera vanish; item 2 gives that hypothesis |
| §5.3 | (Liedtke, Theorem 4.5 (1), no roadmap) | no owner | no | R01 |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | states the Castelnuovo–Zariski criterion: rational iff `H¹(𝒪) = H⁰(ω²) = 0`, smooth projective surface, algebraically closed field; §5.3 has that field and item 2's vanishing |
| §7.1 | ShimuraCompactifications §0.16, §0.18, §0.22 | yes | yes | as for §4.2 |
| §7.1 | AnalyticToricGeometryPartII §0.1, §0.6 | yes | yes | §0.6 gives `M → ℤ^(Σ(1)) → Cl → 0` over any field, `u ↦ (⟨u, vᵢ⟩)`, and `Pic = Cl` for a regular fan; §0.1 as for §4.2 |
| §7.1 | SchemeAndStackFoundations §5.9 | yes | yes | the intersection number of invertible sheaves on a smooth projective surface over any field, used for `D̄_j² = −c_j` |
| §9.3 | SchemeAndStackFoundations §2.20, §4.9, §4.13, §5.9, §5.10 | yes | yes | §4.9 states the local form, completed stalk of `R^p f_*F` as `lim H^p(X_n, F_n)`, for proper `f` to a Noetherian scheme, as the vanishing of `R¹π_*𝒪_S` uses it; the other headings cover Serre duality, regularity, pairing, adjunction |
| §9.5 | SchemeAndStackFoundations §5.7 | yes | yes | names `Chow.K0.det`, `Chow.K0.toG0_bijective` as written there |
| §9.5 | AlgebraicVectorBundles §3.2 | yes, on main | yes | names `FiniteLocallyFreeSheaf.pullbackDetIso` at locally constant rank, compatible with pullback along every morphism of schemes |
| Layers 7–9 | RootSystems §§1.1–1.3, §3.1, §§4.1–4.2 | yes | yes | headings on main match the contract |

- Source locators checked against the text: 4 (Liedtke, Theorems 4.4, 4.5 and Definition 7.5; Mérindol, Théorème 4.5 (1)).
- Library declarations opened at the pin: `TauCeti.DynkinType.norm_rootLattice_eq_two_iff` and `representationNumber_rootLattice_two` (`TauCeti/LinearAlgebra/IntegralLattice/RootLattice/Roots.lean`); `TauCeti.IntegralLattice`, `IsUnimodular` through the elaboration.
- Cross-roadmap citations resolved: 12 rows above; the two new supplier sections read in full at this head; the supplier folders have reviews of their own.
- Dependency check: `depcheck: 30 roadmaps, 154 edges, 0 problem(s)`; the only changes outside the folder are the four supplier folders the pull request names.
- Automatic checks: one failed, the folder lacks `Suggested.lean`; real, weighed in C01 as before. No gap token or contract "to be provided" remains in the README.
- Elaboration: no `.lean` file in the folder; the embedded block elaborated at this head's pins, `sorry` the only warning; its `#check` type compared with §8.3.
- Pull request text: title and description read against this head; they state the two supplier sections and the two roadmaps that cite them; nothing to correct.

Overlap check: read K3Surfaces, LogPluricanonicalForms, EllipticSurfacesAndUniruledness; nothing new shared. Enriques' ruledness theorem now has one owner, SchemeAndStackFoundations §5.13, cited by this roadmap and by K3Surfaces; the field-fibre properties of toric schemes one owner, ShimuraCompactifications §0.22. The classification of minimal irrational ruled surfaces has no owner (R01).

Source independence: changed passages only: 2 passages compared with 2 sources (Liedtke, Mérindol), none shared; largest share Hacking–Keel, 22 of about 113 locators, as in the previous review; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); §8.4 the classification of Mizuno (2024); Layer 10 the families of Mérindol (1982). Rests on the README's sources and the texts read.

## Not verifiable

- Looijenga 1981, Chapter I, (5.2) and (5.3); Looijenga 1982, appendix to Naruki; Kollár–Mori; Demazure II–IV; Sakai §4: as in the previous review, no legal copy; none of these locators changed.
- Bădescu 2001, Theorem 13.2, cited by the new SchemeAndStackFoundations §5.13: not read; that folder has a review of its own.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder has no `Suggested.lean`; one theorem is stated in a Lean block of `README.md` (lines 3661–3686), which the contributing guide permits. Whether that suffices here is yours to decide; C01 asks for the file.
- **Licence.** The tables of §8.4 restate fans and multiplicities from Mizuno, Selecta Math. 30 (2024), Theorem 3.31 and Appendix A; the pull request's author is that paper's author.
- **Scope.** §7.7 states the Torelli theorems over an algebraically closed field of any characteristic; Gross–Hacking–Keel, Theorem 1.8, is over `ℂ`. The README gives its own route.
