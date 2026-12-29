# Review of AdicSpacesPartIV (pull request #9802 at 5628443)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 14 lines changed since `a0af173`, and of the pull request's title and description against this head. The new paragraph of §F1.19, which states clauses (i) and (iii) over a complete discrete valuation ring `O_K` in any characteristic, is correct: I went through the route step by step with `O_K`, a uniformiser and `O_K`-algebras in place of `ℤ`, `p` and rings, and no step uses `ℤ`. The previous report had no finding. There are two small corrections (one sentence of the description, and one on text the pull request does not touch) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The description's Validation paragraph ends by saying that the diff has no path outside the roadmap folder, and the pull request changes `TauCetiRoadmap/AdicSpacesPartIV/README.md`

A reader of that paragraph alone concludes that the pull request touches one folder. The diff against `main` has four files: three of `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/` and `TauCetiRoadmap/AdicSpacesPartIV/README.md` (149 added lines in two hunks, §F1.19 and the sentence under the downstream consumers), as the description's own "Supplier additions" paragraph says. The clause would be right as: "outside the roadmap's folder the diff changes only `TauCetiRoadmap/AdicSpacesPartIV/README.md`, the supplier addition named above".

Everything else the description says of this folder agrees with the head: one section at the end of Layer F1 and one consumer sentence, nothing else changed; the reduction of noetherianity at composite `p` to the prime case; and the statement of (i) and (iii) over `O_K`, which the head now has (README.md lines 6480–6486).

## C02 — Untouched text: three lists of PerfectoidSpaces sections in README.md are written without a section sign (lines 1590, 2652 and 2654)

Carried from the previous report; the pull request does not touch these lines. "PerfectoidSpaces P1.10 and P2.10", "PerfectoidSpaces P1.10, P2.9–P2.10 and P3.17a.1–P3.17b" and "PerfectoidSpaces P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4" leave the tools that build the merge order unsure whose the ids after the first are. No section of this roadmap has such a number today, so no edge is lost. For a separate pull request: "PerfectoidSpaces §§P1.10 and P2.10", and likewise for the other two.

## N01 — Clause (i) names the structure morphism `π`, and the added paragraph now brings the uniformiser of `O_K`, the layer's `π`, into the same section

Line 6469 against lines 6480–6486 and the layer's opening (line 2746). The added paragraph avoids the clash only by not naming the uniformiser. Another letter for the morphism, say `q : X → Spec R`, would remove it.

## N02 — A negative-control Check would show that "dagger-finite" cannot be dropped

Carried. `R = ℤ`, `p` prime, `ι` a point: the two complexes are `ℤ` and `ℤ† = ℤ_p` in degree `0`, and `ℤ → ℤ_p` is not bijective; `ℤ` is not dagger-finite at `p` because `1 − p` (or `1 − 2·2 = −3` at `p = 2`) is not a unit.

## N03 — The route uses Krull's intersection theorem without naming it

Carried. It is what makes the ideals of a noetherian ring with `p` (or the uniformiser) in its Jacobson radical adically closed (line 6506). The *Needs:* line could name Mathlib `IsHausdorff.of_le_jacobson`.

## Previous findings

- none — the previous report, of `a0af173`, had no finding. Of its small corrections: C01 (the base `ℤ` leaves out `𝔽_p[[t]]` and `W(k)`, `k` infinite) is repaired by the paragraph at lines 6480–6486; C02 (a second section planned under the id F1.19) is answered in the description, which says that the second to reach main renumbers and cites the other; C03 is this report's C02; N01–N03 stand as above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Dagger ring over `O_K` is the weak completion of *weak-completion* | `S = O_K[x]/I`, generators `x`, finite `s` of degree ≤ `D` | A monomial of degree ≤ `c(j+1)` is a product of ≤ `j+1` monomials of degree ≤ `c`; an `O_K`-combination of products of ≤ `n+1` elements of `s` has degree ≤ `D(n+1)`. Both sit in `Ŝ = ∏ S/πⁿS` as the same subring. | holds | none |
| A weakly complete finitely generated `O_K`-algebra is dagger-finite | `O_K⟨Y⟩†/J`; zero variables | `O_K⟨Y⟩† = O_K[Y]†` (*weak-completion*), so it is a quotient of `B†`, `B = O_K[Y]`; `O_K = O_K[∅]†`. Conversely `B† = O_K⟨X⟩†/I·O_K⟨X⟩†` by *weak-completion-presentation* (a). | holds; the two classes agree | none |
| `B†` noetherian, uniformiser in the Jacobson radical, "directly" | `O_K = 𝔽_p[[t]]`, `W(k)` with `k` infinite | *weak-completion-presentation* (b) and (d) are stated for every complete discrete valuation ring, any characteristic; no digit expansion, prime-power or coprime step is needed since the uniformiser is prime. | holds | none |
| Route over `O_K`: `C† = D`, flatness of `A → A†`, negative twists | `R` a quotient of `B†`, `C = R[Y]/J`; `ℙ¹` over `O_K = 𝔽_p[[t]]` | Two `O_K`-maps `B† → C†` extending `B → C†` agree (target separated); `Â` flat over noetherian `A`, `A†`, faithfully over `A†`; `O`: `H⁰ = O_K`, `H¹ = 0` both sides; `O(−2)`: `H¹ = O_K·t₀⁻¹t₁⁻¹` both sides. | holds | none |
| (i) over `O_K`, reduction to chart rings | `T` an `O_K`-algebra weakly complete at the uniformiser, not finitely generated | `Hom(O(U_S), T) = Hom(O(U_S)†, T)` by the extension property of the route (image of a sequence of linear growth has linear growth, target separated), which does not need `T` finitely generated; Yoneda gives `O(U_S)†`. | holds | none |
| The previous C01 instances | `𝔽_p[[t]]`; `W(k)`, `k` infinite | Neither is dagger-finite at a natural number (reduction mod `p` of finite type over `𝔽_p`; at `p = 0` of finite type over `ℤ`); both are dagger-finite over themselves, `O_K = O_K[∅]†`. | now covered | none |
| `algHom_ext` "in the same namespace" / "(namespace `TauCeti.Dagger.weakCompletion`)" | the pin | `theorem algHom_ext` inside `namespace TauCeti.Dagger` / `namespace weakCompletion`, for `[CommRing O]`, any `π`, target `IsHausdorff` at `π`; it covers `O = O_K` as well as `O = ℤ`. | exists as cited | none |

