# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 8c8c842)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `21a025e`. Accepted: no finding. The change adds exact [Kassel] locators and convention sentences to 2.1, 2.2, 3.2 and 4.2 and alters no statement, layer or Lean declaration; every convention sentence it adds (the tensorator `J⁻¹` against Kassel's `F⁻¹=J`, `x=Q⁻¹`, `Rᴶ=(J₂₁)⁻¹RJ`, the `ω⁻¹` substitution with `α=1`, `β=Σω(g,g⁻¹,g)⁻¹p_g`) was recomputed and agrees with the untouched formulas. There is one small correction, on untouched text, no format note and one question; Kassel's book could not be read legally, so its theorem, equation and page numbers are unverified, which is left to the human reviewers.

## C01 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (`README.md`, 2.2, 2.3 and the supplier contracts) but is not on `main`

A roadmap on `main` takes its suppliers from `main`, and a reader who follows the citation of NonsymmetricTannakaReconstruction §4.2 in 2.2 (lines 158–161), in 2.3 (lines 169 and 178) and in the contract subsection at line 344 finds no such folder there: the roadmap exists only as an open pull request, where its §4.2 "Twisting fiber functors" does state the cocycle twist `H_σ` and the classification of fibre functors for finite-dimensional `H` that 2.2 and 2.3 use. The change does not touch these sentences, so nothing is asked of this pull request; the citation becomes resolvable on `main` when that roadmap merges, and until then the two uses could be said to rest on a roadmap that is not yet on `main`.

## Questions for the author

