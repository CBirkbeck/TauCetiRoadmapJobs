# Review of DerivedDeRhamCohomology (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `88b1f7a`. The folder is unchanged since the head the previous review read, so its content was checked again from the text: the supplier addition §0.26 (the complete-intersection defect, its presentation formula with the derivation, Avramov's additivity along flat local maps, five Checks), the sentence added under the downstream consumers and the reference entry. The statements and Checks were recomputed and are correct; the cited sections state what is used; no other roadmap or pinned library owns the defect. No finding. There are three small corrections (the needs line of §0.26, the description, one in untouched text) and two format notes, none blocking. One question for the author on the Avramov locator; nothing is left for a human to decide.

## C01 — The route of §0.26 uses three pinned declarations that its needs line does not name, and one step of the existence argument is unstated

An implementer following the derivation has to find these inputs alone. The existence sentence applies §0.19 to the map from `ℤ` localized at the residue characteristic. §0.19 gives a complete `R′`, flat over the base, with `R′/pR′` regular and `R′ → R̂` surjective; it does not say that `R′` is regular, which is what makes `R′` a valid `Q`. That follows by ascent of regularity along a flat local map with regular base and regular closed fibre, which the pinned Tau Ceti has as `TauCeti.IsRegularLocalRing.of_hasGoingDown_of_quotient_map_maximalIdeal` (`TauCeti/RingTheory/RegularLocalRing/Flat.lean`). The derivation also uses that `R → R̂` is flat (Mathlib `AdicCompletion.flat_of_isNoetherian`, `Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`) and that `dim R̂ = dim R` (`TauCeti.AdicCompletion.ringKrullDim_eq`, `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`). The needs line (README lines 384–387) names only `AdicCompletion` and `Module.Flat` for these.

Nothing stated is false. Would add "which is regular, being flat over a regular ring with regular closed fibre" after "apply 0.19 to …", and the three declarations to the needs line.

## C02 — The description's reason for skipped identifiers does not cover §0.26

The description says an identifier was skipped when the number occurs in the same README "inside a source locator, or as a retired section that other roadmaps still cite". Neither holds here: §0.24 is followed by §0.26 because Layer 0 shares its numbering with DerivedModuleAlgebra, which has §§0.1–0.17 and §0.25 ("Cotangent obstruction theory for square-zero lifts") while this README has §§0.18–0.24. The choice of 0.26 is right; the stated reason is not. Would add "or a number another roadmap holds in a numbering the two share (DerivedDeRhamCohomology §0.26 follows DerivedModuleAlgebra §0.25)".

## C03 — Untouched text: the PadicPeriodRings citations still carry a finite-`K` split

Carried from the previous reviews; the change does not touch these lines. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, the first PadicPeriodRings row of the supplier table (line 5522) opens "For general `K` with perfect residue field" and ends "Sections 5.11, 5.14 and 5.15 use these on their finite-local-field domain", and §5.14 (lines 4737–4739) splits into "For finite `K/ℚ_p`, use …" and "For arbitrary perfect `k`, use …" citing the same supplier. For a separate pull request: drop "on their finite-local-field domain" and cite PadicPeriodRings §§3.1–3.3 once in §5.14.

## N01 — The new reference entry is appended out of the list's alphabetical order

**Avr77** stands after **Tat67** (line 5642), while the list is otherwise alphabetical and **Avramov** stands at line 5574. Would move it there; appending at the end is also defensible for an addition, so this is an offer only.

## N02 — Untouched text: "Cp" in prose

Carried. Lines 4612, 4779 and 5399 write "the Cp comparison" and "the Cp presentation" where §5.11 writes `ℂ_p`. For a separate pull request.

## Questions for the author

- Česnavičius–Scholze cite the additivity to [Avr77] "Proposition 3.6 and equations (3.2.1) and (3.2.2)" (CS24 (3.2.1.3), arXiv v3, pp. 32–33). Does Proposition 3.6 alone state the additivity for the defect written as `dim − ε₁ + ε₂`, or does that reading need the two equations, which §0.26 would then cite as well? The paper is behind the publisher's paywall and was not read.

