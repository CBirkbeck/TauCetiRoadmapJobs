# FIX-RT-ObstructionToMixingPartII~1

Two red-team passes reviewed head 2be6069: RT-ObstructionToMixingPartII~1a and RT-ObstructionToMixingPartII~1b. Both are accepted, and neither raises a finding (no R or F ids). Between them they raise three small corrections (a/C01, a/C02, b/C01) and five format notes (a/N01, a/N02, b/N01, b/N02, b/N03). a/N02 and b/N02 overlap.

I checked every item against the cited sources and found each one right. All are applied. The sections below record what changed, although only a disputed correction would need one. Neither review's "For the human reviewers" section raises a finding, and nothing was changed because of them.

## RT-ObstructionToMixingPartII~1a/C01 (small correction) — applied

Old → new, in Conventions, "Logarithmic comparison", last sentence:
- old: "ObstructionToMixing §0.28 states the same two notions with the same calculus, …"
- new: "ObstructionToMixing §0.28 states environments with the same six clauses of validity and the same two notions with the same calculus, so that e(p) is an environment of SimultaneousArithmeticRealization §1.1(a), the one to which Fits is applied in 2.10(c), and e(p) and the results … are read with these notions."

Verified as follows.
- ObstructionToMixing §0.28(a), at head b5de37a, defines validity as: 1000 ≤ d, s > 0, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0, ε·M^10 ≤ 1.
- SimultaneousArithmeticRealization §1.1(a), in its design at 0a2018a, has the same six clauses, plus δ = ε·s^20.
- ObstructionToMixing §1.1 defines e(p) as "the environment (0.28(a))".

## RT-ObstructionToMixingPartII~1a/C02 (small correction) — applied

Old → new, in 4.21:
- (a): "ν(s) is an atlas size." → "ν(s) is an atlas size; more generally, ν(u) is an atlas size for every board u, ν(t) among them."
- Route (a): it now bounds ν(u) for every board, because P, B ∈ [3/2, 5/2] for every shape (ObstructionToMixing §1.3(c)).
- Route (c): the two retentions are now said to be at the grid sizes ν(s) for keepX and ν(t) for keepZ, both fine by (a).

The filed clause, at the source board, stays first.

Verified as follows.
- ObstructionToMixing §4.19(a), at b5de37a, holds "for fine n" (n ≥ s^(−450)). ret_z(σ) is a flag on the board t, so its grid size is ν(t).
- The library's `atlas` (OAI26lib Geo/Balance.lean, read in openai/math at commit 25d68c0) takes an arbitrary `s : Board p`, and the library applies it as `atlas f.s` and as `atlas f.t`.

## RT-ObstructionToMixingPartII~1b/C01 (small correction) — applied, with the pattern repaired in 4.20 and 4.21

Old → new: `ObstructionToMixing §1.1` is added to the needs lines and the Dependencies sentences of 3.11, 3.13 and 4.19. Each route now cites the bound it uses at the step that uses it:
- 3.11(a): M ≥ zmin^100000, which gives κ·zmin ≥ 8/M.
- 3.13(a): zmin ≥ s^(−100000).
- 4.19: N ≥ 2^40, and s^400 = exp(−400·N^40).

Verified. A valid environment alone gives only zmin ≥ s^(−1000) and M ≥ zmin, and these are short of all three steps:
- 3.11 needs 8·zmin^100·s^(−500) ≤ M;
- 3.13 needs zmin ≥ 2·(5/2)^8·s^(−21000) ≈ 3052·s^(−21000);
- 4.19 needs N ≥ 2·10^7.

Pattern. A scan of every route of Layers 3–4 found two more sections whose numerical steps use the stage's constants with no needs item for them:
- 4.20(c): 2·s^450 + A^(−38) ≤ A^(−35). This is false at n = 1, where A = 1 and the right side minus A^(−38) is 0.
- 4.21(a) and (c): s^50 ≤ 3/5, (5/3)·s^(−500) + 1 ≤ s^(−10000), and 2·s^450 + s^500 + 2·s^300 ≤ s^10.

Both sections get the same item, and each of those steps now names its reason with a power s^k, as the Letters convention asks. The contract "From TauCetiRoadmap.ObstructionToMixing, §1.1" now lists 3.11–3.13, 4.16 and 4.19–4.21 as users.

## RT-ObstructionToMixingPartII~1a/N01 (format note) — applied

Old → new: 1.5 gains a sentence after (e): "The last two clauses of (a) do not use R: for a valid e they hold for every real z ≥ 0 (z > 0 for the last), with no frame given; a good frame at z has z ≥ s^10·zmin > 0." The Check "Level zero" gains a sentence saying that its case belongs to that frame-free form.

