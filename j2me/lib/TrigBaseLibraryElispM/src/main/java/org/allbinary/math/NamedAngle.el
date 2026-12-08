;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NamedAngle (Angle)
  ((f_name :initform nil)))

    
(defun NamedAngle.jnew_2 (l_angle l_name)
  (let ((this (make-instance 'NamedAngle)))
    (NamedAngle.jinit_2 this l_angle l_name)
    this))

(defun NamedAngle.jinit_2 (this l_angle l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Angle" 1 this l_angle)
     nil)
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)
(JR.inheritStatics "NamedAngle" "Angle")


(JR.classPackage "NamedAngle" "org.allbinary.math")

