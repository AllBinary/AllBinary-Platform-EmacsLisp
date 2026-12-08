;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graph

(defclass E (JObject)
  ())

(defvar E.jcell_e :jnone)
(defun E.jstatic_e ()
  (when (eq E.jcell_e :jnone) (setq E.jcell_e nil) (setq E.jcell_e (E.jnew_0)))
  E.jcell_e)
(defun E.jset_e (value) (setq E.jcell_e value))
(gv-define-simple-setter E.jstatic_e E.jset_e)

(defun E.jnew_0 ()
  (let ((this (make-instance 'E)))
    (E.jinit_0 this)
    this))

(defun E.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_newInstance_0) (cl-defgeneric jm_newInstance_0 (this)))
(cl-defmethod jm_newInstance_0 ((this E))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (E.jstatic_e)))))


(JR.classPackage "E" "org.allbinary.graph")

