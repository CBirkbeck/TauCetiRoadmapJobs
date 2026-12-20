# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7280 at 4cd81a7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `7bd4391`. The folder is unchanged since the head the previous review read, and so are the two roadmap folders its changed lines cite; I checked again, at this head, the new citation of Tau Ceti's Riemann–Hurwitz count in 4.1 and in the Tau Ceti contract, the narrowed FatouComponentsOfRationalMaps §0.1 contract, the rewritten `Suggested.lean` docstring against README 3.2, and the `d − 1` critical points of 4.1 against Douady–Hubbard, and found no error. The previous review had no finding; its one small correction, on untouched text, stands (C01), and it does not block. Nothing is left for a human except that McMullen's course notes could not be read.

## C01 — Untouched text: `Suggested.lean`, Layer 3 — the holomorphy of `t ↦ f_{tμ}` (README 3.2) can be stated at the pins and is absent

The rewritten docstring sentence (lines 31–33) says this clause is "specified in `README.md` only, through polynomials `P_t`, `Q_t` whose coefficients are holomorphic in `t`". That is true of the file, and it replaces a claim that the clause was not statable. But README 3.2 phrases holomorphy through coefficient functions, so no manifold of rational maps is needed, and the clause is half of the first headline of the Summary; a statable headline is stated.

The statement below, appended to a copy of the file at this head, elaborates with `sorry` as the only warning. It uses only the carriers of `hasDerivAt_deformation`; coprimality and exact degree `d` of `P_t`, `Q_t` would be added as README 3.2 has them.

```lean
theorem exists_holomorphic_coeff_deformation {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C)
    (hinv : pullbackCoefficient (fun z => P.eval z / Q.eval z) μ =ᵐ[volume] μ) {D : Set ℂ}
    {φ : ℂ → ℂ → ℂ}
    (hφ : ∀ t ∈ D, IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1)
    {t₀ : ℂ} (hD : D ∈ 𝓝 t₀) :
    ∃ N ∈ 𝓝 t₀, ∃ p q : ℕ → ℂ → ℂ, (∀ i, DifferentiableOn ℂ (p i) N ∧ DifferentiableOn ℂ (q i) N) ∧
      ∀ t ∈ N, ∀ z : ℂ, Q.eval z ≠ 0 →
        (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), q i t * φ t z ^ i) ≠ 0 ∧
        φ t (P.eval z / Q.eval z) =
          (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), p i t * φ t z ^ i) /
            (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), q i t * φ t z ^ i)
```

The omission predates this change. A separate pull request would add the theorem and replace the docstring sentence by its name.

## Verified sound

Previous review (at `dea87c1`): no finding; C01 is not repaired and lies in untouched text, so it is carried above. The folder, FatouComponentsOfRationalMaps and ArithmeticDynamics do not differ between `dea87c1` and this head.

