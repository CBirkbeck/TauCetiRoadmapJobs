# Review of NoncommutativeAndEquivariantIwasawa (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `e0cd262`. The change returns the exact-annihilator theorem for `H¹_f` to §F.6, moves the local monodromy theorem over perfect residue fields into §F.6.2, and removes the citations of PadicHodgeRegulators and of PadicDifferentialEquationsAndRigidCohomology §RD.2.33 as suppliers; each changed statement was recomputed and the two cited roadmaps were read at this head. Accepted: no finding; ten small corrections (three new, one partly carried, six carried unrepaired from the previous review) and two format notes, none blocking. Two points of design are left for the human reviewers.

## C01 — The annihilator theorem does not say that `V` is de Rham, and it is false without that

In the finite-complex paragraph of §F.6 (line 3941) the new sentence "For finite `K/ℚ_p`, prove that `H¹_f(K,V)` and `H¹_f(K,V*(1))` are exact annihilators" follows directly on "The kernel definition makes sense for all continuous finite-dimensional `V`", so a reader may take `V` to be arbitrary. Take `K=ℚ_p` and `V=L(η)` for a character `η` whose Hodge–Tate–Sen weight is not an integer. Then `(C_p(i)⊗V)^{G_K}=0` for all `i`, so `D_cris(V)=D_dR(V)=0` and `(B_dR/B_dR^+⊗V)^{G_K}=0`; the companion sequence gives `H¹_f(K,V)=0`, and likewise `H¹_f(K,V*(1))=0`, while `H⁰=H²=0` and `dim H¹(K,V)=1`. The annihilator of `0` is the whole line. The paragraph opens with a de Rham `V`, the route uses the finite complex, and PadicHodgeRegulators §1.6, which now takes the identity from here, says "`V` de Rham".

Smallest change: "For finite `K/ℚ_p` and de Rham `V`, prove that …".

## C02 — "The unit-root argument of Kedlaya, §§6.1–6.5" is not where that paper treats the unit-root case, and its argument starts from Tsuzuki's theorem

§F.6.2 (line 3977) now says "Use the unit-root argument of Kedlaya, *A p-adic local monodromy theorem*, §§6.1–6.5, for general perfect residue fields". In arXiv v4, §§6.1–6.5 are the whole of Chapter 6 (matrix approximation and factorization, descent of the special slope filtration, the logarithmic form). The unit-root statement is Proposition 6.11 in §6.4 (p. 79), and its proof takes Tsuzuki's finite-monodromy theorem (Tsuzuki, Theorem 5.1.1) for algebraically closed `k` and `q=p` as given, then extends to `q=p^f` by a direct-sum construction and to general `k` by a compactness argument (kedlaya-monodromy lines 3210–3238). An implementer who opens the locator finds no proof of the algebraically closed case, and §F.6.1's fixed-basis results are stated for finite coefficient fields only. The locator list at the end of the paragraph already names Proposition 6.11.

