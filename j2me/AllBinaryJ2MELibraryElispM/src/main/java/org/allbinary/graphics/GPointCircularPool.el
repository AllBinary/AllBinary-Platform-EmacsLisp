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
;;;; package org.allbinary.graphics

(defclass GPointCircularPool (BaseCircularPool)
  ())

    
(defun GPointCircularPool.jnew_1 (l_size)
  (let ((this (make-instance 'GPointCircularPool)))
    (GPointCircularPool.jinit_1 this l_size)
    this))

(defun GPointCircularPool.jinit_1 (this l_size)
  (JR.superInit "BaseCircularPool" 0 this)
  (let (l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 l_size))
        (setf (JR.lexicalField this 'f_OBJECT_ARRAY) (JR.newArray nil l_size))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_OBJECT_ARRAY) l_index) (CustomGPoint.jm_getInstance3_2 0 0)))
                (setf l_index (JR.i32 (- l_index 1))))))))
  this)
(JR.inheritStatics "GPointCircularPool" "BaseCircularPool")


(JR.classPackage "GPointCircularPool" "org.allbinary.graphics")

