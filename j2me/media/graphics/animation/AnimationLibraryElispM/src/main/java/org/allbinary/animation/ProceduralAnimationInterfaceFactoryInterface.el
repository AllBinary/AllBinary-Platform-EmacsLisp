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

(defclass ProceduralAnimationInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote ProceduralAnimationInterfaceFactoryInterface) (quote (BasicAnimationInterfaceFactoryInterface )))

(defun ProceduralAnimationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'ProceduralAnimationInterfaceFactoryInterface)))
    (ProceduralAnimationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun ProceduralAnimationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this ProceduralAnimationInterfaceFactoryInterface) l_animationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstanceAnimation")))
(JR.inheritStatics "ProceduralAnimationInterfaceFactoryInterface" "BasicAnimationInterfaceFactoryInterface")


(JR.classPackage "ProceduralAnimationInterfaceFactoryInterface" "org.allbinary.animation")