- In 3.2 (lines 218–220) equation (3.9), Proposition XV.3.6, Lemma XV.3.7 and Theorem XV.3.9 are all placed on printed p. 376, while 2.1 places Proposition XV.3.2 to Theorem XV.3.5 on pp. 373–376. Do four further numbered items, with the proof of the braided equivalence, really fit on p. 376 alone, or does the range run on to p. 377? Kassel's book is behind the publisher's paywall and could not be opened.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1 (changed): forward functor `Rep(Hᴶ)→Rep(H)` has tensorator `J⁻¹`; Kassel's `Rep(H)→Rep(H_F)` has `F⁻¹=J` | `Δᴶ=J⁻¹ΔJ`, `F=J⁻¹`, `Δ_F=FΔF⁻¹`; `J=1` | `J⁻¹Δ(h)x = Δᴶ(h)J⁻¹x`; `F⁻¹Δ_F(h)x = Δ(h)F⁻¹x`; composite `J·J⁻¹=1`; `J=1`: both identity | both linear; mutually inverse; consistent with Conventions |
| 2.1 (changed): `Φ_F` under `F=J⁻¹` | Kassel-type `Φ_F=F₂₃(id⊗Δ)(F)Φ(Δ⊗id)(F⁻¹)F₁₂⁻¹` | gives `(1⊗J)⁻¹(id⊗Δ)(J)⁻¹Φ(Δ⊗id)(J)(J⊗1)` | equals the README's `Φᴶ` and `twistedAssociator` |
| 2.1 (changed): `αᴶ=ΣS(a_i)αb_i` "under the same substitution" | first antipode identity for `Δᴶ(h)=Σa'h₁a⊗b'h₂b` | `S(a)S(h₁)S(ãa')αb̃b'h₂b` with `ãa'⊗b̃b'=JJ⁻¹=1`, so `=ε(h)S(a)αb` | holds; matches Drinfeld's `α_F` with `F⁻¹=J` |
| 2.2 (changed): Kassel's conjugating element is `x=Q⁻¹`, `Sᴶ=Q⁻¹SQ` | `Φ=1`, `Q=ΣS(a_i)b_i`; `J=1` | `Q⁻¹S(a)S(h₁)S(ãa')b̃b'h₂b = ε(h)Q⁻¹Q = ε(h)`; `J=1`: `Q=1`, `Sᴶ=S` | holds; `x=Σa'S(b')=Q⁻¹` as 2.2 states |
| 3.2 (changed): `Rᴶ=(J₂₁)⁻¹RJ` is (3.9) with `F=J⁻¹` | `R_F=F₂₁RF⁻¹`; `J=1`; `R=1` | `Δᴶᵒᵖ(h)Rᴶ=J₂₁⁻¹Δᵒᵖ(h)RJ=J₂₁⁻¹RΔ(h)J=RᴶΔᴶ(h)`; `J=1`: `R`; `R=1`: `J₂₁⁻¹J` | intertwining holds; ordinary twist formula recovered |
| 4.2 (changed): substitute `ω⁻¹`; then `α=1`, `β=Σω(g,g⁻¹,g)⁻¹p_g` | identity `ΣXβS(Y)αZ=1` with `Φ=Σω p⊗p⊗p`; `G=C₂`, `ω(g,g,g)=−1` | coefficient at `p_g`: `ω(g,g⁻¹,g)·ω(g,g⁻¹,g)⁻¹=1`; `C₂`: `β_g=−1`; change by `t`: `(1,t)→(t,1)` | holds; agrees with 4.1's `α`, `β=1` |
| `twistedAssociator_eq_one_iff` (cited by 2.2, file unchanged) | `Φ=1`, `J=1`; diagonal `J=Σσ(g,h)p_g⊗p_h` on `k^{C₂}` | `J=1`: `1=1`; diagonal: `σ(h,l)⁻¹σ(g,hl)⁻¹σ(gh,l)σ(g,h)=1` iff 2-cocycle | iff true both ways |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NonsymmetricTannakaReconstruction §4.2 | open pull request only ("Twisting fiber functors") | yes: classification of fibre functors by cocycles, finite-dimensional `H` | untouched sentence; C01 |
| 4.2 | HopfBraidingAndDoubles §1.2 | on main | yes: recovery of `R` from the regular module | untouched |
| 4.2 | HopfBraidingAndDoubles §§3.1–3.2 | on main | yes: `(R_E)₂₁⁻¹` adapter, ordinary double and braided equivalence | untouched |
| 4.2 | TensorFibreFunctorsAndReconstruction §2.3 | on main | yes: it owns the reconstructed-model comparison and cites §§3.1, 4.2 here | not a supplier use |

- Source locators checked against the text: 0 of the 10 added [Kassel] locators (no legal copy); the conventions attached to them were checked by the computations above.
- Library declarations opened: none newly cited; `Suggested.lean` and `metadata.toml` are identical to the merge base.
- Cross-roadmap citations of the changed sections resolved: 4 (table above).
- Record: no layer, section, item or Lean declaration removed, renumbered or retitled; the three removed lines are the three old `Source:` endings, each kept and extended.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)` (no UPWARD or CYCLE line). Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82). The one-tactic probe was not rerun: no declaration changed.
- Pull request text: title and description read against the head; the folder at this head is identical to the folder at the commit `0f6bc4e` the description names; "Only the existing README changes" and the listed Kassel locators agree with the diff. No sentence contradicted.
- Overlap facts: no other open pull request changes this roadmap; no cited id dropped; none defined only by an open revision.

Overlap check: read HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, NonsymmetricTannakaReconstruction; nothing shared: ordinary R-matrices and `D(H)` are HopfBraidingAndDoubles', the reconstructed twisted-double comparison is TensorFibreFunctorsAndReconstruction's (§2.3), Hopf convolution cocycles are NonsymmetricTannakaReconstruction's (§4.2); quasi-bialgebras, tensor twists and `D^ω(G)` are owned here only.

Source independence: changed passages only; 4 added passages, 0 compared with a source (all four cite [Kassel], which could not be read); largest share now [Kassel], about 18 of 39 locators, [EGNO] 13; arrangement not compared (no layer added, removed or reordered; Kassel's table of contents not read).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14 and Kassel 1995 Ch. XV; the twisted double of Dijkgraaf–Pasquier–Roche 1990, Majid (arXiv 1997) and Goff–Mason (arXiv 2009), consumed by finite quasi-Hopf reconstruction. Rests on the README's sources.

## Not verifiable

- [Kassel] Proposition XV.3.2, Lemma XV.3.4, Theorem XV.3.5 (pp. 373–376), equation (3.9), Proposition XV.3.6, Lemma XV.3.7, Theorem XV.3.9 (p. 376), §XV.5 equations (5.3)–(5.7) (p. 380), Exercises XV.6.1 and XV.6.4 (p. 381): the book is behind the publisher's paywall (the sources service returns `uncertified` for the title and for its DOI); numbers, pages and the claim that its twisted double has associator the inverse of its cocycle parameter were not read.
- The description's statement that the hosted build passed at this head: the hosted run was not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV is now the most cited source (about 18 of 39 locators, 10 added by this change) and could not be read; none of its numbers or pages, its wording or its contents were compared.
- Scope: NonsymmetricTannakaReconstruction, named as a supplier in `README.md` (lines 158–178, 344), is still an open pull request; whether this revision waits for it is a merge-order decision.
