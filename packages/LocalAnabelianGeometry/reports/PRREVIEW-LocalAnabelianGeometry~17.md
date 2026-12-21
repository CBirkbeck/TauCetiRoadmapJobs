# Review of LocalAnabelianGeometry (pull request #6839 at 3681488)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `ef656da`. The change adds one target to §2.2, the criterion that `σ ∈ G_K` is an arithmetic Frobenius lift exactly when `χ^{(ℓ)}(σ) = q` for every prime `ℓ ≠ p`, with its route, a negative Check, its Lean statement, a scope clause, a supplier-contract entry and a fingerprint record; the statement, both directions of the route, the Check and the Lean signature were recomputed and hold, so no finding remains. There are two small corrections (the description does not say that this folder is changed; "All `ℓ ≠ p` are needed" says more than is true) and no format note, none blocking; one question for the author about a locator, and nothing for a human to decide.

## C01 — The description says no roadmap but the two new ones is edited, while the pull request adds a target to LocalAnabelianGeometry §2.2

A reader of the description does not learn that a roadmap on `main` gains a statement. It says of the commits of the pull request it is stacked on that they "change only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`", and under **Roadmaps touched** "No other roadmap is edited." At this head the diff against `main` also changes `TauCetiRoadmap/LocalAnabelianGeometry/README.md` (the paragraph **Frobenius lifts** of §2.2, a Check, the *Needs* line, a scope clause, a contract entry) and `Suggested.lean` (the new theorem `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter`), and adds a fingerprint record that classes §2.2 as strengthened.

Text that would be right: "…which change `TauCetiRoadmap/DecompositionGroupsOfNumberFields/` and add the Frobenius-lift criterion to LocalAnabelianGeometry §2.2 (README, `Suggested.lean`, and its fingerprint record, `strengthened`)", and under **Roadmaps touched** a line for LocalAnabelianGeometry in place of "No other roadmap is edited."

## C02 — "All `ℓ ≠ p` are needed" is not true as it reads: every cofinite set of primes already suffices

In the paragraph **Frobenius lifts** of §2.2 (line 436), the sentence "All `ℓ ≠ p` are needed, in that no finite set `S` of them suffices" opens with a claim stronger than the one it then proves, and a reader may take away that no single `ℓ` can be dropped. That is false: for a prime `r` and `k ≥ 2`, `q^{r^k} − 1` has a prime divisor `ℓ_k ≠ p` modulo which `q` has order exactly `r^k` (Zsigmondy), and the `ℓ_k` are pairwise distinct, so any set of primes omitting only finitely many still contains `ℓ` with `r^k | ord_ℓ(q)` for unbounded `k`; hence `Ẑ → ∏_{ℓ ∈ T} ℤ_ℓ^×`, `1 ↦ q`, is injective for every cofinite `T`. The argument given after the colon (finite `r`-part of the closure of `q^ℤ` in `∏_{ℓ ∈ S} ℤ_ℓ^×` for finite `S`) is correct, and so is the docstring's "no finite set of `ℓ` suffices".

The smallest change: "No finite set `S` of primes `ℓ ≠ p` suffices: for a prime `r ∉ S ∪ {p}`, …".

## Questions for the author

- Is there a refereed locator for the criterion of §2.2 (for instance in Neukirch–Schmidt–Wingberg XII §1, where isomorphisms of local Galois groups are shown to preserve Frobenius)? The paragraph derives it completely from three pinned declarations, so nothing rests on the answer; neither of the two sources I could read (Mochizuki 1997, Hyeon 2025) states it, and the book was not readable.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.2 criterion, `⇒` | `σ` Frobenius lift, `ℓ ≠ p` | `IsArithFrobeniusLift.coe_localCyclotomicCharacter` needs `ℓ.Coprime (ringChar 𝓀[K])`; residue char is `p` under `FinitePadicExtension K p`; value `Nat.card 𝓀[K]` | holds; `ℓ = p` rightly excluded (χ_p not unramified) |
| §2.2 criterion, `⇐` | root `x ≠ 0` of `X^{q^f} − X` | order of `x` divides `q^f − 1`, prime to `p`; `x = ∏` of `ℓ`-power-order parts, each sent to its `q`-th power; so `σ x = x^q`; `isArithFrobeniusLift_iff` | holds; `K = ℚ_2`, `q = 2`: odd-order roots, same argument |
| "injectivity of `Ẑ → ∏_{ℓ≠p} ℤ_ℓ^×`, `1 ↦ q`" | `r`-component of `n ∈ Ẑ`, `r ≠ p` and `r = p` | `r ≠ p`: `q` has infinite order in `ℤ_r^×`; `r = p`: primes `ℓ` with `ord_ℓ(q) = p^k`, `k` unbounded | injective |
| "no finite set `S` suffices" | `S` finite, `r ∉ S ∪ {p}` | `r`-Sylow of `∏_{ℓ∈S} ℤ_ℓ^×` is the `r`-part of `∏ (ℤ/(ℓ−1))` (or `ℤ/2`): finite; kernel on `ℤ_r` open, nontrivial | true; "All `ℓ ≠ p` are needed" too strong: cofinite sets suffice (C02) |
| Check `K = ℚ_5`, `ℓ = 2` | `τ ≠ 0` in the factor `ℤ_3` of `Ẑ` | `ℤ_2^× = {±1} × (1 + 4ℤ_2)` is pro-2, so `5^τ = 1`; `χ^{(2)} = 5·1 = 5`; restriction to `K^ur` is `Frob·τ ≠ Frob` | true, and tests the quantifier over `ℓ` |
| "every continuous isomorphism `G_K ≃ₜ* G_{K'}` carries Frobenius lifts to Frobenius lifts" | `α`, `σ` a lift | 2.1: `p = p'`, `q = q'`; Recovery: `χ_{K'}(α σ) = χ_K(σ) = q = q'` for all `ℓ ≠ p'`; criterion over `K'` | follows; *Needs* gains 2.1, and 2.1 does not need 2.2 |
| Lean `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` | elaborated type; `simp`, `rfl`, `constructor <;> simp_all`, `exact isArithFrobeniusLift_iff`, `aesop` | binders `p`, `K : Type`, `[FinitePadicExtension K p]` kept by `include hK`; RHS `∀ ℓ [Fact ℓ.Prime], ℓ ≠ p → ↑(χ_ℓ σ) = ↑(Nat.card 𝓀[K])` in `ℤ_[ℓ]`; no probe closes it | equals the README statement; not padding |
| Fingerprint record, §2.2 `strengthened` | base text against head | head requires one more theorem (the iff) | kind is right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory Layer 7 (`artinMap_congr`) | yes, on main ("Layer 7: the absolute local Artin map, its normalizations, and conductors") | yes | untouched item of the line; `ClassFieldTheory.artinMap_congr` is used at the pin |
| 2.2 | FilteredLocalGaloisGroups Layer 0 | yes, on main ("Layer 0: the closed derived series and solvable quotients") | yes | untouched item; the new paragraph does not use it |

