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
;;;; package org.allbinary.logic.math

(defclass Orientation (JObject)
  ((f_yaw :initform nil)
   (f_pitch :initform nil)
   (f_roll :initform nil)))

(defvar Orientation.jcell_NONE :jnone)
(defun Orientation.jstatic_NONE ()
  (when (eq Orientation.jcell_NONE :jnone) (setq Orientation.jcell_NONE nil) (setq Orientation.jcell_NONE (Orientation.jnew_3 0 0 0)))
  Orientation.jcell_NONE)
(defun Orientation.jset_NONE (value) (setq Orientation.jcell_NONE value))
(gv-define-simple-setter Orientation.jstatic_NONE Orientation.jset_NONE)

(defvar Orientation.jcell_SINGLETON :jnone)
(defun Orientation.jstatic_SINGLETON ()
  (when (eq Orientation.jcell_SINGLETON :jnone) (setq Orientation.jcell_SINGLETON nil) (setq Orientation.jcell_SINGLETON (Orientation.jnew_3 0 0 0)))
  Orientation.jcell_SINGLETON)
(defun Orientation.jset_SINGLETON (value) (setq Orientation.jcell_SINGLETON value))
(gv-define-simple-setter Orientation.jstatic_SINGLETON Orientation.jset_SINGLETON)

    
(defun Orientation.jm_getInstance_3 (l_yaw l_pitch l_roll)
  (let ()
    (cl-block jreturn
        (jm_setint_1 (slot-value (Orientation.jstatic_SINGLETON) 'f_yaw) l_yaw)
        (jm_setint_1 (slot-value (Orientation.jstatic_SINGLETON) 'f_pitch) l_pitch)
        (jm_setint_1 (slot-value (Orientation.jstatic_SINGLETON) 'f_roll) l_roll)
        (cl-return-from jreturn (Orientation.jstatic_SINGLETON)))))

    
(defun Orientation.jnew_3 (l_yaw l_pitch l_roll)
  (let ((this (make-instance 'Orientation)))
    (Orientation.jinit_3 this l_yaw l_pitch l_roll)
    this))

(defun Orientation.jinit_3 (this l_yaw l_pitch l_roll)
    (setf (slot-value this 'f_yaw) (BasicDecimal.jnew_1 0))
    (setf (slot-value this 'f_pitch) (BasicDecimal.jnew_1 0))
    (setf (slot-value this 'f_roll) (BasicDecimal.jnew_1 0))
  (let ()
    (cl-block jreturn
        (jm_setint_1 (JR.lexicalField this 'f_yaw) l_yaw)
        (jm_setint_1 (JR.lexicalField this 'f_pitch) l_pitch)
        (jm_setint_1 (JR.lexicalField this 'f_roll) l_roll)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Orientation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Y: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_yaw)))
        (jm_append_1 l_stringBuffer " P: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_pitch)))
        (jm_append_1 l_stringBuffer " R: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_roll)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "Orientation" "org.allbinary.logic.math")

