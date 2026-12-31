# Review of BasedRingsAndFusionGradings (pull request #6418 at b49b31c)

**Verdict:** accepted

**Summary.** Accepted: the folder is byte-for-byte what the review of `c41f2cf` accepted, and this round read the pull request's title and the new opening block of its description against the head. There are no findings. One small correction is carried over: a sentence in the description's block for the previous head still misstates which sections of BraidedFusionAndModularData cite this roadmap's commutator material. There are no format notes. The three matters for the human reviewers stand.

## C01 — The description still says §§4.4, 4.5 and 4.6 of BraidedFusionAndModularData cite this roadmap's §§3.1–3.2 and 3.4 "for the same material", which holds for §4.5 only

A reader who uses the description to learn which sections consume the commutator construction of §§3.2 and 3.4 here gets the wrong list. The sentence, in the block headed "Previous head `c41f2cf`", is "§§4.4, 4.5 and 4.6 already cite BasedRingsAndFusionGradings §§3.1–3.2 and 3.4 for the same material". At this head the *Needs:* line of BraidedFusionAndModularData §4.4 cites §3.4 alone (README line 567), that of §4.5 cites §§3.1–3.2 and 3.4 (line 576), and that of §4.6 cites §§1.2 and 3.2 (line 589), which it uses for the dimension-one criterion and the universal grading, not for the commutator subcategory.

A sentence that would be right: "§4.4 already cites BasedRingsAndFusionGradings §3.4 and §4.5 cites §§3.1–3.2 and 3.4 for the same material; §4.6 cites §§1.2 and 3.2 for the dimension-one criterion and the universal grading." Neither README needs to change.

## Previous findings

The review of `c41f2cf` had no findings (no R-numbered point). Its one small correction is accounted for here:

- C01 of the previous report — not repaired: the description's block for `c41f2cf` still reads "§§4.4, 4.5 and 4.6 already cite BasedRingsAndFusionGradings §§3.1–3.2 and 3.4 for the same material"; written again as C01 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 `dimension_one_iff_basis_inverse`, cited by BraidedFusionAndModularData §4.6, whose *Needs:* line the head changes | Ising (σ²=1+ψ); K₀(Rep S₃) (ρ²=1+ε+ρ) | Ising: χ(ψ)=1, ψ·ψ=1; χ(σ)=√2, σσ=1+ψ≠1. S₃: χ(ε)=1, ε²=1; χ(ρ)=2, ρ²≠1 | iff holds in both directions on all four basis elements | none |
| §3.2 universal grading `exists_universal_grading`, cited by the same line | Ising; K₀(Rep S₃) | Ising: A_ad=⟨1,ψ⟩, components {1,ψ},{σ}, U(A)=ℤ/2. S₃: ρ ∈ ρρ*, so A_ad=A, U(A)=1, only the trivial faithful grading | universal property consistent; the nilpotent and non-nilpotent case differ as expected | none |

The rows for untouched statements stand as in the previous review, of `c41f2cf`.

- Change checked: 0 lines in the folder since `c41f2cf` (README, the 27 Lean declarations, `metadata.toml` with `core = true`). Against the base the folder is new: 3 files, 450 insertions. The diff outside the ten folders the pull request owns and its fingerprint record is empty.
- Description against the head, new opening block: "The ten-roadmap scope is unchanged" (ten folders changed against the base); "The other nine folders' files are unchanged since their approvals at `c41f2cf`" (among the ten, README or `Suggested.lean` changed only in BraidedFusionAndModularData; FiniteTensorAndExactModuleCategories and PivotalSpherical differ in the generated progress and status files that came with the merge of main, which the block says); §4.6's *Needs:* line names §1.5 (line 589); the record has one roadmap entry and 28 section entries, 2 `strengthened` (counted: 29 entries, 2 strengthened; 18+28=46 transitions). The title describes the change. All agree with the head except the carried sentence of C01.
- Citations of this roadmap by the changed passage: BraidedFusionAndModularData §4.6 cites §§1.2 and 3.2; §1.2 states the dimension-one/basis-inverse equivalence (README line 62) and §3.2 the universal grading (line 120). Both hold. No section of this folder changed, so no supplier-citation table is owed.
- Automatic checks: every worker check passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside. Fresh elaboration of `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean` exited 0 with 14 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Fingerprints: no unit of this folder changes fingerprint; there is no kind to read.
- Filed text: none found.

Overlap check: the prior ownership audit stands for FusionCategoriesOverArbitraryFields, MultitensorFusionGraphs, PivotalSpherical, BraidedFusionAndModularData and TensorFibreFunctorsAndReconstruction; nothing shared beyond what was settled: categorical cyclotomic characters belong to BraidedFusionAndModularData §4.7, abstract formal codegrees to this roadmap §4.2, the commutator subring to this roadmap §§3.2 and 3.4. No open pull request changes this roadmap, none drops an id it cites, and no cited id is defined only by an open revision.

Source independence: changed passages only; 0 passages changed in the folder, 0 new source comparisons. Largest share remains EGNO, 10 of 16 section source lines. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The description says that the repository's continuous-integration jobs pass at this head (the validation of the roadmap's form, the check that every section states its needs without a cycle, and the compilation of the Lean file). Those results were not read from the continuous-integration service, so the sentence is unconfirmed as written; run locally, the supplier-direction check, the check of the sections' needs and the elaboration of the Lean file all pass.
- The description's cross-references to other open pull requests by number were not opened in this round; they concern other folders.
- The description is longer than the part quoted to this review; what follows the cut was not read.
- Ostrik's publication venue was not confirmed from the publisher; no source passage changed in this round.

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.
