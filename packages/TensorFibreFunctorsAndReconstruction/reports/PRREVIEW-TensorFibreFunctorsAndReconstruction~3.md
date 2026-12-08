# Review of TensorFibreFunctorsAndReconstruction (pull request #4749 at 265a4ae)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired (both supply cycles are gone, the folder has its `Suggested.lean`, and 0.2 now cites NonsymmetricTannakaReconstruction §1.3 instead of planning the comparison again), and the changed passages agree with their sources. There are three small corrections, all about the new section 2.3 and its reference, and two format notes; none blocks. One point about the family's merge order and one about the authorship paragraph are left to the human reviewers.

## C01 — Section 2.3 says "compare" without saying what the comparison asserts

In 2.3 (lines 150–155) the target is to "compare the result with the explicit crossed presentation" and to "identify the multiplication, associator, quasi-antipode and quasi-R-matrix". By 2.2 the reconstructed algebra is determined only up to isomorphism and twist, so an implementer cannot tell whether an isomorphism of quasi-triangular quasi-Hopf algebras or an isomorphism after a twist is meant; the two differ unless the tensor comparison of the functor `Z(Vec_G^ω) → Vec_k` is fixed.

State the conclusion: for a finite group `G` and a normalized `ω ∈ Z³(G,k×)`, with the tensor comparison of the forgetful functor taken to be the identity on homogeneous components, `End(F)` is isomorphic to `D^ω(G)` as a quasi-Hopf algebra (dimension `|G|²` on both sides), compatibly with the two equivalences to `Z(Vec_G^ω)` and with the quasi-R-matrix; for another choice of comparison the isomorphism holds after the corresponding twist of 2.2.

## C02 — [Majid] is cited in 2.3 but is not in the References

Line 158 cites "[Majid] Proposition 3.3 as cited by the explicit-model supplier". The References list three works and none is Majid's, so a reader of this README cannot find it. Add the entry (S. Majid, *Quantum double for quasi-Hopf algebras*, arXiv:q-alg/9701002; Proposition 3.3 there identifies the reconstructed double of the group quasi-Hopf algebra with `D^φ(G)`, which is the statement 2.3 uses). The first reference still lacks the tag `[EGNO]` that the text uses throughout.

## C03 — The *Needs:* line of 2.3 omits the supplier of the quasi-R-matrix

Sections 2.1–2.2 reconstruct a quasi-Hopf algebra from a quasi-fibre functor; neither produces an R-matrix from a braiding. The quasi-R-matrix that 2.3 identifies comes from transporting the braiding of the centre to `Rep_fd(End(F))` and reading it through the dictionary of QuasiHopfAlgebrasAndTwists §3.1 (quasi-R-matrices and braidings). Add §3.1 to the *Needs:* line of 2.3 (line 156), which now lists only §4.2.

## N01 — Process words in the README and in the module docstring

The paragraph "Authorship and sources" (lines 24–28) speaks of "author-side source/interface repairs", and line 159 ends "This direction creates no reverse supplier edge"; both describe the history of the text. The credit can stay with the sentence about repairs dropped. The docstring of `Suggested.lean` is titled "carrier audit" and ends "OD elaboration status is recorded separately in the submission ledger"; the usual title is "target signatures", and the last sentence refers to a file a reader does not have.

## N02 — Notation of the minimal subalgebra

In 3.1 (line 173) "the subalgebra `H_min` of [EGNO] (7.94)": the source writes `A_min` for a weak Hopf algebra `A`, and defines it in the paragraph before Exercise 7.23.8; (7.94) is the regularity condition itself. "the minimal weak Hopf subalgebra of [EGNO] §7.23, with regularity as in (7.94)" would point at both.

## Previous findings

