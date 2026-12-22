# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7280 at eae86af)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since the head the previous review read (`4cd81a7`), and the pinned libraries and the two roadmap folders its changed lines cite have not changed either. This round read the pull request's title and description against the folder's 19 changed lines and against the head, and found no sentence the head contradicts and no change of this folder that the text had to state and does not. No finding; one small correction, carried from the previous review and on untouched text (C01), which does not block. Nothing is left for a human except that McMullen's course notes could not be read.

## C01 — Untouched text: `Suggested.lean`, Layer 3 — the holomorphy of `t ↦ f_{tμ}` (README 3.2) can be stated at the pins and is absent

The module docstring (lines 31–33) says this clause is "specified in `README.md` only, through polynomials `P_t`, `Q_t` whose coefficients are holomorphic in `t`". That is true of the file. But README 3.2 phrases holomorphy through coefficient functions, so no manifold of rational maps is needed, and the clause is half of the first headline of the Summary; a statable headline is stated.

The statement below, appended to a copy of the file, elaborated at the previous head with `sorry` as the only warning; neither the file nor the pins have changed since. It uses only the carriers of `hasDerivAt_deformation`; coprimality and exact degree `d` of `P_t`, `Q_t` would be added as README 3.2 has them.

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

The omission predates this pull request. A separate pull request would add the theorem and replace the docstring sentence by its name.

## Previous findings

- none: the previous report (at `4cd81a7`) had no finding. Its one small correction, C01, is not repaired (the folder is unchanged) and is carried above as C01.

## Verified sound

The pull request's text, read against this folder's change and the head:

- Title, "Corrections to fifteen roadmaps whose review was unfinished when they merged": this folder is on `main` and is one of the fifteen rows of the table; its change is a revision of 19 lines (12 insertions, 7 deletions) with no heading, layer or Lean declaration removed, added or renamed.
- Table row "`QuasiconformalDeformationsOfRationalMaps` | #7223 | repaired after review, not re-reviewed | 0 | 4": no blocking correction is claimed, and the folder's change is of that kind (a route citation and its *Needs:* item, one Tau Ceti contract line, one narrowed FatouComponentsOfRationalMaps contract line, one docstring sentence).
- "applies the corrections … (in 22 files)": the diff against `main` has 22 files under `TauCetiRoadmap/` and the fingerprint record, 23 in all.
- "Lean files change in docstrings only, except five": six `Suggested.lean` files change; the five named (LocallyNilpotentDerivationsAndExponentialMaps, ThompsonGroupF, MeasurableCardinalsAndUltrapowers, DegreeTheory, QuasiregularMaps) change declarations; this folder's file changes three lines of its module docstring and no declaration.
- "No section id and no `*Needs:*` id is renumbered" and the section-check sentence: for this folder, no id changes; the *Needs:* line of 4.1 gains one Tau Ceti declaration and keeps `ArithmeticDynamics §2.28b; FatouComponentsOfRationalMaps §§0.1, 0.2`; the section check reports 0 findings.
- Nothing of step 8's list is left unstated for this folder: no section removed or renumbered, no headline or declaration removed, no roadmap supplier added or dropped (FatouComponentsOfRationalMaps §0.1 stays a supplier of 4.1 for the sphere map of coprime `P`, `Q`).

| statement | instances tried | README side | computed side | result | change |
|---|---|---|---|---|---|
| 4.1 route (cited by the changed text of the pull request): a degree-`d` Blaschke product has `2d − 2` critical points, `d − 1` in `𝔻` | `z^d`; `z`; `z(z − ½)/(1 − z/2)` | `2d − 2` in total, symmetric under `z ↦ 1/z̄`, `d − 1` in `𝔻` | `z^d`: `0`, `∞` each of multiplicity `d − 1`; `z`: none, `0 = 2·1 − 2`; `d = 2`: `B′ ∝ z² − 4z + 1`, roots `2 ± √3`, one in `𝔻` | holds | none |
| Tau Ceti `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, as the contract line describes it | `z²`; identity | ramification degree `2 deg − 2` for a finite holomorphic self-map of the sphere | pin: `(ramificationDegree f : ℤ) = 2 * degree f - 2`, `f : FiniteHolomorphicMap (OnePoint ℂ) (OnePoint ℂ)`; `2 = 2·2 − 2`; `0 = 2·1 − 2` | holds | none |

The rows for the other statements stand as in the previous review, of `4cd81a7`: the diff since changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ArithmeticDynamics §2.28b | yes (main) | yes | unchanged since `4cd81a7` |
| 4.1 | FatouComponentsOfRationalMaps §0.1 | yes (this head) | yes | sphere map of coprime `P`, `Q`; folder unchanged since `4cd81a7` |
| 4.1 | FatouComponentsOfRationalMaps §0.2 | yes (this head) | yes | proper holomorphic maps of domains and their degree |

- Source locators checked against the text: 0 this round (the folder is unchanged; the previous round's stand).
- Library declarations opened at the pin: 1, `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` in `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`; the pins do not differ between `4cd81a7` and this head.
- Cross-roadmap citations of the lines the pull request changes resolved: 3 of 3; FatouComponentsOfRationalMaps and PlanarQuasiconformalMaps do not differ between `4cd81a7` and this head.
- Record check against the merge base (`7bd4391`): no layer, heading, item or Lean declaration removed, renumbered or retitled.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 80 roadmaps, 292 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else. No declaration changed, so no binder check or one-tactic probe was due.
- Fingerprint record: units 4.1 and 0.1 of this folder are recorded as strengthened and read so by the check; neither is called editorial. `metadata.toml`: `math.DS`, `core = true`.
- Filed text: none found.

Overlap check: read FatouComponentsOfRationalMaps (§§0.1, 0.2 at this head) and ArithmeticDynamics (§2.28b), the two the pull request's change touches; PlanarQuasiconformalMaps is not cited by a changed line and was not read again; one shared object, the `2d − 2` count of critical points, owned by FatouComponentsOfRationalMaps §0.1 and realised in Tau Ceti; this roadmap cites the Tau Ceti declaration and owns none of it.

Source independence: changed passages only; the diff since `4cd81a7` is empty, so 0 passages compared this round; largest share McMullen's course notes (9 locators in the layers, Douady–Hubbard 7), not readable; contents not compared, no layer added, removed or reordered.

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985); Layer 4 the straightening theorem of Douady and Hubbard (1985), the basis of renormalization; §5.4 bounds Herman rings, a weak form of Shishikura (1987), Theorem 3. Rests on the README's sources and the Douady–Hubbard text read.

Scope: mainstream mathematics — the change adds no section, target or source. Sullivan, Ann. of Math. 122 (1985), and McMullen–Sullivan, Adv. Math. 135 (1998), confirmed through Crossref; Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), read on Numdam. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*, §5.10 (locator of 3.2): no legal copy that the sources service reads; not read this round.
- McMullen–Sullivan, §6 (locator of 3.2): Adv. Math. (Elsevier), paywalled.

## Source issues

- none

## For the human reviewers

- Not tested: McMullen's course notes carry the largest share of the locators and have no legal copy that the sources service reads. The passages this pull request changes cite none of them.
