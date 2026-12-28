# Review of GeneralizedInversesOfMatrices (pull request #4679 at f9e5201)

**Verdict:** accepted

**Summary.** Accepted: the previous correction is repaired, and the relocated rank arguments support §§4.1–4.2 without a circular dependency. There are no findings, small corrections or format notes. Source-text verification and the previously reported provenance and licence questions remain for human review.

## Previous findings

The previous report had no open blocking findings and one small correction.

- C01 — repaired: README lines 53–54 now specify “SchurComplementsAndInertia Layer 3”; that layer assumes `A G A = A` at `TauCetiRoadmap/SchurComplementsAndInertia/README.md`, lines 300–301.
- R01 (already closed in the previous report) — repaired: the §5.1 Check still gives `[100/101 0; 10/101 0]` at `k = 10`; all four Penrose equations hold.

## Verified sound

For the rectangular calculations below, `F = [1 0; 0 1; 1 1]`, `G = Fᵀ`, and `F' = [1 0 0; 0 1 0]`, `G' = F'ᵀ`. Let `J₂, J₃` be nilpotent Jordan blocks and `P = [1 1; 0 0]`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary, §1.1 supplying a generalized inverse | `A = [1 1; 1 1]`, `G = diag(1,0)` | `AGA = A`; `GAG = G`; both ranks `1` | Agrees with Layer 3's assumption | Corrected consumer citation |
| Layer 4, nonempty stabilization set | `J₃`, zero₂, identity₂, empty matrix | Rank sequences `3,2,1,0,0`; `2,0,0`; `2,2`; `0,0`; indices `3,1,0,0` | Stabilization in every case | Independent justification |
| Layer 4, commuting inner inverse implies equal ranks | `A = X = P` | `AXA = XAA = A² = A`; ranks `1 = 1` | Holds | Relocated proof |
| Same implication, necessity of commutation | `A = J₂`, `X = J₂ᵀ` | `AXA = A`; `AX = diag(1,0) ≠ diag(0,1) = XA`; ranks `1 ≠ 0` | Excluded by stated hypothesis | None |
| Layer 4, one-sided inverses and rank preservation | Above `F,G`; `M = 0,J₂,I₂` | `F'F = GG' = I₂`; recovered `F'(FMG)G' = M`; ranks `0=0,1=1,2=2` | Holds | Shared proof before its uses |
| Layer 4, full-rank product identities | Above `F,G`; `A = FG` | `GF = [2 1; 1 2]`; `rank A = 2`; `rank A² = rank(GF) = 2` | Holds | Relocated proof |
| §4.1 existence criterion and uniqueness route | `P`, `J₂` | `P²=P`, group inverse `P`; `rank J₂²=0<1`, no group inverse; uniqueness identities give `E=F=P` | Both directions consistent | Route now uses shared facts |
| §4.2 Cline formula | Above `F,G` over `ℚ` | `X=[5 −4 1; −4 5 1; 1 1 2]/9`; residuals `AXA−A=XAX−X=AX−XA=0` | Formula satisfies all equations | Route now independent of §4.1 |
| §4.2 characteristic and empty-factor cases | `F=[1;1],G=[1 1]` over `𝔽₂,𝔽₃`; empty inner index | `GF=0,2`; ranks `(1,0),(1,1)`; over `𝔽₃`, `X=A`; empty: `det(GF)=1,A=X=0` | Hypotheses distinguish the cases | None |
| §4.3 use of the stabilization fact | `A=J₃,X=0`; `A=P,X=P` | Power-equation residuals at `l=0,1,2,3`: `−I,−J₃,−J₃²,0`; `P−I,0,0,0` | Matches indices `3,1` | Nonemptiness no longer refers forward |
| §5.1 rank/eigenvalue citation | `A=diag(2,0)`, `H=AᴴA` | `H=diag(4,0)`; `rank H=1=#{nonzero eigenvalues}` | Qualified declaration matches use | Namespace corrected |
| §5.1 nonnegative-eigenvalue citation | Same `H` | Eigenvalues `4≥0,0≥0`; positive cutoff `δ=2` | Qualified declaration matches use | Namespace corrected |
| Previously repaired §5.1 Check | `A₁₀=[1 1/10;0 0]` | `X₁₀=[100/101 0;10/101 0]`; Penrose residuals all zero; Gram eigenvalues `101/100,0` | Repair remains valid | None |