The rows of the previous review, of `a0af173`, stand for the statements the change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | (no other roadmap on its *Needs:* line) | — | — | the changed line adds *weak-completion-universal-property* of this roadmap's §F1.5, which defines "weakly complete finitely generated" and is where the added paragraph uses it |

- Changed passages read in full: the paragraph at lines 6480–6486, the parenthesis at lines 6502–6503 and the *Needs:* line at 6565–6567; with them §F1.5's *weak-completion*, *weak-completion-presentation* and *weak-completion-universal-property* (lines 3580–3666), which they cite. §F1.5's needs do not lead back to §F1.19.
- Library declarations opened at the pin, 5: Tau Ceti `TauCeti.Dagger.weakCompletion.algHom_ext`, `quotientPowEquiv` (RingTheory/Dagger/WeakCompletion/Quotient.lean), `quotientAlgEquiv` (…/Presentation.lean), `algebraMap_mem_jacobson` (…/Jacobson.lean, for every commutative `O` and parameter), `existsUnique_lift` (…/UniversalProperty.lean).
- Source locators: the change adds none. The seeded sample lies in text the change neither touches nor affects.
- Record kept: against the merge base `83e3e2c` the folder has 149 insertions in two hunks and no deletion; no heading, layer, item or Lean declaration removed or renumbered; no fingerprint of an existing unit changes; `metadata.toml` has `core = true`.
- Automatic checks at this head: all pass. The dependency check gives `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check gives `sections: 0 finding(s) against 83e3e2c0d9d9`; no supplier gap in the added text.
- Elaboration: `lake env lean` of `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` exits 0 with 43 warnings, each `declaration uses 'sorry'`; the pull request does not change the file.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartII; nothing shared by the changed passages. The AbelianDualityAndLiftingPartII package, at the design stage, plans a Layer F1 section on weak completeness relative to a subring; the description states the order and who cites whom.
- Filed text: none found.

Source independence: changed passages only; 2 passages (the added paragraph, the rewritten parenthesis) compared with 1 source, the docstrings of the Tau Ceti files cited (WeakCompletion/Quotient.lean, Jacobson.lean, UniversalProperty.lean), none shared beyond standard names; the change adds no locator; arrangement not compared, no layer added, removed or reordered.

Research link: Layer F1 is Grosse-Klönne's dagger geometry (J. reine angew. Math. 519 (2000); Duke Math. J. 113 (2002)) and Monsky–Washnitzer weak completion (Ann. of Math. 88 (1968)). §F1.19 compares Zariski Čech cohomology with its weakly complete counterpart over dagger-finite bases, used by CrystalsAndSyntomicWindowsPartIII §1.1(c) toward function-field BSD (README; consumer README).

Scope: mainstream mathematics — the headline targets are carried by Grosse-Klönne, J. reine angew. Math. 519 (2000) (verified from the arXiv journal reference); Birkbeck–Heuer–Williams, Ann. Inst. Fourier 73(4) (2023) (verified on the journal's page); and Huber, Vieweg 1996 (publisher page unavailable). A maintainer has ruled the pull request in scope.

## Not verifiable

- The venue of Huber96 was not read from its publisher's page; it carries untouched headline text only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
