# Review of CrystallineRepresentationsAndKisinModules (pull request #4880 at e0cd262)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `a7c9b7b`. The change re-points eleven citations of NoncommutativeAndEquivariantIwasawa from §F.6 to its new subsection §F.6.4 and rewords one gloss in the `*Needs:*` line of 1.5; each was read against the supplier at this head and lands on the text that states what is cited, with the same formulas and on the domain this roadmap uses (finite `K/ℚ_p`). Accepted: no finding, one small correction (the description does not mention the new subsection numbers) and one format note, neither blocking. Three facts about the main source are left for the human reviewers.

## C01 — The description does not say that NoncommutativeAndEquivariantIwasawa §F.6 gains the subsections F.6.1–F.6.4 and that consumers' citations move to them

A reader of the description cannot tell why this folder changes at all: its whole change is the move of the `D_pst` and Weil–Deligne citations from §F.6 to §F.6.4, and the description names §F.6 only as the place of "the ordinary Bloch–Kato exponential and the continuous period boundaries". At this head the supplier has four new headings, F.6.1 (field Robba and étale realization), F.6.2 (slopes and local monodromy), F.6.3 (embedded differential lattice and semistabilization) and F.6.4 (potentially semistable periods and Weil realization), with F.6 itself kept under its id and title. One sentence would do: "§F.6 keeps its id; its cyclotomic stages become §§F.6.1–F.6.3 and the potentially semistable periods with the Weil realization become §F.6.4, and the roadmaps that cite those parts, among them CrystallineRepresentationsAndKisinModules §§3.5, 3.7 and 7.4, now cite the subsection."

## N01 — Untouched text: the notation table of the README still cites §F.6 for `D_pst(V)`, `r_D(w)`, `α(w)`

The row of the notation table for `D_pst(V), r_D(w), α(w)` (README line 134) gives "NoncommutativeAndEquivariantIwasawa §F.6", while every other citation of the same objects now gives §F.6.4. The citation still resolves, §F.6.4 being part of §F.6; writing §F.6.4 there would make the table agree with 3.5, 3.7 and 7.4.

## Previous findings