## Previous findings

The previous review (of head bcc3230, the same folder text) had no finding. Its small corrections and format notes are not repaired and are carried here: C01, C02 and N01 concern the change; C03 and N02 lie in untouched text.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §0.26 definition `cid = dim R − dim D₁ + dim D₂` | field; `ℤ/p²`; `k[[x,y]]/(x,y)²`; sign-flipped variant | `0−0+0=0`; `0−1+1=0`; `0−2+3=1`; variant `dim+D₁−D₂` gives `−1 ≠ 1`, excluded by `test_cid_square_zero` | Holds | None |
| §0.26 presentation formula for any regular `Q → R̂` | `k[[x]]` as `k[[x,y]]/(y)` and as itself; `ℤ/p²` via `ℤ_p`; `ℤ_p` via `ℤ_p[[x]]/(x−p)` | `1−2+1=0=1−1+0`; `0−1+1=0`; `1−2+1=0` | Holds, independent of `Q` | None |
| §0.26 sequence `0→D₂→I/𝔫I→𝔫/𝔫²→D₁→0` | `I ⊆ 𝔫²`: `(x,y)²` in `k[[x,y]]`; `I ⊄ 𝔫²`: `(y)` in `k[[x,y]]` | middle map 0: `D₂=k³`, `D₁=k²`; middle map injective: `D₂=0`, `D₁=k`; alternating sum `μ(I)−dim Q` both times | Agrees with §0.22 Checks | None |
| §0.26 `D_n(k|R,k) ≅ D_n(k|R̂,k)` | `R=k[x]_(x)` | `R̂⊗_R k=k`, flat, so base change (DerivedModuleAlgebra §0.10) gives `L_(R̂/R)⊗^L k=0`; `D₁=k`, `D₂=0` on both sides | Holds | None |
| §0.26 existence of a regular `Q` | residue characteristic 0 and `p` | `ℚ → R`: `R′` itself regular; `ℤ_(p) → R`: `R′/pR′` regular, `R′` regular only by ascent | True, one step unstated | C01 |
| §0.26 additivity for flat local `R→S` | `k[[x]]→k[[x,y,z]]/(y,z)²`; `k[x,y]/(x,y)² →` tensor with `k[u,v]/(u,v)²`; `F_p[[t]]→F_p[[t]][x]/(x^p−t)` | `1=0+1`; `0−4+6=2=1+1`; `0=0+(0−1+1)` | Holds | None |
| `test_cid_flat` | freeness over `k[[x]]` | quotient free on `1,y,z`; fibre `k[y,z]/(y,z)²` has `0−2+3=1`; `S`: `1−3+3=1` | Correct | None |
| `test_cid_not_flat` | `k[[x,y]]→k[[x,y]]/(x,y)²` | not flat (`I≠I²`); left `1`, right `0+0` | Correct negative control | None |
| Downstream-consumers sentence | PurityForFlatCohomology §1.2 on main (lines 1155–1161) | §1.2 derives `vdim` additivity from additivity of `dim − vdim` and of `dim`; on `k[[x,y]]/(x,y)²`: `vdim=2−3=−1`, `dim−vdim=1=cid` | True | None |
| Reference entry **Avr77** | CS24 bibliography (CS24 line 3906) | Math. Ann. 228 (1977), no. 1, 27–37; entry agrees | Correct | N01 |
| Identifier 0.26 | shared Layer-0 numbering | DerivedModuleAlgebra §§0.1–0.17 and 0.25; here §§0.18–0.24; next free 0.26 | Correct | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.26 | DerivedModuleAlgebra §0.7 Degree zero and the naive cotangent complex | yes, main | yes: `H⁰L=Ω` and the two-term truncation `[J/J²→Ω_P⊗B]` | gives `D₀=0`, `D₁=I/𝔫I` for surjections |
| §0.26 | DerivedModuleAlgebra §0.8 The cotangent transitivity triangle | yes, main | yes: the triangle of `A→B→C` | through the long exact sequence of §0.18 |
| §0.26 | DerivedModuleAlgebra §0.10 Derived base change of the cotangent complex | yes, main | yes: Tor-independent squares; `R→R̂` is flat | gives `L_(R̂/R)⊗^L k ≃ L_(k/k)=0` |

