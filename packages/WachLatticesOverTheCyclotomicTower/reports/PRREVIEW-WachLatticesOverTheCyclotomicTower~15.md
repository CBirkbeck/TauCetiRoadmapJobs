# Review of WachLatticesOverTheCyclotomicTower (pull request #4656 at 18b4017)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `a7a9df2`: the seven citations of PadicPeriodRings were narrowed and made uniform. Each cited section was read again in PadicPeriodRings at this head, including the passages of its §§4.3, 5.1 and 5.2 rewritten since the last review, and each still holds what it is cited for. Accepted: no finding, no small correction and no format note; the three small corrections and the format note of the previous review are all repaired. Nothing is left for a human to decide beyond the standing note on the unrefereed main source.

## Previous findings

- The previous review had no findings (no R-numbered remark). Its non-blocking remarks at this head:
- C01 — repaired: Conventions (line 15) and the `Suggested.lean` docstring (line 14) now read "PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.3"; §7.3 is where the crystalline predicate is defined.
- C02 — repaired: the `*Needs:*` lines of 6.4 and 6.9, the Dependencies line, the scope paragraph and the supplier contract all read "§§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3".
- C03 — repaired: the description now says "#3027 also changes SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, PhiGammaModulesAndIwasawaCohomology and AnabelianGeometryAndNonabelianChabauty" and states the rebase order.
- N01 — repaired: "5.1–5.6" is "5.1" in all seven places.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions line 15 and docstring line 14: crystalline, de Rham, `D_cris`, `D_dR` from PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.3 | each object looked up at this head | `B_dR`, filtration, `t`: §§3.1–3.3; `B_cris`, Frobenius, embedding in `B_dR`: §5.1; `D_cris`, `D_dR`: §6.1; `IsCrystalline` by `α_cris,V` bijective: §7.3 | every object has a cited section |
| `D_dR(V) = D_cris(V)` for `F` unramified (6.4 (6)), route through the `*Needs:*` list §§…, 5.1, …, 7.1–7.3 after §§5.2–5.6 and 7.4 were dropped | `K = K₀ = F` | §7.1: `B_cris^{G_F} = K₀ = F = B_dR^{G_F}`; §5.1: `B_cris → B_dR`; §7.2: `dim D_dR ≤ dim V = dim D_cris`. §5.6 enters only inside §7.1's own needs; §7.4 (`B_cris^{φ=1}` sequence) used nowhere in 6.4–6.11 | narrowed list still suffices |
| §5.1 as rewritten since `a7a9df2` (`BCris` localized at the whole Tate period line, no chosen basis) against this roadmap's use of `B_cris = B_cris^+[1/t]` | a basis `ε`, `t = log[ε]`; another basis `ε^a`, `a ∈ ℤ_p^×` | §5.1 gives `BCris ≃ BCrisPlus[1/t]` for every basis; second basis gives `at`, same localization; `φ(t) = pt` from §4.3 "Frobenius scaling by `p`" | same ring; the citation holds |
| Sign of weights across the two roadmaps (cited by line 15) | `V = ℚ_p(1)` | `D_dR(ℚ_p(1))` spanned by `t^{−1}⊗e`, jump `−1`; here `ℚ_p(1)` has weight `−1` (Conventions) | agree |
| Supplier contract line 854 | contents named in the contract | period rings §§3.1, 5.1; functors and Hodge filtration §6.1; fixed fields §7.1; definitions §7.3 | holds |

The rows of the previous review for untouched statements stand as in that review, of `a7a9df2`.

- Source locators checked against the text: 0 changed by the diff; the seeded sample (6.4–6.11) meets the change only in the `*Needs:*` lines of 6.4 and 6.9, which cite no source.
- Cross-roadmap citations resolved at this head: 7 (PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3; all ten sections exist under these numbers; the change to PadicPeriodRings since `a7a9df2` touches §§4.1–4.3, 5.1 and 5.2 only and renumbers nothing).
- Library declarations opened: none; `Suggested.lean` declares nothing (its docstring names the missing carriers), so there is no signature to compare and no one-tactic probe to run.
- Record: against the merge base the folder differs by the same seven citation lines; no heading, layer or item is removed or renumbered.
- Dependency check: `depcheck: 50 roadmaps, 222 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: no output, exit 0.
- Changes outside the folder: all in roadmap folders the pull request owns; nothing outside `TauCetiRoadmap/`, and the family index of RiemannHypothesisForDirichletLFunctions is unchanged.
- The pull request's text against this head: "eight layers with 42 numbered sections" (6+9+8+3+3+6+3+4 = 42), "the four changed Lean files" (four `Suggested.lean` files changed, this folder's by one docstring line, no declaration) and the sentence on #3027 all agree.

Overlap check: read SelmerLengthBoundsAndLocalLifting, LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts and PhiGammaModulesAndIwasawaCohomology (as in the previous review; the change moves no ownership): crystalline representations and period functors stay with PadicPeriodRings, Wach modules with PhiGammaModulesAndIwasawaCohomology §6.0; nothing shared. #3027 also rewrites this README and conflicts with this head; the description states the order (this renumbering first, the other rebased).

Source independence: changed passages only; 7 passages compared, all section citations of another roadmap with no source cited in them, none shared; largest share [FormalProof], text not read; contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to Wach lattices reduced modulo a uniformizer with weights beyond `p`; they supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). Rests on the README's summary and references.

## Not verifiable

- Ownership against #3027 was read through its README for this folder only; its other files were not available.
- [FormalProof] is not in the sources cache; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: 6.8 and 6.9 have as their only source [FormalProof], a Lean repository announced on 20 November 2026 ([Announcement]) and not refereed (README References). Untouched by this change.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read; the change adds no wording from any source.
