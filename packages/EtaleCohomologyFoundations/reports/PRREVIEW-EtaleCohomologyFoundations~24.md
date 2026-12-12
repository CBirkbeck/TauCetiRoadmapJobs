# Review of EtaleCohomologyFoundations (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 80 lines changed since `61d121e`. Accepted: the routes of §F.2.5a and §F.10.4a now rest on the glued quotient of the pinned Tau Ceti, the nine declarations they name were opened at the pin and state what the routes use, the reworked existence argument was recomputed, and no stated result changed. There is one small correction (the two pin labels of the supplier table still name commits other than the pins) and one format note, neither blocking. One fact about the source of §F.2.5a is left for the human reviewers.

## C01 — The supplier table's two pin labels still name commits other than the pins, and the Tau Ceti row now names two commits

The rows read "Mathlib, pinned at `1b1ccf4…`" and "Tau Ceti, pinned at `2fd255d…`" (`README.md`, lines 2394–2395), while `lake-manifest.json` pins Mathlib at `9a422c5…` and Tau Ceti at `f98bd9c…`. The repair of this round adds, inside the Tau Ceti row, that `Glued/` is what "the Tau Ceti commit `f98bd9c…` of `lake-manifest.json` has", so the row now gives one commit in its label and another in its text, and a reader cannot tell which the list of declarations was checked against. Every declaration the change names exists at `f98bd9c`. The smallest change is to put the manifest's two commits in the two labels; the inserted clause about `Glued/` can then go.

## N01 — The list of consumer roadmaps does not name DeligneLusztigTheory, which the bullet below it does

The sentence "The consumer roadmaps include …" (line 2343) omits DeligneLusztigTheory, although the bullet that follows gives its Layer 1 as a consumer of §F.2.5a. The list says "include", so nothing is false; adding the name keeps the two in step.

## Previous findings

