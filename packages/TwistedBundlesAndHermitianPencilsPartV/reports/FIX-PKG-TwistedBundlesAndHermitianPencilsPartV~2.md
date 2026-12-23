# FIX-PKG-TwistedBundlesAndHermitianPencilsPartV~2: repair of the review of the package

One review, `REV-PKG-TwistedBundlesAndHermitianPencilsPartV`: one finding (F01), two small corrections
(C01, C02), two format notes (N01, N02) and one question for the author.

## F01 (P2) — applied

Layer 3, Examples, second bullet. Old: "… 9.2 with a = 0 gives a bundle of rank 3 on X_1 = X, and 11.1
asks templates with r^β = 1 model." New: the 9.2 half is kept, with why a = 0 forces j = 1 and u = 0;
the 11.1 half says the route never takes a = 0, takes r = p^a > (j + m)^t ≥ 8 and, for β = 1, gives
r models div^*V ⊗ B_u|_(C_(j,m)), u < r; for p = 2, j = m = 1, r₀ ≤ 3 that is 16 models with B_u of rank 48,
and the statement asks only for at most (j + m)^A models.

Verification. The route of 11.1 takes t = max(r₀, 3) ≥ 3 and r the least power of p exceeding h^t with
h = j + m ≥ 2, so r > 8 and a ≥ 1: a = 0 never occurs. The templates have r^β models, one per digit vector
u ∈ {0, …, r − 1}^β. The 11.1 Check ("the scale") computes r = 16 for p = 2, r₀ = 3, h = 2, which agrees
with the corrected example. The number of models z of jet templates is bounded by the limit
(TwistedBundlesAndHermitianPencilsPartIV §2.1 in its accepted design: z ≤ λ), and 11.1 takes
λ = (j + m)^A, so "at most (j + m)^A models" is what the statement asks.

I added the condition r₀ ≤ 3 to the reviewer's suggested wording: t = max(r₀, 3) equals 3 only then, and
for a larger threshold r₀ of 10.2 the count for p = 2, j = m = 1 is 2^(r₀+1), not 16.

Pattern. I searched the README for every other example or Check that fixes a value of a, r or the number
of models (`a = 0`, `model`, `r^β`, `p^0`). The other uses of a = 0 are the Checks of 1.2 (lines on the
product path with j = 1). There a = 0 is legitimate, since 1.2 quantifies over every a with j, m ≤ p^a.
The comparison under Scope and ownership ("at most (j + m)^A models") already agrees with the route.
No other occurrence needed a change.

## N01 (note) — not actionable in this package: the house form waits until TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII are in the tree, as the note itself says, and the section check refuses it until then

The note asks for `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1` "once the two roadmaps are
in the tree". Both suppliers are board packages, with no pull request and nothing on main. I tested the
signed form on a scratch copy of the README: 3.1's and 11.1's Needs lines signed, and 11.2's list of
RankTestsAndBlockApproximationPartII ids signed. `gate --sections` then reported 26 findings, all of them
`UNRESOLVED: … TwistedBundlesAndHermitianPencilsPartIV §3.1: no roadmap has that name` and the like. These
included the bare citations of the same roadmaps on other lines. The current bare form gives 0 findings.

So the bare form, with the roadmap's name before every id, stays for this package. The port writes the
house form once the two roadmaps resolve. Per the review, the bare form already keeps every id off this
roadmap's own numbering: no false edge and no cycle.

## Small corrections and notes applied

- **C02** — applied. Layer 0, Examples: "On a panel U over k, the morphisms … of a dilated family are the
  two morphisms …" → "On a dilated family over k, the morphisms [y : w] : D_μ → ℙ¹ and π : D_μ → C are
  the two morphisms …". A panel has no base curve and no π (4.1 uses 0.1 on a dilated family).
- **N02** — applied.
  - 8.1's Locator now reads "Compare.lean (Cost.Le, Cost.box)": both sit in `namespace Cost`, OAI26lib
    Compare.lean, extraction lines 60–110.
  - 3.1 and 4.1 now say that `laws` is a private lemma, reached through the instance of PushGood
    (PushProof.lean, extraction lines 22 and 56–57) and of DilateVanish (DilateProof.lean, extraction
    lines 144 and 184–185).
  - Pattern: the other Compare.lean names the README cites (lattice, lattice_round, Small, curvature_pow,
    rounded, budget, compare_jet, compare_samples) sit directly in the namespace `Endpoint`, as written.
- **C01** — no edit. It is the "two adders of one id" remark: the second to merge renumbers its addition
  and its citations. I checked every citation of SchemeAndStackFoundations §§0.32, 2.26, 2.27, 3.9, 3.10
  and 4.26 in the README. Each means this package's own unit: Frobenius through a thickening, general
  position and unit-locus covers, generation along thickenings, negative twists and kernel bundles,
  nonspecial twists, and deformation with fixed determinant. The sections the README takes from
  RankGapsOnThickCrosses's additions to SchemeAndStackFoundations are cited by layer and title only, so
  no citation means two sections.

