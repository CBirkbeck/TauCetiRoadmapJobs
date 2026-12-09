# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `a0d9a08`. The change replaces the declared kernel-field contract with ArithmeticGaloisRepresentations §1.16, which this pull request adds. §1.16 states every clause the contract asked for, in greater generality (any field, any finite abelian group): finite Galois kernel field, the fixed-point criterion in both directions, the compositum, and `ℚ(ζ₇)` of degree 6 with Galois group `(ℤ/7)ˣ`. §§1.5, 2.1 and 2.4 and both layer dependency paragraphs now cite it with no cycle and no upward edge. Accepted with two small corrections and no format notes, none blocking; one bookkeeping fact is left for the human reviewers.

## C01 — The scope paragraph still lists ArithmeticGaloisRepresentations' share without §1.16

A reader looking up who owns the kernel fields used in §§1.5, 2.1 and 2.4 will not find them in "Scope and ownership". The sentence "Continuous representation operations, restrictions and global unramifiedness belong to ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" (README, Scope and ownership, line 586) predates the change. The changed needs lines (206, 298, 362), the dependency paragraphs (270, 444) and the supplier contract (line 650) now also cite §1.16. Would add "and kernel fields of finite torsion representations" with "1.16" in that list.

## C02 — The title and the description disagree on how many gaps are closed

The title says "Close 24 declared supplier gaps", while the description says the pull request "closes 25 of these declarations" (24 by new units, 1 by AutomorphicCongruences §§7.9–7.10). At this head, 24 gap slugs disappear from 17 READMEs. The one the description also counts as closed, `gap:integral-enormity`, is still declared at AbelianSurfacesModularity line 1112, as the partial contract for the rest of BCGP Corollary 7.1.4. Either say 24 in the description, or list `gap:integral-enormity` among the contracts that stay declared (ten, not nine).

## Verified sound

Previous findings (the review of the text before it reached `main`):

- R01 (`letI` in `lowDegreeHodgeVanishing`): repaired. Lines 62–64 now read "`(X : Scheme.{0}) [X.Over (Spec (.of ℚ))]` … `(hX : hasEverywhereWittGoodReduction (X ↘ Spec (.of ℚ)))`", which is exactly that review's repair.
- R02 (two `letI` in `geometricK3_hasBadWittPrime`): repaired. Lines 76–88 bind `[X.Over (Spec (.of ℚ))]` and end "`∃ (p : ℕ) (_ : Fact p.Prime), ¬ hasWittGoodReductionAt (X ↘ Spec (.of ℚ)) p`", and no `letI` is left in the file.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Contract line 650 ↔ AGR §1.16(2), "G(E) fixes U iff L⊆E" | `F=ℚ`, `U=𝔽₇(1)`; `E=ℚ(√−7)` and `E=ℚ(ζ₇)` | `ℚ(√−7)`: `G_E` image `{1,2,4}≠1`, `ℚ(ζ₇)⊄E`, both false. `ℚ(ζ₇)`: image trivial, `L⊆E`, both true | iff holds both ways |
| AGR §1.16(3), compositum | `𝔽₇(1)⊕𝔽₇(2)`; non-abelian `E[2]` of `y²=x³−2` | `L=ℚ(ζ₇)` (6), `L′=ℚ(ζ₇)⁺` (3), `H⊆H′`, `LL′` degree 6 not 18. `ℚ(∛2,ζ₃)`, `Gal≅S₃≅GL₂(𝔽₂)` faithful | holds |
| AGR §1.16(4), `ℚ(ζ₇)` | powers of 3 mod 7 | `3ⁱ = 1,3,2,6,4,5,1`: order 6, so `Gal≅(ℤ/7)ˣ` cyclic; `Φ₇` irreducible of degree 6 | holds |
| AGR §1.16(1), degenerate | `U=0`; trivial action | `H=G_F`, `L=F`, degree 1 | holds |
| §1.5 with §1.16(2) | `p=3`, weight-one unit object, `U*(M)=𝔽₃(1)`, `L=ℚ₃(√−3)`; `d=0` | `#J(ℚ₃)=1<3`, `#J(ℚ₃(√−3))=3`, `#J(ℚ₃(√3))=1` (−3 not a square there); `d=0`: `#J=1=p⁰`, `L=K` | criterion holds; locator §3.6 Lemma 3, p. 10 verified |
| §2.1 ambient category | `ℤ/49` trivial; `𝔽₇(4)` | `ℤ/49` in. `χ⁴`: `3⁴≡4`, image `{1,2,4}`, real cubic kernel field unramified outside 7; excluded by FL weight 4>3, not by kernel field | Checks hold; locator §2.2, p. 5 verified |
| §2.4 numbers through §1.16(3)–(4) | `F=E·ℚ(ζ₇)`; wild and tame cases | `7^(3/2)=18.520<19.02`; `42·6=252≤287<294`; `7^(35/36)=6.6317`; `7^(142/143)=6.9054`; `7^(193/194)=6.9301>6.93`; scalars 1,3,2,6, next 4 | holds; locator §2.4 Lemma 2, p. 6 verified |
| Changed needs and dependency lines | cycle and upward edges | §1.16's needs are Mathlib only; dependency check: 37 roadmaps, 178 edges, 0 problems | no cycle, no upward edge |
| `lowDegreeHodgeVanishing` (headline, unchanged) | ℙ¹ at (1,1); ℙ² at (2,2) | `h¹¹=1` excluded by `i≠j`; `2+2=4>3` excluded; elaborated type equals README §3.2 | unchanged, sound |
| `geometricK3_hasBadWittPrime` (headline, unchanged) | (i,j)=(2,0) | `2≠0`, `2+0≤3`: vanishing gives `h²⁰=0`, K3 gives `h²⁰=1` | contradiction as stated |
| Scope line 586 (C01) | ArithmeticGaloisRepresentations sections listed | scope: §§1.1–1.3, 1.6, 1.9, 2.2; needs and contracts: also §1.16 | small correction |

