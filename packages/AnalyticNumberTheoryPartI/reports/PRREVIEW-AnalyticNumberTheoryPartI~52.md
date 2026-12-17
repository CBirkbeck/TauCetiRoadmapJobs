# Review of AnalyticNumberTheoryPartI (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `4600424`. I checked the sentence added to §2.7, the edited *Needs:* lines of §§2.7 and 2.17a, ClassFieldTheory §11.3 as this pull request adds it, and the sections and roadmaps that consume §2.7; §11.3 defines the character the change names, and the factorization and the residue quotient hold on every instance computed. There are no findings. There is one small correction (in §2.7, `D_(E/F)` is only the finite part of the conductor of the ray class character) and two format notes, one on untouched text; nothing is left for a human to decide.

## C01 — In §2.7, `D_(E/F)` is the finite part of the conductor of the ray class character `η`, not the whole conductor

The first sentence of §2.7 (line 1336) calls `η` "the primitive quadratic ray character of conductor `D_(E/F)`", and the sentence this change appends says to read §11.3's `η_{E/F}` "as a ray class character". A reader who takes both literally looks for `η` on the ray class group of the modulus `D_(E/F)` and, in general, finds no such character there: the conductor of a ray class character is a modulus with an infinite part.

For §2.7's own Check `E=ℚ(i)`, `D_(E/ℚ)=(4)` and the ray class group of the modulus `(4)` alone is `(ℤ/4)ˣ/{±1}=1`, which has no nontrivial character; `χ₋₄` lives on the modulus `(4)·∞`. ClassFieldTheory §11.3 item 4 says the same: the conductor has finite part `(D)` and contains the real place exactly when `D<0`. For `ℚ(ζ₈)/ℚ(√2)` the finite part is `(√2)²` of norm `256/64=4`, and both real places of `ℚ(√2)` belong to the conductor.

`L_f(s,η)` sees only the finite part, and the README elsewhere says "finite conductor" (line 1457), so no stated result changes; the clause predates this change. Suggested wording: "the primitive quadratic ray class character whose conductor has finite part `D_(E/F)` and infinite part the real places of `F` that become complex in `E`".

## N01 — The ClassFieldTheory supplier contract does not name §11.3

§§2.7 and 2.17a now cite ClassFieldTheory §11.3, but the paragraph under `### From ClassFieldTheory` (line 3493) names Layer 11 only for reciprocity and the Artin–Hecke dictionary. One clause would record the new use, for example: "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, as a Galois character and as an idele class character, with its values at the unramified primes."

## N02 — Untouched text: ImaginaryQuadraticClassNumber's class-number section is cited under two labels

