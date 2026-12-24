Triage (claude) of REPORT-AmitsurLevitzki~1 at 68745f7
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is the first clause of the fifth bullet of **Checks** in
§1.1 of `TauCetiRoadmap/AmitsurLevitzki/README.md` (Layer 1). The clause names no coefficient
ring. The Conventions ("Rings") let `R` be any commutative ring, with no nontriviality
assumption, and §1.1 introduces its API as "each fact stated for every commutative `R`". The
other clauses of the same bullet fix their ring (`𝔽₂`) or are nontrivial by their wording ("a
nonzero constant"). Read in place, the clause therefore asserts the equality over every
commutative ring `R`. The file is unchanged between the commit the reporter read and main (its
only commit on main is the one that added the roadmap).

Checked by me, against the definition pinned in `TauCetiRoadmap/AmitsurLevitzki/Suggested.lean`
(`totalDegree f` is the supremum of the word lengths over the support of
`(FreeAlgebra.basisFreeMonoid R X).repr f`, and `0` on empty support):

- Zero ring. If `R` is the zero ring then `FreeAlgebra R X` is the zero ring, since it is an
  `R`-algebra and `1 = algebraMap 1 = algebraMap 0 = 0`. So `x_0 x_1 + x_2 = 0`, its support is
  empty and `totalDegree (x_0 x_1 + x_2) = 0 ≠ 2`. The clause is false there.
- Nontrivial ring. The words `x_0 x_1` and `x_2` are distinct basis elements, each with
  coefficient `1 ≠ 0`, and every other word has coefficient `0`. The support is these two words,
  of lengths `2` and `1`, so the degree is `2`. The clause holds exactly when `R` is nontrivial.

So the statement is right in substance and lacks the hypothesis `R` nontrivial. The roadmap
states this hypothesis wherever else it is needed (the sharpness bullet of 4.1's checks, 4.4 and
its check "Nontriviality is needed", 5.2's checks), so its omission here is an oversight, not a
convention.

Taken from the reporter, as data: the diff of TauCetiProject/TauCeti pull request 67754 has the
example `(ι R x * ι R y + ι R z).totalDegree = 2` under `[Nontrivial R]`, proved with
`totalDegree_add_eq_left_of_totalDegree_lt`, and defines `FreeAlgebra.totalDegree` by the same
support-supremum formula as the pin. This agrees with the hand check; the verdict rests on the
hand check, not on the pull request.

No other statement of the roadmap depends on the clause: 4.2–4.3 and 5.2 use `totalDegree` only
for nonzero `f`, which already forces `R` nontrivial, and `Suggested.lean` pins no statement of
this check.

## Correction

Layer 1, §1.1, **Checks**, fifth bullet of `TauCetiRoadmap/AmitsurLevitzki/README.md`: restate the
first clause with its ring. For `R` nontrivial, `totalDegree (x_0 x_1 + x_2) = 2`: the words
`x_0 x_1` and `x_2` have coefficient `1 ≠ 0`. Over the zero ring the free algebra is zero and
every polynomial has degree `0`, so the hypothesis is needed. The remaining clauses of the bullet
(the `𝔽₂` example of degree `1`; a nonzero constant and `0` have degree `0`) stay as written.

No change to `TauCetiRoadmap/AmitsurLevitzki/Suggested.lean` or to any other item.
