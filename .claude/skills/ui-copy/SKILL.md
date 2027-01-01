---
name: ui-copy
description: Write and review the on-screen text (copy) of Mário's apps and mockups in pt-PT - buttons, tabs, labels, placeholders, hints and instructions, status lines, empty states, toasts, confirmations, errors, tooltips and notification or email lines. Use whenever a change adds or edits text the user sees (app code, API messages, email templates, mockups), or when the user says "texto", "copy", "frase", "como deve dizer", "está mal escrito", "parece IA".
---

# UI copy (pt-PT)

The text on screen is short, formal and concrete. It says what happens, where, and what to do, and
nothing else. These rules hold in the app code, in API messages, in emails and in mockups. Mockups
follow them too: their text becomes the app's text.

## In FlyAVG

- Visible text lives in `flyavg-app`, in `src/shared/i18n/locales/`, always in `pt` and `en` in the same
  change. These rules are for `pt`; `en` says the same thing, as short. Keys and namespaces follow the app's
  code skill.
- `flyavg-api` returns codes and short English messages, never text for the person. Its emails are the
  exception.
- The screens that exist use sentence case in buttons and titles ("Voltar ao início"). Follow them instead
  of Title Case until Mário asks to change them all.

## Always

- **pt-PT, formal register.** Imperative in the formal form ("Crie", "Escolha", "Clique") and "o seu", "a
  sua". Never "tu", never "você". Prefer gender-neutral forms ("Boas-vindas", "peça um convite").
- **Title Case** in buttons, tabs, menus, window and section titles, table headers, labels, badges and
  filters: each word capitalised, short words (de, do, da, e, em, para, o, a, com) lower case unless
  first. Sentences, hints and descriptions stay in normal case. Follow the neighbouring screens when
  they already differ.
- **One idea per sentence, ending with a full stop.** No em or en dashes, no "·" joining ideas inside a
  sentence (it only separates metadata: "Há 2 min · Backlog"), no angle quotes, no curly quotes.
- **A label on an entity says what it is,** not its effect elsewhere. Use the business word from the
  ticket, and grep the app before introducing a new one.
- **Vocabulary:** "lugar", not "sítio". Empty table cell is "-". Codes and names as the product writes
  them (PRT-46).
- **Words Mário corrected:** "Adicionar" (Adicionar a uma Tarefa), never "Pôr"; "Sem Alterações Há 6
  Meses", never "sem mexer".
- **Tooltip and aria-label say the same words.** A toggle that shows or hides rows is "Expandir" and
  "Recolher" (Expandir o Épico, Recolher o Grupo), never "Abrir" and "Fechar", which mean opening a
  window or a page. Two actions on one row never share a verb: the row opens the épico's window, the
  arrow is "Abrir a Página do Épico".

## Never

- Phrases that sound like AI or marketing ("o ponto cego clássico", "tudo num só lugar", "vive aqui").
- Text that reinforces or explains the product concept ("Uma só conta serve todos os produtos").
  What Mário says in a conversation is not screen text.
- Hints that explain internal rules or repeat what the screen already shows.
- Client names in other products or their demos.

## Copy types

| Type | Pattern | Example |
|---|---|---|
| Button, action | Verb + object, Title Case | Marcar Todas como Lidas, Abrir Item, Guardar Versão |
| Icon-only button | Tooltip with the action | Preferências, Marcar como Lida |
| Placeholder | "Ex.:" + a concrete example, never the label again | Ex.: PRT-12 ou faturas |
| Instruction, how-to hint | A full sentence that names the mode or state and the exact place on screen | Para voltar ao modo leitura, basta clicar fora da caixa da descrição. |
| Status line | State + time, no subject | A guardar… / Guardado às 10:42. |
| Empty state | Title that says it is empty + one line on what appears here | Sem notificações. Menções, comentários e respostas aparecem aqui. |
| Toast | The fact, past participle, short; an undo action when it can be undone | Item atualizado. [Anular] |
| Confirmation | Question title + the consequence in the future tense + buttons that name the action | Apagar o objetivo? As linhas ficarão sem objetivo. [Cancelar] [Apagar] ("será removido", not "é removido") |
| Error (app or API) | What failed + what to do, no codes or stack terms | Este módulo está desativado neste projeto. |
| Notification line | Who + what they did, then where | Rita Lopes mencionou-o num comentário · PRT-46 |
| Email reason | Why this email arrived + how to change it | Recebe este email porque não viu a notificação na aplicação em 5 minutos. Mudar as preferências. |
| Field description | Only when it says something the label does not | Quando o põem como responsável. |

## Instructions and hints

An instruction tells the person how to do something they cannot see on the screen. Write it complete:

- name the **mode or state** they reach ("modo leitura", "modo edição"), not a shortened word ("à leitura");
- name the **exact place** they act on ("fora da caixa da descrição"), not a vague one ("fora");
- open with the goal when it helps ("Para voltar ao modo leitura, ..."), and use "basta" for a single step.

Wrong: "Clique fora para voltar à leitura." Right: "Para voltar ao modo leitura, basta clicar fora da
caixa da descrição."

## Check before delivering

```bash
perl -CSD -ne 'print "$ARGV:$.: $_" if /[\x{2013}\x{2014}\x{AB}\x{BB}]|\bvocê\b|\bsítio\b/' <files>
```

prints nothing. Then read each new string aloud against the table above.
