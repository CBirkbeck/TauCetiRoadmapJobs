# Review of ArithmeticGaloisDuality (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `382c87f`. They are the text of `main` taken in by the merge: in the Dependencies list of Layer D7, eleven section citations inside the bullets for SchemeAndStackFoundations, DerivedModuleAlgebra, NoncommutativeAndEquivariantIwasawa and IntegralIwasawaTheory now carry the roadmap's name before the section sign, and each cited section was opened and states what the list says of it. The pull request's own change to this folder is still §D7.6a alone (91 lines against `main`). Accepted with no finding and no small correction; two format notes, both carried over. Nothing is left for a human to decide.

## N01 — In §D7.6a (line 6230) Milne's Theorem 4.10 (a) is cited at p. 56; only the theorem's opening line is on printed p. 56, and part (a) is on printed p. 57, the page §R02.4.4 already gives for part (c).

## N02 — In the `*Needs:*` line of *Module-derived limits and the explicit tower API* (lines 4644–4646) the adapter names `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` are listed under "Tau Ceti's module towers" without their namespace; they are `TauCeti.CompactCoefficients.Tower.*` (towers of abelian groups), and the other lines there give full names.

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for here.

- N01 — not repaired: "Theorem 4.10 (a), p. 56" still stands in the source list of §D7.6a (line 6230); written again above as N01.
- N02 — not repaired: "`Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison`" still stand without namespace at lines 4644–4646; written again above as N02.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| DerivedModuleAlgebra §1.5, as the changed Dependencies line cites it and line 4698 uses it (derived `𝔪`-adic completion of a complex with finitely generated cohomology has the completions of its cohomology) | `A = ℤ_p`, `I = (p)`; `M = ℤ_p`; negative control `M = ℚ_p/ℤ_p` | `M = ℤ_p`: `Rlim(ℤ/pⁿ) = ℤ_p` in degree 0, `lim¹ = 0` (onto transitions). `ℚ_p/ℤ_p`: `Tor₁ = M[pⁿ]`, transitions `·p` onto, `Rlim = ℤ_p[1]` | `ℤ_p`: `p`-adic completion `ℤ_p`. `ℚ_p/ℤ_p`: completion of `H⁰` is `0 ≠ ℤ_p[1]`; not finitely generated, so outside §1.5's hypothesis | agree; the finite-generation hypothesis is needed and §1.5 has it |

The rows of the earlier reviews for §D7.6a, its Checks and the repointed tower citations stand as in the previous review, of `382c87f`: the change touches no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer D7 Dependencies | SchemeAndStackFoundations §2.7 | yes, on `main` | yes | heading *Cohomology with supports and local cohomology*, as quoted |
| Layer D7 Dependencies | SchemeAndStackFoundations §2.9 | yes, on `main` | yes | big-site sheaves `𝔾_a`, `𝔾_m`, `μ_n`; `Gm S` is named in the section |
| Layer D7 Dependencies | SchemeAndStackFoundations §2.15 | yes, on `main` | yes | `etale_galois_comparison` is named there |
| Layer D7 Dependencies | SchemeAndStackFoundations §2.18 | yes, on `main` | yes | heading *Derived categories of quasi-coherent complexes*; `derivedTensor`, `derivedHom` named |
| Layer D7 Dependencies | SchemeAndStackFoundations §2.21 | yes, on `main` | yes | heading *Dualising complexes* (line unchanged) |
| Layer D7 Dependencies | DerivedModuleAlgebra §0.2, §1.1, §1.3, §1.5 | yes, on `main` | yes | the four headings read word for word as the list quotes them |
| Layer D7 Dependencies | DerivedModuleAlgebra §1.T.1 | no heading; resolved by the roadmap | yes | DerivedModuleAlgebra says that citations of §1.T.1 resolve to the Tau Ceti tower declarations; text unchanged here |
| Layer D7 Dependencies | DerivedModuleAlgebra §1.M.1, §1.M.2 | yes, on `main` | yes | *Matlis duality for arithmetic coefficients*; *Matlis duality and completion inputs* |
| Layer D7 Dependencies | DerivedModuleAlgebra §S.1 | yes, on `main` | yes | *The spectral sequence of a first-quadrant double complex* |
| Layer D7 Dependencies | NoncommutativeAndEquivariantIwasawa §F.3, §F.4 | yes, on `main` | yes | §F.4 defines `arithmeticSelmerComplex` as a cone on §F.3's cochains |
| Layer D7 Dependencies | IntegralIwasawaTheory §2.0 | yes, at this head | yes | finite-coefficient duality and compact arithmetic cochains (line unchanged) |
| Layer D7 Dependencies | IntegralIwasawaTheory §10.0 | yes, at this head | yes | `compactArithmeticShapiro` and `arithmeticLocalMappingFiber` are both named there |
| Layer D7 Dependencies | IntegralIwasawaTheory §10.1 | yes, at this head | yes | `burnsFlachFiniteComplex`, `burnsFlachFinite_perfect` named there |
| Layer D7 Dependencies | EnhancedDerivedSheaves §E1.8.DMA.1; PerfectoidTowers §P9.0 | yes, on `main` | yes | neighbouring unchanged lines of the same list, resolved again |

- Provenance of the change: the folder at this head differs from the merge base `66d1f26` and from `main` (`59017ff`) by the same 88 insertions and 3 deletions, the §D7.6a change earlier reviews read; the 16 lines since `382c87f` are `main`'s, from its tree-wide change that cites sections by the ids their headings carry.
- Cross-roadmap citations resolved: 18 section ids in the changed list, each by its heading at this head; 9 named declarations found in the sections that are said to carry them.
- Seeded sample: none of the fifteen targets lies in the changed lines; no source locator changed and the changed text flags none as unverified.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added against `main` (§D7.6a), none removed; Lean declarations unchanged.
- Changes outside the folder against `main`: 140 files, all under `TauCetiRoadmap/` in the pull request's other roadmap folders and the two family index folders.
- Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: every check of this folder passed. Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings and no other message; no declaration changed, so no signature was compared again.
- The pull request's text: the description still names ArithmeticGaloisDuality §D7.6a as the general theorem of which HeckeIdealsAndTaylorWilesRelations 10.1 (b), (c) and the case `Σ = S` of (a) are corollaries; the head agrees, and the 16 lines are `main`'s, so the text owes them no sentence.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups (scope as in the previous review; the change adds no object); one object shared with a roadmap outside those lists: the `Ш` kernels of a lattice, owner ArithmeticGaloisDuality §D7.6a, with HeckeIdealsAndTaylorWilesRelations 10.1 (same pull request) citing it as a corollary. No open pull request drops an id this README cites, and none defines one it cites. One other open pull request changes this roadmap (the one marking the core roadmaps); the two heads merge cleanly.

Source independence: 0 new passages compared (changed passages only: the change adds roadmap names before section signs and no prose from a source); previous comparison stands, 4 passages with 3 sources, none shared; largest share MilneADT; contents not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, the statement on kernels of the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)` its sequence (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it, which is how §D7.6a cites it.
- The pull request's description beyond the point where its quotation was cut: not read.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's other roadmap folders (139 files) as not being supplier additions; they are the pull request's own folders, each with its own review, and nothing outside them changed.

## Source issues

- none

## For the human reviewers

- none
