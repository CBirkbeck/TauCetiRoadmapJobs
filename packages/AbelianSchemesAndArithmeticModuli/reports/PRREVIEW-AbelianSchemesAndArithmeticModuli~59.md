# Review of AbelianSchemesAndArithmeticModuli (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** Accepted: the folder has no changes since the previous accepted review, and no blocking finding remains. The description now correctly records the fingerprint-change file and its 39 editorial classifications, repairing the previous small correction. There are zero small corrections and one remaining format note; human final approval is still required.

## N01 — Introduce the Frobenius roots in A4.15's first Check

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, the first Check of A4.15 (lines 2416–2418) uses `α` and `ᾱ` without introducing them. Introduce them as the roots of `X² − aX + q`, with `a = q + 1 − #E(𝔽_q)`.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (R).

- C01 — repaired: the description's Validation paragraph names the fingerprint-change record and its 39 editorial classifications, including Layer A4 and its units.
- N01 — not repaired: A4.15's first Check still uses `α` and `ᾱ` without introducing them; retained as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A4.15 first Check (N01) | `E: y²=x³+x+1` over `𝔽₅`; eight affine points plus infinity; `a=−3` | `α,ᾱ=(−3±i√11)/2`; `αᾱ=5`; twisted eigenvalues `(5/α,5/ᾱ)=(ᾱ,α)`; untwisted absolute values `1/√5` | Twist gives the stated H¹ eigenvalues; symbols need introduction | N01 |

The rows for untouched statements stand as in the previous review, of `0cb9f20`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | EtaleCohomologyFoundations §F.0.4 | yes, on main, README lines 423–461 | yes | Reopened: universal-homeomorphism invariance includes finite-coefficient cohomology, without a perfectness restriction. |

- Change: 0 lines since `0cb9f20`; against the merge base, 42 added README lines, no removal, one new section A4.15, no layer or Lean declaration changed. Both review files are readable regular files; `core = true`.
- Description: checked the title, prose and `roadmap-summary` block for this folder against the full base diff. The supplier paragraph describes A4.15 and its list entries; the Validation paragraph now names all changed files. No change outside the six named folders and the fingerprint-change record.
- Fingerprints: 39 editorial records, 18 for this folder; the base diff confirms that existing A4 units change only through the Dependencies sentence expressly scoped to A4.15.
- Sources and signatures: 0 changed source locators or Lean declarations; no seeded source target falls in changed text. No new source, signature or one-tactic probe was needed.
- Citations: §F.0.4 and NeronModelsAndHeightsPartII §2.8 reopened; the consumer's six A4.15 citations remain at README lines 123, 577, 597, 624, 920 and 1131. The description records their coordinated renumbering after #9836; D01 remains deferred.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; none set aside. Dependency check rerun: `depcheck: 170 roadmaps, 1175 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` succeeds with 21 `sorry` warnings and no other diagnostic; no Lean source changed.
- Filed text: none found.

Overlap check: the previous review read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; its ownership audit stands with no changed passages. No cited or owned id is dropped. The description retains the shared-folder order; the competing A4.15 additions remain D01.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source locators, hence 0 comparisons with sources in this round. No layer was added, removed or reordered since the previous review; its arrangement assessment stands.

Research link: The README's degree-one realizations supply arithmetic Galois representations and abelian L-functions; Milne (1986/2022), §§15–16 and 19, gives the cohomology, pairing and zeta-function connection. A4.15 supplies NeronModelsAndHeightsPartII §2.8's local-factor comparison. This rests on the README's Summary, the consumer's statement and the source text.

Scope: mainstream mathematics — the added A4.15 is J. S. Milne, Abelian Varieties, Theorem 15.1 and Remark 15.5, in Cornell–Silverman (eds.), Arithmetic Geometry, Springer, 1986, pp. 103–150 (venue read in the author's 2022 revision, numbering unchanged); field algebraic geometry; no cited author matches the pull request's author; serves L-functions of abelian varieties.

## Not verifiable

- none within this incremental review's changed and affected passages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
