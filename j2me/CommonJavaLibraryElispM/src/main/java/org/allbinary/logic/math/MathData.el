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

(defclass MathData (JObject)
  ((f_EQUALS :initform nil)
   (f_PLUS :initform nil)
   (f_GREATER_THAN :initform nil)
   (f_MINUS :initform nil)
   (f_DIVIDE :initform nil)
   (f_MULTIPLY :initform nil)))

(defvar MathData.jcell_instance :jnone)
(defun MathData.jstatic_instance ()
  (when (eq MathData.jcell_instance :jnone) (setq MathData.jcell_instance nil) (setq MathData.jcell_instance (MathData.jnew_0)))
  MathData.jcell_instance)
(defun MathData.jset_instance (value) (setq MathData.jcell_instance value))
(gv-define-simple-setter MathData.jstatic_instance MathData.jset_instance)

    
(defun MathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MathData.jstatic_instance)))))

    
(defun MathData.jnew_0 ()
  (let ((this (make-instance 'MathData)))
    (MathData.jinit_0 this)
    this))

(defun MathData.jinit_0 (this)
    
    (setf (slot-value this 'f_PLUS) "+")
    (setf (slot-value this 'f_GREATER_THAN) ">")
    
    
    
  (let (l_commonSeps)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_EQUALS) (slot-value l_commonSeps 'f_EQUALS))
        (setf (JR.lexicalField this 'f_MINUS) (slot-value l_commonSeps 'f_DASH))
        (setf (JR.lexicalField this 'f_DIVIDE) (slot-value l_commonSeps 'f_FORWARD_SLASH))
        (setf (JR.lexicalField this 'f_MULTIPLY) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_STAR))))
  this)


(JR.classPackage "MathData" "org.allbinary.logic.math")

