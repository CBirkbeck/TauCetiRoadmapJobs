# Review of ThetaChainsOnDefiniteUnitaryGroups (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `f89b300`: the sentence added to the route of 3.1f on the hypotheses (S1)–(S3), and the four citations of the labels of FiniteReductiveGroups, which now point to its §5.2 instead of §5.7. Both are correct at this head: the inclusion `A ∩ B ⊂ Λ` does follow from the first half of (S3) alone, and FiniteReductiveGroups §5.2 is where the definition of the label of a character now stands. There is no finding. One small correction (the description does not mention the move of that definition) and one format note remain, neither blocking; nothing new is left for a human beyond the standing facts at the end.

## C01 — The description does not say that the definition of the label of a character moved from FiniteReductiveGroups §5.7 to §5.2

A reader of the description who knows the family's citations of "FiniteReductiveGroups §5.7 (labels)" is not told that they changed. At this head the paragraph "An irreducible character `χ` of `GL_n(𝔽_q)` **has label** `m` if …", with the labelled form of a label as the monic polynomial `∏_O P_O^{m(O)}`, stands in FiniteReductiveGroups §5.2 (it stood in §5.7 at `f89b300`), and this roadmap's four citations follow it (in 2.9a, twice; in the Dependencies of Layer 2; in the supplier contract). The description mentions §5.7 only for its generality. A sentence would do, for example: "In FiniteReductiveGroups the definition of the label of a character moves from 5.7 to 5.2, so that the stated needs of its sections form no cycle; ThetaChainsOnDefiniteUnitaryGroups 2.9a cites it there."

## N01 — Several `*Sources:*` lines still name topics rather than sources

"*Sources:* (construction)" (line 479), "(Minkowski; composition)" (2562), "(finite Fourier analysis)" (2634), "(stabiliser denominators)" (2825) and "(divisibility of `ℚ̄^×`)" (1928) read better with the source named, for example "*Sources:* Minkowski's bound (Serre, §1.1, Theorem 1)".

## Questions for the author

- The method label of 3.7 says that the identities it describes "are the statements of [FormalProof], at level `0`", but 3.7 names no file or declaration of the formal proof, unlike the other sections. Which declarations are meant? Without a name I could not find them in the source. (Asked in the previous review; 3.7 is unchanged.)

## Previous findings

- The previous report had no finding (no R-numbered remark). Its small correction, note and question, for the record:
- C01 (3.1f: (S1), (S2) and half of (S3) unused, unexplained) — repaired: "Of (S1)–(S3) the route uses only the inclusion `A ∩ B ⊂ Λ` drawn from the first half of (S3); the three conditions are the hypotheses under which [FormalProof] states (a) and (b)."
- N01 (topical `*Sources:*` lines) — not repaired: written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result |
|---|---|---|---|
| 3.1f, added sentence: `A ∩ B ⊂ Λ` from the first half of (S3) | `m ∈ A ∩ B`, `b ∈ B ∩ Λ` | `m, b ∈ B` self-dual, so `Im H(m, b) ∈ ℤ`; first half of (S3) with `a = m ∈ A` gives `m ∈ Λ`; (S1), (S2) not used | holds |
| 3.1f (b), the only other use of the inclusion | `S_A` of `(Λ∩A)/(Λ∩A∩B)`, `S_Λ` of `A/(A∩Λ)` | `t − x` represents `A/(Λ∩A∩B)`; equals `A/(A∩B)` exactly when `A∩B ⊂ Λ`; index `[A : A∩Λ]·[Λ∩A : Λ∩A∩B]` | holds |
| 3.1f (a), (b) without (S1), (S2) | previous review's instance: `V = ℂ`, `A = 2ℤ + (i/2)ℤ`, `B = (1/2)ℤ + 2iℤ`, `Λ = {a + bi : a ≡ b mod 2}` | (S1), (S2) fail; both sides of (b) `−0.29312 + 7.79755i` (value of the previous review, not recomputed) | sentence true |
| 2.9a tame condition, "roots of a label, FiniteReductiveGroups §5.2" | supplier §5.2 at this head | §5.2: "has label `m`"; labelled form `∏_O P_O^{m(O)}`, monic, degree `n`, nonzero constant term; roots in `k̄^×`; the `2m + 1` elements `1, χ_{v,j}^{±1}` of `𝔽_g^×` are roots of degree-one factors | agrees |
| Remaining citations of §5.7 | whole README | 0 occurrences of "FiniteReductiveGroups … 5.7"; 4 of §5.2 (lines 1492, 1613, 1709, 2913) | consistent |

