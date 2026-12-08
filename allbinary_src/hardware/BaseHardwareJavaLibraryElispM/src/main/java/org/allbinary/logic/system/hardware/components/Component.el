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
;;;; package org.allbinary.logic.system.hardware.components

(defclass Component (JObject)
  ((f_name :initform nil)))

    
(defun Component.jnew_1 (l_componentName)
  (let ((this (make-instance 'Component)))
    (Component.jinit_1 this l_componentName)
    this))

(defun Component.jinit_1 (this l_componentName)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_componentName)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Component))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "Component" "org.allbinary.logic.system.hardware.components")