- Library declarations opened at the pin: `TauCeti.IsArithFrobeniusLift` and `TauCeti.isArithFrobeniusLift_iff` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`), `TauCeti.IsArithFrobeniusLift.coe_localCyclotomicCharacter` and `localCyclotomicCharacter_eq_one_of_mem_inertiaSubgroup` (`.../Unramified/Inertia/Cyclotomic.lean`), `TauCeti.FinitePadicExtension` (`TauCeti/NumberTheory/LocalField/AbsoluteRamificationIndex.lean`). The pin has the forward implication only; the iff is declared nowhere at the pin.
- Source locators: the changed passages carry none. Mochizuki 1997 and Hyeon 2025 were searched for the criterion: neither states it. The seeded sample (0.2, 0.6, 1.1–1.4, 3.1, 4.3, 4.5, 4.6, 5.5–5.7, 6.1, 6.2) lies in text the change neither alters nor affects.
- Dependency check: `depcheck: 66 roadmaps, 236 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`. Citation signs: `signs: 0 problem(s)`. Every automatic check passed.
- Elaboration of `TauCetiRoadmap/LocalAnabelianGeometry/Suggested.lean`: eleven `declaration uses sorry` warnings and nothing else.
- Record against the merge base: no layer, section, item or Lean declaration removed, renumbered or retitled; one declaration added.
- Step 0: the new target is the repair a maintainer's review of the pull request this one is stacked on asked for (move the reusable Frobenius criterion beside the recovery of the cyclotomic characters); it adds no source. Reuse: the public Neukirch–Uchida formalisation was searched for the new declaration's name and for `IsArithFrobeniusLift`: no occurrence; its local file works with mod-`ℓ` characters.
- The pull request's head has moved past the head read here by three commits that touch only the other two roadmap folders; this folder and the description are unchanged by them.
- Filed text: none found.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms and the open DecompositionGroupsOfNumberFields; the Frobenius criterion is owned here alone (DecompositionGroupsOfNumberFields §4.2 cites §2.2 for it; ArithmeticGaloisRepresentations and GaloisActionOnEtaleCohomology name only the library's forward implication); nothing shared. The other open revision of this roadmap (the outer-automorphism example of Layer 6) merges cleanly with this one.

Source independence: changed passages only: 5 passages (the Frobenius paragraph, the new Check, the scope clause, the contract entry, the docstring) compared with 2 sources (mochizuki1997, hyeon2025), none shared; largest share hyeon2025, 19 of 45 named locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5 (the `m`-step solvable local Grothendieck conjecture); the unfiltered invariants of Layer 2, with the new Frobenius criterion, are the local inputs of the Neukirch–Uchida theorem (Neukirch 1969, Uchida 1976). Rests on the README and hyeon2025 §1.

Scope: mainstream mathematics — headline targets are Mochizuki 1997, Thm. 4.2 (International Journal of Mathematics 8, 1997) and Hyeon 2025, Thms. 1.4–1.5 (Journal of the London Mathematical Society 112, 2025), venues as verified in the earlier reviews of this roadmap from publisher metadata; the added target is a repair a maintainer's review asked for.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch–Schmidt–Wingberg XII §1: not readable, so whether the book states the criterion in this form was not checked (the question above).

## Source issues

- none

## For the human reviewers

- none
