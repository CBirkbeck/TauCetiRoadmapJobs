# Review of PotentialModularityAndCompatibleSystems (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The folder is the same as at the head the previous review read; the twelve citations of AutomorphicGaloisRepresentationsPartII that now name sections (§AG2.P.4, §AG2.6.1, §AG2.0.4, §AG2.6.3, §AG2.6.10, §AG2.0.3) were read again against that roadmap on `main` and at this head, and each resolves to the section whose title it quotes and that states what the citing section uses. There is no finding. One small correction, one format note and one question remain from the previous review, none repaired and none blocking. Nothing is left for a human to decide.

## C01 — Three citations of the single section §AG2.P.4 are still layer citations, although the description says such citations now name the section

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations". It has no entry for this roadmap, and three citations here name the title or an object of §AG2.P.4 while still citing Layer AG2.P:

- the §1.2 prose (line 66), "the shared all-place predicate `Strict` from AutomorphicGaloisRepresentationsPartII AG2.P";
- the §1.4 *Needs:* (line 127), "AutomorphicGaloisRepresentationsPartII AG2.P (weak and strict transport)";
- the owner table in Scope and ownership (line 1916), "AutomorphicGaloisRepresentationsPartII AG2.P, “Arbitrary-rank compatible data and operations”".

In that roadmap `Strict` and the preservation of Weak and Strict under the raw operations are stated only in §AG2.P.4; §§AG2.P.1–P.3 and P.5 cover monodromy, periods, the trace adapter and independent members. The layer citations still resolve, so nothing breaks, but §§1.1 and 1.2 now cite §AG2.P.4 for the same objects, so the README cites them in two ways. Write §AG2.P.4 at these three places, or add an entry for this roadmap to the description saying that these three stay layer citations.

## N01 — The §1.3 *Needs:* line (line 104) has a full stop before its last item, "PadicHodgeTheory Layer 3. AutomorphicGaloisRepresentationsPartII §AG2.6.1, …", where every other item ends with a semicolon.

## Questions for the author

- The §8.4 *Needs:* (line 1427) now points at §AG2.6.10, which assumes `ExtremelyRegularIrreducibility n`. Which clause of §8.4 uses the full comparison at `l`, with monodromy? Clauses (1)–(4) state at `l` only de Rham and crystalline restrictions, which §AG2.6.3 gives without that hypothesis, and the ordinary flag of (3), which the route takes from Geraghty, Corollary 3.1.4. If no clause uses §AG2.6.10, the entry could go; if (3) uses it at classical points, citing ClassicalSerreModularity `R33.1/rank-two-unitary-irreducibility` for the rank-two case of the hypothesis would keep §8.4 unconditional. I could not decide this because Geraghty's paper is not among the texts I could read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 ← §AG2.P.4 `Weak` (changed citation) | cyclotomic family over ℚ; a member not de Rham at `l` | AG2.P.4 Weak: polynomial identity at `v∉S, v∤ℓ`, de Rham with full labels at `v|ℓ`; `ε_l`: label −1, `Q_p=X−p⁻¹`; non-de Rham member fails | §1.1's weak predicate is that section's | none |
| §1.2 ← §AG2.P.4 `Strict` (changed citation) | rank-two Steinberg parameter at a multiplicative prime | Strict = Weak + common Frobenius-semisimple WD parameter at every finite `v`, `N` retained; deleting `N` keeps the Frobenius polynomial, so only Strict sees it | agree | none |
| §1.3 ← §AG2.6.1 (changed citation, two places) | rank two `{0,3}` vs `{1,2}`; Weak with finite exceptional set | determinant sums 3 = 3: ExtremelyWeak cannot separate, Weak does; finitely many excluded primes have density 0, so Weak ⇒ VeryWeak ⇒ ExtremelyWeak | agree | none |
| §1.9 ← §AG2.0.4 (changed citation, prose and *Needs:*) | `χ=‖·‖` over ℚ; `χ=1` | `a=−1`, `HT={−1}`, `r_{l,ι}(‖·‖)=ε_l`, `|χ|=‖·‖^{−wt/2}` gives wt −2; `χ=1`: trivial character, `HT={0}`, wt 0 | agree with §1.9; both API names are that section's | none |
| §4.6 ← §AG2.0.4 (changed citation) | Hecke character of `y²=x³−x` over ℚ(i) | `a_τ+a_{τc}=wt=1` (odd, allowed: `F₀` is CM, evenness only for totally real `F₀`); section holds for any number field and prime | covers the ℘-adic character used | none |
| §8.4 ← §AG2.6.3 (changed citation) | `n=2`, `a=(0,0)`, `π_v` spherical at `v|l` | `HT_τ={a_i+n−i}={1,0}`; de Rham always, crystalline when spherical; no irreducibility hypothesis | covers §8.4(1) | none |
| §8.4 ← §AG2.6.10 (changed citation) | `n=2` | section assumes `ExtremelyRegularIrreducibility 2`; §8.4(1)–(4) state no WD comparison with monodromy at `l` | no stated clause inherits the hypothesis | question |
| §8.6 ← §AG2.0.3 (changed citation) | `n=2`, `w=1`, `F` imaginary CM | total oddness `χ_v(−1)=(−1)^{n+w}=(−1)³=−1`; BLGGT's `(−1)^n=+1` would be even; `χ↦χδ_{F/F⁺}` flips the sign and keeps the identity | consistent with §8.6(2) | none |
| Layer 1 scope paragraph and the supplier contract ← §AG2.P.4 (changed citations) | title quoted against the heading | heading reads "Arbitrary-rank compatible data and operations"; section defines Weak, Strict, says Strict ⇒ Weak | agree | none |
| §1.2 prose, §1.4 *Needs:*, owner table ← Layer AG2.P (C01) | which section of AG2.P holds `Strict` and the transport | P.1 monodromy, P.2 periods, P.3 adapter, P.5 independent members; only P.4 has Strict and transport | single section; layer citation resolves | C01 |
| §2.5a Lean headline (unchanged) | ℚ, `w=∞`, `S={3}`, `U=1+3ℤ₃`; `w=2`, `T={∞}`, `V=(1/4,3/4)`; `w` not exempted | `x=1`; `x=1/2`, integral at odd primes; ℤ meets `(1/4,3/4)` in nothing, so exempting `w` is needed | true as stated | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: `AutomorphicSystemData` | unchanged |
| §1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: defines `Weak` | changed: layer → section |
| §1.1 | AutomorphicGaloisRepresentations §7.1 | yes | yes: carrier and operations | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§1.1, 1.2 | yes | yes: continuous representations, coefficient extension, twists | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§1.7–1.9 | yes | yes: semisimplification, Brauer–Nesbitt, reduction | unchanged |
| §1.1 | ArithmeticGaloisRepresentations §§5.3, 5.4 | yes | yes: recognition on a dense set | unchanged |
| §1.1 | PadicHodgeTheory Layer 3 | yes | yes: period functors | unchanged |
| §1.1 | PadicHodgeTheory §§5.3–5.4 | yes | yes: pst periods | unchanged |
| §1.2 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: defines `Strict` | changed |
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
| §1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: `r_{l,ι}(χ)`, its HT and wt | changed |
| §1.9 | AutomorphicGaloisRepresentations §3.13 | yes | yes: geometric characters as avatars | unchanged |
| §1.9 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | unchanged |
| §1.9 | ClassFieldTheory Layers 5, 7–12 | yes (Completed) | yes: local and global Artin maps | unchanged |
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
| §8.4 | ClassicalSerreModularity `R33.1/global-arithmetic-action` | yes (on main and at this head) | yes: finite-level Hecke-valued representation | unchanged |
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

