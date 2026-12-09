# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 31 changed lines since `6efc72c`. I checked the new §10.8 (its statement, Checks, route and *Needs:* line), the additions to the Dependencies, Downstream consumers and supplier contracts, §10.2 (which the new route relies on), and the pull request's text. The statement of §10.8 and its Checks are correct, but its route leaves the supercuspidal case without a proof: it hands that case to §10.2, and the proof §10.2 cites (HEN02 §5.3) assumes it. §10.8 also makes this roadmap a second owner of the local converse theorem, which LocalFactorsOfTwistsAndTypes §6.4 on `main` already owns. There is one small correction and there are two format notes. Nothing is left for the human reviewers.

## R01 (P2) — The route of §10.8 does not prove its supercuspidal case: it hands that case to §10.2, whose cited proof assumes it

Anyone who follows the route for a supercuspidal π is sent to §10.2, and from there to Henniart's converse theorem, which is §10.8 itself. The step that carries the content of the theorem has no route and no provider anywhere in the roadmap or its suppliers.

Here is why. For supercuspidal π of `GL_n`, n ≥ 2, the supercuspidal support is `(GL_n, π)`. So the step "§10.2 shows that these equalities force π and π′ to have the same supercuspidal support" (route, line 1764) is the whole conclusion. The support statement of §10.2 (line 1668) cites HEN02 Proposition 1.9 and its proof in §§5.2–5.3. HEN02 §5.3, p. 602 (HEN02 lines 652–655) handles supercuspidal π by Théorème 1.6 and Théorème 1.4. Théorème 1.4 (p. 589, HEN02 lines 98–104) is the supercuspidal local converse theorem, quoted there from Henniart 1993. Nothing on the *Needs:* line of §10.2 (line 1672: §6.6, EndoscopicTransferAndUnitaryTraceComparison §10.29, §5.2, AutomorphicLFunctionsAndLocalFactors AL.3, SmoothRepresentationsOfLocalGroups §SR.3.3) provides it. No local converse theorem is stated in SmoothRepresentationsOfLocalGroups, SmoothRepresentationsOfLocalGroupsPartII, AutomorphicLFunctionsAndLocalFactors (whose AL.3.9 converse theorems are global) or EndoscopicTransferAndUnitaryTraceComparison on `main`. For non-supercuspidal generic π the route is sound: HEN02 §5.2 recovers the support from orders at s = 0, and Rodier heredity then finishes the argument.

The smallest repair has two options:

- **Direct route for every generic π.** Give §10.8 Henniart's direct argument: pairs of Whittaker functions that agree on the mirabolic subgroup (SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives*), the `GL_n × GL_r` local functional equations for r ≤ n − 1 (AL.3.2.1–AL.3.3.2), then Whittaker uniqueness (AL.3.1.1). Add these to its *Needs:* line. §10.8 then no longer needs §10.2, and §10.2 can list §10.8 for its supercuspidal case without creating a cycle.
- **Supercuspidal case first.** Alternatively, state the supercuspidal case with that route as its own item placed before §10.2, and keep the present §10.2-plus-Rodier route for non-supercuspidal π.

## R02 (P2) — With §10.8, two roadmaps on main own the local converse theorem for generic `GL_n`: this one and LocalFactorsOfTwistsAndTypes (§6.4)

With two owners, the roadmaps that need the theorem cannot tell which one to cite. The two plans also give different hypotheses and different routes. A third plan is open: pull request #3027 revises AutomorphicLFunctionsAndLocalFactors and states the same theorem there as AL.3.9.7 (line 1791 at its head).

Here is the overlap. `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/README.md`, §6.4 (line 640), states the theorem for generic π₁, π₂ of `GL_n`, n ≥ 2, with equal central characters and supercuspidal twists of ranks 1 to n − 1, and its route is Henniart's theorem. Its Scope and ownership (line 891) lists "the local converse theorem (6.4)" among what it owns. Over a field of characteristic zero, §10.8 has strictly fewer hypotheses, so it contains the full-range statement of §6.4. That roadmap consumes this one (§§2.3 and 3.4, its supplier contract at line 911), so this roadmap comes first and cannot cite §6.4. The description gives this reason, but it does not settle who owns the theorem.

The author can choose between two repairs:

- **Keep §10.8 as the owner.** Name §10.8 among the targets owned here in Scope and ownership (line 1792). In this pull request, change LocalFactorsOfTwistsAndTypes §6.4 to cite §10.8 for the full-range statement in characteristic zero, keeping as its own the range r ≤ ⌊n/2⌋ with equal central characters and positive characteristic, and adjust its Scope sentence.
- **Move the theorem earlier.** State the theorem once in AutomorphicLFunctionsAndLocalFactors, which comes before both, and cite it from §10.8's consumer and from §6.4.

