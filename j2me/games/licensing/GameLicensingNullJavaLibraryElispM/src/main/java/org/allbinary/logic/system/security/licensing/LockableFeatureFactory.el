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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LockableFeatureFactory (JObject)
  ((f_list :initform nil)))

(defvar LockableFeatureFactory.jcell_instance :jnone)
(defun LockableFeatureFactory.jstatic_instance ()
  (when (eq LockableFeatureFactory.jcell_instance :jnone) (setq LockableFeatureFactory.jcell_instance nil) (setq LockableFeatureFactory.jcell_instance (LockableFeatureFactory.jnew_0)))
  LockableFeatureFactory.jcell_instance)
(defun LockableFeatureFactory.jset_instance (value) (setq LockableFeatureFactory.jcell_instance value))
(gv-define-simple-setter LockableFeatureFactory.jstatic_instance LockableFeatureFactory.jset_instance)

(defun LockableFeatureFactory.jnew_0 ()
  (let ((this (make-instance 'LockableFeatureFactory)))
    (LockableFeatureFactory.jinit_0 this)
    this))

(defun LockableFeatureFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(defun LockableFeatureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LockableFeatureFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this LockableFeatureFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "LockableFeatureFactory" "org.allbinary.logic.system.security.licensing")

