;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.canvas

(defclass GameGlobalsFactory (JObject)
  ((f_newCanvas :initform nil)
   (f_newDisplaybleTime :initform 0)
   (f_point :initform nil)))

(defvar GameGlobalsFactory.jcell_instance :jnone)
(defun GameGlobalsFactory.jstatic_instance ()
  (when (eq GameGlobalsFactory.jcell_instance :jnone) (setq GameGlobalsFactory.jcell_instance nil) (setq GameGlobalsFactory.jcell_instance (GameGlobalsFactory.jnew_0)))
  GameGlobalsFactory.jcell_instance)
(defun GameGlobalsFactory.jset_instance (value) (setq GameGlobalsFactory.jcell_instance value))
(gv-define-simple-setter GameGlobalsFactory.jstatic_instance GameGlobalsFactory.jset_instance)

(defun GameGlobalsFactory.jnew_0 ()
  (let ((this (make-instance 'GameGlobalsFactory)))
    (GameGlobalsFactory.jinit_0 this)
    this))

(defun GameGlobalsFactory.jinit_0 (this)
    (setf (slot-value this 'f_newCanvas) t)
    (setf (slot-value this 'f_newDisplaybleTime) (JR.i64 (Integer.jstatic_MIN_VALUE)))
    (setf (slot-value this 'f_point) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
  this)

    
(defun GameGlobalsFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameGlobalsFactory.jstatic_instance)))))


(JR.classPackage "GameGlobalsFactory" "org.allbinary.canvas")

