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
;;;; package org.allbinary.animation

(defclass VectorAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote VectorAnimationInterface) (quote (IndexedAnimationInterface ColorCompositeInterface )))

(defun VectorAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'VectorAnimationInterface)))
    (VectorAnimationInterface.jinit_0 this)
    this))

(defun VectorAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPoints_1) (cl-defgeneric jm_getPoints_1 (this p1)))
(cl-defmethod jm_getPoints_1 ((this VectorAnimationInterface) l_frame)
  (JR.throw (JR.newException "AbstractMethodError" "getPoints")))
(JR.inheritStatics "VectorAnimationInterface" "IndexedAnimationInterface")
(JR.inheritStatics "VectorAnimationInterface" "ColorCompositeInterface")


(JR.classPackage "VectorAnimationInterface" "org.allbinary.animation")