- The previous report (of `61d121e`) had no finding.
- C01 (small correction) — repaired: the routes and `*Needs:*` lines of §§F.2.5a and F.10.4a, the tenth package of the scope and the Tau Ceti row name `TauCeti.InvariantQuotient.quotient`, `projection`, the universal property and the three free-action declarations.
- C02 (small correction) — partly repaired: the Tau Ceti row says `Glued/` is in commit `f98bd9c…` of `lake-manifest.json`; both labels still read `1b1ccf4…` and `2fd255d…`. Written again as C01.
- N01 (format note) — not repaired: line 2343 still omits DeligneLusztigTheory. Written again as N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.5a | SchemeAndStackFoundations §1.17 (`finiteGroupQuotient_projective`, affine invariant quotients) | yes, on main (heading `### 1.17`, statement of `finiteGroupQuotient_projective` in it) | yes | Noetherian base, projective `Y → S`, any finite group: covers `X̄ → Spec k`; gives the finite surjective projection and a projective quotient |
| §F.10.4a | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main (headings 0.1–0.4) | yes | unchanged contract, the same as §F.10.4 |
| F.2.3 | ModularCurves Layer 0.9 | yes, on main (`### 0.9 Henselisation, regularity, and flatness`) | yes | its paragraph on strict henselisation states the construction and strictly henselian local rings |
| F.2.3 | SchemeAndStackFoundations (geometric points and strict henselizations, no section number) | yes, on main, in §0.12 | yes | §0.12 states geometric points and the étale local ring as the strict henselization; the citation would be easier to follow with the number |
| F.3a | ModularCurves Layer 0.9 | yes, on main | yes | strict henselisation, its residue field and maximal ideal |
| F.3a | ModularCurves Layer 4D (three mentions in the untouched prose) | yes, through main's table of former numbers, which sends Layer 4D to Layer 0.9 and Layer 3.6 | yes | the citation stays valid; the `*Needs:*` line already gives Layer 0.9 |
| F.4.2 | EnhancedDerivedSheaves §0.3 | yes, on main (`### 0.3 Tensor, internal Hom and derived limits`) | yes | derived limits for the finite-level limit |
| F.4.3 | EnhancedDerivedSheaves §0.3 | yes, on main | yes | derived limits and tensor, as in F.4.2 |
| F.4.3 | SchemeAndStackFoundations §2.17 | yes, on main (`### 2.17 Pro-étale site foundations: replete topoi, w-contractible covers, left-completeness`) | yes | the three notions the `*Needs:*` line names are in the heading |
| F.5 | EnhancedDerivedSheaves §0.3 | yes, on main | yes | tensor and internal Hom |
| F.5 | SchemeAndStackFoundations §0.21 | yes, on main (`### 0.21 Regular maps, G-rings, J-2 rings, excellent rings and schemes`) | yes | excellent and quasi-excellent schemes for the trait and finite-type hypotheses |
| F.6 | SchemeAndStackFoundations §§5.1–5.5, §5.4 | yes, on main (headings 5.1–5.5) | yes | Chow groups and pushforward (5.1, 5.2), Chern classes (5.3, 5.4), normal cones (5.5) |
| F.6 | GrothendieckEulerForms Layers 2 and 5 | yes, on main (`## Layer 2`, `## Layer 5`) | yes | triangulated `K₀` in Layer 2, Euler characteristics of bounded complexes in Layer 5 |
| F.6 | LefschetzPencilsAndVanishingCycles §0.10 (prose pointer, not a `*Needs:*` item) | yes, on main (`### 0.10 Absolute cohomological purity`) | yes | names the owner of absolute purity; F.6 does not use it |
| F.7 | SchemeAndStackFoundations §§0.3, 5.4 | yes, on main (`### 0.3`, `### 5.4`) | yes | `relativeProj` in §0.3; `projectiveBundle` and `projectiveBundle_dual_convention` in §5.4 |
| F.7 | StableReduction Layer 4 | yes, on main (`## Layer 4: blowups and intersection theory on arithmetic surfaces`) | yes | blow-up as the relative `Proj` of the Rees algebra |
| F.10.4 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main (headings 0.1–0.4) | yes | enhanced categories, replacements, tensor and Hom, coherent derived functors |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.5a route, charts of the quotient | `𝔾_m`, `x ↦ x⁻¹`; `A = k[x, x⁻¹]` | `A^Γ = k[t]`, `t = x + x⁻¹`; `x² − tx + 1 = 0`, so `A` finite of rank 2; quotient `𝔸¹` | cover by one invariant affine; finite on the chart | none |
| §F.2.5a route, fibres are orbits | same, `p ≠ 2`, points `t = 2` and `t = 0` | over `t = 2`: `x = 1` only (orbit of size 1); over `t = 0`: `x = ±i`, swapped | agrees with `exists_comp_eq_of_comp_projection_eq` | none |
| §F.2.5a route, image of `X` in `X̄/Γ` | `q : X̄ → X̄/Γ` finite, `X` open `Γ`-stable | `q⁻¹(q(X)) = Γ·X = X`; `q(X̄∖X)` closed, so `q(X)` open; preimage of `Spec B ⊆ q(X)` is affine `Spec A`, `B = A^Γ` | the preimages cover `X`; hypothesis `HasInvariantAffineCover` holds | none |
| §F.2.5a route, finiteness of `π` | `P = IsFinite` in `projection_of_forall_exists` | needs `P` Zariski-local on the target and `P` on charts covering `X`; chart: `A` of finite type over `k`, `k` invariant | hypotheses met | none |
| §F.10.4a, freeness hypothesis | `𝔾_m`, `x ↦ −x`, `p ≠ 2`; `x ↦ x⁻¹` | first: `g•x − x = −2x`, a unit, ideal `(1)`, no fixed point; second: every `g•a − a` vanishes at `x = 1`, ideal `⊆ 𝔪₁ ≠ (1)` | the gloss "no `g ≠ 1` fixes a closed point" is right in both directions | none |
| §F.10.4a, torsor square | trivial torsor `Γ × Y → Y` | `∐_g X → X ×_{Y} X`, `(g, x) ↦ (x, gx)`: bijective on points, `|Γ|²·|Y|` on both sides for finite `Y` | agrees with `isPullback_projection_of_free` | none |

