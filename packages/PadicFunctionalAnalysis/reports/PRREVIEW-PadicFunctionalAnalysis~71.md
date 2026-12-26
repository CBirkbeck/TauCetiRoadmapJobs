# Review of PadicFunctionalAnalysis (pull request #9179 at 28f9b8d)
**Verdict:** accepted

**Summary.** Accepted: the five added lines correctly identify the consumer of §1.5(b) and its pinned library inputs; no mathematical statement changed. The title and description accurately describe this folder's addition and its coordination with the other open additions. Two carried small corrections and two carried format notes remain, none blocking; nothing is left for a human to decide.

## C01 — The second addition to merge must take the next free section id

The competing additions still share §1.5: `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` at #7833 calls it “Descent of max-norm distances”, at #8480 “Distances for weighted max-norms”, and here, line 451, “Shear form of orthogonalisation”. The description correctly specifies #7833 → #8480 → this pull request. If both predecessors merge first, use §1.7 here and update its references, including the new list entries at lines 1726 and 1775 and the consumer's citations. This is the carried merge-coordination correction, not a prerequisite on either competing theorem.

## C02 — Untouched text: the README's library names in §§0.2, 4.5 and Layer 5, and its record of §1.3, still need updating

These are for a separate pull request; none belongs to this change. In `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, lines 243 and 1770 name `TauCeti.unitBallIdeal_le_jacobson_bot`; the pinned name is `TauCeti.unitBallIdeal_le_jacobson` (`TauCeti/Analysis/Normed/Ring/UnitBall.lean`, line 227). Lines 987, 1016, 1453 and 1477 use `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul`; use, respectively, `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt` (`TauCeti/NumberTheory/Padics/Exp/Disc.lean`, lines 268, 297, 308 and 496). The §1.3 statement, lines 401–428, would retain its mathematics and name `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`, line 160).

## N01 — The distance-zero step could name its closedness input

The route in §1.5, line 466, uses `Submodule.isClosed_sup_finiteDimensional'` (`TauCeti/Analysis/Normed/Module/FiniteDimension/Closedness.lean`, line 101). It could join the *Needs:* list at line 477 and the new supplier row at line 1775.

## N02 — §1.5 could cite the flag form in Chen–Moriwaki

[CM] Proposition 1.2.30, pp. 71–72, gives orthogonal bases compatible with a complete flag, with parameter below one, or equal to one over a spherically complete field. A citation in §1.5 would locate this variant in the literature.

## Previous findings

The previous report had no P1 or P2 findings. Its nonblocking remarks are accounted for here:

- C01 — partly repaired: the description specifies the shared-folder order and conditional §1.7 renumbering; the competing heads still use §1.5. Carried as C01.
- C02 — repaired: README lines 1726–1728 identify ResolutionInPositiveCharacteristicPartIV §8.2(v); line 1775 lists all five §1.5 library inputs and their files.
- C03 — not repaired: the unchanged library names and §1.3 record remain at the passages listed in C02; they belong to a separate pull request.
- N01 — not repaired: §1.5's *Needs:* list still omits the closedness declaration; carried as N01.
- N02 — not repaired: §1.5 still has no explicit [CM] Proposition 1.2.30 locator; carried as N02.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5(b), cited by the new consumer entry | ℚ₂², max norm; x=((1,1),(1,3)), y=((1,1),(0,2)), a=(−1,1) | y₂−x₂=−x₁; ‖−y₁+y₂‖=1 | max(‖y₁‖,‖y₂‖)=max(1,1/2)=1; unsheared ‖−x₁+x₂‖=1/2<1 | shear satisfies the bound; original fails | none |
| §1.5(b), zero-length boundary | empty family | finite sum=0; norm=0 | empty maximum=0; 1·0=0 | equality | none |

The adversarial rows for untouched statements stand as in the previous review of `34cbf87`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | ResolutionInPositiveCharacteristicPartIV §8.2(v) | yes, README lines 1594–1614 | yes | Its route explicitly applies §1.5(b) over spherically complete D; this is a consumer, not a supplier. |
| Supplier table, §1.5 | Tau Ceti's five declarations named in the row | yes, files listed there | yes | `finCons` and distance attainment use the separation quotient for seminormed E, as §1.5 says. |

- Pinned inputs opened: five, at `TauCeti/Analysis/Normed/Module/Bases/TOrthogonal.lean` lines 73 and 294, `Bases/Orthogonal.lean` line 141, `Bases/CountableType.lean` line 110, and `TauCeti/Topology/MetricSpace/SphericallyComplete.lean` line 70; hypotheses cover §1.5's stated uses.
- Source locators: zero added; one reopened for carried N02, [CM] Proposition 1.2.30, pp. 71–72. The seeded sample intersects the cited material only at §1.5; no target or Lean signature changed.
- Cross-roadmap entry: one resolved at this head, ResolutionInPositiveCharacteristicPartIV §8.2(v). The added list lines contain only a consumer description and existing inputs.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independently rerun dependency check: `depcheck: 169 roadmaps, 955 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration and targeted build both passed; eleven `declaration uses sorry` warnings and no other diagnostics. `Suggested.lean` is unchanged, so no signature or one-tactic probes were repeated.
- Record and PR text: 43 insertions against the merge base, consisting of §1.5 and the two list entries; no deletion, renumbering, Lean change or fingerprint transition. `core = true`; no changes outside the two declared folders. The description's supplier-addition paragraph accounts for all 43 lines.
- Filed text: none found.

Overlap check: read the scope of CompactOperators, LocallyAnalyticDistributions and PadicMeasuresIwasawaAlgebras; none owns the shear statement. General orthogonalisation remains here; operator Fredholm theory, locally convex distribution topology and general measure/Iwasawa calculus remain with those respective roadmaps. No new object is introduced by this repair; the competing §1.5 additions are accounted for in C01.

Source independence: changed passages only; two list passages compared with one library (the five cited Tau Ceti declarations) and one consumer roadmap; no borrowed source prose or new external-source locator. Largest share remains [Col], 16 of 68 locators, as recorded in the previous review. No layer changed, so the previous arrangement comparison stands.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the shear form of the ultrametric Gram–Schmidt process (Chen–Moriwaki 2020, Proposition 1.2.30), used in ResolutionInPositiveCharacteristicPartIV §8.2(v). Rests on the README and [CM].

Scope: mainstream mathematics — §1.5 is the shear form of Chen–Moriwaki, *Arakelov geometry over adelic curves*, Proposition 1.2.30 (Springer LNM 2258, 2020; venue verified on the publisher's listing). The roadmap's headline sources are Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), as cited. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch] and [BGR] remain settled as uncertified; neither added passage cites them.

## Source issues

- none

## For the human reviewers

- none
