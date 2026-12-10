# Review of ModularRepresentationCertificates (pull request #5002 at 8081f38)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 30 lines changed since `6b1f614`. The one finding of the previous review is repaired: §4.3 now requires `AllowedInput d ↔ AllowedInput e` along every datum transport, and with that clause the relative assembly follows from its listed providers in both directions. The three small corrections and the format note of the previous review are repaired as well, and there are no new small corrections or format notes. The three scope questions for the human reviewers stand.

## Previous findings

- R01 — repaired: the transport bullet of §4.3 reads "prove `AllowedInput d ↔ AllowedInput e`. Both directions are required", the assembly quantifies `∃w:DatumTransport d (catalogue i)`, and the two-datum instance is recorded after the Checks as a negative control.
- C01 — repaired: the needs line of §4.3 cites "VectorValuedModularFunctions §1.1 for invertible actual-function transport and §§2.1–2.2", and the supplier table and the scope paragraph now list §§1.1–1.3, 2.1–2.2.
- C02 — repaired: §4.3 fixes "an actual object type X(d) and a predicate `Target(d,·)`", a group G_i acting on X(catalogue i), a finite type J_i and points r_ij, and calls the assembly "a conditional composition boundary for consumers".
- C03 — repaired: the dependency lines near the end of the README have an entry ending "→ 4.3 conditional assembly", with the sections of the needs line of §4.3.
- N01 — repaired: the supplier is named VectorValuedModularFunctions in full at every place where the README had the abbreviation (§§3.2, 3.3, 4.2 and the interface table).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3 relative assembly, left to right | `d` allowed with `Target(d,x)`; `w : d → catalogue i` from no-loss | Target transport gives `Target(catalogue i,T_w x)`; fixed-entry classification gives `j,g` with `T_w x=g•r_ij` | holds from the listed providers | none |
| §4.3 relative assembly, right to left | `i,w,j,g` with `T_w x=g•r_ij` | classification: `Target(catalogue i,T_w x)`; transport: `Target(d,x)`; soundness: `AllowedInput(catalogue i)`; equivalence along `w`: `AllowedInput d` | holds; the previous failure is repaired | none |
| §4.3 negative control (one-way preservation) | `D={d₀,e}`, only `e` allowed, one entry `e`, transports `d₀→e`, `e→e`, one-point spaces, `Target` true, trivial group | soundness, no-loss (only `e`, via `e→e`), forward preservation (vacuous at `d₀`), Target transport hold; at `d₀` left `False ∧ True`, right `True` | true as stated; the two-way clause fails at `d₀→e` (`False ↔ True`), so the instance is excluded | none |
| §4.3 assembly, empty cases | `I` empty; `AllowedInput` empty; `D` empty | `I=∅`: no-loss forces no allowed `d`, both sides `False`. `AllowedInput=∅`: soundness forces `I=∅`, both sides `False`. `D=∅`: vacuous | consistent | none |
| §4.3 assembly, two transports from one `d` | `w : d→catalogue i`, `w' : d→catalogue i'` | right side is existential in `(i,w)`; each `T_w` has its own Target equivalence; either witness gives the left side | holds | none |
| §3.2 integer-lift sign (cited text, supplier name changed) | constant 1, lift `r=0→1` | `a'(n)=a(n+1)`: `a'(−1)=a(0)=1`; the supplier's §2.2 states `a'_j(n)=a_j(n+m_j)` | agrees with the supplier | none |

The rows for the untouched statements stand as in the previous review, of `6b1f614`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | VectorValuedModularFunctions §2.1 | yes, at its open head: "Fixed cusp expansion" | yes: the width-w monodromy `M`, its exponents and the gauge `exp(2πi r_jτ/w)` | name written in full at this head |
| 3.2 | VectorValuedModularFunctions §2.2 | yes: the paragraph on local integer-lift and diagonal-coordinate transport | yes: `a'_j(n)=a_j(n+m_j)` at a fixed strict width, complex shifts allowed | same sign as §3.2 here |
| 3.2 | VectorValuedModularFunctions §3.2 | yes: "Augmented principal part, including exponent zero" | yes: the exponent-zero coefficient is part of the augmented data under the unitary weight-zero hypotheses | none |
| 3.3 | VectorValuedModularFunctions §§2.1–2.2 | yes | yes: `PM=M'P` gives zero entries across unequal eigenvalues, integer `d_lj=r_j−s_l`, `a'_l(n)=Σ_j P_lj a_j(n−d_lj)` | none |
| 4.2 | VectorValuedModularFunctions §4 | yes: §4.1 takes `Γ(N) ≤ Γ` with `ρ` trivial on `Γ(N)` and all-cusp bounds as supplied inputs | yes, as a boundary: the containment is an input there, as the sentence here says | not in the needs line, by design |
| 4.3 | VectorValuedModularFunctions §1.1 | yes: "Holomorphic specialization and scalar agreement" | yes: an intertwiner sends `F` to `P ∘ F`; an invertible one transports every cusp condition | Target preservation itself is a hypothesis of §4.3 |
| 4.3 | VectorValuedModularFunctions §§2.1–2.2 | yes | yes: the coordinate and expansion transport of the rows above | none |

