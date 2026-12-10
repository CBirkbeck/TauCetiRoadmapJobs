# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `9c39f15`. The change replaces this roadmap's two supplier gaps on NoncommutativeAndEquivariantIwasawa with citations of the two sections this pull request adds there: §0.16 (equality of filtered and graded grades) and §0.17 (Auslander regularity of enveloping algebras). Both sections exist at this head and state what §§4.2 and 4.4 use. Their hypotheses cover `R = k[[U]]` with its augmentation-adic filtration, and they cover the `3f`-dimensional Lie algebra of §4.4. The BHHMS23 locators of §§4.1, 4.2 and 4.4–4.6 check out. The three findings of the previous review are repaired on `main`. There is no finding. Two small corrections and one format note remain, all about text this pull request did not write: the five supplier gaps inherited from `main`, a step of §4.2's route with no provider, and a deprecated Mathlib name in `Suggested.lean`. None blocks, and nothing is left for a human to decide.

## C01 — Untouched text: five statements the roadmap uses are still declared as supplier gaps

These are the README's §1.1 (line 455), §1.4 (lines 552–555), §1.6 (line 609), §§2.4–2.5 (lines 810–919), the Dependencies of Layers 1 and 2 (lines 636–638 and 1010), the Scope section (lines 2376–2386) and the contracts at lines 2631–2665. A reader looking for who proves them is sent to "must provide" contracts that no supplier states: the finiteness of `Ext¹` used in §§1.4 and 1.6, and the Barthel–Livné inputs of §§1.1 and 2.4–2.5. These declarations were on `main` before this pull request, which closes only gaps against the Iwasawa, Euler-system and CM roadmaps.

A repair for a separate pull request:

- State the two `Ext¹` finiteness statements in PadicLocalLanglandsForGL2Qp as new sections: the one with fixed central character at the end of its Layer 5, and the one into `I(σ)` at the end of its Layer 2.
- State the three Barthel–Livné statements in FiniteFlatGroupsAndIntegralPadicHodgeTheory at the end of Layer R07.5. First check what R07.5.15 already covers: it states `End_G(I(σ)) ≅ k̄[T]`, freeness, and the irreducibility of `I(σ)/(T − λ)` outside the exceptional cases.
- Then cite the new sections and drop the tokens and contract bullets. Any statement that is special to this roadmap could instead be stated here.

## C02 — Untouched text: the last step of §4.2's route has no provider in its *Needs* line

An implementer of §4.2 (line 1302 onward) must supply two inputs that the *Needs* line (`§4.1; NoncommutativeAndEquivariantIwasawa §§0.5, 0.16, F.1; Mathlib ringKrullDim`) does not name. The route ends with "the change-of-rings spectral sequence shifts grade by `r` exactly as the dimension drops by `r`", and it applies a "commutative support formula". That step rests on two facts:

- Rees's isomorphism `Ext^{p+r}_A(N, A) ≅ Ext^p_{A/I}(N, A/I)` for a module `N` killed by the ideal `I` of a central regular sequence of length `r` in a noncommutative noetherian `A`;
- for a finitely generated module `N` over a polynomial ring `S` over a field, `j_S(N) = dim S − dim Supp N`.

BHHMS23 proves the first and cites the second inside the proof of Lemma 5.1.3 (pp. 47–48; it cites LvO96 §III.4.1, Thm. 7). NoncommutativeAndEquivariantIwasawa §F.1 has only the special case of the uniformizer `ϖ`. The omission is on `main`; this pull request changed the same *Needs* line only by replacing the gap token with §0.16. The smallest repair would state the two facts as part of §4.2, with that locator, or cite a section that states them, such as SchemeAndStackFoundations §0.17 if it gives the codimension formula.

## N01 — Untouched text: `Suggested.lean` line 239 uses a deprecated Mathlib name

