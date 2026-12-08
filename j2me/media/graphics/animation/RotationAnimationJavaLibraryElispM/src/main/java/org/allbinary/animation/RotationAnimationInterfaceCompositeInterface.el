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

(defclass RotationAnimationInterfaceCompositeInterface (JObject)
  ())

(JR.registerInterfaces (quote RotationAnimationInterfaceCompositeInterface) (quote (IndexedAnimationInterfaceCompositeInterface )))

(defun RotationAnimationInterfaceCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'RotationAnimationInterfaceCompositeInterface)))
    (RotationAnimationInterfaceCompositeInterface.jinit_0 this)
    this))

(defun RotationAnimationInterfaceCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (cl-defgeneric jm_getRotationAnimationInterface_0 (this)))
(cl-defmethod jm_getRotationAnimationInterface_0 ((this RotationAnimationInterfaceCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRotationAnimationInterface")))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this RotationAnimationInterfaceCompositeInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "setFrame")))
(JR.inheritStatics "RotationAnimationInterfaceCompositeInterface" "IndexedAnimationInterfaceCompositeInterface")


(JR.classPackage "RotationAnimationInterfaceCompositeInterface" "org.allbinary.animation")

