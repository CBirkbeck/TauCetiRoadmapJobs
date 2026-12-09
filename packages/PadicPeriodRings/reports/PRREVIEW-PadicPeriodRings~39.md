# Review of PadicPeriodRings (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `a7c9b7b`. The two changed sentences (the description of the consumers' work in §7.4 and the paragraph of Scope and ownership on FiniteFlatGroupsAndIntegralPadicHodgeTheory and NoncommutativeAndEquivariantIwasawa) were read against those two roadmaps at this head, which state their realization interfaces and period boundaries over the general perfect-residue base, as the new wording says. No finding; one small correction (a sentence of §6.1 still describes the consumer's comparisons as finite-`K`) and no format note. One point of record is left for the human reviewers.

## C01 — The *Source* line of §6.1 still calls the consumer's realization comparisons finite-`K`, which the changed ownership paragraph no longer does

A reader of §6.1 (line 703) is told "the consumer's finite-`K` realization comparisons are separate targets", while the Scope paragraph this pull request rewrites (line 852) now says FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5 and R07.3.0 supply those interfaces "over the general base"; the two sentences describe the same consumer targets at different generality. At this head FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 takes "a p-adic field" with perfect residue field and its Scope says it "gives the general-base arithmetic realization comparisons", so line 852 is the accurate one. Dropping "finite-`K`" from the sentence of §6.1 would bring it into line; no stated result is touched.

## Previous findings

- The previous review of this folder (of another pull request, at `4e8b9f1`) had no finding, no small correction and no format note; there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.4 fundamental sequence `0→ℚ_p→B_cris^{φ=1}→B_dR/Fil⁰→0` (its changed sentence leaves continuous sections to the consumer, now without "finite-`K`") | `K=Frac W(F̄_p)` (infinite over `ℚ_p`); `K=ℚ_p`, `V=ℚ_p` | Kernel: `B_cris^{G_K}=K₀=K`, but `K₀^{σ=1}=ℚ_p`, so kernel is `ℚ_p`, not `K₀`. `V=ℚ_p`: `D_dR/Fil⁰=0`, boundary 0, `H¹_e=0`; agrees with §F.6's Check | true as stated; nothing in it uses `[K:ℚ_p]<∞` | none |
| Changed sentence of §7.4: sections are "the downstream consumer's work" at every `K` | stage `t⁻ʳB_dR⁺/B_dR⁺`; the consumer at this head | Stage is a `ℚ_p`-Banach space, an `r`-step extension of `C_K(−i)`; no local compactness of `K` enters. NoncommutativeAndEquivariantIwasawa §F.6 constructs the sections "for every p-adic field `K`" | consistent | none |
| Scope: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5, R07.3.0 supply realization interfaces over the general base; §R07.P5a integral predicates | each section opened at this head | §R07.P2 opens "Throughout §§R07.P2–R07.P5a, use a p-adic field `K` in the sense of PadicPeriodRings"; R07.3.0 same; R07.P5a is for `K=W(k)[1/p]` | supported | none |
| Scope: NoncommutativeAndEquivariantIwasawa §F.6 owns further sequences, sections and boundaries built on §7.4 over the general base; R07.P3 specializes | §F.6 and §R07.P3 opened | §F.6: mixed characteristic, perfect residue field; pullback and companion sequences with last maps `x−y`, `((1−φ)x, x−y)`; R07.P3 consumes §F.6 for Tate modules of `p`-divisible groups | supported | none |
| §6.1 *Source* line (C01) | against line 852 and R07.3.0 | §6.1: "finite-`K`"; line 852 and R07.3.0's Scope: general base | commentary out of date | C01 |

- Source locators checked against the text: 0; the diff adds or changes no locator, and no target of the seeded sample lies in a changed or affected passage (§7.4 and Scope and ownership; the sample's nearest target is §7.3, untouched).
- Cross-roadmap citations resolved at this head: 8 (FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2, R07.P3, R07.P4, R07.P5, R07.P5a, R07.3.0; NoncommutativeAndEquivariantIwasawa §F.6; PadicPeriodRings §7.4 as cited back by both).
- README at the merge base against the head: 8 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two roadmaps the changed paragraph names are consumers on `main`, not suppliers.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`. The file is unchanged against `main`, so the one-tactic probe and the signature comparison were not rerun.
- Files changed outside the folder: 19, all in the other roadmap folders of this pull request, each with a review of its own; nothing outside `TauCetiRoadmap/` changes.
- Pull request text against the head: the title and description speak of the general perfect-residue base and of the single construction of the period boundaries in NoncommutativeAndEquivariantIwasawa §F.6; the change to this folder agrees with both and removes no section, declaration or supplier.
- Automatic checks: all pass except one process-word hit (set aside below).

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, predicates and the underlying fundamental sequence are owned here; continuous sections, further sequences and boundaries by NoncommutativeAndEquivariantIwasawa §F.6; realization interfaces and integral predicates by FiniteFlatGroupsAndIntegralPadicHodgeTheory. Seven other open pull requests conflict with this one, in other folders only (PadicHodgeRegulators, PadicHodgeTheory, HilbertModularVarietiesAndShimuraCurves, BaseChangeAndGaloisRepresentationsForUnitaryGroups); none changes this folder.

Source independence: changed passages only; 2 passages compared with 2 sources (Fontaine, Le corps des périodes, §1.5; Colmez 2002), none shared: both sentences are ownership statements with no source counterpart; largest share Brinon–Conrad, 26 citations, whose text was not available this round; no layer added, removed or reordered, so contents were not compared.

Research link: The layers build Fontaine's period rings and the Tate–Sen calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994), the base of the crystalline, semistable and de Rham classification and of the Bloch–Kato fundamental sequence (Colmez–Fontaine 2000); README sources and Fontaine's text read.

## Not verifiable

- Brinon–Conrad, CMI notes: no extraction of the notes was at hand (the text held under the name of Brinon is his 2022 note on Frobenius); the change cites nothing new from them.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (26 citations in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read this round; the two changed sentences cite no source and the layers are unchanged against `main`.
