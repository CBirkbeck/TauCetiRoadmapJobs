# Review of PotentialModularityAndCompatibleSystems (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The change makes twelve citations of AutomorphicGaloisRepresentationsPartII on eleven lines point at sections instead of layers (§AG2.P.4, §AG2.6.1, §AG2.0.4, §AG2.6.3, §AG2.6.10, §AG2.0.3). Each one resolves on `main` to the section whose title it quotes, and that section states what the citing section uses. There is no finding. There is one small correction: three citations of §AG2.P.4 are still layer citations, although the description says such citations were converted. There is also one format note and one question about how §8.4 uses §AG2.6.10. None of these blocks. Nothing is left for a human to decide.

## C01 — Three citations of the single section §AG2.P.4 are still layer citations, although the description says such citations now name the section

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this README, three citations name the title or an object of §AG2.P.4 and still cite Layer AG2.P:

- the §1.2 prose (line 66), "the shared all-place predicate `Strict` from AutomorphicGaloisRepresentationsPartII AG2.P";
- the §1.4 *Needs:* (line 127), "AutomorphicGaloisRepresentationsPartII AG2.P (weak and strict transport)";
- the owner table in Scope and ownership (line 1916), "AutomorphicGaloisRepresentationsPartII AG2.P, “Arbitrary-rank compatible data and operations”".

On `main`, `Strict` and the preservation of Weak and Strict under the raw operations are stated only in §AG2.P.4. The other sections of that layer (§§AG2.P.1–P.3 and P.5) cover monodromy, periods, the trace adapter and independent members. The layer citations still resolve, so nothing breaks. However, §§1.1 and 1.2 now cite §AG2.P.4 for the same objects, so the README cites them in two ways. The fix would be to write §AG2.P.4 at these three places as well. Alternatively, the description could say that some citations of a single section stay layer citations.

## N01 — The §1.3 *Needs:* line (line 104) has a full stop before its last item, "PadicHodgeTheory Layer 3. AutomorphicGaloisRepresentationsPartII §AG2.6.1, …", where every other item ends with a semicolon.

## Questions for the author

- After this change, the §8.4 *Needs:* (line 1427) points at §AG2.6.10, and §AG2.6.10 assumes `ExtremelyRegularIrreducibility n`. §AG2.6.6 treats that as a hypothesis, not as a target. Which clause of §8.4 uses the full comparison at `l`, with monodromy?
  - Clauses (1)–(4) state only two things at `l`. One is de Rham and crystalline restrictions, which §AG2.6.3 gives without that hypothesis. The other is the ordinary flag of (3), which the route takes from Geraghty, Corollary 3.1.4.
  - If no clause uses §AG2.6.10, the entry could be removed.
  - If (3) uses it at classical points, the rank-two case of the hypothesis is ClassicalSerreModularity `R33.1/rank-two-unitary-irreducibility`. Citing that target would keep §8.4 unconditional.
  - I could not decide this because Geraghty's paper is not among the texts I could read, so I could not see which comparison his Corollary 3.1.4 uses.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 ← §AG2.P.4 `Weak` (changed citation) | geometric cyclotomic family over ℚ; a Taylor family with a non-de Rham exceptional member | AG2.P.4 Check `P_v=X−q_v⁻¹`, label −1; §1.1 Check `Q_p=X−p⁻¹`, `H={−1}`; non-de Rham member fails Weak's de Rham clause | agree; §1.1's extra hypothesis is exactly that clause | none |