- Downstream use (changed citation only): §2.4's field `F`, 4 clauses: kernel field `E` of `U` → AGR §1.16(1); field of `U⊕𝔽₇(1)` equals `E·ℚ(ζ₇)` → §1.16(3); `[ℚ(ζ₇):ℚ]=6` → §1.16(4); faithful action of `Gal(F/ℚ)` → §1.16(1).
- Source locators checked against Fontaine93: 7, namely §3.6 Lemma 3 p. 10 (line 363), §2.2 p. 5 (lines 172–183) and §2.4 Lemma 2 p. 6 (lines 198–212), which are the seeded targets the change affects; and, as spot checks, §3.4 p. 9 (line 316), §3.3 Lemma 1 p. 9 (line 312), §2.3 Lemma 1 pp. 5–6 (line 184) and §2.5 Lemma 3 pp. 6–7 (line 220). Schroeer23 Proposition 5.5 (line 658) cites Fontaine's vanishing for its K3 step.
- Library declarations opened at the pin (those on §1.16's needs line): `InfiniteGalois.IntermediateFieldEquivClosedSubgroup` (`Mathlib/FieldTheory/Galois/Infinite.lean`), `IsCyclotomicExtension.Rat.galEquivZMod` (`Mathlib/NumberTheory/NumberField/Cyclotomic/Galois.lean`), `modularCyclotomicCharacter` (`Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean`), `Polynomial.cyclotomic.irreducible_rat` (used in `Mathlib/NumberTheory/NumberField/Cyclotomic/Basic.lean`).
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.16 at this head; its downstream paragraph names this roadmap's §§1.5, 2.1 and 2.4. No other open head of that README (seven checked) defines a §1.16. Its §1.4 states only finite Galois factorisation, not clauses (2)–(4), so the contract did not ask for something already provided.
- Record kept: 0 headings, 0 layers and 0 Lean declarations removed or retitled. All 7 occurrences of `gap:finite-torsion-kernel-dictionary` are replaced and the contract's statement is kept under §1.16's name. The folder on `main` equals the merge base. No file changed outside the roadmap folders.
- Automatic checks: all passed. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (lines 62, 76), nothing else.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory (main; the five open vocabulary hits are broad pull requests on the base roadmap and drop no id cited here). The one shared object, the kernel field of a finite Galois module (base roadmap Layer 2), is owned by ArithmeticGaloisRepresentations, which both cite. Nothing else is shared.
- Source independence: changed passages only. 7 changed lines compared; none carries a source locator, and the restated contract (line 650) shares no wording with Fontaine93 §§2.2 and 3.6. Largest share Fontaine93, as before. Arrangement not compared, since no layer was added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of `hⁱʲ` for `i≠j`, `i+j≤3` on smooth proper schemes with good reduction everywhere (Fontaine93, Theorem 1). Layer 4 is the K3 consequence that Schröer 2023 uses (Proposition 5.5) to show there is no Enriques surface over ℤ. This rests on the README and on Fontaine93 and Schroeer23, both read.

## Not verifiable

- none: every changed passage was checked against the head, the pins or Fontaine93.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The board's design plan for this roadmap still lists `gap:finite-torsion-kernel-dictionary`. At this head the README no longer declares it and cites ArithmeticGaloisRepresentations §1.16 instead.
