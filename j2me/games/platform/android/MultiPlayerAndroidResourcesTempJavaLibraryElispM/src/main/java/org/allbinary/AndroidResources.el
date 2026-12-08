;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary

(defclass AndroidResources (JObject)
  ((f_drawable :initform nil)
   (f_id :initform nil)
   (f_layout :initform nil)
   (f_raw :initform nil)
   (f_string :initform nil)))

(defvar AndroidResources.jcell_instance :jnone)
(defun AndroidResources.jstatic_instance ()
  (when (eq AndroidResources.jcell_instance :jnone) (setq AndroidResources.jcell_instance nil) (setq AndroidResources.jcell_instance (AndroidResources.jnew_0)))
  AndroidResources.jcell_instance)
(defun AndroidResources.jset_instance (value) (setq AndroidResources.jcell_instance value))
(gv-define-simple-setter AndroidResources.jstatic_instance AndroidResources.jset_instance)

(defun AndroidResources.jnew_0 ()
  (let ((this (make-instance 'AndroidResources)))
    (AndroidResources.jinit_0 this)
    this))

(defun AndroidResources.jinit_0 (this)
    (setf (slot-value this 'f_drawable) (let ((*JR.enclosingInstance* this)) (R_drawable.jnew_0)))
    (setf (slot-value this 'f_id) (let ((*JR.enclosingInstance* this)) (R_id.jnew_0)))
    (setf (slot-value this 'f_layout) (let ((*JR.enclosingInstance* this)) (R_layout.jnew_0)))
    (setf (slot-value this 'f_raw) (let ((*JR.enclosingInstance* this)) (R_raw.jnew_0)))
    (setf (slot-value this 'f_string) (let ((*JR.enclosingInstance* this)) (R_string.jnew_0)))
  this)

    
(defun AndroidResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidResources.jstatic_instance)))))


(JR.classPackage "AndroidResources" "org.allbinary")

