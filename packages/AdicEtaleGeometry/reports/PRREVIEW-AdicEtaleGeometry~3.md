# Review of AdicEtaleGeometry (pull request #8113 at b23250b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 146 lines changed since `a6d41fb`, and of the pull request's title and description. The change makes `Suggested.lean` import only Mathlib and Tau Ceti modules: it restates AdicSpacesPartII's affinoid charts and Huber's étale and smooth morphisms, takes the other predicates from Tau Ceti, and replaces three `letI` signatures by instance binders. I compared each restated body with AdicSpacesPartII's on `main` and each Tau Ceti definition with the one it replaces, elaborated the file, and found no finding: accepted, with three small corrections (a comparison theorem that is now true by unfolding, README sentences that still call the restated names Part II's declarations, one sentence of the description that the pull request's own record contradicts) and one format note carried over. Nothing is left for a human to decide.

## C01 — `Huber.IsPseudoCoherentOver.top_iff_isPseudoCoherentModule` now equates two definitions with the same body, so it holds by unfolding

As written at this head (`Suggested.lean`, lines 957–959) the theorem reads `IsPseudoCoherentOver R M ⊤ ↔ TauCeti.Huber.IsPseudoCoherentOver R M ⊤`. The roadmap's `Huber.IsPseudoCoherentOver` (line 928) and Tau Ceti's `TauCeti.Huber.IsPseudoCoherentOver` (`TauCeti/Algebra/Module/PseudoCoherent/Basic.lean`) have the same body, word for word, so the statement asks an implementer for nothing: on a copy of the file, replacing its `sorry` by `Iff.rfl` elaborates with no error (75 `sorry` warnings in place of 76). Its docstring still describes a comparison that is no longer in the statement ("Choosing finite bases and the zeroth homology isomorphism identifies the shared bundled predicate…"), and so does A3.1 of the README (lines 7674–7680, "choosing finite bases in the supplied complex…").

If it is kept as a sanity check that the two definitions agree, its docstring would say so (it holds by unfolding). The alternative is to let `Huber.IsPseudoCoherentOver` be Tau Ceti's predicate, as the file already does for the other predicates Tau Ceti has; the comparison then disappears and `Module.IsFPD.isPseudoCoherent` and `IsStablyPseudoCoherent.isPseudoCoherent` keep their content.

## C02 — Three README passages and the module docstring still say that the chart and morphism names of `Suggested.lean` are AdicSpacesPartII's declarations

The new sentence under "Exact supplier contracts" (lines 9809–9813) is right, but these older ones now contradict it and the file:

- "Geometric signatures and Checks", lines 91–93: "`Chart`, `Affinoid`, `HomChart`, `IsAdic`, `IsFinite`, `LocallyOfFiniteType`, `Etale` and `Smooth`, which name the Part II declarations". At this head `Chart`, `Affinoid` and `HomChart` are this file's own restatements, `IsAdic` and `IsFinite` are Tau Ceti's, and the file has no `Etale` or `Smooth`: they are `HuberEtale` and `HuberSmooth`.
- The same section, lines 100–102 and 106–107: "In `Suggested.lean` an affinoid is AdicSpacesPartII's `AdicSpace.Affinoid`", and "AdicSpacesPartII's `AdicSpace.Affinoid.IsInducedBy`".
- The table row of *etale-morphisms-local-description-and-comparison* (line 136) lists `Etale` and `IsFinite` as the Lean names; a reader who searches the file for `Etale` finds only `HuberEtale`.
- The module docstring of `Suggested.lean` (lines 27–29): "AdicSpacesPartII supplies affinoid charts (`AdicSpace.Affinoid`, `Chart`, `HomChart`), adic and analytic spaces and Huber's morphism classes".

Each would say what the supplier-contract sentence says: the charts are restated here with Part II's bodies, Huber's étale and smooth morphisms are `HuberEtale` and `HuberSmooth`, and the remaining classes are Tau Ceti's. Ownership of the notions stays with AdicSpacesPartII R0, and the rows of the supplier tables that name it as owner need no change.

## C03 — The description says "What each statement asserts is unchanged", and the pull request's own fingerprint record says otherwise for A1.2, A1.3 and A1.4

The paragraph on AdicEtaleGeometry ends: "What each statement asserts is unchanged. … The README sections that name, in code font, a declaration these edits add or change move fingerprint; what they require is unchanged." The record file classifies A1.2, A1.3 and A1.4 as `strengthened`, and it is right to: `Pair.Hom.IsFiniteEtale.isFinite` now concludes Tau Ceti's `Huber.Pair.Hom.IsFinite`, whose first field is topological finite type of the morphism of pairs (a quotient mapping from a completed weighted pair, plus ring included), where AdicSpacesPartII's `Pair.Hom.IsFinite` asks it of the ring map only; `IsFiniteEtale.iff_isFinite_and_etale` uses Tau Ceti's `AdicSpace.IsFinite`, built on that predicate.