## Question for the author (4.1, perfectness)

This is not a finding, and nothing was changed for it. The filed text (§4) states the dilation laws over
every perfect field of prime characteristic, with the algebraically closed form as the named statement.
Its route uses flatness of the Frobenius of C "over the perfect k", and the README keeps that generality.
Whether perfectness can be dropped is for the author. The question is about generality, not truth: no
statement is wrong as filed.

## Checks run

- **Elaboration.** `lake env lean packages/TwistedBundlesAndHermitianPencilsPartV/Suggested.lean`, run
  from the content repository: no output, exit 0. The file is unchanged. It declares nothing, so there
  were no signatures for the mechanical `#check` comparison. The two `TauCeti.*` imports were already
  built.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 91 roadmaps, 384 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):
  `sections: 0 finding(s) against c32a89a82c11 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
  Citations of roadmaps not on main were read at the heads of TwistedBundlesAndHermitianPencilsPartIII
  (#8113), RankGapsOnThickCrosses (#7685), RankGapsOnThickCrossesPartII (#7710),
  TwistedBundlesAndHermitianPencils (#7673), PlanarPricesInPositiveCharacteristic (#7654) and
  RankTestsAndBlockApproximation (#7661).
- **Citations** (`roadmaps resolve`): the same two leads as before.
  - `TwistedBundlesAndHermitianPencilsPartIV §1.1` (line 75).
  - `RankTestsAndBlockApproximationPartII §§4.1` (line 1050).

  Both suppliers are accepted board designs, earlier in the merge order. Their sections were read in the
  designs. Lean names found nowhere: none.
- No `gap:`, "must provide" or HTML comment in the README or the units. `additions.json`, the units,
  `design/plan.json`, `metadata.toml`, `sources.toml` and `Suggested.lean` are unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 3 example, 9.2 half | a = 0, β = 1, L_1 = O | j ≤ p^0 = 1 ⇒ j = 1; digits u < 1 ⇒ u = 0, lattice(0) = O; rank 3p^0 = 3 on X_1 = X | true | kept, reason added |
| Layer 3 example, 11.1 half (old) | β = 1, p = 2, j = m = 1, r₀ ≤ 3 | route: t = 3, h^t = 8, r = 16, r^β = 16 models; old text: 1 model | false | replaced |
| Layer 3 example, 11.1 half (new) | p = 2, j = m = 1, r₀ ≤ 3; p = 3, j = m = 1, r₀ ≤ 3; p = 2, j = 2, m = 1, r₀ ≤ 3; p = 2, r₀ = 4 | r = 16 (B_u rank 48); r = 9 > 8; r = 32 > 27; t = 4, r = 32 (not 16, hence the condition r₀ ≤ 3) | true; r > 8 and a ≥ 1 in every case | new text |
| Layer 3 example vs 11.1 Check (scale) | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | Check: r = 16; example: r = 16 | agree | none |
| Layer 3 example vs the bound | β = 1, A = (3 + 2)·max(1, N + 2) ≥ 15 | 16 models ≤ 2^15 = (j + m)^A | agree | none |
| Layer 0 example | dilated family, [y : w] : D_μ → ℙ¹, π : D_μ → C | K = H ⊗ π^*R ample on D_μ (4.1 (positive)(1)); a panel has π : X → Spec k, no curve C | the label now names the object | label changed |
| 8.1, 3.1, 4.1 Locators | the declarations at commit 25d68c0 | Cost.Le (Compare.lean line 65, namespace Cost), Cost.box (line 95); private lemma laws (PushProof.lean line 22; DilateProof.lean line 144); public instances (lines 56, 184) | as now written | names qualified |

## Beyond the filed text

Nothing new. Both changed examples were already beyond the filed text: the example of Layer 0 and the
second example of Layer 3. The Locator wording of 3.1, 4.1 and 8.1 is now more precise.

## Filed text

| filed section | where | status |
|---|---|---|
| §3 (good pushes) | 3.1 | same (only the Locator's wording changed) |
| §4 (vanishing on dilated families) | 4.1 | same (only the Locator's wording changed) |
| §8 (the regularity budget and the comparison at the marks), part (a) | 8.1 | same (only the Locator's names were qualified) |

No filed statement was changed.

## For the maintainer

- No Lean name changed. No section id changed. No other roadmap's citation of this one is affected.
- The six SchemeAndStackFoundations ids (0.32, 2.26, 2.27, 3.9, 3.10, 4.26) are also added by other open
  pull requests and board packages (C01; the overlap report lists them). Whichever merges second
  renumbers its unit and its citations.
- N01: at the port, once TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII
  resolve, the bare `TwistedBundlesAndHermitianPencilsPartIV 1.1, …` lists can be rewritten in the house
  form `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`.
