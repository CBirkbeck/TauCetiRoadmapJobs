# Review of ModularRepresentationCertificates (pull request #5002 at df695ad)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 67 lines changed since `927abc1`; the previous review had no findings, and its five small corrections and two format notes are repaired. The rewritten formulas of §§3.2–3.3 recompute and agree with VectorValuedModularFunctions §§2.1–2.2 at its open head. One small correction (a new docstring sentence that misdescribes §4.1) and one format note remain, neither blocking. The two scope questions for the human reviewers stand.

## C01 — The module docstring's new sentence on §4.1 describes implications that §4.1 does not contain

`TauCetiRoadmap/ModularRepresentationCertificates/Suggested.lean`, lines 18–20: "The small-level forward implications of §4.1 require the named native normal-closure or separately supplied quotient results, rather than following from this quotient witness." The forward implications of README §4.1 are: kernel containment gives finite image; finite image gives finite order of `B`; a translation-order witness gives semisimplicity. None is level-specific, none uses a normal-closure theorem, and neither the README nor the pinned libraries name one; the "small-level" implications are the subject of §4.2, and the same docstring ends "No small-level normal-closure theorem is used". A reader looking for why the §4.1 implications are absent from the file is sent to a result that does not exist.

The smallest repair is to make the sentence say what is the case: the three forward implications of §4.1 are not stated in the file (the first rests on Mathlib's finite index of `CongruenceSubgroup.Gamma L` for `L > 0`, the third on separability of `X^N − 1` over ℂ), and the level-specific implications of §4.2 are supplied by the caller. If the first of them (`Γ(L) ≤ ker ρ` with `0 < L` gives a finite range) is meant as a target, it is statable at the pins and could be stated instead.

## N01 — The docstring of `reindex_exponent_lifts` says "proved from the coefficient rule" above a `sorry`

"Follows from the coefficient rule for a single monomial" would say the same without claiming a proof; "source-owned by Vector §2.2" would read more plainly as "owned by VectorValuedModularFunctions §2.2".

## Previous findings

The previous review (of `927abc1`) had no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 — repaired: the docstring now reads "Proofs are deliberately omitted. The file states native generator, scalar-lift, intertwiner, invariance and supplied-quotient interfaces"; the new sentence on §4.1 is C01 above.
- C02 — repaired: "The formal Laurent statement is a coefficient-sign sanity check of monomial multiplication … it is not a second exponent-transport theorem"; the table row says the same.
- C03 — repaired: docstrings now say the nonzero and unit hypotheses "follow from the displayed scalar and projective equations and are redundant", and that the implication "also holds at level zero".
- C04 — repaired: the rows read "A,B in any target group and the two relation witnesses; native slLift supplies the presentation" and "An arbitrary supplied form Q and invariance on a generating set".
- C05 — repaired: the sentence "Suggested.lean and metadata are unchanged" is gone; the description says the pull request adds the roadmap and names the head its CI statement refers to.
- N01 — repaired: the formulas of §§3.2–3.3 are in code spans with Unicode; `rho_c`, "period2", "SAME" and "equation(8.63)" are gone.
- N02 — repaired: §1.1 says "Mathlib `MonoidHom.eq_of_eqOn_dense`" and gives both Mathlib files.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.2 integer lift (changed wording) | constant 1, lift `m=1`; `1/12→13/12` | `a'(n)=a(n+1)`: `a'(-1)=a(0)=1`; leading label `0→-1` | holds; equals Vector §2.2 `a'_j(n)=a_j(n+m_j)` | none |
| 3.2 period change (changed wording) | `B=i`, `r=1/4`, `w=2`, `R=1/2`; `R=1/4` | `d=2·1/4−1/2=0`, `ℓ=2n`, `(ℓ+R)/2=n+1/4`; `R=1/4`: `d=1/4∉ℤ`, `e^{2πi/4}=i≠B²=−1` | holds | none |
| 3.3 diagonal transport (changed wording) | `P=I`, `s_j=r_j+m_j`; general `P` | `q^{s_l}h'_l=Σ P_lj q^{r_j}h_j` gives `d_lj=r_j−s_l`; `d_jj=−m_j`, `a'_j(n)=a_j(n+m_j)` | holds; same formula as Vector §2.2 | none |
| `representation_of_scalar_lift_witness` (docstring: hypotheses redundant) | general; `A=2I`, `B=3I`, `λ=1/2`, `μ=1/3` | `(λA)⁴=λ⁴a=1`; `(λμAB)³=λ³μ³bA²=λ²A²` iff `λμ³b=1`; `λ⁴a=1⇒λ,a≠0`; `(AB)³=bA²` unit ⇒ `AB`, `B` units; `a=16`, `b=54`, `λμ³b=1` | docstring claim true | none |
| `kernel_containment_of_quotient_witness` (docstring: holds at `L=0`) | `L=0`, `L=1` | `ZMod 0=ℤ`, reduction injective, `Γ(0)=⊥ ≤ ker ρ`; `L=1`: target trivial, `ρ S=ρ T=1`, `ρ=1` | docstring claim true | none |
| `reindex_exponent_lifts` (docstring: sign check) | `P=1`, one index, `h=1`, `m=1` | `h'=single 1 1`, `coeff n = [n−1=0]`, matches `(h).coeff(n−m)` | holds; marked a sanity check | N01 |
| Table row for `representation_of_generator_certificate` | elaborated type | inputs `A B : G`, `A^4=1`, `(A*B)^3=A^2`; no presentation argument | row now matches | none |
| 4.1 forward implications (touched by C01) | standard inclusion; `Γ(L)≤ker ρ`, `L>0` | `t^n=[[1,n],[0,1]]≠I`; image a quotient of `SL₂(ℤ)/Γ(L)`, finite index at `L>0`; no normal closure enters | README true; docstring sentence misdescribes | C01 |

The rows for the untouched statements stand as in the previous review, of `927abc1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | VectorValuedModularFunctions §2.1 | yes (open head) | yes: `M` the action of `T^w` at a chosen cusp, gauge `exp(2πi r_jτ/w)` | none |
| 3.2 | VectorValuedModularFunctions §2.2 | yes (open head) | yes: the paragraph on local integer-lift transport gives `a'_j(n)=a_j(n+m_j)` at a fixed width | none |
| 3.2 | VectorValuedModularFunctions §3.2 | yes (open head) | yes: augmented principal part including exponent zero | none |
| 3.3 | VectorValuedModularFunctions §§2.1–2.2 | yes (open head) | yes: `PM=M'P`, `d_lj=r_j−s_l`, the two displayed formulas, `P` not assumed invertible | none |
| References | BraidedFusionAndModularData §3.2 | yes (open head) | yes: presentation with the EGNO (8.63) relations | spacing only changed |

- Source locators checked against the text: none new in the diff (the EGNO locator changed only in spacing); Gannon §2.2 (arXiv v1) and Knopp–Mason §2.2 (arXiv v1) reopened for the wording comparison.
- Library declarations opened at the pin: `MonoidHom.eq_of_eqOn_dense` in `Mathlib/Algebra/Group/Subgroup/Ker.lean` and `SpecialLinearGroup.SL2Z_generators` in `Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean`, the two files §1.1 now names: both present.
- Cross-roadmap citations resolved: 5 (table above), at the open heads of the two suppliers.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder is changed.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else. The six elaborated types are unchanged from the previous review (the diff changes docstrings only); no section variable is used.
- Pull request text read against the head: it states that the roadmap is added, that `Suggested.lean` states the interfaces, the two open suppliers, and that the Laurent statement is a sign control; no sentence is contradicted.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms (ownership passages, as in the previous review; §§2.1–2.2 of the first read again in full); local integer-lift and diagonal transport: owner VectorValuedModularFunctions §2.2, cited here; the `SL₂(ℤ)` presentation: owner the pinned Tau Ceti; nothing else shared.

Source independence: changed passages only; 4 passages (§3.2 two paragraphs, §3.3, the module docstring) compared with 2 sources (Gannon §2.2, Knopp–Mason §2.2), none shared beyond formulas; largest share Conrad's notes, 5 of 9 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the central condition and exponents modulo integers are those of Gannon (2013) for vector-valued modular forms; the projective relations lifted in §1.3 are those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; logarithmic expansions are Knopp–Mason (2009). Rests on the README's references and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** No cited source states the roadmap's targets as theorems; the sources supply conventions. Of the six statements of `Suggested.lean`, four were proved in probes of one to eight lines from pinned declarations (`slLift`, `MonoidHom.eq_of_eqOn_dense`, closure induction); the file now calls one of them a sanity check.
- **Scope.** The roadmap is organised around "certificates", defined in its Conventions as matrices with supplied proofs of exact equations. Whether such witness adapters are roadmap mathematics or implementation is for a human to decide.
