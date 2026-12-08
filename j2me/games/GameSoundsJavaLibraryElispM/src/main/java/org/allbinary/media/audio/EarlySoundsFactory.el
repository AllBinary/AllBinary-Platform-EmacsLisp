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
;;;; package org.allbinary.media.audio

(defclass EarlySoundsFactory (BaseSoundsFactory)
  ())

(defvar EarlySoundsFactory.jcell_instance :jnone)
(defun EarlySoundsFactory.jstatic_instance ()
  (when (eq EarlySoundsFactory.jcell_instance :jnone) (setq EarlySoundsFactory.jcell_instance nil) (setq EarlySoundsFactory.jcell_instance (EarlySoundsFactory.jnew_0)))
  EarlySoundsFactory.jcell_instance)
(defun EarlySoundsFactory.jset_instance (value) (setq EarlySoundsFactory.jcell_instance value))
(gv-define-simple-setter EarlySoundsFactory.jstatic_instance EarlySoundsFactory.jset_instance)

(defun EarlySoundsFactory.jnew_0 ()
  (let ((this (make-instance 'EarlySoundsFactory)))
    (EarlySoundsFactory.jinit_0 this)
    this))

(defun EarlySoundsFactory.jinit_0 (this)
  (JR.superInit "BaseSoundsFactory" 0 this)
  this)

    
(unless (fboundp 'jm_getSoundInterfaceArray_0) (cl-defgeneric jm_getSoundInterfaceArray_0 (this)))
(cl-defmethod jm_getSoundInterfaceArray_0 ((this EarlySoundsFactory))
  (let (l_soundInterfaceArray l_index)
    (cl-block jreturn
        (setf l_soundInterfaceArray (JR.newArray nil 2))
        (setf l_index 0)
        (setf (aref l_soundInterfaceArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (SelectSound.jm_getInstance_0))
        (setf (aref l_soundInterfaceArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (ErrorSound.jm_getInstance_0))
        (cl-return-from jreturn l_soundInterfaceArray))))

    
(defun EarlySoundsFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EarlySoundsFactory.jstatic_instance)))))
(JR.inheritStatics "EarlySoundsFactory" "BaseSoundsFactory")


(JR.classPackage "EarlySoundsFactory" "org.allbinary.media.audio")

