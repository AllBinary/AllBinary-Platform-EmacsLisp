;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.animation

(defclass ShapeTypeFactory (JObject)
  ((f_KEY_LINE :initform nil)
   (f_KEY_CIRCLE :initform nil)
   (f_KEY_RECTANGLE :initform nil)
   (f_KEY_RECT :initform nil)
   (f_LINE :initform nil)
   (f_CIRCLE :initform nil)
   (f_RECTANGLE :initform nil)))

(defvar ShapeTypeFactory.jcell_instance :jnone)
(defun ShapeTypeFactory.jstatic_instance ()
  (when (eq ShapeTypeFactory.jcell_instance :jnone) (setq ShapeTypeFactory.jcell_instance nil) (setq ShapeTypeFactory.jcell_instance (ShapeTypeFactory.jnew_0)))
  ShapeTypeFactory.jcell_instance)
(defun ShapeTypeFactory.jset_instance (value) (setq ShapeTypeFactory.jcell_instance value))
(gv-define-simple-setter ShapeTypeFactory.jstatic_instance ShapeTypeFactory.jset_instance)

    
(defun ShapeTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShapeTypeFactory.jstatic_instance)))))

    
(defun ShapeTypeFactory.jnew_0 ()
  (let ((this (make-instance 'ShapeTypeFactory)))
    (ShapeTypeFactory.jinit_0 this)
    this))

(defun ShapeTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_KEY_LINE) "line")
    (setf (slot-value this 'f_KEY_CIRCLE) "circle")
    (setf (slot-value this 'f_KEY_RECTANGLE) "rectangle")
    (setf (slot-value this 'f_KEY_RECT) "rect")
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_LINE) (ShapeType.jnew_1 (JR.lexicalField this 'f_KEY_LINE)))
        (setf (JR.lexicalField this 'f_CIRCLE) (ShapeType.jnew_1 (JR.lexicalField this 'f_KEY_CIRCLE)))
        (setf (JR.lexicalField this 'f_RECTANGLE) (ShapeType.jnew_1 (JR.lexicalField this 'f_KEY_RECTANGLE)))))
  this)


(JR.classPackage "ShapeTypeFactory" "org.allbinary.animation")