The text that would be right: "Except in A1.2–A1.4, what each statement asserts is unchanged: there finiteness is Tau Ceti's, which asks topological finite type of the morphism of pairs, so `Pair.Hom.IsFiniteEtale.isFinite` concludes more and `IsFiniteEtale.iff_isFinite_and_etale` is an equivalence with the stronger notion; the record marks these three sections as strengthened."

## N01 — A1.17 still ends without the note the README's guide says every such target carries

"How to read the build" (lines 84–85) says every target without a Lean declaration ends with "README only (no Lean declaration)". A1.17 has no declaration and no such note; one line after its *Needs:* line would keep the guide's sentence true.

## Previous findings

The previous report had no finding; its small correction and format notes:

- C01 — repaired: the route of A1.17 (b) cites "Tau Ceti `MvPolynomial.map_elkikJacobianIdeal_le`" and its *Needs:* line ends "Tau Ceti `MvPolynomial.elkikJacobianIdeal`, `MvPolynomial.map_elkikJacobianIdeal_le`"; both exist at the pin.
- N01 — not repaired: A1.17 goes from its *Needs:* line straight to **Checks.**; written again as N01.
- N02 — repaired: the header imports Mathlib and `TauCeti.*` modules only; the repair is what C01–C03 above are about.
- N03 — repaired: the three signatures take `[TopologicalSpace B] [IsModuleTopology A B] [IsTopologicalRing B]`, resp. `[Algebra A B] (hA : algebraMap A B = φ.toRingHom)`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `Huber.IsPseudoCoherentOver.top_iff_isPseudoCoherentModule` | the two bodies side by side; `Iff.rfl` on a copy | bodies identical (`∃ n d ε`, surjective, `1 ≤ m →` exact, `i + 2 ≤ m →` exact); copy elaborates, 75 warnings | true by unfolding | C01 |
| `Module.IsFPD.isPseudoCoherent` | `M = 0`; finite projective, `m = 0`; `ℤ/2` over `ℤ/4` | `M = 0`: `n = 0`; projective: split kernel, periodic free resolution; `ℤ/2`: pseudocoherent, fpd for no `m`, so no converse is claimed | holds | none |
| `isTateRing_moduleTopology` | `B = A`; `B = 0`; instance form against `letI` | `B = A`: module topology is `A`'s; `B = 0`: `0` a nilpotent unit; `IsModuleTopology A B` fixes the topology, so both forms state the same | equivalent to main's | none |
| `Pair.Hom.IsFiniteEtale.finite_fibre` | `φ = id`; `B = A × A`; `B = 0` | fibre sizes `1, 2, 0`; ranks at the support `1, 2, 0`; `hA` ties `Module.rankAtStalk B` to `φ` | holds | none |
| `Pair.Hom.IsFiniteEtale.surjective_spaComap_iff` | `B = 0`, `A ≠ 0` complete; `B = A` | `B = 0`: `Spa A` nonempty, map not surjective, `0` not faithfully flat; `B = A`: both sides true | holds | none |
| `exists_isCompletedPushout` | Tau Ceti `IsAdicHom` against Part II's | same witnesses `P, Q, h`; `I.map φ = J` against `J = I.map φ` | same assertion | none |
| `IsEtaleLocalDescription.iff_etale`, `IsLocallyEtaleOverPolydisc.iff_smooth` | `HuberEtale`, `HuberSmooth` against Part II's `Etale`, `Smooth`; chart `A = R × R`, ideal of definition `R × 0` | lifting clauses identical; Tau Ceti's finite presentation allows an incomplete target chart: there `Â = R` discrete, `A` not; the standing class forces `R` noetherian, so the discrete clause holds anyway | same assertions | none |
| `Pair.Hom.IsFiniteEtale.isFinite` (stronger conclusion) | `B` finite étale over complete Tate `A` | generators `b_i` integral over `A⁺`; `A⟨X⟩ → B` open surjection; `B⁺` open, integrally closed, contains the image of `A⁺⟨X⟩` | true in the stronger form | C03 |
| `relDim_lt_top_of_locallyOfWeaklyFiniteType` | Tau Ceti `QuasiCompact` against Part II's | both: preimage of every quasi-compact open is quasi-compact | same assertion | none |
| A1.17, base-change citation | `MvPolynomial.map_elkikJacobianIdeal_le` at the pin | states `(elkikJacobianIdeal f).map (map g) ≤ elkikJacobianIdeal (map g ∘ f)`, the inclusion the route uses for `R → V` | cited correctly | none |

