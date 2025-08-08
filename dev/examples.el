;;; examples.el --- Examples/tests for SymTable  -*- lexical-binding: t -*-

;; SPDX-FileCopyrightText: © flandrew <https://flandrew.srht.site/listful>

;; SPDX-License-Identifier: GPL-3.0-or-later

;; This file is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published
;; by the Free Software Foundation, either version 3 of the License,
;; or (at your option) any later version.
;;
;; This file is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this file. If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; Examples-slash-regression-tests for SymTable functions.

;;;; Running the tests
;;
;;;;; From here
;;
;; To interactively run all examples as tests:
;;
;; 1. (eval-buffer)          ;<--C-x C-e
;;
;; 2. then either:
;;       M-x symtable-dev-run-all-tests
;;    or:
;;       M-x ert             ; then add:  "^symtable.*"
;;    or:
;;      (ert "^symtable.*")  ;<--C-x C-e
;;
;;    (See variable ‘ert-select-tests’ for other selectors, such as :new,
;;    :failed, etc.)
;;
;;;;; From the command line
;;
;; At the root of symtable, execute:
;;
;;   ./run-tests.sh
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;; Code:
;;;; Libraries

(require 'exemplify-ert)
(require 'dash)
(require 'ert)
(require 'f)
(require 'symtable (->> (f-this-file)  f-parent  f-parent
                        (f-expand "symtable")))


;;;; Commands

(defun symtable-dev-run-all-tests ()
  "Run all available ERT tests interactively."
  (interactive)
  (ert-run-tests-interactively "^symtable.*"))


;;;; Examples

(exemplify-ert symtable-query-pre-demo
  ;;;; Note: these depend on input and output files
  (symtable-query-pre-demo "global")    => '(dash llama xht)
  (symtable-query-pre-demo "")          => '(dash llama)
  (symtable-query-pre-demo "!")         => '(dash)
  (symtable-query-pre-demo "-")         => '(dash)
  (symtable-query-pre-demo "--")        => '(dash)
  (symtable-query-pre-demo "-each")     => '(dash)
  (symtable-query-pre-demo "-each-")    => '(dash)
  (symtable-query-pre-demo "-each-r")   => '(dash)
  (symtable-query-pre-demo "h")         => '(xht)
  (symtable-query-pre-demo "h-")        => '(xht)
  (symtable-query-pre-demo "h--")       => '(xht)
  (symtable-query-pre-demo "h=")        => '(xht)
  (symtable-query-pre-demo "h==")       => '(xht)
  (symtable-query-pre-demo "h*")        => '(xht)
  (symtable-query-pre-demo "xht")       => '(xht)
  (symtable-query-pre-demo "xht-")      => '(xht)
  (symtable-query-pre-demo "smart")     => '(smart-foo smart-foo-plus smart-forward)
  (symtable-query-pre-demo "smart-foo") => '(smart-foo smart-foo-plus)
  (symtable-query-pre-demo "smart-up")  => '(smart-forward)
  (symtable-query-pre-demo "sb")        => '(smart-bar)
  (symtable-query-pre-demo "sb/")       => '(smart-bar)
  (symtable-query-pre-demo "sb-")       => nil  ; no "-" separator with sb
  (symtable-query-pre-demo "h%")        => nil  ; no "h%" in xht
  (symtable-query-pre-demo "xh")        => nil  ;|it only matches at
  (symtable-query-pre-demo "sma")       => nil  ;|separator boundaries
  (symtable-query-pre-demo "no-exist")  => nil)

(exemplify-ert symtable-query-rx-demo
  ;;;; Note: these depend on input and output files
  (symtable-query-rx-demo "^global")  => '(dash llama xht)
  (symtable-query-rx-demo "mode$")    => '(dash llama xht)
  (symtable-query-rx-demo "^-each")   => '(dash)
  (symtable-query-rx-demo "^-each-")  => '(dash)
  (symtable-query-rx-demo "^-each-r") => '(dash)
  (symtable-query-rx-demo "-r$")      => '(dash xht)
  (symtable-query-rx-demo "each")     => '(dash xht)
  (symtable-query-rx-demo "--each")   => '(dash xht)
  (symtable-query-rx-demo "a[r]t-")   => '(smart-foo smart-foo-plus smart-forward)
  (symtable-query-rx-demo "no-exist") => nil)

(exemplify-ert symtable-h-make
  ;;;; Input may be formatted as symbol or string
  (h= (symtable-h-make (h* 'pack-a  '(pack-a-foo pack-a-bar)
                           'pack-b  '(pack-b-qux pack-b-woo)))
      (symtable-h-make (h* 'pack-a  '("pack-a-foo" "pack-a-bar")
                           'pack-b  '("pack-b-qux" "pack-b-woo")))
      (symtable-h-make (h* "pack-a" '(pack-a-foo pack-a-bar)
                           "pack-b" '(pack-b-qux pack-b-woo)))
      (symtable-h-make (h* "pack-a" '("pack-a-foo" "pack-a-bar")
                           "pack-b" '("pack-b-qux" "pack-b-woo")))
      (h* "pack-a-foo" '(pack-a)
          "pack-a-bar" '(pack-a)
          "pack-b-qux" '(pack-b)
          "pack-b-woo" '(pack-b)))
  => t

  ;;;; Here, the same symbol is being defined in two packages
  (h= (symtable-h-make (h* 'pack-x '("pack-a-foo" "pack-a-bar")
                           'pack-a '("pack-a-foo" "pack-w-woo")))
      (h* "pack-a-foo" '(pack-a pack-x)
          "pack-a-bar" '(pack-x)
          "pack-w-woo" '(pack-a)))
  => t

  ;;;; From file to file
  (let ((in  (h-read-h "in/demo.el"))
        (out (h-read-h "out/demo.el")))
    (h= (symtable-h-make in)
        out))
  => t)


;;;; Wrapping up

;; Local Variables:
;; coding:                        utf-8
;; indent-tabs-mode:              nil
;; sentence-end-double-space:     nil
;; outline-regexp:                ";;;;* "
;; End:

;;; examples.el ends here
