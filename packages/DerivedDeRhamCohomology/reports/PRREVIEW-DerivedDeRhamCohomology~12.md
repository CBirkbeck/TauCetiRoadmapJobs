# Review of DerivedDeRhamCohomology (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `88b1f7a`. The change is a supplier addition: §0.26 adds the complete-intersection defect, its presentation formula and Avramov's additivity along flat local maps, plus one sentence under the downstream consumers and one reference entry. The definition, the derivation of the presentation formula, the five Checks and the consumer sentence were recomputed and are correct. The cited DerivedModuleAlgebra sections state what is used, and no other roadmap or pinned library owns the defect. No finding. There are three small corrections (one about the needs line of §0.26, one about the description, one carried from untouched text) and two format notes, none blocking. One question for the author on the Avramov locator; nothing is left for a human to decide.

## C01 — The route of §0.26 uses three pinned declarations that its needs line does not name

An implementer following the derivation has to find these inputs alone, and one step is not stated at all. The existence sentence says to apply §0.19 to the map from `ℤ_(p)`. That gives a complete ring `R′`, flat over `ℤ_(p)`, whose closed fibre `R′/pR′` is regular. It does not say that `R′` itself is regular, and that is what makes `R′` a valid `Q`. Regularity follows by ascent along a flat local map with regular base and regular closed fibre (Matsumura, Theorem 23.7). The pinned Tau Ceti has this as `TauCeti.IsRegularLocalRing.of_hasGoingDown_of_quotient_map_maximalIdeal` (`TauCeti/RingTheory/RegularLocalRing/Flat.lean`). The derivation paragraph also uses two more facts. First, `R → R̂` is flat: Mathlib `AdicCompletion.flat_of_isNoetherian` (`Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`). Second, `dim R̂ = dim R`: `TauCeti.AdicCompletion.ringKrullDim_eq` (`TauCeti/RingTheory/AdicCompletion/LocalRing.lean`). The needs line (README lines 384–387) names only `AdicCompletion` and `Module.Flat`.

Nothing stated is false. Would add "which is regular, being flat over a regular ring with regular closed fibre" after "apply 0.19 to …", and add the three declarations to the needs line. Optionally, add them with `IsRegularLocalRing`, `Submodule.spanFinrank` and `ringKrullDim` to the Mathlib and Tau Ceti subsections of the supplier contracts, which list none of them.

## C02 — The description's explanation of skipped identifiers does not fit §0.26

The description says an identifier was skipped when the number already occurs in the README "inside a source locator, or as a retired section that other roadmaps still cite". Neither applies here. §0.25 is skipped because the Layer-0 numbering is shared with DerivedModuleAlgebra, which has §§0.1–0.17 and §0.25 ("Cotangent obstruction theory for square-zero lifts"), while this README has §§0.18–0.24. The choice of 0.26 is right. A reader who sees §0.24 followed by §0.26 is given the wrong reason. Would add "or a number another roadmap holds in a numbering the two share (DerivedDeRhamCohomology §0.26 follows DerivedModuleAlgebra §0.25)".

## C03 — Untouched text: two leftovers of the finite-`K` split in the PadicPeriodRings citations

Carried from the previous review; the change does not touch these lines. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, the first PadicPeriodRings row of the supplier table (line 5522) opens "For general `K` with perfect residue field". It ends "Sections 5.11, 5.14 and 5.15 use these on their finite-local-field domain", but §§5.11 and 5.15 use them for every `K`. §5.14 (lines 4737–4739) still splits into "For finite `K/ℚ_p`, use …" and "For arbitrary perfect `k`, use …". For a separate pull request: drop "on their finite-local-field domain", and cite PadicPeriodRings §§3.1–3.3 and 5.1 once in §5.14.

## N01 — The new reference entry breaks the alphabetical order of the list

**Avr77** is appended after **Tat67** (line 5642), while the list is otherwise alphabetical (**Avramov** stands at line 5574). Would move it directly after **Avramov**.

## N02 — Untouched text: "Cp" is written in prose in four places

Carried. Lines 4612, 4779, 5399 and 5523 write "the Cp comparison", "the specified Cp presentation" and "Mathlib's Cp", where §5.11 writes `ℂ_p` and Mathlib's `PadicComplex p`. For a separate pull request: use one of the latter.

## Questions for the author

- Česnavičius–Scholze cite the additivity of the virtual dimension to [Avr77] "Proposition 3.6 and equations (3.2.1) and (3.2.2)" ([CS24] (3.2.1.3), arXiv v3, pp. 32–33). Does Proposition 3.6 state the additivity for the defect in the form `dim − edim + ε₂`, or does reading it as `cid` need those two equations, which §0.26 would then cite as well? The paper is behind the publisher's paywall and was not read.

## Previous findings