## C01 — §10.8 states a published theorem without a source locator

A reader cannot tell which result is being planned, or which hypotheses the source uses. For n ≥ 2 the statement is HEN02 §1.9, Corollaire, p. 592 (generic π, π′; supercuspidal twists of ranks 1 to n − 1; no central-character hypothesis), which quotes Henniart 1993, Théorème 1.1. Add that locator to the statement. The Weil–Deligne form is derived through EndoscopicTransferAndUnitaryTraceComparison §10.30, as the text already says.

## N01 — The changed contract of EndoscopicTransferAndUnitaryTraceComparison (line 1850) still contains "HEN02 line 610"

That is a line number in a text extraction that no reader holds. Remove it; "HEN02 §5.1(b), p.601", which stands next to it, is the locator a reader can find.

## N02 — Untouched text: README, Layers 0–10 and the contracts

There are about 135 more extraction line numbers of the same kind, for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2 and "CPS94 line 249" in §10.3. They need the same repair, in a separate pull request.

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8, n = 1 | ℚ₃, ψ unramified, χ = 1, χ′ = abs. value, τ = 1 | γ(s,1) = (1−3^(−s))/(1−3^(s−1)) vanishes at 0; γ(s,abs. value) = γ(s+1,1) has a pole at 0 | hypothesis fails; consistent | none |
| §10.8, n = 1, ramified μ | μ of conductor 1 | γ(s,μ) = ε, monomial, no zero; γ(0,1) = 0 | μ = 1 forced | none |
| §10.8 Check 2 | q = 3, μ unramified, μ(ϖ) = 2 | zero of 1 − 2·3^(−s) at 3^(−s) = 1/2; γ(0,μ) = (1−2)/(1−1/6) = −6/5 ≠ 0 | true | none |
| §10.8 Check 1 (genericity needed) | GL₂ over ℚ₃: the trivial rep and St, χ = 1 | both γ(s+½,1)γ(s−½,1); St generic, trivial rep not | true | none |
| §10.8 route, n ≥ 2, supercuspidal π | GL₂, π supercuspidal | support [GL₂, π]: "same support" means π′ ≅ π; HEN02 §5.3 uses Théorème 1.4, the same statement | circular | R01 |
| §10.8 route, Rodier step | GL₂, ρ = ν^½ ⊗ ν^(−½) | dim Wh(i_B ρ) = 1; constituents: trivial (0), St (1) | exactly one generic constituent | none |
| §10.8, Weil–Deligne bounded form | q = 3, φ = ω^(−½)Sp(2) against 1 ⊕ 1, σ = 1, ψ unramified | γ(½,φ) = −1; γ(½,1⊕1) = 1 | separated; consistent | none |
| §10.8 route, central character of δ_i | ρ = unitary χ of GL₁, ℓ = 2 | ω_δ(z) = χ(z)²·abs(z)^(−½)·abs(z)^(½) = χ²(z), unitary | "ℓ_i-th power" true | none |
| §10.8, "in particular" | r ≤ n, every irreducible τ | contains supercuspidal τ, r ≤ max(1, n−1) | implied | none |
| §10.2, support statement (cited by the new route) | HEN02 Prop. 1.9, p.592; §5.3, p.602 | locator right; supercuspidal case rests on Théorème 1.4, absent from line 1672 | unowned input | R01 |
| §10.8 against LocalFactorsOfTwistsAndTypes §6.4 | n = 3, characteristic 0, generic, supercuspidal twists of ranks 1, 2 | both conclude π ≅ π′; §10.8 drops equal central characters | one theorem, two owners | R02 |
| Contract with SmoothRepresentationsOfLocalGroupsPartII | its §3.7 *rodier-heredity* on main | finite-length σ, compatible ψ, dimension one gives a unique generic constituent of multiplicity one | matches | none |
| Contract additions for EndoscopicTransferAndUnitaryTraceComparison | §§6.1, 10.23, 10.26, 10.28, 10.30 on main | headings and stated content (unitary irreducibility, centred block, central characters, pair γ with monodromy) present | matches | none |
| Downstream consumers sentence | LocalLanglandsCorrespondenceForG2 at this head | its uniqueness route lists AutomorphicLFunctionsAndLocalFactorsPartII §10.8 | true | none |