The filed (a) is unchanged. The library's `dens` and `radius_pos` (OAI26lib Housing/Frame.lean) take only the valid environment and `0 ≤ z` (resp. `0 < z`), with no `Frame.Good` hypothesis.

## RT-ObstructionToMixingPartII~1a/N02, RT-ObstructionToMixingPartII~1b/N02 (format note) — applied

Old → new: in the Conventions list of ObstructionToMixing's notions, "… Good, media, Lanes, cylinders, passes and freq" becomes "… Good, bypass, media with their maps read, On, Lanes, cylinders, pool(s, i), passes and freq".

Verified at b5de37a: read, On and pool(s, i) are defined in §5.26, and bypass in §3.14. The list's citation "§§… 3.13–3.18, … 5.26 …" already covers both sections.

## RT-ObstructionToMixingPartII~1b/N01 (format note) — applied

Old → new, in the module docstring of `Suggested.lean`:
- old: "This file states the roadmap's headline theorems … together with the few definitions they need. The headline theorems are these, and none of them is statable at the pins:"
- new: "This file is where the roadmap's headline theorems are stated … ; none of them is statable at the pins, for the reasons below, so the file declares nothing. The headline theorems are these:"

## RT-ObstructionToMixingPartII~1b/N03 (format note) — applied

Old → new, in Conventions, "Junk values":
- old: "division by zero gives 0, so dens(0) = 0 and radius(0) = 0 in 1.5"
- new: "division by zero gives 0, so dens(0) = κ/0 = 0 in 1.5 (radius(0) = 0 is an ordinary product)"

The Check "Level zero" of 1.5 already separated the two values correctly and is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: e(p) is an environment of SimultaneousArithmeticRealization §1.1(a) | clause by clause | ObstructionToMixing §0.28(a): 1000 ≤ d, s > 0, d²s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0, εM^10 ≤ 1; SimultaneousArithmeticRealization §1.1(a): the same six, plus the abbreviation δ | the same notion | written |
| 1.5(a), frame-free density clause | z = 0; z = 1 at d = 1000, s = 10^(−6); z = −1 at odd d | 0 against 0, Close(s^498, 0, 0); ratio (1 + 10^(−3000))^1008 ≤ exp(1.008·10^(−2997)) ≤ exp(10^(−2988)); at z = −1 and odd d + 8, dens(radius(−1)) = κ/(negative) < 0, so Close fails | holds exactly for z ≥ 0, as stated | written |
| 1.5(a), radius(z) > 0 without a frame | z = 0, z = 1 | radius(0) = 0, not > 0; radius(1) = (1 + s^500)·√1000 > 0 | holds for z > 0 | none |
| 3.11(a), lower width bound | zmin = s^(−100000), M = zmin^100000 | κ·z_X/8 ≥ κ·zmin/8 = zmin^(−100)·s^500/8 ≥ 1/M ⇔ 8·zmin^100·s^(−500) ≤ M; 8·zmin^100·zmin^(1/200) ≤ zmin^101 ≤ zmin^100000 | holds; fails with only zmin ≥ s^(−1000), M = zmin | needs item added |
| 3.13(a), roof and hall counts | zmin = s^(−100000) | zmin/(2·(5/2)^8) = zmin/3051.8 ≥ s^(−21000) ⇔ s^(−79000) ≥ 3051.8 | holds | needs item added |
| 4.19, rough and full-fog constants | N = 2^40 ≈ 1.1·10^12 | 10^7/N^40 ≤ 1/(2N^39) ⇔ 2·10^7 ≤ N; 2/N ≤ 0.333 ≈ (log 2)^3; s^400 = exp(−400·N^40) ≤ 0.333/(4·N^1541), as 1541·log N + log 12 ≈ 42 700 ≪ 400·N^40 | holds | needs item added |
| 4.20(c), the closing inequality | n = 2^40; n = 1 | A = n^500: A^(−35) − A^(−38) = A^(−38)(A^3 − 1) ≫ 2·exp(−450·n^40); at n = 1, A = 1 and 2·e^(−450) > 0 = A^(−35) − A^(−38) | holds for n ≥ 2, so needs the stage | needs item added |
| 4.21(a), every board | P, B at the ends of [3/2, 5/2] | B/(mesh·P) ∈ [(3/5)s^(−500), (5/3)s^(−500)]; ceiling adds at most 1; s^50 ≤ e^(−50) ≈ 1.9·10^(−22) ≤ 3/5; (5/3)s^(−500) + 1 ≤ 2s^(−500) ≤ s^(−10000) ⇔ 2 ≤ s^(−9500) | holds for every board, ν(t) included | statement generalised, filed instance kept |
| 4.21(c), use of §4.19(a) | x-side on s, z-side on t | ret_x on grid of s (size ν(s)); ret_z = flag(t, …) on grid of t (size ν(t)); both ≥ s^(−450) by (a) | the route's inputs are now covered | route names both grid sizes |
| 4.21(c), closing inequality | s^k = exp(−k·n^40), n ≥ 1 | 2s^450 + s^500 + 2s^300 ≤ 5s^300 ≤ s^10 ⇔ s^290 ≤ 1/5; s^290 ≤ e^(−290) | holds | reason written |
| Check "Level zero" of 1.5 | z = 0 | radius(0) = 0 (product), dens(0) = κ/0 = 0 (junk value), Close(s^498, 0, 0) true, radius(0) > 0 false | consistent with the frame-free form and with "Junk values" | one sentence added |
| Check "The atlas range" of 4.21 | every board | the same interval as route (a) | consistent with the generalised (a) | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | (a): zmin^100000 ≤ M |
| 3.13 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | (a): s^(−100000) ≤ zmin |
| 4.19 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | a stage has 2^40 ≤ n; N = n, A = n^500, s = exp(−q^40) at q = n |
| 4.20 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | the stage's constants and 2^40 ≤ n |
| 4.21 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | the stage's constants, n ≥ 1 |
| 4.21 | ObstructionToMixing §1.3 | yes, open head b5de37a | yes | (c): P, B ∈ [3/2, 5/2] for every shape (already on the needs line) |
| Conventions (prose) | ObstructionToMixing §0.28 | yes, open head b5de37a | yes | environments and validity (a), Up and Close (b)–(e) |
| Conventions (prose) | SimultaneousArithmeticRealization §1.1(a) | yes, design 0a2018a | yes | environments and Valid, with δ = ε·s^20 |