`continuous_subtype_val` is deprecated at the pinned Mathlib in favour of `continuous_subtypeVal`, so elaboration shows a warning other than `sorry`. Renaming it in `exists_coind_approximation_of_lattice` would fix that.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §4.2 equality of grades via NoncommutativeAndEquivariantIwasawa §0.16 (changed route) | `U = ℤ_p`, `R = k[[T]]`, `M = k`, `R/(T²)`; `U = {1}`; `M = 0` | `j_R(k) = 1`, `j_R(R/T²) = 1`; `1 − 1 = 0 = dim Supp`; `U = 1`: `0`; `M = 0`: `∞` | `j_{k[t]}(k) = 1`, `j_{k[t]}(k[t]/t²) = 1`; supplier §0.16 Check: grades `1, 1, 2` both sides | Agree; none |
| §0.16 hypothesis `F¹R ⊆ Jac(R)` (negative control) | README §4.2 Check: `U = C₂ × ℤ₅`, `k = 𝔽₅`, `M = k × S` | `𝔪 = (T) × S ⊄ Jac = (T) × (T)`; filtration not separated; `j_R(M) = 0` | `gr M = k`, `j_{k[t]}(k) = 1`: equality (even `≥`) fails | Excluded by §0.16's hypotheses, which §4.2 meets (pro-`p`); none |
| §4.2 central-regular step at `f = 1` | `gr A = U(𝔥)`, `𝔍 = (h)`; `M = k`; `gr M = U(𝔥)/U(𝔥)(f, h) = k[e]` | `j(k) = 2 + 1 = 3`, `3 − 3 = 0`; `j(k[e]) = 1 + 1 = 2`, `3 − 2 = 1` | `dim Supp k = 0`; `Supp k[e]` a line in `k[e,f]`, dim `1`; BHHMS23 L5.1.3, pp. 47–48 | Agree; C02 asks for providers |
| §4.4 Auslander regularity via §0.17 (changed route; sample) | `f = 1`; `f = 2` | `dim 𝔥 = 3 = dim I₁/Z₁`; `gr¹`: `2`, `4`; `gr²`: `4` (`e², ef, f², h`), `12` | BHHMS23 (42) p. 53: `[e,f] = h`, `[h,e] = [h,f] = 0`; (43), Thm 5.3.4 p. 54; proof cites LvO96 §III.2.4.4 | Agree; none |
| §0.17 as contracted (changed bullet) | `𝔤 = 0`; `𝔤 = kx`, `M = k`; char `p`, `u(kx)` | `U = k`, gldim `0`; `Ext¹(k, k[x]) = k ≠ 0`, `Hom_{U^op}(k, k[x]) = 0` | `k[x]/(x^p)`: periodic resolution (`x`, `x^{p−1}`), infinite gldim; theorem is about `U`, not `u` | Holds; none |
| §0.16 as contracted (changed bullet) | `ℤ_p[[T]]`, `(p,T)`-adic: `R/(T)`, `R/(p)`, `𝔽_p` | grades over `R`: `1, 1, 2` (Koszul) | over `𝔽_p[P,T]`: `𝔽_p[P]`, `𝔽_p[T]`, `𝔽_p` of grades `1, 1, 2` | Agree; none |
| §4.1 GK dimension (sample) | `V = 0`; `V = k`; `V = C^∞(ℤ_p^d, k)` | `−∞`; `d − d = 0`; grade `0`, dim `d` | growth `p^{rd} = [U:U^{p^r}]^{d/d}`; BHHMS23 §5.1, (36), pp. 46–47 | Agree; none |
| §4.5 crossing algebra (sample) | `J = ∅`; `\|J\| = 1`; `\|J\| = 2` | Krull dim `0`, `1`, `2`; `2^{\|J\|} = 4` minimal primes of dim `2` | BHHMS23 Thm 5.3.4(ii), p. 54: `F[e_j,f_j]/(e_jf_j)`, Cohen–Macaulay of dim `f` | Agree; none |
| §4.6 truncated projectives (sample) | `f = 1`; omit `h` | `dim W_{χ,2} = 3`, `dim W_{χ,3} = 1 + 4 + 2 = 7`; without `h`: `6` | BHHMS23 (45), p. 56: `W_{χ,n} ≅ χ ⊗ F[[I₁/Z₁]]/𝔪^n` | Agree; none |
| Inherited gap on the ordinary classification (C01) | `F = ℚ_p`, `χ₁ = χ₂ = 1` | `Ind_B^G 1` has `I₁`-invariants of dim `2` (two Bruhat cells), reducible | `1 ⊂ Ind 1`, quotient `St` with `St^{I₁}` of dim `1`: why the contract needs `χ₁ ≠ χ₂` | Statement consistent; C01 asks for an owner |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.5 | yes (main and head) | yes: `j_R(M) ≥ j_{gr R}(gr M)`; Auslander transfer under the closure condition | compactness of `k[[U]]` gives closure (§0.5 step 4) |
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.16 | yes, added at this head | yes: equality for finitely generated modules with good filtration, given §0.5's hypotheses, closure and `gr R` Auslander regular | `F¹R = 𝔪 = Jac(R)`; noetherian `gr R` follows from Auslander regularity |
| §4.2 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes: grade in `ℕ∞`, `∞` on `0` | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes: weighted graded algebra of a `p`-valued group | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.17 | yes, added at this head | yes: any field, any finite-dimensional Lie algebra | used for `⊕_{i∈J} 𝔥_i`, dim `3f` over `k` |
| Layer 4 Dependencies | NoncommutativeAndEquivariantIwasawa §§0.16–0.17 | yes | yes | replaces the two gap tokens |
| Scope and ownership | NoncommutativeAndEquivariantIwasawa §§0.16, 0.17 | yes | yes | inline citations |

