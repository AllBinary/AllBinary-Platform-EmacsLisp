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

(defclass AnimationInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote AnimationInterfaceFactoryInterface) (quote (BasicAnimationInterfaceFactoryInterface )))

(defun AnimationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'AnimationInterfaceFactoryInterface)))
    (AnimationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun AnimationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AnimationInterfaceFactoryInterface) l_instanceId)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this AnimationInterfaceFactoryInterface) l_scaleProperties)
  (JR.throw (JR.newException "AbstractMethodError" "setInitialScale")))
(JR.inheritStatics "AnimationInterfaceFactoryInterface" "BasicAnimationInterfaceFactoryInterface")


(JR.classPackage "AnimationInterfaceFactoryInterface" "org.allbinary.animation")

