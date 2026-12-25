# FIX-PKG-SimultaneousArithmeticRealizationPartII~3

This round repairs the review REV-PKG-SimultaneousArithmeticRealizationPartII~2: one finding (F01, P2), no small corrections and one format note (N01). Only `packages/SimultaneousArithmeticRealizationPartII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged.

## F01 (P2) — applied

The finding is right. SimultaneousFeasibilityOfPricesPartIII now has an open roadmap pull request: it is listed in the brief's open pull requests, and the section check reads it at head cd8f9a2. The reason the earlier round gave for leaving these citations bare (the roadmap had no pull request) no longer holds.

I read that head and confirmed what this roadmap uses:
- §1.3 defines trampolines, and (b) is the bounce with err = ℓ + 3ε.
- §2.4 defines machines, Works (1)–(11), Forward(α, c) at fee (|t| + |b|)·c, and Active(α, c).
- §4.13(f)(i)–(ii) gives the trampoline (…, vol α, ψ, 2φ) and the error ψ + 6φ under Works with φ ≥ 0.

Old → new:
- "SimultaneousFeasibilityOfPricesPartIII 1.3" → "SimultaneousFeasibilityOfPricesPartIII §1.3" on the needs lines of 3.6 and 3.7 and in the Layer 3 Dependencies.
- "SimultaneousFeasibilityOfPricesPartIII 2.4" → "SimultaneousFeasibilityOfPricesPartIII §2.4" on the needs line of 4.13 and in the Layer 4 Dependencies.
- Conventions: "these three roadmaps and SimultaneousFeasibilityOfPricesPartIII are written as …" → "these three roadmaps are written as …".

The same pattern elsewhere:
- The 3.7 entry in the Layer 3 Dependencies did not list SimultaneousFeasibilityOfPricesPartIII, although 3.7's needs line does. It also left out ActivationOfProjectedProducts 3.8, 4.11 and 5.13 from that line. It now lists all of the needs line's items: "3.7 needs 3.6, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.11, ActivationOfProjectedProducts 5.13, ActivationOfProjectedProductsPartII 2.6, …4.15, …4.16 and SimultaneousFeasibilityOfPricesPartIII §1.3". This adds no new edge, since each item was already on the needs line.
- Every other citation of SimultaneousFeasibilityOfPricesPartIII in the README already had its sign: 3.6(b), 3.7(b) and its route, the remark closing 4.13, comparison item 3, Scope and ownership, the contracts, and the Conventions bullet listing its ids.
- No bare id of that roadmap remains (`grep "SimultaneousFeasibilityOfPricesPartIII [0-9]"` finds nothing).

## N01 (format note) — applied

In the opening of 3.9, "the sites cen, span, hop, trimSite, fuelSite and burner" became "the centres cen, the widths span, the vectors hop and the sites trimSite, fuelSite and burner".

This matches how 3.9(a) and its Check use these objects:
- cen(i, c) is the centre of a box;
- span(c) is its width;
- hop(i) is a vector (Notation: "hop(i) is the vector of SimultaneousArithmeticRealization §2.11").

No statement changed.

## Checks

- **Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartII/Suggested.lean`, run from the content checkout: exit status 0, no message. The file is unchanged and declares nothing, so there was no `#check @name` comparison to make.
- **Dependency check** (edited README):

      depcheck: 124 roadmaps, 566 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Section check** (edited README):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2)
      sections: 0 finding(s) against 4bfd3a00cbd5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  The signed citations of SimultaneousFeasibilityOfPricesPartIII now resolve at its open head.
- **Citations** (`roadmaps resolve`): the same three leads as before. They are the bare-cited suppliers SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, which have no text in the repository. The earlier round settled them as not actionable, and the review left them to the maintainers.
- Gate failures listed in the brief: none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head cd8f9a2 | yes | 3.6(b) uses the bounce of (w, f, g, 0, 0, err): p_τ(A + f@1) + 0·rate ≤ p_(τ+{w})(A + f + w@0 + g@1) + err, for root(w) ∉ roots τ and τ good for A + f |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head cd8f9a2 | yes | the trampoline's six clauses (liveness, copy at fee c, forward/up/down at fee ε, activation) and (b) err = ℓ + 3ε |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, open head cd8f9a2 | yes | machine data (Typed, dummy, fuel, delay, T); Works (1)–(11); Forward at fee (\|t\| + \|b\|)·c with fuel at delay·b; Active |
| Layer 3 Dependencies (3.6, 3.7) | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes | yes | as for 3.6 and 3.7 |
| Layer 4 Dependencies (4.13) | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes | yes | as for 4.13 |
| 3.9 (opening) | SimultaneousArithmeticRealization §2.11 | draft only (board design, not accepted) | yes | cen, span, hop, trimSite, fuelSite, burner. The citation and its form are unchanged; only the description of the objects changed (N01) |

