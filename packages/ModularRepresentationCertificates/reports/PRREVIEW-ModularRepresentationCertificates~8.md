# Review of ModularRepresentationCertificates (pull request #5002 at 6b1f614)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. This is an incremental re-review of the 18 lines changed since `de4cd96`, which add §4.3 and reword one docstring. The equivalence that §4.3 calls the relative assembly is false in its reverse direction under the hypotheses the section lists, because nothing makes `AllowedInput` pass back from a list entry to the datum transported to it; one added clause repairs it. There are three small corrections and one format note, none blocking, and the two scope questions for the human reviewers stand.

## R01 (P2) — The relative assembly of §4.3 does not follow from its listed providers: its right-hand side does not give `AllowedInput d`

An implementer who takes the five bullets of §4.3 as the hypotheses cannot prove the stated equivalence `AllowedInput d ∧ Target(d,x) ↔ ∃i,w,j,g, T_w(x)=g•r_ij` (README line 182), and a consumer who uses it from right to left concludes that a datum is allowed when it need not be.

From right to left the proof has `w : DatumTransport d (catalogue i)`, gets `Target(catalogue i, T_w x)` from the fixed-entry classification and `Target(d,x)` from the Target transport, and has `AllowedInput(catalogue i)` from entry soundness. It then needs `AllowedInput d`, and the only provider is the clause "prove preservation of AllowedInput" (line 180), which gives no direction. Read forwards (allowed `d` gives allowed `e`), the statement fails. Take `D={d₀,e}`, `AllowedInput` true at `e` only, `I` a one-point type with `catalogue=e`, transports `d₀→e` and `e→e`, every `X` a one-point space, `Target` true everywhere, the trivial group and `r` the point. Entry soundness, no-loss, forward preservation (vacuous at `d₀`), Target transport and the fixed-entry classification all hold. At `d=d₀` the left side is `False ∧ True` and the right side is true. The instance is not artificial: the transport of line 180 is allowed to change the normalization, and `AllowedInput` may fix it.

The smallest repair is in the transport bullet: require `AllowedInput d ↔ AllowedInput e` for every `w : DatumTransport d e` (or state that `DatumTransport` is symmetric and preservation holds along the inverse), and say in the assembly that `w` ranges over `DatumTransport d (catalogue i)`. The instance above would then serve as a negative-control Check.

## C01 — The needs line of §4.3 cites VectorValuedModularFunctions without a section

Line 186 cites "VectorValuedModularFunctions' existing actual-function/coordinate-transport interfaces", so a reader cannot tell which statement is consumed. At that roadmap's open head, §1.1 states that an intertwiner `P` sends `F` to `P ∘ F` and that an invertible `P` transports every cusp condition, and §§2.1–2.2 hold the coordinate side. Name §1.1 and §§2.1–2.2 in the needs line, and add §1.1 to the VectorValuedModularFunctions row of the supplier table, which lists §§1.2, 1.3, 2.1–2.2 only.

## C02 — §4.3 uses `Target`, `X(d)`, the acting group and `r_ij` without introducing them

Lines 181–182 speak of "the actual object spaces X(d)", a predicate `Target(d,x)`, an element `g` of an unnamed group acting on `X(catalogue i)`, and representatives `r_ij`, none of which is defined in the section or in the Conventions. One sentence fixing them (for each datum `d` a type `X(d)` and a predicate `Target(d,·)` on it; for each entry `i` a group `G_i` acting on `X(catalogue i)` and a finite family `r_ij` of its points) would make the assembly a statement with stated quantifiers. As written it is then a composition of its hypotheses by a few lines of logic; if it is kept as a boundary statement for consumers rather than as a target for an implementer, saying so would help.

## C03 — The dependency lines near the end of the README have no entry for §4.3

The section headed "Dependency DAG" ends at `1.2 + independently proved quotient representation → 4.2` (line 228). §4.3 states its own order in prose (line 184); a line there for §4.3, with the sections its needs line lists, would keep the two in agreement.

## N01 — The README still abbreviates the supplier as "Vector"

The docstring of `reindex_exponent_lifts` now names VectorValuedModularFunctions in full; the README keeps "Vector §2.1", "Vector §3.2" and "Vector §2.2" (lines 124, 134, 136, 148, 215). The full name would let a reader find the sections.

## Previous findings

The previous review (of `de4cd96`) had no finding (no R-numbered point). Its format note at this head:

