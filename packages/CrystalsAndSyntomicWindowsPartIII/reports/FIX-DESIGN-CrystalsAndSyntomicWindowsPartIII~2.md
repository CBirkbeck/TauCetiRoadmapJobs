# FIX-DESIGN-CrystalsAndSyntomicWindowsPartIII~2

Review settled: REV-DESIGN-CrystalsAndSyntomicWindowsPartIII (codex, head 704630e): one finding F01 (P1), one
small correction C01, no format notes. C01 is applied (3.6, below) and needs no section of its own; F01 has
its section.

## F01 (P1) — disputed

What changed here: the family's Needs and Dependencies ids went from signed (`AbelianDualityAndLiftingPartII §§1.1 and 1.2`) to bare, one name per id (`AbelianDualityAndLiftingPartII 1.1; AbelianDualityAndLiftingPartII 1.2`), clearing all 23 UNRESOLVED lines. The Conventions and the AbelianDualityAndLifting contract now name what that design defines. 4.4(c) points to CrystalsAndSyntomicWindows §1.6.

**Why disputed: the plan's supplier entry is right, and the rest is other roadmaps' planned work.**

- **The one planned addition is right.** This design plans one statement for a supplier: `gap:weakly-complete-cech-comparison`.
  - Its `gaps` entry in `design/plan.json` names AdicSpacesPartIV, "Layer F1: dagger geometry and overconvergent de Rham complexes", and it is the prerequisite of 1.1(c).
  - The README lists it under `### From TauCetiRoadmap.AdicSpacesPartIV` as the section the package adds at the end of Layer F1. That entry states the setting and clauses (i) and (iii), and says where the section belongs (beside §F1.8, next to §F1.17(a)).
  - The finding itself calls this entry correctly declared and a valid planned provider. No `gaps` entry needs adding or correcting.
- **Everything else F01 names is planned by a supplier.** Each is a section that a supplier's own design or filed target plans (table below), not a statement this roadmap lacks.
  - F01 asks for these sections to "resolve … at an eligible earlier head". Those suppliers' designs and packages deliver that once the designs are accepted and placed in the merge order.
  - By the design-stage rule, a design does not write another roadmap's unit. The finding also asks to keep the filed ownership.
- **The facts F01 reports are true.** None of the four family roadmaps is on content main or in an open roadmap pull request.
  - A signed citation gives "no roadmap has that name". These are the review's 23 lines, reproduced at this round's start (`sections: 23 finding(s) against dd6142826e76`).
  - Rechecked this round, with no change:
    - `ORDER.txt` lists none of the five family names, on the local board or on board origin/main.
    - Content main has no folder for any of them.
    - `open-pull-requests.md` names none of them.
    - Board origin/main still holds only the AbelianDualityAndLiftingPartII design.

**Each contract checked against the supplier as it now stands.** Board origin/main and the board's open
design pull requests were read this round.