## Adversarial pass on the changed text

The statements did not change, only the citation form, one Dependencies entry and a description. The table recomputes each use of the cited sections.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6(b) via §1.3 bounce | m = 0, b = 0 | m·rate(fuel) = 0; the test is A + f + w@0 + g@(1 + 0) = A + f + w@0 + g@1 | matches 3.6(b)'s inequality H_τ(A; f) ≤ H_(τ+{w})(A + w@0; g) + err | none |
| 3.7(b) via §1.3(b) | ℓ = xCap − val, ε = η·xCap | err = ℓ + 3ε = (xCap − val) + 3η·xCap | equals 3.7(b)'s error | none |
| 3.7(c) at η = 2b, b = 1/2 | ε = xCap | err = (xCap − val) + 3·xCap | the 3.7(c) form (xCap − val) + 6b·xCap at b = 1/2 | none |
| 4.13(d) against §2.4 Forward | t = 1, b = 0; t = 1, b = 1 | fee (\|t\| + \|b\|)·s^8·vol a = s^8·vol a; 2·s^8·vol a | Forward(a, s^8·vol a) in §2.4's normalisation | none |
| 4.13 remark via §4.13(f) | φ = s^8·vol a, ψ = 2·vol(a)/N; vol a = 0 | ψ + 6φ = 2·vol(a)/N + 6·s^8·vol a; at vol a = 0 both are 0 | agrees with (f)(ii) | none |
| §2.4 Works (4) for spring(a) | vol a = 0 | rate(spring a) = vol a = 0 (4.12(a)) | consistent with (4), rate(dummy α) = vol α | none |
| 3.9 opening (N01) | 3.9(a) arithmetic | \|cen\| ≤ 2M is a bound on a point, span ≥ ε a width, hop(i)/v the centre of fuelSite(i) | the description "centres, widths, vectors" fits every use; only trimSite, fuelSite and burner are sets of points | wording |
| Layer 3 Dependencies, 3.7 entry | compared item by item with 3.7's needs line | 8 items on the needs line; 4 before the change, 8 after | agree | entry completed |

## Beyond the filed text

Nothing added. The only new text is in the 3.7 Dependencies entry, and it repeats items from 3.7's own needs line.

## Doubts about the filed text

None.

## For the maintainer

- No id or name that other roadmaps cite changed.
- The citations of SimultaneousFeasibilityOfPricesPartIII are now signed, so the scheduler reads them as edges to that roadmap's §1.3 and §2.4 at its open pull request. That roadmap is earlier in `ORDER.txt`, and the dependency check shows no UPWARD line.
- The other three bare-cited suppliers (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII) are unchanged and remain the maintainers' decision. When each gains a content pull request, sign its citations in the same way and rerun the section check.
- Ownership against open work: the brief gave the open pull requests' files through the `roadmaps` tools. SimultaneousFeasibilityOfPricesPartIII was read at its head (#8736). Ownership was not otherwise re-examined, since this round adds no construction.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Owned elsewhere (SF-III = SimultaneousFeasibilityOfPricesPartIII §3 trampolines, §4 machines) | Conventions, "The family and the numbering of its suppliers" | same. The citations follow the ids that roadmap's text gives, §1.3 and §2.4, and now carry the section sign. The sentence on bare citations no longer names this roadmap |
| §6 Lessons on entropy at a foot | 3.6 | same statement; only the needs line changed (sign) |
| §7 The return trip | 3.7 | same statement; only the needs line changed (sign) and its Dependencies entry was completed |
| §9 The hop problem, warm tables and the table fee | 3.9, opening sentence | reworded (N01: cen, span, hop described as centres, widths and vectors); statements (a)–(e) same |
| §13 The translation machine | 4.13 | same statement; only the needs line changed (sign) |
