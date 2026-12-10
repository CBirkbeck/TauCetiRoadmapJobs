# Review of K3Surfaces (pull request #4246 at 78e9b88)
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `08eb500`. The change moves the citation of Enriques' ruledness theorem in §0.2 from SchemeAndStackFoundations §5.13 to NeronModelsAndSemistableAbelianVarietiesPartII §6.4, which this pull request adds and which states exactly what §0.2 uses; both small corrections of the previous review are settled by it, no layer, item or Lean declaration is touched, and the build and the dependency check pass. Accepted; no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review had no findings (R); its two small corrections are accounted for here.

- C01 — repaired: `## Scope and ownership` now gives "the Castelnuovo–Zariski rationality criterion and Enriques' ruledness theorem to NeronModelsAndSemistableAbelianVarietiesPartII §§6.1 and 6.4, respectively"; the SchemeAndStackFoundations table row ends at "5.9–5.10" with no ruledness clause.
- C02 — repaired: K3Surfaces no longer cites SchemeAndStackFoundations §5.13 anywhere, and this pull request no longer changes SchemeAndStackFoundations; no other open pull request adds a §6.4 to NeronModelsAndSemistableAbelianVarietiesPartII.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §0.2 step 1(a), changed sentence: all plurigenera zero ⇒ Ỹ birationally ruled over C with `h¹(𝒪)=g(C)=b₁/2` (now cites NeronModelsAndSemistableAbelianVarietiesPartII §6.4) | ℙ¹×ℙ¹; E×ℙ¹ with E elliptic, char 2 included | ℙ¹×ℙ¹: h¹=0, g=0, b₁=0. E×ℙ¹: h¹=1, g=1, b₁=2 (the Check of §6.4), `ω^m` is `𝒪(−2m)` on fibres so P_m=0. | Agree; §6.4 states ruledness, `h¹=g(C)` and `dim H¹_et(S,ℚ_ℓ)=2g(C)` for ℓ≠char k; no change. |
| Hypotheses of §6.4 against the use in (a) and (b) | Ỹ the minimal resolution of the quotient of a K3 by a p-closed field, k algebraically closed, p>0 | §6.4 asks a smooth projective integral surface over algebraically closed k, any characteristic; Ỹ is one. | Covered in both cases; no change. |
| Negative control | S a K3 surface | P_m=1 for all m, h¹=0, b₁=0, κ=0, not ruled. | §6.4's hypothesis fails, as it must; §0.2 applies it only after proving P_n=0. |
| Use downstream in (a) | b₁(Ỹ)≤b₁(X″)=b₁(X)=0 | g(C)=0, h¹(𝒪_Ỹ)=0, P₂=0; §6.1 (Castelnuovo–Zariski) applies. | "Ỹ rational" follows; no change. |
| Scope sentence and the supplier paragraph `**NeronModelsAndSemistableAbelianVarietiesPartII §6.4.**` | read against §0.2 and the supplier at this head | §6.1 states Castelnuovo–Zariski, §6.4 Enriques' ruledness and `h¹=b₁/2`; "§§6.1 and 6.4, respectively" matches. | True; no change. |
| Circularity: does §6.4 rest on K3Surfaces? | its *Needs:* line and the whole supplier README | No mention of K3Surfaces in the supplier; §6.4 needs its own §§4.0, 4.1, 4.16, 6.1 and other suppliers. | No cycle. |