- N01 — repaired in the Lean file: the docstring reads "source-owned by VectorValuedModularFunctions §2.2"; the same abbreviation remains in the README (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3 relative assembly, left to right | `d` allowed, `w : d → catalogue i` from no-loss | `Target(d,x)` ⇒ `Target(catalogue i,T_w x)` ⇒ `T_w x = g•r_ij` | holds from the listed providers | none |
| §4.3 relative assembly, right to left | `D={d₀,e}`, only `e` allowed, one entry, one-point `X`, `Target` true, trivial group | all five providers hold (forward reading); at `d₀` left `False`, right `True` | fails without `AllowedInput e → AllowedInput d` | R01 |
| §4.3 relative assembly, empty cases | `I` empty; `AllowedInput` empty | `I=∅`: no-loss forces no allowed `d`, both sides `False`. Empty `AllowedInput`: left `False`; right may hold | `I=∅` fine; the second is R01's failure again | R01 |
| §4.3 Check: a list of valid entries may omit a class | `D={d,e}`, both allowed, no transport between them, `catalogue=(e)` | entry soundness holds; no-loss fails at `d` | true | none |
| §4.3 Check: empty `AllowedInput` makes no-loss vacuous | `AllowedInput=∅`, any `catalogue` | `∀d, False → …` holds; no existence asserted | true | none |
| §4.3 Check: translation-only intertwiner insufficient "by §2.1" | §2.1's control: standard inclusion, `P=B` | `PB=BP`; `PA=[[1,−1],[1,0]]`, `AP=[[0,−1],[1,1]]`, unequal | true, and §2.1 has that Check | none |
| `reindex_exponent_lifts` (docstring reworded) | one index, `P=1`, `h=single 0 1`, `m=1` | `h'=single 1 1`; left `[n=1]`, right `h.coeff(n−1)=[n−1=0]` | holds; statement unchanged | none |

The rows for the untouched statements stand as in the previous review, of `de4cd96`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | VectorValuedModularFunctions (no section named) | yes, at its open head: §1.1 (an intertwiner sends `F` to `P ∘ F`; an invertible one transports every cusp condition), §§2.1–2.2 | yes for the transport of functions along an invertible intertwiner; Target preservation and the fixed-entry classification are hypotheses of §4.3, not cited results | C01: name the sections |

- Source locators checked against the text: none; the diff adds no locator, and §4.3 (the one sampled target in the changed text) cites no source.
- Library declarations opened at the pin: none new; §4.3 names only finite types, equivalences and group actions of Mathlib in general terms.
- Cross-roadmap citations resolved: 1 (the row above), against VectorValuedModularFunctions at its open head.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder is changed.
- Automatic checks: one form check reported the word "catalogue" eleven times in §4.3 (set aside below); the others passed. Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else; the diff changes one docstring, so the six elaborated types are those of the previous review.
- Pull request text read against the head: its third paragraph describes §4.3 as the head has it; the description says the roadmap is added and names the two open suppliers; no sentence is contradicted by the head.
- Headline statements: §4.3 is not among the README's interface table or its summary and adds nothing to `Suggested.lean`; the six declarations are unchanged.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; transport of functions along an intertwiner: owner VectorValuedModularFunctions §1.1, used here as a hypothesis; local integer-lift and diagonal transport: owner VectorValuedModularFunctions §2.2; the `SL₂(ℤ)` presentation: owner the pinned Tau Ceti; the assembly over a finite list of input data in §4.3 is stated in none of them (FiniteLinearConstraintCertificates states an orbit assembly over representatives for one fixed input, a different statement); nothing else shared.

Source independence: changed passages only; 2 passages (§4.3, the docstring of `reindex_exponent_lifts`) compared with 0 sources, since neither cites one and neither restates a passage of the README's four references; largest share Conrad's notes, 5 of 9 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the central condition and exponents modulo integers are those of Gannon (2013) for vector-valued modular forms; the projective relations lifted in §1.3 are those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; logarithmic expansions are Knopp–Mason (2009). Rests on the README's references and the texts read.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words reported "catalogue" in §4.3, where it is the mathematical name of a finite indexed family of input data and not a list of targets or a trace of the drafting process.

## Source issues

- none

## For the human reviewers

- **Scope.** No cited source states the roadmap's targets as theorems; the sources supply conventions. Of the six statements of `Suggested.lean`, four were proved in probes of one to eight lines from pinned declarations (`slLift`, `MonoidHom.eq_of_eqOn_dense`, closure induction); the file calls one of them a sanity check.
- **Scope.** The roadmap is organised around "certificates", defined in its Conventions as matrices with supplied proofs of exact equations. Whether such witness adapters are roadmap mathematics or implementation is for a human to decide.
- **Scope.** The new §4.3 (README lines 174–188) cites no source and is stated over an unspecified datum carrier, predicate and list; whether such a schema of obligations for later classifications belongs in a roadmap is for a human to decide.