Smallest change: "Use Kedlaya, Proposition 6.11 (§6.4), which reduces general perfect `k` and `q=p^f` to the algebraically closed case with `q=p`", and one clause saying how that case is proved here (Tsuzuki's theorem with its locator, or the §F.6.1 argument extended to `W(k̄)[1/p]`-coefficients).

## C03 — The dual exponential, an item of §F.6 on `main`, is now neither stated nor cited anywhere in the README

On `main` the finite-complex paragraph of §F.6 says "Construct the dual exponential through the connecting maps and local trace" and asks for the exponential/dual-exponential adjunction. The previous head replaced this by a sentence naming PadicHodgeRegulators §1.4 as the place where it is defined; this change deletes that sentence, and the README no longer contains the words "dual exponential" or the name of that roadmap. PadicHodgeRegulators §1.4 ("Kato's dual exponential") does state the map and its adjunction at this head, so nothing is unowned, but a reader comparing this README with its text on `main` cannot tell where the item went.

Smallest change: one sentence in `## Scope and ownership`: the dual exponential and its adjunction with the exponential of §F.6 are stated by PadicHodgeRegulators §1.4, on the cochains and exponential of §F.6.

## C04 — The ownership paragraph still calls the monodromy theorem of §F.6.2 "finite-coefficient", and the "stage" labels remain

In Ownership comparisons (line 4407): "slope theory, finite-coefficient local monodromy and the embedded differential lattice". After this change §F.6.2 proves local monodromy over perfect residue fields with overconvergent Frobenius, as the table under §F.6.3 and PadicDifferentialEquationsAndRigidCohomology §§RD.2.31–RD.2.33 now say. Write "local monodromy over perfect residue fields". The remainder of the previous review's C03 also stands as form: "stage 1", "stages 1–3" (lines 3977, 3986, 3990, 3992, 3994, 4000) name what are now §§F.6.1–F.6.3, and "the Needs clause" is now three Needs lines. The substance of that remark is repaired: §F.6.3 no longer needs §RD.2.33, so "Stages 1–3 use only the earlier inputs" is true again.

## C05 — Carried: the Check of §F.6.1 attributes the fixed-field hypotheses to the fixed-basis theorem

Line 3971 is unchanged: "The finite-coefficient fixed-basis argument has its stated fixed-field hypotheses". The body of §F.6.1 and the last Check of §F.6.2 (line 3986) say the fixed-basis input needs none; the hypotheses on `C₀` belong to the representation equivalence. Smallest change as before: "The Frobenius-fixed-basis theorem here is for finite coefficient fields; the fixed-field hypotheses belong to the representation equivalence over `C₀`."

## C06 — Carried: `H¹_f` is defined here by the kernel that SelmerIwasawaCohomology §4.9 also defines, with no sentence relating the two

Line 3941 still names the kernel of `H¹(K,V)→H¹(K,B_cris⊗V)` without saying that SelmerIwasawaCohomology §4.9 defines the same subspace for finite `K/ℚ_p`. One clause saying that §4.9 receives it on finite `K` and adds the lattice and discrete conditions would settle it. The point weighs a little more now that the annihilator theorem for this subspace is proved here.

## C07 — Carried: the supplier contracts do not name the suppliers this pull request adds

`## Exact supplier contracts` still has no entry for FieldOfNorms §§0.7, 1.5, 2.2–2.3, 5.1–5.2, ArithmeticGaloisDuality §R02.1.2 or PerfectoidTowers §P9.0, and does not list PadicPeriodRings §§0.6, 2.5, 2.8; its sentence "Section F.6 constructs the finite-field continuous-cohomology comparison" (line 4507) is narrower than §F.6. The two other suppliers the previous remark named (PadicDifferentialEquationsAndRigidCohomology §RD.2.33, PadicHodgeRegulators §1.6) are no longer cited, so nothing is owed for them.

## C08 — Carried: Cherbonnier–Colmez is cited without a theorem number and has no entry in the References

Line 3959 is unchanged ("Introduction and the overconvergence theorem"). Give the number in the published paper and add the entry; Berger, Théorème 1.3, can stand beside it.

## C09 — Carried, untouched text: the determinant-cancellation Check of §F.6 is right only for `K=ℚ_p`

Line 3948: "For the trivial representation it is zero". On `K₀=ℚ_{p²}` the map `1−φ=1−σ` has kernel `ℚ_p` and rank one. Adding "For `K=ℚ_p`" makes it true.

## C10 — The description does not state what the pull request does to this roadmap

Against `main`, for this folder, the description leaves out: (a) §F.6 no longer constructs a dual exponential or states its adjunction (it says only that PadicHodgeRegulators §1.4 defines the map); (b) §F.6.2 now proves the quasi-unipotent, finite-étale and logarithmic local monodromy theorems over perfect residue fields with overconvergent Frobenius, which PadicDifferentialEquationsAndRigidCohomology §§RD.2.31–RD.2.33 take from it; (c) suppliers added: FieldOfNorms, ArithmeticGaloisDuality §R02.1.2, PerfectoidTowers §P9.0; supplier dropped: PerfectoidSpaces; (d) the differential branch of §F.6 becomes §§F.6.1–F.6.4.

Text that would be right, added to the second paragraph: "§F.6 no longer constructs a dual exponential or its adjunction and keeps the annihilator theorem for `H¹_f`. Its differential branch becomes §§F.6.1–F.6.4; §F.6.2 proves local monodromy over perfect residue fields, and PadicDifferentialEquationsAndRigidCohomology §§RD.2.31–RD.2.33 cite it there. §F.6 now takes the cyclotomic field of norms from FieldOfNorms instead of PerfectoidSpaces."

## N01 — Carried: `blochKatoF K V` is in code font but is declared nowhere

Line 3941; the neighbouring proposed names are written in prose. Write it without backticks.

## N02 — The Needs line of §7.15 describes §F.6 by the cohomology comparison only

Step 2 of §7.15 uses the exact-annihilator theorem, which after this change comes from §F.6; the Needs line (4068) lists "§F.6 (the fundamental-sequence cohomology comparison)". Adding "and the annihilator theorem for `H¹_f`" to the parenthesis keeps the line item by item.

## Previous findings

- The previous review (of `e0cd262`) was an acceptance with no finding; there is no R-numbered point to account for. Its seven small corrections and one format note: C03 partly repaired (C04 here); C01, C02, C04, C05, C06, C07 and N01 not repaired (C05–C10 and N01 here).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.6: `H¹_f(K,V)` and `H¹_f(K,V*(1))` exact annihilators, finite `K/ℚ_p` | `K=ℚ_p`: `V=ℚ_p`; `V=L(η)`, `η` of non-integer Hodge–Tate weight | `ℚ_p`: `dim H¹_f=1` (unramified), `dim H¹_f(ℚ_p(1))=1` (units), `h¹=2`, pairing zero by reciprocity. `L(η)`: `0+0≠1`. | True for de Rham `V`, false otherwise: C01. |
| Route of the annihilator theorem: finite complex, Bloch–Kato duality calculation, pairing of §F.3 | §F.3 at this head; domain of the Needs line | §F.3 supplies local duality and the local Euler characteristic at `K/ℚ_p` (line 1751); Needs line of §F.6 lists §F.3; no roadmap outside is needed. | Inputs owned; PadicHodgeRegulators no longer cited. |
| §F.6.2: unit-root theorem and local monodromy for perfect `k_C` | Kedlaya §2.1, Proposition 6.11, Theorem 6.12; `C=W(k)[1/p](π)`, `π²=p`, `σ_C=(φ²,π↦−π)` | Kedlaya: `O` finite totally ramified over a Cohen ring, `σ=σ₀^f`; Prop. 6.11 separable `K` for perfect `k`. Example: `σ_C≠σ₀²` but `σ_C²=σ₀⁴`. | Supported after iteration, which the text allows; locator and input: C02. |
| §F.6.3 uses §F.6.2 instead of §RD.2.33 | Needs line; RD.2.31–RD.2.33 at this head | Needs: §§F.6.1–F.6.2 and PadicPeriodRings only. RD.2.31: "For perfect `k` and overconvergent `φ`, take the conclusion from … §F.6.2". | One direction of supply between the two sections. |
| Consumer table row for RD.0.1, RD.2.20, RD.2.25, RD.2.31–RD.2.33 | Scope paragraph and supplier list of that roadmap at this head | Both sides: fixed bases and descent on finite coefficient fields; monodromy on perfect residue fields with overconvergent Frobenius; consumer adds general lifts and imperfect `k`. | Agree. |
| §7.15 step 2 after the change | Its base field; source of the annihilators | `K=ℚ_p`, `V` de Rham; annihilators now from §F.6 at finite `K`; §F.6 and §F.3 are on the Needs line. | Domain matches; parenthesis incomplete: N02. |
| PadicHodgeRegulators §1.6 against §F.6 | Its changed sentence at this head | "use the identity `H¹_f(K,V*(1))=H¹_f(K,V)^⊥` from NoncommutativeAndEquivariantIwasawa §F.6", `K/ℚ_p` finite, `V` de Rham. | One owner of the identity. |

Rows for the untouched statements stand as in the previous review, of `e0cd262`.

- Source locators checked against the text: 4, in Kedlaya, *A p-adic local monodromy theorem*, arXiv v4 (contents of Chapter 6; §2.1 conventions; Proposition 6.11 and its proof; Theorem 6.12). The 15 targets of the seeded sample lie in untouched text that the change does not affect and were not re-read.
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology RD.2.27, RD.2.31–RD.2.33, its scope paragraph and supplier list; PadicHodgeRegulators §§1.4, 1.6. The README no longer names PadicHodgeRegulators.
- Record against the merge base: no layer removed, retitled or added. The annihilator theorem of §F.6 on `main` is stated again; the dual exponential and its adjunction are not (C03, and for the human reviewers).
- Library declarations opened: none; `Suggested.lean` is unchanged and states nothing of §F.6. Headline theorems unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else.
- Pull request text read against this head: no sentence contradicted; omissions in C10. No file outside the roadmap folders is changed.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory, IntegralIwasawaTheoryPartII. Shared: the subspace `H¹_f(K,V)` on finite `K`, defined in SelmerIwasawaCohomology §4.9 and named in §F.6 here (C06). With the roadmaps the change touches: the annihilator identity is owned here and cited by PadicHodgeRegulators §1.6; perfect-residue local monodromy is owned by §F.6.2 and cited by PadicDifferentialEquationsAndRigidCohomology §§RD.2.31–RD.2.33, whose §RD.2.27 keeps the unit-root theorem for arbitrary residue fields and Frobenius lifts. No open pull request drops an id this README cites; the seven conflicting open pull requests conflict in other folders.

Source independence: changed passages only; 3 passages compared with 1 source (Kedlaya, arXiv math/0110124v4: the new sentences of §F.6.2 against §6.4), none shared. No layer added, removed or reordered, so the arrangement was not compared. Bloch–Kato was not read this round.

Research link: the roadmap builds the algebra of noncommutative main conjectures (Coates–Fukaya–Kato–Sujatha–Venjakob's Ore set and characteristic elements, Kakde's and Ritter–Weiss's theorem, Fukaya–Kato's local ε-conjecture); the changed §F.6 states Bloch–Kato's exponential (1990) and Berger's de Rham-implies-potentially-semistable theorem (2002) over perfect residue fields; rests on the README's summary and Berger's text.

## Not verifiable

- Bloch–Kato, Proposition 3.8 (the annihilator theorem): not read this round; the statement was recomputed on two instances and its hypothesis read in PadicHodgeRegulators §1.6 instead.
- Tsuzuki, Theorem 5.1.1: not read; known here only through Kedlaya's citation in the proof of Proposition 6.11.
- Cherbonnier–Colmez, *Représentations p-adiques surconvergentes*: not read (no number to open).

## Source issues

- none

## For the human reviewers

- The roadmap still needs ArithmeticGaloisDuality §R02.1.2 (README line 3950), whose section needs §F.3 here: the two roadmaps supply each other, with no section cycle. The two-way supply with PadicHodgeRegulators and PadicDifferentialEquationsAndRigidCohomology is removed at this head.
- §F.6 on `main` constructed a dual exponential and stated its adjunction; at this head the README neither states nor cites them (line 3941). PadicHodgeRegulators §1.4 states both.
- The pull request declares AI assistance (OpenAI Codex) in its description.
