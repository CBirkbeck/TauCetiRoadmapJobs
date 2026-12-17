# Review of IntegralIwasawaTheory (pull request #6704 at cdbdb5a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `c6f779a`, and of the title and description against this head. The route of §12.3a now takes the absence of nonzero finite submodules from §2.6, which proves it, and its *Needs:* line lists §2.6; the description now names the two family roadmaps on `main` that state what §§10.5a and 12.3a state. Both small corrections of the previous review are repaired, and the title and description agree with the head. Accepted, with no finding and no small correction; the two format notes of the previous review stand and are repeated, neither blocking. One question is left for the human reviewers: the host of the Kolster 2009 notes.

## N01 — The two new target names are in code font but declared nowhere

`twistedSplit_coinvariants` (§10.5a, line 1676) and `oddPrime_specialValueEuler_abelian` (§12.3a, line 1926) are not declared in `Suggested.lean`. The README writes its neighbouring targets the same way (`twistedRamified_coinvariants`, `oddPrime_specialValueEuler`), so writing them in prose is the author's call.

## N02 — Two *Needs:* lines omit an input their text uses

The first Check of §10.5a uses §3.1, which its *Needs:* line (line 1687) does not list (it could be marked as used by the Check only). The passage to `E(μ_p)` in §12.3a uses restriction for an extension of degree prime to p (ProfiniteCohomology Layer 6); its *Needs:* line (line 1938) does not name that layer, and Layer 12's Dependencies name it only for §12.7.

## Previous findings

The previous review, of `c6f779a`, had no finding (R). Its other remarks:

- C01 — repaired: "§10.4 for the Euler quotient, §2.6 for the absence of nonzero finite submodules, which passes from `𝔛_S(E⁺_∞)` to `X_ψ` because ψ has order prime to p"; *Needs:* "§§2.6, 10.4, 10.5, 12.1, 12.3".
- C02 — repaired: the description's paragraph "What it leaves for the rest" now ends with the sentences on UniformWildKernelBounds 1.1 (§10.5a for odd ℓ) and BernoulliBoundsForClassGroupEigenspaces 12.1 (§12.3a for degree prime to p).
- N01 — not repaired: both names are still in code font and undeclared; repeated above as a format note.
- N02 — not repaired: both *Needs:* lines are as before apart from the added §2.6; repeated above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §12.3a route, "§2.6 for the absence of nonzero finite submodules" | §2.6 at `K=E⁺`, any finite `S⊇S_p∪S_∞` | `cyclotomic_weakLeopoldt` holds for every K, p; `weakLeopoldt_iff` then gives `𝔛_S(K_∞)` finitely generated with no nonzero finite Λ-submodule (line 427) | §2.6 concludes it; §10.4 (line 1637) only assumes it | none |
| §12.3a route, passage "from `𝔛_S(E⁺_∞)` to `X_ψ`" | ψ of order prime to p, `G=Gal(E⁺/F)`, `#G` prime to p | `e_ψ∈O_ψ[G]`; `X_ψ=X⊗O_ψ` (§12.1, line 1877) equals `e_ψ(𝔛⊗O_ψ)`, a Λ-direct summand; a finite submodule of a summand is one of `𝔛⊗O_ψ≅𝔛^{d_ψ}`, so zero | holds | none |
| same, negative control | ψ of order p | no integral idempotent; quotient and eigenspace differ (§12.1: "agree after inverting p"); the clause "because ψ has order prime to p" is needed | hypothesis used correctly | none |
| §12.3a, `X_ψ(−n)^Γ=0` via §10.4 | M=`X_ψ` torsion with no nonzero finite submodule, `f(u^n−1)≠0` | §10.4: invariants finite; a finite Γ-invariant subgroup of the twist is a finite Λ-submodule, so 0; coinvariant order `#O/(f(u^n−1))` | consistent with the statement (line 1934) | none |
| §12.3a *Needs:* line | items against the route | route uses §§2.6, 10.4, 10.5, 12.1, 12.3 and `L_S(1−n,χ)`; the line lists exactly these plus LFunctions Layer 5; §2.6 is in Layer 2, earlier than Layer 12 | no forward edge, no cycle | N02 (restriction) |

