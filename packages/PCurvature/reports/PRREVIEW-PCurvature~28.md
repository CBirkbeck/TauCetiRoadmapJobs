# Review of PCurvature (pull request #7019 at 9433d5f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 87 lines changed since `9d49247`, with the pull request's title and description read against this head. The one earlier finding is repaired: `Suggested.lean` now states Cartier descent (2.1) and the spanning criterion of 2.2 on the pinned connection carrier, with the horizontal sections defined with a real body over the Frobenius image; the statements agree with the README, with Katz 1970, Theorem 5.1, and with the Checks of 2.0–2.2, and the file elaborates with `sorry` as its only warning. One small correction, on a supplier's name in untouched text of 2.0, not blocking; no format note; nothing for a human to decide.

## C01 — The name `relativeFrobenius_smooth_rank` in 2.0 is not the name its supplier gives the statement

In 2.0 (line 377) the rank of the relative Frobenius of a smooth algebra is cited in code font as `relativeFrobenius_smooth_rank`. SchemeAndStackFoundations §0.29, which 2.0 names as its supplier, states that fact under the label *finrank_relativeFrobenius_of_smooth* (finite locally free of rank `p^{d(x)}` for `f` smooth), and the name in 2.0 occurs in no other roadmap and not in the pinned Tau Ceti, so a reader who searches for it finds nothing. The sentence is not one this round changed, and the statement it cites is there. Writing "SchemeAndStackFoundations §0.29, *finrank_relativeFrobenius_of_smooth*" in its place would make the pointer resolve.

## Previous findings

- R01 — repaired: "theorem cartier_descent … (hc : c.IsFlat) (hψ : ∀ D : Derivation R A A, c.pCurvature p D = 0) : IsBaseChange A (horizontalSections p c).subtype"; `pCurvature_eq_zero_iff_span` beside it; the docstring's "Not stated here" keeps 1.3, 1.5 and the equivalence of 2.1.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.0 `horizontalSections p c` (definition, real body) | carrier; `𝔽_p[x]` with `d`; the wrong model "an `A`-submodule" | carrier is `{m | c m = 0}` by `rfl` (elaborated); sections `𝔽_p[x^p]`, closed under `x^p`, not under `x` (`d(x·1) = dx ≠ 0`); `Submodule (frobeniusImage R A p) M` excludes the `A`-submodule reading | the README's `M^∇` | none |
| 2.1 `cartier_descent` | `A = R`; `𝔽_p[x]` with `d`; `d + dx` on `𝔽_p[x]`; `A = 0` | `Ω = 0`, `M^∇ = M`, `A′ = R`, identity; `M^∇ = 𝔽_p[x^p] = A′`, `A ⊗_{A′} A′ → A` identity; `ψ = 1`, hypothesis fails, `M^∇ = 0`, map not onto; `CharP A p` excludes the zero ring only | true on the README's three Checks; hypotheses those of 2.1 | none |
| 2.1 against Katz 1970, Theorem 5.1 | the source's hypotheses and proof step | smooth `S → T` of characteristic `p`; equivalence of quasi-coherent sheaves on the twist with integrable connections of `p`-curvature zero; the proof reduces to `F*(E^∇) → E` an isomorphism, by the projector (5.1.2)–(5.1.6) | the affine form stated is that isomorphism | none |
| 2.2 `pCurvature_eq_zero_iff_span` | `d` on `𝔽_p[x]`; `d + dx`; direction `⇐` without flatness | `ψ = 0`, span of `𝔽_p[x^p]` over `A` is `⊤`; `ψ = 1`, span of `0` is `⊥ ≠ ⊤`; `ψ(D)` is `A`-linear and kills horizontal `m` (pin: `pCurvature_apply_eq_zero_of_apply_eq_zero`), so it kills the span | both sides agree in each instance | none |
| Docstring: no category of connections with horizontal maps at the pin | the connection files of the pinned Tau Ceti | the pin has the predicate `ModuleConnection.IsHorizontal` on linear maps with identity and composition; no category, no tensor product or `Hom` of connections | the docstring's reason holds | none |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.0 | SchemeAndStackFoundations §0.29 | yes, on `main` | yes: the relative Frobenius, its affine form `b ⊗ a ↦ b^p a`, and finite local freeness of rank `p^{d(x)}` for smooth maps | the name 2.0 gives the last is C01 |
| 2.0 | DerivedDeRhamCohomology §3.6 | yes, on `main` | yes: the smooth Cartier isomorphism over any `𝔽_p`-algebra; degree `0` is `ker d = ` image of the twist | its Check on `𝔽_p[t]` gives `H⁰ = 𝔽_p[t^p]`, as 2.0's does |
| 2.1 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes: étale coordinates for a morphism smooth at a point | *Needs* line unchanged |

- Source locators checked against the text: 1 (Katz 1970, Theorem 5.1 with (5.1.2)–(5.1.6), printed pp. 190–191; Katz 1970 lines 603–638). The other sampled targets lie in untouched text and were not opened again.
- Library declarations opened at the pin: `TauCeti.ModuleConnection` and `IsHorizontal` (`TauCeti/RingTheory/Connection/Basic.lean`), `ModuleConnection.IsFlat` (`Connection/Flat.lean`), `ModuleConnection.pCurvature` and `pCurvature_apply_eq_zero_of_apply_eq_zero` (`TauCeti/RingTheory/Derivation/PCurvature/Basic.lean`); the three files the new contract entry names exist. `pCurvature` asks for `ExpChar A p`, found from `CharP A p` and the primality of `p`.
- Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean`: six `sorry` warnings, nothing else. Elaborated types of the three new declarations compared with 2.0–2.2: `cartier_descent` and `pCurvature_eq_zero_iff_span` keep every binder; `horizontalSections` drops `[Module R M] [IsScalarTower R A M]`, which its type does not use (the carrier takes `Module A M` alone), so nothing is lost.
- One-tactic probe on a copy: `simp`, `rfl`, `infer_instance` and `exact` with the pin's horizontal-section lemma close neither new theorem.
- README and Lean agree: the three new names appear in 2.0, 2.1 and 2.2 with the Lean hypotheses (smooth, characteristic `p`, flat, `ψ = 0`); the map `a ⊗ m ↦ a m` is the one `IsBaseChange A` of the inclusion makes bijective.
- Pull request's text: the PCurvature row names the three added declarations, the carrier and the contract entry; "removes declarations, adds the three of 2.0–2.2 and changes no remaining statement" holds (10 removed, 3 added against the merge base, no heading changed). No sentence contradicted, no change left unstated.
- Dependency check, run for this review: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against cb366628780b`.
- Automatic checks: all passed. No file changed outside the folder since `9d49247`. Against the merge base: no layer or item removed or retitled.

Overlap check: read AlgebraicFoliations (open), GaussManinAndKatzPCurvature and GroupSchemesOverABase (on `main`); the third list is empty; nothing shared. The change adds no object another roadmap owns: horizontal sections over the Frobenius image and affine Cartier descent are this roadmap's 2.0–2.1, and GaussManinAndKatzPCurvature cites the affine theory here.

Source independence: changed passages only; 5 passages compared with 1 source (the rewritten sentences of 2.0, 2.1 and 2.2 and the two new docstrings, against Katz 1970, §5), none shared; the arrangement was not compared, since no layer is added, removed or reordered; largest share Katz 1970.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used there for the local monodromy theorem and in Katz 1972 for the `p`-curvature formula; Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024). Rests on the README's *Research context* and Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2) and Katz 1972 (*Invent. Math.* 18): not opened this round; both are cited only in untouched text outside the change.

## Source issues

- none

## For the human reviewers

- none
