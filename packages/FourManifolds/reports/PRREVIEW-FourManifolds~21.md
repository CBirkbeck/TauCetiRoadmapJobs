# Review of FourManifolds (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. The one changed line, the `*Needs:*` line of §2.4, was checked against IntegralLattices on `main` and the pinned Tau Ceti: both citations exist and state what the isotropic-splitting argument uses, so there is no finding and the folder is accepted. There are two small corrections (one on the two sibling citations the change left in the old form, one on the supplier gaps inherited from `main`) and one format note, none blocking; one point about the generated lists under `goals/` is left for the human reviewers.

## C01 — The prose of §2.4 and the Dependencies of Layer 2 still cite "IntegralLattices Layer 0F", which the changed `*Needs:*` line no longer does

A reader who follows the opening sentence of §2.4 ("Layer 0F's primitive splitting", `TauCetiRoadmap/FourManifolds/README.md` lines 494–495) or the Layer 2 Dependencies ("IntegralLattices Layers 0F and 6A supply primitive splitting and normal forms", lines 546–547) looks for a Layer 0F in IntegralLattices and finds none: its Layer 0 has no targets, and 0F is only the label of a row of its Tau Ceti supplier table (the row that names `orthogonalSplittingIsometry`). The change repairs this in the `*Needs:*` line (line 529) and leaves the same citation standing twice in the section and layer that line serves, so the three now disagree.

The smallest change: in both places write the citation as line 529 does, for example "IntegralLattices §6A's indefinite unimodular normal forms and Tau Ceti's unimodular splitting `TauCeti.IntegralLattice.orthogonalSplittingIsometry`" at lines 494–495, and "IntegralLattices §6A supplies the normal forms and Tau Ceti's `TauCeti.IntegralLattice.orthogonalSplittingIsometry` the splitting" at lines 546–547.

## C02 — Untouched text: nine supplier gaps stand in `TauCetiRoadmap/FourManifolds/README.md` as on `main`

The README names nine statements as gaps of its suppliers (the CW type of a topological manifold, the controlled K- and Whitehead spectrum, the Laurent splitting of L-groups, the torus-trick immersion, relative PL in dimension five, low-codimension normal bundles, Marin's stable transversality, the stable classifier of the tangent microbundle, and the spherical classifier G/TOP); for instance the Layer 2 Dependencies cite "gap:top-manifold-cw-type" (line 544). None is introduced by this pull request, and none is asked of it. In a separate pull request each would be stated as a new section at the end of the layer of the supplier whose subject it is and cited by that section, or stated in this roadmap where it is special to four-manifolds.

## N01 — The new citation gives the library declaration without its namespace

Line 529 writes `orthogonalSplittingIsometry`; the declaration is `TauCeti.IntegralLattice.orthogonalSplittingIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isometry.lean`). The full name would let a reader search for it directly.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 | IntegralLattices §6A | yes, bold label "6A. Indefinite classification" in Layer 6 on `main` | yes | even: `U^{min} ⊕ E₈(±1)^k`; odd: `⟨1⟩^{t₊} ⊕ ⟨−1⟩^{t₋}`; indefinite gives min(t₊,t₋) ≥ 1, hence an isotropic primitive vector |
| §2.4 | AlgebraicTopology Stage 6 (cup pairing, fundamental class) | yes, §6.3 "Homological orientation and fundamental classes" on `main` | yes | this half of the line is unchanged from the merge base |

| Statement | Instances tried | Values computed | Result; change |
|---|---|---|---|
| §2.4 `*Needs:*`, Tau Ceti `orthogonalSplittingIsometry` | S = span(v,w) with v²=0, v·w=1, w²=a | Gram `[[0,1],[1,a]]`, det −1, so the restricted form is bijective: the declaration's only hypothesis; conclusion is an isometry S ⊕ S^⊥ → L | pass; covers the use |
| same, negative control | L = ℤ with xy, S = 2ℤ | restricted Gram (4), not bijective; S^⊥ = 0, S ⊕ S^⊥ ≠ L: hypothesis fails, as it must | pass |
| §2.4 `*Needs:*`, IntegralLattices §6A, even case | signature (3,19); (1,1) | k = 16/8 = 2, rank 2·3 + 16 = 22 ✓; (1,1): U, vector (1,0) has square 0 | pass |
| same, odd case | signature (1,1), (2,1) | diag(1,−1): (1,1) has square 0, primitive; companion w=(1,0), v·w=1, w²=1; basis (w−v,w) gives diag(−1,1) | pass |
| §2.4 Check, unimodularity needed | diag(1,−2) | x² = 2y² has no nonzero integral solution; det −2, so §6A does not apply | pass; agrees with the changed line |
| §2.4 even-companion step | w² = 2m | (w − m v)² = 2m − 2m = 0, v·(w − m v) = 1: Gram H | pass |

- Source locators checked against the text: 0 (the change adds none; no seeded-sample target lies in the changed or affected passages).
- Library declarations opened at the pin: 1, `TauCeti.IntegralLattice.orthogonalSplittingIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isometry.lean`, line 139), with `isCompl_orthogonal_of_restrict_bijective` which it rests on.
- Cross-roadmap citations resolved: 2 (table above), both on `main`; IntegralLattices' Layer 0 opened to confirm that 0F is a supplier-table label and no layer.
- Record: layers and items at the merge base against the head: 0 layers removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/FourManifolds/Suggested.lean`: no error, `sorry` the only warning (14); the file is unchanged, so the one-tactic probe and the signature comparison were not repeated (the worker's elaborated signatures show no lost binder).
- Pull request text against the head: "20 roadmaps" equals the 20 folders changed; "cite the native declarations directly where the old sections have been retired" describes this folder's change; nothing contradicted. The head merges with `main` and with the other open pull request that touches this folder without conflict.
- Automatic checks: all passed except the outside-folder rule (below); a bare `import Mathlib` was noted and is not raised.

Overlap check: read HomotopySpheres, GeometricTopology, TangentialBordism; nothing shared by the change (each names FourManifolds as a consumer; the isotropic splitting and homotopy classification of §2.4 are stated in none of them, and the lattice algebra stays with IntegralLattices).

Source independence: changed passages only; 1 passage compared (the `*Needs:*` line, which cites no source), none shared; arrangement not compared since no layer is added, removed or reordered.

Research link: The roadmap states Freedman's classification of closed simply connected topological four-manifolds by intersection form and Kirby–Siebenmann invariant (Freedman–Quinn 1990) and Donaldson's gauge-theoretic restrictions on smooth forms, with the disc embedding theorem (Powell–Ray–Teichner 2020) as a prerequisite; from the README's summary and sources.

## Not verifiable

- none (the change cites no source text).

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists generated from the READMEs, their changed lines record the citations repaired in other folders of this pull request, the description says so, and none mentions a section of FourManifolds.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/`; `goals/README.md` says the author of a roadmap change does not regenerate them and `main` does so after a merge.