The rows for the untouched statements stand as in the previous review, of `a6d41fb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.17 | A1.0.4 (*henselian-approximate-solutions*, the Elkik ideal) | yes, same roadmap, Layer A1 | yes, as in the previous review | own section; the changed sections cite no other roadmap |
| A1.17 | Tau Ceti `MvPolynomial.elkikJacobianIdeal`, `MvPolynomial.map_elkikJacobianIdeal_le` | yes, `TauCeti/RingTheory/Henselian/Approximation/Jacobian.lean` | yes: the ideal of A1.0.4 and its growth under base change | library, not a roadmap |

- Restated bodies compared with AdicSpacesPartII's `Suggested.lean` on `main`: `Affinoid`, `Affinoid.spa`, `Chart`, `HomChart` field for field; `Affinoid.IsInducedBy` with `Affinoid.coeff` unfolded; `HuberSmooth`, `HuberEtale` with `Smooth_affinoid`, `Etale_affinoid` unfolded. No name of the file is the fully qualified name of a declaration of another roadmap.
- Library declarations opened at the pin: Tau Ceti `AdicSpace.IsAnalytic`, `IsLocallyNoetherian`, `IsAdic`, `IsFinite`, `QuasiCompact`, `LocallyOfWeaklyFiniteType`, `LocallyOfFinitePresentation`, `PreAdicSpace.chartLocally`, `AdicSpace.targetLocally`, `Huber.IsAdicHom`, `Huber.IsHuberStandard`, `Huber.IsNoetherianType`, `Huber.Pair.Hom.IsFinite`, `Huber.Pair.Hom.IsTopologicallyFiniteType`, `Huber.Pair.Hom.IsQuotientMapping`, `Huber.IsPseudoCoherentOver`. Tau Ceti has no étale or smooth morphism in Huber's infinitesimal sense, so `HuberEtale` and `HuberSmooth` restate no library declaration.
- Fingerprint record: 27 transitions, 24 `editorial` and 3 `strengthened`, none unclassified. I read each `editorial` entry against the definitions above: the Tau Ceti forms of analytic, locally noetherian, adic, weakly finite type, quasi-compact and finite presentation are Part II's chart definitions in another form, and `IsPseudoCoherentModule` is replaced by its body; no `editorial` entry covers a changed hypothesis or conclusion. The three `strengthened` entries are the finiteness change of C03.
- Automatic checks: all passed on this head. `depcheck: 134 roadmaps, 644 edges, 0 problem(s)`; `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap. `Suggested.lean` elaborates with exit 0 and 76 warnings, each `declaration uses sorry`. `#check` of the four restated theorem signatures matches their README statements; the three short-exact-sequence theorems reported as possibly losing binders carry `hf`, `hfg`, `hg` in their types.
- Seeded sample: of the 15 targets, only "Pseudocoherent and finite-projective-dimension modules over a commutative ring" meets the changed text (the two Lean statements of C01's neighbourhood); Stacks Tag 064T read: Lemma 15.67.4, part (4) gives the infinite finite-free resolution, with the index negated as the docstring says.
- Record: no layer, heading or item removed or retitled; one heading added (A1.17); `metadata.toml` unchanged, `core = true`. No file outside the pull request's own folders and its record file changes.
- Pull request's text: title and description read against the head; one sentence wrong (C03); the rest of the AdicEtaleGeometry paragraph agrees with the file (imports, the seven restated declarations, the Tau Ceti predicates, the three instance-binder signatures, the one README sentence).
- Filed text: none found.

Overlap check: read AdicSpacesPartII, PerfectoidSpaces, ClassicalAdicEtaleCohomology, AdicSpacesPartIII, AdicSpacesPartIV, PerfectoidTowers; nothing shared. Affinoid charts and Huber's morphism classes stay owned by AdicSpacesPartII R0, which the README says; the restatement in `Suggested.lean` is the form the import rule asks for. The two other open pull requests that touch this folder do not conflict in it.

Source independence: changed passages only; 2 README sentences and 7 new docstrings compared with AdicSpacesPartII's docstrings on `main` (the project's own text) and with Stacks Tag 064T, none shared with a source; largest share [KL I] (untouched text); contents not compared, as no layer is added, removed or reordered.

Research link: Layer A1 carries the étale geometry of analytic adic spaces used for Scholze's comparison with diamonds (Kedlaya–Liu 2015, Scholze 2017, README summary and references). A1.17 is the uniform form of the approximation of Elkik (1973) and Gabber–Ramero (2003, §5.4, read), used by TwistedBundlesAndHermitianPencilsPartIII toward the Tate conjecture for divisors.

Scope: mainstream mathematics — A1.17 is the uniform approximation step in Gabber–Ramero, Almost ring theory (Springer LNM 1800, 2003), §5.4, proof of Prop. 5.4.21, which refines Elkik (Ann. Sci. ÉNS (4) 6, 1973). I read GR on arXiv; its venue is as the README records it. Elkik's DOI resolves to Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- Huber 1996, Definition 1.6.5, cited in the docstrings of `HuberSmooth` and `HuberEtale`: not opened this round; the locator and the complete-pair, closed-ideal form of the test are carried from AdicSpacesPartII's docstrings on `main`.

## Source issues

- none

## For the human reviewers

- none
