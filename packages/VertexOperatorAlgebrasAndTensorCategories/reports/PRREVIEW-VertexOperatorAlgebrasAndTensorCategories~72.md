# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at 281ec1c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 640 changed lines since `eb98a10`. The change is 114 headings given to existing items (compared word by word with the merge base: nothing but insertions), 77 new `*Needs:*` lines, the rewritten `*Needs:*` line of 0.3c, the new section 10.4 and one reference; the mathematics of 10.4 and the sampled sections is sound and the three remarks of the previous review are repaired. One finding: the fingerprint record calls the changes to 4.0a, 5.3a and 7.3 `editorial`, but on `main` those three ids name stray sentences of other sections, so recorded completion would pass to statements nobody proved. One small correction and one format note, neither blocking; nothing is left for a human to decide.

## R01 (P2) — The ids 4.0a, 5.3a and 7.3 name different text on `main` and at this head, so their change is not `editorial`

The record `goals/fingerprint-changes/VertexOperatorAlgebrasAndTensorCategories-0267fedd.toml` classifies all 14 changed units of the roadmap as `editorial` in one entry, which carries any completion recorded for a unit over to its new text. For eleven of them (the layers) that is right. For three it is not, because the id is attached to another statement:

- `4.0a` on `main` is the sentence that happens to begin a line with "4.0a." inside the paragraph of 4.0b ("4.0a. The geometric theorem, strong-generation bridge and leaf/closed-point comparison remain explicit suppliers …", 295 characters, fingerprint `e92017d70a2c`). At this head `4.0a` is the section `### 4.0a` (README line 1179): construct `HP₀(R_V) = R_V/{R_V,R_V}`, its functoriality, its dual as Poisson traces, and finite-dimensionality under C₂-cofiniteness.
- `5.3a` on `main` is the line "5.3a. After one explicit label equivalence obtain …" in the Hopf-link comparison of Layer 10. At this head it is `### 5.3a` (line 1907), the analytic-modularity interface of Layer 5.
- `7.3` on `main` is the line "§7.3. These are comparisons to their qualified interfaces …" in Layer 5, the tail of a citation of ModularFormsPartII §7.3. At this head it is `### 7.3` (line 2523): finite generation and length, cofiniteness and closure of the actual tensor objects.

In each case the statement the id now carries is not in the text the id had, so the kind is `strengthened`: the section is open for its new text. Replace the roadmap-wide entry by per-section entries, `strengthened` for these three and `editorial` for the eleven layers (the record is new in this pull request, so it can still be rewritten).

## C01 — The sentence "The prerequisites at the start of this layer suffice for this section" is not true of the sections that use an earlier section of their own layer

The 77 new `*Needs:*` lines all carry this one sentence. A layer's opening `**Needs:**` paragraph lists what the layer takes from outside; it does not list the layer's own sections, so for a section that builds on one the line names no prerequisite and a reader scheduling from it may start too early. Four I read in full: 7.3a (line 2532) says "Keep … 7.2's actual representability as prerequisites" and derives its statement "from 1.1–1.2, 1.6–1.7 and 7.2", while the paragraph opening Layer 7 names Layers 0–1, 1.2 and Layer 4; 5.5 (line 2271) uses "5.4's arithmetic supplier"; 1.7a (line 841) is built "on the canonical generalized modules of 1.2–1.3" with "1.6b's local Jordan bounds", while Layer 1's paragraph names 0.1–0.2; 1.6a (line 788) takes its modules from 1.2. The same holds for 1.3b (1.2b, 1.3a), 6.2 (6.1), 10.0b (10.0a) and 10.1 (10.0b). For each such section, list the earlier sections its text names beside the sentence (for 7.3a: `*Needs:* §§1.1, 1.2, 1.6, 1.7 and 7.2`); the sentence is right as it stands for sections such as 0.1, 0.2, 1.1, 2.2 and 8.1.

## N01 — Untouched text: three wrapped lines begin with a section id and a full stop (README lines 1198, 2140 and 3471)

