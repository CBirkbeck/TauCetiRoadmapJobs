# Review of ModularDataClassificationCertificates (pull request #5448 at c0336f9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 449 changed lines since `fc31f4c`. This head repairs all four remarks of the previous review (the five library suppliers are now cited, with hypotheses that agree with the pin), and the added mathematics was recomputed with no false statement found. One finding remains, of the same kind as the last: the paragraph of §3.3.2 on inflation and descent along a surjective reduction still sets as targets four statements the pinned Tau Ceti has; the previous report listed them among what stays a target, and that was wrong. There are two small corrections and two format notes; two points are left for the human reviewers.

## R01 (P2) — Inflation and descent along a surjection, set as targets in §3.3.2, are theorems of the pinned Tau Ceti

An implementer who follows "Prove preservation of irreducibility and equivalence under inflation" (line 786) and the paragraph "For an actual surjective reduction r:G_λ→G_μ …" (lines 849–856) would write a second copy of library statements. The previous report named "inflation and descent" among what the library does not give; I had not opened the library for them, and it does give them. At the pin:

- "linear maps intertwine ρ∘r and σ∘r iff they intertwine ρ and σ" is `Representation.IntertwiningMap.resLinearEquivOfSurjective` (with `resLinearEquivOfSurjective_apply`) in `TauCeti/RepresentationTheory/Intertwining.lean`: for surjective `f : H →* G` a linear equivalence between the intertwiners of `ρ, σ` and those of `ρ.comp f, σ.comp f`, over any commutative semiring.
- "The same preimage argument identifies invariant-subspace lattices" is `MonoidHom.resSubrepresentationOrderIso` in `TauCeti/RepresentationTheory/Subrepresentation.lean`, an order isomorphism that keeps the underlying submodule.
- "inflation … preserves and reflects irreducibility on the same complex carriers" is `MonoidHom.isIrreducible_comp_surjective_iff` in the same file (and `MonoidHom.isSemisimpleRepresentation_comp_surjective_iff` in `TauCeti/RepresentationTheory/Subrepresentation/Semisimple.lean` for semisimplicity).
- "Kernel containment ker(r)⊆ker(ρ_λ) gives a unique same-carrier descended representation" is `Representation.ofSurjective` with `Representation.ofSurjective_apply` and `Representation.ofSurjective_comp` in `TauCeti/RepresentationTheory/Quotient.lean`: for surjective `φ : G →* H` whose kernel acts trivially, a representation of `H` on the same module whose composite with `φ` is `ρ`; uniqueness follows from `ofSurjective_apply` and surjectivity.

The smallest change: name these four in lines 849–856 and at line 786 as suppliers, as the head already does for the reduction maps, and drop "Prove" for them. What the library does not state stays a target as written: that an intertwining equivalence preserves the factorisation predicate, the least factorisation exponent of an irreducible, the partition by exact level, and that models of different exact levels are inequivalent.

## C01 — The hypotheses listed for the external-tensor suppliers omit algebraic closedness for simplicity

In "CRT tensor factors" (lines 628–629) the text says "Existence requires an algebraically closed field and a finite-dimensional input; simplicity requires the first factor finite-dimensional", which reads as if simplicity needed no condition on the field. `Representation.isIrreducible_externalTensor` assumes `[IsAlgClosed k]` as well, and must: over ℝ, the rotation representation of `C₄` on ℝ² is irreducible, and its external square on ℝ²⊗ℝ² ≅ ℂ⊗_ℝℂ ≅ ℂ×ℂ splits into two invariant planes. The use here is over ℂ, so no statement is affected; write "simplicity requires an algebraically closed field and the first factor finite-dimensional".

## C02 — The Weil operators on the functions of a finite quadratic module are also MetaplecticAutomorphicForms §4.7's, and the text does not say how the two relate

