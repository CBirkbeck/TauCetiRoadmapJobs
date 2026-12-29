# Review of AbelianDualityAndLifting (pull request #9810 at 323d26a)
**Verdict:** needs changes

**Summary.** Needs changes: one finding. §1.1 (g) takes the group and module structure, functoriality and base change of tangent modules from SchemeAndStackFoundations §3.15, and this head no longer has that section: the pull request withdrew its addition to SchemeAndStackFoundations, while the README still cites it in eleven places, the *Needs:* line of §1.1 among them. The repair of the kernel clause of §1.1 (e) is correct, and the title and description agree with the head. One format note, not blocking; the two licence and source questions for a human stand.

## R01 (P1) — §1.1 (g) rests on SchemeAndStackFoundations §3.15, a section that exists neither on main nor in this pull request

An implementer of §1.1 (g) is sent to a section that is not there, and the schedule built from the *Needs:* lines has a need that nothing meets. The README cites §3.15 in the statement and route of (g) (lines 239, 250, 253: "By SchemeAndStackFoundations §3.15 it is a group under the group law of `G`, and an `R`-module …"), on the *Needs:* line of §1.1 (line 264), in the Layer 1 Dependencies (line 346), in the consumers' list (lines 890, 892), in the scope section (lines 1024, 1046) and in the supplier contracts (lines 1161, 1218). Layer 3 of SchemeAndStackFoundations ends at §3.8 on main; the head of this pull request no longer changes that folder (the commit that withdrew the addition says the statement is already owned by JetSchemesAndArcSpaces §5.2 and FunctorOfPoints §5.1), and no open pull request adds a §3.15 there. The description says as much: "a section that neither main nor this pull request has".

Both named owners are on main, and I read them against what (g) uses:

- FunctorOfPoints §5.1 states the addition through `A[ε₁, ε₂] → A[ε]` and the scalar action through `ε ↦ aε` on the tangent space of every locally representable functor, the differential `tangentMap` with its functoriality, and the linear identification with `Hom_A(Γ(Spec A, x^*Ω_(X/R)), A)` (`tangentSpaceEquivDifferentials`). With `X = G ×_S Spec R` and `x` its zero section this gives the `R`-module `Tan(G, s)` and, by base change of differentials, `Hom_R(s^*ω_G, R)`.
- JetSchemesAndArcSpaces §5.2, at `m = 0`, states that the kernel of `J_1 G → G` is commutative and is, as a group, the vector group `𝕍(ω_G)`, with points `Hom(e^*Ω_G ⊗ O_T, u·O_T)`, for every group scheme over every base; with §5.1 there (`(J_1 G)(T) ≅ G(T_1)` as groups) this is the clause that the group law of `G` is the addition on the kernel.
- Neither states that a ring map `R → R′` induces a semilinear map, that `Tan(f)` is `R`-linear for a homomorphism `f`, or that a Cartesian arrow induces an `R`-linear isomorphism.

The smallest repair: on each of the eleven lines replace the citation by `FunctorOfPoints §5.1` (module structure, differential, `Hom_R(s^*ω_G, R)`) and `JetSchemesAndArcSpaces §5.2` (the group law is the addition), add JetSchemesAndArcSpaces to the *Needs:* line of §1.1, to the Layer 1 Dependencies and to the supplier contracts, and move the three clauses of the last bullet into the "Prove:" list of (g), each with its one-line route (the structure maps are `F.map` of ring maps, so every natural transformation and every base change commutes with them). The description's sentence on §3.15 and its list of suppliers then change with it. Restoring the section in SchemeAndStackFoundations would also resolve the citation, but would state again what those two sections own.

## N01 — Two paths in the provenance section are not written as its own rule says

The provenance section says that paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD unless they begin with NumberTheory; lines 955–956 still write "PadicHeights/Gluing.lean" and "PadicHeights/IntegralFrame.lean", which lie under NumberTheory/Transcendence/PeriodRelations/PadicHeights. Writing them in full lets a reader find them.

## Previous findings

The review of `71c17c1` had no finding (no R-numbered point). Its other remarks at this head:

- C01 — repaired: the description now names the pull request that adds RankGapsOnThickCrosses as one that must merge first, with the section 0.35 "Frobenius on line bundles, thickenings and fibres"; that head has `### 0.35` under that title.
- C02 — repaired: "every dual pair is identified with the dual abelian scheme of AbelianSchemesAndArithmeticModuli"; "a theorem for the new §A1.10 appended to AbelianSchemesAndArithmeticModuli's `Suggested.lean`".
- C03 — repaired: "if `(f, g)` is an adjoint pair, `P` is biadditive and `j : H → E` is a kernel of `g`, then `(f × j)^*Q = 0`" (line 208).
- N01 — not repaired: lines 955–956 unchanged; repeated above.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 (e) kernel clause, as repaired | `P = 0`, `Q = pr₁^*O(0)`, `f = id`, `g = [2]` on `E`; `P = Q = pr₁^*O(0)`, `f = g = id`, `j : S → E`; Poincaré `P`, `g = [2]` | first is not adjoint (`0 ≠ pr₁^*O(0)`), so excluded; second adjoint, not biadditive: `(f × j)^*Q = O(0)`, degree 1; third: `(1 × [2]j)^*P = (1 × 0)^*P = 0` | true; both hypotheses needed | none |
| 1.1 (g) tangent modules | `𝔾_m` over `R`; `μ_p` over an `𝔽_p`-algebra; `GL_2` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`, `a·(1+bε) = 1+abε`; `(1+bε)^p = 1`; `(I+εM)(I+εN) = I+ε(M+N)`; agrees with `V_1(T) = 1 + uT ≅ T` of JetSchemesAndArcSpaces §5.2 | true; its cited owner is absent | R01 |

The rows for the untouched statements stand as in the previous review, of `71c17c1`.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | as before |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | as before |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | open head | yes | as before |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | as before |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes | as before |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | as before |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | as before |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual homomorphism, last clause of (e) |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | as before |
| 1.1 | JacobianChallenge §E.2 | main | yes | as before |
| 1.1 | JacobianChallenge §E.4 | main | yes | as before |
| 1.1 | FunctorOfPoints §4.4 | main | yes | as before |
| 1.1 | FunctorOfPoints §5.1 | main | yes | read again: module structure, `tangentMap`, `tangentSpaceEquivDifferentials` |
| 1.1 | SchemeAndStackFoundations §3.15 | nowhere (main, this branch, every open head) | no | R01 |

- Source locators checked: OAI26lib AbelianVarieties/PairAdj.lean, `PairAdj.killed` (first argument the adjoint pair), for the repaired clause; 1 locator, as cited.
- Sections opened: FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §§5.1–5.2 on main; SchemeAndStackFoundations Layers 0 and 3 on main (end at §0.32 and §3.8) and Layer 0 at the head of the pull request that adds RankGapsOnThickCrosses (§0.35 present).
- Description against the head: the five new sections of AbelianSchemesAndArithmeticModuli (§§A1.10, A2.11, A2.12, A3.14, A7.10), ShimuraCompactifications §6.19 and GroupSchemesOverABase §5.6 exist on the branch; one theorem is appended to each of the two suppliers' `Suggested.lean`; no folder outside the four named and the fingerprint record changes; no sentence contradicts the head.
- Automatic checks: the dependency check gives `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`; the section check gives `UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLifting/README.md:264: SchemeAndStackFoundations §3.15: not in the README` and `sections: 1 finding(s)`, which is real (R01).
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, `sorry` the only warning (8 theorems); the file is unchanged since `71c17c1`.
- `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, NeronModelsAndHeights, AbelianSchemesAndArithmeticModuli (main), ModularCurves as in the previous review; nothing new shared. AbelianSchemesAndArithmeticModuli §A2.12 is also added by the pull request that adds CrystalsAndSyntomicWindowsPartII: the second to merge renumbers its addition and its citations.
- Filed text: one paragraph compared (§1 (e), board issue 45396, kernel clause); departures: none (the clause now states the hypothesis the filed sentence leaves implicit, as the previous review's C03 asked). Filed Addition 8 (tangent modules, filed for SchemeAndStackFoundations §3.8) is carried by citation; R01 is about the citation's target.

Source independence: changed passages only; 1 passage compared with 1 source (OAI26lib, PairAdj.lean), none shared beyond the formula; largest share OAI26lib, 69 of 84 locators; no layer added, removed or reordered, so the arrangement was not compared again. SGA7VII could not be read.

Research link: §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension inputs of the route to the function-field Birch–Swinnerton-Dyer formula in OpenAI (2026), OAI26lib; OAI26TCD, Proposition 13.2 and the proof of Lemma 13.7, uses polarisations and the Poincaré biextension. Rests on the README's Summary and on source files read here.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal and fit tests: OAI26lib (unrefereed) carries the filed headlines (DualTheory, AVUpper/AVLower, FVAdjunction, VerschDegree, ExtensionCriteria, PairSpreadTheory, files read). Field: algebraic geometry. Authors: OpenAI, Grothendieck–Dieudonné; none match the pull request's author. Lowest rung: Tau Ceti's `AbelianScheme`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): recorded as uncertified, no legal text read; it is cited only for AbelianSchemesAndArithmeticModuli §A2.12.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0 (filed licence section). §§2.3 and 2.4 list their clauses in the field order of its classes `IsogenyTheory` and `DualTheory` (IsogenySpec.lean, DualSpec.lean), as filed; the References entry is the only attribution.
- SGA7VII could not be read legally; the definition of a biextension in AbelianSchemesAndArithmeticModuli §A2.12, which cites it, was not compared with its text.