The previous review of this folder (of another pull request's head) had no finding, no small correction and no format note; there is nothing to check for repair.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 `*Needs:*`: §F.6 "(crystalline companion period sequence)", used by 1.5 (c) | supplier text; `a ∈ B_max`, `β ∈ B_dR`; `a = 0, β = 0`; diagonal `q ∈ ℚ_p` | §F.6 states `0→ℚ_p→B_cris⊕B_dR⁺→B_cris⊕B_dR→0`, last map `((1−φ)x, x−y)`; preimage of `(−φ(a), β+a)` gives `y'`, `y = y'−a`: `φ(y)−y = a`, `y−β ∈ B_dR⁺`; `q ↦ (0,0)` | gloss names what §F.6 holds; sequence stays in §F.6, not a subsection | none |
| 3.5 (h) route: `D_pst(V) = K_0^nr ⊗_{L_0} D_st,L(V)` (§F.6.4) | ramified quadratic character `η` of `G_{ℚ_p}`, `L = ℚ_p(√p)`; `L = K` | §F.6.4: `D_pst = colim_E D_st,E`, `E'_0 ⊗_{E_0} D_st,E ≅ D_st,E'`; `η`: `D_st,L` of `L_0`-rank 1, `D_pst` rank 1 over `ℚ_p^nr`; `D_st,ℚ_p(η) = 0` | formula holds for semistabilizing `L`, as the route takes it | none |
| 3.7 (g), (h): `r_D(w) = w̄∘φ^{−α(w)}`, `α(w) = f_K·deg_K(w)` "as in §F.6.4" | `V = ℚ_p(1)`, `K = ℚ_p`, arithmetic Frobenius; Weil pair `(s, m)`, `α(s) = −m` | §F.6.4: `r(w) = w_D∘φ^(−f_K deg_K(w))`, arithmetic degree one; `ℚ_p(1)`: `φ = p⁻¹`, so `r_D(Frob) = p` (supplier's Check: `p^r`); README: `p^{α(s)} = p^{−m}` | same sign and normalisation on both sides | none |
| 3.7: "that section … take[s] the coefficients … and restrict[s] the same formula to the component" | supplier wording at head against base | §F.6.4: common parameter field containing coefficient and `E_0` embeddings, "pass to the chosen factor"; same sentence at the merge base in §F.6 | the description of the supplier still holds for §F.6.4 | none |
| Domain of the Weil realization cited in 3.7, 7.4 | general perfect residue field versus finite | §F.6.4 builds `D_pst` over every p-adic field, the Weil–Deligne functor "for finite residue field"; this README takes `K/ℚ_p` finite, `W_K` defined | supplier's narrowed domain contains every use here | none |
| 3.7: PadicHodgeTheory §5.3 "takes `D_pst` and its Weil–Deligne realization from … §F.6.4" | §5.3 at this head | §5.3 opens by importing §F.6.4's period-realization prefix; states semistable over `K` iff inertia trivial on `D_pst`, crystalline iff moreover `N = 0`; Frobenius polynomial of `Φ̄_K∘φ^(−f_K)` | sentence true at this head | none |
| 7.4 `*Origin:*` and `*Needs:*`, "Results taken from other roadmaps": §F.6.4 for `D_pst` and Fontaine's recipe; §F.6 for the companion sequence | each object against its section | `D_pst`, recipe: §F.6.4; companion sequence: §F.6 preamble ("Period sequences and exponential") | each citation lands on its owner section | none |

- Source locators checked against the text: 0; the change touches no external locator, none of the sampled sections (1.1, 1.3, 1.4, 1.6, 2.5, 3.2, 4.2, 4.3, 5.1, 5.2, 5.3, 5.5, 5.6, 6.4, 7.2) contains a changed or affected passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 12 changed citations of NoncommutativeAndEquivariantIwasawa (§F.6 once, §F.6.4 eleven times) against the headings and text of §F.6 and §F.6.4, and the affected sentence about PadicHodgeTheory §5.3. The other suppliers this README cites and this pull request changes (PadicPeriodRings, PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeRegulators, LocalGaloisDeformationRings) remove or renumber no heading this README cites; the one retitled heading, FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3.0, is not cited here.
- Library declarations opened: none; the change names no library declaration.
- Record: against the merge base, 0 headings removed or added, 7 layers on both sides, no item removed; `Suggested.lean` is unchanged, declares nothing, and has no `sorry` and no `set_option`, so there is no signature to compare and no one-tactic probe to run. Its docstring cites §F.6 for the companion sequence only, which is right at this head.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa is on `main`, and §F.6.4 is defined by this same pull request.
- Elaboration: `lake env lean` on `Suggested.lean` ends with no error and no warning; the automatic checks all passed (a note about the bare `import Mathlib`, not raised).
- Outside the folder: every file this pull request changes lies in one of its own roadmap folders; nothing in the index files of `TauCetiRoadmap/ShortGRH/` changes.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings; the period rings and the crystalline predicate are owned by PadicPeriodRings, `D_pst` and the Weil realization by NoncommutativeAndEquivariantIwasawa §F.6.4, both consumed here; the change moves no ownership and nothing has two owners.

Source independence: changed passages only; 2 passages (the two new glosses of `*Needs:*` lines) compared with 0 external sources, since they describe a section of another roadmap, whose heading the second repeats and the first does not; none shared; largest share [ShortProof], 40 of about 82 source locators, whose text is not in the sources cache; arrangement not compared, the diff adding, removing and reordering no layer.

Research link: Fontaine's crystalline and potentially semistable representations with `D_pst` and the Weil–Deligne recipe (Fontaine 1994), Colmez's `B_max` (Colmez 1998), the Bloch–Kato condition `H¹_f` (Bloch–Kato 1990), Berger's limits of crystalline representations (2004) and Kisin's Breuil–Kisin modules (2006); from the README's summary and references.

## Not verifiable

- The sources §F.6.4 cites for `D_pst` and the recipe (Fontaine, Astérisque 223, Exposés III and VIII): not opened; this review checked that the supplier states what this roadmap cites from it.
- The [ShortProof] file and declaration names under the changed sections: the repository's text is not among the sources held for this roadmap; the change does not touch those lines.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's main source, [ShortProof], is a public Lean repository pinned by commit in its References, not a refereed publication; 40 of about 82 source locators point into it. The change does not touch them.
- **Licence.** The licence of that repository was not read in this review; the README cites its file and declaration names.
- **Not tested.** The text of [ShortProof] is not in the sources cache, so wording and arrangement were not compared with it; the changed passages cite NoncommutativeAndEquivariantIwasawa only.
