# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at c15c476)

**Verdict:** accepted

**Summary.** Accepted: no finding. The 8 changed lines repair the small correction and the format note of the previous review: §2.2a now says that commutation of the exponent matrix L with `ρ(−I)` is a condition the roadmap adds to Candelori–Franc Proposition 3.2, which was read again at its locator and agrees, and §2.1c's source qualification is respelled and reworded. There is no small correction and no format note. The points left for the human reviewers are those of the previous review: the merge order relative to the open revision that defines ModularCovariantDifferentialEquations §3.6, and the scope notes.

## Previous findings

- none: the previous report, of `0ef7205`, had no finding. Its small correction and format note are accounted for here.
- C01 (Proposition 3.2's "central-adapted extension") — repaired: "Use Proposition 3.2's extension V_(0,L)(ρ), with L commuting with ρ(−I). This is a condition added here: the proposition's statement does not impose it, but its central gluing compatibility uses it."
- N01 (spacing and wording leftovers) — repaired: §2.1c reads "Gannon2013 Theorem 3.2" and "separately specified supplier contracts"; the description reads "Theorems 3.2/3.3" and "Layer 4".

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §2.2a: Proposition 3.2's statement has no commutation condition, its gluing compatibility uses one | Source read at Definition 3.1, Proposition 3.2 and proof, p. 6 | Statement: every L with `ρ(T)=exp(2πiL)`. Proof needs `φ_L(−I·(v,τ))=−φ_L(v,τ)`, i.e. `exp(−2πiτL)ρ(−I)=ρ(−I)exp(−2πiτL)` | README sentence true |
| §2.2a: the added condition is not automatic | ρ = trivial ⊕ standard, basis e₁; e₂,e₃; `L=L₀+P`, `L₀=(2πi)⁻¹E₂₃`, `P=E₁₁+E₂₁` | `P²=P`, `PL₀=L₀P=0`, so `exp(2πiL)=ρ(T)`; `ρ(−I)Pe₁=e₁−e₂`, `Pρ(−I)e₁=e₁+e₂` | L is an exponent matrix not commuting with `ρ(−I)`; condition needed |
| §2.2a: the condition holds where the roadmap uses it | `ρ(−I)` scalar (whole-matrix central compatibility); λ=(1,−1) on trivial rank two | scalar `ρ(−I)` commutes with every L; diagonal L commutes with `ρ(−I)=I` | consistent with lines 721–724 and the rank-two example |
| §2.2a: Remark 5.6 covers "every such constructed bundle" | Remark 5.6, p. 15 | free-module theorem asserted for every `V_(0,L)(ρ)`, not only standard exponents | matches the README |
| §2.1c source qualification | wording only | "Theorem 3.2"; "separately specified supplier contracts"; no statement changed | stands |

The rows for the untouched statements stand as in the previous review, of `0ef7205`.

Neither changed passage (§2.1c's source qualification, §2.2a's second paragraph) cites another roadmap, and the two sections' Needs lines name only this roadmap's own sections, so there is no supplier-citation row to add; the citations of the previous review stand (ModularCovariantDifferentialEquations §3.6 still defined only at the head of its open revision, which the description names as merging first).

- Source locators checked against the text: 3 in Candelori–Franc arXiv:1506.09192v2 (Definition 3.1 and Proposition 3.2 with proof, p. 6; Remark 5.6, p. 15).
- Library declarations opened at the pins: none; the change names none.
- Cross-roadmap citations resolved: none in the changed passages; the one id only an open revision defines is unchanged.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since the previous review, so its signature comparison and one-tactic probe stand.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: the change touches none of its targets (§2.1c and §2.2a are not in it); they stand as previously read.
- The pull request's text read against this head: it states the commutation clarification and the README-only scope of the change; no sentence contradicted.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations (main and its open revision) and CertifiedModularFunctionComputation (open); nothing shared beyond what the previous review recorded: the horocycle estimate of §2.1d, owned here, which CertifiedModularFunctionComputation states in a retained-coefficient form and would cite.

Source independence: changed passages only; 2 passages compared with 1 source (Candelori–Franc), none shared; largest share Gannon2013, 27 of 36 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Candelori–Franc, the proofs of Theorems 4.3 and 4.7 and the GAGA input: statements read, proofs not checked.
- Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": not read, as in the previous review; the change does not touch what rests on them.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- **Gap** in Candelori–Franc (arXiv:1506.09192v2) at Proposition 3.2, p. 6: the source says every exponent matrix L gives an extension, the gluing map being compatible with ±I; it should require L to commute with ρ(−I), which fails for some exponents of trivial ⊕ standard; affects the proof.

## For the human reviewers

- Merge order: §1.2e cites ModularCovariantDifferentialEquations §3.6, which main lacks; only that roadmap's open revision by the same author defines it (README lines 280, 314, 1515, 1542). The description names the revision as merging first.
- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a state no source theorem; they are derived in the README from the S-law, the native Sturm bound and linear algebra.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
- The previous review illustrated the Proposition 3.2 gap with `ρ(T)=I`, `ρ(−I)=diag(1,−1)`, which is not a representation of SL₂(ℤ) (`ρ(T)=I` forces ρ trivial); the rank-three instance in the table above replaces it. The README never used that example.
