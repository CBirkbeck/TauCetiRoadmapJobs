# Review of AnalyticNumberTheoryPartI (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `4600424`. I checked the new sentence in §2.7, the two edited *Needs:* lines of §§2.7 and 2.17a, ClassFieldTheory §11.3 as it stands at this head, and the roadmaps on `main` that consume §2.7. §11.3 defines the character the change names and states what §§2.7 and 2.17a use, and the identities hold on every instance computed. There are no findings. There is one small correction: §2.7 calls `D_(E/F)` the conductor of the ray class character, but it is only the finite part. There are two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — In §2.7, `D_(E/F)` is the finite part of the conductor of the ray class character `η`, not the whole conductor

The first sentence of §2.7 (line 1336) calls `η` "the primitive quadratic ray character of conductor `D_(E/F)`". The sentence this change adds says to read §11.3's `η_{E/F}` "as a ray class character". Under that reading the conductor is a modulus with an infinite part. ClassFieldTheory §11.3 item 4 says the conductor contains the real place exactly when `D<0`, and the Check in §13.1 gives `(4)·∞` for `ℚ(i)/ℚ`.

Take §2.7's own Check `E=ℚ(i)`. There, `D_(E/ℚ)=(4)`. The ray class group of modulus `(4)` alone is `(ℤ/4)ˣ/{±1}=1`, so it has no nontrivial character. `χ₋₄` needs the modulus `(4)·∞`.

The README elsewhere writes `𝔣_η` "for the finite conductor" (lines 1656, 1874, 2109), and `L_f(s,η)` sees only the finite part, so no stated result changes. The clause predates this change. Suggested wording: "the primitive quadratic ray class character whose finite conductor is `D_(E/F)` and whose infinite part is the set of real places of `F` that become complex in `E`".

## N01 — The ClassFieldTheory supplier contract does not name §11.3

§§2.7 and 2.17a now cite ClassFieldTheory §11.3, but the paragraph `### From ClassFieldTheory` (line 3493) names Layer 11 only for reciprocity and the Artin–Hecke dictionary. One clause would record the new use: "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, as a Galois character and as an idele class character, with its values at the unramified primes."

## N02 — Untouched text: ImaginaryQuadraticClassNumber's class-number section is cited under two labels

It is "H2.2" at lines 159, 185, 1340 and 3406, and "§2.2" in the *Needs:* line of §0.7 (line 165). Both resolve, because that roadmap's Conventions map H2.1–H2.4 to §§2.1–2.4. Using "§2.2" throughout would spare the reader the detour.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.7 with `η=η_{E/F}` of §11.3, `F=ℚ`, `E=ℚ(i)` | `ℓ=2,3,5` | `ζ_E` factors `1−T`, `1−T²`, `(1−T)²`; `χ₋₄(2)=0`, `χ₋₄(3)=−1`, `χ₋₄(5)=1` (§11.3 item 3: inert gives `−1`, split gives `1`) | agree |
| B | §2.7, conductor clause (C01) | `E=ℚ(i)`, modulus `(4)` against `(4)·∞` | `Cl_(4)(ℚ)=(ℤ/4)ˣ/{±1}=1`; §13.1 Check and §11.3 item 4 give `(4)·∞` | true only as the finite conductor |
| C | §2.7 over `F=ℚ(√5)`, `E=ℚ(ζ₅)` | `𝔭=(2)`; `𝔭∣11`; conductor | `(2)` inert in `F` and in `E` (`f=4`), factor `1−T²` at `N𝔭=4`, `η=−1`; `𝔭∣11` splits, `η=1`; `Q=125/5=25=5·N𝔣`, `N𝔣=5` | agree |
| D | §2.17a over `ℚ` | `ℚ(i)`, `ℚ(√5)` | `κ=π/4=0.785398`, partial sums of `L(1,χ₋₄)` give 0.785398; `κ=2logφ/√5=0.430409=L(1,χ₅)` | agree |
| E | §2.17a, `F=ℚ(√5)`, `E=ℚ(ζ₅)` | `h=1`, `R_E=2logφ`, `w=10`, `d_E=125` | `κ_E=0.339837`, `κ_F=0.430409`, ratio 0.789568; `\|L(1,χ)\|²` for the quartic `χ` mod 5: 0.789568 | agree, positive |
| F | §2.17a's `η` against §11.3 | "attached by global Artin reciprocity" | §11.3 item 1: `η=ε∘globalArtinMap`; item 2: kernel `N(C_E)` of index 2, so `η` is nontrivial | the same character |
| G | §2.7 Check (untouched) against §11.3 item 4 | `D=−4` | `χ₋₄(2)=0`; `η_∞(−1)=sign D=−1=χ₋₄(−1)` | consistent |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, at this head, in Layer 11 (`R27` anchor resolves) | yes: `η_{E/F}` as an idele class character and a finite-order `HeckeCharacter` (item 2); its values at unramified primes (item 3) | the conductor for general `F` comes from §13.1 |
| §2.7 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, `globalArtinMap_ideal` | unchanged |
| §2.7 | ClassFieldTheory §13.1 | yes (`R28` anchor resolves) | yes: the conductor–discriminant formula; for a quadratic extension the finite `f_η=d_(E/F)` | its Check gives `(4)·∞` (C01) |
| §2.7 | GlobalNumberFields Layer 9 | yes, Completed (`R19` anchor resolves) | yes: `HeckeCharacter.ofRayClassCharacter`, the finite-order dictionary | none |
| §2.17a | ClassFieldTheory §11.1 | yes | yes: global Artin reciprocity | gloss reworded |
| §2.17a | ClassFieldTheory §11.3 | yes, at this head | yes: `η_{E/F}`, nontrivial for a field `E` | none |
| §2.17a | LFunctions Layer 5 | yes, on `main` (`R57` anchor resolves) | yes: a nontrivial finite-order Hecke series continued past `Re s=1` | none |
| §2.17 | ClassFieldTheory §11.1 | yes, at this head (Layer 11, "Mathematical interface"; `R27` anchor resolves) | yes: `globalArtinMap`, which attaches `ε_D` to `ℚ(√D)/ℚ` | §2.17's own *Needs:* line is untouched; the changed line is the §2.17a *Needs:* it holds |
| §2.17 | GlobalNumberFields Layer 9 | yes, Completed ("Layer 9: Hecke and ray class characters"; `R19` anchor resolves) | yes: `ε_D` read as a finite-order Hecke (ray class) character | in §2.17's untouched *Needs:* line |
| §2.17 | LFunctions Layer 5 | yes, on `main` (`R57` anchor resolves) | yes: the nontrivial finite-order Hecke series continues to a half-plane containing `Re s=1`, so it is holomorphic at 1 | cited from §2.17a, which §2.17 holds and uses |

