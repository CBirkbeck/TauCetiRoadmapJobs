# FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartV~2

Repair of the review REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV (design head ae72c67). Files edited:
`packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md` and `design/plan.json`. `sources.toml`
is unchanged: no new work is cited. The four findings are settled as follows: one applied as asked, one
applied with a pattern repair, one disputed, and one not actionable here. Both small corrections are
applied, and the format note is applied differently.

## F01 (P1) — not actionable in this package: Part IV's design is under review on its own board pull request, and its acceptance and merge-order placement are decided there

Part IV's design exists. The review read the board checkout of this branch, where `packages/TwistedBundlesAndHermitianPencilsPartIV/` holds only the triage. The design itself is on the board branch `chris-x64/DESIGN-TwistedBundlesAndHermitianPencilsPartIV`, commit f0e50d0. That commit has `design/README.md`, `plan.json` and a design report, and its review (board commit 2d71e558) returned needs_changes.

At that head the README defines every Part IV section Part V cites, under these ids:
§0.3 (pair classes, line 251), §0.4 (line 286), §0.7 (line 398), §1.1 (line 447), §1.2 (line 493),
§2.1 (line 518), §2.2 (line 540), §2.3 (line 557), §2.4 (line 589), §3.1 (line 622), §3.2 (line 659) and
§12.1 (line 1549).

Its Conventions (vii) freezes the ids by the letter rule (§2(d) → 2.4, §12(a) → 12.1). This is the numbering Part V uses. The review asks, first, to complete Part IV's design and place it before Part V, and second not to duplicate it here. The first belongs to Part IV's own design round and the intake; no edit of this package can do it. The 22 UNRESOLVED lines of the section check all read `no roadmap has that name`. They clear with no edit here once Part IV is accepted and has a content pull request.

