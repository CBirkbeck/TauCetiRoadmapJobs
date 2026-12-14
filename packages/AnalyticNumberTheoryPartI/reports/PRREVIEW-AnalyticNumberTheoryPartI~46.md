# Review of AnalyticNumberTheoryPartI (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The change identifies §2.7's quadratic character `η` with ClassFieldTheory §11.3's `η_{E/F}`, read as a ray class character, and adds §11.3 to §2.7's needs; §11.3 exists at this head and states what §2.7 uses, the factorization holds on every case computed, the sections that rest on §2.7 agree with it, and the dependency check and the elaboration are clean. Accepted, with no findings: one small correction (§2.17a still points to ClassFieldTheory §11.1 for the same `η`) and two format notes, one on untouched text. One licence question carried over from earlier reviews is left for a human.

## C01 — §2.17a still sends the reader to ClassFieldTheory §11.1 for `η`, which that section does not define

§2.17a states `L_f(1,η)=κ_E/κ_F` for the `η` of §2.7 and rests on §2.7. Its needs line (line 1569) gives "ClassFieldTheory §11.1 (the character `η` attached by global Artin reciprocity)" as the place of `η`. §11.1 states the global Artin map and its laws, and no quadratic character; after this change §2.7 takes `η` from ClassFieldTheory §11.3. A reader of §2.17a who follows its pointer finds no `η`, and the two sections name different sources for one character. The smallest repair: add "ClassFieldTheory §11.3 (the quadratic character `η_{E/F}`, as in §2.7)" to the needs line at line 1569 and keep §11.1 for reciprocity; or say at line 1563 that `η` is §2.7's.

## N01 — The ClassFieldTheory supplier contract does not name §11.3

Under `### From ClassFieldTheory` (line 3493), Layer 11 is described through the global Artin map only. A clause such as "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, which §2.7 reads as a ray class character" would list the section §2.7 now consumes.

## N02 — Untouched text: README lines 159, 1340, 3406 and 3458 against line 165, one supplier section under two labels

ImaginaryQuadraticClassNumber's class-number section is "H2.2" in the statement of §0.7, the Check of §2.7, the paragraph on what stands before this part and the supplier contract, and "§2.2" in the needs line of §0.7. Both resolve through that roadmap's label table; one label throughout would spare the reader the detour.

## Previous findings

- The previous review (of this pull request at an earlier head; this folder is unchanged since) had no findings. Its small correction on §2.17a is not repaired: line 1569 reads as before; it is C01 above. Its format note on the supplier contract is not repaired (line 3493 unchanged; N01). Its format note on the H2.2/§2.2 labels is not repaired, in untouched text the change does not affect (N02).

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.7 `ζ_E=ζ_F·L_f(s,η)`, Euler factors over `ℚ` | `E=ℚ(√−3)`, `p=2,3,7` | `2` inert: `1−T²=(1−T)(1+T)`, `χ₋₃(2)=−1`; `3` ramified: `1−T` both sides, `χ₋₃(3)=0`; `7` split: `(1−T)²`, `χ₋₃(7)=1` | true |
| B | §2.7 with trivial relative discriminant; added sentence "read as a ray class character" | `F=ℚ(√3)`, `E=ℚ(ζ₁₂)`, primes `(1+√3)`, `(√3)`, `(4±√3)` | `disc E=144=12²`, so `D_(E/F)=(1)`; `2`, `3` have `e=2,f=2` in `E`: both primes inert, `1−T²`; generators of norm `−2`, `−3`, narrow class nontrivial, `η=−1`; `4±√3` totally positive, `13≡1 mod 12` split, `η=1` | true; `η` is the narrow class character, as §11.3 item 5 |
| C | Added sentence: the idele character needs the ray reading at ramified primes | `ℚ(i)`, place 2 | `η₂(2)=1` (`2=N(1+i)`), `η₂(−2)=−1` (`−1` not a norm from `ℚ₂(i)`, §11.3 Check): the value at a uniformizer is not defined; the ray character gives `η((2))=0`, as the factor `1−T` needs | qualifier needed and correct |
| D | §11.3 item 2 against "nontrivial finite-order Hecke character" | `ℚ(i)`, ideal `(3)` | kernel of index 2 on `C_F`; `η((3))=χ₋₄(3)=−1≠1`; order 2 | true |
| E | "conductor `D_(E/F)`" against ClassFieldTheory §13.1 and §11.3 item 4 | `ℚ(√−3)/ℚ`, `ℚ(√5)/ℚ` | item 4: finite part `(D)`: `(3)`, `(5)`; real place in the conductor iff `D<0`; relative discriminants `(3)`, `(5)` | consistent |
| F | §2.17a `L_f(1,η)=κ_E/κ_F` (C01) | `E=ℚ(√−3)`, `F=ℚ` | `L(1,χ₋₃)=π/(3√3)`; `κ_E=2π·h/(w√3)=2π/(6√3)=π/(3√3)`, `κ_ℚ=1` | true |
| G | §2.30 (seeded; needs §2.7): sign of the quadratic Gauss sum | `D=−4`, `D=−3` with `R=1` | `i−(−i)=2i=i·4^(1/2)`; `1+2e(1/3)=1+(−1+i√3)=i√3=i·3^(1/2)·ε₋₃(1)` | true |
| H | §2.48 (seeded; needs §2.7): split primes outside an exception set | statement against the source's Lemma 4.3; `X<4` | source: `(1/8)π_k(Y/2)`, `σ₁=max(1−ε₁/(4c),1/2)`, `|E|≪Disc(k)^ε₁X^ε₁`, zeros with `|Im ρ|≤X^(1/2)`: all four agree; `X<4`: no `Y`, only the bound on `|E|` remains, as the README says | true; the source's proof uses §2.7's `ζ_F/ζ_k=L(s,χ_{F/k})` with conductor the relative discriminant |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | GlobalNumberFields Layer 9 (completed) | yes | yes: the carrier `HeckeCharacter`, finite order iff factoring through a ray class group, conductor and primitivity | the step "read as a ray class character" |
| §2.7 | ClassFieldTheory §11.1 | yes, on main and at this head | yes: `globalArtinMap`, its local compatibility, the ideal-theoretic Artin map at unramified primes | the Artin–Hecke comparison of the route |
| §2.7 | ClassFieldTheory §11.3 | yes, added by this pull request | yes: `η_{E/F}` as Galois and idele class character, a finite-order `HeckeCharacter` with kernel of index 2 (item 2), `±1` at split and inert primes (item 3), the case `F=ℚ` equal to `χ_D` (item 4) | the new citation; §11.3 names §2.7 only as a reader, so no cycle |
| §2.7 | ClassFieldTheory §13.1 | yes | yes: the global conductor–discriminant formula, an open target there, giving the finite conductor of `η` equal to the relative discriminant | unchanged citation |