| §1.2 ← §AG2.P.4 `Strict` (changed citation) | rank-two Steinberg parameter at a multiplicative prime | deleting `N` keeps the Frobenius polynomial; AG2.P.4 Strict keeps `N`; KW strictness compares WD at every `q` | agree | none |
| §1.3 ← §AG2.6.1 (changed citation) | rank two `H={0,3}` vs `{1,2}`; `H={0,2}` vs `{1,1}`; Weak with exceptional set S | sums 3=3, 2=2: ExtremelyWeak cannot separate them, Weak does; primes below S are finitely many, density 0, so Weak ⇒ VeryWeak | agree with §1.3 and its Checks | none |
| §1.9 ← §AG2.0.4 (changed citation) | `χ=‖·‖` over ℚ; `χ=1` | `‖x‖=x` on `ℝ_{>0}` so `a=−1`, `HT={−1}`; `χ_p(p)=p⁻¹`, `Q_p=X−p⁻¹`; `|χ|=‖·‖^1` gives wt −2; `χ=1`: `X−1`, `H={0}` | agree with §1.9's Checks | none |
| §4.6 ← §AG2.0.4 (changed citation) | Hecke character ψ of `y²=x³−x` over ℚ(i) | `a_τ+a_{τc}=1=wt`, `|ψ(ϖ_v)|=Nv^{1/2}`; AG2.0.4 holds for any number field and prime `l` | covers the ℘-adic character used | none |
| §8.4 ← §AG2.6.3 (changed citation) | `n=2`, weight `(0,0)`, `π_v` spherical at `v|l` | `HT_τ={a_1+1,a_2}={1,0}`, crystalline; §8.4(1) asks de Rham, crystalline at unramified `π_v` | covered, unconditionally | none |
| §8.4 ← §AG2.6.10 (changed citation) | `n=2` | AG2.6.10 assumes `ExtremelyRegularIrreducibility 2`; no clause (1)–(4) states a WD comparison at `l`; CSM `R33.1/rank-two-unitary-irreducibility` discharges rank two | no stated clause inherits the hypothesis | question |
| §8.6 ← §AG2.0.3 (changed citation) | imaginary CM base change of a weight-two Hilbert form, `n=2` | `w=1`, `χ=‖·‖_{F⁺}^{−1}`: `χ_v(−1)=+1≠(−1)^{3}`; `χδ` gives −1, totally odd; `H_τ={0,1}`, `H_{τc}=1−H_τ` | consistent with §8.6(2)'s symmetry | none |
| §1.2 prose, §1.4 *Needs:*, owner table ← Layer AG2.P (C01) | which section of AG2.P holds `Strict` and weak/strict transport | P.1 monodromy, P.2 periods, P.3 adapter, P.5 independent members; only P.4 defines Strict and proves transport | single section; layer citation still resolves | C01 |
| §2.5a Lean headline (unchanged) | ℚ: `w=∞`, `S={3}`, `U=1+3ℤ₃`, `T=∅`; `w=2`, `S=∅`, `T={∞}`, `V=(1/4,3/4)`; negative: `w` not exempted | `x=1`; `x=1/2`, integral at odd primes; ℤ discrete in ℝ, so no integral `x` in `(1/4,3/4)` | true as stated; exempting `w` is needed | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: `AutomorphicSystemData` | unchanged item |
| §1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: defines `Weak` | changed: layer → section |
| §1.1 | AutomorphicGaloisRepresentations §7.1 | yes | yes: carrier and operations | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§1.1, 1.2 | yes | yes: continuous representations, coefficient extension, twists | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§1.7–1.9 | yes | yes: semisimplification, Brauer–Nesbitt, reduction | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§5.3, 5.4 | yes | yes: recognition on a dense set, rank two | unchanged |
| §1.1 | PadicHodgeTheory Layer 3 | yes | yes: period functors | unchanged |
| §1.1 | PadicHodgeTheory §§5.3–5.4 | yes | yes: pst periods, normalizations | unchanged |
| §1.2 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: defines `Strict` (WD at every finite v, with N) | changed |
| §1.2 | AutomorphicGaloisRepresentations §7.1 | yes | yes: almost-strict predicate | unchanged |
| §1.2 | PadicHodgeTheory §§5.3–5.4 | yes | yes | unchanged |
| §1.2 | ArithmeticGaloisRepresentations Layer 2 | yes | yes: WD representations | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§1.7–1.9 | yes | yes | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§5.3, 5.4 | yes | yes | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§1.1, 1.2 | yes | yes | unchanged |
| §1.3 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | unchanged |
| §1.3 | PadicHodgeTheory Layer 3 | yes | yes: Hodge–Tate labels | unchanged |
| §1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.1 | yes | yes: `VeryWeak`, `ExtremelyWeak`, the implications | changed |
| §1.9 | GlobalNumberFields Layers 9–10 | yes (Completed) | yes: Hecke characters, infinity types | unchanged |
| §1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: `r_{l,ι}(χ)`, its HT and wt; the three names are its API | changed |
| §1.9 | AutomorphicGaloisRepresentations §3.13 | yes | yes: geometric characters as avatars | unchanged |
| §1.9 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | unchanged |
| §1.9 | ClassFieldTheory Layers 5, 7–12 | yes | yes: local and global Artin maps | unchanged |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §§R17.4.2–R17.4.9 | yes | yes: prime-cyclic base change | unchanged |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.10 | yes | yes: tower descent | unchanged |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R17.6.19 | yes | yes: transfer for potential modularity | unchanged |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes | yes: quadratic automorphic induction | unchanged |
| §4.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: ℘-adic character of a Hecke character | changed |
| §4.6 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes | yes: Néron–Ogg–Shafarevich | unchanged |
| §4.6 | NeronModelsAndSemistableAbelianVarieties §5.3 | yes | yes: comparison at the residue prime | unchanged |
| §4.6 | ArithmeticGaloisRepresentations Layer 6 | yes | yes: Tate modules | unchanged |
| §4.6 | PadicHodgeTheory Layers 3–5 | yes | yes | unchanged |
| §4.6 | ComplexComparisonPartII §§C5.1, C5.3 | yes | yes: Betti–de Rham, Hodge theory | unchanged |
| §4.6 | ArithmeticGaloisRepresentations §5.3 | yes | yes | unchanged |
| §4.6 | AutomorphicGaloisRepresentations §7.3 | yes | yes: eigenform family | unchanged |
| §8.4 | ClassicalSerreModularity `R33.1/global-arithmetic-action` | yes (Layer R33.1 on main; §R33.1.2 at this head) | yes: finite-level Hecke-valued representation | unchanged |
| §8.4 | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes | yes: unitary base change and descent | unchanged |
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham, HT, crystalline at spherical `π_v` | changed |
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | states more than used; assumes `ExtremelyRegularIrreducibility n` | changed; question |
| §8.4 | AutomorphicGaloisRepresentationsPartII Layer AG2.7 | yes | yes: residual representations, Hecke ideals | unchanged |
| §8.4 | ArithmeticGaloisRepresentations §7.4 | yes | yes: polarized, `𝒢_n` | unchanged |
| §8.4 | ArithmeticGaloisRepresentations §5.10 | yes | yes: Carayol's lemma | unchanged |
| §8.4 | IntegralHeckeAndGaloisDeterminants §§0.5, 1.3 | yes | yes | unchanged |
| §8.4 | LocalGaloisDeformationRings §1.9 | yes | yes: ordinary flag scheme | unchanged |
| §8.6 | GL2AutomorphicRepresentationsAndTransfer §§R17.4.2–R17.4.9 | yes | yes | unchanged |
| §8.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.10 | yes | yes | unchanged |
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | yes: polarized pairs, multiplier, total oddness | changed |
| §8.6 | OrdinaryAutomorphicFormsAndModularityLifting §2.1 | yes | yes | unchanged |
| §8.6 | GlobalGaloisDeformations §4.2 | yes | yes: finiteness of restriction maps | unchanged |
| §8.6 | GlobalGaloisDeformations §8.2 | yes | yes: polarized problems | unchanged |
| §8.6 | LocalGaloisDeformationRings §3.13 | yes | yes: semistable-ordinary quotients | unchanged |
| Layer 1 scope paragraph | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: Weak, Strict | changed |
| From AutomorphicGaloisRepresentationsPartII contract | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: Weak, Strict, preservation | changed |