The other needs items of the changed sections are unchanged, and both reviews verified them.

## Checks

- **Elaboration.** `lake env lean packages/ObstructionToMixingPartII/Suggested.lean`, run from the content checkout: exit 0, no output. The file declares nothing, so there was no `#check @name` comparison to make; the only change to the file is in the docstring.
- **Dependency check:**

      depcheck: 156 roadmaps, 816 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Sections check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); ObstructionToMixing (#9253 at b5de37a)
      sections: 0 finding(s) against da30e81dc433 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failure was listed for this round.

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered. Other roadmaps cite 4.21 by clause; its clause (a) is now stronger, and (b)–(d) are unchanged.
- The new needs items all point to ObstructionToMixing §1.1, which is earlier in the merge order. They add no supplier and no new dependency.
- `additions.json` stays empty, and `plan.json`, `metadata.toml` and `sources.toml` are unchanged.
- Ownership. No new construction was stated, so no ownership search against open work was needed.
- Two library files were read online in the authors' repository at commit 25d68c0 to verify the corrections: OAI26lib Geo/Balance.lean and Housing/Frame.lean. Both lie under the existing OAI26lib key, so the manifest needs no new entry.

## Beyond the filed text

- 4.21(a): the general clause "ν(u) is an atlas size for every board u", beside the filed clause at the source board.
- 1.5: a sentence saying that the two density clauses of (a) hold for every z ≥ 0 (z > 0) without a frame.
- Needs items `ObstructionToMixing §1.1` on 3.11, 3.13, 4.19, 4.20 and 4.21. The filed needs of §§11, 13, 19, 20 and 21 do not have them.
- Conventions: the identification of e(p) with an environment of SimultaneousArithmeticRealization §1.1(a) through ObstructionToMixing §0.28, and the words bypass, read, On and pool(s, i) added to the list of that roadmap's notions.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §5 (frame boxes) | 1.5 | same. The filed statement (a)–(e) is unchanged; an added sentence says that the last two clauses of (a) hold without a frame |
| §11 (bobbins and cable panels) | 3.11 | same. The statement is unchanged; the needs line adds ObstructionToMixing §1.1, which the filed route uses |
| §13 (masks, attics, halls) | 3.13 | same. The statement is unchanged; the needs line adds ObstructionToMixing §1.1 |
| §19 (stakes of scenes) | 4.19 | same. The statement is unchanged; the needs line adds ObstructionToMixing §1.1 |
| §20 (clips, flags and heads) | 4.20 | same. The statement is unchanged; the needs line adds ObstructionToMixing §1.1 |
| §21 (balance and the chosen suite) | 4.21 | same, with an addition. The filed (a), "ν(s) is an atlas size", is kept as stated; the general clause for every board is added beside it, and the filed clause follows from it. (b)–(d) are unchanged; the needs line adds ObstructionToMixing §1.1 |

No other filed section was touched.

## Doubts about the filed text

None.