The added construction in §2.1 (lines 241–244) and in "Finite SL₂ generation, reduction and actual linear Weil construction" (lines 906–920) builds the diagonal quadratic-phase operator and the Fourier operator `e(B(x,y))/√|M|` on the functions of a finite quadratic module. MetaplecticAutomorphicForms §4.7 ("Finite Weil representation", on `main`) owns the same two operators on `ℂ[D]` for the discriminant module of an even lattice, as a representation of `Mp₂(ℤ)` obtained from the adelic one, with its own sign convention for `T`. The two are not the same target (here: the finite group `SL₂(ℤ/p^λ)`, Nobs's generators `u, h, w`, and linearity under condition (5) of Satz 2; there: no finite-level factorisation and no linearity criterion), but a reader meets two roadmaps defining these operators with no pointer. One sentence under "Ownership, references and credits" saying what §4.7 of that roadmap owns, and that this roadmap owns the finite-group presentation, the linearity criterion and the exact-level statements, would settle it; a comparison of the two on a discriminant module, if wanted, would be a target with the sign of the `T`-phase fixed.

## N01 — The ownership paragraph carries a commit hash and a process phrase

"At the current PR dependency pin `f98bd9c3…`, TauCeti already supplies …" (lines 1161–1162) dates the text: the hash is stale at the next pin change. "The pinned Tau Ceti supplies the named … theorems of §3.3.2" says the same without it.

## N02 — "the independent generic count theorem" (line 861) is now a library theorem

After the repair the count theorem is `TauCeti.ClassFunction.exists_basis_ofCharacter` and its companions, named twenty lines above; "the generic count theorem named above" would stop a reader looking for a target of that name.

## Verified sound

Previous findings, at this head: R01 repaired (the five places now read "Consume the implemented …", "Existing count-to-coverage supplier", "Existing irreducible-count suppliers", "supply the specified prime-power CRT", "It is not needed to reprove reduction surjectivity"; every declaration named exists at the pin in the file given); C01 repaired ("Use NWW equation(3.2)'s actual source generator representatives"); N01 repaired (Nobs Part I is in the reference list with Sätze 1–2, 3–4, Lemma 3, Satz 5); N02 repaired (three *Needs:* lines added; library names in code font with namespaces).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Count-to-coverage via `exists_nonempty_equiv` | S₃ with {trivial, sign}; S₃ with all three | 2 members vs 3 classes: 2-dimensional irreducible missed; 3 = 3: covered | count hypothesis needed and present (`hcard`) | none |
| Hypotheses stated for the completeness suppliers | declaration variables at the pin | `[Finite G] [IsAlgClosed k] [Invertible (Nat.card G : k)]`; ℂ: closed, card invertible | README's list agrees | none |
| `SimpleFDRepClasses.bijective_of_injective_of_card_conjClasses_le` | variables at the pin | `[Finite G] [IsSemisimpleRing k[G]]`, injective `f`, `#ConjClasses ≤ #ι`; no `IsAlgClosed` | agrees with "does not require algebraic closedness" | none |
| External tensor simplicity | S₃×C₂ over ℂ, 2-dim ⊠ sign; C₄×C₄ over ℝ, rotation ⊠ rotation | Σ abs(χ)² = (4+0+2)·2 = 12 = order; over ℝ: ℂ⊗_ℝℂ ≅ ℂ×ℂ, reducible | true over ℂ; closedness needed | C01 |
| `nonempty_equiv_externalTensor_iff` needs no finiteness | signature at the pin | `[Field k] [Monoid G] [Monoid H]`, four irreducibility instances only | agrees with the README | none |
| CRT `zmodEquivPi`, N ≠ 0 | N = 6, 1, 0 | 6·24 = 144 = 6³·(3/4)(8/9); N = 1: empty product, both trivial; N = 0: `ZMod 0 = ℤ`, product empty, so excluded | holds; `N≠0` stated | none |
| Reduction surjectivity suppliers | μ ≤ λ; μ = 0 | `p^μ ∣ p^λ` gives `map_zmod_castHom_surjective`; μ = 0 target trivial | holds, any finite index | none |
| Inflation and descent | r: C₄ → C₂; sign∘r; faithful character χ of C₄ | sign∘r irreducible, 1-dimensional; ker r = {0,2}, χ(2) = −1 ≠ 1: no descent | true; in the library | R01 |
| Class counts and exact-level differences | p = 3, λ = 1, 2; p = 2, λ = 1..4 | 3+4 = 7; 9+16 = 25; 7−1 = 6 = p+3; 25−7 = 18 = 9+3·3; 3, 10, 30, 76; 2, 7, 20, 46 = 23·2 | agrees with Nobs Part I Satz 5 | none |
| Kernel of a local tensor factor | W(g)⊗id on W⊗U, U ≠ 0 | choose u, functional φ with φ(u) = 1: (id⊗φ)(W(g)w⊗u) = W(g)w, so W(g)⊗id = id forces W(g) = id | holds | none |
| Gauss modulus (line 909) | M = ℤ/3, Q = x²/3, a = 1 | G = 1+2e(−1/3), abs² = 1+4−2 = 3 = order | holds | none |
| NWW generator locator | arXiv:2203.15701v1 p. 6 | the `s`, `t` formulas with `γ_Q/abs(M)` carry the number (3.2) (NWW2022 line 298) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: the presentation `(st)³=s², s⁴=1` of `SL₂(ℤ)` | untouched *Needs:* of a changed section; the added text cites no roadmap |

- Source locators read against the text this round: 6 (NWW2022 (3.2), line 298; Nobs Part I Satz 1 line 104, Sätze 3–4 lines 350 and 384, Lemma 3 line 568, Satz 5 line 857, with printed pages 466, 474–475, 480–481, 488 from the page positions). The other locators of the change are unchanged since the previous review read them.
- Library declarations opened at the pinned Tau Ceti: 16 (the 11 the head cites; the 5 of R01), each in the file named. `lake-manifest.json` pins Tau Ceti at the hash the README quotes.
- Record: no heading, layer, item, Check or Lean declaration removed, renumbered or retitled; `Suggested.lean` identical to `main`; its elaboration gives nine `sorry` warnings (lines 69–190) and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is not a remark.
- Nothing changed outside the folder; the two other open pull requests that change this folder merge cleanly with this head.
- Description: "This PR changes only the existing … README", "Suggested.lean and metadata.toml are unchanged" and the list of suppliers consumed agree with the head; R01 adds four names to that list once repaired.
- Downstream-use check: not repeated (a review of a change; headline statements and `Suggested.lean` unchanged).

Overlap check: read QuantumGroupModularData (open), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main); the third list is empty. BraidedFusionAndModularData owns the trace S-matrix, Verlinde, Gauss sums and the `SL₂(ℤ)` presentation, cited here; QuantumGroupModularData consumes this roadmap's §2.1; HopfBraidingAndDoubles shares nothing. By object, MetaplecticAutomorphicForms §4.7 (main) owns the Weil operators on `ℂ[D]` of a discriminant module (C02); IntegralLattices and ThetaSeries exclude the Weil representation; no roadmap states the Nobs classification.

