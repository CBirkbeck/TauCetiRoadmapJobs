# Review of SpectralSequencesAndConvergencePartII (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `8671a3a`. This review checked the added §4.5 (naturality of the two-column Künneth sequence) and the three list lines added with it. Accepted: §4.5 is correctly stated in this roadmap's generality, its route follows from 4.3 and from SpectralSequencesAndConvergence §§1.3, 1.4, 3.3 and 3.4 as they stand on `main`, both of its Checks recompute, and it gives CohomologyOfGroups §5.1 the naturality that §5.1 cites it for. There are three small corrections (one on the pull request's title, two on untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The title and the opening of the description put every unit under "the algebraic K-theory roadmaps", but §4.5 is a homological-algebra unit for a group-cohomology consumer

Someone looking for changes to SpectralSequencesAndConvergencePartII would not look under the title "Close 4 declared supplier gaps of the algebraic K-theory roadmaps". The opening sentence, "works through the declarations made against the algebraic K-theory roadmaps", has the same problem. The declaration closed here was made by CohomologyOfGroups against this roadmap, and neither of them is a K-theory roadmap. The table of new units does list the row correctly. A title such as "Close 4 declared supplier gaps of algebraic K-theory and homological-algebra roadmaps", with the opening sentence adjusted to match, would describe it.

## C02 — Untouched text: the *From Tau Ceti* entry for the Künneth sequence names a file the pin does not have, and calls the sequence ℕ-indexed

This is in `## Exact supplier contracts`, *From Tau Ceti*, in the entry for `HomologicalComplex.homologyCross` and `HomologicalComplex.homologyKunnethShortComplex_shortExact` (lines 2004–2011). The entry gives the file as `Kunneth/Sequence.lean`. At the pinned Tau Ceti that is a directory, and the sequence is in `TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`. That is the file the new entry for `homologyKunnethShortComplexMap` gives (line 2034), so the two entries now name different files for the same module. The entry also says the sequence "is stated for `ℕ`-indexed chain complexes", and so does the Tau Ceti paragraph of *Scope and ownership* (line 1806). The pinned declaration is stated for chain complexes indexed by any additive right-cancellative semigroup with a `1` carrying tensor signs, of which `ℕ` is one. The fix, in a separate pull request: correct the path, and say "indexed, for instance, by `ℕ`".

## C03 — Untouched text: 4.3 does not mention Tau Ceti's Künneth spectral sequence, which realises its ℕ-indexed case and the page-2 naturality that 4.5 uses

The pinned Tau Ceti has the Künneth spectral sequence of `ℕ`-indexed chain complexes of modules over a commutative ring:

- `HomologicalComplex.kunnethSpectralSequence`, in `Kunneth/SpectralSequence.lean`. It is built from the Cartan–Eilenberg resolution of the second variable.
- Its second page `⊕_{i+j=q} Tor_p(H_i K, H_j L)`, through `HomologicalComplex.kunnethSpectralSequenceSecondPageXIso`.
- Its abutment `H(K ⊗ L)` for `K` with flat terms, through `HomologicalComplex.quasiIso_kunnethBicomplexAugmentation`.
- Its naturality from page 2, through `HomologicalComplex.kunnethSpectralSequenceMapLeft` and `HomologicalComplex.kunnethSpectralSequenceMapRightOfLift_hom_eq`, in `Kunneth/Naturality.lean`.

Neither 4.3 (lines 1265–1326) nor the Tau Ceti paragraph of *Scope and ownership* names these declarations. A Check of 4.3 comparing them, in the way its Check on `homologyKunnethShortComplex_shortExact` does, would keep the record. It would also show an implementer of 4.5 where the page-2 naturality, which 4.5's route takes from 4.3, already exists in the `ℕ`-indexed case.

## N01 — The *Needs:* line of 4.5 lists a declaration that only a Check uses

