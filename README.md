# Linked Lists

Ruby implementation of a singly linked list from
[The Odin Project – Linked Lists lesson](https://www.theodinproject.com/lessons/ruby-linked-lists).

## Files

- `lib/linked_list/node.rb` – `Node` class with `#value` and `#next_node`
- `lib/linked_list.rb` – `LinkedList` class with all required methods plus the
  extra-credit `#insert_at` and `#remove_at`
- `main.rb` – smoke test that builds the sample list and prints it

## Run

```bash
ruby main.rb
```

Expected output:

```
( dog ) -> ( cat ) -> ( parrot ) -> ( hamster ) -> ( snake ) -> ( turtle ) -> nil
```