# Review of SUTypeUnitaryReconstruction (pull request #6723 at 5f6aecb)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the root-of-unity step has left 1.1, and 1.2 now excludes the unit-circle parameters from the positive Markov trace, which is what TypeAHeckeAlgebras §3.7 states; the three small corrections and the format note are repaired as well, and the repairs introduce no new problem. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 — repaired: 1.1 ends "Section 1.2 uses the positive Markov trace to prove Q∈(0,1]" and its Needs line cites TypeAHeckeAlgebras §§1.1, 3.1 only; 1.2 proves tr(a₁)∉{0,1} and applies §3.7 to the pulled-back trace.
- C01 — repaired: 1.1 now reads "Q∈(0,1] or Q=e^(iα) with 0<α≤2π/3"; 1.2 excludes α=2π/3 with the rest (l=3 leaves no k with 2≤k≤l−2).
- C02 — repaired: the module docstring says "The first two follow from the native quadratic relation …; the third follows from the definitions when `1 + μ² ≠ 0`."
- C03 — repaired: `metadata.toml` has `core = true` after the topic.
- N01 — repaired: 0.2 cites "[CP] §10.1" and References has the entry for Chari and Pressley, Cambridge University Press, 1994.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 range of the provisional parameter | α=2π/3; α=π/2; real Q | γ=1/(4cos²(α/2)): α=2π/3 gives 1, α=π/2 gives 1/2; Q>0 gives γ≤1/4; closed endpoint ⇔ γ=1 allowed, matching γ∈(0,1] | holds | none |
| 1.2 tr(a₁)∉{0,1} ⇒ Q=e^(±2πi/l), η_W=a_(−k), 2≤k≤l−2 | l=3, 4, 5; k=1, l−1 | a=(q−T)/(q+q⁻¹)=1−(native projection), so tr(a)=η_W=1−η; a_k+a_(−k)=1; a_(−1)=0, a_(−(l−1))=1−a_(l−1)=1; l=3: no k; l=4: a_(−2)(i)=1/2; l=5: 0.382, 0.618 | agrees with TypeAHeckeAlgebras §3.7 | none |
| 1.2 hypotheses of §3.7 | Q=e^(iα), 0<α≤2π/3 | \|μ\|=1, Q≠±1 since α<π; trace is a positive Markov trace for the unit-circle involution of §3.1, hence an Ocneanu trace (§2.1) | covered | none |
| 1.2 "positive quotient is too small" | a_i↦0 on the symmetric summand of X^n | alcove of §3.7 bounds λ₁−λ_k≤l−k, so the scalar representation leaves the quotient for large n, while X_(n)⊂X^n for all n by 0.1 | holds | none |
| `jordansGenerator_eq_sub_smul_exteriorProjection` (docstring changed) | μ=i; 1+μ²≠0 | μ=i: right side −1, left iT; with h: (1+Q)·(1+Q)⁻¹(Q−g)=Q−g, by the definitions alone | docstring true | none |