- **Change.** 6 lines in `README.md` (3 insertions, 3 deletions): the statement of §2.7, the *Needs:* of §2.7 and the *Needs:* of §2.17a. No heading, layer or Lean declaration is added or removed. The folder is byte-identical to its version at the head of #6292.
- **Elaboration.** `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`. The change does not touch `Suggested.lean`.
- **Dependency check.** It prints `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- **Automatic checks.** All passed. The one note, a bare `import Mathlib`, is about form and is not raised. The citation resolver flagged eight names in untouched text; all are declared in `Suggested.lean` (`BeurlingPrimeSystem.pnt_iff_integerCount`, and the `atkinson` and `zetaSecondMoment` namespaces).
- **Source locator checked: 1.** Tsimerman [64], proof of Corollary 3.3, printed p. 384 (`tsimerman2018` lines 211–236). It bounds `L(1,ρ)` through Brauer induction and Brauer–Siegel, as §2.17a says.
- **Library at the pin.** Tau Ceti `TauCeti.NumberField.dedekindZeta_eq_riemannZeta_mul_LFunction` (`NumberTheory/NumberField/Quadratic/DedekindZeta.lean`) proves the case over `ℚ` only. `Algebra.IsQuadraticExtension.quadraticCharacter` (`FieldTheory/Galois/Basic.lean`) is the map `Gal(E/F)→ℤˣ`. Neither states §2.7 over a general `F`.
- **Consumers.** ExplicitNumberFields §0.4 (lines 424–429) and RieszSumsOverPrimesAndExceptionalZeros (lines 838–842) read §2.7's `η` as the quadratic character of the extension. That agrees with the identification this change adds.
- **Seeded sample.** None of the 15 sampled targets lies in, or depends on, the changed lines of §§2.7 and 2.17a, so none was re-verified in this review of the change.

Downstream use: ExplicitNumberFields §0.4, `L(1,η_K)=κ_K/κ_{K⁺}>0` for a CM field `K`, 4 clauses: `η_K` → §2.7 with ClassFieldTheory §11.3; `ζ_K=ζ_{K⁺}L(s,η_K)` → §2.7; `κ_K,κ_{K⁺}>0` → §2.5; holomorphy at 1 → §2.3a and LFunctions Layer 5.

Previous findings. The previous review read #6696 at `3ec8b4d`. Its R01, R02, C01–C04 and N01 concern §§0.1, 1.4e, 1.6a, 1.7a, 1.7b, 2.3a, 2.42a and reference [117] as #6696 changes them. This head carries none of those changes: it has no heading 1.4e, 1.6a, 1.7a, 1.7b or 2.42a. So they do not apply here. Its N02 (H2.2 against §2.2) is not repaired and is untouched text; it appears above as N02. An earlier review of #6292, which carries this same text, noted that the ClassFieldTheory contract does not name §11.3; that note is N01 above.

Overlap check: I read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII and ExplicitNumberFields, together with ClassFieldTheory §11.3 at this head. The only object the change touches is the quadratic character of a quadratic extension. Its owner is ClassFieldTheory §11.3, added by this pull request. ExplicitNumberFields §0.4 and RieszSums consume it through §2.7, and nothing else is shared. The other open pull requests that change this folder (#3027, #5417, #6292, #6696) merge cleanly with this one. None of them drops an id that this README cites.

Source independence: changed passages only. I compared 3 changed lines with 1 held source (`tsimerman2018`) and with the supplier's text (ClassFieldTheory §11.3). They share no wording beyond notation. The changed lines carry no source locator, so no source has a share. I did not compare tables of contents, since no layer is added, removed or reordered.

Research link: §§2.7 and 2.17a are the residue-quotient step that Tsimerman (2018) uses in the proof of Corollary 3.3: the bound on `L(1,ρ)` behind André–Oort for `A_g`, on top of the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi-Pera and Yuan–Zhang. This rests on the README's §2.17a and `tsimerman2018`, pp. 383–384.

## Not verifiable

- Milne, *Class Field Theory*, V Proposition 5.2, Theorem 5.3 and Example 3.11 (the source of ClassFieldTheory §11.3): no text held. That source belongs to the review of ClassFieldTheory.
- Neukirch [98], Chapter VII §10, Definition (10.1) (§2.7's locator, untouched): a Springer book, not held.
- [73], equations (2-1)–(2-7) (§2.17a's locator, untouched): not in the sources cache, and not opened.

## Source issues

- none

## For the human reviewers

- none
