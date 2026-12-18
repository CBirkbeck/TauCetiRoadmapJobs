# Review of FullCentresAndModularInvariants (pull request #6689 at 6ce8110)
**Verdict:** accepted

**Summary.** Accepted: the change since the previous review touches only four reference entries, and it repairs the one small correction and both format notes of that review. The entry for [FFRS] now describes the object `Z(A)` of equation (3.9) as the paper defines it, the two papers carry their authors' order and published venues, and the two Mathlib designs are cited by fixed source revisions whose files say what the entries say. There are no findings, no small corrections and one format note, not blocking; one point of policy is left for the human reviewers.

## N01 — The entry [M2] names its author by a repository handle

The file the entry links to gives its author as Jiaxi Mo in its header; the entry says "JX-Mo". The name the file gives would match how [M1] is credited.

## Previous findings

- C01 — repaired: "Section 3.5 fixes symmetric special Frobenius conventions and defines the object `Z(A)` of equation (3.9) by its bimodule-Hom multiplicities. Appendix A, equations (A.1)–(A.3), identifies it, as an object, with the left centre."
- N01 — repaired: [M1] and [M2] now link to files at fixed revisions of their authors' repositories; no pull-request number remains in the README or the Lean file.
- N02 — repaired: "[FFRS] Ingo Runkel, Jens Fjelstad, Jürgen Fuchs and Christoph Schweigert, … Contemporary Mathematics **431** (2007), 225–247"; [FRS1] has "Nuclear Physics B **646** (2002), 353–497".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| [FFRS] entry: `Z(A)` of (3.9) is an object given by multiplicities, isomorphic as an object to the left centre by (A.1) (cited by §2.2) | A = 𝟙 in pointed ℤ/3; A = Mat_n(ℂ) in Vec | (3.9): `Z̃_ij = dim Hom(U_i ⊗ U_j∨, 𝟙) = δ_ij`, so 3 summands, dimension 3; left centre of the commutative `T_C` is `T_C`, dimension `Σ d_i² = 3`. Mat_n: `Z̃_00 = dim Z(Mat_n) = 1`, left centre 𝟙 | both sides agree; entry matches the paper | none |
| [FFRS] entry: normalisation of "special" | text of §3.5 | paper: special means `ε ∘ η = γ id`, `m ∘ Δ = γ′ id`; its standing choice is `m ∘ Δ = id_A` | as the entry says | none |
| [M1] entry: pairing from a chosen functional | file at the cited revision | class has a field `dual : Dual R A` and bijectivity of `(a, b) ↦ dual (a * b)`; Mat_n with `dual` = trace | as the entry says | none |
| [M2] entry: explicit functional parameter | file at the cited revision | `IsSymmAlg … (Φ : A →ₗ[k] k)` and `IsSeparatingLeftAlg … (Φ : A →ₗ[k] k)` | as the entry says | N01 (author's name only) |

The rows for the statements the change does not touch stand as in the previous review, of `f9c28b1`.

- Source locators checked against the text: 5 ([FFRS] title page, §3.5 normalisation, (3.9), Appendix A (A.1) and (A.2)–(A.3); FFRS lines 9, 708–711, 720, 929, 937–943), and the arXiv records of [FFRS] and [FRS1] for authors and venue. The arXiv record of [FFRS] gives the page range as 225–248 where the entry has 225–247 (the range in the bibliography of [KR]); not raised.
- Library declarations opened: `Coalgebra.IsFrobenius` in `Mathlib/RingTheory/Coalgebra/IsFrobenius.lean` at the pin, as the [M1] entry says.
- Cross-roadmap citations: the change touches no section that cites another roadmap, so the table of supplier citations has no row this round; the rows of the previous review stand. No cross-roadmap citation and no Lean name of the README is unresolved.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (two); the file is unchanged since the previous review.
- Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head.
- Pull request's title and description read against the head: nothing contradicted; the last paragraph states this change (the [FFRS] wording, author order and venues, the two designs cited by revision).

Overlap check: read FiniteGroupCentralAlgebras, ConcreteFusionCategories, TensorMoritaAndCentres, FusionExtensionsAndBrauerPicard; nothing shared beyond what the previous review recorded (the full centre of an algebra is owned here alone; `R(𝟙)` by TensorMoritaAndCentres §3.1, cited); the change adds no object.

Source independence: changed passages only; 3 passages compared with 3 sources ([FFRS], and the files of [M1] and [M2]), none shared beyond formulas and standard names; largest share [KR], 7 of 22 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. [EGNO] was not read.

Research link: Layer 2 is the theorem of Kong–Runkel (2008) that full centres separate Morita classes of simple non-degenerate algebras in a modular tensor category; Layers 0–1 are Davydov's universal full centre (2010); both serve the algebraic description of rational conformal field theory. Rests on the README references and [KR] §1.

Scope: mainstream mathematics — Kong–Runkel, Adv. Math. 219 (2008); Davydov, Adv. Math. 225 (2010) and J. Algebra 323 (2010) (Crossref, previous review); new sources Runkel–Fjelstad–Fuchs–Schweigert, Contemp. Math. 431 (2007), and Fuchs–Runkel–Schweigert, Nucl. Phys. B 646 (2002) (from the bibliography of [KR]). No cited author is the pull request's author.

## Not verifiable

- [EGNO] §§7.12–7.16, 8.13–8.17, 8.20–8.21: the book was not read (no open copy); no statement of the README rests on it alone.
- The printed page range of [FFRS] in Contemporary Mathematics 431 (225–247 in the entry and in the bibliography of [KR], 225–248 in the arXiv record) was not checked against the volume.
- The results [FFRS] takes from other papers inside Appendix A were not opened.

## Source issues

- none

## For the human reviewers

- The contract "From Mathlib and Tau Ceti" of the README takes interface shapes from two designs that are not in the pinned Mathlib ([M1], [M2], now cited as files at fixed revisions of their authors' repositories, both Apache 2.0 by their headers); whether a roadmap may follow unmerged designs is a matter of policy.