- Change: README lines 1336 and 1344 only; `Suggested.lean` and the other files of the folder have no diff against the merge base. The README at the merge base has 4 layers; none is removed, retitled or added; no heading or Lean declaration is removed or added.
- Affected passages read: the sections that need §2.7 (§§2.16, 2.17, 2.17a, 2.22, 2.22a, 2.30, 2.31e, 2.39, 2.48 and bundle B4). Only §2.17a names a source for `η` (C01).
- Source locators checked against the text: 1 of the seeded sample in changed or affected text: Lemke Oliver–Wang–Wood, Lemma 4.3 with Lemma 4.1 and Theorem 4.2 (`loww2025` lines 950–1064, the arXiv version). The seeded targets outside the changed and affected passages (§§0.9, 0.15, 0.23, 1.1, 1.3, 1.4, 2.2a, 2.3, 2.24, 2.25, 2.34, 3.12) were not checked: a review of the change.
- Cross-roadmap citations resolved: 4, the rows of the table above.
- Changes outside the folder: only the roadmap folders named as this pull request's own. ClassFieldTheory §11.3 is among them and is reviewed with that folder.
- The pull request's text: its description says that §2.7 of this roadmap identifies its quadratic character with ClassFieldTheory §11.3 and adds the citation to the needs line; the head shows exactly that. No sentence about this folder is contradicted.
- Automatic checks: every check of the worker's run passed; its one note, a bare `import Mathlib`, is form and is not raised. Dependency check as run: `depcheck: 26 roadmaps, 113 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`. The file is unchanged against the merge base, so the headline theorems, the signatures and the one-tactic probe were not redone.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII, ExplicitNumberFields; the one object the change touches, the quadratic character of a quadratic extension, is owned by ClassFieldTheory §11.3 and cited from §2.7 here; ExplicitNumberFields §0.4 takes the CM case, as §11.3 records; nothing else shared. The two other open pull requests that change this folder merge cleanly with this one and drop no id it cites.

Source independence: changed passages only: 2 passages (the sentence added to §2.7 and the added needs entry) compared with 0 sources, since neither cites one, and §2.48's proof plan compared with `loww2025` Lemma 4.3, none shared; largest share not recounted (the change adds no locator); contents not compared (no layer added, removed or reordered).

Research link: §§2.6, 2.7 and 2.17a supply the Artin-conductor and `L(1,·)` inputs of Tsimerman 2018's bound on Faltings heights of CM abelian varieties (Theorem 3.2, Corollary 3.3), used for André–Oort for `A_g`; §2.48 is Lemma 4.3 of Lemke Oliver–Wang–Wood 2025 on 3-torsion in class groups. Rests on the README and on `loww2025`.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1), the untouched locator of §2.7: a Springer book, no text held.
- §2.48's pages "pp.20–22" of the Forum Math. Pi version: the text held is the arXiv version, where Lemma 4.3 and its proof stand on printed pp.19–20; the lemma number agrees, the published pagination was not read.
- §2.30's locator in Zagier [71]: untouched and not opened this round.

## Source issues

- **Misprint** in loww2025 at Lemma 4.3, proof, printed p.19 (arXiv version): the source says the proof sets σ₁ to 1−ε₁/4c "as in the statement"; it should be the maximum of that number and 1/2, as the statement has; affects nothing.
- **Gap** in loww2025 at Lemma 4.3, proof, printed p.20 (arXiv version): the source says the Perron integrand is absolutely integrable on every vertical line; it should be on lines avoiding the zeros and trivial zeros, where the integrand has poles; affects the proof.

## For the human reviewers

- Licence, carried over from earlier reviews: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether those pages are open archives is for a human.