I resolved every Part V citation of Part IV against that head (table under "Citations of the changed
sections" below). That pass changed two things:

- 12.1 is stated over every field of characteristic p, yet its route cited Part IV §0.4, which needs an algebraically closed field. The general step is Part IV §0.7: noetherian integral X with regular local rings, the order invertible. The route, Needs, Dependencies, Scope and contracts now cite §0.7, with §0.4 kept as the specified form and the filed citation. The contract line for §0.4 had described §0.7's content; it is corrected.
- In 11.2(b), "along z" now reads "along z pulled back to U.X", as in Part IV §12.1.

Nothing of Part IV's was restated in Part V.

## F02 (P2) — disputed

The six statements are in the form this lane may write at the design stage. This lane may edit only `design/README.md`, `design/plan.json` and `sources.toml`, so `additions.json` and `additions/<slug>.md` cannot be created here. The design's plan.json carries the six `gaps` entries (frobenius-through-a-thickening, general-position-and-unit-locus-covers, generation-along-thickenings, negative-twists-and-kernel-bundles-on-curves, simultaneously-nonspecial-twists, deformation-with-fixed-determinant). Each names supplier SchemeAndStackFoundations and its layer, and holds the full unit text with route, Needs and Checks. The README states each unit under Exact supplier contracts. The brief of this job lists exactly these six as "the statements the design planned for suppliers"; the package lane turns them into units.

Exact ids cannot sit on *Needs:* lines at this stage. The section check reads the supplier on main with no unit applied: a scratch copy citing SchemeAndStackFoundations §§0.32 and 0.34 on a *Needs:* line gave `UNRESOLVED … not in the README`.

The ids are also not yet stable. On main the next free ids are SchemeAndStackFoundations §0.32 (Layer 0), §§2.26–2.27 (Layer 2), §§3.9–3.10 (Layer 3) and §4.26 (Layer 4). Open roadmap pull requests already claim several of them: RankGapsOnThickCrosses adds §§0.32–0.34 and 2.26–2.29, TwistedBundlesAndHermitianPencils adds §2.26, and ResolutionInPositiveCharacteristic adds §4.26. The unit ids are fixed at the package stage against main, and at the port.

The statements themselves are not in question (the review says so). No edit was made for this finding.

## F03 (P2) — applied

4.1 (negative), route: "(mp^q − 1)·deg Δ + p^q·deg A < p^q·(m·deg Δ + deg A) ≤ −p^q" → "… ≤ … ≤ −p^q", with the reason: the two sides differ by deg Δ ≥ 0, and m·deg Δ + deg A ≤ −1. On the review's instance (Δ = O, m = 1, p = 2, q = 1, deg A = −1) the chain is −2 ≤ −2 ≤ −2.

Pattern: I checked the other inequalities of 4.1. (positive) has sp^q − a > (s − m)p^q with a ≤ mp^q − 1, which is strict and correct. The Check on the hypothesis deg A < −m·deg Δ is unchanged, since that hypothesis is strict in the filed text. The filed route itself has only "p^q·(m·deg Δ + deg A) ≤ −p^q". The strict step was the design's addition.

## F04 (P2) — applied

1.2: "j, m ≥ 1" → "j ≥ 1 and m, a ∈ ℕ". For m = 0, C_(j,0) is empty and div is the empty morphism. (iv) is split: the jet clauses hold for every return, the κ and mark clauses need m ≥ 1. A Check for (1, 0, 0) is added. 8.1: "N ≥ 1" → "N ∈ ℕ", with a Check for N = 0. Conventions (iv) now defines κ for m ≥ 1.

Pattern. I compared every filed parameter range with the design's:

- **8.2.** Filed §8(b) says "for every n", and OAI26lib `Compare.lean`, `budget`, quantifies over every n. 8.2 is now "n ∈ ℕ". The route adds that for n = 0 or p | n no q ≥ 1 has p^q ≡ 1 mod n, and there is a Check.
- **Layer 2 standing sentence.** It now gives "n ≥ 1, p ∤ n" for 6.1–6.3 and 7.3 only.
- **8.4.** Filed §8(d) says "all n", and so does `compare_samples`. Part IV's design §2.3 defines sampling only for n ≥ 1 prime to p. So 8.4 keeps that range and adds a sentence: the other n are vacuous.
- **1.1(i).** It now says that m = 0 is trivial, because SchemeAndStackFoundations §0.34(b) is stated for m ≥ 1.

No other range differs.

## Small corrections and format notes

- **C01, applied.** 8.3 Status: "the formal form being for every field" → compare_jet is stated over an algebraically closed field of any characteristic (OAI26lib `Compare.lean`, `[IsAlgClosed k]` at OAI26lib line 244 of that file's extraction), while its lemmas hit_generated and hit_copies (`Jet.lean`, `[Infinite k]`, extraction line 129) need only an infinite field.
- **C02, applied.** 0.1(a) route now fixes the length ℓ (beyond the quasi-coherent cohomological dimension of Y) first, then takes the resolution of that length, whose interval I_ℓ depends on (X, L), b and ℓ. This matches AlgebraicModuliForArithmeticGeometry §1.8, as RankGapsOnThickCrosses adds it ("constants depending on (X, L) and ℓ only"), and OAI26lib `RegularPull.lean`, `regular_pull_fixed` (`regular_resolution (QC.dimBound Y)`, extraction line 31). C still depends only on (X, L), (Y, K), f and b. The AlgebraicModuliForArithmeticGeometry contract line now says "regular resolutions of every length, whose constants depend on the length".
- **N01, applied differently.** The numbered ids go into Exact supplier contracts, each with "which RankGapsOnThickCrosses adds": AlgebraicModuliForArithmeticGeometry §1.8 and SchemeAndStackFoundations §§0.32, 0.34, 2.26, 2.28 and 2.29, all checked at that pull request's head. On *Needs:* lines the layer-and-title form stays, because those ids are not on main and the section check reports them UNRESOLVED (test above). RankGapsOnThickCrosses is at merge-order line 169, before TwistedBundlesAndHermitianPencils at 307, whose own SchemeAndStackFoundations §2.26 will be renumbered. So RankGapsOnThickCrosses keeps §§2.26–2.29.

## Checks

Dependency check (`gate --candidate … --only TwistedBundlesAndHermitianPencilsPartV`):

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 273 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name TwistedBundlesAndHermitianPencilsPartV`): 22 findings. All are `TwistedBundlesAndHermitianPencilsPartIV §x.y: no roadmap has that name`, Part IV being a board design only (F01):

```
README.md:380: TwistedBundlesAndHermitianPencilsPartIV §1.1, §1.2, §3.1   (3.1)
README.md:456: TwistedBundlesAndHermitianPencilsPartIV §3.2               (4.1)
README.md:642: TwistedBundlesAndHermitianPencilsPartIV §2.2               (7.3)
README.md:768: TwistedBundlesAndHermitianPencilsPartIV §2.1, §2.2, §2.3   (8.4)
README.md:969: TwistedBundlesAndHermitianPencilsPartIV §1.1, §2.1         (10.3)
README.md:1009: TwistedBundlesAndHermitianPencilsPartIV §2.4              (11.1)
README.md:1048: TwistedBundlesAndHermitianPencilsPartIV §12.1, §2.4, §3.1, §3.2   (11.2)
README.md:1104: TwistedBundlesAndHermitianPencilsPartIV §0.3              (12.1)
README.md:1105: TwistedBundlesAndHermitianPencilsPartIV §0.4, §0.7        (12.1)
README.md:1144: TwistedBundlesAndHermitianPencilsPartIV §0.3, §12.1       (12.2)
README.md:1178: TwistedBundlesAndHermitianPencilsPartIV §12.1             (12.3)
README.md:1209: TwistedBundlesAndHermitianPencilsPartIV §12.1             (12.4)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrossesPartII (#7710 at 8de18a3); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 22 finding(s) against 3bedd1cdedb6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The lines are grouped by README line; each id is one finding in the tool's output.) The count was 21 at
the reviewed head; the added finding is the corrected citation of Part IV §0.7 in 12.1. There is no CYCLE,
HELD, NO-NEEDS or UNSECTIONED line, and no UNRESOLVED line for any other roadmap. RankGapsOnThickCrossesPartII
is now read at 8de18a3 (the review read d83d5bb); none of its cited sections (§§8.3, 14.3, 15.1–15.3) is
reported.

`roadmaps resolve` on the edited README: one lead, `TwistedBundlesAndHermitianPencilsPartIV §1.1` (the same
board-only supplier); the new prose ids SchemeAndStackFoundations §§0.32, 0.34, 2.26, 2.28, 2.29 and
AlgebraicModuliForArithmeticGeometry §1.8 are found at the open heads. No Lean name is unfound.

Suggested.lean: none at the design stage, so no elaboration, `#check @name` binder comparison or import
check was run. Gate failures listed in the brief: none.

Ownership against open pull requests: this round states no new construction. The only new supplier citation is
Part IV §0.7, a section of the planned owner.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2, m = 0 | product path, j = 1, m = 0, a = 0 | C_(1,0) = V(x⁰) = ∅; ι_R∘id_X = ι_R = (X_1 ⊂ 𝒳)∘F_0; both sides of the div equation are ∅ → X | return exists, unique | definition and (iii) for m ∈ ℕ |
| 1.2(v), m = 0 | j = 1, m = 0, a = 0, q = 1, p = 2 | (jet Frobenius X_2 → X_1, ∅ → D) satisfies ι_R∘jetFrob = (X_2 ⊂ 𝒳)∘F_1 by naturality; mp^q = 0 | holds | none beyond m ∈ ℕ |
| 1.2(iv) κ clauses | m = 0 | κ : D → C_(j,0) = ∅ does not exist (D ≠ ∅) | need m ≥ 1 | split (iv) |
| 1.2(iii) | j = 2, m = 0, a = 1, p = 2 | 2 ≤ 2, 0 ≤ 2; ρ of 1.1(ii) exists | exists | none |
| 8.1, N = 0 | β = 0; β = 1 | β = 0: lattice(∅) = O, M ⊗ O = M regular at a + 0, cost 0 = 0·c; β = 1: no v with v_1 < 0 | holds (vacuous for β ≥ 1) | N ∈ ℕ, Check |
| 8.1, N = 2 | ℙ¹, H = L_1 = O(1), v = 1 | cost of O(−1) is exactly 1; c_1 = max(0, a_1 + t₀) with a_1 = 0 and t₀ ≥ 1 (O(−1) ⊗ O regular at 0 = 0 + (−1) + t₀) | 1 ≤ 2·c | none |
| 8.2, n = 0 | p = 2 | p^q ≡ 1 mod 0 ⇔ 2^q = 1 ⇔ q = 0; threshold 1 | vacuous | n ∈ ℕ, Check |
| 8.2, p ∣ n | p = 2, n = 4 | 2^1 ≡ 2, 2^q ≡ 0 mod 4 for q ≥ 2 | vacuous | route sentence |
| 8.2, n = 3 | p = 2, q = 2 | 4 = 3·1 + 1, t = 1; (c + 1)(nt + 1) − (d + tnc) = c + 4 − d | existing route | none |
| 8.4 note | n = 0; p = 3, n = 6 | 3^q ≡ 1 mod 6 impossible for q ≥ 1 (3^q ≡ 3 mod 6) | other n vacuous | sentence |
| 4.1 (negative) route | Δ = O, m = 1, p = 2, q = 1, deg A = −1 | (2 − 1)·0 + 2·(−1) = −2; 2·(0 − 1) = −2; −p^q = −2 | −2 ≤ −2 ≤ −2 | `<` → `≤` |
| 4.1 (negative) route | deg Δ = 1, m = 1, deg A = −2, p = 2, q = 1 | 1·1 − 4 = −3; 2·(1 − 2) = −2; −2 | −3 ≤ −2 ≤ −2 | none |
| 4.1 (negative) route | deg Δ = 1, m = 2, deg A = −3, p = 3, q = 1 | 5·1 − 9 = −4; 3·(2 − 3) = −3; −3 | −4 ≤ −3 ≤ −3 | none |
| 0.1(a) route | ℙ¹, L = K = O(1), f = F_1, p = 2, b = 0, M = O(−1) | cd(ℙ¹) = 1, ℓ = 2; f^*O(−c) = O(−2c), regular at 2c − 1; f^*M = O(−2), least regularity 1 = 2¹ − 1 ≤ C = max(2c − 1) for c ∈ I_ℓ, c ≥ 1 | C depends on f, as the Check says | route order |
| 0.1(a) route | f = id, L = K | route gives C = max_c b_c ≥ b; the constant b also serves (f^*M = M) | Check "C = b" still true | none |
| 12.1 citation | board over 𝔽_p (not algebraically closed), N prime to p | X smooth integral ⇒ noetherian, regular local rings; N invertible; Part IV §0.7 applies, §0.4 (k algebraically closed) does not | §0.7 needed | cite §0.7 |
| 12.1, N = 1 | any board | H²(X, D; ℤ/1) = 0, exp_ζ(0) = 0 | 0 = 0 | none |
| 11.2(b) wording | z of order n on Spec k | pull-back of z to U.X is a root datum of order n on U.X; Part IV §12.1 has the same words | consistent | "pulled back to U.X" |
| 8.3 status | OAI26lib | compare_jet: `[IsAlgClosed k]`; hit_generated, hit_copies: `[Infinite k]` | attribution | C01 |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8, added by RankGapsOnThickCrosses (open head), line 881 | yes: regular resolutions of every length, constants depending on (X, L) and the length | C02 |
| 0.1 | SchemeAndStackFoundations §2.6 | main | yes (Serre vanishing) | unchanged |
| 1.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.34 at the RankGapsOnThickCrosses head | yes; (b) for m ≥ 1, m = 0 trivial | note added |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design | yes (paths, jets) | unchanged |
| 4.1 | SchemeAndStackFoundations Layer 3 (its section on negative twists and kernel bundles on curves) | planned unit (plan.json gap) | yes, (a) for deg N ≤ c | F02 |
| 8.2 | RankGapsOnThickCrosses §2.3 | open head | yes (neutrality, V(A)) | unchanged |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §2.3 | board design f0e50d0, line 557 | yes for n ≥ 1 prime to p and g with g|_D = 1 | see maintainer notes |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §0.3 | board design, line 251 | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | board design, line 1549 | yes, U.X smooth, as 11.2(b) states | see maintainer notes |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §0.3 | board design, line 251 | yes: powers, π, the class 0 | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §0.4 | board design, line 286 | yes for k algebraically closed (the specified form) | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §0.7 | board design, line 398 | yes: noetherian integral, regular local rings, n invertible | new |
| 12.1 | TwistedBundlesAndHermitianPencils §3.1 | open head of TwistedBundlesAndHermitianPencils | yes: η^* injective on H²(X, 𝔾_m) for noetherian integral X with regular local rings | |

## For the maintainer

- **Part IV must be accepted first.** This design's acceptance is held behind Part IV's design. When Part IV is accepted with a content pull request, the 22 UNRESOLVED lines should clear with no edit here. Rerun the section check then.
- **Part IV's open review may change two contracts used here.**
  - Its F11 asks Part IV to restore the filed sampling definition for every g. Part IV's design 2.3 has the standing hypotheses g|_D = 1 and n ≥ 1 prime to p. Part V's 8.4 concludes "K samples curv T at n" without assuming (curv T)|_D = 1; its route gets the needed neutrality from matching. If Part IV keeps the restriction, 8.4 will need that hypothesis; if Part IV restores the filed definition, 8.4 can be stated for every n.
  - Its F02 may make compression cover non-smooth panels. Part V's 11.2(b) and 12.2 use the smooth form and stay true either way.
- **Part V cites Part III without a § sign** ("TwistedBundlesAndHermitianPencilsPartIII 20.1"), so the section check does not read those edges. I left this unchanged, since no finding raised it. It becomes a P2 once Part III has an open content pull request, and the repair then is to restore "§".
- **No name changed.** Every section id other roadmaps might cite is unchanged.

## Beyond the filed text

- 1.2: the explicit split of (iv) into clauses for every m and clauses for m ≥ 1, and a Check for m = 0.
- 8.1, 8.2: Checks for N = 0 and n = 0 (or p ∣ n).
- 8.4: a sentence recording the filed range of n and why the other n are vacuous.
- 12.1: citation of TwistedBundlesAndHermitianPencilsPartIV §0.7 for the general-field step.
- Contracts: numbered ids of the supplier sections that RankGapsOnThickCrosses adds.

## Doubts about the filed text

None new. The filed §8(d) quantifies over every n, while Part IV's design defines sampling only for n ≥ 1 prime to p. This is recorded in 8.4 and above; the filed statement holds vacuously for the other n under the filed Part IV definition (Part IV filed §2(c)).

## Filed text

| filed section | where | status |
|---|---|---|
| §1(b) | 1.2 | same (was reworded): the definition and (iii) are again for m ∈ ℕ as filed; (iv) with j, m ≥ 1 as filed, its jet clauses stated for every m |
| §1(a) | 1.1(i) | same; m = 0 noted as trivial |
| §4 | 4.1 | same statement; the design's added step in the route corrected (F03), the filed route's bound kept |
| §8(a) | 8.1 | same (was reworded): "for every N" restored as N ∈ ℕ |
| §8(b) | 8.2 | same (was reworded): "for every n" restored as n ∈ ℕ |
| §8(c) | 8.3 | same; status attribution corrected (C01), not a filed statement |
| §8(d) | 8.4 | reworded: "all n" carried as n ≥ 1 prime to p, the domain of TwistedBundlesAndHermitianPencilsPartIV §2.3 at its board head, the other n vacuous (sentence in 8.4) |
| §12(a) | 12.1 | same; "Part I §6(c)–(d)" follows the text to TwistedBundlesAndHermitianPencilsPartIV §§0.3–0.4, with §0.7 added for the general-field form |
