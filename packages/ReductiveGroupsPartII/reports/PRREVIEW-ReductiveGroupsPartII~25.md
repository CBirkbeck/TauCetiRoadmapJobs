# Review of ReductiveGroupsPartII (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 57 lines changed since `49e29ba`: the new section RG2.0a.4 (Hermitian modules over a quadratic étale algebra and their unitary group schemes) with its three list lines. Two findings. Every clause of RG2.0a.4 is already stated, in at least the same generality, by HermitianFormsAndLattices §§0.1–0.2, 1.1–1.2, 1.4, 1.7 and 3.3 on `main`, a roadmap that itself consumes RG2.0a, so the object now has two owners; and clause (2) of the new section is false over `E = k × k` for a totally isotropic summand that is not free. One small correction (the locator into [GGP] covers only part of what it is attached to), no format note, nothing for a human to decide.

## R01 (P2) — RG2.0a.4 states again what HermitianFormsAndLattices on `main` already owns, so Hermitian modules over a quadratic étale algebra and `U(h)` have two owners

An implementer now finds two plans for the same definitions and theorems, with different conventions for which submodules are allowed (see R02), and the supply runs in a loop of ownership: HermitianFormsAndLattices builds `U(V)` on RG2.0a (*weil-restriction-group-scheme*, *norm-torus*), while RG2.0a.4 builds it a second time inside RG2.0a.

HermitianFormsAndLattices (in the RiemannHypothesisForDirichletLFunctions family, `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md`, identical on `main` and at this head) states, clause for clause:

- its §0.1: `U(V)` as the closed subgroup scheme of `Res_{E/F} GL_E(V)` with the same functor of points, for Hermitian and skew-Hermitian forms; `U(V) ≅ GL(V_1)` for `E = F × F`; `U(V)(F) = Matrix.unitaryGroup (Fin n) E` for the standard form; the Check `{(a, a⁻¹)} ≅ F^×` for `n = 1`;
- its §0.2: connected reductive, an outer form of `GL_n` split by `E` (hence smooth of dimension `n²`), `V = Ex ⊕ x^⊥`, and `n = 0` as a Check;
- its §1.1 (b), (c): Witt extension and cancellation, in every characteristic; §1.2: hyperbolic planes and the Witt decomposition; §1.4: the split case; §1.7: base change with `U(V) ⊗_F F' ≅ U(V')`;
- its §3.3: isometry classes of rank `n` against torsor classes of `U(V)` with twist `U(V')`, over any field (RG2.0a.4 states it for local fields of characteristic zero only, and cites no supplier for `H¹`; the torsors HermitianFormsAndLattices uses are AdelicAlgebraicGroups §4.1, which this roadmap cannot cite).

The pull request already treats that roadmap as a supplier on `main`: its description cites HermitianFormsAndLattices §§3.1–3.2 and 3.4 for SelmerIwasawaCohomologyPartII.

The smallest change: remove RG2.0a.4 (the heading is new in this pull request, so no record is lost) together with its sentence in the RG2.0a Dependencies, its line in Downstream consumers and the [GGP] reference entry, and let GanGrossPrasadUnitaryGroups §§1.1, 1.3 and 3.4 cite HermitianFormsAndLattices §§0.1–0.2, 1.1–1.2, 1.4, 1.7 and 3.3 instead; that roadmap is on `main` and does not cite GanGrossPrasadUnitaryGroups. SmoothRepresentationsOfLocalGroups §SR.3.5 uses the section only to name the unitary group in a parenthesis; since HermitianFormsAndLattices consumes MetaplecticAutomorphicForms, which consumes SmoothRepresentationsOfLocalGroups, §SR.3.5 would say in words what `G(W′)` is rather than cite either. The count of new units in the description then drops by one.

## R02 (P2) — Clause (2) of *etale-hermitian-modules* is false over `E = k × k` when the totally isotropic summand is not free

