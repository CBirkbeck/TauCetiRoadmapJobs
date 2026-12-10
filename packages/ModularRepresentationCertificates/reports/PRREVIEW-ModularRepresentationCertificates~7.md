# Review of ModularRepresentationCertificates (pull request #5002 at de4cd96)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 11 lines changed since `df695ad`, all in two docstrings of `Suggested.lean`; the previous review had no findings, and its one small correction and one format note are repaired. The rewritten sentence on §4.1 now agrees with README §4.1 and with the pinned Mathlib. One format note remains, not blocking. The two scope questions for the human reviewers stand.

## N01 — The docstring of `reindex_exponent_lifts` still abbreviates the owner as "source-owned by Vector §2.2"

`TauCetiRoadmap/ModularRepresentationCertificates/Suggested.lean`, line 91. No roadmap is called "Vector"; "owned by VectorValuedModularFunctions §2.2", as the module docstring already writes it, would let a reader find the section.

## Previous findings

The previous review (of `df695ad`) had no finding (no R-numbered point). Its small correction and format note at this head:

- C01 — repaired: the module docstring now lists the three implications of §4.1 (containment at positive level to finite image, to finite translation order, to semisimplicity), says they are not acceptance statements, and puts the level-specific conclusions under §4.2.
- N01 — repaired: the docstring reads "following from the coefficient rule for a single monomial"; the abbreviation "Vector §2.2" remains (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Module docstring: §4.1 containment at positive level gives finite image | `L=1`; `L=0` with the standard inclusion | `L=1`: `Γ(1)=⊤`, image trivial. `L=0`: `Γ(0)=⊥≤ker`, image `SL₂(ℤ)` infinite, so "positive level" is needed and stated | true; matches README §4.1 (`N,L≥1`) | none |
| Module docstring: finite image gives finite translation order | image of order `n`; standard inclusion | `B^n=1` by Lagrange; `t^n=[[1,n],[0,1]]≠I` and the image is infinite, consistent | true | none |
| Module docstring: `B^N=I` gives semisimplicity by separability of `X^N−1` over ℂ | `N=1`; `N=2`, `B=diag(1,−1)`; `B=[[1,1],[0,1]]` | `N=1`: `B=I`. `N=2`: `gcd(X²−1,2X)=1`. Jordan block: `B^N=[[1,N],[0,1]]≠I`, no witness exists | true; Mathlib needs `(N:ℂ)≠0`, which is `N≥1` | none |
| Module docstring: §4.2 conclusions need supplied results | README §4.2 control at `L=6` | `A=diag(−1,1)`, `R=[[ω,1],[0,1]]`: `1+ω+ω²=0` gives `R³=I`; commutator `[[1,−2],[0,1]]`, infinite order | true: `B⁶=I` alone gives no containment | none |
| `reindex_exponent_lifts` (docstring reworded) | one index, `P=1`, `h=single 0 1`, `m=1` | `h'=single 1 1`; left `[n=1]`, right `(h).coeff(n−1)=[n−1=0]` | holds; statement unchanged | N01 |

The rows for the untouched statements stand as in the previous review, of `df695ad`.

- Source locators checked against the text: none; the diff adds or changes no locator and no README line.
- Library declarations opened at the pin: `CongruenceSubgroup.instFiniteIndexGamma` (`[NeZero N]`) in `Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean`; `Polynomial.X_pow_sub_one_separable_iff` in `Mathlib/FieldTheory/Separable.lean`: both present and with the hypotheses the docstring's sentence relies on.
- Cross-roadmap citations resolved: none new; no changed section cites another roadmap (the docstring's mention of VectorValuedModularFunctions §2.2 is unchanged and was resolved in the previous review).
- Dependency check output: `depcheck: 33 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder is changed.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else. The diff changes docstrings only, so the six elaborated types are those of the previous review.
- Pull request text read against the head: it says the roadmap is added, that `Suggested.lean` states witness-adapter interfaces with omitted proofs, that the Laurent statement is a sign control, and names the two open suppliers; no sentence is contradicted by the head and the docstring change needs no mention.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms (ownership passages, as in the previous review; the change touches no owned object); local integer-lift and diagonal transport: owner VectorValuedModularFunctions §2.2, cited here; the `SL₂(ℤ)` presentation: owner the pinned Tau Ceti; nothing else shared.

Source independence: changed passages only; 2 passages (the module docstring's sentences on §§4.1–4.2, the docstring of `reindex_exponent_lifts`) compared with 1 source (Conrad's notes, Theorem 3.2 and Corollary 3.4, the locator of §4.1), none shared; largest share Conrad's notes, 5 of 9 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the central condition and exponents modulo integers are those of Gannon (2013) for vector-valued modular forms; the projective relations lifted in §1.3 are those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; logarithmic expansions are Knopp–Mason (2009). Rests on the README's references and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** No cited source states the roadmap's targets as theorems; the sources supply conventions. Of the six statements of `Suggested.lean`, four were proved in probes of one to eight lines from pinned declarations (`slLift`, `MonoidHom.eq_of_eqOn_dense`, closure induction); the file calls one of them a sanity check.
- **Scope.** The roadmap is organised around "certificates", defined in its Conventions as matrices with supplied proofs of exact equations. Whether such witness adapters are roadmap mathematics or implementation is for a human to decide.
