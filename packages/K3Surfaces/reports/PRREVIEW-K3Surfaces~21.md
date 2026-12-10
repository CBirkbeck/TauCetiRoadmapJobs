# Review of K3Surfaces (pull request #4246 at 08eb500)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `52ce718`. The change replaces the declared supplier contract for Enriques' ruledness theorem in §0.2 by a citation of the new SchemeAndStackFoundations §5.13, which this pull request adds; the new section states exactly what §0.2 uses (ruledness from vanishing plurigenera, `h¹(S, 𝒪_S) = g(C) = b₁(S)/2`), no layer, item or Lean declaration is removed, and the build and the dependency check pass. Accepted; two small corrections and no format note, none blocking, and nothing is left for a human to decide.

## C01 — Two untouched sentences still speak of a ruledness "contract" that the change has replaced by a section citation

A reader who follows either pointer looks for a contract and finds a citation of a section. In `## Scope and ownership` (line 1037) the README says Enriques' ruledness theorem belongs "to SchemeAndStackFoundations through the contract stated under the supplier contracts", and the SchemeAndStackFoundations row of the supplier table (line 1174) lists "5.9–5.10 and the ruledness contract below". After this change the paragraph below the table is `**SchemeAndStackFoundations §5.13.**`, a plain citation, and §0.2 and its *Needs:* paragraph (lines 165 and 187) cite §5.13 directly.

The smallest repair: in line 1037 write "to SchemeAndStackFoundations §5.13", and in line 1174 write "5.9–5.10, 5.13".

## C02 — Other open pull requests add a different §5.13 to SchemeAndStackFoundations

The citation `SchemeAndStackFoundations §5.13` in §0.2, its *Needs:* paragraph and the supplier contracts is right at this head, where `### 5.13 Enriques' ruledness theorem` follows `### 5.12 Bézout's inequality`. At the heads of #4172 and #4186 (and the pull requests that carry the same text) SchemeAndStackFoundations has `### 5.13 Homotopy invariance for vector bundles` instead. The second to merge renumbers its addition and its citations; if that is this pull request, the three citations in K3Surfaces follow. A sentence in the description naming the clash would tell the person merging.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §0.2 step 1(a), changed sentence: all plurigenera zero ⇒ Ỹ birationally ruled over C, `h¹(𝒪)=g(C)=b₁/2` (cites §5.13) | C=ℙ¹ (Ỹ rational); C=E elliptic, S=E×ℙ¹ | ℙ¹×ℙ¹: h¹=0, g=0, b₁=0. E×ℙ¹: h¹=1, g=1, b₁=2, `ω^m` restricts to `𝒪(−2m)` on fibres so P_m=0. | Both sides agree; §5.13 states the three equalities for every ℓ≠char k; no change. |
| Same step, use of the equality | b₁(Ỹ)≤b₁(X″)=b₁(X)=0 from the text | g(C)=b₁/2=0, h¹(𝒪_Ỹ)=0; P₂=0 from plurigenera; Castelnuovo–Zariski applies. | Conclusion "Ỹ rational" follows; no change. |
| Hypotheses of §5.13 against the use in (a) and (b) | Ỹ = minimal resolution of the quotient of a K3 over algebraically closed k, char p>0 | §5.13 asks smooth projective integral surface over algebraically closed k, any characteristic; Ỹ is smooth, projective, integral (resolution of a normal projective quotient). | Hypotheses cover the use, both cases; no change. |
| Negative control: ruledness without the plurigenus hypothesis | S a K3 surface | P_m=1 for all m, h¹=0, b₁=0; not ruled (κ=0). | §5.13's hypothesis fails, as it must; the text applies it only after proving P_n=0; no change. |
| Supplier contracts paragraph `**SchemeAndStackFoundations §5.13.**` | read against §0.2 | Names the theorem and `h¹(S,𝒪_S)=b₁(S)/2`, for the divisorial and isolated cases; (b) invokes "the argument of (a)". | True of §0.2; no change. |
| Record: README at the merge base against the head | 8 layers, all headings, 6 Lean declarations | 0 layers removed or retitled, 0 headings removed, 0 declarations removed or restated; the removed text is the "must provide" contract only. | Nothing of the record is lost. |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 step 1(a) and its *Needs:* paragraph; supplier contracts | SchemeAndStackFoundations §5.13 | yes, at this head (added by this pull request, after §5.12, line 9242); not on main | yes: ruledness from vanishing positive plurigenera, `h¹=g(C)`, `dim H¹_et(S,ℚ_ℓ)=2g(C)`, any characteristic | another §5.13 at #4172, #4186 (C02) |
| §0.2 step 1 (unchanged sentences of the changed list item) | SchemeAndStackFoundations §2.11, §4.9, §4.13, §5.10; EtaleCohomologyFoundations §0.9, F.0.4, F.2.5, F.5–F.7; GlobalQuadraticForms §5.5; NeronModelsAndSemistableAbelianVarietiesPartII §6.1; StableReduction Layer 4; ModularCurves §2B | yes, on main (headings opened for all but ModularCurves §2B and F.2.5, which the citation resolver finds) | unchanged from main, not re-read | the only sentence of the item that changed is the §5.13 one |
| §0.2 (unchanged definition, bullets and *Needs:* paragraph) | PCurvature §§0.1–0.3 | yes, on main (`### 0.1 Jacobson's formula`, `### 0.2 Restricted Lie algebras`, `### 0.3 The p-th power of a derivation`) | yes: §0.1 defines `Λ_p` as a sum of iterated brackets (zero on commuting elements); §0.2 the three restricted laws; §0.3 the p-th power of a derivation, Hochschild's formula, `ad` and sum laws, compatibility with localization | unchanged from main; on rings only, the passage to schemes is §0.2's own, as it says |
| §0.2 (unchanged bullet on proper X and *Needs:* paragraph) | JacobianChallenge Layer B; Layers A–D | yes, on main (`## Layer A` to `## Layer D`) | Layer B: yes, `Hⁱ(X,F)` finite-dimensional for X proper over k and F finitely presented, which covers `H⁰(X,T_X)`; A–D: cited by layer for the genus-one and Jacobian inputs of step 2, headings opened only | unchanged from main; the layer-level citation was not re-read item by item |
| §0.2 (unchanged *Needs:* paragraph) | AlgebraicCurves Layers 9, 10, 12 | yes, on main (`## Layer 9: Kähler differentials, residues, and the comparison`, `## Layer 10: model classes`, `## Layer 12: the dictionary`) | cited by layer for the genus-one inputs; Layer 10 opens with elliptic function fields (§10.1); headings opened only | unchanged from main; not re-read item by item |
| §0.2 step 3 and *Needs:* paragraph (unchanged) | NeronModelsAndSemistableAbelianVarieties §5.3e | yes, on main (`### 5.3e Ogg's formula and the conductor–discriminant theorem`) | yes: `v(Δ_min)=f(E)+m−1` over a complete discrete valuation ring with perfect residue field, every residue characteristic including 2 and 3, mixed and equal characteristic; covers the completed local rings of ℙ¹ over k | unchanged from main |