In RG2.0a.4, clause (2) (lines 1128–1131) says that for every totally isotropic direct summand `X` there is `X'` such that "`X ⊕ X'` has a hyperbolic basis `e_i, f_i`". Take `E = k × k`, `n = 1`, `M = E`, `h(x, y) = c(x)y`, and `X = (1, 0)E`. Then `X` is a direct summand and `h((a,0),(b,0)) = (0,a)(b,0) = 0`, so it is totally isotropic; the only candidate is `X' = (0, 1)E`, and `X ⊕ X' = M` is free of rank one, so it has no basis `e, f` of two vectors. The rest of (2) holds here (`X' × X → E` is perfect onto its image and `M = (X ⊕ X') ⊕ 0`).

HermitianFormsAndLattices avoids this by calling a submodule a subspace only when it is free, and records this very example as a Check of its §1.2. If the section is kept in any form, say "every totally isotropic direct summand `X` of constant rank `r`" in (2), and add the instance as a negative control. With the repair of R01 the clause goes away.

## C01 — The locator "[GGP] §2, pp. 5–7" is attached to statements that section does not contain

Read at its locator (GGP lines 178–257, printed pp. 5–7), §2 of Gan–Gross–Prasad gives the setup, connectedness of the unitary group, the identification `V = V₀ + V₀^∨` and `G(V) ≅ GL(V₀)` for `k₀ × k₀`, Lemma 2.1 on pure inner forms (over any field `k₀` of characteristic not two, not only local fields), `V = W + W^⊥` for nondegenerate `W`, and `Y ≅ X^∨` for an isotropic `X` in a split space. It states neither Witt extension nor cancellation (clause (3)), nor representability, smoothness, reductivity or the dimension `n²` of `U(h)`, nor the base-change statement. Its form is linear in the first variable, the README's in the second, which the README is free to choose. If the text stays, attach the locator to clauses (1), (4) and the pure-inner-form sentence only, write "isometry classes of Hermitian modules" there, and give Witt's theorem a source that proves it ([Scharlau], Chapter 7, is what HermitianFormsAndLattices §1.1 uses).

## Previous findings

- none: the previous review (at `49e29ba`) accepted with no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.0a.4 (1): `M = N ⊕ N^⊥` for nondegenerate `N` | hyperbolic plane, `N = E(e+f)`, `ε = ±1`; `E = k×k`, `N = N₀ ⊕ N₀'` | `h(e+f,e+f) = 1+ε`; `ε=1`: `2`, complement `E(e−f)`, `h(e−f,e−f) = −2`; `ε=−1`: `0`, `N ⊂ N^⊥`. Split: nondegenerate forces `dim N₀ = dim N₀'` | true; Check agrees | none |
| RG2.0a.4 (2): hyperbolic basis of `X ⊕ X'` | `E = k×k`, `n=1`, `X = (1,0)E`; `E` a field | `X ⊕ X' = M` free of rank 1, a hyperbolic pair needs rank 2; field case: `X` free, basis exists | false in the split case | R02 |
| RG2.0a.4 (3): Witt extension, cancellation | split `E`, summands `A ⊕ A'` with `A ⊂ M₀`, `A' ⊂ M₀^∨` of unequal dimension; field `E` | `φ₀(A ∩ ann A') = B ∩ ann B'`; `g` built on `A + ann A'`, then on a complement, induces the given map `M₀/ann A' → M₀/ann B'`: extension exists | true, also for non-free summands | none (C01 for its source) |
| RG2.0a.4 (4) and `U(h) ≅ GL(M₀)` | `n = 1`, `E = k×k` | `(s,t)` preserves `c(x)y` iff `(t,s)(s,t) = (st,st) = 1`: `{(t,t⁻¹)} ≅ k^×` | true; GGP p. 6 | none |
| *unitary-group-scheme*: dimension `n²`, `n = 0`, `Matrix.unitaryGroup` | `n = 0, 1, 2`; `ℂ/ℝ` | `0`, `1` (norm-one torus), `4 = dim U(2) = dim GL₂`; pinned definition `star A * A = 1`, and `g^* g = 1` is preservation of `Σ c(x_i)y_i` (`ε = 1`) | true | none |
| Check `h(e+af, e+af) = a − c(a)` for `ε = −1` | `a = (1,0)`; `a ∉ k`, `E` a field | `a + ε c(a) = (1,0) − (0,1) = (1,−1)`, a unit; `a − c(a) ≠ 0` | true | none |
| Check: signatures `(2,0)`, `(1,1)` over `ℂ/ℝ` | `x = (1,1)` | `(1,1)`: `1 − 1 = 0` isotropic; `(2,0)`: `|x₁|² + |x₂|² > 0`; `H¹(ℝ, U(2))` has 3 classes `(2,0),(1,1),(0,2)` | true | none |
| Pure inner forms, `E = k × k` | Lemma 2.1(1) | `H¹(k, GL(M₀)) = 1`: one class in each rank | true; narrower than the source (any field) | C01 |

