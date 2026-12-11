# Review of AnalyticNumberTheoryPartI (pull request #3027 at a918dfc)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 111 lines changed since `7633b39`, all of which arrived by merging `main`. Changes are needed for one reason: `main` now states Linnik's theorem as §1.10 with `linnik_least_prime`, and this pull request still adds the same theorem as §1.7b with `exists_prime_modEq_le`, so Layer 1 states one theorem twice and neither section mentions the other. The other merged passages (§1.10 itself, the Hadamard step of §0.34c, the corrected Bombieri locator of §0.6) are sound. There is one small correction to the description and two format notes carried over, none blocking; one licence question remains for a human.

## R01 (P2) — Linnik's theorem is now stated twice in Layer 1, as §1.7b and as §1.10, with two `sorry` declarations

An implementer finds two targets for one theorem and cannot tell which the roadmap asks for, and a consumer cannot tell which to cite: at this head ThetaChainsOnDefiniteUnitaryGroups 2.7 and RieszSumsOverPrimesAndExceptionalZeros 1.7b cite §1.7b, while GaloisSectionsPadicPeriodMaps cites §1.10. The roadmap also disagrees with itself about the owner: the scope paragraph (line 3542) says this part owns "Linnik's theorem (§1.7b)", the list of downstream consumers (line 3520) gives "Linnik's theorem (§1.10)", and the module docstring of `Suggested.lean` lists the theorem twice (lines 27 and 29).

The two statements are the same theorem. §1.7b (line 1075): an absolute `A>0` with a prime `p≡a (mod q)`, `p≤q^A`, for every `q≥3` and `a` coprime to `q`. §1.10 (line 1170): absolute `C,L>0` with `p≤C m^L` for every `m≥2` and `gcd(a,m)=1`. From §1.7b take `L=A` and `C=max(1,3·2^(−A))`: for `m≥3` this is `p≤m^A`, and for `m=2` every odd class contains 3. From §1.10, with `C≥1` without loss, `C q^L=q^(L+log C/log q)≤q^(L+log C/log 3)` for `q≥3`, so `A=L+log C/log 3` (for `C=10`, `L=15`: `A≈17.1`). An integer `a` and its residue in `[0,m)` give the same class and the same coprimality. Each Lean statement therefore follows from the other in a few lines. What differs is only the route: §1.7b keeps a possible exceptional zero and uses the repulsion of §1.7a, §1.10 uses the exception-free region of §0.6. §1.10 is on `main` and stays under its id.

The smallest repair keeps §1.7b as what it adds, the classical route. Open §1.7b by saying that its statement is the theorem of §1.10 in the equivalent form above, and that the section gives the second route, which does not use §0.34; remove `exists_prime_modEq_le` from `Suggested.lean` (or, if you keep it as a sanity check of the two forms, say so in its docstring) and the first of the two mentions in the module docstring; and make the scope paragraph name §1.10 for the theorem and §1.7b for the route. The last Check of §1.10 ("the classical route then needs the Deuring–Heilbronn repulsion") can then point to §§1.7a–1.7b. The description's clauses on §1.7b and on `exists_prime_modEq_le` follow the choice.

## C01 — The description does not name §§1.6a and 2.42a, which this pull request adds here

The description names, for this roadmap, §§1.4e, 1.7a and 1.7b and the two declarations `deuring_heilbronn_repulsion` and `exists_prime_modEq_le`. Against `main` the head also adds §1.6a (conjugate characters, reflection and the half-plane form) and §2.42a (the generalized Riemann hypothesis for ray-class characters of every modulus and for algebraic Hecke characters); the full description, read this round to its end, mentions neither. One clause would complete it, for example "AnalyticNumberTheoryPartI also receives §1.6a and §2.42a, the forms of the generalized Riemann hypothesis for one Dirichlet character and for ray-class and algebraic Hecke characters". This answers the question of the previous report.

## N01 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski by name instead of as [117]

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the book is [117] in the references, and §0.1 cites it by that number.

## N02 — Untouched text: the *Needs:* line of §2.42a keeps the whole-layer style

Line 2133 cites "[LFunctions Layers 5, 6 and 7]" and "[GlobalNumberFields 9]", where the other *Needs:* lines of the README cite the sections used.

## Previous findings

