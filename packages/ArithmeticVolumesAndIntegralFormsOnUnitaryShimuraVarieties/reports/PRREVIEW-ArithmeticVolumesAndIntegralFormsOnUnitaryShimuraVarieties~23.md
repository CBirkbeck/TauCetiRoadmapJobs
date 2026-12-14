# Review of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one change narrows a citation in the *Needs:* of 8.19b from EllipticCohomology Layer 1 to EllipticCohomology §1.4; that section exists at this head (this pull request's sectioning of EllipticCohomology defines it) and states the ring of integral algebraic modular forms `ℤ[c₄, c₆, Δ]/(c₄³ − c₆² − 1728Δ)`, from which `f = Δ^w P(j)` follows. The folder is unchanged since the previous review, which had no finding. There is no finding now either: accepted, with one small correction carried over (the supplier contract for EllipticCohomology still names the whole of Layer 1) and one question for the author; nothing is left for the human reviewers.

## C01 — The supplier contract for EllipticCohomology still names Layer 1 for the object the changed *Needs:* line now cites as §1.4

A reader deciding which part of EllipticCohomology this roadmap waits for gets two answers. The *Needs:* of 8.19b (line 2381) now says "the integral algebraic case is EllipticCohomology §1.4", while the entry under "From TauCetiRoadmap.EllipticCohomology" (line 2672) still reads "Layer 1 (Deligne's computation of the ring of integral algebraic modular forms of level one, …). Used in 8.19b." Its parenthesis describes exactly §1.4 ("Integral algebraic modular forms": the ring, with weights 4, 6, 12); Layer 1 at this head also holds §1.5 (the Tate curve and formal deformations), which 8.19b does not use. The description says citations naming a single section's object now name that section, and this entry names one. Writing "§1.4" for "Layer 1" in that entry would settle it, or "§§1.4, 1.6" if the question below is answered that way. (Raised in the previous review; the entry is unchanged.)

## Questions for the author

- 8.19b step (5) applies "modular forms of level one with coefficients in a ring" to analytic functions on `ℍ` whose `q`-expansions have coefficients in a subring `R ⊂ ℂ`. §1.4 states the algebraic ring; the passage from analytic forms with integral `q`-expansions to it is §1.6 ("Comparison with analytic modular forms", through the Tate `q`-expansions, including the integral lattice), which the earlier citation of Layer 1 reached. Is the integrality of `P_k` meant to come through §§1.4 and 1.6, or straight from the field case (ImaginaryQuadraticClassNumber §3.1) by the triangular argument `Δ^m j^k = q^{m−k}(1 + O(q))`? The second works (weight 12: `f = a + bq + …` gives `f = Δ(a·j + (b − 720a))`), but the route does not say which is meant, so the citation cannot be settled from the text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 8.19b *Needs:* "the integral algebraic case is EllipticCohomology §1.4" | weight 12 | §1.4 ring, weight 12: `c₄³, c₆², Δ` mod relation = `{c₄³, Δ}` = `Δ·{j, 1}`, rank 2 = dim `M₁₂` | `Δ·P(j)`, `deg P ≤ 1` | C01 (contract only) |
| same | weight `12m` | `4a + 6b + 12c = 12m` forces `b` even, `3 ∣ a`; `c₆² = c₄³ − 1728Δ` reduces monomials to `j^{a′}Δ^m` | `Δ^m·ℤ[j]_{≤m}`, as the README says | none |
| same | weight 24; weight 4 | weight 24: `Δ²{j², j, 1}`, rank 3 = dim `M₂₄`; weight 4: `c₄` is not `Δ^wP(j)`, README uses only weights `12kw` | consistent | none |
| §1.4/§1.6 convention (`c₆` sign) through `j` | first coefficients | `c₄ = 1 + 240q`, `c₆ = −1 + 504q`: `c₄³ − c₆² = 1728q + O(q²)`; `1728Δ = 1728q + …` | consistent with `j = c₄³/Δ` | none |
| 8.19b (5): `P_k ∈ R[X]` for coefficients in `R ⊂ ℂ` | weight 12, `f = a + bq + …` | `Δj = c₄³ = 1 + 720q + …`, `Δ = q − 24q² + …`: `f = Δ(a·j + (b − 720a))`, both in `R` | true without §1.6; see the question | none |
| 8.19b locator: Damerell 1970, §2, Theorem 1, p. 290 | text read | Source: §2 opens p. 289; Theorem 1 under running head 290: `n − s₀ ∈ ℤ`, `0 < s₀ ≤ n`, `g₂, g₃` algebraic ⇒ normalised value algebraic. README: same | locator and statement right | none |
| Headline 8.5, `chowlaSelberg_classMean` (unchanged) | `D = 3, 4`; `D > 4` | `w(ℚ(√−3)) = 6`, `w(ℚ(i)) = 4`; hypothesis `4 < D` keeps `w = 2` | hypothesis needed and present | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.19b | EllipticCohomology §1.4 | yes, `### 1.4 Integral algebraic modular forms (E1.4)`, at this head | yes: `ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ)`, weights 4, 6, 12 | changed item; contract C01 |
| 8.19b | ImaginaryQuadraticClassNumber §3.1 | yes | yes: `q`-expansion principle for coefficient subfields | untouched |
| 8.19b | ModularCurvesPartII §5.6 | yes | yes: the modular polynomial, integral and monic | untouched |
| 8.19b | ModularCurvesPartII §1.4a | yes | yes: quasi-periods and Legendre's relation | untouched |
| 8.19b | ModularForms §10D | yes | yes: complex Tate curve, division values | untouched |
| 8.19b | IntegralIwasawaTheory §6.0 | yes | yes: Siegel–Klingen rationality | untouched |
| 8.19b | LFunctions Layers 2, 5, 6 | yes | headings match; as accepted on `main` | untouched |

