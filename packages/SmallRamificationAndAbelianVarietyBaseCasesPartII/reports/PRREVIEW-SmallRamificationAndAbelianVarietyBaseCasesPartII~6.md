# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #4867 at 3e2190b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `a0d9a08`. The folder's text is the one the previous review read; what was checked again at this head is the supplier it now cites, ArithmeticGaloisRepresentations §1.16, the three Fontaine locators of the sections whose needs lines changed, the dependency direction, the elaboration and the pull request's text. §1.16 states every clause of the former kernel-field contract (finite Galois kernel field, the fixed-point criterion in both directions, the compositum, `ℚ(ζ₇)` of degree 6 with group `(ℤ/7)ˣ`), for any field and any finite abelian group, and needs only Mathlib. Accepted with one small correction and no format notes; one bookkeeping fact is left for the human reviewers.

## C01 — The scope paragraph still lists ArithmeticGaloisRepresentations' share without §1.16

A reader who looks up the owner of the kernel fields used in §§1.5, 2.1 and 2.4 does not find it under "Scope and ownership". The sentence "Continuous representation operations, restrictions and global unramifiedness belong to ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" (README, Scope and ownership, line 586) predates the change, while the changed needs lines (206, 298, 362), the two dependency paragraphs (270, 444) and the supplier contract (line 650) now also cite §1.16. Would add "and kernel fields of finite torsion representations" to that sentence, with "1.16" in its list.

## Verified sound

Previous review (at `ad68709`), remark by remark:

- C01 (scope line 586 without §1.16): not repaired; the sentence is unchanged. Raised again above as C01; it does not block.
- C02 (title said 24 gaps, description 25): repaired. Title and description both say 26, and the head agrees: 25 gap slugs disappear from the READMEs of 17 roadmaps, and one further contract (`gap:cyclic-local-degrees`) is no longer declared; `gap:integral-enormity` is gone from AbelianSurfacesModularity.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Contract line 650 ↔ ArithmeticGaloisRepresentations §1.16(2), "G(E) fixes U iff L⊆E" | `K=ℚ`, `U=𝔽₇(1)`; `E=ℚ(√−7)`, `E=ℚ(ζ₇)` | `ℚ(√−7)`: image of `G_E` is `{1,2,4}≠1` and `ℚ(ζ₇)⊄E`, both sides false. `ℚ(ζ₇)`: trivial image, `L⊆E`, both true | iff holds both ways |
| §1.16(3), compositum | `𝔽₇(1)⊕𝔽₇(2)` | `L=ℚ(ζ₇)` degree 6; `L′=ℚ(ζ₇+ζ₇⁻¹)` degree 3 (squares `{1,2,4}`); `LL′=ℚ(ζ₇)`, degree 6 not 18 | holds |
| §1.16(4), `ℚ(ζ₇)` | powers of 3 mod 7 | `3ⁱ=1,3,2,6,4,5`, order 6: `(ℤ/7)ˣ` cyclic of order 6 `=deg Φ₇` | holds |
| §1.16(1), degenerate | `U=0`; trivial action | `H=G_F`, `L=F`, degree 1, `Gal(L/F)=1` faithful | holds |
| Generality: contract (char 0, finite abelian p-group) vs §1.16 | `K=Frac W(k)` of §1.5; `K=ℚ` of §2 | §1.16 takes any field and finite abelian `U`; char 0 gives `F^s=F̄`, so "every algebraic E/K" is covered | supplier at least as general |
| §1.5 with §1.16(2) | `p=3`, weight-one unit object, `L=ℚ₃(√−3)`; `d=0` | `#J(ℚ₃)=1<3`, `#J(L)=3`; `d=0`: `#J=1=p⁰`, `L=K` | criterion holds; Fontaine93 §3.6 Lemma 3, printed p. 10 |
| §2.1 ambient category | `𝔽₇(4)` | `3⁴≡4 mod 7`, image `{1,2,4}`: kernel field real cubic, unramified outside 7; excluded by weight 4>3, not by the kernel field | Checks hold; Fontaine93 §2.2, printed p. 5 |
| §2.4 through §1.16(3)–(4) | `F=E·ℚ(ζ₇)` | `7^(3/2)=18.520`; `7^(35/36)=6.6317<6.93`; `7^(193/194)=6.9301>6.93`; scalars `1,3,2,6`, next `3⁴=4` | holds; Fontaine93 §2.4 Lemma 2, printed p. 6 |
| Changed needs and dependency lines | cycle and upward edges | §1.16 needs Mathlib only; dependency check: 36 roadmaps, 164 edges, 0 problems | no cycle, no upward edge |
| Scope line 586 (C01) | sections of ArithmeticGaloisRepresentations listed | scope: §§1.1–1.3, 1.6, 1.9, 2.2; needs and contract: also §1.16 | small correction |

- Downstream use (changed citation only): the field `F` of §2.4, 4 clauses: kernel field `E` of `U` → ArithmeticGaloisRepresentations §1.16(1); field of `U⊕𝔽₇(1)` is `E·ℚ(ζ₇)` → §1.16(3); `[ℚ(ζ₇):ℚ]=6` → §1.16(4); `Gal(F/ℚ)` acts faithfully → §1.16(1).
- Source locators checked against Fontaine93: 3, the seeded targets the change affects: §3.6 Lemma 3 (Fontaine93 line 363, printed p. 10), §2.2 (line 172, printed p. 5), §2.4 Lemma 2 (lines 198–212, printed p. 6). The other seeded targets lie in text the change neither touches nor affects.
- Library declarations opened at the pin (the needs line of §1.16): `InfiniteGalois.IntermediateFieldEquivClosedSubgroup` (`Mathlib/FieldTheory/Galois/Infinite.lean`), `IsCyclotomicExtension.Rat.galEquivZMod` (`Mathlib/NumberTheory/NumberField/Cyclotomic/Galois.lean`), `Polynomial.cyclotomic.irreducible_rat` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean`), `modularCyclotomicCharacter` (`Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean`).
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.16 at this head (its text is unchanged since the previous review's head); its downstream paragraph names this roadmap's §§1.5, 2.1 and 2.4.
- Record kept: no heading, layer or Lean declaration removed or retitled; `Suggested.lean` unchanged; no file changed outside the roadmap folders of the pull request.
- Automatic checks: all passed. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (`lowDegreeHodgeVanishing`, `geometricK3_hasBadWittPrime`), nothing else; no `set_option`, no sorry'd data.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeTheory; the kernel field of a finite Galois module is owned by ArithmeticGaloisRepresentations §1.16, which this roadmap cites; nothing else shared. The other open pull request that changes this roadmap (general perfect residue fields in p-adic Hodge theory) merges cleanly with this head.
- Source independence: changed passages only; 7 changed lines compared with 1 source (Fontaine93 §§2.2, 2.4, 3.6), none shared; largest share Fontaine93; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of `hⁱʲ` for `i≠j`, `i+j≤3` on smooth proper schemes over ℤ (Fontaine93, Theorem 1); Layer 4 is the K3 consequence that Schröer 2023 uses to exclude Enriques surfaces over ℤ. Rests on the README and on Fontaine93, read.

## Not verifiable

- none: every changed passage was checked against the head, the pins or Fontaine93.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The board's design plan for this roadmap still lists `gap:finite-torsion-kernel-dictionary`; at this head the README no longer declares it and cites ArithmeticGaloisRepresentations §1.16 instead.