- Source locators checked against the text: 4 (liedtke-surfaces Theorem 4.2 and §4.3, p.20, lines 718 and 726; Theorem 4.4, p.21, line 755, which gives `h¹=b₁/2=g(C)`; Theorem 6.1, p.25, line 934). The seeded sample falls in the change only at §0.2.
- Library declarations opened: none needed; the change touches no Lean declaration and no library claim.
- Cross-roadmap citations resolved: 1 changed (§5.13, at this head), 12 unchanged in the same list item found on main, and the 4 other suppliers of §0.2 (PCurvature, JacobianChallenge, AlgebraicCurves, NeronModelsAndSemistableAbelianVarieties) opened on main; the citation resolver lists none unresolved.
- Automatic checks: all pass on this head; no gap token or "must provide" line remains in the folder; no change outside the pull request's own five folders.
- Dependency check output: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. SchemeAndStackFoundations is on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/K3Surfaces/Suggested.lean` exits 0 with five `sorry` warnings and nothing else; the file is unchanged from main, so signatures and the one-tactic probe stand as on main.
- Previous review: it had no findings (an acceptance of an earlier pull request's text); nothing to repair.
- Pull request text: the description says K3Surfaces cites the new §5.13 for its use, which is what the head does; the title names the new roadmap only, and the description covers the rest.

Overlap check: read K3SurfacesAndSymplecticBoundedness, EllipticSurfacesAndUniruledness, EnriquesSurfaces; nothing shared by the change. Enriques' ruledness theorem has one owner, SchemeAndStackFoundations §5.13; K3Surfaces restates no part of it.

Source independence: changed passages only; 3 passages compared with 1 source (liedtke-surfaces Theorem 4.4), none shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds K3 surfaces to the global Torelli theorem and the absence of vector fields in characteristic p>2 (Rudakov–Šafarevič 1976; Huybrechts 2016), the inputs of period-map and moduli work on K3 and Enriques surfaces (Gritsenko–Hulek 2015); from the README's statement of purpose and sources.

## Not verifiable

- Bădescu 2001, Theorem 13.2, cited by the new SchemeAndStackFoundations §5.13: not in the sources cache; read only through liedtke-surfaces line 753, which cites it for the moving rational curve.
- Rudakov–Šafarevič 1976, Theorem 5 and Corollary 1, pp.1216–1217, in the unchanged part of the changed list item: not re-read in this review of the change.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's other folders (AnalyticToricGeometryPartII, LogCalabiYauPairs) as changes outside the folder; they are the pull request's own roadmap folders and have their own reviews.

## Source issues

- none

## For the human reviewers

- none