- R01 — repaired: 0.1–0.2 consume FiniteTensorAndExactModuleCategories §§0.4–0.5; TensorMoritaAndCentres no longer cites this roadmap; QuasiHopfAlgebrasAndTwists §4.2 constructs `D^ω(G)` directly, and the comparison is 2.3 here. The dependency check reports no problem.
- R02 — repaired: `Suggested.lean` is present, docstring only, naming for 1.2, 2.1–2.3 and 4.2 the carriers missing at the pins; it elaborates with no message.
- R03 — repaired: "Its §1.3 already identifies `End(F)`-modules with the finite comodules, preserving `F`; no second owner is introduced here."
- C01 — repaired: the declaration name is gone; "no reconstruction declaration is presumed at the pinned library".
- C02 — repaired: "Layer 6 and `TauCeti.SplitK0.frobeniusPerronChar` / `TauCeti.frobeniusPerronDim` supply the fusion specialization".
- C03 — repaired: 0.1 needs "that supplier's §§0.1, 0.5"; §0.5 there starts from `TauCeti.AbelianK0` and builds the simple-class basis and multiplicities.
- C04 — repaired: 3.1 defines regularity by `S²=id` on the minimal weak Hopf subalgebra and separates it from the regular module category (N02 on the notation).
- C05 — repaired: [BNS] Theorem 2.10 and Proposition 2.11, [Sz] Definition 1.5, (1.13)–(1.15), Definition 1.7 and Theorem 1.8 are cited in 3.1, 3.2, 4.1 and 4.2.
- C06 — repaired: the description lists FiniteTensorAndExactModuleCategories, NonsymmetricTannakaReconstruction, TensorMoritaAndCentres, QuasiHopfAlgebrasAndTwists and PivotalSpherical.
- N01 — partly repaired: "landed" is gone; the first reference still has no `[EGNO]` tag (C02 above).
- N02 — repaired: the Sweedler value `1·2+1·2=4` and the Fibonacci value `2²+3²=13` are worked examples.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 integrality extends from simples to all objects | Sweedler `H₄`, `X=P₀`; Fibonacci | `FPdim(P₀)=1+1=2` by additivity over two composition factors; Fibonacci simple `(1+√5)/2`, not integral | holds by additivity (supplier §0.5) | none |
| 0.1/0.2 supplier sections | FiniteTensorAndExactModuleCategories §§0.1, 0.4, 0.5 at its open head | §0.4: `C ⊠ D` with right-exact bilinear universal property; §0.5: character, `R_C`, `FPdim(C)=Σ FPdim(S_i)FPdim(P_i)`, fusion comparison | all present | none |
| 2.3 twisted-double comparison | `G` trivial; `ω=1`; dimension count | trivial `G`: both sides `k`. `ω=1`: `D(G)`. `dim End(F)=Σ FPdim(S_i)·dim F(P_i)=FPdim Z(Vec_G^ω)=|G|²=dim D^ω(G)` | consistent; conclusion unstated, up-to-twist ambiguity | C01, C03 |
| 2.3 source | Majid Proposition 3.3 (arXiv q-alg/9701002v2) | reconstructed double of the group quasi-Hopf algebra equals `D^φ(G)`, with product, coproduct and `R=Σ(δ_x⊗1)⊗(1⊗x)` | supports 2.3; not in References | C02 |
| 3.1 regularity | groupoid algebra on 2 objects, identities only; ordinary Hopf | `A=k²=A_min`, `S=id`, `S²=id`: regular. Hopf: `A_min=k1`, `S²(1)=1`: every Hopf algebra regular | agrees with EGNO (7.94) and the paragraph before Exercise 7.23.8 | N02 |
| 4.1 corrections locator | corrections list of November 8, 2026, entries for p. 188 | Exercise 7.23.12 hint: `e` must make `R*→R`, `f↦(f⊗id)(e)` an isomorphism; 7.23.13 restricted to those choices | agrees with 4.1 lines 214–215 | none |
| Worked example, Sweedler | `H₄` | simples of dimension 1, 1; covers 2, 2; `1·2+1·2=4=dim H₄`; squares `1+1=2` | correct | none |
| Worked example, Fibonacci dimension 13 | regular module category, `R=k²` | `dim F(X)=Σ_{i,j} dim Hom(M_i, X⊗M_j)`: `F(1)=2`; `F(τ)=1+2=3`; `dim H=2²+3²=13` | correct | none |