- Previous review (of `233ef48`): it had no finding. Its C01 (the three layer citations against the description), its N01 (the full stop on line 104) and its question on §8.4 are not repaired; the folder is byte-identical to the one it read, and the description still has no entry for this roadmap. They are repeated above.
- The six cited sections of AutomorphicGaloisRepresentationsPartII were read this round; that README is identical on `main` and at this head. The unchanged supplier items of the table were checked by heading, on `main` and at this head: each cited heading or label is present in both.
- Seeded sample: none of the fifteen targets (1.4, 1.15, 1.20, 2.1, 2.2, 2.3, 2.12, 3.3, 4.9, 8.1, 8.5, 9.1, 10.5, 11.1, 13.1) lies in a changed or affected passage; §1.4's *Needs:* carries one of C01's layer citations, which resolves. No source locator changed, and the README flags none as unverified.
- Record: 13 layers at the merge base, 13 at this head; no heading, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 29 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every changed citation names a roadmap on `main`.
- Automatic checks: the worker's run passes every check. My own run passes all but one, which reports the 86 other folders of this pull request as changes outside the folder because that run is not told they are the pull request's own; the changed files lie in exactly 87 roadmap folders (this one and the 86 named), and nothing changes outside `TauCetiRoadmap/`.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `additiveStrongApproximationAwayFromPlace` and nothing else. The file is unchanged since the merge base; the elaborated type keeps `[Field K] [NumberField K]` and every hypothesis of README §2.5a. The one-tactic probes were not rerun on the unchanged file.
- Other open pull requests: #5417 is the only other one that changes this folder; at its head it adds one line to `metadata.toml` and the two heads merge without conflict. The resolver's three leads are not defects: `AlgebraicModularFormsAndSerreWeights R15.4` is Layer 4 by that README's sentence on the identifiers R15.1–R15.5, and `AlgHeckeChar.galoisChar` and `AlgHeckeChar.hodgeTate_galoisChar` are API names of §AG2.0.4 in the supplier's README.
- Pull request text: the title and the description state no removed heading, layer, declaration or supplier for this folder, and none was removed; the description covers this folder only through its general sentence on citations, whose overstatement is C01.

Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and LocalGaloisDeformationRings; the change adds no object. `Weak`, `Strict`, `VeryWeak` and `ExtremelyWeak` are owned by AutomorphicGaloisRepresentationsPartII (§§AG2.P.4, AG2.6.1), and this roadmap and the others only consume them; Moret-Bailly over number fields is owned by ClassicalSerreModularity I.0, which this roadmap cites.

Source independence: 11 changed lines compared (changed passages only); each is a supplier citation with no counterpart in a source, so 0 sources were compared and nothing is shared. The largest share and the contents comparison were not recomputed, because the diff adds, removes and reorders no layer.

Research link: Layers 2–7 develop Moret-Bailly's integral-point theorem (1989) and the field selection behind the potential modularity theorems of Taylor (2002, 2006), Snowden (2009) and Khare–Wintenberger (2009); Layer 1 builds the compatible systems of BLGGT (2014) and ACC+ (2023). This rests on the README's summary and References.

## Not verifiable

- Geraghty, *Modularity lifting theorems for ordinary Galois representations*, Corollary 3.1.4: the text was not among the sources available to this review, which is why the §8.4 point is a question.
- Nothing else: no source locator lies in a changed passage, so no source text was needed.

Automatic checks set aside as false positives: my own run of the check for changes outside the folder lists the 86 other roadmap folders this pull request changes; they are the pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- none