- Previous review's findings: R01 repaired (Layer 2 Dependencies open with "Layers 0 and 1 (§1.2, used in §2.4)"); R02 repaired (Layer 4 Dependencies list "PadicLocalLanglandsForGL2Qp §0.3 (Pontryagin duality, §§4.1 and 4.6)"); R03 repaired (Conventions: "`J = ℤ/fℤ` indexes the embeddings").
- Source locators checked against the text: 10, all in BHHMS23: §5.1 and (36); Lemmas 5.1.2, 5.1.3 and its proof; Lemma 5.3.2; Proposition 5.3.3; (42); (43); Theorem 5.3.4 with its proof; (45). Printed pages agree with the page markers. Sample targets 4.1, 4.4, 4.5 and 4.6 were verified. The other eleven sample targets lie in untouched, unaffected text and were not rechecked.
- Library declarations opened at the pins: 3 Tau Ceti, namely `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv` (`TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Injective.lean`, under `[Module.Free R L]`), `TauCeti.UniversalEnvelopingAlgebra.isNoetherianRing_universalEnvelopingAlgebra` (`PBW/Noetherian/Basic.lean`) and `TauCeti.UniversalEnvelopingAlgebra.instIsNoetherianRingMulOpposite` (`PBW/Noetherian/Opposite.lean`). Searching the pinned Mathlib and Tau Ceti found no Auslander-regularity, Auslander-condition or grade-equality notion, so §§0.16–0.17 duplicate nothing in the libraries.
- Cross-roadmap citations resolved: 5 sections of NoncommutativeAndEquivariantIwasawa at this head (§§0.5, 0.8, 0.16, 0.17, F.1). Neither removed gap token occurs anywhere in the README. Searching every roadmap on `main` and the closest open ones found no other owner of either statement.
- Dependency check: `depcheck: 31 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa is line 32 of the merge order and this roadmap line 287; both are on `main`. The folder's only change is to `README.md`, and nothing outside the pull request's named folders changes.
- Automatic checks re-run: every check of this folder passes. The five inherited gaps are C01, and the deprecation warning is N01.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192 and 214) and the deprecation at line 239. The file is unchanged by this pull request: 12 declarations, signatures as before, 7 statable headlines stated and 5 named as not statable, none touching §§4.2 or 4.4.
- Pull request text: the title and description agree with the head where they concern this roadmap: two gaps closed by §§0.16–0.17, every cited roadmap on `main`, and 14 README files changed.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, PadicLocalLanglandsForGL2Qp, LocalGaloisDeformationRingsPartII (on main), ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, LocallyAnalyticRepresentationsOfLocalGroups, SmoothRepresentationsOfLocalGroups (open). The objects the change touches are the equality of filtered and graded grades and the Auslander regularity of enveloping algebras, both owned by NoncommutativeAndEquivariantIwasawa (§§0.16–0.17). HilbertModularVarietiesAndShimuraCurvesPartII consumes only that roadmap's Auslander regularity of Iwasawa algebras, and LocallyAnalyticRepresentationsOfLocalGroups uses `U(𝔤)` inside distribution algebras with no homological claim. Nothing else is shared.

Source independence: changed passages only. 5 passages compared (the §4.2 route, the §4.4 route, the Layer 4 Dependencies and the §0.16 and §0.17 contract bullets) with 1 source, BHHMS23 (proof of Lemma 5.1.3, pp. 47–48; proof of Theorem 5.3.4, p. 54). Nothing is shared beyond formulas the mathematics forces; the longest common run is 3 words. The largest share is BHHMS23, 47 of 165 locator citations. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 is the Gelfand–Kirillov dimension theory of Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, 2020), whose local bound `dim ≤ f` (Layer 7) feeds their results on mod `p` cohomology of Shimura curves for `GL₂(F)`, `F` unramified. Layers 0–2 carry the finiteness theory of Colmez–Dospinescu–Nizioł (CDN23) and Shotton (SHOTTON20). This rests on the README summary and BHHMS23 §§5–7.

## Not verifiable

- Venjakob 2002, Theorem 3.21, the source of the supplier's §0.16: not in this roadmap's sources; the consumer's use was checked against BHHMS23's proof of Lemma 5.1.3 instead.
- LvO96 (Li–Van Oystaeyen), §§III.2.4.4, III.2.5 and III.4.1, which BHHMS23 cites for both facts: not in this roadmap's sources and not read.

Automatic checks set aside as false positives: a re-run of the checks reports twelve changes outside this folder. All of them lie in the other roadmap folders this pull request revises, each of which has its own review.

## Source issues

- none

## For the human reviewers

- none