- Source locators checked against the text: none; the diff adds or changes no locator, and of the sampled targets the changed text touches §§3.2, 3.3, 4.2 (the supplier's name only) and 4.3 (which cites no source).
- Library declarations opened at the pin: none new; the changed text names no declaration.
- Cross-roadmap citations resolved: 7 (the table above), against VectorValuedModularFunctions at its open head; that roadmap is a new roadmap in an open pull request, which the description names as a supplier that merges first.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder is changed.
- Automatic checks: one form check reported the word "catalogue" sixteen times in §4.3 (set aside below); the others passed. Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else; the diff does not touch the file, so the six elaborated types are those of the previous review.
- Pull request text read against the head: the second paragraph of the description states the two-way `AllowedInput` clause, the quantified object types, groups and indices, and the negative control, as the head has them; it says `Suggested.lean` is unchanged, which the diff confirms; no sentence is contradicted.
- Headline statements: §4.3 calls itself a boundary for consumers and adds nothing to `Suggested.lean`; the six declarations are unchanged.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; transport of functions along an intertwiner: owner VectorValuedModularFunctions §1.1, used here as a hypothesis; local integer-lift and diagonal transport: owner VectorValuedModularFunctions §2.2; the `SL₂(ℤ)` presentation: owner the pinned Tau Ceti; the assembly over a finite list of input data in §4.3 is stated in none of them; nothing else shared.

Source independence: changed passages only; 3 passages (the rewritten opening and bullets of §4.3, its negative control, the new dependency line) compared with 0 sources, since none cites one and none restates a passage of the README's four references; largest share Conrad's notes, 5 of 9 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the central condition and exponents modulo integers are those of Gannon (2013) for vector-valued modular forms; the projective relations lifted in §1.3 are those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; logarithmic expansions are Knopp–Mason (2009). Rests on the README's references and the texts read.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words reported "catalogue" in §4.3, where it is the mathematical name of a finite indexed family of input data and not a list of targets or a trace of the drafting process.

## Source issues

- none

## For the human reviewers

- **Scope.** No cited source states the roadmap's targets as theorems; the sources supply conventions. Of the six statements of `Suggested.lean`, four were proved in earlier probes of one to eight lines from pinned declarations; the file calls one of them a sanity check.
- **Scope.** The roadmap is organised around "certificates", defined in its Conventions as matrices with supplied proofs of exact equations. Whether such witness adapters are roadmap mathematics or implementation is for a human to decide.
- **Scope.** §4.3 (README lines 174–190) cites no source and is stated over an unspecified datum carrier, predicate and list; its assembly is a few lines of logic from its hypotheses. Whether such a schema of obligations belongs in a roadmap is for a human to decide.
