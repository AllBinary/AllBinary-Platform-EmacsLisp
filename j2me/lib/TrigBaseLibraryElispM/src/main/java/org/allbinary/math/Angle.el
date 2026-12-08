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
;;;; package org.allbinary.math

(defclass Angle (JObject)
  ((f_value :initform 0)))

    
(defun Angle.jnew_1 (l_angle)
  (let ((this (make-instance 'Angle)))
    (Angle.jinit_1 this l_angle)
    this))

(defun Angle.jinit_1 (this l_angle)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) l_angle)))
  this)

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this Angle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))


(JR.classPackage "Angle" "org.allbinary.math")

