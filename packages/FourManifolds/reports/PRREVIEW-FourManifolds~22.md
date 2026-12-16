# Review of FourManifolds (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `6f70bdc`: the opening sentence and `*Needs:*` line of §2.4 and the Dependencies of Layer 2. The previous report had no finding; its small correction on the two citations of a nonexistent "IntegralLattices Layer 0F" and its format note on the unqualified declaration name are both repaired, and the three passages now agree and resolve on `main` and at the pinned Tau Ceti. No finding, so the folder is accepted; one small correction (the supplier gaps inherited from `main`) and one format note remain, neither blocking, and one point about the generated lists under `goals/` is left for the human reviewers.

## C01 — Untouched text: nine supplier gaps stand in `TauCetiRoadmap/FourManifolds/README.md` as on `main`

The README names nine statements as gaps of its suppliers (the CW type of a topological manifold, the controlled K- and Whitehead spectrum, the Laurent splitting of L-groups, the torus-trick immersion, relative PL in dimension five, low-codimension normal bundles, Marin's stable transversality, the stable classifier of the tangent microbundle, and the spherical classifier G/TOP); for instance the Layer 2 Dependencies cite "gap:top-manifold-cw-type" (line 544). None is introduced by this pull request, and none is asked of it. In a separate pull request each would be stated as a new section at the end of the layer of the supplier whose subject it is and cited by that section, or stated in this roadmap where it is special to four-manifolds.

## N01 — The new Dependencies sentence uses a typographic apostrophe

Line 547 writes "Tau Ceti’s" with a curly apostrophe; the rest of the README (for example "IntegralLattices' E₈ form", line 334) uses the straight one, so a text search for "Tau Ceti's" misses this line.

## Previous findings

- none: the previous report (of `6f70bdc`) had no finding (no R01). Its small correction C01 (the "Layer 0F" citations of §2.4 and the Layer 2 Dependencies) is repaired: lines 494–495 and 546–547 now cite "IntegralLattices §6A" and `TauCeti.IntegralLattice.orthogonalSplittingIsometry`. Its format note N01 is repaired: line 529 gives the full name. Its C02 stands as C01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 (opening sentence, `*Needs:*`) | IntegralLattices §6A | yes, bold label "6A. Indefinite classification" in Layer 6 on `main` | yes | indefinite unimodular normal forms, odd `⟨1⟩^{t₊} ⊕ ⟨−1⟩^{t₋}`, even `U^m ⊕ E₈(±1)^k`; each contains a primitive isotropic vector |
| §2.4 (`*Needs:*`) | AlgebraicTopology Stage 6 (cup pairing, fundamental class) | yes, on `main` | yes | unchanged since the previous review |
| Layer 2 Dependencies | IntegralLattices §6A | yes, as above | yes | "supplies the normal forms": what 6A states |

| Statement | Instances tried | Values computed | Result; change |
|---|---|---|---|
| §2.4 opening sentence: `TauCeti.IntegralLattice.orthogonalSplittingIsometry` "for unimodular splitting" | S = span(v,w), v²=0, v·w=1, w²=a | Gram `[[0,1],[1,a]]`, det −1: restricted form bijective, the declaration's one hypothesis; conclusion an isometry S ⊕ S^⊥ → L | pass |
| same, negative control | L = ℤ with xy, S = 2ℤ | restricted Gram (4), det 4 ≠ ±1: hypothesis fails; S^⊥ = 0, S ⊕ S^⊥ = 2ℤ ≠ L | pass |
| §2.4, §6A "for indefinite unimodular normal forms" | diag(1,−1); H; diag(1,−2) | (1,1)² = 1−1 = 0; (1,0)² = 0 in H; x²=2y² only (0,0), det −2 not unimodular so 6A does not apply | pass |
| §2.4 companion step (cited by the changed sentence) | w² = 2m; w² odd | (w−mv)² = 2m−2m = 0; odd: (w−v)² = 1−2 = −1, (w−v)·w = 1−1 = 0, Gram diag(−1,1) | pass |
| Layer 2 Dependencies, changed sentence | names against §2.4 `*Needs:*` | both give §6A and the same fully qualified declaration; "Layer 0F" occurs nowhere in the README now (0 hits) | pass |

The rows of the previous review for untouched statements stand as in that review, of `6f70bdc`.

- Source locators checked against the text: 0 (the diff adds or changes none; no seeded-sample target lies in §2.4 or the Layer 2 Dependencies).
- Library declarations opened at the pin: 1, `TauCeti.IntegralLattice.orthogonalSplittingIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isometry.lean`, line 139): takes a submodule `S` with `Function.Bijective (L.integralForm.restrict S)` and returns an isometry from the orthogonal sum of `S` and its orthogonal complement to `L`. It does not itself assert that the complement is unimodular; §2.4 asks for that separately ("Retain … unimodularity of the complement"), in untouched text.
- Cross-roadmap citations resolved: 3 rows above (2 distinct sections), on `main`.
- Record: layers and items at the merge base against the head: 0 layers removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/FourManifolds/Suggested.lean`: no error, `sorry` the only warning (14 declarations); the file is unchanged since `6f70bdc`, so the one-tactic probe and the signature comparison were not repeated.
- Pull request text against the head: "20 roadmaps" equals the 20 roadmap folders changed against `main`; "cite the native declarations directly where the old sections have been retired" describes this folder's change; "adds no roadmap targets" holds here (0 headings, 0 declarations). Nothing contradicted. The head merges with `main` without conflict.
- Automatic checks: all passed except the outside-folder rule (below); a bare `import Mathlib` was noted and is not raised.

Overlap check: read HomotopySpheres, GeometricTopology, TangentialBordism; nothing shared by the change (the isotropic splitting of §2.4 is stated in none of them, and the lattice algebra stays with IntegralLattices).

Source independence: changed passages only; 3 passages compared (the opening sentence of §2.4, its `*Needs:*` line, the Layer 2 Dependencies sentence; none cites a source), none shared; arrangement not compared since no layer is added, removed or reordered.

Research link: The roadmap states Freedman's classification of closed simply connected topological four-manifolds by intersection form and Kirby–Siebenmann invariant (Freedman–Quinn 1990) and Donaldson's gauge-theoretic restrictions on smooth forms, with the disc embedding theorem (Powell–Ray–Teichner 2020) as a prerequisite; from the README's summary and sources.

## Not verifiable

- none (the change cites no source text).

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists generated from the READMEs, their changed lines record the citations repaired in other folders of this pull request, the description says so, and none mentions FourManifolds.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/`; `goals/README.md` says the author of a roadmap change does not regenerate them and `main` does so after a merge.
