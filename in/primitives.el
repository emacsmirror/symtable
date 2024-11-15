;; -*- mode: lisp-data; lexical-binding: t -*-

;; hash table where:
;;   key = package
;; value = list of callables

;; Here we produce a list of functions
;; defined by the "package" EMACS-PRIMITIVES

(h* 'EMACS-PRIMITIVES
    (let (prims)
      (mapatoms
       (lambda (symbol)
         (and (functionp symbol)
              (subr-primitive-p (symbol-function symbol))
              (push symbol prims))))
      (sort prims #'string<)))
