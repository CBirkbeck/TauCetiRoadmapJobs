# Review of ModularityAndLanglandsExtensionsPartII (pull request #4867 at 7183661)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 21 changed lines since `a0d9a08`. The change replaces the declared supplier gap for auxiliary-place lifting with citations of the new PotentialAutomorphyInfrastructurePartII §8.18. §8.18 states what the old contract asked for, and its locators (Thorne 2024 Theorem 7.5, Newton–Thorne 2026 Proposition 3.9) check out. One finding remains: §8.18, like the contract, assumes `ρ` semisimple, which the source does not, and §11.6 applies it to a characteristic-zero point of a deformation ring that nothing shows is semisimple. There is one small correction (the description states no merge order with another open pull request that conflicts with this one) and one format note; one fact is left for the human reviewers.

## R01 (P2) — §11.6 applies §8.18 to a characteristic-zero deformation point, but §8.18 assumes `ρ` semisimple and nothing shows the point is

As written, steps (3) and (4) of the proof sketch of §11.6 (lines 880–893) cannot invoke the cited theorem, so the Steinberg lifts `Π′_2` and `Π` are not obtained. The reason: PotentialAutomorphyInfrastructurePartII §8.18 (added by this pull request) takes `ρ : G_F → GL_n(Q̄_l)` "continuous and semisimple", and the contract paragraph restating it (line 2421) says the same. In §11.6, `ρ` is a characteristic-zero point of the crystalline ordinary quotient of a residually reducible deformation ring whose residual representation `s̄|_{G_{K_2}}` has two constituents. Before the lifting theorem is applied, such a point could be a non-split extension of lifts of the two constituents. Only the theorem's conclusion, an irreducible `r_ι(Π)`, rules that out.

The source does not need the hypothesis. Thorne 2024 Theorem 7.5 (p. 44; th24 line 1966) assumes `ρ` only continuous. Its proof (p. 45) says the theorem is Allen–Newton–Thorne's Theorem 6.1 with one clause replaced. The proof of Newton–Thorne 2026 Proposition 3.9 (p. 21; nt26 lines 961–979) applies it to exactly this Khare–Wintenberger point. §13.8 is not affected: there `ρ = Sym^{p+r−1} r_π`, which is irreducible because the image of `r_π` is Zariski-dense in a group containing `SL_2`.

Either of two repairs works:

- **Drop the hypothesis.** Remove "semisimple" from §8.18 and from the contract paragraph at line 2421, as in th24 Theorem 7.5. Both are in this pull request.
- **Keep the hypothesis and argue around it.** In steps (3) and (4), apply §8.18 to the semisimplification `ρ_x^{ss}`. Hypotheses (1)–(9) see only `ρ̄^{ss}` and `ρ|^{ss}_{G_{F_{v₀}}}`, and ordinarity passes to subquotients because the ordinary characters have distinct Hodge–Tate weights. Then add one sentence: `Π` is Steinberg at `v₀` (the generic constituent of its cuspidal support), so local–global compatibility with monodromy (PotentialAutomorphyInfrastructurePartII §0.3) makes `r_ι(Π)` a single Jordan block there. Hence `r_ι(Π)` is irreducible and `ρ_x = ρ_x^{ss}`.

## C01 — The description fixes no merge order with another open pull request that changes this roadmap and conflicts with this one

