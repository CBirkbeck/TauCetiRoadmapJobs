# Review of AnalyticNumberTheoryPartI (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. The change identifies §2.7's quadratic character `η` with ClassFieldTheory §11.3's `η_{E/F}`, read as a ray class character; that section exists at this head and states what §2.7 uses, the identity holds on every case computed, and the dependency check and the elaboration are clean. Accepted, with no findings: one small correction (§2.17a still points to ClassFieldTheory §11.1 for the same `η`) and two format notes, one on untouched text. One licence question carried over from earlier reviews is left for a human.

## C01 — §2.17a still sends the reader to ClassFieldTheory §11.1 for `η`, which that section does not define

§2.17a states `L_f(1,η)=κ_E/κ_F` for the `η` of §2.7 and rests on §2.7. Its needs line (line 1569) names "ClassFieldTheory §11.1 (the character `η` attached by global Artin reciprocity)" as where `η` comes from. §11.1 states the global Artin map and its laws but no quadratic character. After this change, §2.7 identifies `η` with ClassFieldTheory §11.3. A reader of §2.17a who follows its pointer therefore finds no `η`, and the two sections give different sources for the same character. The smallest repair is to add "ClassFieldTheory §11.3 (the quadratic character `η_{E/F}`, as in §2.7)" to the needs line at line 1569, keeping §11.1 for reciprocity. Alternatively, the statement at line 1563 could say that `η` is §2.7's.

## N01 — The ClassFieldTheory supplier contract does not name §11.3

Under `### From ClassFieldTheory` (line 3493), Layer 11 is described only through the global Artin map. A clause such as "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, which §2.7 reads as a ray class character" would list the section that §2.7 now consumes.

## N02 — Untouched text: README lines 159, 1340, 3406 and 3458 against line 165, one supplier section under two labels

This is carried over from the previous review and is not repaired. ImaginaryQuadraticClassNumber's class-number section is cited as "H2.2" in the statement of §0.7, the Check of §2.7, the downstream paragraph and the supplier contract. The needs line of §0.7 cites it as "§2.2". Both labels resolve through that roadmap's label table. Writing §2.2 throughout would spare the reader that detour.

## Previous findings

