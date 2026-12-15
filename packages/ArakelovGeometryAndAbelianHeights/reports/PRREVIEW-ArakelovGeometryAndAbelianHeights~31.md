# Review of ArakelovGeometryAndAbelianHeights (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `87e22a8`, and a check of the pull request's title and description against this head. The one changed line makes Layer 2's Dependencies name AbelianSchemesAndArithmeticModuli §A7.1, which §2.0 needs; this repairs the previous review's small correction, and the cited section states what §2.0 uses. There is no finding and no small correction; two format notes are carried on untouched text, neither blocking. One point is left for the human reviewers: the source cited most is paywalled and was not read.

## N01 — Untouched text: README.md, §5.3, line 1379: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

One notation for the Hodge line would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the reason §5.8 fails to apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles the point is that no power of the line is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a fourth power `k⁴`. The conclusion stands.

## Previous findings

The previous review (at `87e22a8`) had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: Layer 2's Dependencies (line 848) now reads "AbelianSchemesAndArithmeticModuli A1–A6 and §A7.1", in agreement with the `*Needs:*` line of §2.0 (line 578) and the supplier contracts (line 1855).
- N01 — not repaired: untouched text, line 1379 unchanged. Carried as N01.
- N02 — not repaired: untouched text, line 1597 unchanged. Carried as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Layer 2 Dependencies: Layer 2 uses AbelianSchemesAndArithmeticModuli §A7.1 | the A7 citations inside Layer 2 | 3 in Layer 2 (lines 567, 578, 848), all §A7.1; 4 in the README (with line 1855); no A7.2–A7.9 cited | the line names exactly what the layer uses |
| §2.0 through §A7.1: a semi-abelian family is a semi-abelian scheme | `𝔾_a` over a field | §2.0: unipotent fibre, fails; §A7.1: maximal torus trivial, not abelian, excluded | agree |
| same | abelian scheme; `𝔾_m × E`; `(ℤ/2) × E` | toric rank 0; 1; excluded as disconnected, in both | agree |
| same | `y² = x³ + x² + t` over `ℚ[t, 1/(4+27t)]` | `Δ = −16t(4+27t)`; toric rank 0 off `t = 0`, 1 at `t = 0`; both predicates hold, no global torus | agree |
| supply direction of the new citation | merge order | AbelianSchemesAndArithmeticModuli at position 47, this roadmap at 152; §A7.1 needs A0.1 and GroupSchemesOverABase §2.1 only | downward, no cycle |
| `Suggested.lean` | elaboration at the pins | exit 0, no output; file unchanged since the merge base | holds |

The rows of the previous reviews for untouched statements stand as in the previous review, of `87e22a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | AbelianSchemesAndArithmeticModuli §A7.1 | yes, at this head (heading "A7.1 Semi-abelian schemes") | yes: the fibrewise predicate on a smooth separated finitely presented commutative group, toric rank, no global torus | added by this pull request; untouched by the change since `87e22a8` |
| Layer 2 Dependencies | AbelianSchemesAndArithmeticModuli A1–A6 | yes | yes | unchanged citation |

- Change since `87e22a8`: `README.md` only, +1 −1 (line 848); against the merge base +8 −8; no heading, layer, item or Lean declaration removed, added or renamed (6 layers at the merge base, 6 at the head).
- Outside the folder since `87e22a8`: AbelianSchemesAndArithmeticModuli/README.md, +3 −3 (the build guide, A7.2 and A7.8 drop "locally noetherian"); it is the pull request's own folder, and none of the three lines is in §A7.1 or in a section this roadmap cites.
- Source locators checked against a text: 0. The change adds none, and none of the 15 seeded targets lies in the changed passage (the Dependencies paragraph of Layer 2).
- Library declarations opened at the pin: 0; the change names none.
- Cross-roadmap citations resolved: 2 rows above. The reverse citation agrees: AbelianSchemesAndArithmeticModuli's consumer list says §2.0 of this roadmap takes its semi-abelian families from A7.1.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: #5417 merges cleanly with this head; #3027 conflicts in this README, and the description's shared-folders paragraph states the order (as the previous review recorded), so no remark. No cited id is dropped, none of this roadmap's ids is dropped.
- Title and description: "62 sections in seventeen roadmaps" is unchanged by this head (no section added or removed since `87e22a8`); this folder gains no section and is rightly absent from the table. The sentences on this folder hold: §2.0 "identifies its semi-abelian families with the semi-abelian schemes of A7.1, which it now needs". The Layer A7 item says "semi-abelian schemes over any base (A7.1), the classification of extensions of abelian schemes by isotrivial tori (A7.2)", which agrees with A7.2 as it stands at this head, over any base scheme. The description has no summary block.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII; the semi-abelian predicate is owned by AbelianSchemesAndArithmeticModuli §A7.1 and cited here, with its base-change API and the homomorphism extension theorem owned here (§2.0); isotrivial abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A1.6a; nothing else shared.

Source independence: changed passages only; the 1 changed line adds a supplier pointer and cites no source, so 0 passages compared with 0 sources; largest share Faltings–Chai (about 42 mentions), not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–4 give the Faltings height and isogeny formula of Faltings 1983; Layer 5 the modular height on the minimal compactification of Faltings–Chai 1990; Layer 6 Bost's lower bound (Bost 1996) and finiteness via Zarhin's trick, used by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. I, Definition 2.3, Remarks 2.4 and 2.8, Proposition 2.7, pp. 8–11, the locators of §2.0: paywalled, not in the manifest (as recorded by the previous reviews; not requested again). The change leaves these locators as they are on `main`.

## Source issues

- none

## For the human reviewers

- Not tested: Faltings–Chai, the source this README mentions most (about 42 times), is paywalled and was not read; the change adds no source-derived wording, so no wording or arrangement comparison was due.