The rows of the previous review for the untouched statements (§10.5a and the statement, Checks and sources of §12.3a) stand as in the previous review, of `c6f779a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.3a | LFunctions Layer 5 | yes, on main: "Layer 5: finite-order Hecke L-functions", §5.5 continuation | yes: `L_S(1−n,χ)` for a finite-order character | unchanged citation; LFunctions is directly before this roadmap in the merge order |

- Changed lines read: 2 (README lines 1936 and 1938). Internal citations resolved: §2.6 (line 425), §10.4 (line 1629), §12.1 (line 1875). Cross-roadmap citations resolved: 1 (table above). No source locator is added or changed.
- Against #3027 at its head `5181fd7`: the README differs by this repair and by what `main` has added since (§4.6, §12.7, two consumer paragraphs, two Dependencies sentences); against `main` the folder changes by 52 lines in the README alone, 2 headings added and none removed, so the description's sentences on this folder ("2 sections (§§10.5a, 12.3a)"; "cites §2.6, rather than §10.4 … and its `*Needs:*` line adds that section"; "merged with `main`'s changes, without conflict") hold.
- Title and description counts recomputed: 5+3+2+9 = 19 sections in twelve roadmaps; three more with changed citations, 15 folders in all; thirteen roadmaps named as differing from #3027; two `Suggested.lean` files change (DeformationAndDerivedPatchingAlgebra, VonNeumannAlgebras). The pull request changes nothing outside those folders.
- §12.3a is added by this pull request and by #3027 with the same text; the description says that #3027 drops these files once this part is on `main`, so no renumbering arises (the second to merge would otherwise renumber its addition and its citations).
- Automatic checks: all passed; the note on the bare `import Mathlib` is not a remark.
- Elaboration: `lake env lean TauCetiRoadmap/IntegralIwasawaTheory/Suggested.lean` gives 16 `sorry` warnings and no error; no `set_option`. `Suggested.lean` is unchanged, so no signature was compared again.
- Dependency check: `depcheck: 39 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Seeded sample: of the fifteen targets, 2.6 falls in what the change cites and was read (statement and both proofs, lines 425–431); the other fourteen lie in untouched text the change does not affect.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared with the changed passage. As in the previous review, UniformWildKernelBounds 1.1 and BernoulliBoundsForClassGroupEigenspaces 12.1 are consumers that state §§10.5a and 12.3a on `main`; owner IntegralIwasawaTheory, and the description now says so.

Source independence: changed passages only. 0 passages compared with sources: the one changed clause and the *Needs:* line cite sections of this README only and add no source wording or locator. Largest share in the README: Dasgupta–Kakde, about 58 of about 300 locator citations. Contents not compared: no layer added, removed or reordered.

Research link: §10.5a is Schneider's identification (1979, §6 Lemma 1) of `Ш` groups and étale wild kernels with twisted coinvariants of the split Iwasawa module, used by Kolster–Movahhedi (2000, §3) for capitulation. §12.3a is the cohomological Lichtenbaum formula for abelian characters of order prime to p from Wiles's main conjecture (Kolster 2009, Theorem 3.3). Rests on the README's sources, read there.

Scope: mainstream mathematics — number theory (Iwasawa theory); the diff is a repair and adds no target. The added sections state Schneider, Math. Z. 168 (1979), and Kolster–Movahhedi, Ann. Inst. Fourier 50 (2000), venues read from the GDZ and Numdam files; no cited author matches the pull request's author; they serve ArithmeticKTheory §6.9.

## Not verifiable

- none.

## Source issues

- **Misprint** in Kolster 2009 at Lecture 2, §3, the reformulation after Proposition 3.2, p. 14: the source says the reformulated equality holds provided χ differs from ω^n; it should be provided χ differs from ω^{−n}, since χ=ψω^{−n} and the excluded case is ψ=1; affects nothing.

## For the human reviewers

- §12.3a rests on Kolster 2009, Theorem 3.3 (p. 15). The README's reference entry calls the file "Author notes", but it is hosted on the Maine–Québec conference site (maine-quebec.mat.ulaval.ca), not on the author's page. Whether that host is a legal place is yours to decide.