| statement | instances tried | README side | computed side | result | change |
|---|---|---|---|---|---|
| 4.1 route (changed): a degree-`d` Blaschke product has `2d − 2` critical points on the sphere, symmetric under `z ↦ 1/z̄`, `d − 1` in `𝔻` | `z^d`; `z`; `z(z − ½)/(1 − z/2)` | `2d − 2` in total, `d − 1` in `𝔻` | `z^d`: `0`, `∞` each of multiplicity `d − 1`; `z`: none, `0 = 2·1 − 2`; `d = 2`: `B′ ∝ z² − 4z + 1`, roots `2 ± √3`, product 1, one in `𝔻` | holds | none |
| Tau Ceti `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, as the contract describes it | `z²`; identity; `z^d` | ramification degree `2 deg − 2` for a finite holomorphic self-map of the sphere | pin: `(ramificationDegree f : ℤ) = 2 * degree f − 2` for `f : FiniteHolomorphicMap (OnePoint ℂ) (OnePoint ℂ)`; `2 = 4 − 2`; `0 = 2 − 2`; `2(d − 1)` | holds | none |
| FatouComponentsOfRationalMaps §0.1 contract (changed) | §0.1 bullets at this head | holomorphic sphere maps, formula for coprime `P`, `Q`, unique continuous extension | first three bullets state all three; the fourth states the count through the same Tau Ceti declaration | holds | none |
| `Suggested.lean` docstring on 3.2 (changed) | README 3.2, Holomorphy item | coefficients of `P_t`, `Q_t` holomorphic in `t` near each point of `D` | README 3.2 says this; the scratch statement of C01 elaborates, no error | true; statable | C01 |
| 4.1 (cited by the changed route): `g` has `d − 1` critical points in `U` | Douady–Hubbard §I.1, Example (4), p. 295; `z²` on `D(0, 2)` | `d − 1` with multiplicity | source: `d − 1` critical points counted with multiplicities; `z²`: one, at `0`, `= 2 − 1` | holds | none |
| 3.2 Derivative (`hasDerivAt_deformation`, named by the changed docstring) | `f = z²`, `μ = 0`; `μ = c z/z̄` | derivative `v_μ(f z₀) − f′(z₀) v_μ(z₀)` | `μ = 0`: `φ_t = id`, both sides 0; `μ = c z/z̄`: `f_{tμ} = f` (Check of 3.1), `v ∝ z log|z|²`, `δ_f v = z²·2log|z|² − 2z·z log|z|² = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ArithmeticDynamics §2.28b | yes (main) | yes | topological discs and quadratic-like maps, the case `d = 2` |
| 4.1 | FatouComponentsOfRationalMaps §0.1 | yes (this head) | yes | sphere map of coprime `P`, `Q`, of degree `max(deg P, deg Q)` |
| 4.1 | FatouComponentsOfRationalMaps §0.2 | yes (this head) | yes | proper holomorphic maps of domains and their degree |
| supplier contract | FatouComponentsOfRationalMaps §0.1 | yes (this head) | yes | the three items the contract now lists |

- Source locators checked against the text: 1 (Douady–Hubbard §I.1, Example (4), printed p. 295; DH85 line 217, running head at line 201).
- Library declarations opened at the pin: `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` in `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean` (the path the contract gives); `TauCeti.RiemannSurface.degree` in `RiemannSurface/Degree.lean`.
- Cross-roadmap citations of the changed lines resolved: 4 of 4.
- Record check against the merge base: no layer, heading, item or Lean declaration removed, renumbered or retitled.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else. No declaration changed and the file has no section `variable`, so no binder check or one-tactic probe was due.
- Pull request text: the row for this folder (0 blocking, 4 small) and "Lean files change in docstrings only, except four" agree with the head; this folder's Lean change is the docstring alone.
- `metadata.toml`: `math.DS`, `core = true`.

Overlap check: read FatouComponentsOfRationalMaps (§§0.1, 0.2 at this head) and ArithmeticDynamics (§2.28b), the two the change touches; PlanarQuasiconformalMaps is not cited by a changed line and was not read again; one shared object, the `2d − 2` count of critical points, owned by FatouComponentsOfRationalMaps §0.1 and realised in Tau Ceti; this roadmap cites the Tau Ceti declaration and owns none of it.

Source independence: changed passages only; 3 passages compared with 2 sources (Douady–Hubbard p. 295; the docstring of the cited Tau Ceti declaration), none shared beyond the formula `2 deg − 2`; largest share McMullen's course notes (9 locators in the layers by my count, Douady–Hubbard 7), not readable; contents not compared, no layer added, removed or reordered.

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985); Layer 4 the straightening theorem of Douady and Hubbard (1985), the basis of renormalization; §5.4 bounds Herman rings, a weak form of Shishikura (1987), Theorem 3. Rests on the README's sources and the Douady–Hubbard text read.

Scope: mainstream mathematics — the change adds no section, target or source. Sullivan, Ann. of Math. 122 (1985), and McMullen–Sullivan, Adv. Math. 135 (1998), confirmed through Crossref; Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), read on Numdam. No cited author is the pull request's author.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*, §5.10 (locator of 3.2, which the changed docstring names): not read this round; the previous round found no legal copy the sources service reads.
- McMullen–Sullivan, §6 (locator of 3.2): Adv. Math. (Elsevier), paywalled.

## Source issues

- none

## For the human reviewers

- Not tested: McMullen's course notes carry the largest share of the locators and have no legal copy that the sources service reads. The changed passages cite none of them.
