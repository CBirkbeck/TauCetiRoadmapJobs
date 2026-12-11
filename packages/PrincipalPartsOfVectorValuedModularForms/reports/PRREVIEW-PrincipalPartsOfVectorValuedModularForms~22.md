# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 0ef7205)

**Verdict:** accepted

**Summary.** Accepted: no finding. The 105 changed lines repair all three small corrections of the previous review and answer its question on §2.2a; the new statements (the centred-period adapter of §2.1d, the reading of Candelori–Franc beyond their Definition 3.8, the rank-two example with λ=(1,−1), the two new supplier contracts and the two new references) were recomputed and read against their sources and hold as written. One small correction and one format note remain, neither blocking. The points left for the human reviewers are those of the previous review: the merge order relative to the open revision that defines ModularCovariantDifferentialEquations §3.6, and the scope notes.

## C01 — "Proposition 3.2's actual central-adapted extension" attributes to the source a condition that only the roadmap imposes

In the new paragraph of §2.2a (line 704) a reader who opens Candelori–Franc at Proposition 3.2 finds an extension claimed for every exponent matrix L with `ρ(T)=exp(2πiL)`, with no condition relating L to `ρ(-I)`. The condition is needed: the proof's compatibility of the gluing map with `±I` uses `exp(−2πiτL)ρ(-I)=ρ(-I)exp(−2πiτL)`, which fails for `ρ(T)=I`, `ρ(-I)=diag(1,−1)` and L a non-diagonal matrix with eigenvalues 0 and 1. The roadmap's requirement is therefore right, and the later sentence "retain an exponent adapted to the ± central decomposition, or prove commutation with ρ(-I)" (lines 721–722) states it as the roadmap's own. Say so at line 704 as well, for example "Proposition 3.2's extension `V_(0,L)(ρ)`, for L commuting with `ρ(-I)` (a condition added here; the proposition's proof uses it)".

## N01 — Two leftovers of the spacing and wording points

§2.1c's source qualification still has "Theorem3.2" (line 556) and "open suppliers" (line 561); the description has "Theorems3.2/3.3" and "Layer4".

## Previous findings

- none: the previous report, of `030f8b8`, had no finding. Its small corrections, format notes and question are accounted for here.
- C01 (Knopp–Mason unresolvable) — repaired: References now give "Knopp–Mason, Logarithmic vector-valued modular forms, arXiv:0910.3976v1, §3.4, Theorems 3.11 and 3.13" with both hypotheses, and a Candelori–Franc entry.
- C02 (supplier contracts, §1.1 adapter) — repaired: contracts "Period coefficient bound" and "Compatible-weight weak frame" added; §2.1d's Needs now reads "§1.1's pointwise bound for an unshifted [0,1] period, this section's centered-period and real-gauge adapter".
- C03 (description omits the new supplier) — repaired: the description says "§2.1d consumes CertifiedFourierApproximation §1.1 (on main) for the coefficient bound."
- N01 (state-of-work sentences) — partly repaired: the six passages named were rewritten; "open suppliers" stays at line 561 (N01 above).
- N02 (missing spaces) — partly repaired: all named instances fixed; "Theorem3.2" stays at line 556 (N01 above).
- Question on §2.2a (exponents beyond Definition 3.8) — answered: a new paragraph names Propositions 3.2–3.3, Theorem 4.7 and Remark 5.6 as the route and adds the λ=(1,−1) example; see C01 for its one imprecision.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §2.1d centred-period adapter and bound `|a_j(ℓ)|≤M exp(π(ℓ+r_j))` | G(x)=F_j(x+i/2)exp(−2πi r_j x), shift y=x+1/2 | G is 1-periodic; coefficient of G(·−1/2) on [0,1] is exp(−πiℓ) times that of G; `|exp(−2πi(ℓ+r_j)(x+i/2))|=exp(π(ℓ+r_j))` | holds; phase has modulus one, sup unchanged |
| §2.1d use of CertifiedFourierApproximation §1.1 | w=1 in the supplier | supplier: `|c_n|≤B` for g on [0,w] with `|g|≤B`; no shift or centred period there | contract and Needs now say exactly this |
| §1.2e hypotheses of the frame | supplier §3.6 at its open head; Knopp–Mason Thm 3.11 | supplier assumes semisimple ρ(T), unit-modulus eigenvalues, `ρ(-I)=(-1)^w I`; source: `ρ(S²)=εI`, standing `|λ|=1` | README sentence and contract match |
| §2.2a reading beyond Definition 3.8 | Prop 3.2, Prop 3.3, Thm 3.4, Thm 4.7, Rem 5.6 read; character a=0, t=±1 | Thm 3.4: `V_(k,L)≅L_(k−12t)`: t=1 gives `Δ·M_(k−12)`, t=−1 gives `Δ⁻¹·M_(k+12)` | consistent; Remark 5.6 covers every `V_(0,L)(ρ)`; C01 on the commutation condition |
| §2.2a example, trivial rank two, λ=(1,−1) | graded module; weight-0 extraction; weight sum | `M^λ_w=Δ·M_(w−12)e₁⊕Δ⁻¹·M_(w+12)e₂`; `B_(−12)=Δ⁻¹`, `B_12=Δ` (a=b=0, c=∓1) so G=(e₁,e₂); Σk_i=12−12=0=12·Tr L | holds; P_λ has kernel and cokernel of dimension 1, as the text allows |
| §2.1b, §2.1c, §4.2a changed Needs and closing sentences | wording only | no statement changed; §2.1c still leaves c(ρ,k) to §2.1 | stands |

The rows for the untouched statements stand as in the previous review, of `030f8b8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2e, supplier contracts | ModularCovariantDifferentialEquations §3.6 | only at the head of its open revision (named in the description as merging first) | yes | weight-w weak columns, det ≢ 0, semisimple unit-circle T, `ρ(-I)=(-1)^w I` |
| §2.1d, supplier contracts | CertifiedFourierApproximation §1.1 | main | yes | bound on [0,w] from a pointwise bound; the shift is this section's own |
| §2.1d | VectorValuedModularFunctions §§1.1, 2.1 | main | yes | holomorphic specialization; fixed cusp expansion |
| §2.1d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | main | yes | carrier; expansion with general parabolic monodromy |

- Source locators checked against the text: 7 in Candelori–Franc (Props 3.2, 3.3 p. 6; Thm 3.4 p. 7; Thm 3.7, Def 3.8 p. 9; Thm 4.7 p. 13; Thm 5.5(i), Rem 5.6 pp. 14–15), 2 in Knopp–Mason (§3.4, Thms 3.11 and 3.13, with the standing hypothesis on the eigenvalues of ρ(T)).
- Library declarations opened at the pins: none new; the change names none.
- Cross-roadmap citations resolved: 4 roadmaps, 6 sections (table above).
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since the previous review, so its signature comparison and one-tactic probe stand.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: of its targets the change touches §§2.1b, 2.1c, 2.1d and 2.2a, checked above; the others stand as previously read.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations (main and its open revision) and CertifiedFourierApproximation (main); nothing shared beyond what the previous review recorded: the horocycle estimate of §2.1d, owned here, which the open CertifiedModularFunctionComputation also states in a retained-coefficient form and would cite.

Source independence: changed passages only; 5 passages compared with 2 sources (Candelori–Franc, Knopp–Mason), none shared; largest share Gannon2013, 27 of 36 locators (the previous count of 31 plus the five Candelori–Franc locators the change adds); no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Candelori–Franc, the proofs of Theorems 4.3 and 4.7 and the GAGA input: statements read, proofs not checked.
- Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": not read, as in the previous review; the change does not touch what rests on them.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- **Gap** in Candelori–Franc (arXiv:1506.09192v2) at Proposition 3.2, p. 6: the source says every exponent matrix L gives an extension, the gluing map being compatible with ±I; it should require L to commute with ρ(−I), which the compatibility uses; affects the proof.

## For the human reviewers

- Merge order: §1.2e cites ModularCovariantDifferentialEquations §3.6, which main lacks; only that roadmap's open revision by the same author defines it (README lines 280, 314, 1513, 1540, 1614). The description names the revision as merging first.
- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a state no source theorem; they are derived in the README from the S-law, the native Sturm bound and linear algebra.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
