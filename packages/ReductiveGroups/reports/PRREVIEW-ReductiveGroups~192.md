# Review of ReductiveGroups (pull request #9588 at 53b0c76)
**Verdict:** accepted

**Summary.** The added `n≥1` hypothesis repairs the determinant Check: its character is nonzero and its Frobenius-kernel restriction is one-dimensional and trivial. No findings, small corrections or format notes remain in this incremental review. The earlier limitation on direct comparison with Jantzen's published Part II remains for human reviewers.

## Previous findings

- R01 — repaired: The second Check of §10E, `TauCetiRoadmap/ReductiveGroups/README.md`, lines 7183–7184, now starts “`GL_n` with `n≥1` and `r≥1`”; its nonzero-character assertion excludes the empty tuple. The theorem hypotheses are unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §10E determinant Check: `μ≠0` | `n=1,2`; excluded `n=0` | `μ=(1),(1,1),()`; coordinate zero is `1≠0` for positive rank; empty tuple equals zero | Correct for every `n≥1`, also proved in Lean | R01 repaired |
| §10E determinant Check: `det^(p^r)=(det)^[r]` | `GL₂`, matrix entries `a,b,c,d`, `q=p^r` | `det(F^r(g))=a^q d^q−b^q c^q=(ad−bc)^q=det(g)^q` | Polynomial identity, including characteristic 2; general matrix identity proved in Lean | none |
| §10E determinant Check: simple restriction despite `μ≠0` | `GL₁`, `p=2,r=1`, `g=1+ε`, `ε²=0` | `(1+ε)²=1`; kernel action is `1`; dimension `1`; endomorphism algebra `k`; weight `μ=1` | Trivial one-dimensional restriction is simple; infinitesimal points included | none |

The rows for untouched statements stand as in the previous review, of `025b615`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10E | No external roadmap in its Needs clause | — | — | The repair changes no prerequisite or supplier citation. |

- Change: two lines since `025b615`, solely the determinant Check; no added target, source, layer or Lean declaration, and no file outside the folder changed.
- Source: one locator reopened, Jantzen's 1985 Part I, §9.9, printed pp. 200–202; its prime-field-defined representation comparison applies to the determinant character.
- Pinned declarations opened: `Matrix.det_isEmpty` and `RingHom.map_det`, `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:96,320`; `iterateFrobenius_def`, `Mathlib/Algebra/CharP/Frobenius.lean:37`; `TauCeti.Bialgebra.iterateFrobeniusPoints` and its value equation, `TauCeti/Algebra/AlgebraicGroup/Frobenius/Points.lean:66,82`.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; no failure was set aside. Independent dependency output: `depcheck: 179 roadmaps, 1075 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` passed with 15 `sorry` warnings only; four scratch proofs passed without warnings. The file and all 26 declarations are unchanged; no changed binder or padding target. None of the 15 seeded sections is affected.
- Pull-request title and description still match the addition and its generality; the repair restricts only a Check. No fingerprint transition is reported; `core = true` remains present.
- Filed text: none found.

Overlap check: the previous audit of GroupSchemesOverABase (main and #8589, #6810, #7673), ChevalleyGroups (main and #6810), ReductiveGroupsPartIII (main and #6810), FiniteReductiveGroups and QuantumEnvelopingAlgebras stands. Group-scheme foundations belong to GroupSchemesOverABase, pinned reductive models to ReductiveGroups §9B, arithmetic conjugacy quotients to Part III, finite-group character theory to FiniteReductiveGroups, and quantum tensor products to QuantumEnvelopingAlgebras. The changed Check introduces no object or ownership claim.

Source independence: changed passages only. One Check compared with one source, Jantzen Part I §9.9; no copied expression or reused material. The previous count remains eight distinct numbered Jantzen locators in §10E, its largest share. No layer was added, removed or reordered, so the arrangement comparison was not repeated; published Part II remains unavailable.

Research link: The addition supplies Curtis restriction and Steinberg tensor factorization for the README's rational highest-weight programme. Riche's Chapter 4, §2 uses these results in the theory of tilting modules, citing Jantzen (2003), II.3.15–3.16. This connection rests on the README's Layer 10 and the source text read.

Scope: mainstream mathematics — §10E states Curtis's and Steinberg's theorems, in J. C. Jantzen, Representations of Algebraic Groups, 2nd ed., Mathematical Surveys and Monographs 107, American Mathematical Society, 2003; venue read in the bibliography of Riche's lectures, not in a copy of the book. Not the contributor's own statements.

## Filed text

Filed text: none found.

## Not verifiable

- Carried forward: Jantzen 2003, Part II, §§3.15–3.17 was unavailable in the supplied legal sources; its exact published wording and numbering were not directly certified. The previous review used Riche and the explicit arguments.
- Carried forward: the opened Jantzen Part I and Riche passages do not state all nonperfect-field and iterated generality together; those arguments were reviewed at `025b615` and are unchanged.

## Source issues

- none

## For the human reviewers

- Jantzen 2003 Part II, the headline source cited in §10E, was unavailable for direct wording comparison. The statements were checked against Riche and the explicit arguments; the published text comparison remains untested.
