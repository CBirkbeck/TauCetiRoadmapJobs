# Review of ReshetikhinTuraevSurgeryInvariants (pull request #6675 at 25964a6)
**Verdict:** needs changes

**Summary.** Needs changes, two findings, both about the Kirby theorems. The converse Kirby theorem that 0.2 states and claims to own is also owned, with a full proof plan, by the open KirbyCalculus roadmap (§3.4), which names this roadmap as its consumer; and the relative (decorated) surgery theorem of 2.1 has no source and a route that rests on two unproved assertions, although it follows from Roberts' theorem as KirbyCalculus §3.4 states it. The four findings of the previous review are repaired, and every formula, value and Check was recomputed and holds. There are five small corrections and two format notes; Kirby's 1978 article could not be read, which is left to the human reviewers.

## R01 (P2) — The converse Kirby theorem of 0.2 has a second owner: the open KirbyCalculus roadmap proves it as its §3.4 and names this roadmap as the consumer

Two roadmaps now plan the same theorem, and an implementer cannot tell which proof is the library's. Section 0.2 (line 78, "**Converse Kirby theorem.**") states it, gives Kirby's four-dimensional route in a paragraph, and "Scope and ownership" (line 281) claims the "Kirby completeness deduction". The open roadmap KirbyCalculus (pull request #7166, `TauCetiRoadmap/KirbyCalculus/README.md`) states the same theorem in its §3.4 ("Kirby's theorem: two framed links in `S³` give orientation-preservingly diffeomorphic manifolds exactly when they are related by isotopy and O1, O2"), builds the proof over four layers (the five-dimensional cobordism from TangentialBordism, the handles of index two and three, the paths of functions from CerfTheory, the removal of 1-handles), and says in its scope (lines 350–352) that this roadmap's "§0.2 needs the converse Kirby theorem in `S³`, which is §3.4 here". Its §1.1 also identifies `M_L` with the GeometricTopology §5.2 filling. Neither text cites the other as owner from this side: this README does not mention KirbyCalculus.

The smallest change: in 0.2 keep the statement as the form consumed, replace the route paragraph by a citation of KirbyCalculus §3.4 (adding it to the `*Needs:*` lines of 0.2 and 2.1 and to the supplier contracts, and dropping "Kirby completeness deduction" from the owned list), and keep here what is this roadmap's own: the comparison of `∂W_L` with the filling `M_L` through the ribbon presentation, and the transport of `e±` and `b₁`. The inputs CerfTheory §3.5, §§6.1–6.2 and TangentialBordism §8.4 then leave 0.2's `*Needs:*` unless 2.1 still uses them. KirbyCalculus is a new roadmap of another author, so it may be cited; the description then names that pull request as a dependency.

## R02 (P2) — The relative surgery theorem of 2.1 has no source, and its route rests on two assertions nobody proves

The colored-link invariant `WRT_C(M,K)` is well defined only through this theorem, and an implementer has a statement (line 214) with no locator and a route whose decisive steps are "Prove a local lifting lemma…" and "Prove that the handle comparison for a chosen decorated-pair identification has no further diagram events". The README itself says that neither Kirby's Theorem 1 nor CerfTheory's handle theorem gives it and that Sözer–Virelizier §4.2 gives only the formula (confirmed: SozerVirelizier lines 453–455 define `WRT_B(M_L,K)` by the formula and state no relative theorem). So the target is a theorem that no cited source, supplier section or library declaration supports.

The smallest change is one of two. Either give a published locator for the decorated theorem. Or route it through Roberts' theorem for manifolds with boundary, which KirbyCalculus §3.4 states (surgeries in a compact orientable `M` are diffeomorphic rel boundary exactly when the links are related by isotopy, O1, O2 and O3). In outline, which I checked only as a sketch: a blow-up followed by slides of strands of `K̃` and `L` over the new `±1` unknot changes a crossing or a framing of `K̃`, so both presentations may be assumed to have the same standard unlink `U` as decorated link; the pair diffeomorphism is then a diffeomorphism rel boundary of the two surgeries on the exterior `E` of `U`; Roberts' theorem relates `L` and `L′` in `E`; and an O3 pair is removed as in `S³`, its `0`-framed meridian letting the knot cross strands of `L` by O2 and strands of `U` by the decorated slides this target allows. Then 2.1 cites KirbyCalculus §3.4 and states the reduction as its own target, and the two unproved assertions go.

## C01 — In 2.1 the surgery link is not said to be oriented, and the move list has no orientation change of a surgery component

Section 0.2 takes "finite oriented integer-framed links" and lists "component reordering/orientation changes" among the moves. In 2.1 (line 216) `L` is "integer-framed", `K̃` is oriented, and the moves are isotopies, reorderings, Kirby moves on `L` and slides of `K̃` over `L`. If `L` carries orientations as in 0.2, two presentations that differ by reversing one component of `L` give the same decorated pair and the list offers no move between them. Say that `L` is unoriented in 2.1, or add the orientation change of a surgery component as in 0.2.

## C02 — The slide of a colored strand over an Ω-colored component is attributed to 1.1, which does not state it

Section 2.1 (line 258) uses "the decorated sliding identity of §1.1, including slides of K̃ over Ω-colored surgery components", and the Lean docstring speaks of "decorated-component handle-slide identities". Section 1.1 (line 139) states the slide of one Ω-colored component over another and "the version with a fixed disjoint colored link carried through the slide", where the colored link is a spectator. The identity needed is the source's sliding property itself (Sözer–Virelizier §2.8, p. 7: a strand of any color `X` slides over an Ω-colored component); state it in 1.1, the Ω-over-Ω case then follows by linearity.

## C03 — BraidedFusionAndModularData §§1.1 and 2.1–2.2 are stated over `ℂ`; the general-field statements used here are all in its §3.3

The `*Needs:*` lines of 0.1 and 1.1 and the supplier contract cite §§1.1, 2.1–2.2 beside §3.3. That roadmap's Summary says "Trace/matrix Layers 1.1, 2 and §§3.1–3.2 work over `ℂ`", and its Conventions read `S` "as a complex scalar". This roadmap works over an arbitrary algebraically closed field of characteristic zero, and what it uses (independence of representatives, `d_j ≠ 0`, the characters `S_ia/d_a`, `S² = D·E`, the fusion formula, `τ+τ− = D ≠ 0`) is all in §3.3 over such a field. Cite §3.3 alone, or say that §§1.1, 2.1–2.2 are used only for `k = ℂ`.

## C04 — `metadata.toml` lacks `core = true`

The roadmap is topology (`topic = "math.GT"`, invariants of 3-manifolds), a core area, and its suppliers FourManifolds and DiagrammaticCoherence carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C05 — The description says the pull request revises the roadmap; it adds it

"Revise the Reshetikhin–Turaev surgery roadmap on its original branch" reads as a revision of a roadmap on main. The folder is not on main: the pull request adds `README.md`, `Suggested.lean` and `metadata.toml` (451 lines). Say "Add the roadmap ReshetikhinTuraevSurgeryInvariants", and keep the paragraph on validation short: the reader needs the suppliers (FourManifolds §§1.4–1.5, CerfTheory, TangentialBordism §8.4, and KirbyCalculus once R01 is settled) more than the history of the branch.

## N01 — The first reference links the HTML version, which has no pages, while the locators are pages of the PDF

Sözer–Virelizier is linked as `arxiv.org/html/2401.10587v1` and cited by pp. 4, 6–9, 13; those are the PDF's printed pages (checked). Link the abstract page or the PDF.

## N02 — The module docstring of `Suggested.lean` opens with two sentences on implementation rather than the standard ones

"These are suggested forms, not an exhaustive checklist… an implementation must cover its statements and their complete basic API" would read better as: the roadmap is `README.md`, this file is not the roadmap, and it states the headline theorems statable at the pins, of which there are none yet.

## Verified sound

Previous findings at this head: R01 (FourManifolds restated) repaired: 0.2 now reads "These moves and their boundary invariance are not constructed a second time here" and a contract "From FourManifolds" exists. R02 (Kirby theorems unstated) partly: both are stated with quantifiers, routes and `*Needs:*`; what remains is R01 and R02 above. R03 (no Lean file) repaired: the file elaborates and names seven headline families as not statable. R04 repaired: "They differ on S³ exactly when D≠1". C01–C04, N01, N02 repaired (`sigPos`/`sigNeg` cited; PivotalSpherical §§2.1, 6.9, 10.1; `WRT_C(−M)=WRT_(C^mirror)(M)` stated; Turaev–Virelizier §11.1; §3.3 in the `*Needs:*` of 1.2; references reduced to locators).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `Δ+Δ−=Dim`, `θ_i=(T_ii)⁻¹` | Vec; semion `d=(1,1)`, `θ=(1,i)` | `1·1=1`; `(1+i)(1−i)=2`; BFMD has `T=diag(θ_i⁻¹)`, `τ±=Σθ_i^±1 d_i²` | holds | none |
| 0.1 Ω-unknot values and Checks | Vec `n=0`; semion `n=0,±1,2` | `1`; `1+iⁿ = 2, 1±i, 0`; SozerVirelizier line 375 gives `Δ±` | holds | C03 |
| 0.2 converse Kirby theorem | `L=∅` vs `±1` unknot; `(0)` vs `(2)` | both `S³`, related by one stabilization; `H₁=ℤ` vs `ℤ/2`, no diffeomorphism, hypothesis fails | statement sound; second owner | R01 |
| 0.2 `b₁=m−e+−e−` | `(0)`, `(±1)`, `(2)`, `diag(0,1)` → `[[1,1],[1,1]]` | `1, 0, 0`; nullity 1 before and after; Mathlib `sigPos+sigNeg+finrank radical=finrank` | holds | none |
| 1.1 encircling scalar `Σ_i d_i S_ij/d_j` | `j=𝟙`; semion `j≠𝟙`, `S=[[1,1],[1,−1]]`; Vec | `Σd_i²=Dim`; `(1−1)/1=0`; `1` | holds | C02 |
| 1.2 `WRT=Δ+^(−e+)Δ−^(−e−)F(L(Ω))` and Checks | unknot `±1, 0, 2`; split union | `Δ±/Δ±=1`; `Dim`; semion `(1+i)⁻¹·0=0`; `e±` additive, `F` multiplicative | holds; SozerVirelizier line 445 | none |
| 1.2 `WRT_C(−M)=WRT_(C^mirror)(M)` | general `L`; `+1` unknot | `Δ+(C)^(−e−)Δ−(C)^(−e+)F_C(mirror L)=Δ−(Cᵐ)^(−e−)Δ+(Cᵐ)^(−e+)F_Cᵐ(L)`; `1=1` | holds | none |
| 2.1 `τ` surgery formula, values | general; `S³`, `S¹×S²`, `M#N` | `D^(−(m−e+−e−)−1)Δ+^(−e+)Δ−^(−e−)=D^(−m−1)κ^(−(e+−e−))` by `Δ±=D κ^±1`; `D⁻¹`; `D⁻²·D²=1`; `D·τ·τ` | holds; SozerVirelizier line 476 | none |
| 2.1 Vec Check and "differ exactly when D≠1" | Vec `D=1`; Vec `D=−1` | `F≡1`, `WRT=τ=1`; `τ(S³)=−1≠1` | holds | none |
| 2.1 relative surgery theorem | `K=∅`; `L` with one component reversed | reduces to 0.2; same pair, no listed move if `L` oriented | unsupported; open reading | R02, C01 |
| 2.1 `WRT(M_L,K̃)` | `K=∅`; `L=∅`, `K` unknot color `X_j` | 1.2's value; `d_j` | holds; SozerVirelizier line 455 | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes, main | yes: framed tangle category, evaluation functor, closure = trace, dual on reversal | |
| 0.1 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, main | yes: scalar traces, nonvanishing in characteristic zero, spherical-to-ribbon | |
| 0.1 | BraidedFusionAndModularData §§1.1, 3.3 | yes, main | §3.3 yes over `k`; §1.1 only over `ℂ` | C03 |
| 0.2 | FourManifolds §§1.4–1.5 | yes, main | yes: handlebody, linking matrix, slides `PᵀQP`, `⟨±1⟩`, boundary diffeomorphisms, `H₁≅coker` | |
| 0.2 | GeometricTopology §5.2 | yes, main | yes: link fillings, framing number, Lickorish–Wallace | |
| 0.2 | DiagrammaticCoherence §7.1 | yes, main | yes: framed links and ribbon neighbourhoods | |
| 0.2 | CerfTheory §3.5, §§6.1–6.2 | yes, main | yes: handle-move theorem; four-handles; three-handles (Laudenbach–Poénaru) | R01 |
| 0.2 | TangentialBordism §8.4 | yes, main | yes: `ΩSO₄ = ℤ`, generator `CP²` by its signature | R01 |
| 1.1 | BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.3 | yes, main | §3.3 yes; §§1.1, 2.1–2.2 over `ℂ` | C03 |
| 1.1 | DiagrammaticCoherence §7.1 | yes, main | yes | |
| 1.2 | DiagrammaticCoherence §8.2 | yes, main | yes: mirror with `c⁻¹`, `θ⁻¹` | |
| 1.2 | BraidedFusionAndModularData §3.3 | yes, main | yes: `τ+τ−=D≠0` | |
| 2.1 | FourManifolds §§1.4–1.5 | yes, main | yes | |
| 2.1 | GeometricTopology §§3.3, 5.2 | yes, main | yes: isotopy extension; fillings, Lickorish–Wallace | |
| 2.1 | CerfTheory §3.5, §§6.1–6.2; TangentialBordism §8.4 | yes, main | exist; do not give the relative theorem (as the README says) | R02 |
| 2.1 | DiagrammaticCoherence §§7.1, 8.2 | yes, main | yes | |

- Source locators checked against the text: Sözer–Virelizier §2.5 p. 4, §2.8 pp. 6–7, §4.1 p. 8, Theorem 4.1 p. 8, §4.2 p. 8, §4.3 pp. 8–9, §6 p. 13 (SozerVirelizier lines 202, 329–376, 423–455, 456–490, 685–691); Turaev–Virelizier v4 §11.1 p. 34, Lemma 13.1 p. 55 (TuraevVirelizier lines 2035–2057, 3663–3672). All nine agree. Kirby's six locators not checked.
- Library declarations opened at the pin: Mathlib `sigPos`, `sigNeg`, `sigPos_weightedSumSquares`, `sigNeg_weightedSumSquares`, `QuadraticForm.sigPos_add_sigNeg_add_radical` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`); Tau Ceti `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `LinkDehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/Link/Filling.lean`); no framed-link, tangle, S-matrix or Kirby-move declaration found, so the docstring's seven "not statable" entries stand.
- Cross-roadmap citations resolved: 16 rows, all on main; KirbyCalculus read at the head of its open pull request.
- Dependency check: `depcheck: 99 roadmaps, 422 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: no message. It has no declaration, so there is no `#check` comparison and no one-tactic probe to make.
- Downstream use: `WRT_C` is a well-defined invariant of closed connected oriented 3-manifolds (Summary; consumed by the open TuraevViroCentreComparison, GradedCentresAndHQFTComparison and ModularFunctorsAndAnomalyReconstruction), 7 clauses: modular `C` over `k` → Conventions, BFMD §3.3; `F_C(L(Ω))` → 0.1, DiagrammaticCoherence §§7.1, 8.1–8.2; `M_L` → 0.2, GeometricTopology §5.2; `e±` → Mathlib `sigPos`/`sigNeg`; every `M` is some `M_L` → GeometricTopology §5.2; diffeomorphic fillings give Kirby-equivalent links → 0.2 and KirbyCalculus §3.4 (two owners, R01); invariance under the moves → 1.1, 1.2, FourManifolds §1.4.
- Downstream use: `τ_C(M)=D^(−b₁(M)−1)WRT_C(M)` with its surgery formula and colored-link extension (2.1), 4 clauses: `D` → 2.1; `b₁(M_L)` → FourManifolds §1.5 through 0.2; `WRT_C` → 1.2; independence of the presentation of `(M,K)` → the relative theorem, no source (R02). In Lean: not attempted, no framed-link carrier at the pins.
- Overlap check: read KirbyCalculus, TuraevViroCentreComparison, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction, TuraevViroStateSum (open), FourManifolds, DiagrammaticCoherence, KnottedSurfaceMovies (main); the converse Kirby theorem is shared with KirbyCalculus, owner KirbyCalculus §3.4 (R01); framed-link moves and `H₁` are FourManifolds §§1.4–1.5, cited; the Turaev–Viro roadmaps cite this one and share nothing.
- Filed text: none found.

