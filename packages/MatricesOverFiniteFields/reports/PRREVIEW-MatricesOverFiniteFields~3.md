# Review of MatricesOverFiniteFields (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: the changed passages introduce no blocking defect. The previous corrections are addressed, and the dependency, section and elaboration checks pass. There are no new small corrections or format notes; the source-access and formalization-licence limitations remain for human review.

## Previous findings

The immediately preceding review had no findings. Its two carried repairs remain intact:

- R01 — repaired: §3.1 still chooses generator images in decreasing order of exponent and explains why increasing order fails.
- R02 — repaired: §3.2 still imports Hall's identity at `1/p` from ArithmeticStatisticsPartIV §3.3 and extends it by polynomial identity.
- C01 — repaired: References now locate Ardila's subspace-lattice computation at §4.5.4, item 8 after Proposition 4.5.5.
- C02 — repaired: References distinguish journal numbering from arXiv Theorems 13 and 20; the arXiv locators match the text. Journal numbering remains unverified.
- C03 — repaired: both cardinality docstrings explicitly identify the library comparisons and their input declarations.
- C04 — repaired: §3.1 and Scope name HallAlgebraOfFiniteAbelianPGroups §2.1 as the finite abelian p-group case of the embedding count.
- N01 — repaired: hidden verification comments are removed; References explicitly disclose the unconfirmed Aigner, Green and Macdonald locators.
- N02 — repaired: Conventions name `monicIrreducibleX` and `conjPart` beside their mathematical definitions.
- N03 — repaired: §§3.4 and 3.5 now list §2.1 among their needs.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: conjugate parts | λ=(3,1), i=1,2,3,4; empty λ | filtered counts 2,1,1,0; conjugate parts 2,1,1,0; empty gives 0 | agrees | name added |
| §§1.2–1.3 library comparisons | n=2, q=2,3; n=0 | enumerated GL orders 6,48 = formulas 6,48; B orders 2,12 = formulas 2,12; empty products 1=1 | agrees | docstrings clarified |
| §3.1 embedding-count ownership | Aut(ℤ/p² × ℤ/p), p=2,3 | enumeration 8,108; both roadmap products p³(p−1)² = 8,108 | agrees | owner cited |
| §3.2 retained Hall repair | n=2, Q=2 | mass 1/2+1/6=2/3; product 2/((2−1)(4−1))=2/3 | agrees | source flag removed |
| §3.5 cited diagonalizable series | n=0; q=2, n=2 | constant 1=1; coefficient 8/6=4/3 versus 1+2/6=4/3 | agrees | version locator clarified |

The rows for untouched statements stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | ClassicalArithmeticCompletion §3.56 | main | yes | companion blocks with subdiagonal ones |
| §2.2 | DeligneLusztigTheory §2.1 | main | yes | invertible similarity classes and their count |
| §3.1 | ArithmeticStatisticsPartIV §3.3 | main | yes | p-group automorphism and surjection counts |
| §3.1 and Scope | HallAlgebraOfFiniteAbelianPGroups §2.1 | main | yes | subgroup counts and largest-exponent-first embedding count |
| §3.2 | ArithmeticStatisticsPartIV §3.3 | main | yes | Hall partition identity and Durfee-square argument |

- Source locators reopened: Ardila §4.5.4 item 8; Morrison arXiv:math/0606056v1 §2.3 Theorem 13 and §2.9 Theorem 20. Remaining source limitations are listed below.
- Three pinned declarations opened: `TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup` and `TauCeti.index_upperTriangularGroup_eq_qFactorial`, `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Index.lean`, lines 37 and 47; `TauCeti.natCard_upperUnitriangularGroup`, `UpperUnitriangular/Card.lean`, line 54.
- Five cross-roadmap citations resolved in four main-branch roadmaps; no changed theorem or definition body, binder or import. The elaborated types of the two documented comparisons retain `[Field F] [Finite F]` and match the README.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- All supplied automatic checks passed, including the targeted build and supplier-gap check; independent `lake env lean` elaboration exited successfully with 35 `sorry` warnings only. No failed check was set aside.
- PR title and description agree with this folder's addition and the repairs; the base-to-head file list contains only the authorized folders and fingerprint record. `metadata.toml` has `core = true`; this folder needs no fingerprint-change entry.
- Filed text: none found.

Overlap check: reread HallAlgebraOfFiniteAbelianPGroups §2.1 and its scope; it owns p-group subgroup and embedding counts, while §3.1 here extends the latter to principal ideal domains. The previous scope comparisons with FactorizationStatisticsOfRandomPolynomials, CommutingMatricesAndSchursBound, PartitionFunctionAsymptotics and LieGroupsPartII stand; the diff introduces no new object or ownership conflict.

Source independence: changed passages only; two bibliographic passages compared with two source texts (Ardila and Morrison), and two changed Lean docstrings with three pinned declarations; no copied exposition or reused data found. Largest locator share remains StanleyEC1 (previous count: 26 of about 50). No layer was added, removed or reordered; the previous independent-arrangement assessment stands. Unread second sources remain untested.

Research link: The cycle index of `Mat_n(𝔽_q)` is due to Kung (1981) and Stong (1988) and is the tool of Fulman's random matrix theory over finite fields (2002), whose §2.1 states the centralizer orders and both cycle indices; Hall's identity feeds the Cohen–Lenstra masses of ArithmeticStatisticsPartIV §3.3. Rests on Fulman's text and the README.

Scope: mainstream mathematics — headline targets are stated in Stanley, Enumerative Combinatorics vol. 1, 2nd ed., Cambridge University Press 2012 (author's version read) and Fulman, Bull. Amer. Math. Soc. 39 (2002) (arXiv text read); no cited author or repository owner matches the pull request's author; the lowest rung is already in Tau Ceti.

## Not verifiable

- Morrison's journal numbering: the sources service refused the journal landing-page host; the newly supplied arXiv alternatives were verified.
- Aigner Exercises 1.74 and 5.37; Green §1; Macdonald II §1 (1.6), III §3 Example 1 and IV §2: earlier legal-access limitations remain, now disclosed in References.
- The general injection count's published locator into arbitrary finite W remains unverified; its unchanged explicit proof route and the p-group ownership comparison were checked.
- The Axiom formalization was not compared with `Suggested.lean`; other unchanged source limitations stand as in the previous review.

## Source issues

- **Misprint** in Morrison at arXiv:math/0606056v1, Theorem 13, §2.3, printed p. 20: the source says to add 1 to the diagonalizable-matrix series starting at n=0; it should be a sum starting at n=1 after that 1; affects nothing.

## For the human reviewers

- Licence: the README cites the Axiom Math formalization (Apache-2.0, commit 21382f1) as a reading aid; `Suggested.lean` was not compared with that repository.
- Not tested: Macdonald, Aigner and Green remain unread second sources; References now disclose their unconfirmed locators. Morrison's arXiv alternatives and Ardila's corrected locator were read.
