# Skill provenance and retention

Purpose: Record the public skill boundary and the current ownership and source
location of the internal Jido methods.

Last reviewed: 2026-12-06

## Public package

See the [skill index](../../skills/README.md) for the two public Agent
Skills. Jido covers agents built with the v3+ SDK. Elixir covers Elixir
development and includes the former standalone design review method.

The [former general-work Jido workflow](../archive/jido-work/workflow.md)
and its methods are archived with their source notices.

## Historical general-work ownership

| Internal Kata | Retained detailed methods |
| --- | --- |
| Understand | `kata-understand`, diagnosis from `kata-debug`, `kata-sitrep` |
| Shape | `kata-idea`, `kata-roadmap`, `kata-scope`, `kata-plan` |
| Lead | `kata-delegate` |
| Work | `kata-work`, repair from `kata-debug`, `kata-docs`, `kata-showme`, `kata-technical-writing` |
| Verify | `kata-verify`, `kata-security` |
| Improve | `kata-maintain-skill`, `kata-write-skill` |
| Ship | `kata-shipit` |
| Close | `kata-closeout` |
| Dojo | `kata-dojo`, explicit request only |

The [attribution register](attribution.md) records adapted sources and required
license notices. Each notice remains beside its detailed internal method.

## Historical domain methods

The earlier general package excluded these Elixir-specific methods:

- Jido SDK build guidance from `kata-build-jido`;
- Elixir and OTP design review from `kata-ex-design-review`;
- Elixir quality analysis from `kata-ex-quality`; and
- Elixir library documentation guidance from `kata-technical-writing`.

The pre-consolidation source is retained in the owner's `kata_bkp` copy and in
Git history. A separate domain repository can import that source with its
licenses and provenance after an owner decision.

## Admission rule

Keep public entry points at `jido` and `elixir`. Put supporting methods
under the skill that owns the result. Each skill keeps the authority of
the user's request when it applies a method.