The rows for the statements the change does not touch stand as in the previous review, of `f89b300`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9a | FiniteReductiveGroups Conventions (tame labelled form) | yes | yes | the choice `(t, ι)` and `t_n(γ₀)` for a generator of tame inertia |
| 2.9a | FiniteReductiveGroups §5.2 (labels) | yes | yes | definition of the label of a character and its labelled form, moved here from §5.7 |
| 2.9a | FiniteReductiveGroups §2.2 | yes | yes | Gelfand–Graev multiplicity one |
| 2.9a | FiniteReductiveGroups §2.7 (b) | yes | yes | Bessel-type induced representations, block `W` of size `k` |
| 2.9a | HermitianFormsAndLattices §§2.3, 5.2 (d)(ii) | yes | yes | unchanged; as resolved in the previous review |
| 3.1f | none outside the roadmap (3.1a, 3.1e) | — | — | — |

- Source locators checked against the text: none new; the change adds no locator. The seeded sample falls in the change at 2.9a and 3.1f only; their [FormalProof] names stand as verified in the previous review.
- Library declarations opened: none; the change names none.
- Cross-roadmap citations resolved at this head: 4 of 4 changed (FiniteReductiveGroups §5.2 in 2.9a twice, in the Dependencies of Layer 2 and in the supplier contract), with the three neighbouring ones of the same `*Needs:*` line.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave no message; the file declares nothing and is unchanged, so there is no signature to compare and no declaration to probe.
- Record: no heading added, removed or renumbered since `f89b300`. No path outside `TauCetiRoadmap/` differs from the merge base.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, RowTowerAndRallisIdentities, GluedTargetAndDivisionInequality, SeesawForThetaChains, LocalGainOfThetaChains, CongruenceModulesOfThetaLifts; nothing shared. Two open pull requests (tree-wide citation and sectioning revisions) conflict with this one in other folders, none in this folder.
- Source independence: changed passages only; 1 passage (the added sentence of 3.1f) compared with 1 source ([FormalProof], Lean statements without prose), none shared; largest share [FormalProof], 94 file-and-declaration locators; arrangement not compared, since the change adds, removes and reorders no layer.
- Research link: the chain lift, its source lattices and its top period are steps of Alpöge's formal proof of GRH for Dirichlet L-functions (2026; README summary and `Announcement`), built on Gross's algebraic modular forms (1999), theta correspondence for compact pairs (Kashiwara–Vergne 1978, Howe 1989) and Shimura's CM theta functions (1976). Rests on the README.

## Not verifiable

- The claim that [FormalProof] uses 3.1e (a), (b) "for the consistency 3.1d (o)": untouched; not traced in this round either.
- Gras and Munnier 1998, Green 1980, Shimura 1976, Mumford 1970, Howe 1989, Weil 1955, Gross 1999, Kashiwara–Vergne 1978, Bannai–Kobayashi 2010, Amir-Khosravi 2018: origins of sections the change does not touch; not read in this round.

## Source issues

- none

## For the human reviewers

- Neither decision recorded for this pull request concerns this folder: it removes, moves and renumbers no section, so none was applied.
- The source with the largest share of locators, [FormalProof], is a Lean formalisation in a public repository announced in 2026 (`Announcement`), not a refereed publication; 3.1e and 3.1f have no other source.
- [FormalProof] was read from the operator's copy of the public repository, which states no licence. The README cites file paths and declaration names only.