The rows for the statements of §§F.2.5a and F.10.4a themselves, which the change does not touch, stand as in the previous review, of `61d121e`.

- Source locators checked against the text: 0 new; the change adds or alters no source locator (SGA 1, Exposé V, Corollaire 2.3 and Proposition 2.6, and Propositions 1.1 and 1.8 stand as read in the previous review).
- Library declarations opened at the pin of `lake-manifest.json` (Tau Ceti `f98bd9c`): 10. In `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Basic.lean`: `TauCeti.InvariantQuotient.HasInvariantAffineCover`, `quotient`, `projection`, `projection_of_forall_exists`, `exists_comp_eq_of_comp_projection_eq`, `existsUnique_projection_comp_eq`; in `Glued/Fppf.lean`: `etale_projection_of_free`, `isFinite_projection_of_free`, `isPullback_projection_of_free`, with the freeness hypothesis as the README glosses it; in `Quotient/FiniteGroup/Affine.lean`: `TauCeti.AffineInvariantQuotient.isFinite_projection_of_finiteType`.
- Cross-roadmap citations resolved: 17 supplier citations of the sections whose text or `*Needs:*` line changed (table above; all but the first two are main's text, taken in by the merge); ModularCurves Layer 0.9, to which main's text now points for strict henselization, exists on main (`### 0.9`, with the table sending the former Layer 4D to it); the consumers of §§F.2.5a and F.10.4a (EtaleDualityAndPerverseSheaves, FiniteReductiveGroups, DeligneLusztigTheory) still cite them at this head.
- Seeded sample (§§0.5–0.11): none of its targets lies in the changed passages; not read again.
- Record against the merge base: the folder differs from the merge base by 113 insertions and 6 deletions in `README.md`; 0 headings removed, 2 added (§§F.2.5a, F.10.4a); no layer or item removed or renumbered. The other lines of the change since `61d121e` (section ranges in `*Needs:*` lines, ModularCurves Layer 0.9) are main's text, taken in by the merge. `Suggested.lean` unchanged.
- Changes outside the folder: every file the pull request changes against its merge base lies in a roadmap folder the pull request lists as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else.
- The pull request's text: its sentence on this roadmap (§F.2.5a over every algebraically closed field with the proof in the section; §F.10.4a for quasi-projective schemes rather than separated algebraic spaces of finite type) matches the head.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared. SchemeAndStackFoundations §1.17 owns projective quotients by finite groups and is cited; the glued quotient is Tau Ceti's and is cited, not restated. The other open pull requests that conflict with this one do so in other folders, not in this one.

Source independence: changed passages only; 3 passages compared with 1 source (the reworked existence route and the free-action paragraph against sga1, Exposé V, Propositions 1.1 and 1.8, Corollaire 2.3 and Proposition 2.6), none shared; the arrangement was not compared, as no layer was added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are cohomological inputs of Deligne–Lusztig character theory (Deligne–Lusztig 1976, as presented in Dudas–Michel 2015, §13); §F.10.4a is Theorem 3.2 (b) of Illusie–Zheng (2013). The roadmap as a whole builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze (2015). Rests on the README's references and the two texts read.

## Not verifiable

- The published version of Illusie–Zheng (Int. Math. Res. Not. 2013) is behind a paywall; the arXiv version the README links was read in the previous review, and its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the locator of §F.3's finiteness that §F.10.4a uses through §F.3: no text held (untouched by this change).

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause is stated over every algebraically closed field. Its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers only `𝔽̄_q`; the general case rests on the section's own route.
- The two recorded decisions concern roadmaps of the RiemannHypothesisForDirichletLFunctions family and name nothing in this folder; §§F.2.5a and F.10.4a, which FiniteReductiveGroups cites, do state what it cites.
