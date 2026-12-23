# 0004: Members and guests share one player model

**Status:** accepted, 2026-12-23

Match results point to a `player` of the group, never to a user. A guest is a player without a user. Associating a guest with an account sets `linked_to_player_id` on the guest; results are not rewritten and every read resolves the link.

**Consequences:** undoing an association is clearing one column. A guest cannot be linked to a member who played in one of the same matches.