- Downstream use: PurityForFlatCohomology §1.2, `vdim(R′) = vdim(R) + vdim(R′/𝔪R′)` for flat local maps, 5 clauses: flat local map of Noetherian local rings → Mathlib `Module.Flat`, `IsLocalRing`; `vdim` → PurityForFlatCohomology §1.1; `dim − vdim = cid` → §0.26 presentation formula; additivity of `cid` → §0.26; additivity of `dim` → the consumer's own route (EGA IV 6.1.2).
- Source locators checked against the text: 0 in [Avr77] (paywalled). The locator "Proposition 3.6" is the one the consumer's README already gives (PurityForFlatCohomology, supplier contract for this roadmap), and CS24 lines 1332–1345 cite the same proposition for this additivity, noting that it is proved for the defect. The seeded sample lies outside the changed and affected passages and was not checked.
- Library declarations opened at the pins: Mathlib `IsRegularLocalRing` (RingTheory/RegularLocalRing/Defs.lean:52), `Submodule.spanFinrank` (Algebra/Module/SpanRank.lean:68), `ringKrullDim` (RingTheory/KrullDimension/Basic.lean:29), `AdicCompletion.flat_of_isNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean:375); Tau Ceti `TauCeti.AdicCompletion.ringKrullDim_eq` (RingTheory/AdicCompletion/LocalRing.lean:88), `TauCeti.IsRegularLocalRing.of_hasGoingDown_of_quotient_map_maximalIdeal` (RingTheory/RegularLocalRing/Flat.lean:106).
- Cross-roadmap citations resolved: DerivedModuleAlgebra §§0.7, 0.8, 0.10, 0.25 (unchanged by this pull request); PurityForFlatCohomology §1.2 on main; internal §§0.18, 0.19, 0.22 state the transitivity sequence, Cohen factorizations and André's criterion as used. 0 unresolved.
- Duplication: no complete-intersection defect in the pinned Mathlib or Tau Ceti; among roadmaps on main and open pull requests only PurityForFlatCohomology (the consumer, on main and in its open revision) mentions it, as a need.
- Record: against `88b1f7a`, 0 headings removed, 1 added (§0.26); 8 layers kept with their titles; 49 insertions, 0 deletions; no Lean declaration changed.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` (unchanged): eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Files changed outside the folder all lie in the pull request's own roadmap folders.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology; nothing shared with this change. The defect, its presentation formula and its additivity are owned by DerivedDeRhamCohomology §0.26; PurityForFlatCohomology only consumes them. The seven open pull requests that conflict with this one do so in other folders, not in this README.

Source independence: changed passages only; 6 passages (statement, derivation, Checks and needs line of §0.26, the consumer sentence, the reference entry) compared with 1 readable source (CS24 §3.2.1, pp. 32–33) and the consumer's README; none shared beyond formulas. [Avr77] could not be read. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–5 are the derived de Rham theory of Bhatt (2012) recovering Fontaine's period rings. The added §0.26 is Avramov's (1977) additivity of the complete-intersection defect, which Česnavičius–Scholze use for the virtual dimension in purity for flat cohomology (PurityForFlatCohomology §1.2). Rests on the README's summary, [Bhatt12] and CS24 §3.2.1.

## Not verifiable

- [Avr77], Proposition 3.6 (§0.26): behind the publisher's paywall (DOI 10.1007/BF01360771); corroborated only through CS24's citation of the same locator.

Automatic checks set aside as false positives: the scanner for backticked names of the roadmap's own that `Suggested.lean` does not declare flagged the two theorem names on the `Lean:` line of §0.26. The README's Conventions say that every `Lean:` line names intended Tau Ceti declarations, as the other such lines of the README do, and the addition follows that style.

## Source issues

- none

## For the human reviewers

- none
