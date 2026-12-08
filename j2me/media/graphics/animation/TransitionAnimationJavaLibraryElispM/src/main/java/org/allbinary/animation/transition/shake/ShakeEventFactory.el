;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.transition.shake

(defclass ShakeEventFactory (JObject)
  ((f_MICRO :initform nil)
   (f_SMALL :initform nil)
   (f_MEDIUM :initform nil)
   (f_LARGE :initform nil)))

(defvar ShakeEventFactory.jcell_instance :jnone)
(defun ShakeEventFactory.jstatic_instance ()
  (when (eq ShakeEventFactory.jcell_instance :jnone) (setq ShakeEventFactory.jcell_instance nil) (setq ShakeEventFactory.jcell_instance (ShakeEventFactory.jnew_0)))
  ShakeEventFactory.jcell_instance)
(defun ShakeEventFactory.jset_instance (value) (setq ShakeEventFactory.jcell_instance value))
(gv-define-simple-setter ShakeEventFactory.jstatic_instance ShakeEventFactory.jset_instance)

(defun ShakeEventFactory.jnew_0 ()
  (let ((this (make-instance 'ShakeEventFactory)))
    (ShakeEventFactory.jinit_0 this)
    this))

(defun ShakeEventFactory.jinit_0 (this)
    (setf (slot-value this 'f_MICRO) (ShakeEvent.jnew_0))
    (setf (slot-value this 'f_SMALL) (ShakeEvent.jnew_0))
    (setf (slot-value this 'f_MEDIUM) (ShakeEvent.jnew_0))
    (setf (slot-value this 'f_LARGE) (ShakeEvent.jnew_0))
  this)

    
(defun ShakeEventFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShakeEventFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ShakeEventFactory))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ShakeEventFactory" "org.allbinary.animation.transition.shake")