The rows of the previous review for untouched statements stand as in the previous review, of `08eb500`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 step 1(a), its *Needs:* paragraph, `## Scope and ownership`, supplier contracts | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, at this head (`### 6.4 Enriques' ruledness theorem and degree-one cohomology`, the last unit of Layer 6, added by this pull request); the roadmap is on main | yes: ruledness from vanishing positive plurigenera, `h¹(S,𝒪_S)=g(C)`, `dim H¹_et(S,ℚ_ℓ)=2g(C)`, every characteristic | the supplier is earlier in the merge order and was already cited (§6.1) on main |
| `## Scope and ownership`, supplier table (unchanged citation) | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main and at this head | yes: rationality ⇔ `H¹(𝒪)=H⁰(ω²)=0` for smooth projective surfaces | unchanged |
| supplier table row (changed: ruledness clause removed) | SchemeAndStackFoundations 0.3, 1.17, 1.23, 2.2–2.3, 2.6, 2.11, 2.20, 4.9, 4.11, 5.9–5.10 | as on main; the row is now the text of main | as in the previous review | this pull request no longer changes SchemeAndStackFoundations |
| §0.2 | SchemeAndStackFoundations §§1.17, 2.11, 2.20, 4.9, 4.13, 5.9–5.10 | yes, on main: `### 1.17`, `### 2.11`, `### 2.20`, `### 4.9`, `### 4.13`, `### 5.9`, `### 5.10` | yes: quotients; Hilbert 90 and Kummer; duality; Stein factorisation; curve resolution (cited only as not the surface theorem); surface intersection pairing; adjunction, Noether, Riemann–Roch, Hodge index | the *Needs:* line now names the roadmap before §5.10, since the ruledness citation before it moved; the §5.13 citation is gone |
| §0.2 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main and at this head (`### 6.1`) | yes: the Castelnuovo–Zariski rationality criterion for smooth projective surfaces in every characteristic | unchanged |
| §0.2 | NeronModelsAndSemistableAbelianVarieties §5.3e | yes, on main (`### 5.3e Ogg's formula and the conductor–discriminant theorem`) | yes: Ogg's formula over a complete discrete valuation ring with perfect residue field, every residue characteristic including 2 and 3, equal characteristic included | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | PCurvature §§0.1–0.3 | yes, on main (`### 0.1 Jacobson's formula`, `### 0.2 Restricted Lie algebras`, `### 0.3 The p-th power of a derivation`) | yes: Jacobson's formula, restricted Lie algebras, the p-th iterate of a derivation with Hochschild's formula and localization | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | JacobianChallenge Layer B; Layers A–D | yes, on main (`## Layer A` to `## Layer D`) | yes: B.1 states finite-dimensional cohomology of finitely presented sheaves on every proper scheme over a field; A–D give Picard, relative cohomology and Jacobian inputs | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | AlgebraicCurves Layers 9/10/12 | yes, on main (`## Layer 9`, `## Layer 10`, `## Layer 12`) | yes: differentials and residues, elliptic model classes, the function-field dictionary, as the genus-one inputs | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | StableReduction Layers 4–6 | yes, on main (`## Layer 4: blowups and intersection theory on arithmetic surfaces`, `## Layer 5`, `## Layer 6`) | yes: blow-ups and intersection theory, regular and minimal models, numerical types | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | EtaleCohomologyFoundations §0.9, F.0.4, F.2.5, F.5–F.7 | yes, on main (`## 0.9`, `## F.0.4 Étale topological invariance`, `## F.2.5 Compact-support cohomology`, `## F.5`, `## F.6`, `## F.7`) | yes: cycle classes, invariance under universal homeomorphisms, compact-support localization, duality, Gysin maps and cycle classes, blow-ups | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | GlobalQuadraticForms §5.5 | yes, on main (`### 5.5 Hasse–Minkowski isotropy`) | yes: Hasse–Minkowski isotropy | unchanged since the previous review; this pull request does not change that folder |
| §0.2 | ModularCurves §2B | yes, on main: the label 2B resolves through that README's table of former numbering to `### 2.2 Isogenies and quotients` | yes: item 1 of 2.2 constructs the norm functor on invertible sheaves for finite locally free morphisms | the citation uses the former label, which ModularCurves keeps valid; unchanged since the previous review; this pull request does not change that folder |

- Source locators checked against the text: 1 in the changed passages (liedtke-surfaces Theorem 4.4, line 755, cited by §6.4 and by the README's reference list for ruledness); Theorem 4.6 at line 770. The seeded sample falls in the change only at §0.2.
- Library declarations opened: none; the change touches no Lean declaration and no library claim.
- Cross-roadmap citations resolved: 1 changed (§6.4, at this head); no citation of SchemeAndStackFoundations §5.13 remains in the folder.
- Automatic checks: all pass on this head. No change outside the pull request's own four folders (the diff against main touches K3Surfaces, AnalyticToricGeometryPartII, LogCalabiYauPairs and NeronModelsAndSemistableAbelianVarietiesPartII only).
- Dependency check output: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/K3Surfaces/Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged from main.
- Record: against the merge base, 0 layers removed or retitled, 0 headings removed, 0 Lean declarations removed or restated.
- Pull request text: the description says §6.4 of NeronModelsAndSemistableAbelianVarietiesPartII states Enriques' ruledness theorem and that K3Surfaces uses it for resolutions of quotients by vector fields; the head agrees.

Overlap check: read K3SurfacesAndSymplecticBoundedness, EllipticSurfacesAndUniruledness, EnriquesSurfaces; nothing shared by the change. Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4; no roadmap on main states it, and K3Surfaces restates no part of it.

Source independence: changed passages only; 3 passages compared with 1 source (liedtke-surfaces Theorem 4.4), none shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds K3 surfaces to the global Torelli theorem and the absence of vector fields in characteristic p>2 (Rudakov–Šafarevič 1976; Huybrechts 2016), the inputs of period-map and moduli work on K3 and Enriques surfaces (Gritsenko–Hulek 2015); from the README's statement of purpose and sources.

## Not verifiable

- Mumford and Bombieri–Mumford, cited by the proof route of the new NeronModelsAndSemistableAbelianVarietiesPartII §6.4: not in the sources cache; the statement K3Surfaces uses was checked against liedtke-surfaces Theorem 4.4 only.
- Rudakov–Šafarevič 1976, Theorem 5 and Corollary 1, pp.1216–1217, in the unchanged part of the changed list item: not re-read.

## Source issues

- none

## For the human reviewers

- none