- Previous review of this folder: it left no open finding to carry over.
- Source locators read: HEN02 §1.4 Théorème (p.589, HEN02 lines 98–104), §1.9 Corollaire and Proposition (p.592, lines 208–225), §5.1(b) (p.601, lines 604–612), §§5.2–5.3 (pp.601–602, lines 614–659). Of the seeded targets only 10.8 falls in the change; the others are in untouched, unaffected text and were not re-read.
- Cross-roadmap citations resolved on `main` (dc82443), 15 in all: SmoothRepresentationsOfLocalGroupsPartII §3.7; EndoscopicTransferAndUnitaryTraceComparison §§6.1, 10.23, 10.26, 10.28, 10.29, 10.30; SmoothRepresentationsOfLocalGroups *whittaker-functionals* (SR.2.3), *cuspidal-support* (SR.3.1), *square-integrable-tempered* (SR.3.3), *segment-representations* (SR.5.2); AutomorphicLFunctionsAndLocalFactors AL.1, AL.3.1.1; LocalLanglandsCorrespondenceForG2's citation of §10.8 at this head; LocalFactorsOfTwistsAndTypes §6.4.
- Libraries at the pins: neither Tau Ceti nor Mathlib has smooth representations of `GL_n(F)`, Whittaker models or pair γ-factors (searched for Rankin–Selberg, Whittaker, supercuspidal), so §10.8 cannot be stated at the pins. It is not a headline of the opening overview, and `Suggested.lean` is unchanged.
- Automatic checks: the worker's run passed every check. A rerun of the gate on this head gives 0 for every check except the outside-folder check, which lists exactly the 36 other folders that belong to this pull request.
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. SmoothRepresentationsOfLocalGroupsPartII (order 320) and EndoscopicTransferAndUnitaryTraceComparison (161) precede this roadmap (324), and both are on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output. The file declares no name, so there is no `#check` inventory and no padding probe.
- Record: the merge base has 11 layers; the head removes or retitles none, adds the headings §10.8 and the SmoothRepresentationsOfLocalGroupsPartII contract, and the id 10.8 was unused at the merge base. The pull request's text matches the head for this folder; its overlap note on LocalFactorsOfTwistsAndTypes §6.4 is accurate, and R02 is the consequence it leaves open.
- Downstream use: LocalLanglandsCorrespondenceForG2 needs bounded 7-dimensional Weil–Deligne parameters to be determined by their twisted γ-factors. It has 5 clauses: Frobenius-semisimple Weil–Deligne carrier → EndoscopicTransferAndUnitaryTraceComparison §10.26; block form of bounded parameters → its §10.23; Galois-side pair γ → its §10.30; equality implies isomorphism with monodromy → §10.8 (supercuspidal case: R01); genericity of the associated representation → SmoothRepresentationsOfLocalGroups §SR.5.2, EndoscopicTransferAndUnitaryTraceComparison §6.1, SmoothRepresentationsOfLocalGroupsPartII §3.7.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (on `main` and at the head of #3027), AutomorphicSpectralTheory (on `main`; open heads by search) and ExceptionalThetaCorrespondencesForG2 (on `main`). One object shared with the change: the local converse theorem for generic `GL_n`. It is owned on `main` by LocalFactorsOfTwistsAndTypes §6.4 and planned at #3027 as AL.3.9.7, and its single owner is unsettled (R02). Nothing else is shared.

Source independence: 5 passages compared, 4 with 1 source and 1 with a supplier roadmap (the statement, Check 1 and the route of §10.8, the changed contract of EndoscopicTransferAndUnitaryTraceComparison, all set against HEN02 §§1.4, 1.9, 5.1–5.3; the contract with SmoothRepresentationsOfLocalGroupsPartII against that roadmap's §3.7), changed passages only. No wording is shared. The largest share of locators is CFK's (148 of 317 source-key mentions). The arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and the weak and coarse functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024), and Layers 1–4 the unitary doubling normalizations of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002, §1.9), which LocalLanglandsCorrespondenceForG2 uses for uniqueness. Rests on the README Summary and on HEN02.

## Not verifiable

- Henniart 1993 (Invent. Math. 113, 339–350): not in the manifest and not read; its content is taken from HEN02's restatement at §1.4 and §1.9.
- Rodier 1973 (cited through SmoothRepresentationsOfLocalGroupsPartII §3.7): not read; the contract was checked against that roadmap's statement only.
- CFK22, KAP23, YAM14, GARRETT: settled as uncertified; the change does not touch them.

## Source issues

- **Misprint** in HEN02 at §5.2, Proposition (b)(i), p. 601: the source writes the γ-factors of part (b) with σ, σ′ tensored with ρ; it should be π × ρ and π′ × ρ; affects nothing.
- **Misprint** in HEN02 at §5.3, p. 602: the hypothesis writes the right-hand γ-factor with s in place of ψ and the twist as π ∈ A₀(r); it should be ψ and ρ ∈ A₀(r); affects nothing.
- **Misprint** in HEN02 at §5.3, p. 602, Galois case: the source writes σ ∉ A₀ and σ ∈ A₀ and cites Théorème 1.5; it should be G₀ and Théorème 1.6 (as in §5.2); affects nothing.

## For the human reviewers

- none
