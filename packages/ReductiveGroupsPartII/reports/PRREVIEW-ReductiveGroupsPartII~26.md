# Review of ReductiveGroupsPartII (pull request #4856 at 5d9c31d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `edc08cd`, all in §RG2.0a.4 and the reference list. Clause (2) of *etale-hermitian-modules* now carries the constant-rank hypothesis that makes it true over `E = k × k`, with the counterexample recorded as a non-example, and the locators into [GGP] are attached only to what §2 of that paper states, with Witt's theorem now cited to [Scharlau]. No finding remains apart from the deferred duplication with HermitianFormsAndLattices (D01), which only changes outside this folder can settle; no small correction, one format note, nothing for a human to decide.

## N01 — The Dependencies sentence of RG2.0a names one of the section's two sources

The sentence at the end of the RG2.0a Dependencies (line 1187) says that RG2.0a.4 "cites [GGP]"; since this change the section also cites [Scharlau] for clause (3). Would read "cites [GGP] and [Scharlau]".

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: "every totally isotropic direct summand `X` of constant rank `r` has a totally isotropic direct summand `X'` of constant rank `r`", basis `e_i, f_i`, `1 ≤ i ≤ r`; the split rank-one instance is now a non-example Check.
- C01 — repaired: (1) cites [GGP] §2, p. 7; (4) and `U(h) ≅ GL(M₀)` cite p. 6; pure inner forms cite Lemma 2.1, p. 6, with "isometry classes"; (3) cites [Scharlau], Chapter 7, for a field `E`.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.0a.4 (2), with constant rank `r` | `E = k×k`, `n = 1`, `X = (1,0)E`; `E = k×k`, `n = 2`, `r = 1`; `E` a field | `X` has ranks `(1,0)`: excluded. `n = 2`: `X = ke₁ ⊕ ke₂*`, `X' = ke₂ ⊕ ke₁*`, `e = e₁+e₂*`, `f = e₂+e₁*`, pairing `(1,1)`. Constant rank over `k×k` or a field is free | true | repaired (R02) |
| Non-example Check for (2) | `M = E = k×k`, `h(x,y) = c(x)y`, `X = (1,0)E` | `h((a,0),(b,0)) = (0,a)(b,0) = 0`; summands of `M`: `0`, `(1,0)E`, `(0,1)E`, `E`; only `(0,1)E` pairs perfectly with `X` (`(b,0)(a,0) = (ab,0)`); `X ⊕ X' = M` of rank 1 < 2 | Check true; it separates (2) from the version without the rank | new, sound |
| (1) `M = N ⊕ N^⊥`, locator p. 7 | [GGP] §2 | GGP line 228–230 (printed p. 7): nondegenerate `W ⊂ V` gives `V = W + W^⊥` | locator supports the clause | repaired (C01) |
| (4) and `U(h) ≅ GL(M₀)`, locator p. 6 | [GGP] §2; `n = 1` | GGP lines 203–206 (printed p. 6): `V = V₀ + V₀^∨`, `G(V) ≅ GL(V₀)` for free `V`; `n = 1`: `(st, st) = 1` gives `{(t, t⁻¹)}` | locator supports the clause | repaired (C01) |
| Isometry classes ↔ `H¹(k, U(h))`; one class for `k × k` | [GGP] Lemma 2.1 (1), (2) | GGP lines 217–222 (printed p. 6): (2) classes of (skew-)Hermitian spaces of the same dimension, twist `U(V')`; (1) `H¹(k₀, GL(V)) = 1`; `ℂ/ℝ`, `n = 2`: 3 classes | locator supports the sentence | repaired (C01) |
| (3) Witt extension and cancellation, source | [Scharlau], Chapter 7 (not read) | `E` a field, char `≠ 2`, `E ≠ k`: ε-Hermitian forms are trace-valued, extension holds for arbitrary subspaces; split case as computed in the review of `edc08cd` | statement true; locator not checked against the text | see Not verifiable |

The rows for the untouched statements stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.0a.4 *etale-hermitian-modules* | ReductiveGroups layer 0 | yes, on `main` and at this head: Layer 0, the functor of points | yes | line unchanged |
| RG2.0a.4 *unitary-group-scheme* | ReductiveGroups layers 0, 3 and 7 | yes: Layer 3 (subgroups, quotients, components), Layer 7 (structure theory) | yes for closed subgroups and connectedness | line unchanged; covered by D01 |
| Downstream consumers | GanGrossPrasadUnitaryGroups §§1.1, 1.3, 3.4; SmoothRepresentationsOfLocalGroups §SR.3.5 | yes, at this head; each cites RG2.0a.4 | yes; a hyperbolic basis is used there for free isotropic summands, which the constant rank gives | consumer citations |

- Source locators checked against the text: 3 ([GGP] §2 p. 7; §2 p. 6; Lemma 2.1 p. 6; GGP lines 203–230, printed page numbers read from the running heads). No target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: `Matrix.unitaryGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`); the changed passages name no other.
- Cross-roadmap citations resolved: 4 (table above); HermitianFormsAndLattices §1.1 on `main` cites the same [Scharlau], Chapter 7, for Witt's theorem.
- Reference entry: [Scharlau], Grundlehren 270, Springer (1985), placed alphabetically between [Richarz] and [Serre]; no other line of the list changed.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` gives 11 `sorry` warnings and no error; the file is unchanged since `edc08cd`, and the diff changes no Lean statement.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark. Changes of the pull request outside this folder touch only the `README.md` and `Suggested.lean` of the roadmap folders the pull request names as its own.
- Pull request text: the description's prose does not describe RG2.0a.4 beyond counting it among the new units; nothing in this change contradicts a sentence of it.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroupsPartIII, ReductiveGroups; nothing shared with those three. Shared with HermitianFormsAndLattices (on `main`): Hermitian modules over a quadratic étale algebra, Witt's theorem and the unitary group scheme, owner HermitianFormsAndLattices (D01, deferred). The three ids that two open pull requests both add (in AlgebraicModuliForArithmeticGeometry, AutomorphicLFunctionsAndLocalFactors and SmoothRepresentationsOfLocalGroups) are not cited by this roadmap; the open pull request that conflicts with this one does so in other folders only.

Source independence: 4 passages compared with 1 source (changed passages only: clauses (1) and (4), the split isomorphism and the pure-inner-form sentence against [GGP] §2), none shared; largest share of the change's locators [GGP], 4 of 5; [Scharlau] not read (uncertified); contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.10 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- [Scharlau], Chapter 7, cited for Witt's theorem in clause (3): the text is behind a paywall and recorded as uncertified, so the locator was not checked against it; the statement itself was checked independently.
- The later part of the pull request's description (its table of new units) was not available in full, so its row for this roadmap was not read again.

## Source issues

- none

## For the human reviewers

- none