- Previous review (of this pull request, same folder text): no finding; its small correction C01 is not repaired (line 2672 unchanged) and is carried over; its question stands.
- Record: README at `66d1f26` against this head: no layer, heading, statement or Lean declaration removed or renumbered; the family's index files are unchanged; nothing changes outside `TauCetiRoadmap/` roadmap READMEs.
- Seeded sample: of its fifteen targets only 8.19b falls in the change (its *Needs:* line); its Damerell locator was read in the cached text (Damerell1970 lines 99–118). The other fourteen are untouched and unaffected.
- Supplier sections opened: EllipticCohomology §§1.4 and 1.6 at this head (§1.4 still states the ring after this head's later edits to that README); on `main` Layer 1 has no numbered sections, so §1.4 is this pull request's own.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): only the `sorry` warning at line 68; the elaborated types of `logPeriod` and `chowlaSelberg_classMean` agree with README 8.5, no binder lost.
- Description: "against `main` it changes 87 READMEs" matches the change (87 files, all READMEs, this folder's among them). Its rule on narrowing citations holds for the changed *Needs:* item, not for the contract entry (C01).

Overlap check: read HeightsForLogSingularMetrics, GluedTargetAndDivisionInequality and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (on `main`); none mentions EllipticCohomology or the ring of integral modular forms, and the change adds no object; nothing shared. The other open pull request that changes this family conflicts with this one only in BaseChangeAndGaloisRepresentationsForUnitaryGroups, outside this folder.

Source independence: changed passages only; 1 passage (the changed *Needs:* item) compared with 2 texts (EllipticCohomology §1.4, Damerell 1970 §2), none shared beyond the name of the ring; largest share [FormalProof]; arrangement not compared, the change adds, removes or reorders no layer.

Research link: 8.5 is the Chowla–Selberg formula (Chowla–Selberg 1967) read as a Faltings height; 8.14–8.19 bring Bost's slope method and arithmetic Hilbert–Samuel to unitary Shimura varieties; 8.19b–8.19d rest on Damerell's algebraicity of CM `L`-values (1970). Rests on the README's References.

## Not verifiable

- none for the changed passage.

## Source issues

- none

## For the human reviewers

- none
