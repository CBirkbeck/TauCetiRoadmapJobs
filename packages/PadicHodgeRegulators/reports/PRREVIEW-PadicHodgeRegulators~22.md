# Review of PadicHodgeRegulators (pull request #7286 at 89ade74)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 14 lines changed since `a284af5`. The change makes the three repairs the previous review offered: one name for the subspace `H¹_e` in §§1.1–1.2, "general base" in the definition of §1.4, and the narrower PadicPeriodRings range in the Conventions, the ownership paragraph and the supplier contract; each is correct and none changes a statement. No finding; one small correction (the description does not mention these changes) and no format note. Nothing is left for a human to decide.

## C01 — The description does not state the changes to the Bloch–Kato conventions of Layer 1

The title, "Tighten up Coleman power-series citations", and the three bullets of the description cover §§2.2, 2.4 and 8.21 only. The head also changes the Conventions and §§1.1, 1.2 and 1.4 and two paragraphs near the end of `TauCetiRoadmap/PadicHodgeRegulators/README.md`, so a reader of the description does not expect an edit to the Bloch–Kato sections. A fourth bullet would make it right, for instance: "In §§1.1–1.2, use one name for the subspace H¹_e; in §1.4, state the definition on the general base; cite PadicPeriodRings §§5.1, 5.5–5.6 where the text had §§5.1–5.6."

## Previous findings

The previous review, of `a284af5`, had no finding (no R item). Its three non-blocking remarks:

- C01 (two names for `H¹_e`) — repaired: lines 99, 102 and 127 now read "blochKatoE K V", as lines 155, 157 and 330 do; the old name occurs nowhere in the folder.
- C02 ("p-adic field" in §1.4) — repaired: line 176 reads "Let `K` be a general base as above and `V` de Rham", as §§1.1–1.3 and 1.7 do.
- N01 (PadicPeriodRings §§5.1–5.6 against §§5.1, 5.5–5.6) — repaired: lines 25, 2453 and 2473 read "5.1, 5.5–5.6", as the *Needs* lines 51, 111, 136 and 202.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (general base) | PadicPeriodRings §§2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4 | yes, all headings on `main` | yes: §2.8 and §5.1 state the base as complete, discretely valued, characteristic 0, perfect residue field | dropped §§5.2–5.4 are the maximal period rings; the README never names them |
| §1.1 | NoncommutativeAndEquivariantIwasawa §F.6 | yes, `### F.6 De Rham cohomology comparison and Weil–Deligne realization` | yes: owns the general period-boundary construction | unchanged item |
| §1.1 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4 | yes | yes: B_dR (3), B_cris (5.1), B_st and topologies (5.5–5.6), D-functors (6), fundamental sequence (7.4) | unchanged item |
| §1.2 | PadicPeriodRings, same list | yes | yes: §7.4 gives `0→ℚ_p→B_cris^{φ=1}→B_dR/Fil⁰→0` | unchanged item |
| §1.4 | PadicPeriodRings §§2.8, 3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3 | yes | yes: §2.8 proves Tate–Sen for arbitrary perfect residue field, the base §1.4 now names | the changed sentence agrees with §2.8's hypothesis |
| §1.4 | ArithmeticGaloisDuality §R02.1.2; PerfectoidTowers §P9.0; DerivedModuleAlgebra §1.1 | yes (`### R02.1.2 Continuous cochains into inverse limits`; `### P9.0 continuous cochains and inverse limits`; `### 1.1 Derived limits of towers`) | yes: cochains into inverse limits and the `TauCeti.ComplexTower` Milnor sequence | unchanged items |
| ownership paragraph; contract "From TauCetiRoadmap.PadicPeriodRings" | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4 | yes | yes: B_cris, B_dR, B_e, D_cris, D_dR, fundamental sequence all lie in the cited sections | none of the objects listed is in §§5.2–5.4 |

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.1, `blochKatoE K V ≤ blochKatoF K V ≤ blochKatoG K V` | K=ℚₚ; V=ℚₚ, ℚₚ(1), ℚₚ(−1) | dims (e,f,g; H¹): ℚₚ: 0,1,1; 2. ℚₚ(1): 1,1,2; 2. ℚₚ(−1): 0,0,0; 1 | holds; agrees with the Checks of §1.1 |
| §1.2, `range (blochKatoExp K V) = blochKatoE K V` | K=ℚₚ; V=ℚₚ, ℚₚ(1) | ℚₚ: D_dR/Fil⁰=0, range 0, H¹_e=0. ℚₚ(1): D_dR/Fil⁰ dim 1, D_cris^{φ=1}=0 (φ=p⁻¹), range dim 1 = H¹_e | holds; the name now equals that of §1.3 |
| §1.3, the logarithm on `blochKatoE K V` (cites the renamed subspace) | V=ℚₚ; κ(1+p) in ℚₚ(1) | ℚₚ: source 0. ℚₚ(1): log(κ(1+p)) = log(1+p)·e₁, defined since 1+p is a unit and H¹_e is the unit Kummer image | holds; same object as §§1.1–1.2 |
| §1.4, dual exponential "on a general base", `ker = H¹_g` | K=ℚₚ, V=ℚₚ; K=completion of ℚₚ^ur, V=ℚₚ | ℚₚ: Fil⁰D_dR dim 1, H¹ dim 2, kernel dim 1 = H¹_g. Completed ℚₚ^ur: χ_cyclo still of infinite order, `H¹(K,C_K)=K·log χ` by PadicPeriodRings §2.8, Fil⁰D_dR=K | consistent with the Conventions (§§1.0–1.4 on the general base) and with the heading of the paragraph |