- Previous review (of `62af310`, on the pull request that added the roadmap): it left no open finding. Its R01–R03 were repaired there, and that text (the Layer 2 introduction, §§2.3, 2.6, 2.7) is unchanged here.
- Six cited sections of AutomorphicGaloisRepresentationsPartII were read in full on `main`, and its README there is identical to the one at this head. The unchanged supplier items in the table were checked by heading. No supplier heading cited here is removed by this pull request's changes to AutomorphicGaloisRepresentations, ClassicalSerreModularity, ReductiveGroups or PotentialAutomorphyInfrastructure.
- Seeded sample: none of the fifteen targets (1.14, 1.20, 2.1, 2.5a, 2.10, 2.15, 2.18, 2.19, 4.4, 4.7, 4.13, 10.3, 10.6, 10.10, 13.3) lies in a changed passage. §4.4 is cited by §4.6's unchanged item. No source locator changed, and the README flags no locator as unverified.
- Dependency check: `depcheck: 35 roadmaps, 177 edges, 0 problem(s)`. There is no UPWARD or CYCLE line, and every changed citation names a roadmap on `main`.
- Gate: the worker's run passes every check. My own run passes every check except one: it reports the other 86 folders of this pull request as changes outside the folder, because that run is not told they belong to the pull request. Nothing changes outside `TauCetiRoadmap/`. `Suggested.lean` is unchanged.
- Elaboration: I ran `lake env lean` on a scratch copy with `#check @additiveStrongApproximationAwayFromPlace`. `sorry` is the only warning, and the elaborated type keeps `[Field K] [NumberField K]` and every hypothesis in README §2.5a. One-tactic probes (`simp`, `rfl`, `infer_instance`, `exact ⟨0, by simp⟩`) all fail. The pin has no number-field form of the statement: Mathlib `denseRange_algebraMap` (`RingTheory/DedekindDomain/AdicValuation/Completion.lean`) covers only one place, and GlobalNumberFields Layer 6's finite-adele density is not declared at the pin.
- Other open pull requests: only one other open pull request, #5417, changes this README. It edits lines 1197, 1646, 1736, 1825 and 1873 and none of the eleven lines changed here, and the two merge cleanly. The resolver's leads were checked and are not defects: `AlgebraicModularFormsAndSerreWeights R15.4` is Layer 4 by that README's mapping line, and `AlgHeckeChar.galoisChar` and `hodgeTate_galoisChar` are the API names of §AG2.0.4 in the supplier's README.
- Pull request text: the description describes this folder's change only through its general sentence on citations. The overstatement in that sentence is C01. The description states no removed heading, layer or Lean declaration for this folder, and none was removed.

Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and LocalGaloisDeformationRings. The change adds no object. The predicates `Weak`, `Strict`, `VeryWeak` and `ExtremelyWeak` are owned by AutomorphicGaloisRepresentationsPartII (§§AG2.P.4, AG2.6.1); this roadmap and the others only consume them. Moret–Bailly over number fields is owned by ClassicalSerreModularity I.0, which this roadmap cites.

Source independence: 11 changed lines compared (changed passages only). Each is a supplier citation with no counterpart in a source, so 0 sources were compared and nothing is shared. The largest share and the contents comparison were not recomputed, because the diff adds, removes and reorders no layer.

Research link: Layers 2–7 develop Moret-Bailly's integral-point theorem (1989) and the field selection behind the potential modularity theorems of Taylor (2002, 2006), Snowden (2009) and Khare–Wintenberger (2009). Layer 1 builds the compatible systems of BLGGT (2010) and ACC+ (2023). This rests on the README's summary and References.

## Not verifiable

- Geraghty, *Modularity lifting theorems for ordinary Galois representations*, Corollary 3.1.4: the text was not among the sources available to this review, which is why the §8.4 point is a question.
- Nothing else. No source locator lies in a changed passage, so no source text was needed.

## Source issues

- none

## For the human reviewers

- none
