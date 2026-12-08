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

(defclass SingletonAnimationInterfaceFactory (JObject)
  ((f_animationInterface :initform nil)))

(JR.registerInterfaces (quote SingletonAnimationInterfaceFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

    
(defun SingletonAnimationInterfaceFactory.jnew_1 (l_animationInterface)
  (let ((this (make-instance 'SingletonAnimationInterfaceFactory)))
    (SingletonAnimationInterfaceFactory.jinit_1 this l_animationInterface)
    this))

(defun SingletonAnimationInterfaceFactory.jinit_1 (this l_animationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SingletonAnimationInterfaceFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this SingletonAnimationInterfaceFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this SingletonAnimationInterfaceFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SingletonAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "SingletonAnimationInterfaceFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "SingletonAnimationInterfaceFactory" "org.allbinary.animation")