The rows for the untouched statements stand as in the previous review, of `fcf7469`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CategoricalOperatorAlgebras §§CA1a, CA2a | yes, on main | yes: CA1a the dagger C*-category, sums and subobjects; CA2a the dagger tensor structure, conjugate solutions and dimensions | citation unchanged; only the Sources line of 0.2 changed |
| 0.2 | TypeAHeckeAlgebras §§1.1–1.3, 2.4 | yes, on main | yes: §§1.1–1.3 the μ-normalised algebra, its relations and branching; §2.4 the finite-colour Jimbo representation and its convention | citation unchanged |
| 0.2 | GenericQuantumGroupTensorCategories §§0.1–0.2 | yes, on main | yes: §0.1 the generic type-1 module model; §0.2 highest weights, with characters and tensor multiplicity spaces preserved under transport | citation unchanged; the rank d−1 compact real form is a target of 0.2 itself |
| 0.2 | QuantumGroups §§2.1–2.2, 3.1–3.3, 4.1–4.2 | yes, on main | yes: unitary corepresentations and unitarisation, the Hopf *-core, duals, algebraic compact type and the two completions | citation unchanged |
| 1.1 | TypeAHeckeAlgebras §§1.1, 3.1 | yes, on main | yes: carrier and relations; the real and unit-circle involutions | §3.7 no longer cited |
| 1.1 | CategoricalOperatorAlgebras §CA2a | yes | yes: standard solutions, End(X^n) as *-algebras | unchanged |
| 1.2 | TypeAHeckeAlgebras §§1.1–1.3, 2.1–2.2, 2.4, 3.1 | yes | yes: tower, branching, Ocneanu trace and radicals, Jimbo trace, involutions | unchanged |
| 1.2 | TypeAHeckeAlgebras §§3.6–3.7 | yes | yes: §3.7 states positivity iff η∈{0,1} or Q=e^(±2πi/l) with η_W=a_(−k), 1≤k≤l−1, and the alcove quotient; §3.6 the real case and row support | the use R01 asked for |
| 1.2 | CategoricalOperatorAlgebras §CA2a | yes | yes: the standard trace and its faithfulness | unchanged |

- Source locators: none added by the change; [J] Lemma 5.7 is no longer cited, and the remaining locators of 1.1 and 1.2 (Lemma 5.2, Notation 5.3, Lemma 5.5, Corollary 5.6, Proposition 5.9, Theorem 5.10, Remark 5.11) were checked in the previous review. The closed endpoint in 1.1 is weaker than Lemma 5.5 as printed and is what its proof gives.
- Supplier sections opened on main: TypeAHeckeAlgebras §§3.6 and 3.7, read in full.
- Cross-roadmap citations resolved: 9 rows above, 4 roadmaps, all on main.
- Dependency check: `depcheck: 140 roadmaps, 691 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; no statement changed, only the module docstring.
- Automatic checks: all passed at this head; no change outside the folder; no fingerprint change.
- Pull request text: title and description agree with the head (nine numbered sections, three admitted sanity checks, the import line); the change since `fcf7469` removes or renumbers nothing they describe.
- Filed text: none found.

Overlap check: read SLTypeTensorReconstruction, TypeAFusionReconstruction, TypeAHeckeAlgebras; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 3 passages compared with 1 source (the supplier section TypeAHeckeAlgebras §3.7 and, from the previous review's reading, Jor14 Lemma 5.7 and Theorem 5.10), none shared; largest share Jor14, as before; no layer added, removed or reordered, so the contents were not compared again.
Research link: Layers 1–3 are the C*-form of the Kazhdan–Wenzl classification and the embedding theorem of Jordans (2014); Layer 4 is the twisted SU_q(n) of Neshveyev–Yamashita (2015); Etingof–Gelaki–Nikshych–Ostrik (2015), §8.27.5, records the classification. Rests on the sources read.
Scope: mainstream mathematics — Jordans, Internat. J. Math. 25 (2014) no. 9, 1450081; Neshveyev–Yamashita, J. Math. Soc. Japan 67 (2015) 637–662; Etingof et al., Tensor Categories, AMS 2015, §8.27.5. Venues read from the arXiv records' journal references and the book; the pull request's author is no author of a cited source; lowest rung is the library's Hecke algebra and C*-category classes.

## Filed text

Filed text: none found.

## Not verifiable

- Jor14 was not opened again in this round: the change adds no locator, and the route of 1.2 now rests on TypeAHeckeAlgebras §3.7, which was read.
- [CP] Chari–Pressley §10.1: not opened; it is cited only as the reference Jordans gives at the opening of his §4.
- Wenzl, Invent. Math. 92 (1988), Theorem 3.6(b): not read; taken as TypeAHeckeAlgebras §3.7 states it.

## Source issues

- none

## For the human reviewers

- none