The previous report (of another pull request's head) had no finding. Its small correction and its format note lie in untouched text that this change does not affect. Neither is repaired: they are carried as C03 and N02.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §0.26 definition `cid = dim R − dim D₁ + dim D₂` | field `k`; `ℤ/p²`; `k[[x,y]]/(x,y)²`; sign-flipped variant | `0−0+0=0`; `0−1+1=0`; `0−2+3=1`; variant `dim+D₁−D₂` gives `−1`, excluded by `test_cid_square_zero` | Holds | None |
| §0.26 presentation formula, any regular `Q → R̂` | `ℤ_p` via `ℤ_p[[x]]`, `x↦p`; `k[[x]]` via `k[[x,y]]/(y)`; `ℤ/p²` via `ℤ_p` | `1−2+1=0` and identity `1−1+0=0`; `1−2+1=0`; `0−1+1=0`, the AQ value | Holds; independent of `Q` | None |
| §0.26 exact sequence `0→D₂→I/𝔫I→𝔫/𝔫²→D₁→0` | `ℤ_p/(p²)`; `k[[x,y]]/(x,y)²` | middle map zero since `I⊆𝔫²`: `D₂=D₁=F_p`; `D₂=k³`, `D₁=k²` | Agrees with §0.18 and §0.22 Checks | None |
| §0.26 `D_n(k|R,k) ≅ D_n(k|R̂,k)`, `dim R̂ = dim R` | `R=k[x]_(x)`, `R̂=k[[x]]` | `R̂⊗_R k=k`, base change by DerivedModuleAlgebra §0.10; both `D₁=k`, `D₂=0`, `dim 1` | Holds | None |
| §0.26 existence of regular `Q` from §0.19 | residue characteristic 0; residue characteristic `p` | `ℚ→R`: `R′/0=R′` regular; `ℤ_(p)→R`: `R′/pR′` regular, `R′` flat, regular only by ascent (unstated) | True; step unstated | C01 |
| §0.26 additivity, flat local `R→S`, fibre `F` | `k[[x]]→k[[x,y,z]]/(y,z)²`; `k[x,y]/(x,y)²→` its tensor with `k[u,v]/(u,v)²`; `F_p[[t]]→F_p[[t]][x]/(x^p−t)` | `1=0+1`; `0−4+6=2=1+1`; `S≅F_p[[x]]`, `0=0+(0−1+1)` | Holds | None |
| `test_cid_flat` | freeness over `k[[x]]` | `(y,z)²=(y²,yz,z²)`, quotient free on `1,y,z`; fibre `k[y,z]/(y,z)²`: `0−2+3=1` | Correct | None |
| `test_cid_not_flat` | `k[[x,y]]→k[[x,y]]/(x,y)²` | flat quotient needs `I=I²`, so not flat; `cid(S)=1`, `cid(R)+cid(k)=0+0` | Correct negative control | None |
| Consumer link `dim − vdim = cid` | PurityForFlatCohomology §1.1 Check, `k⟦x,y⟧/(x,y)²` | `vdim=2−3=−1`; `dim−vdim=0+1=1=cid` of `test_cid_square_zero` | Agree | None |
| Downstream-consumers sentence | PurityForFlatCohomology §1.2 on main | §1.2 derives `vdim` additivity from "the complete-intersection defect contract" and additivity of `dim` | True | None |
| Reference entry **Avr77** | CS24 bibliography (CS24 line 3906) | Math. Ann. 228 (1977), no. 1, 27–37, DOI `10.1007/BF01360771`; entry agrees | Correct | N01 |
| Identifier 0.26 | shared Layer-0 numbering | DerivedModuleAlgebra §§0.1–0.17, 0.25; here §§0.18–0.24; next free is 0.26 | Correct | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.26 | DerivedModuleAlgebra §0.7 Degree zero and the naive cotangent complex | yes, main | yes: `H⁰L=Ω`; `τ_(≥−1)L=[J/J²→Ω_P⊗B]`; with `P=Q`, `J=I`, `H^−1=I/I²` | used for `D₀`, `D₁` of surjections |
| §0.26 | DerivedModuleAlgebra §0.8 The cotangent transitivity triangle | yes, main | yes: triangle for `A→B→C` in `D(C)` | via §0.18's long exact sequence |
| §0.26 | DerivedModuleAlgebra §0.10 Derived base change of the cotangent complex | yes, main | yes: Tor-independent squares; `R→R̂` flat | gives `L_(R̂/R)⊗^L k ≃ L_(k/k)=0` |

- Downstream use: PurityForFlatCohomology §1.2, `vdim(S) = vdim(R) + vdim(S/𝔪S)` for flat local `R→S`, 5 clauses: flat local map of Noetherian local rings → Mathlib `Module.Flat`, `IsLocalRing`; `vdim` → PurityForFlatCohomology §1.1 with DerivedDeRhamCohomology §0.19; `dim − vdim = cid` → §0.26 presentation formula; additivity of `cid` → §0.26; additivity of `dim` → the consumer's own route (EGA IV 6.1.2).
- Source locators checked against the text: 0 in [Avr77] (paywalled). The locator is corroborated by CS24 lines 1332–1345 (arXiv v3, printed pp. 32–33), which cite [Avr77] Proposition 3.6 for this additivity and note that it is proved for the defect. The bibliographic data was checked against CS24 line 3906. The seeded sample lies outside the changed and affected passages and was not re-checked.
- Library declarations opened at the pins: Mathlib `IsRegularLocalRing` (RingTheory/RegularLocalRing/Defs.lean:52), `Submodule.spanFinrank` (Algebra/Module/SpanRank.lean:68), `ringKrullDim` (RingTheory/KrullDimension/Basic.lean:29), `AdicCompletion` (RingTheory/AdicCompletion/Basic.lean:172), `AdicCompletion.flat_of_isNoetherian` (AsTensorProduct.lean:375); Tau Ceti `TauCeti.AdicCompletion.ringKrullDim_eq` (RingTheory/AdicCompletion/LocalRing.lean:89), `TauCeti.IsRegularLocalRing.of_hasGoingDown_of_quotient_map_maximalIdeal` (RingTheory/RegularLocalRing/Flat.lean:106), `TauCeti.exists_surjective_mvPowerSeries_spanFinrank` (RingTheory/LocalRing/CoefficientField.lean:163, equal characteristic only).
- Cross-roadmap citations resolved: DerivedModuleAlgebra §§0.7, 0.8, 0.10 and §0.25 (for the numbering); PurityForFlatCohomology §§1.1, 1.2 and its supplier contract for this roadmap; internal §§0.18, 0.19, 0.22 state the transitivity sequence, Cohen factorizations and André's criterion as used. 0 unresolved.
- Duplication: no "complete-intersection defect", deviation or additivity statement in the pinned Mathlib or Tau Ceti. Among roadmaps on main and open pull requests, only PurityForFlatCohomology (consumer) mentions it. DeformationAndDerivedPatchingAlgebra §3.4 has only the flat-local c.i. criterion, the `cid = 0` case.
- Record: against the merge base `88b1f7a`, 0 headings removed and 1 added (§0.26); 8 layers kept with their titles; old text unchanged line for line; no Lean declaration removed, added or restated.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` (unchanged): eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else.
- Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. DerivedDeRhamCohomology is at position 25 and PurityForFlatCohomology at 237 in the merge order. Files changed outside the folder all lie in the pull request's own roadmap folders.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra and PrismaticCohomology (the three lists), plus PurityForFlatCohomology §§1.1–1.2 and DeformationAndDerivedPatchingAlgebra §3.4. The three listed roadmaps share nothing with this change. The defect, its presentation formula and its additivity are owned by DerivedDeRhamCohomology §0.26, the earlier roadmap in the order. The independence of `dim B − μ(I)` from the Cohen presentation is also an API target of PurityForFlatCohomology §1.1 (SGA 2 route); it is a corollary of §0.26's formula, so the consumer may cite §0.26 when it next changes. The flat-local c.i. criterion stays with DeformationAndDerivedPatchingAlgebra §3.4. The seven open pull requests that conflict with this one do so in other folders, not in this README.

Source independence: changed passages only; 6 passages (the statement, the derivation, the Checks and the needs line of §0.26, the consumer sentence, the reference entry) compared with 1 readable source (CS24 §3.2.1, pp. 32–33) and with the consumer's README; none shared beyond formulas. [Avr77] could not be read. No layer added, removed or reordered, so the arrangement was not compared (largest share as in the earlier full review, Bhatt12).

Research link: Layers 2–5 are the derived de Rham theory of Bhatt (2012) that recovers Fontaine's period rings. The added §0.26 is Avramov's (1977) additivity of the complete-intersection defect, which Česnavičius–Scholze (2024) use for the virtual dimension in their purity theorem for flat cohomology (consumed by PurityForFlatCohomology §1.2). Sources: the README's summary, [Bhatt12], and CS24 §3.2.1.

## Not verifiable

- [Avr77], Proposition 3.6 (§0.26): Springer paywall (DOI 10.1007/BF01360771); the sources service found no open copy; corroborated only through CS24's citation of the same locator.

Automatic checks set aside as false positives: the scanner for backticked names absent from `Suggested.lean` flagged two names on the `Lean:` line of §0.26. The README's Conventions (line 153) declare every `Lean:` line to name intended Tau Ceti declarations, the practice of the other 68 such lines of the README, and the supplier addition follows that style.

## Source issues

- none

## For the human reviewers

- none
