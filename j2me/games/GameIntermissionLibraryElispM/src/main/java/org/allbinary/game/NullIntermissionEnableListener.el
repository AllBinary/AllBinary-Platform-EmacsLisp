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
;;;; package org.allbinary.game

(defclass NullIntermissionEnableListener (JObject)
  ())

(JR.registerInterfaces (quote NullIntermissionEnableListener) (quote (IntermissionEnableListenerInterface )))

(defvar NullIntermissionEnableListener.jcell_SINGLETON :jnone)
(defun NullIntermissionEnableListener.jstatic_SINGLETON ()
  (when (eq NullIntermissionEnableListener.jcell_SINGLETON :jnone) (setq NullIntermissionEnableListener.jcell_SINGLETON nil) (setq NullIntermissionEnableListener.jcell_SINGLETON (NullIntermissionEnableListener.jnew_0)))
  NullIntermissionEnableListener.jcell_SINGLETON)
(defun NullIntermissionEnableListener.jset_SINGLETON (value) (setq NullIntermissionEnableListener.jcell_SINGLETON value))
(gv-define-simple-setter NullIntermissionEnableListener.jstatic_SINGLETON NullIntermissionEnableListener.jset_SINGLETON)

    
(defun NullIntermissionEnableListener.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullIntermissionEnableListener.jstatic_SINGLETON)))))

    
(defun NullIntermissionEnableListener.jnew_0 ()
  (let ((this (make-instance 'NullIntermissionEnableListener)))
    (NullIntermissionEnableListener.jinit_0 this)
    this))

(defun NullIntermissionEnableListener.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_notifyIntermission_1) (cl-defgeneric jm_notifyIntermission_1 (this p1)))
(cl-defmethod jm_notifyIntermission_1 ((this NullIntermissionEnableListener) l_enable)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullIntermissionEnableListener" "IntermissionEnableListenerInterface")


(JR.classPackage "NullIntermissionEnableListener" "org.allbinary.game")

