# Review of ArakelovGeometryAndAbelianHeights (pull request #6292 at 87e22a8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `711d69a`, and a check of the pull request's title and description against this head. The change identifies the semi-abelian families of §2.0 with the semi-abelian schemes of AbelianSchemesAndArithmeticModuli §A7.1, a section this pull request adds; the two predicates agree on every instance tried, and §2.0 keeps its statement, its targets and its Checks. The previous review's small correction is repaired. There is no finding; one small correction (Layer 2's Dependencies still stops at A6) and two format notes carried on untouched text, none blocking. One point is left for the human reviewers: the source cited most is paywalled and was not read.

## C01 — Layer 2's Dependencies names AbelianSchemesAndArithmeticModuli A1–A6, while §2.0 now needs §A7.1

The `*Needs:*` line of §2.0 (line 578) and the supplier contracts (line 1855) now name §A7.1, but the Dependencies paragraph that closes Layer 2 still reads "AbelianSchemesAndArithmeticModuli A1–A6", so a reader who plans the layer from that paragraph does not see the new Layer A7. Writing "A1–A6 and §A7.1" there would agree with the other two places.

## N01 — Untouched text: README.md, §5.3, line 1379: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

One notation for the Hodge line would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the reason §5.8 fails to apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles the point is that no power of the line is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a fourth power `k⁴`. The conclusion stands.

## Previous findings

The previous review (at `711d69a`) had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: the description's Bookkeeping item now says that §5.0b and the tensor-product bullet of the contracts name `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`, and that the name on `main` is not declared at the pins.
- N01 — not repaired: untouched text, line 1379 unchanged. Carried as N01.
- N02 — not repaired: untouched text, line 1597 unchanged. Carried as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.0: a semi-abelian family is a semi-abelian scheme of §A7.1 | `𝔾_a` over a field | §2.0: unipotent fibre, fails; §A7.1: maximal torus trivial, not abelian, excluded | agree |
| same | zero group over `S`; abelian scheme; constant `𝔾_m` | toric rank 0, 0, 1 in both; §A7.1(1) gives the same ranks | agree |
| same | `(ℤ/2) × E` | §A7.1: disconnected fibre, excluded; §2.0: the fibre condition is stated for connected groups, and its rank-zero locus claim would fail otherwise | agree |
| same | Tate elliptic identity model; `y² = x³ + x² + t` over `ℚ[t, 1/(4+27t)]` | `Δ = −16t(4+27t)`; toric rank 0 off `t = 0`, 1 at `t = 0`; both predicates hold, no global extension | agree |
| §2.0: the toric-rank-zero locus is where `G` is an abelian scheme | §A7.1(2) with locally constant rank 0 | `T = 0`, `G/T = G` an abelian scheme | consistent with the supplier |
| standing hypotheses of the two predicates | §2.0 line 567 against §A7.1 | both: commutative, smooth, separated, finite presentation, fibrewise on geometric fibres | same class of `G` |
| `Suggested.lean` | elaboration at the pins | exit 0, no output; unchanged since the merge base | holds |

The rows of the previous reviews for untouched statements stand as in the previous review, of `711d69a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 | AbelianSchemesAndArithmeticModuli §A7.1 | yes, at this head (heading "A7.1 Semi-abelian schemes") | yes: the fibrewise predicate on a smooth separated finitely presented commutative group, toric rank, no global torus | added by this pull request |
| §2.0 | AbelianSchemesAndArithmeticModuli §A1.1 | yes | yes | unchanged citation |
| §2.0 | NeronModelsAndSemistableAbelianVarieties §3.1 | yes, at this head ("The semistable reduction predicate") | yes: semi-abelian variety over a field as torus with abelian quotient | the pull request's edits to that folder do not touch §3.1 or §3.3 |
| §2.0 | NeronModelsAndSemistableAbelianVarieties §3.3 | yes ("Semistable identity models and finite base change") | yes | unchanged citation |
| §2.0 | SchemeAndStackFoundations §§0.6, 3.8 | yes, on main | yes | unchanged citation; folder untouched |
| Supplier contracts, "From abelian schemes and Néron models" | AbelianSchemesAndArithmeticModuli §A7.1 | yes, same section | yes | the added sentence |

- Change since `711d69a`: `README.md` only, +3 −3 (lines 567, 578, 1855); against the merge base +7 −7; no heading, layer, item or Lean declaration removed, added or renamed (6 layers at the merge base, 6 at the head). §2.0 keeps its id, its targets and its four Checks.
- Source locators checked against a text: 0. The change adds none; none of the 15 seeded targets lies in a changed passage; §2.0's locators (Faltings–Chai I) are unchanged and unreadable (below).
- Library declarations opened at the pin: 0 named by the change; a search of the pinned Tau Ceti for a semi-abelian predicate found none, so §A7.1 is not a restatement of the library.
- Cross-roadmap citations resolved: 6 rows above. The reverse citations agree: AbelianSchemesAndArithmeticModuli's consumer list says §2.0 takes its semi-abelian families from A7.1, and ShimuraCompactifications §6.1 takes A7.1 and names §2.0 for the same predicate, so the Scope sentence of this README on ShimuraCompactifications still holds.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line (§A7.1 needs only A0.1 and GroupSchemesOverABase §2.1). `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: #5417 merges cleanly with this head; #3027 conflicts in this README. The description's shared-folders paragraph lists this folder as also changed by #3027 and #5417 and says that whichever merges second is rebased onto the first, so the order is stated; no remark. No cited id is dropped, none of this roadmap's ids is dropped.
- Title and description: "62 sections in seventeen roadmaps" matches the table (17 rows, 62 sections); this folder gains no section and is rightly absent from it. The sentences on this folder hold at this head: §2.0 "identifies its semi-abelian families with the semi-abelian schemes of A7.1, which it now needs"; §5.0b takes "isotrivial" from A1.6a; the Bookkeeping item names the corrected instance. The description has no summary block.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII; the semi-abelian predicate is owned by AbelianSchemesAndArithmeticModuli §A7.1 and cited here, with its base-change API and the homomorphism extension theorem owned here (§2.0); isotrivial abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A1.6a; nothing else shared.

Source independence: changed passages only; the 3 changed lines add supplier pointers and cite no source, so 0 passages compared with 0 sources; largest share Faltings–Chai (about 42 mentions), not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–4 give the Faltings height and isogeny formula of Faltings 1983; Layer 5 the modular height on the minimal compactification of Faltings–Chai 1990; Layer 6 Bost's lower bound (Bost 1996) and finiteness via Zarhin's trick, used by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. I, Definition 2.3, Remarks 2.4 and 2.8, Proposition 2.7, pp. 8–11, the locators of §2.0: paywalled, not in the manifest (as recorded by the previous reviews; not requested again). The change leaves these locators as they are on `main`.

## Source issues

- none

## For the human reviewers

- Not tested: Faltings–Chai, the source this README mentions most (about 42 times), is paywalled and was not read; the change adds no source-derived wording, so no wording or arrangement comparison was due.
