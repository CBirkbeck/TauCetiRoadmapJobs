# Review of MappingClassGroupsAndCanonicalRepresentations (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. The change replaces the declared gap for the tame specialization surjection with citations of the new InverseGaloisAndArithmeticFundamentalGroups §IG.1.5. That section states the surjection in the setting and generality that step 5 of §5.10 uses (every relative dimension, a relative strict normal crossings boundary, compatible with the prime-to-`p` identification), and its examples were recomputed. There is no finding. Two small corrections (worker-only line numbers in the Klevdal–Patrikis locators, one in the rewritten passages and one for the same pattern in untouched text), one format note and one question on untouched text; nothing is left for a human to decide.

## C01 — Two locators in the rewritten passages are line numbers of a text extraction, which no reader of Klevdal–Patrikis can follow

The rewritten InverseGaloisAndArithmeticFundamentalGroups contract (lines 3303–3304) cites "§5.2, footnote 3, KP20 line 549, and its use in §6.2, KP20 line 761". Step 5 of §5.10, which the change rewrites, ends "(Klevdal–Patrikis, §6.2, KP20 line 761)" (line 1620). A reader holding the paper has no such lines. The section and footnote numbers already locate the passages: footnote 3 is on p. 13, and the proof of Theorem 1.2 in §6.2 is on p. 19 of arXiv v2. Deleting ", KP20 line 549" and both ", KP20 line 761" leaves correct locators.

## C02 — Untouched text: README, Layers 1–12 and the supplier contracts: 62 further lines cite sources by extraction line number

Examples are "KP20 line 62" in the statement of §5.10 (line 1571), "EG18 line 410" in its step 4 (line 1612) and "LL22 lines 1908–1911" in §5.11 (line 1665). There are 62 such lines across seventeen sources. In each one the theorem, section or page given beside it is the locator a reader can use. Dropping the line numbers is a matter for a separate pull request.

## N01 — The `*Needs:*` line of §5.10 (lines 1622–1623) names InverseGaloisAndArithmeticFundamentalGroups twice, "§IG.1.5; … §IG.1.3"

The Layer 5 Dependencies already combines them as "§§IG.1.3 and IG.1.5", and the Needs line would read the same way.

## Questions for the author

- Untouched text, §5.10 step 5: which input carries `G`-cohomological rigidity of the companions from `X_s̄` to the geometric generic fibre? The surjection of §IG.1.5 preserves the image, so it carries the Zariski closure, `G`-irreducibility and pairwise non-conjugacy (Klevdal–Patrikis, §6.2, p. 19). Membership of `S(G, h)` also needs `H¹(X, j_{!*} ad) = 0` on the generic side. That needs this group to specialize, for a tame lisse sheaf along a relative strict normal crossings boundary, and the `*Needs:*` line names no section that states it. What stopped me: I did not search every supplier's sections for such a specialization statement, and the passage predates the change.

## Previous findings

The previous review (of `9acc4f0`) had no finding and no outstanding small correction. Its question on the sign in Farb–Margalit, Proposition 6.3 (§0.3) concerns untouched text the change does not affect. It stays open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| IG contract, surjection `π₁^ét(U_η̄) → π₁^t(U_s̄)` (changed, lines 3299–3306) | ordinary `E` over `ℤ_p^{ur}`, `U = X` | pro-`p` quotients `ℤ_p²` → `ℤ_p`; surjective, kernel `≅ ℤ_p`; IG §IG.1.5 Check gives the same over the completion | true; both bases strictly henselian DVRs | none |
| same, relative dimension 2 | `ℙ²_R` minus three lines in relative general position | `Ẑ(1)²` → `∏_{ℓ≠p} ℤ_ℓ(1)²`; surjective, kernel `ℤ_p(1)²`, prime-to-`p` parts equal | true; "every relative dimension" is needed by §5.10 | none |
| same, relative SNC hypothesis (negative control) | IG's `V(x)+V(y)+V(x−y−tz)` over `ℂ[[t]]` | generic group abelian `Ẑ(1)²`; special prime-to-`p` group free of rank 2, nonabelian; no surjection exists | hypothesis needed; kept via "setting of §IG.1.3" | none |
| same, residue characteristic zero | `p = 1` | tame group = full group; `sp^t` = the §IG.1.3 isomorphism | matches IG's first Check | none |
| §5.10 step 5 route (changed) | tame companion with image `Γ ⊂ G(ℚ̄_{λ′})`; Artin–Schreier `ℤ/p` character of ordinary `E_s̄` | pullback along a surjection has image `Γ`, same Zariski closure. The `ℤ/p` character stays nontrivial, which the prime-to-`p` identification alone cannot see. | surjection is exactly what KP20 §6.2 uses (p. 19) | none |
| §5.10 step 5, tameness needed to pull back | `λ′ ∤ p` | wild inertia pro-`p`; `G(O_{λ′})` virtually pro-`ℓ′`, so its image is finite; step 3 makes it trivial; factors through `π₁^t` | route well defined | none |
| §5.10 statement (sampled; statement unchanged) | KP20 Theorem 1.2 (p. 2); `𝔾_m`, monodromy `2` | hypotheses identical (connected smooth quasi-projective, split reductive over `ℤ`, irreducible, rigid, quasi-unipotent, finite abelian image). Counter-check: rigid, `H¹ = 0`, not quasi-unipotent, `1/2` non-integral | true as written; Check consistent | none |
| Scope sentence, Needs, Layer 5 Dependencies (changed) | resolution at this head | §IG.1.5 at IG README line 1177, bold label *Tame specialization onto the tame group*; §IG.1.2 line 655; relative-boundary item line 928; IG names this consumer at line 7268 | resolves; no cycle | N01 only |

