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
;;;; package org.allbinary.graphics.paint

(defclass StatePaintable (Paintable)
  ())

(JR.registerInterfaces (quote StatePaintable) (quote (StateControlledInterface )))

    
(defun StatePaintable.jnew_0 ()
  (let ((this (make-instance 'StatePaintable)))
    (StatePaintable.jinit_0 this)
    this))

(defun StatePaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this StatePaintable) l_state)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "StatePaintable" "Paintable")
(JR.inheritStatics "StatePaintable" "StateControlledInterface")


(JR.classPackage "StatePaintable" "org.allbinary.graphics.paint")