The rows for untouched statements stand as in the previous review, of `1c5deb5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | SchurComplementsAndInertia Layer 3 | yes, lines 298–301 on main | yes | Consumer context, not a supplier edge; no changed Needs clause cites another roadmap. |

- Source locators checked against full text: 0; §§4.1–4.2 cite Ben-Israel–Greville, Ch. 4 §4, Theorems 2–3, pp. 156–157, still inaccessible. Three publisher records verified the book and both Penrose articles.
- Nine pinned declarations opened: Mathlib `LinearAlgebra/Matrix/Rank.lean` lines 207, 582; `LinearAlgebra/Basis/VectorSpace.lean` line 240; `LinearAlgebra/Matrix/NonsingularInverse.lean` line 125; `Analysis/Matrix/Spectrum.lean` line 202; `Analysis/Matrix/PosDef.lean` line 41; Tau Ceti `LinearAlgebra/Matrix/Rank.lean` lines 476, 565, 876. Their hypotheses cover the changed proofs.
- Cross-roadmap correction: 1 of 1 resolved on main. The shared rank facts are derived explicitly from cited library inputs; they introduce no new headline or supplier.
- All worker checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent reruns: `depcheck: 179 roadmaps, 1066 edges, 0 problem(s)`; `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Independent targeted build passed; direct Lean elaboration produced only 13 `sorry` warnings. The build additionally suggests the module-system header. All 15 declarations were independently checked with `#check @name`; the affected signatures agree with the README and retain their hypotheses.
- The PR's own diff changes only this folder's three files; the inter-head outside-folder list reflects base updates. No layer, target, source or Lean declaration was added or removed in this update; fingerprint transitions: 0. `core = true` is appropriate for matrix algebra.
- Title and description checked against this head: no contradiction or material omission introduced by this update.
- Filed text: none found.

Overlap check: read RegularizationOfLinearIllPosedProblems on main and at #6810, NoncentralQuadraticFormsAndGeneralizedCochran on main, and SchurComplementsAndInertia Layer 3 and its scope. Operator regularization belongs to the first; Gaussian quadratic-form laws to the second; block positivity to the third. None owns the changed group-inverse targets; the ownership search found no competing owner.

Source independence: changed passages only; 0 passages compared with source text because Ben-Israel–Greville remains unavailable through the legal source service. Its share remains 16 of 21 locators. No layer was added, removed or reordered, so arrangement was not compared again; the previous unverified wording and contents comparison remains unverified.

Research link: the headline targets are the theorems of Penrose (1955) and of the monograph of Ben-Israel and Greville (2003), by the README's References; the README now names the roadmaps LowRankRandomizedAndTensorApproximation 2.3–2.4 and SchurComplementsAndInertia as users, and no current research that uses the targets. Rests on the README.

Scope: mainstream mathematics — matrix algebra and numerical analysis; Ben-Israel–Greville (Springer, 2003), Penrose (Proc. Cambridge Philos. Soc. 51, 1955; 52, 1956). Venues verified on [Springer](https://link.springer.com/book/10.1007/b97366), [Cambridge 1955](https://doi.org/10.1017/S0305004100030401) and [Cambridge 1956](https://doi.org/10.1017/S0305004100030929).

The scope check was repeated because the previous report had no Scope line. The targets are mathematical statements, supported by established published matrix theory and least-squares theory. None of the named source authors or credited repository owners matches `brettkoonce`; no personal target was added. The lowest rung uses existing matrix ranks, linear maps and Tau Ceti's rank factorization. [Penrose's 1956 publisher abstract](https://doi.org/10.1017/S0305004100030929) explicitly places these inverses in least-squares theory.

## Not verifiable

- Ben-Israel–Greville's text, including the changed proof passages' locators and the earlier source-independence comparison: the sources service returned the Springer citation as paywalled, uncertified.
- Previously unchecked Penrose 1955 and 1956 theorem locators remain unchecked; publisher metadata, including the 1956 volume and pages, is now verified.
- The unchanged PaperLib, numlib-auto, NLAlib and leandlra provenance claims remain unverified against those repositories.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says Ben-Israel–Greville was read from a PDF of the 2003 printing on a personal university page belonging to a non-author. That provenance is unchanged.
- **Licence.** README lines 685–688 state that §§2.1–2.2 agree with PaperLib's statements up to variable names (google-deepmind/formal-papers, Apache-2.0). That repository was not opened.
- **Not tested.** Ben-Israel–Greville has 16 of 21 locators; neither its text nor its contents was compared. Penrose's full texts also remain unchecked.
- **Research context, carried forward.** The README names classical results published between 1955 and 1974 and two roadmap consumers of §§1.1–2.2 (lines 48–54), without naming current research using them.