"4.0a. The geometric theorem …", "§7.3. These are comparisons …" and "5.3a. After one explicit label …" are sentences that a line break left starting with an id, which is the form of a labelled paragraph; this is what gave those ids their text on `main` (R01). Re-wrapping the three lines so that the id does not open a line would remove the ambiguity for good.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 10.4 moderately rational (definition) | `V=ℂ1`, `ω=0`; rank-one Heisenberg; CGY §1 | `ℂ1`: `C₂(V)=0`, `dim R_V=1`, four clauses hold. Heisenberg: `R_V=ℂ[x]`, infinite-dimensional, fails. CGY (`CGY` lines 50–54): same four clauses, grading bounded below | determines its object; agrees with the source | none |
| 10.4 strongly rational ⇒ moderately rational | clause count | strongly rational = the four clauses + `V_n=0 (n<0)` + `V₀=ℂ1` (`CGY` lines 50–52); dropping two clauses weakens | true | none |
| 10.4 `*Needs:*` line | each clause against a section | simple → 0.2; carrier → 0.2a; admissible modules → 1.1; reducibility → 1.2; transport → 1.2a; `V′≅V` → 1.3, 1.3a; `C₂` → 4.0 | every clause has a listed provider | none (previous C01 repaired) |
| 0.3c `*Needs:*` line | four named declarations at the pin; A₁ | `integralForm` (`Basic.lean`), `IsEven` (`Even.lean`), `IsPosDef.finite_setOf_norm_le` (`PosDef/Finite.lean`), `restrictFullIsometry` (`Restriction.lean`) exist. A₁: half-norm 1, shell of half-norm ≤1 has 3 vectors | names resolve; statement unchanged | none |
| generic `*Needs:*` sentence (77 lines) | 7.3a, 5.5, 1.7a, 1.6a against their layer's opening paragraph | 7.3a uses 7.2, paragraph lists Layers 0–1, 1.2, 4; 5.5 uses 5.4; 1.7a uses 1.2, 1.3, 1.6b, paragraph lists 0.1–0.2; 1.6a uses 1.2 | sentence untrue for these | C01 |
| fingerprint units 4.0a, 5.3a, 7.3 | text of each id at `eb98a10` and at the head | base lines 1031, 3084, 1881 (stray sentences in 4.0b, Layer 10, Layer 5); head lines 1179, 1907, 2523 (the sections) | id names another section | R01 |
| fingerprint units Layer 0–Layer 10 | word diff of the README, base against head | 22 differences, all insertions: 20 heading titles, 0.3c needs text, 10.4, one reference; layer text only moves into new sections | `editorial` correct | none |
| 4.0b Etingof–Schedler (sample) | `ℂ[x,y]` with `{x,y}=1`; `ℂ[x]` with zero bracket | symplectic plane: 1 leaf, `R/{R,R}=0`. Zero bracket: every point a leaf, `R/{R,R}=ℂ[x]` infinite-dimensional | finiteness of leaves needed; `AK18` lines 117–118, 130–132 state Def 2.1, Thm 2.2 as cited | none |
| 5.1i trace identities (sample) | rank-1 Fock; A₁ lattice at `q¹`; affine shift | Fock: `q^(−1/24)∏(1−qᵐ)⁻¹=η⁻¹`. A₁: `(1+2q)(1+q)=1+3q+…`, 3 = `dim sl₂`. Affine: `q^(−c/24)∏(1−qᵐ)^(−d)=q^((d−c)/24)η^(−d)` | all three hold; `ModularForm.eta`, `eta_q_eq_pow`, `eta_ne_zero` at the pin | none |
| 7.3a (sample) | Huang 0712.4109 Theorem 3.24 | `Hua09` line 1007: finite abelian category, no tensor statement, as 7.3a says | locator right | C01 (needs line) |
| 7.2, 7.2a locators (cited by 7.3a) | Prop 4.1, 4.4, Thm 4.5, Cor 4.6, Cor 3.9 | `Hua09` lines 1035, 1081, 1094, 1183, 693: C₂ positive energy; finite fusion rules; `P(z)`-product in the category; closure; quasi-finite dimension | as cited | none |
| layers and ids at the merge base | 11 layer ids | 11 kept, 0 retitled, 0 removed; no item removed (diff has no deletion of words) | record kept | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3c | AffineLieAlgebras A6.1 | yes | yes | formal vertex algebras and the Borcherds identity |
| 0.3c | AffineLieAlgebras A7.1 | yes | yes | free-field prerequisites |
| 0.3c | IntegralLattices 0A–0B, 1A and 2A | yes | yes | labels of the native rows of that roadmap's Tau Ceti contracts (0A–0E, 1A–1F, 2A–2E) |
| 0.3a | AffineLieAlgebras A6.1–A6.2 | yes | yes | A6.2 constructs the vacuum vertex algebra `Vκ`; citation unchanged by the diff |
| 5.1i | QSeriesPartitionsAndMockModularForms §§1.6 and 3.5 | yes | yes | finite-prefix limits; partition-series adapters; unchanged by the diff |
| 5.1i | ThetaSeries §§2.4, 3.1 and 3.3 | yes | yes | rational-model bridge; convergence; `q`-expansions; unchanged by the diff |
| 0.3b | AffineLieAlgebras A6.1 and A7.1 | yes | yes | A6.1 formal vertex algebras and reconstruction; A7.1 Heisenberg algebra and Fock vertex algebra for any symmetric form; unchanged by the diff |
| 0.3d | AffineLieAlgebras A6.2 and A7.1 | yes | yes | A6.2 gives the PBW identification of `Vκ`, A7.1 the Fock module `Sym(⊕_(n>0) H t^(−n))`; unchanged by the diff |
| 0.3d | QSeriesPartitionsAndMockModularForms §§1.4 and 3.5 | yes | yes | formal positive-tail product `P̂₊` over any commutative ring; `Π_K` as its inverse; unchanged by the diff |
| 0.3d | ThetaSeries §§2.4 and 2.7 | yes | yes | rational model of an integral lattice; shells and representation numbers `r_L(t)`; unchanged by the diff |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes, for the lattice | §6.2 defines the Leech lattice over ℚ, §6.4 gives minimum four; the scalar-extension comparison with Λ is 0.3e's own work, no statement of Layer 6; unchanged by the diff |
| 5.1e | CertifiedModularFunctionComputation §4.2 | yes | yes | named as the owner of the radius-majorant specialization (its part on normal majorants from colored finite prefixes), not used as an input; unchanged by the diff |
| 5.3d | VectorValuedModularFunctions §§1.1, 1.2, 1.3, 1.4, 2.1 and 4.1 | yes | yes | §1.2 proves ρ-stability and `ρ(−I) = (−1)^k` on the value span, as 5.3d applies it; the rest are comparison targets; unchanged by the diff |
| 5.3d | ModularCovariantDifferentialEquations §§1.1, 1.2, 1.3 and 3.6 | yes | yes | §3.6 assumes ρ(T) semisimple with unit-modulus eigenvalues, the extra hypothesis 5.3d says must be proved; unchanged by the diff |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1 and 8.4a | yes | yes | real-analytic vector-valued spaces for half-integral weight; cusp expansion with general parabolic monodromy; unchanged by the diff |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | `IsVectorValuedForm` requires `ρ(−I) = 1` and ρ(T) semisimple, as 5.3d says when restricting its use; unchanged by the diff |
| 5.3e | VectorValuedModularFunctions §§4.1 and 4.2 | yes | yes | §4.1 independently supplied congruence kernel and pole clearing by Δ^m; §4.2 names `compare_via_scalar_sturm` and the finite coefficient test; unchanged by the diff |
| 10.4 | no other roadmap | n/a | n/a | its own §§0.2, 0.2a, 1.1, 1.2, 1.2a, 1.3, 1.3a, 4.0 |

