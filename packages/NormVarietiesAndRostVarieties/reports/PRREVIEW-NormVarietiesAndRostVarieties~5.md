# Review of NormVarietiesAndRostVarieties (pull request #7211 at 8cfbaaa)
**Verdict:** accepted

**Summary.** Accepted: the two changes since `5a4b330` are correct. §1.3 item (2) now assumes `X` smooth; the new route (move a class off the bad locus along a curve regular at the point) and the new Check (the normalization of a nodal cubic with non-split node over `ℝ`, where push-forward is not surjective) both verify by computation, and no later section applies item (2) to a singular target. `metadata.toml` now has `core = true`, which settles the deferred point D02. No findings, no small corrections, one format note; one question for the author is carried over, and nothing is left for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — resolved: `TauCetiRoadmap/NormVarietiesAndRostVarieties/metadata.toml` now has the line `core = true` after `topic = "math.KT"`.

## N01 — With `X` smooth, item (2) of §1.3 follows from item (1) in one line.

Since every closed point `x` of a smooth `X` lies in the smooth locus, item (1) with `F = k(x)` gives a point `w` over `x` with `k(w) = k(x)`, and `f_*[w, α] = [x, α]`; the curve through `x` and the open set `U` are not needed (lines 422–431). The route as written is correct, so this is an offer only: the shorter route would drop the choice of `π` and `a`.

## Questions for the author

- "Field of constants" in §0.4 still says that a normal `X`, as a variety over `k_c`, is an `ℓ`-generic splitting variety for `a_{k_c}`. Given a splitting field `F` over `k_c`, genericity over `k` gives a `k`-morphism `Spec E → X`, and with it an embedding of `k_c` in `E` that may differ from the given one when `k_c ⊗_k E` has several factors `E`. How is the given `k_c`-structure recovered? I have neither a proof nor a counterexample (carried over from the earlier reviews; the clause is not used for the corollary on `ℓ`-special fields).

## Previous findings

- The previous report, of `5a4b330`, raised no finding, no small correction and no format note. Its deferred points are accounted for above (D01 stands, D02 resolved).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.3 (2): `X` smooth ⇒ `f_*` surjective on `A₀(–, K₁)` | closed `x ∉ U`, curve `C` regular at `x`; `π`, `a` by approximation in the semilocal ring of the points over `C ∖ U` | `∂_x{π, a} = ā^{∓1} = α`; other points over `C ∖ U`: both units, `∂ = 1`; rest lies in `U`; `[u, β] = f_*[w, β]`, `k(w) = k(u)` finite over `k`, so `ℓ`-special | holds | none |
| §1.3 new Check: smoothness needed in (2) | `X: y² = x²(x − 1)` over `ℝ`, node `p`, `ℓ = 2`, `f : ℙ¹ → X` of degree 1, one point `q` over `p`, `k(q) = ℂ` | `p`-coordinate of every relation and of every `f_* z` is `N_{ℂ/ℝ}(·) > 0`; sign at `p` is a character of `A₀(X, K₁)`, value `−1` on `[p, −1]`; cokernel of `f_*` has order ≥ 2 | Check true; refutes the unrestricted form | none |
| Same example by the blow-up square (control on the group HW uses) | `ℂˣ → ℝˣ ⊕ ℝˣ → H^{BM}_{−1,−1}(X) → H^{2,1}(ℂ) = 0` | group is `(ℝˣ ⊕ ℝˣ)/{(Nβ, Nβ)}`; `(−1, 1)` is not in the image of `ℙ¹` plus relations | agrees with the Check | none |
| §1.3 (1) as used by the new route | `F = k(u)`, `u` in the smooth locus | image point `w` has `k(u) ⊆ k(w) ⊆ F = k(u)` | holds | none |
| Uses of §1.3 later in the README | §§3.6, 4.3, 5.1, 5.2 and the Check of 5.3 | each use lifts points onto a smooth target (item 1) or uses the isomorphism for smooth `W`, `X` (item 3); none uses (2) for singular `X` | consistent with the new hypothesis | none |
| `metadata.toml` | the file at this head | `topic = "math.KT"`, `core = true`; no `core = false` | correct for a roadmap in algebra | none |

The rows for the statements the change does not touch stand as in the previous review, of `5a4b330`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SchemeAndStackFoundations §4.12 | yes, on main | yes: flattening by a blow-up (Raynaud–Gruson) | line unchanged by the diff |
| 1.3 | SchemeAndStackFoundations §4.13 | yes, on main | yes: regular schemes, Bertini | line unchanged by the diff |
| 1.3 | ResolutionOfSingularitiesCharacteristicZero §5.2 | yes, on main | yes: resolution by blow-ups in smooth centres, isomorphism over the regular locus | line unchanged by the diff |
| 1.3 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, on main | yes: strong non-embedded resolution | line unchanged by the diff |

- Source locators checked against the text: HW Lemmas 7.3 and 7.4 and Theorem 7.5 (a)–(c) with its proof (HW lines 4089–4173; pp. 95–96 of the authors' version); the README's remark that 7.5(b) is stated for all projective `X` is accurate.
- Changed passages: 2 in the README (item (2) of §1.3 and the last Check of §1.3) and one line of `metadata.toml`; no section, target, source or layer added.
- The pull request's title and description read against this head: they do not describe §1.3 at the level of its hypotheses, no sentence is contradicted, and the change removes no section, headline or declaration. Nothing to correct.
- Cross-roadmap citations resolved this round: 4 section ids in 2 roadmaps (table above), all found.
- Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged): `sorry` warnings on 7 theorems (lines 68, 77, 99, 114, 146, 155, 169) and nothing else.
- Changes outside the folder: only the pull request's own roadmap folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII, MotivesAndAlgebraicCycles; nothing shared (the change adds no object).
- Filed text: none found.

Source independence: changed passages only: 2 passages compared with 1 source (HW, proof of Theorem 7.5(b)), none shared (the README's route and its counterexample are not in the source); largest share HW, 105 of 106 locators as recorded earlier; the arrangement is unchanged (no layer added, removed or reordered).

Research link: The headline targets (Rost's chain lemma, the norm principle, existence of norm varieties and that they are Rost varieties) are steps of the Rost–Voevodsky proof of the Bloch–Kato conjecture: Voevodsky (2011), Suslin–Joukhovitski (2006), Haesemeyer–Weibel (2019), Chapters 9–11. This rests on the README's references and on HW Chapters 1 and 7–11, which I read.

Scope: mainstream mathematics — Haesemeyer–Weibel, The Norm Residue Theorem in Motivic Cohomology, Annals of Mathematics Studies, Princeton University Press 2019 (publisher's page); Suslin–Joukhovitski, J. Pure Appl. Algebra 206 (2006), and Voevodsky, Ann. of Math. 174 (2011), as HW's bibliography gives them. No cited author matches kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- Mazza–Voevodsky–Weibel, Theorem 24.11 (§1.2), and the references listed without locators: not opened, as in the previous reviews.
- The description's sentences about the other roadmap folders of the pull request were not checked here; each folder has a review of its own.

## Source issues

- **Error** in HW at Theorem 7.5(b), pp. 95–96: the source says the push-forward on `H^{BM}_{−1,−1}` is onto for every projective `X`, arguing that chains of curves reach the flat locus; it should assume `X` smooth (the normalization of a real nodal cubic with non-split node is a counterexample); affects a stated result.
- **Error** in HW at Proposition 10.2, p. 139: the source says the field of constants of every `ℓ`-generic splitting variety has degree prime to `ℓ`; it should assume `X` normal (a pinched variety is a counterexample); affects a stated result.

## For the human reviewers

- none