The *Needs:* line of 4.5 (lines 1393–1394) lists Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap`, which only the second Check uses. Marking it "(for the second Check)" would keep an implementer from looking for it in the route. The line also writes this roadmap's own sections as "§§1.2, 2.6, 4.3", where the other *Needs:* lines write them without the section sign ("1.2, 1.3(b), 2.4–2.6").

## N02 — The *Used in* lists of three supplier-contract entries do not name 4.5

Each of the supplier-contract entries for SpectralSequencesAndConvergence §§1.2–1.4, §3.3 and §3.4 (lines 2050, 2091 and 2096) ends by saying where the section is used, for example "Used in 1.4, 2.4, 2.5 and 3.3". None of them names 4.5, which uses all three. A sentence at the end of each would keep those lists complete.

## Verified sound

Sections refer to `TauCetiRoadmap/SpectralSequencesAndConvergencePartII/README.md` at `cf484cd`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5, field case | `R = k`, `K = L = k[0]`, `f = λ`, `g = μ` | Left map `λμ` on `k ⊗ k = k`; middle `H^0(f ⊗ g) = λμ`; both Tor terms `0`; both squares commute. | holds | none |
| 4.5, reduction `ℤ/4 → ℤ/2` | `R = ℤ`, `f : ℤ/4[0] → ℤ/2[0]`, `g = id` on `ℤ/2[0]` | `n = 0`: left and middle are isomorphisms `ℤ/2 → ℤ/2`. `n = −1`: middle `{0, 2} → ℤ/2`, `2 ↦ 0`; `Tor₁(f, id) = 0`. | holds | none |
| 4.5, inclusion `ℤ/2 → ℤ/4` (`1 ↦ 2`) | `g = id` on `ℤ/2[0]` | `n = 0`: left map `1 ↦ 2 ⊗ 1 = 0`. `n = −1`: `Tor₁` is `ℤ/2 → {0, 2}`, an isomorphism; middle `ker 0 → ker(×2)`, `1 ↦ 2`, an isomorphism. | holds | none |
| 4.5 route: degeneration and filtration | `E₂` nonzero only at `p ∈ {−1, 0}` | `d_r` from `p = −1` lands at `r − 1 ≥ 1`, from `p = 0` at `r ≥ 2`: all zero. `F^1 = 0` (rows `s ≤ 0`); `s ≥ n − b − c`, so the filtration is finite. | holds | none |
| 4.5 route: the morphism | lift `φ` of `f` (2.6), `Tot(φ) ⊗ g` | `φ` preserves the row index, so `F^s → F′^s`; `β′ ∘ E_∞(e) = gr(h) ∘ β` at `(0, n)` and `(−1, n+1)` gives both squares. | holds | none |
| 4.5 Check 1 | `K = (ℤ →×2 ℤ)` in degrees `−1, 0`; `K′ = ℤ/2` in degree `−1`; `L = ℤ/2[0]`; `n = −1` | `f` is a chain map (`0 ∘ 2 = 0 ∘ red`); `H(f) = 0`. Upper row `0→0→ℤ/2→ℤ/2→0`, lower `0→ℤ/2→ℤ/2→0→0`; middle map is the identity of `ℤ/2`. | holds; rules out a natural splitting | none |
| 4.5 Check 2 | Tau Ceti `homologyKunnethShortComplexMap`, in `Kunneth/Sequence/Basic.lean` | `τ₁ = Hₚ(φ) ⊗ H_q(ψ)`, `τ₂ = H_{m+1}(φ ⊗ ψ)`, `τ₃ = Tor₁(Hₚ φ, H_q ψ)`; instances `Projective (cycles q)` and `Projective (cokernel (iCycles q))` for `L` and `L′`. | holds | none |
| *From Tau Ceti* entry, lines 2033–2038 | the same declaration | The file exists at the pin (`f98bd9c`); the components and the projectivity hypotheses are as stated. | holds | none |
| Layer 4 *Dependencies*, lines 1428–1429 | the old line against 4.5's *Needs:* | The old line has §§1.3, 3.4, 5.3. 4.5 adds §§1.4 and 3.3 and the Tau Ceti declaration, exactly the added names. | holds | none |
| *Downstream consumers*, line 1709 | CohomologyOfGroups §5.1 at this head | §5.1 ("The Künneth theorem in homology") cites §4.5 for naturality in both complexes, over `k` with `Tor_{≥2}^k = 0`. | holds | none |
| 4.3 two-column item (sample; 4.5 rests on it) | stacks-more-algebra Lemma 65.4 (tag 0H7Z) and Example 65.5 (tag 0H80), lines 7399–7423 | Source: `E₂^{p,q} = ⊕_{i+j=q} Tor_{−p}` on `D^b(R)`; sequence with `i+j=n` and `i+j=n+1`. Matches 4.3; the source states no naturality. | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | SpectralSequencesAndConvergence §1.3 | yes, on main | yes | degeneration at `s` gives stabilisation everywhere; canonical isomorphisms natural in morphisms |
| 4.5 | SpectralSequencesAndConvergence §1.4 | yes, on main | yes | `E_∞ ≅ E_s` at a stabilising position, with no hypothesis on the category; functorial |
| 4.5 | SpectralSequencesAndConvergence §3.3 | yes, on main | yes | morphisms `(f, h)` with `β′ ∘ E_∞(f) = gr(h) ∘ β` |
| 4.5 | SpectralSequencesAndConvergence §3.4 | yes, on main | yes | finite filtration with the `E_∞` as successive quotients |
| 4.5 | DerivedModuleAlgebra §0.2 | yes, on main | yes | derived tensor bifunctor on `D(R)`, computed by `Tot(K ⊗ L)` with `K` K-flat |

- Downstream use: CohomologyOfGroups §5.1's natural Künneth sequence, 4 clauses: `k` with `Tor_{≥2}^k = 0` → the hypothesis of 4.5; bounded-above `C(G; M)`, `C(H; N)` → 4.5; `K ⊗ L = K ⊗^L L` for flat `K` → 4.3 and DerivedModuleAlgebra §0.2; naturality in both complexes → 4.5.
- Previous review (of `b05690b`): it had no findings, so there was nothing to account for. Base README against head: no layer or item removed, retitled or renumbered; one heading added (4.5); the base README never mentions an id 4.5.
- Placement: 4.5 sits after 4.4's last Check and before Layer 4's *Examples*, with the next free id. The added lines have no record line, no section tag, no HTML, no link text and no hidden or bidirectional characters.
- Source locators checked: 2 (stacks-more-algebra 0H7Z and 0H80), plus stacks-012K Lemma 24.4 (tag 012O, line 3055) for wording. 4.5 itself cites no source; its statement follows from the sections it cites.
- Library declarations opened at the pinned Tau Ceti `f98bd9c`: `homologyKunnethShortComplexMap`, `homologyKunnethShortComplex_shortExact`, `kunnethSpectralSequence`, `kunnethSpectralSequenceMapLeft`, `kunnethSpectralSequenceMapRightOfLift_hom_eq`, `quasiIso_kunnethBicomplexAugmentation`. `Kunneth/Sequence.lean` is absent.
- Duplication: on main, KhovanovHomology §K5's natural Künneth sequence (bounded, finitely generated free complexes over `ℤ`, taken from the same Tau Ceti declaration) is a special case. HomologicalStabilityOfGeneralLinearGroups's "natural Künneth sequence" is about group homology. Tau Ceti has the projective-`L` plain-tensor case only. No other owner of 4.5.
- Automatic checks: all of the worker's checks passed. The dependency check gives `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` (unchanged since the merge base) gives 11 `sorry` warnings and nothing else.
- Pull request text, sentence by sentence for this folder: the table row, "an identifier the README did not use", "README files only", "Every cited roadmap is on `main`" and the library-name note all hold. The title is C01.

Overlap check: read SpectralSequencesAndConvergence, CohomologyOfGroups and DerivedModuleAlgebra (on main, and CohomologyOfGroups also at this head) and EnhancedDerivedSheaves (open); nothing shared. The natural two-column Künneth sequence of bounded-above complexes over a ring with `Tor_{≥2} = 0` is owned here, and EnhancedDerivedSheaves states no Künneth sequence.

Source independence: changed passages only. 7 passages compared (4.5's statement, its route, its two Checks, and the three added list lines) with 2 sources (stacks-more-algebra Lemma 65.4 and Example 65.5; stacks-012K Lemma 24.4), sharing nothing beyond forced formulas. Largest share: stacks-05QI, 17 of 87 source mentions in the layers. No layer was added, removed or reordered, so the contents were not compared again.

Research link: the roadmap builds the standard spectral sequences of Grothendieck (1957, §2.4) and Cartan–Eilenberg (1956) in the convergence language of SpectralSequencesAndConvergence. CohomologyOfGroups uses them for group hyperhomology, the extension spectral sequences and, through 4.5, the natural Künneth theorem of group homology (its §5.1). This rests on the README's Summary and *Downstream consumers*.

## Not verifiable

- weibel1994 and cartan-eilenberg1956, cited in 4.3 on which 4.5 rests, are settled as uncertified; no text was read. 4.5 cites neither.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the reviewed roadmap folder except supplier additions (it keeps every edit to another roadmap under review) flagged, when run on its own on this head, the CohomologyOfGroups, RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares READMEs. These are consumer folders that this same pull request adds or revises, each reviewed on its own, so the edits are not outside the pull request; a standalone run should be told the pull request's own folders, as the run with the pull request's list of folders already is.

## Source issues

- none

## For the human reviewers

- none