The rows of the previous review for untouched statements stand as in the previous review, of `a284af5`.

- Change since `a284af5`: 7 lines replaced in `TauCetiRoadmap/PadicHodgeRegulators/README.md` (lines 25, 99, 102, 127, 176, 2453, 2473); no heading, locator, target or Lean declaration changed; nothing outside the folder except the pull request's own fingerprint record.
- Source locators checked against the text (sampled targets in the affected passages, §§1.1 and 1.3): Rubin2000 Remark I.3.6, printed p. 7 (Rubin2000 line 502: the Bloch–Kato definition of H¹_f at ℓ=p); LZ2014 §2.4, printed p. 5 (LZ2014 lines 201–211: exponential on the quotient by Fil⁰ + D_cris^{φ=1}, image H¹_e, logarithm its inverse); HK2011 Remark 1.3.3 found (HK2011 line 352). The other sampled targets lie outside the changed passages. The README flags no locator as unverified.
- Cross-roadmap citations resolved on `main` (`1871f3a`): 7 rows above; PadicPeriodRings' README is unchanged between the merge base and `main`.
- Library declarations opened: none (no Lean change). Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 55 roadmaps, 212 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: 170 units classed editorial. The units whose own text changes (§§1.1, 1.2, 1.4 since `a284af5`; §§2.2, 2.4, 8.21 before) change a name written in prose, a base that the paragraph's heading and the Conventions already fixed, and citations narrowed to the sections used; no hypothesis or conclusion changes, so editorial is right. The others change only through the opening material.
- Record: 10 layers at the merge base, none removed, retitled or added; no item removed.

Overlap check: read PadicPeriodRings (Layers 2–7, scope), NoncommutativeAndEquivariantIwasawa (§F.6) and PhiGammaModulesAndIwasawaCohomology (as in the previous review); nothing shared: the period rings and the fundamental sequence are PadicPeriodRings', the finite Bloch–Kato complex is NoncommutativeAndEquivariantIwasawa's, and the general-base exponential, logarithm and dual exponential are owned here. One other open pull request changes this roadmap (a revision by the same author on ShortGRH suppliers); the two heads merge cleanly.

Source independence: changed passages only; 7 passages (the changed lines) compared with 3 sources (Rubin2000, LZ2014, HK2011), none shared: the changes are a declaration name, four words of hypothesis and section numbers; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulators of Lei–Loeffler–Zerbes 2011 and Loeffler–Zerbes 2014; README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Huber–Kings, J. Inst. Math. Jussieu 10 (2011); Besser–de Jeu, Ann. Sci. ENS 36 (2003); Lei–Loeffler–Zerbes, Algebra & Number Theory 5 (2011), read on the version of record; the first two venues from the README's references, texts read as arXiv preprints.

## Not verifiable

- BK1990 §3.7, Proposition 3.8 and Corollary 3.8.4 (the first locator of §1.1): no readable text; cited by its locator alone. The line is untouched.

## Source issues

- none

## For the human reviewers

- none
