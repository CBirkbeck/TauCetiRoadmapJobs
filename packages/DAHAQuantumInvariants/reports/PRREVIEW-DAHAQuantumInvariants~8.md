# Review of DAHAQuantumInvariants (pull request #4845 at 5d6e19d)

**Verdict:** accepted

**Summary.** Accepted: the format note of the previous review is repaired and the repair is arithmetically right. In 2.3, `T_Jimbo` is now the native generator at `q=√Q_T=Q^(−1/2)` with eigenvalues `Q^(−1/2)` and `−Q^(1/2)`, and the scaled generator `√Q_T T_Jimbo` is correctly given the eigenvalues `Q_T` and `−1`; both agree with TypeAHeckeAlgebras §§3.10, 3.11 and 4.7 on main. There are no findings, no small corrections and no format notes; two points are left for a human.

## Previous findings

- The previous report had no finding (R) and no small correction.
- N01 — repaired: "where `T_Jimbo` is the native generator at `q=√Q_T`, with eigenvalues `q` and `−q⁻¹`, namely `Q^(−1/2)` and `−Q^(1/2)`. The scaled checked-R generator `√Q_T T_Jimbo` instead has eigenvalues `Q_T` and `−1`."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3: `T_Jimbo` native at `q=√Q_T`, eigenvalues `q`, `−q⁻¹` = `Q^(−1/2)`, `−Q^(1/2)` | general `Q>0`; `Q=4`; supplier block of §3.11 | `Q_T=Q⁻¹` gives `q=Q^(−1/2)`, `−q⁻¹=−Q^(1/2)`; `Q=4`: `1/2`, `−2`. Native block `[[0,1],[1,q−q⁻¹]]`: trace `q−q⁻¹`, det `−1` | true | none |
| 2.3: `√Q_T T_Jimbo` has eigenvalues `Q_T`, `−1` | general; `Q=4`; supplier `gᵢ=qTᵢ` | `q·q=Q_T`, `q·(−q⁻¹)=−1`; `Q=4`: `1/4`, `−1`. Supplier block `[[Q−1,−√Q],[−√Q,0]]`: trace `Q−1`, det `−Q` | true | none |
| 2.3: `(F⊗F)∘(ι(s)c_gen)=T_Jimbo∘(F⊗F)` at the native level | eigenvalues, general `N`; control at the scaled level | left: `ι(s)·(q^(1−1/N), −q^(−1−1/N))` = `q`, `−q⁻¹`; right native: `q`, `−q⁻¹`; scaled right: `Q_T`, `−1`, off by `√Q_T` | true as now stated | none |
| 2.3: "normalized Hecke generator = `z^(1/N)` × checked braiding" (next sentence, depends on the change) | `s=z^(1/N)` | eigenvalues `z`, `−z⁻¹`; under `ι`: `Q^(−1/2)`, `−Q^(1/2)`, the native values above | consistent | none |

The rows for the statements this change does not touch stand as in the previous review, of `97bb31d`.

- Source locators checked against the text: none new; the change adds no locator and alters none, and no sampled target's locators fall in the changed passage.
- Library declarations opened at the pin: none new; the change names no library declaration.
- Cross-roadmap citations resolved: TypeAHeckeAlgebras Conventions 4 (`Tᵢ = q eᵢ − q⁻¹(1 − eᵢ)`), §3.10 (checked-R block, eigenvalues `Q`, `−1`), §3.11 (block of `q · jimboGenerator`), §4.7 (Drinfeld–Jimbo algebra at `√Q`, scaling `gᵢ = √Q Tᵢ`), all on main.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; the file is unchanged since the previous review, so the signatures and the one-tactic probe stand. No change outside the folder.
- Pull-request text: the description's account of this revision (README only; `T_Jimbo` native at `q=√Q_T` with eigenvalues `Q^(−1/2)`, `−Q^(1/2)`; scaled generator with `Q_T`, `−1`; embedding, isomorphism, `Q_T=Q⁻¹` and basis order retained; `Suggested.lean` and metadata unchanged) agrees with this head; no sentence contradicted.
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, TypeAHeckeAlgebras, GeometricTopology, DiagrammaticCoherence; the principal evaluation and Hall norm are DoubleAffineHeckeAlgebras §3.2 (cited); the Hecke algebra, characters and Jimbo action are TypeAHeckeAlgebras §§1.2, 1.7, 2.4 (cited); the real-parameter commutant equality is TypeAHeckeAlgebras §4.7 (cited); the generic-parameter bridge and its comparison with the §4.7 fibre are stated nowhere else (owner: this roadmap). The change moves no ownership.
- Source independence: changed passages only; 1 passage compared (the braiding sentences of 2.3); it states a computed parameter dictionary between roadmap sections and takes no wording from a source, none shared; largest share Gorsky–Neguț, about 20 of about 100 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.
- Research link: The headlines are Cherednik's DAHA–Jones construction (2011, 2014), its stabilization and tableau formula by Gorsky–Neguț (2013), the skein and cabling comparisons of Morton–Samuelson (2014) and Samuelson (2014), and the Lin–Zheng torus formula (2006); rests on the README's references and the texts read.

## Not verifiable

- The description's external arithmetic record ("69-check finite arithmetic report") and its supplier check at another commit refer to records outside the repository.
- No source text was reopened in this round: the change adds no locator.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/DAHAQuantumInvariants/README.md` line 567 credits "Original drafting assistance: **sol 6.1**" beside a person. Whether that credit stays in the folder is yours to decide.
- **Scope.** Headline 4 and §3.2 depart from the printed Theorem 1.1 of Gorsky–Neguț (factor `(1−u/χ_i)` for `(1−uχ_i)`); the support is the unknot and symmetry computations, no published correction was found. The README states the DAHA comparison as its own proof obligation.