- Previous remarks: C01 repaired ("*Needs:* §§0.2, 0.2a, 1.1, 1.2, 1.2a, 1.3, 1.3a, 4.0"); C02 repaired (the Creutzig–Gannon–Yang entry opens `## References`); N01 repaired in form (77 lines added), see C01 above for where the sentence is untrue.
- Source locators checked against the text: 9 (CGY §1; Arakawa–Kawasetsu Definition 2.1 and Theorem 2.2; Huang 0712.4109 Theorem 3.24, Propositions 4.1 and 4.4, Theorem 4.5, Corollaries 4.6 and 3.9). The other sampled sections (0.3, 0.3a, 1.2, 1.6a, 1.7a, 2.2, 2.3, 5.1f, 5.5, 6.3, 8.1) cite no published source in their text; 9.2b's "HLZ VIII §12" was not opened (text untouched).
- Library declarations opened at the pin: 7 (the four of 0.3c; `ModularForm.eta`, `eta_q_eq_pow`, `eta_ne_zero` in `Mathlib/NumberTheory/ModularForms/DedekindEta.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 143 roadmaps, 742 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exits 0 with no message; the file is unchanged by the pull request and declares nothing (its docstring names each headline as not statable), so there is no signature to compare and no one-tactic probe; 10.4 adds no headline.
- Pull request text: the sentences on this roadmap (headings for existing items, explicit prerequisites, 10.4, the 7.3 line, 14 fingerprints) agree with the head; no change outside the folder besides the sibling roadmap and the record. `metadata.toml`: `math.QA`, `core = true`, unchanged.
- Filed text: none found.
- Overlap check: read TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms; nothing shared ("moderately rational" is defined in no other roadmap, on main or open; the sibling FiniteTypeAVOARealization cites 10.4). The two other open pull requests that change this roadmap merge cleanly with this head.
- Source independence: 1 passage compared with 1 source (changed passages only: 10.4 against CGY §1), none shared beyond the four-term list of hypotheses the mathematics forces; largest share not recounted and contents not compared, since the change adds, removes and reorders no layer.
- Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.
- Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- 9.2b's source line (FHL skew symmetry, HLZ VIII §12) was not read against the texts: the section's wording is untouched and only its heading is new.

## Source issues

- none

## For the human reviewers

- none