| supplier | state on the board | cited here | found there, stating what is used? |
| --- | --- | --- | --- |
| AbelianDualityAndLiftingPartII | design accepted (board main, #48143; REV-DESIGN~2 accepted); not yet in ORDER | §1.1(a) (weak completeness, `A†` with `A†/pⁿA† = A/pⁿA` and the unique extension property, test rings, dagger-finite rings Noetherian, `C†` dagger-finite, `1 − pr` a unit, `p` regular on `A†`): clauses (a)(i)–(iii); §1.1(b) reductions; §1.1(c) homomorphisms over two bases; §1.1(d) free flat modules, PIDs among them; §1.2(b) vector extensions with coordinates; §1.2(c) normalised cocycles, splittings, universality, universal vector extensions; §3.5(e) models (prime `p`, `R` weakly complete, dagger-finite, `p` regular, `π` a reduction, `k` a principal ideal domain, `B` with a universal vector extension) | yes, all, with hypotheses that cover the uses in 1.1, 1.5, 3.3, 4.4 and 4.7 |
| AdicSpacesPartIV Layer F1, ADL II's Addition 5 | planned in that accepted plan (`addition-5-weak-completeness-relative`, Layer F1) | its clauses (a)–(c) in 3.3(c) and in the route of the Čech addition | yes: (b) Noetherian `B†` and dagger-finite `R′†` for prime `p`; (c) free flat modules over a Noetherian weakly complete ring with `p` regular and `R/pR` with free flat modules |
| AbelianDualityAndLifting | design submitted (#48149, head d70d3be), review needs_changes | §1.1(a), §1.1(g) | yes. Groups over a base are in its Conventions (commutative group objects of `Over S`, separated, of finite type), which §1.1(a) treats. "Abelian scheme" there is Tau Ceti's (not necessarily projective). The projective notion used here is its "good projective commutative group" = projective abelian scheme (§1.1(a)(a3)), and it is ADL II's "abelian scheme". §1.1(g): `Tan(G, s)` = kernel of reduction over `R[ε]`, an `R`-module through `ε ↦ aε`, natural |
| CrystalsAndSyntomicWindows | design submitted (#48147, head 133725b), review needs_changes | §1.1(e), §1.1(f)(i); §1.2(a), (d), (h)(i)–(ii), (i); §2.3(a), (e), (f), (g) | yes, every clause, with the hypotheses used (Taylor-good = smooth + retraction + domain fibres; descent with injective `ρ`; lifting along kernels in the radical of `pR`; tangent sequence, coordinates `(0, v)` for `i(εv)`, extension of a finite basis at the identity to a tangent basis, rank `d` of `Tan_s G` into a nonzero ring) |
| CrystalsAndSyntomicWindowsPartII | design submitted (#48181, head f2fd8a4); REV-DESIGN needs_changes | §1.1(c)–(e): edges, fixed points (`D∘s = 0` for `S = Spec k`), `dlog_D = G(edge_D) − G(edge_0)`, additive, natural, `x ↦ x⁻¹Dx` on `𝔾_m` | yes; this is the derivative used by 2.2(f), so 4.4(f) existence has its provider there |
| TransferToTheTorus | target only, no design on the board | its Addition (4)(ii), Jouanolou's device at SchemeAndStackFoundations §4.1 (Layer 4) | the triage of TransferToTheTorus records this addition and keeps it "as filed" because CrystalsAndSyntomicWindows Parts I and III cite it; CrystalsAndSyntomicWindows §1.2(i) cites it the same way. Not planned again here (filed ownership) |

**The bare form loses nothing.** On a scratch clone of content (main dd61428), the four supplier design
READMEs above were added as roadmaps and the content repository's own reader was run
(`gen_goals.Closure(...).stated_edges`). Bare form: 95 stated edges (6 internal, 89 external). Signed form
(the previous README): 95, the same list line for line. The six internal edges, 1.5→1.1, 3.6→3.3, 4.4→2.2,
4.4→3.3, 4.7→2.2 and 4.7→4.4, are exactly the internal citations the README writes. So the bare
`AbelianDualityAndLifting 1.1` is never read as this roadmap's own 1.1. A first bare draft lost
2.2 → CrystalsAndSyntomicWindows 2.3, because a line break fell between the name and the id (94 edges). Every
name now stands on the same line as its id. The dependency check cannot see board-only suppliers in either
form: 1068 edges before and after.

**Why no further `gaps` entry.**

- **The two additions are other roadmaps' to plan.** Adding a `gaps` entry here for either would make two adders of one statement, and what another roadmap plans is imported, never planned again.
  - ADL II's Addition 5 at AdicSpacesPartIV Layer F1 is `addition-5-weak-completeness-relative` in its accepted plan.
  - Jouanolou's device at SchemeAndStackFoundations Layer 4 is TransferToTheTorus's Addition (4)(ii). This roadmap's filed text cites it as TransferToTheTorus's.
- **Nothing on content main states Jouanolou's device.** A grep of the READMEs on content main finds it as no section. Its only mention is a remark on Jouanolou torsors in MotivesAndAlgebraicCycles, so there is nothing to cite in its place.
- **Restating is no repair either.** Restating the family's notions here would contradict the filed citations.
- **Signing follows the suppliers.** Once a family design is on content main or in a roadmap pull request, its citations here are signed again.

No file changed for this answer: `design/plan.json` and `design/README.md` are as the C01 and bare-form edits of this round left them.

## C01 — applied

3.6, zero ring: "for `K = 0` every module is `0` and the empty family serves" → "for `K = 0` … the module
equals `Kⁿ = 0`, and `b` is the family of `n` zero vectors indexed by `{1, …, n}`, a basis of it", with
§2.3(g) extending it to a tangent basis "indexed by `{1, …, n}`". Now 3.3(a) receives an index set of the
size it expects. Other places checked: the 3.3 Check (`n = 0`, empty families correct there) and the 3.6
Check ("over `K = 0` both sides hold", still true). Neither changed.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.6, zero-ring step | `K = 0`, `n = 0, 1, 2`; `K = 𝔽_p`, `n = 1` | over the zero ring `0ⁿ = 0` for all `n`; `n` zero vectors span `0` and are independent (`1 = 0`), so `{1,…,n}` and `∅` both index bases, but only `{1,…,n}` has the `n` elements 3.3(a) consumes; over `𝔽_p`, `Tan = 𝔽_p` with a basis of 1 element = `n` | true in both cases; the iff unchanged | C01 |
| Conventions, abelian scheme | `A = Spec K` (closed in `Spec K × ℙ⁰`); an elliptic curve over a field; a non-projective abelian scheme over a non-normal base | first two: smooth, projective, geometrically connected fibres; the third is a Tau Ceti `AbelianScheme` (ADL I) but not projective, so it is not an abelian scheme here, as ADL II's convention also says | the 1.1(a) route (ample line bundle, `X` closed in `Spec R × ℙ^ι`) needs projectivity, now stated as the suppliers' notion | wording |
| ADL contract, `Tan_s G` | `𝔾_m` over `R` | `Tan = {1 + bε}`, `a·(1 + bε) = 1 + abε` (through `ε ↦ aε`), so `Tan ≅ R`, not twisted by `a⁻¹` | agrees with ADL I §1.1(g) and with the jet Check of the Conventions (`jet(v) = 1 + vε`) | wording |
| 4.4(c), pointer to CSW I §1.6 | `A = R[X]`, `C = ℤ·1`, `d = d/dX`; `p = 0` | `d(C) = 0 ⊆ C`; at `p = 0`, `(R[X])† = R[X]` and the extension is `d` itself; for `z = X²`, `δ(X²) = 2X` on both routes | the cited statement covers the use; the inline route is kept | pointer |
| bare citations | clone with the four supplier designs | 95 = 95 edges; internal 6 = 6 | no edge lost or invented | form |

## Checks

Dependency check (`gate --candidate … --order board/merge-order/ORDER.txt`):

```text
candidate: CrystalsAndSyntomicWindowsPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Before the edits: the same placement, 1068 edges, 0 problems.

Section check (`gate --sections`):

```text
sections: 0 finding(s) against dd6142826e76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edits: 23 findings, all `UNRESOLVED: … no roadmap has that name` for the four family names. The
gate's process-residue and private-path scans of the README return nothing. No `Suggested.lean` belongs to
this design lane, so nothing was elaborated.

`design/plan.json`: the AbelianDualityAndLifting supplier's `what` follows the contract's new wording. No
target, gap or prerequisite changed. The file round-trips with `json.dumps(indent=1, ensure_ascii=False)`
and a final newline.

## For the maintainer

- **A sibling cites an id this roadmap does not have.** The CrystalsAndSyntomicWindowsPartV design, on its board design branch, cites `CrystalsAndSyntomicWindowsPartIII 1.3`
  and `1.3 (d)` (tangent maps of lifts). Here that is 3.3(d). The triage suggested 1.1/1.2/1.3/2.4, and this
  design chose 1.1/2.2/3.3/4.4 under the triage's "minor ids stay" rule. Part V's next round should cite 3.3.
- AbelianDualityAndLiftingPartII is accepted but not yet in ORDER. The other three family designs are under
  review, and TransferToTheTorus has none. Once a supplier is on content main or in a roadmap pull request,
  its bare ids here can be signed again (the edge test above shows identical edges).
- CrystalsAndSyntomicWindows §1.6 (derivations of weak completions) is cited in 4.4(c) prose. If that design
  renumbers it, the pointer follows.
- No name that other roadmaps cite changed: no section id, Lean name or heading here was touched.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (weak universality, (a)–(g), and its Needs) | 1.1, its Needs and the Layer 1 Dependencies | same; the family citations are written bare (`AbelianDualityAndLiftingPartII 1.1`, `CrystalsAndSyntomicWindows 1.2`), the same roadmaps and sections as filed (`AbelianDualityAndLiftingPartII §1(a), §2(b), (c)`, `Part I §2(d), (h), (i)`) under the family numbering |
| §2 (gluing, points near zero, (a)–(f)) | 2.2, its Needs and the Layer 2 Dependencies | same; citation form only |
| §3 (coordinates, (a)–(d)) | 3.3, its Needs and the Layer 3 Dependencies | same; citation form only (3.6, beyond the filed text, takes C01) |
| §4 (the weak logarithm, (a)–(g)) | 4.4, its Needs and the Layer 4 Dependencies | same; citation form only, plus a prose pointer in the route of 4.4(c) |

## Beyond the filed text

No new target, layer, supplier or gap. Added: a prose pointer from 4.4(c) to CrystalsAndSyntomicWindows §1.6.
The Conventions and the AbelianDualityAndLifting contract now say which notion of that design ("good
projective commutative group", the projective abelian schemes) is this roadmap's "abelian scheme".

## Doubts about the filed text

None.
