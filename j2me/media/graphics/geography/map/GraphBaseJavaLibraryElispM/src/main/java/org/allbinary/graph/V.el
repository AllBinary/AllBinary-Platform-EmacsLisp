;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graph

(defclass V (JObject)
  ())

(defun V.jnew_0 ()
  (let ((this (make-instance 'V)))
    (V.jinit_0 this)
    this))

(defun V.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this V))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "V" "org.allbinary.graph")

