# Review of DeletionCorrectingCodes (pull request #3346 at 5c0ee84)

**Verdict:** accepted

**Summary.** Accepted: no finding. All ten theorems and every Check were recomputed by exhaustive enumeration on short words (including the empty word, the empty and one-letter alphabets, `s > |x|`, residues `a > n`, and `n = 0, 1` for Tenengolts' code), every route was re-derived, and every locator into Sloane, Kulkarni–Kiyavash and Abroshan–Venkataramanan–Guillén i Fàbregas was read at its place. There are no small corrections and three format notes, none blocking. For the humans: the primary papers of Levenshtein and Tenengolts were not read, and the proofs marked "proved here" (1.5, 2.1, 3.1, the upper bound of 1.3) rest on the roadmap's own routes.

## N01 — The run bound 1.2 has a published statement that the README does not cite

1.2 says only "(Proved here.)" (line 96), so a reader cannot tell that the bound is in the literature. Kulkarni–Kiyavash state `|D_s(x)| ≤ C(r(x) + s − 1, s)` as their equation (21), attributed to Levenshtein (1992) (KulkarniKiyavash2013 lines 999–1005). Adding that locator would do.

## N02 — The cited divisor formula is a roadmap target, and its name lacks the root namespace

`CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors` (2.2, lines 226 and 239, and the supplier contracts) is declared as `TauCetiRoadmap.CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors`, a `sorry` target of that roadmap's `Suggested.lean`, in neither pinned library. The contracts name the file, which makes this clear; writing the full name, or "the target `ramanujanSum_eq_sum_divisors` of CircleMethodThreePrimes 0.2", would spare a failed search.

## N03 — 2.1 is stated "for every `n`" but concerns `n ≥ 1`

"for every `n` … every binary word `y` of length `n − 1`" (line 193): at `n = 0` there is no such word, and with natural subtraction (`y = []`) the claim would be false, since `D_1([]) = ∅`. The Lean statement has it right (`y.length + 1 = n`); the prose could say `n ≥ 1`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 definitions and Checks | `0010`, `0000`, `0101`, `[]`; `D_3(01)`; `I_1(01)`, `I_1(00)` | runs 3, 1, 4, 0; `D_1(0010)={000,001,010}`; `D_2(0101)` = 4 words; `D_3(01)=∅`; `I_1(01)={001,010,011,101}`; `|I_1(00)|=4` | agree | none |
| 1.1 `|D_1(x)| = r(x)` | all words, `q=1,2` length ≤ 7, `q=3` length ≤ 6, incl. `[]` | both sides equal on every word; `[]`: 0 = 0 | holds | none |
| 1.2 `|D_s(x)| ≤ C(r+s−1, s)` | same words, all `s ≤ |x|+2` | never violated; `[]`, `s=0`: 1 ≤ `C(0,0)=1`; `[]`, `s=1`: 0 ≤ `C(0,1)=0`; `s>|x|`: 0 | holds | N01 |
| 1.3 largest binary ball | all binary words, every `k < n ≤ 11` | max = `∑_{i≤k} C(n−k,i)` = value at `0101…`; `n=4,k=2`: 4, `|D_2(0011)|=3` | holds | none |
| 1.4 `|I_s(x)|` | `q=1,2` (`s ≤ 3`), `q=3` (`s ≤ 2`), `|x| ≤ 4` | equal everywhere; `q=1`: 1 = 1; `q=3`, `x=0`, `s=1`: 5; empty alphabet, `[]`, `s=1`: 0 against 1 | holds; nonempty needed | none |
| 1.5 Levenshtein's equivalence | all pairs: `q=1` `n≤4`, `q=2` `n≤5`, `q=3` `n≤3`, all `s≤n`; `x=0,y=1,s=2` | intersections nonempty for the same pairs; control: `D_2(0)=∅`, `010 ∈ I_2(0)∩I_2(1)` | holds; `s ≤ n` needed | none |
| 2.0 definitions and Checks | `VT_0(4)`, `VT_2(3)`; weights `0..n−1` at `n=2` | `{0000,0110,1001,1111}`, `{010,111}`; wrong weights give `{00,10}`, balls `{0}`, `{0,1}` meet | agree | none |
| 2.1 perfection | all `1 ≤ n ≤ 12`, `0 ≤ a ≤ 2n+3`, all `y` | exactly one codeword covers each `y`; `n=3,a=2,y=01`: checksums 3, 2, 5, 4, only `010` | holds | N03 |
| 2.2 size formula | `0 ≤ n ≤ 14`, `0 ≤ a ≤ 2n+3`, exponential `c_d` | both sides equal to `1e−6`; `n=8,a=3`: 512+16−6 = 522 = 18·29; `n=0`: 2 = 2 | holds | N02 |
| 2.3 `VT_0` largest | `n ≤ 14`, `a ≤ 2n+3` | `n=8`: 30,28,28,29,28,28,29,28,28 (sum 256 ≤ 270); `|VT_0(n)|`, `n ≤ 12`: 1,1,2,2,4,6,10,16,30,52,94,172,316 | holds | none |
| 2.4 upper bound | exact maximum codes `q=2`, `n=2..6`; `q=3`, `n=2..4`; identity `q=2` `n≤10`, `q=3` `n≤6` | maxima 2,2,4,6,10 against 2, 3, 14/3, 15/2, 62/5; 3,5,11 against 3, 6, 13; `∑ 1/r(z)` exact | holds | none |
| 3.0 definitions and Checks | `ascents(2,0,0,1)`; `q=3,n=2,a=1`; `q=2,n=3,a=b=0` | `011`; `01`, `02` share ascent word `1` and descendant `0`; code `{000,011}` | agree | none |
| 3.1 Tenengolts | `q=0` `n≤3`, `q=1` `n≤7`, `q=2` `n≤8`, `q=3` `n≤6`, `q=4` `n≤5`; `a ≤ n+1`, `b ≤ q+1` | all pairwise 1-deletion balls disjoint; `n=0`, `n=1` and modulus 0 give at most one codeword | holds | none |
| Layer 1 example | `{000,111}`, `{0000,0011,1100,1111}` | balls pairwise disjoint in both | holds | none |

- Source locators checked against the text: 18 (Sloane 12, Kulkarni–Kiyavash 4 plus (21), Abroshan–Venkataramanan–Guillén i Fàbregas 2, the last in the cited v1, whose numbering differs from v3).
- Library declarations opened at the pin: `Sym.card_sym_eq_choose` (`Mathlib/Data/Sym/Card.lean:112`), `List.destutter` (`Mathlib/Data/List/Defs.lean:266`), `Nat.totient` (`Mathlib/Data/Nat/Totient.lean:38`); `TauCeti/InformationTheory/Coding/` exists; no Ramanujan sum, deletion ball or Varshamov–Tenengolts code in either library.
- Cross-roadmap citations resolved: CircleMethodThreePrimes 0.1 and 0.2 on main (`expTwoPiI`, `ramanujanSum` identical to the copies; `ramanujanSum_eq_sum_divisors` as the contract states it); BoundsOnCodes on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` the only warning. One-tactic probe (`simp`, `rfl`) on a copy: none of the 10 theorems closes. The 22 elaborated signatures were compared with the README statements: same hypotheses, no lost binder.
- Automatic checks: all passed on this head; no change outside the folder.
- Headline theorems: all ten (1.1–1.5, 2.1–2.4, 3.1) are stated in `Suggested.lean`; none is unstatable.
- Pull request text: title and description agree with the head (new roadmap, 10 theorems, 12 definitions, one supplier).

Overlap check: read BoundsOnCodes, AlgebraicCodingTheory, CircleMethodThreePrimes (main) and QuantumErrorCorrection, SphericalCodesAndKissingNumbers, ChannelCoding (open); nothing shared except the additive character and Ramanujan sum, owner CircleMethodThreePrimes, copied and cited here.

Source independence: 8 passages compared with 3 sources, none shared; largest share Sloane2002, 12 of 18 locators; contents compared with Sloane2002: independent (Layer 1 draws on its §5 and on Kulkarni–Kiyavash §II, Layer 2 on its §2 and Kulkarni–Kiyavash §III, Layer 3 on neither; its §§3, 4, 6 are unused).

Research link: Layer 2 gives the Varshamov–Tenengolts lower bound and the Kulkarni–Kiyavash (2013) nonasymptotic upper bound that bracket the largest single-deletion code, the setting of Sloane's (2002) open optimality conjecture; Layer 3 is the code of Tenengolts (1984) used by Abroshan–Venkataramanan–Guillén i Fàbregas (2017). Rests on the sources read.

## Not verifiable

- Tenengolts (1984) and Levenshtein (1965, 1966, 1992): not read (the README cites them through the three sources read; 3.1 and 2.1 are supported there only as statements, without proof).
- The page range and series number of Sloane's published version: only the arXiv text was read.
- The "Prior formalization" paragraph: the outside repositories were not opened.

## Source issues

- **Misprint** in Sloane2002 at (5), p. 3: the source lists a six-letter word 110011 in the code of length 5; it should be 11011; affects nothing.
- **Misprint** in Sloane2002 at Corollary 2.3(iii), (9), p. 6: the source says the smallest code is the code with parameter 1 of length `a`; it should be of length `n`; affects nothing.
- **Error** in Sloane2002 at Theorem 5.2, p. 16: the source says only the two alternating words attain the maximum; it should allow others, e.g. `n = 4`, `k = 2`, where 0110 and 1001 also give 4; affects a stated result.
- **Error** in KulkarniKiyavash2013 at Lemma 2.1, p. 4: the source says the three conditions are equivalent for all words of length `n` and all `s`; it should require `s ≤ n` (fails for the words 0, 1 with `s = 2`); affects a stated result.
- **Misprint** in KulkarniKiyavash2013 at Lemma 2.2, (7), p. 4: the source says the index of the `k` variables runs up to `n`; it should run up to `k`; affects nothing.

## For the human reviewers

- Scope: combinatorial coding theory (topic `math.IT`); main sources are a survey in a refereed proceedings volume (Sloane 2002) and an IEEE Trans. Inform. Theory paper (Kulkarni–Kiyavash 2013). Whether this is in scope is yours to decide.
- The routes of 1.5, 2.1, 3.1 and the upper bound of 1.3 are the roadmap's own ("proved here"); they were re-derived and tested by enumeration, not compared with the primary papers, which were not read.
- Licence: the README names three outside Lean repositories (cslib-frontier, atlas-lean, bdc) and says nothing is taken from them; they were not opened, so the Lean file was not compared with them.