The description orders this pull request against the two earlier gap batches (#4811, #4856), but not against #4629 ("Divide the remaining large layers into sections"). #4629 also changes this roadmap's README: it rewrites the AutomorphicGaloisRepresentationsPartII AG2.6 citations, in lines this pull request does not touch. A three-way merge against `main` conflicts in two other files:

- in PotentialAutomorphyInfrastructurePartII, the Dependencies paragraph of Layer 1, which both pull requests edit;
- in HeegnerPointEulerSystems.

Neither pull request renumbers anything this roadmap cites: §8.18 is new here, and #4629 keeps §§8.1–8.16. A sentence saying which pull request is rebased on the other would be enough.

## N01 — The last Check of §13.8 (line 1814) speaks of "the cyclotomic hypothesis of … §8.18"

§8.18 now numbers its hypotheses, and the Check verifies (9) (and with it the order-`l` clause of (7)). Naming them would keep the Check apart from the cyclotomic clause of ModularityAndLanglandsExtensions §4.2, which the preceding Check discusses.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §11.6 steps (3)–(4) via PIIPartII §8.18 (changed; seeded sample) | `p = 5, r = 2`; `p = 7, r = 3`; a non-split point | `n = 4, 6`: `5 ∤ 4`, `7 ∤ 6`; `l = p ≥ 5 > 3`; `K_2 = K_0F_2` imaginary CM; `v₀ = ṽ_2`, `q ≡ 1 mod p`, residue characteristic `≠ p`; semisimplicity: no argument | R01; other clauses hold |
| (9) implies the order-`l` clause of (7), as §11.6 uses | `[G_{K_2} : G_{K_2(ζ_p)}]` divides `p − 1` | an order-`p` quotient of `s̄(G_{K_2})` restricts onto the normal subgroup of index prime to `p`, giving an order-`p` quotient there | true |
| nt26 Proposition 3.9, pp. 20–21 (seeded) | statement (1)–(4); proof | printed p. 20 (line 906), statement lines 933–938, proof to p. 21 (line 950); Tho24 Theorem 7.5 used at lines 961–966 | matches §11.6 |
| Contract paragraph (line 2421) = §8.18 (changed) | clause (5) for `n = 2`; the rest clause by clause | `ψε ⊕ ψ = ψε ⊗ (1 ⊕ ε^{−1})`, an unramified twist since `ε` is unramified at `v₀ ∤ l`; (1)–(4), (6)–(9) identical | same statement |
| th24 Theorem 7.5 locator | running heads | p. 44 (line 1939), proof p. 45 (line 1985); `F` CM, `n ≥ 1`, `p ≥ 5`, `p ∤ n`, `ρ` continuous; no (9) | locator right; §8.18 narrows to `n ≥ 2`, adds (9) and semisimplicity |
| §13.8 via §8.18 (changed) | `p = 5, r = 1`; `p = 7, r = 4` | `n = 6, 11`; `5 ∤ 6`, `7 ∤ 11`; `Sym^{n−1} r_π` irreducible, hence semisimple; auxiliary eigenvalues `−(α/β)^j`, `j = 0` gives `−1 ≠ 1` | true |
| §13.8 Check, (9) in the `PGL_2` case (changed subject) | `q = 7`, `a = b = 1` | `|PGL_2(𝔽_7)| = 336`; projective `k^×SL_2(𝔽_7)` has `168`; quotient by `SL_2` is `{±1}`, of order prime to 7 | true |
| §11.6 first Check (§8.18 Check cites the same fact) | `𝔽_7`, `q = 3`, `Φ = diag(1, 2)` | `3·{1, 1, 2, 4} = 3, 3, 6, 5`; none `1` | true |
| ModularityAndLanglandsExtensions §4.2 as template (changed bullet) | head line 2013 | `F(ζ_ℓ) ⊄ F^{ker ad}` clause present; primitivity; semisimple | template as cited |
| `symPowerEulerProduct_levelOne_entire` (headline, unchanged) | `k = 12`, `n = 1` | half-plane `Re s > 11/2 + 1`; elaborated type unchanged | stands |
| `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (headline, unchanged) | `N = 11`, `k = 2`, `n = 2` | half-plane `Re s > 2`; product over `p ∤ 11`; type unchanged | stands |

- Previous review (of another pull request's head): no findings, corrections or notes, so there is nothing to repair.
- Source locators checked against the text: 3 (th24 Theorem 7.5 and its proof; nt26 Proposition 3.9 and its proof). Of the seeded sample, only §11.6 lies in the change; the other 14 targets are untouched and unaffected.
- Supplier text opened at this head: PotentialAutomorphyInfrastructurePartII §§0.3, 8.7, 8.16, 8.18; ModularityAndLanglandsExtensions §4.2. Also opened at the heads of #4629 and #4856: PotentialAutomorphyInfrastructurePartII Layer 8 (no §8.18 there, so no id collision).
- Dependency check: `depcheck: 47 roadmaps, 198 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The added citation is of a roadmap on `main`, earlier in the merge order, revised in this same pull request.
- Elaboration of `Suggested.lean`: exit 0; `sorry` at lines 103 and 123 are the only warnings. The file is unchanged, so the elaborated signatures and the earlier one-tactic probe stand.
- Record: merge base and head have the same headings (none removed, retitled or added); no item removed.
- Pull request text: read against the head. Nothing in it is contradicted for this folder; the missing order is C01.
- Overlap check: read PotentialAutomorphyInfrastructurePartII (main, this head, the heads of #4629 and #4856), OrdinaryAutomorphicFormsAndModularityLiftingPartII and ModularityAndLanglandsExtensions. The one shared object is the auxiliary-place lifting theorem (th24 Theorem 7.5). Its owner is PotentialAutomorphyInfrastructurePartII §8.18; no other roadmap, on `main` or open, states it.
- Downstream use (the changed interface only): §11.6 step (3), 12 clauses:
  - `F` imaginary CM → `K_2` (§11.1);
  - `n ≥ 2`, `l > 3`, `l ∤ n` → §11.1;
  - `ρ` semisimple → none (R01);
  - (1) → the `𝒢_n`-valued point;
  - (2) → `S_{F_2} ∪ {v_2}`;
  - (3) → the crystalline ordinary quotient (§11.4; PIIPartII §8.14);
  - (4) → §11.3;
  - (5)–(6) → step (2) and §6.9;
  - (7) → PIIPartII §7.15 and the §11.6 statement;
  - (8) → the place above `v_a` (§11.1);
  - (9) → the §11.6 statement.

Source independence: changed passages only. 5 passages compared with 2 sources (th24 Theorem 7.5 and the proof on p. 45; nt26 proof of Proposition 3.9, p. 21); nothing is shared beyond the hypothesis list that the mathematics forces. The largest share is nt26, 50 of 95 key-cited locators. No layer is added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 11–13 prove Newton–Thorne 2026 (symmetric power functoriality for Hilbert modular forms). §§11.6 and 13.8 use Thorne 2024 Theorem 7.5, the Allen–Newton–Thorne lifting theorem with an unobstructed auxiliary place, now through PotentialAutomorphyInfrastructurePartII §8.18. Layer 14 gives Newton–Thorne 2021 Theorems A, B and E. This rests on nt26 and th24 as read.

## Not verifiable

- Allen–Newton–Thorne 2020 Theorem 6.1: not in the manifest; read only through th24's statement that Theorem 7.5 is identical to it apart from the replaced clause.
- Whether the published pagination of th24 and nt26 matches the arXiv pages cited: only the arXiv texts were read.
- bbm82 Théorème 3.1.1 and kw09 Proposition 9.3: cited by locator only; untouched by the change.

Automatic checks set aside as false positives: the check that a pull request changes no file outside its roadmap folder, rerun by hand without the list of folders this pull request owns, reported the 30 other roadmap folders it adds or revises as outside changes; all 30 are this pull request's own folders, each reviewed on its own, so nothing lies outside it.

## Source issues

- none

## For the human reviewers

- The board's plan for this roadmap declares 14 supplier gaps. After this change the README uses 4 (drinfeld-steinberg-detection, artinian-crystalline-quotients, tensor-taylor-wiles-primes, formal-torus-patching). `gap:auxiliary-place-reducible-lifting` is now closed by PotentialAutomorphyInfrastructurePartII §8.18 but is still listed in the plan.