In `README.md` it is "H2.2" in the Check of §2.7 (line 1340) and in the supplier paragraph (line 3458), and "§2.2" in the *Needs:* line of §0.7 (line 165). Both resolve, since that roadmap's Conventions map H2.1–H2.4 to §§2.1–2.4; "§2.2" throughout would spare the reader the detour.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.7 with `η=η_{E/F}` of §11.3, `F=ℚ`, `E=ℚ(i)` | `ℓ=2,3,5` | `ζ_E` factors `1−T`, `1−T²`, `(1−T)²`; `ζ_ℚ·L` factors `(1−T)·1`, `(1−T)(1+T)`, `(1−T)(1−T)` from `χ₋₄=0,−1,1` | agree |
| B | §2.7 over `F=ℚ(√2)`, `E=ℚ(ζ₈)` | `𝔭=(3)`; `𝔭∣7`; `𝔭=(√2)` | `(3)` inert in `F`, `N𝔭=9`, splits in `E` (`f=2,g=2`): `(1−T)²`, `η=1`; `𝔭∣7` inert in `E`: `1−T²`, `η=−1`; `(√2)` ramified: `1−T`, `η=0` | agree with §11.3 item 3 |
| C | §2.7, conductor clause (C01) | `ℚ(i)/ℚ`: modulus `(4)` against `(4)·∞`; `ℚ(ζ₈)/ℚ(√2)` | `Cl_(4)(ℚ)=1`; §11.3 item 4 gives `(4)·∞`; `N D_(E/F)=256/8²=4`, two real places ramify | true only as the finite conductor |
| D | §2.17a over `ℚ` | `ℚ(i)`, `ℚ(√−3)` | `κ_E=2π·1/(4·2)=π/4=L(1,χ₋₄)`; `2π/(6√3)=π/(3√3)=L(1,χ₋₃)`; `κ_ℚ=1` | agree, positive |
| E | §2.17a, `F=ℚ(√2)`, `E=ℚ(ζ₈)` | `h=1`, `R_E=2log(1+√2)`, `w=8`, `d_E=256` | `κ_E=(2π)²·1.76275/(8·16)=0.54368`; `κ_F=4·0.881374/(2√8)=0.623225`; ratio 0.87236; `L(1,χ₋₄)L(1,χ₋₈)=(π/4)(π/(2√2))=0.872358` | agree, positive |
| F | §2.17a's `η` ("attached by global Artin reciprocity") against §11.3 | field `E`; `E=F×F` | §11.3 item 1: `η=ε∘globalArtinMap`; item 2: kernel `N(C_E)` of index 2, so nontrivial; for `F×F` trivial, excluded by "quadratic extension" | the same character |
| G | §2.7 Check (untouched) against §11.3 item 4 | `D=−4` | `χ₋₄(2)=0` at the ramified prime; `η_∞(−1)=sign D=−1=χ₋₄(−1)` | consistent |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, at this head, in Layer 11 (the `R27` anchor resolves) | yes: `η_{E/F}` as an idele class character and a finite-order `HeckeCharacter` (item 2), values at unramified primes (item 3) | conductor for general `F` from §13.1 |
| §2.7 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap` and its ideal form | unchanged |
| §2.7 | ClassFieldTheory §13.1 | yes (the `R28` anchor resolves) | yes: conductor–discriminant, the contract's `f_η=D_(E/F)` for quadratic `E/F` | finite part (C01) |
| §2.7 | GlobalNumberFields Layer 9 | yes, Completed (the `R19` anchor resolves) | yes: the Hecke and ray class character carriers | unchanged |
| §2.17a | ClassFieldTheory §11.1 | yes | yes: global Artin reciprocity | gloss reworded |
| §2.17a | ClassFieldTheory §11.3 | yes, at this head | yes: `η_{E/F}`, nontrivial for a field `E` | none |
| §2.17a | LFunctions Layer 5 | yes, on `main` (the `R57` anchor resolves) | yes: continuation of a nontrivial finite-order Hecke series past `Re s=1` | unchanged |
| §2.17 | ClassFieldTheory §11.1 | yes, in Layer 11 (the `R27` anchor resolves) | yes: global Artin reciprocity, which attaches `ε_D` to `ℚ(√D)/ℚ` | §2.17's own *Needs:* line, untouched; the §2.17a label under this heading cites it too |
| §2.17 | ClassFieldTheory §11.3 | yes, at this head | yes: `η_{E/F}`, which for `F=ℚ`, `E=ℚ(√D)` is `ε_D` (values `π/4` at `D=−4`, `π/(3√3)` at `D=−3`) | cited by the §2.17a label under this heading (the changed line) |
| §2.17 | GlobalNumberFields Layer 9 | yes, Completed (the `R19` anchor resolves) | yes: the Hecke and ray class character carriers for `ε_D` | §2.17's own *Needs:* line, untouched |
| §2.17 | LFunctions Layer 5 | yes, on `main` (the `R57` anchor resolves) | yes: continuation of a nontrivial finite-order Hecke series past `Re s=1` | cited by the §2.17a label under this heading; unchanged |

- **Change.** 6 lines of `README.md` (3 insertions, 3 deletions): the statement of §2.7 and the *Needs:* lines of §§2.7 and 2.17a. No heading, layer or Lean declaration added or removed; the layers of the README at the merge base are all kept with their titles.
- **Elaboration.** `lake env lean` on `Suggested.lean`: exit 0, 63 warnings, each `declaration uses sorry`. The change does not touch the file.
- **Dependency check.** Output: `depcheck: 38 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks.** All passed; the note on the bare `import Mathlib` is form and not raised. Eight Lean names the citation resolver listed lie in untouched text (the `atkinson`, `zetaSecondMoment` and `BeurlingPrimeSystem` namespaces of `Suggested.lean`).
- **Source locator checked: 1.** Tsimerman [64], proof of Corollary 3.3, printed p. 384 (`tsimerman2018` lines 212–236): Brauer induction and Brauer–Siegel bound `L(1,ρ)`, as §2.17a's untouched source line says.
- **Cross-roadmap citations resolved: 7** (the table above; its four §2.17 rows are the citations under that heading, §2.17a's among them, read against the same sections). Dependents of §§2.7 and 2.17a inside the README (§§2.16, 2.17, 2.22, 2.22a, 2.30, 2.31e, 2.39, 2.48) use the factorization or the quotient, which the change leaves as they were.
- **Consumers.** ExplicitNumberFields §0.4 (lines 425–429) reads §2.7's `η` as the quadratic character of `K/K⁺`, in agreement with the identification added.
- **Seeded sample.** None of the 15 sampled targets lies in §§2.7 or 2.17a or has either in its *Needs:* line, so none falls in the changed or affected text.

Downstream use: ExplicitNumberFields §0.4, `L(1,η_K)=κ_K/κ_{K⁺}>0` for a CM field `K`, 4 clauses: `η_K` → §2.7 with ClassFieldTheory §11.3; `ζ_K=ζ_{K⁺}L(s,η_K)` → §2.7; `κ_K,κ_{K⁺}>0` → §2.5; holomorphy at 1 → §2.3a and LFunctions Layer 5.

Previous findings. The previous review read this same head and had no finding. Its C01, N01 and N02 are not repaired (the head is unchanged) and stand above under the same numbers.

The pull request's text. The description's line for this folder ("AnalyticNumberTheoryPartI §§2.7 and 2.17a … cite ClassFieldTheory §11.3") matches the diff; it says the roadmap is revised, no section is removed or renumbered and no supplier roadmap is added (ClassFieldTheory was a supplier already).

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII, ExplicitNumberFields; the one object the change touches, the quadratic character of a quadratic extension, is owned by ClassFieldTheory §11.3 (added by this pull request) and consumed here; nothing else shared. The other open pull requests that change this folder (#3027, #5417, #6696) merge cleanly with this head, as the description's shared-folder list says, and none drops an id this README cites.

Source independence: changed passages only; 3 changed passages compared with 1 source (`tsimerman2018`) and with ClassFieldTheory §11.3, none shared beyond notation; the changed lines add no source locator, so no source has a share; contents not compared, since no layer is added, removed or reordered.

Research link: §§2.7 and 2.17a give the quadratic case of the bound on `L(1,ρ)` in the proof of Corollary 3.3 of Tsimerman (2018), the step behind André–Oort for `A_g`; rests on the README's §2.17a and `tsimerman2018`, pp. 383–384.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1) (§2.7's locator, untouched): no text held.
- [73], equations (2-1)–(2-7) (§2.17a's locator, untouched): not in the sources cache; not opened.
- Milne, *Class Field Theory* (the source of ClassFieldTheory §11.3): no text held; it belongs to the review of that folder.

## Source issues

- none

## For the human reviewers

- none