The rows of the previous review, of `b9c86c8`, for the untouched statements stand as they are there.

- Source locators checked against the text: 5 (EGNO (7.94) and the definition of the minimal subalgebra, `EGNO line 9355–9364`; corrections list p. 188 entries for Exercises 7.23.12 and 7.23.13, `EGNOcorr line 507–512`; its date, line 8; Majid Proposition 3.3, `Majid line 231`).
- Library declarations opened at the pin: `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.frobeniusPerronDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`.
- Cross-roadmap citations resolved: 7 (FiniteTensorAndExactModuleCategories §§0.1–0.5 and Layer 1 at #4742; NonsymmetricTannakaReconstruction §1.3 at #3786; QuasiHopfAlgebrasAndTwists §§3.1, 4.2 at #4748; TensorMoritaAndCentres §3.1 at #4743; PivotalSpherical Layers 6, 8 on main). Reverse direction: TensorMoritaAndCentres and FiniteTensorAndExactModuleCategories do not cite this roadmap; QuasiHopfAlgebrasAndTwists names it only as a consumer and as owner of reconstruction.
- Dependency check output: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: no message (the file has a docstring and an empty namespace; there is no declaration, so no `#check` comparison and no one-tactic probe apply). Nothing changes outside the folder.
- Headlines: quasi-Hopf reconstruction and integrality (1.2, 2.2), weak Hopf reconstruction and criterion (4.2); none statable at the pins (no finite-tensor Frobenius–Perron character off the fusion case, no quasi-bialgebra, no weak Hopf representation category), each named in the docstring.
- Overlap check: read FiniteTensorAndExactModuleCategories, QuasiHopfAlgebrasAndTwists, TensorMoritaAndCentres, NonsymmetricTannakaReconstruction, PivotalSpherical (ConcreteFusionCategories and HopfBraidingAndDoubles: citations only); finite-tensor Frobenius–Perron theory and finite Deligne products, owner FiniteTensorAndExactModuleCategories §§0.4–0.5; the `End(F)`-module/comodule comparison, owner NonsymmetricTannakaReconstruction §1.3; the explicit `D^ω(G)`, owner QuasiHopfAlgebrasAndTwists §4.2; its comparison with the reconstructed algebra, owner this roadmap 2.3 (stated so on both sides).
- Source independence: changed passages only; 4 passages compared with 3 sources (EGNO, its corrections list, Majid), none shared; largest share EGNO as in the previous review; the diff adds a section (2.3) and no layer, so the arrangement was not compared again.
- Research link: Layers 1–2 are the quasi-Hopf reconstruction and integrality theorem of Etingof–Ostrik (2004), as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §§5.12–5.13, 6.1; Layers 3–4 are the weak Hopf algebras of Böhm–Nill–Szlachányi (1999) and Szlachányi's (2001) reconstruction over a separable base. Rests on the README's sources and EGNO's bibliographical notes.

## Not verifiable

- The printed pages of [BNS] and [Sz]: only the arXiv versions were read; theorem numbers are from those.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in EGNO at Exercise 7.23.12 (hint), printed p. 188: the source says any separability idempotent of the base lifts the coproduct to a weak Hopf one; it should be a nondegenerate one, making the contraction from the dual of the base to the base an isomorphism; affects the proof; corrected in print at the authors' corrections list of November 8, 2026, entries for p. 188.

## For the human reviewers

- **Scope.** This is one of seven companion roadmaps by one author. It now depends, one way only, on four open pull requests (#4742, #3786, #4748, #4743); the order in which the family merges is a decision across pull requests.
- **Licence.** The README overview (lines 24–28) carries an authorship paragraph naming an AI drafting assistant ("sol 6.1"); whether a README carries such a statement is a project decision. The EGNO corrections list, unread last time, was read on the first author's page.
