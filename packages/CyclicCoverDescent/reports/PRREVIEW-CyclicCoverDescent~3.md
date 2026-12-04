# Review of CyclicCoverDescent (pull request #3467 at 4941d37)

**Verdict:** accepted

**Summary.** Accepted: the one changed passage, in 0.1, repairs both format notes of the previous review and introduces no new problem; the previous review had no findings and none arises here. 0.1 now names `CoordRing` and `isDedekindDomain_coordRing`, both declared in `Suggested.lean` with the statement the sentence gives, and the different exponent is no longer written with the letter d. There are no small corrections and no format notes. For a human: Stoll 2002 was still not read, and the earlier formalisation the description names was not compared.

## Previous findings

- N01 — repaired: 0.1 reads "its local data, ramification index `p/r_P` and different exponent `p/r_P−1`, hold without one"; d now means only `deg f` in the paragraph.
- N02 — repaired: 0.1 reads "Prove that R (`CoordRing` in `Suggested.lean`) is a Dedekind domain (`isDedekindDomain_coordRing`)"; both names are declared in the Lean file, and every Lean declaration is now named in the README.

The previous report had no findings (R) and no small corrections (C).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `CoordRing` against R of the Conventions | definition unfolded | `AdjoinRoot (X^p − C f)` over `K[x]`: `K[x][y]/(y^p − f(x))`, the R of the Conventions | same object | none |
| `isDedekindDomain_coordRing` against 0.1 | p=0, f=1; p=2, f=X²; f=1, p prime | first two excluded by `Fact p.Prime` and `hf`; f=1: `p ∣ 0`, excluded by `hd`; binders: char 0, p prime, f separable, `p ∤ deg f` | 0.1's hypotheses (Conventions) contain the Lean ones; monic and p odd not needed | none |
| 0.1 local data as reworded | ∞ and the d roots, `r_P=1`; (p,d) = (3,2), (5,2), (p,1) | e=p, different exponent p−1 at d+1 places: `2g−2 = −2p+(d+1)(p−1)`, g = 1, 2, 0 | agrees with the genus formula and the Checks | none |

The rows for untouched statements stand as in the previous review, of `6cf7302`.

- Source locators checked against the text: none new; the change touches no source locator (the seeded sample falls in the changed passage only at 0.1, whose locators are unchanged and were read in the previous reviews).
- Library declarations opened at the pin: `TauCeti.Place.differentExponent_add_one_eq_of_pow_eq` (TauCeti/FieldTheory/FunctionField/Different/Radical.lean, used in Radical/Genus.lean), the different exponent as `d + 1 = n/r_P`, matching the reworded sentence.
- Cross-roadmap citations resolved on main for the changed passage: AlgebraicCurves §10.6 (local data `e = n/r_P`, `d = n/r_P − 1`, pinned without the root-of-unity hypothesis) and §7.4 (Hurwitz genus formula); both exist and say what 0.1 attributes to them.
- README names against the Lean file: `CoordRing`, `isDedekindDomain_coordRing` (0.1) and `descent_injective` (2.2) are declared; `exists_zetaAlgEquiv` is the automorphism of the Conventions. Elaborated types compared with the README: no binder lost.
- Automatic checks: all passed. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean` at the pins: succeeds, `sorry` the only warning (three theorems, lines 24, 39, 51). The Lean file is unchanged since `6cf7302`, so the one-tactic probe of the previous review stands.
- Pull request text: title and description agree with this head (a new folder with three files, three admitted theorems and two proved instances, no other file changed); the change of wording in 0.1 needs no mention.
- Overlap check: read HyperellipticCurves, EffectiveDiophantineMethods, ArithmeticStatisticsPartVII; nothing shared (as in the previous review; the change adds no object and no supplier).

Source independence: changed passages only; 1 passage compared with 1 source (Schaefer1998 §3, first paragraph, as read in the previous review), none shared: the added words are two Lean names and a renaming of two quantities; largest share Schaefer1998, 18 of 23 locators; the change adds, removes or reorders no layer, so the contents were not compared again. Stoll 2002, Hartshorne and Stichtenoth were not read.

Research link: The headline is the descent of Schaefer (1998) for `y^p = f(x)`, the `p ∤ d` case of Poonen–Schaefer (1997); Stoll (2002) uses it for `y² = x^ℓ + A`, and rank bounds of this kind feed Chabauty arguments. Rests on the README's references and on Schaefer1998 §§2–3.

## Not verifiable

- Stoll 2002, §2 and Theorem 2.1: not read (untouched by this change); the second worked example rests on it alone.
- Hartshorne, Proposition II.6.5(c), and Stichtenoth, Proposition 3.7.3: books not available; the numbers were not checked.
- Poonen–Schaefer, Theorem 11.3: agreement of the author version's numbering with the published one was not checked.
- Ownership against open pull requests was checked by search of their READMEs only, in the first review; not repeated.

## Source issues

- none

## For the human reviewers

- Licence: the description names an earlier formalisation by the same author (`github.com/wilg/math`, files `OddHyperelliptic*.lean`, stated Apache-2.0). It was not opened, so `Suggested.lean` was not compared with it.
- Scope: 18 of the README's 23 source locators point to one refereed article (Schaefer, Math. Ann. 1998); Poonen–Schaefer 1997 and Stoll 2002 are the other research sources.
- Not tested: Stoll 2002 could not be read; the second worked example in the README rests on it alone.
