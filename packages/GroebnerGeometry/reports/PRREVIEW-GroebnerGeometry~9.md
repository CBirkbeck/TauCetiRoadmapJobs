# Review of GroebnerGeometry (pull request #5727 at f452219)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `923ab9f`. I checked the three renamed Tau Ceti declarations of §2.3 against the pinned library by elaborating them, the reworded contraction clause of §1.1 against §1.7 and the pinned elimination theorem, the two changed docstrings of `Suggested.lean`, and the description against the head. Accepted: all changed passages are correct and there is no finding. One small correction, in text this pull request did not write and not blocking: the pinned Tau Ceti already proves the saturated-implies-normal statement that §2.3 and `Suggested.lean` still present as open. One note is left for the human reviewers.

## C01 — Untouched text: §2.3 (README lines 433–445) and `isIntegrallyClosed_addMonoidAlgebra_of_saturated` (`Suggested.lean` line 65) present as open a statement the pinned Tau Ceti proves

The sentence after the corrected names still reads "Prove the converse and the identification of the normalization", and `Suggested.lean` keeps the converse as a `sorry`. An implementer would set out to prove what the library has. At the pin, `TauCeti.AddMonoidAlgebra.isIntegrallyClosed_of_nsmulSaturation_inf_closure_eq` (`TauCeti/Algebra/MonoidAlgebra/IntegrallyClosed.lean`) states it over any integrally closed domain and any torsion-free group, and on a copy of the file `exact TauCeti.AddMonoidAlgebra.isIntegrallyClosed_of_nsmulSaturation_inf_closure_eq hsat` closes the headline with no `sorry` (the hypothesis `hS : S.FG` is unused). The same file has the equivalence `TauCeti.AddMonoidAlgebra.isIntegrallyClosed_iff_nsmulSaturation_inf_closure_eq_of_isIntegrallyClosed`, the integral closure in the fraction field `TauCeti.AddMonoidAlgebra.isIntegralClosure_nsmulSaturation_inf_closure_fractionRing` and the finiteness `AddSubmonoid.FG.moduleFinite_integralClosure_addMonoidAlgebra_fractionRing`; Gordan's finiteness is `AddSubmonoid.FG.nsmulSaturation_inf_closure` (`TauCeti/Algebra/Group/Submonoid/Finiteness.lean`).

For a separate change, since this one did not write these lines: keep the three bullets of §2.3 with their statements and add an `*In Tau Ceti:*` line naming the declarations that realise them; move the headline from the `sorry` list of `Suggested.lean` to the module docstring's list of headlines the pin proves.

## Previous findings

The previous report read this folder at another head and had no finding. Its two remarks at this head:

- C01 (two declaration names of §2.3 and of the Tau Ceti supplier list not at the pin) — repaired: "`AddMonoidHom.isIntegralElem_mapDomainRingHom_single_iff`, `AddSubmonoid.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`" and "`AddSubmonoid.nsmulSaturation_inf_closure_eq_self_of_isIntegrallyClosed_addMonoidAlgebra`", in §2.3, in the supplier list and in both docstrings; all three elaborate at the pin.
- N01 (direction of `e` in §1.1) — repaired: "contraction to the variables in `Set.range e`, is the elimination theorem of §1.7".

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.1 Transport, changed clause: contraction to the variables in `Set.range e` is §1.7 | `σ = {x}`, `τ = {x, y}`, `e` the inclusion; `I = (y − x, x²)`, lex `y > x` | contraction is to `k[x]`, the variables `Set.range e = {x}` | `I.comap (rename e) = (x²)`; pinned `IsGroebnerBasis.comap_rename` has hypothesis `↑b.support ⊆ Set.range e`, conclusion on `I.comap (rename e)` | holds; the old `e τ` did not typecheck for `e : σ → τ` |
| §2.3: monomials of the saturation are integral (`AddMonoidHom.isIntegralElem_mapDomainRingHom_single_iff`) | `S = ⟨2, 3⟩ ⊆ ℤ`, `x = 1`, `c = 1`; `c = 0` | `t` integral over `k[t², t³]` | pinned type: for `c` not nilpotent, `single x c` integral iff `x ∈ (mrange f).nsmulSaturation`; `2·1 ∈ S`, root of `Y² − t²`; `c = 0` excluded | holds |
| §2.3: `k[sat S]` integral over `k[S]` (`AddSubmonoid.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`) | `S = ⟨2, 3⟩`; `S = 0` | `k[t]` integral over `k[t², t³]` | pinned type: `(mapDomainRingHom R (inclusion S.le_nsmulSaturation)).IsIntegral`, any commutative ring; `S = 0` in `ℤ`: `sat S = 0`, identity | holds |
| §2.3 and both docstrings: normal implies saturated in `L_S` (`…_eq_self_of_isIntegrallyClosed_addMonoidAlgebra`) | `S = 2ℕ`; `S = ⟨2, 3⟩`; zero ring | `sat S ⊓ L_S = S` | `2ℕ`: `ℕ ⊓ 2ℤ = 2ℕ`, `k[t²]` normal. `⟨2,3⟩`: `ℕ ⊓ ℤ = ℕ ≠ S`, `k[t², t³]` not normal. Pinned type requires `[Nontrivial R]` | holds; README states it for `k[S]`, `k` a domain |
| `isIntegrallyClosed_addMonoidAlgebra_of_saturated` (docstring changed; touched by C01) | `S = 2ℕ`, `S = ⟨2, 3⟩`; one-tactic probe | `k[S]` integrally closed when `sat S ⊓ L_S = S` | `2ℕ`: hypothesis holds, `k[t²]` normal; `⟨2,3⟩`: hypothesis fails. Probe: closed by one `exact` of the pinned theorem, axioms `propext`, `Classical.choice`, `Quot.sound` | true; already proved at the pin (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 (clause changed) | no other roadmap (own §1.7, Tau Ceti) | — | — | *Needs:* line unchanged |
| §2.3 (names changed) | no other roadmap (own §2.2, Tau Ceti, Mathlib) | — | — | *Needs:* line unchanged |

- Source locators checked against the text: 0. The changed passages carry no locator of their own; of the seeded sample only §1.1 falls in them, and its changed clause cites no source. The README flags no locator as unverified.
- Library declarations opened at the pin, 6: the three renamed names (`TauCeti/Algebra/MonoidAlgebra/Saturation.lean`), `MonomialOrder.IsGroebnerBasis.comap_rename` (`TauCeti/RingTheory/MvPolynomial/Groebner/Elimination.lean`), `TauCeti.AddMonoidAlgebra.isIntegrallyClosed_of_nsmulSaturation_inf_closure_eq` and `…isIntegrallyClosed_iff_nsmulSaturation_inf_closure_eq_of_isIntegrallyClosed` (`TauCeti/Algebra/MonoidAlgebra/IntegrallyClosed.lean`). The two old names occur nowhere at the pin.
- `#check @name` on the three renamed declarations elaborated together: the elaborated types are those quoted in the table.
- Cross-roadmap citations resolved: 0 in the changed passages; the README has none found nowhere.
- Record: no heading, layer, item or Lean declaration removed, added or retitled; 12 insertions and 9 deletions, all inside existing sentences.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, its own; that change does not mention GroebnerGeometry.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside.
- Pull request text: "names the pinned Tau Ceti saturation and integrality declarations in §2.3, the supplier list, and the Lean comments" and "The transport statement in §1.1 uses `Set.range e`" both agree with the head; nothing to correct for this folder.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared with the changed passages. The two other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only; 3 passages (the clause of §1.1, the sentence of §2.3, the docstring sentence) which cite no source of their own, compared with 0 sources; largest share MillerSturmfels, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and the results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). Rests on the README's sources.

## Not verifiable

- Miller–Sturmfels, Definition 7.24 and Proposition 7.25 (uncertified), cited in the unchanged sentence after the renamed declarations of §2.3: not read.
- Cox–Little–O'Shea, Chapter 2, §3 (uncertified), cited at the head of §1.1: not read.

## Source issues

- none

## For the human reviewers

- Not tested: MillerSturmfels, the source with the largest share of locators, and CoxLittleOShea could not be read legally; the wording of §§1.1 and 2.3 was not compared with them.