Source independence: changed passages only: 5 passages compared with 2 sources this round (Nobs Part I, Ng–Wang–Wilson v1), none shared; the passages rewritten since the previous head describe library declarations, not sources; largest share of the changed passages' locators Nobs Part I; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §2.1 and §3.3.2 state the Weil-representation classification of the irreducibles of `SL₂(ℤ/p^λ)` (Nobs 1976; Nobs–Wolfart 1976) that Ng–Wang–Wilson (2023) use for symmetrizability and Ng–Rowell–Wen (2023) for the rank ≤ 12 lists of Layer 3. Rests on the README and the texts read.

## Not verifiable

- The targets of the seeded sample in untouched text (1.1–1.3, 2.2, 3.1, 3.2, and 3.3 outside §3.3.2) were not reread; of the sample, 2.1 and 3.3 fall in changed text and were checked there.
- Nobs–Wolfart Part II and Ng–Rowell–Wen v2 were not reopened this round: the text changed since the previous head adds no locator into them.
- The description's "independent pinned-source and complete-README/body review PASS" is the author's own check and was not examined.

## Source issues

- **Misprint** in NWW2022 at §4.4, p. 12: the source says the vectors `h_{y,k,ε,η}` and `h_{0,k,ε,ε}/√2` join the `f_{x,ε}` in an orthonormal basis; it should be that each of them has norm 2, so the prefactor `1/√p` is to be `1/(2√p)`; affects nothing.

## For the human reviewers

- Licence: the two tables of §3.3.2 (binary quadratic normal forms; the 18 starred models) regroup lists of Nobs Part I, Sätze 3–4 and Nobs–Wolfart pp. 522–525, read on E-Periodica, whose terms leave rights with the publisher.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the README's locators overall, was not reread; the changed passages add no locator into it.
