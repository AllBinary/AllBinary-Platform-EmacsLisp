;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass AndroidAPI1KeyFactory (AndroidKeyFactory)
  ())

(defvar AndroidAPI1KeyFactory.jcell_instance :jnone)
(defun AndroidAPI1KeyFactory.jstatic_instance ()
  (when (eq AndroidAPI1KeyFactory.jcell_instance :jnone) (setq AndroidAPI1KeyFactory.jcell_instance nil) (setq AndroidAPI1KeyFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  AndroidAPI1KeyFactory.jcell_instance)
(defun AndroidAPI1KeyFactory.jset_instance (value) (setq AndroidAPI1KeyFactory.jcell_instance value))
(gv-define-simple-setter AndroidAPI1KeyFactory.jstatic_instance AndroidAPI1KeyFactory.jset_instance)

    
(defun AndroidAPI1KeyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (AndroidAPI1KeyFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (AndroidAPI1KeyFactory.jstatic_instance) (AndroidAPI1KeyFactory.jnew_0))))
        (cl-return-from jreturn (AndroidAPI1KeyFactory.jstatic_instance)))))

    
(defun AndroidAPI1KeyFactory.jnew_0 ()
  (let ((this (make-instance 'AndroidAPI1KeyFactory)))
    (AndroidAPI1KeyFactory.jinit_0 this)
    this))

(defun AndroidAPI1KeyFactory.jinit_0 (this)
  (JR.superInit "AndroidKeyFactory" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "AndroidAPI1KeyFactory" "AndroidKeyFactory")


(JR.classPackage "AndroidAPI1KeyFactory" "org.allbinary.game.input")