The rows of the previous review for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.0a.4 *etale-hermitian-modules* | ReductiveGroups layer 0 | yes: Layer 0, the functor of points | yes | none |
| RG2.0a.4 *unitary-group-scheme* | ReductiveGroups layers 0, 3 and 7 | yes: Layer 3 (subgroups, quotients, components), Layer 7 (structure theory) | closed subgroups and connectedness yes; "reductive" is defined in Layer 6, which the layer's Dependencies name and this *Needs:* line does not | moot under R01 |
| RG2.0a Dependencies | ReductiveGroups layer 3 | yes | yes | sentence added at the end of the old line |
| Downstream consumers | GanGrossPrasadUnitaryGroups §§1.1, 1.3, 3.4 | yes, at this head | yes: each *Needs:* line and the supplier contract cite §RG2.0a.4 | consumer citation |
| Downstream consumers | SmoothRepresentationsOfLocalGroups §SR.3.5 | yes, at this head | yes: cited for the unitary case of `G(W′)` and in its *Needs:* | consumer citation |
| (not cited, owner on `main`) | HermitianFormsAndLattices §§0.1–0.2, 1.1–1.2, 1.4, 1.7, 3.3 | yes, identical on `main` and at this head | states every clause of RG2.0a.4 | R01 |

- Source locators checked against the text: 1 ([GGP] §2, printed pp. 5–7, GGP lines 178–257); it supports clauses (1), (4), the split isomorphism and the pure inner forms, not the rest (C01). No target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: `LinearMap.Nondegenerate` (`Mathlib/LinearAlgebra/SesquilinearForm/Basic.lean`), `Matrix.unitaryGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`).
- Cross-roadmap citations resolved: 6 (table above).
- Placement of the addition: after RG2.0a.3, before the layer's Examples, as a `###` heading with the next id; no record line; the three list lines (Dependencies, Downstream consumers, References) name only what the unit uses and who uses it.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and no error; the file is unchanged since the previous review.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark.
- Pull request text: the description names §RG2.0a.4 among the new units, which matches this head; its count of new units changes by one with the repair of R01.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroupsPartIII, ReductiveGroups; nothing shared with those three. Shared with HermitianFormsAndLattices (on `main`): Hermitian modules over a quadratic étale algebra, Witt's theorem and the unitary group scheme, owner HermitianFormsAndLattices (R01). The three ids that two open pull requests both add (in AlgebraicModuliForArithmeticGeometry, AutomorphicLFunctionsAndLocalFactors and SmoothRepresentationsOfLocalGroups) are not cited by this roadmap.

Source independence: 2 passages compared with 1 source (changed passages only: the two statements of RG2.0a.4 against [GGP] §2), none shared; largest share of the change's locators [GGP], 2 of 2; contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.10 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- The later part of the pull request's description was not available in full, so its table row for this roadmap was not read again.

## Source issues

- none

## For the human reviewers

- none