Source independence: 8 passages compared with 2 sources (Sözer–Virelizier §§2.8, 4.1, 4.2, 4.3, 6; Turaev–Virelizier §§11.1, 13.2; the Lean docstring), none shared beyond formulas; largest share Sözer–Virelizier, about 9 of 19 locators; contents compared with Sözer–Virelizier: independent (its §2.8 is split between 0.1 and 1.1 and used after §4.1; the order evaluation, surgery, sliding, invariant, normalization is forced by the `*Needs:*` lines of 1.1, 1.2 and 2.1). Kirby 1978 and Reshetikhin–Turaev 1991 could not be read.

Research link: The invariant is that of Reshetikhin–Turaev (1991) in the categorical form of Turaev's monograph (1994), as surveyed by Sözer–Virelizier (2024, Theorem 4.1); Turaev–Virelizier (2010, Theorem 11.1) identify the Turaev–Viro state sum of `C` with it for the centre. Rests on the README's sources, the last two read.

Scope: mainstream mathematics — Reshetikhin–Turaev, Invent. Math. 103 (1991), and Turaev, de Gruyter Studies in Mathematics 18 (1994), carry the invariant (venues read in Sözer–Virelizier's bibliography); Kirby, Invent. Math. 45 (1978), the calculus (venue from the README, text unread). No cited author matches the pull request's author.

## Not verifiable

- Kirby, *A calculus for framed links in S³* (1978): Springer DOI is paywalled and no author copy was found; Theorem 1 p. 36, §§2–3 pp. 36–46, §4 Proposition 2 p. 48 and §5 Remark 4 p. 53 were not checked, nor the sentence that Remark 4 "explicitly rejects a relative version fixing a common surgery sublink".
- Reshetikhin–Turaev, Invent. Math. 103 (1991): paywalled; cited as the original construction only.

Automatic checks set aside as false positives: the check that `Suggested.lean` has an import line; the file declares nothing, elaborates with no message and so needs no module.

## Source issues

- none

## For the human reviewers

- Not tested: Kirby (1978) carries six of the README's locators and could not be read; the wording and the route of 0.2 and the Remark 4 sentence of 2.1 were not compared with it.
- Ownership: this pull request and the newer open pull request #7166 (KirbyCalculus) both plan Kirby's theorem; R01 asks this one to cite the other. If the maintainers prefer the reverse order, KirbyCalculus must change instead.