- Source locators checked against the text: 3 (KP20 Theorem 1.2 at lines 62–74; §5.2 footnote 3 at line 549, p. 13; §6.2 proof of Theorem 1.2 at lines 760–769, p. 19); all support the changed sentences. The other fourteen sampled targets lie in text the change neither touches nor affects; they stand as in earlier reviews.
- Cross-roadmap citations resolved: InverseGaloisAndArithmeticFundamentalGroups §§IG.1.2, IG.1.3 (relative-boundary item), IG.1.5 at this head; IG is on main and earlier in the merge order. Only this pull request adds an §IG.1.5. IG cites this roadmap only in its Downstream consumers.
- Ownership: on main, LefschetzPencilsAndVanishingCycles, DeligneWeightsAndPurity and PotentialAutomorphyDworkMotivesPartII all cite IG §IG.1.3 for tame specialization. No second owner of the surjection exists.
- Record: README at `7d85c93` against this head. No layer or item removed, retitled or renumbered. The replaced text was a contract paragraph and a gap token, not a layer item. Remaining declared gaps (`curve-companions`, `local-system-direct-images`) still stated at lines 3263 and 3358. The board's design plan still lists the closed `tame-specialization` gap; the README no longer uses it.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since the merge base): six `declaration uses sorry` warnings (lines 202, 219, 234, 250, 259, 272), nothing else. No `set_option`. The bare `import Mathlib` is a point of form only.
- Automatic checks: all passed. The one unresolved-name lead (`StableCurves.Mbar`, line 3235, untouched) resolves to SchemeAndStackFoundations §4.15 on main.
- Files changed outside the pull request's own folders: none. Pull request text read against this head: no sentence contradicted. No supplier is added or dropped for this roadmap: IG was already one. The downstream-use check is not run in a review of a change.

Overlap check: read SurfaceGroupCharacterVarieties (main and open head), MordellLawrenceVenkatesh, TeichmullerGeometry and SurfaceBundlesAndMappingClassGroupsOfSpheres (open). None states a specialization of fundamental groups. The tame specialization surjection has one owner, InverseGaloisAndArithmeticFundamentalGroups §IG.1.5. The open revisions that change this roadmap conflict with this pull request only in other folders. Nothing shared.

Source independence: changed passages only. 3 passages (§5.10 step 5, the scope sentence, the IG contract paragraph) compared with 1 source (KP20 footnote 3 and §6.2), none shared beyond the standard phrase "pull back along the tame specialization". Largest share LL24, about 106 of about 190 locators. Contents not re-compared: no layer added, removed or reordered.

Research link: the headline targets are the main theorems of Landesman–Litt, *Canonical representations of surface groups* (2024): finiteness for `r² < g + 1`, the Putman–Wieland results and arithmetic finite monodromy. §5.10, the passage changed here, is Klevdal–Patrikis 2020 (Theorem 1.2), extending Esnault–Groechenig 2018. This rests on the README's references and on LL24 and KP20 as read.

## Not verifiable

- Farb–Margalit, Proposition 6.3 (§0.3, untouched): cited by locator only, text not read; hence the earlier question.
- Lieblich–Olsson, Corollary A.12, and SGA 1, Exposé XIII, §2.10 (the sources of §IG.1.5, a section of another roadmap): not opened here. The surjection's statement was checked against KP20's use of it and on the instances above.

## Source issues

- none

## For the human reviewers

- none