- No finding (R) was open, and no small correction.
- N01 — not repaired, untouched text: "Iwaniec–Kowalski Theorem 5.27" (line 481); N01 above.
- N02 — not repaired, untouched text: "[LFunctions Layers 5, 6 and 7]" (line 2133); N02 above.
- The question on the end of the description is settled by reading it in full: it names neither §1.6a nor §2.42a; C01 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §1.7b `exists_prime_modEq_le` against §1.10 `linnik_least_prime` | `m=2`; `q≥3`; `C=10, L=15`; `a=−1, m=4` | `m=2`: `p=3≤max(1,3·2^(−A))·2^A`; `C q^L≤q^(L+log C/log 3)`, `A≈17.1`; `3≡−1 mod 4` | equivalent: R01 |
| B | §1.10, Lean binders | `m=1`; `m=2, a=0`; `a<0` | `m=1` excluded by `2≤m`; `IsCoprime 0 2` false; `a:ℤ` read modulo `m`; real power, `m≥2>0` | no junk case |
| C | §1.10 route, density step: §1.7 at `Q=m`, `T=m²`, `ε=1` | exponent; partial summation from `1/2` to `1−c/(2 log m)` | `Q⁶T⁴=m^14`; `N(1/2)x^(−1/2)≤C₁m^(7−L/2)`; integral `C₁(L/(L−14))e^(−c(L−14)/2)`; both as written | consistent |
| D | §1.10 route, sizes against `x/φ(m)≥m^(L−1)` | zeros left of `1/2`; truncation; prime powers; main term | `m³log²m·m^(L/2)` needs `L>6`; `x log²(mx)/m²`; `2√x log²x`; `x/3−2x/24−o(x)≥x/6` | consistent (`L>14` suffices) |
| E | §1.10, use of §0.6 and §1.4 | `T=m²≥4`, `q≤m≤T`; `k=m^L` integer, `T≤k` | region `β≤1−c/log T=1−c/(2 log m)`; §1.4 needs integer `k≥k₀`, `2≤T≤k`: met for large `m` | hypotheses cover the use |
| F | §1.10 Checks | class of 0 mod 4; least prime `≡−1 mod m` | no prime `≡0 mod 4`; least prime `≥m−1`, so `C m^L≥m−1` forces `L≥1` | true |
| G | §0.34c, Hadamard step by the Gram form | columns `(1,0),(1,1)`; a positive semidefinite `G=B²` | `det Gram=1·2−1=1≤1·2`; `G_ii=‖col_i B‖²`, so the positive semidefinite form follows | consistent with the library statement |
| H | §0.6, locator "Bombieri §6 p.39" | the source at its §6 | §6 opens on printed p. 39 with Théorème 13 and the Landau–Page lemma (`bombieri1987` lines 1173–1197); §5 ends on p. 38 | corrected locator right |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `7633b39`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.34c | SuccessiveMinima §0.1 (target 0.1.2) | yes, on `main` (README line 210) | yes: `0≤Re det Gram(v)≤∏‖v_i‖²` for any finite family, no independence assumed | the route's `G` is a Gram matrix, so the Gram form suffices |
| Downstream consumers (line 3520) | GaloisSectionsPadicPeriodMaps, its use of §1.10 | yes, on `main` (README lines 1273, 1281, 1516) | yes: it uses `q≤C m^L` with constants independent of `a` and `m` | unchanged by this pull request |

- Change since `7633b39`: 111 lines, all from the merge of `main`; the pull request's own change to the folder against `main` is the one the previous review read, except two reflowed lines of the module docstring.
- Source locators checked against the text: 2 (`bombieri1987`, §6, Théorème 13 and the Landau–Page lemma, printed p. 39; the proof of Théorème 13 on pp. 54–56 read for the comparison of routes). No sample target falls in a changed passage.
- Library declarations opened at the pin: `Matrix.det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`, in `namespace Matrix`), `Nat.forall_exists_prime_gt_and_eq_mod` (`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`), `DirichletCharacter.primitiveCharacter` (`Mathlib/NumberTheory/DirichletCharacter/Basic.lean`); the import `TauCeti.RingTheory.LocalRing.RamificationGroup.Basic` exists at the pin.
- Elaborated signatures of the two Linnik declarations compared with their README statements: they agree (`q≥3`, natural `a`, `p≤q^A`; `m≥2`, integer `a`, `p≤C m^L`).
- Record against the merge base: 4 layers, none removed or retitled; 0 headings removed, 5 added (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a); 0 Lean declarations removed, 2 added.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. No file outside the roadmap folders is changed against `main`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 65 warnings, all `declaration uses sorry`.
- Pull request text: read in full (the pull request's branch has moved to `461f15e`, with this folder identical to `a918dfc`); its sentences on this roadmap are true of the head except as R01 and C01 say.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions and ExplicitNumberFields; no open pull request drops an id this roadmap cites and this pull request drops none of its ids; the open pull requests that touch this pull request's other folders conflict there, not in this folder; the one shared object is Linnik's theorem, owned twice inside this roadmap (R01), which RieszSumsOverPrimesAndExceptionalZeros 1.7b restates as a corollary and cites.

Source independence: changed passages only; 3 passages (the statement and the route of §1.10, the locator sentence of §0.6) compared with 1 source, `bombieri1987`, none shared: the route of §1.10 (exception-free region, half-interval sum, `T=m²`) is not the source's (`q=T`, exceptional term kept); contents not compared, since no layer is added, removed or reordered.

Research link: §§1.7a–1.7b and 1.10 are the Deuring–Heilbronn repulsion and Linnik's least-prime theorem (Linnik 1944; Knapowski 1962; Gallagher 1970; Bombieri, Astérisque 18, §6); §1.4e is the conductor-uniform character prime-number estimate (Iwaniec–Kowalski 2004, Theorem 5.27, as used by Bennett–Siksek 2020). Rests on the README and on `bombieri1987` and `bennettsiksek2020`.

## Not verifiable

- As in the previous review: Iwaniec–Kowalski [117], Davenport [112], Linnik [118], Knapowski [119], Gallagher [120], Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (no text held); Bombieri pp. 41–42 (illegible lines); the printed page 373 of Bennett–Siksek (the text held is the preprint).
- The number of Théorème 13 in the text held of Bombieri: the recognised text prints "15" at the statement on p. 39 and "Th. 13" at its proof on p. 54; the README's "Théorème 13" agrees with the latter and with the numbering of Théorèmes 14 and 16 around it.

## Source issues

- none

## For the human reviewers

- Licence: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether the publishers' pages are open archives is yours to settle.
- The two recorded decisions concern roadmaps under RiemannHypothesisForDirichletLFunctions; this folder removes nothing, so neither was needed here.
