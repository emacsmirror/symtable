;; -*- mode: lisp-data; lexical-binding: t -*-

;; hash table where:
;;   key = package
;; value = list of callables

(h* 'smart-bar      '(sb/this sb/that)
    'smart-foo      '(smart-foo-this
                      smart-foo-that
                      smart-foo--helper)
    'smart-foo-plus '(smart-foo-plus-these
                      smart-foo-plus--these)
    ;; The below are from actual packages
    'smart-forward  '(smart-forward
                      smart-backward
                      smart-down
                      smart-up)
    'xht            '(h-each h--each h= h== h* h-lmap h--lmap
                      h-pop h-pop! h-pop-random h-pop-random!
                      xht-do xht--init-size global-xht-fontify-mode)
    'dash           '(-> ->> --> -map --map -each --each dash--numbers<=
                         -cons* !cons !cdr global-dash-fontify-mode)
    'llama          '(## llama llama--maybe-face llama--match-and-fontify
                         llama-fontify-mode global-llama-fontify-mode))