- The previous review of this folder (at another pull request's head) had no findings and no small corrections. Its one format note, the H2.2/§2.2 labels, is not repaired: the label lines are untouched and unaffected by this change. It is N02 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.7 `ζ_E=ζ_F·L_f(s,η)`, Euler factors (the Check, recomputed) | `E=ℚ(i)/ℚ`, `p=2,3,5` | `p=2`: one prime of norm 2, factor `1−T` both sides, `χ₋₄(2)=0`; `p=3`: `1−T²=(1−T)(1+T)`, `χ₋₄(3)=−1`; `p=5`: `(1−T)²`, `χ₋₄(5)=1` | true |
| B | §2.7 with trivial relative discriminant | `F=ℚ(√−5)`, `E=F(i)`, `𝔭=(2,1+√−5)`, `𝔭₃=(3,1+√−5)` | `D_E=400=20²·N(𝔣)`, so `𝔣=(1)`; `𝔭`, `𝔭₃` non-principal, `η=−1`; both inert in `E/F`: `1−T²=(1−T)(1+T)` | true |
| C | §2.7, real quadratic | `E=ℚ(√5)`, `p=2,5,11` | `2` inert, `χ₅(2)=−1`; `(5)=(√5)²`, factor `1−T`, `χ₅(5)=0`; `11` splits (`4²≡5`), `χ₅(11)=1` | true |
| D | Added sentence: §11.3's `η_{E/F}` "read as a ray class character" | `ℚ(i)`, idele `ϖ₂` | `η₂(2)=1` (`2=N(1+i)`), `η₂(−2)=−1`: idele values depend on the uniformizer; the ray reading gives `η((2))=0`, as §2.7 needs | the qualifier is needed and correct |
| E | §11.3 item 2 feeding "nontrivial" in §2.7 | `ℚ(i)`, ideal `(3)` | kernel of index 2; `η((3))=−1≠1` | true |
| F | "conductor `D_(E/F)`" against ClassFieldTheory §13.1's Check | `ℚ(i)/ℚ` | §13.1 conductor `(4)·∞`; relative discriminant `(4)`: the finite part, as GlobalNumberFields Layer 9's "finite conductor ideal" | consistent |
| G | §2.17a `L_f(1,η)=κ_E/κ_F` (C01) | `E=ℚ(i)`, `F=ℚ` | `L(1,χ₋₄)=π/4`; `κ_{ℚ(i)}=2π·1/(4·2)=π/4`, `κ_ℚ=1` | true |
| H | §2.22a (cites §2.7) gamma correction and log-derivative identity | `g=1`, `E=ℚ(i)`, `Q=4` | `−½logπ+½ψ(½)`, `ψ(½)=−γ−2log2`, gives `−½(γ+log4π)`; `L′/L(0)=−logQ−L′/L(1)` from `L(s)=Q^(½−s)L(1−s)` | true |
| I | §2.31 (seeded sample; §2.31e cites §2.7) | `K=ℚ(i)`: trivial `ρ`, `χ₋₄`, regular | pole orders `1, 0, 1` = `dim V^G`; `L(1,χ₋₄)=π/4≠0`; Kedlaya Thm 22.4 gives order `−(1/|G|)Σχ(g)` | true; locator pp.128–129 right |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | GlobalNumberFields Layer 9 (completed) | yes, `Completed/GlobalNumberFields/README.md` | yes: `HeckeCharacter`, finite order iff factoring through a ray class group, finite conductor ideal, least ray conductor, primitivity | the "read as a ray class character" step |
| §2.7 | ClassFieldTheory §11.1 | yes, on main and at this head | yes: `globalArtinMap`, local compatibility, agreement with `artinHomAway` at unramified primes, arithmetic Frobenius | Artin–Hecke comparison of the route |
| §2.7 | ClassFieldTheory §11.3 | yes, added by this pull request | yes: `η_{E/F}` as Galois and idele class character, a finite-order `HeckeCharacter` (item 2), kernel of index 2, values `±1` at split/inert primes (item 3) | the change's new citation; §11.3 also names §2.7 as a reader |
| §2.7 | ClassFieldTheory §13.1 | yes | yes: the global conductor–discriminant formula (open target), giving the finite conductor of `η` equal to the relative discriminant | unchanged citation |

- Change: README lines 1336 and 1344 only; `Suggested.lean`, `metadata.toml` and the status files have no diff against the merge base. At the merge base the README has 4 layers, and none is removed or retitled. No headings or Lean declarations are removed or added.
- Affected passages read: the sections citing §2.7 (§§2.16, 2.17/2.17a, 2.22, 2.22a, 2.30, 2.31e, 2.39, 2.48 and bundle B4). Only §2.17a gives a source for `η`, and that is C01. §2.22a's "quadratic idele-class character" agrees with §11.3 item 5.
- Source locators checked against the text: 2. Kedlaya's notes Theorems 22.3–22.4, printed p.129, with the definition of the incomplete Artin `L`-function on pp.127–128 (`kedlayaant` lines 5346–5431); Tsimerman, proof of Corollary 3.3, p.384, the Brauer–Siegel step that §2.17a cites (`tsimerman2018` lines 203–236). The other fourteen seeded targets lie outside the changed and affected passages and were not checked this round.
- Cross-roadmap citations resolved: 5. These are the four in the table, plus ExplicitNumberFields §0.4, which takes its `η_K` from §2.7 here and agrees with the change (conductor `4·∞` for `ℚ(i)`).
- Changes outside the folder: none beyond the roadmap folders named as this pull request's own. ClassFieldTheory §11.3, the supplier section cited here, is one of them and is reviewed with that folder.
- Automatic checks: the worker's run passed every check. Its one note, a bare `import Mathlib`, is form and is not raised.
- Dependency check, as run: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line, and §11.3 names §2.7 only as a reader, not as a need.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, all `declaration uses sorry`, one per theorem. The headline theorems are unchanged and present: `landau_siegel_exclusion`, `quadratic_LFunction_one_lower_bound`, `siegel_walfisz`, `frobeniusPrimeCount_lower_thirtyfive_nineteen`. The file is unchanged, so its signatures were not re-compared.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII and ExplicitNumberFields. The one object the change touches is the quadratic character of a quadratic extension. ClassFieldTheory §11.3 owns it, and §2.7 here cites it. ExplicitNumberFields §0.4 takes the CM case from §2.7. The other four state no such character. Neither open pull request that also changes this folder drops an id it cites, and each merges cleanly with this one. Nothing else is shared.

Source independence: changed passages only. 2 passages (the sentence added to §2.7 and the added needs entry) were compared with 0 sources, since neither cites one; §2.7's untouched Neukirch locator is to a text not held. Largest share not recounted, as the change adds no locator. Contents not compared, since no layer is added, removed or reordered.

Research link: §§2.6, 2.7 and 2.17a supply the Artin-conductor and `L(1,·)` inputs to Tsimerman 2018's averaged-Colmez bound on Faltings heights (Theorem 3.2, Corollary 3.3, pp.383–384), used for André–Oort on `A_g`. Layer 0 gives an effective Siegel–Walfisz theorem by excluding Landau–Siegel zeros. This rests on the README and on `tsimerman2018`.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1), the untouched locator of §2.7: a Springer book with no text held.

## Source issues

- none

## For the human reviewers

- Licence, carried over from earlier reviews: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held. Whether those pages are open archives is for a human to settle.
