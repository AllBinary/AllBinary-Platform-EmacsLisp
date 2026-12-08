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
;;;; package org.allbinary.animation.compound

(defclass AutoCompoundRotationAnimationInterfaceFactory (CompoundAnimationInterfaceFactory)
  ())

    
(defun AutoCompoundRotationAnimationInterfaceFactory.jnew_2 (l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
  (let ((this (make-instance 'AutoCompoundRotationAnimationInterfaceFactory)))
    (AutoCompoundRotationAnimationInterfaceFactory.jinit_2 this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
    this))

(defun AutoCompoundRotationAnimationInterfaceFactory.jinit_2 (this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompoundAnimationInterfaceFactory" 2 this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_createArray_1) (cl-defgeneric jm_createArray_1 (this p1)))
(cl-defmethod jm_createArray_1 ((this AutoCompoundRotationAnimationInterfaceFactory) l_size)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil l_size)))))

    
(unless (fboundp 'jm_createAnimation_1) (cl-defgeneric jm_createAnimation_1 (this p1)))
(cl-defmethod jm_createAnimation_1 ((this AutoCompoundRotationAnimationInterfaceFactory) l_animationInterfaceArray)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AutoCompoundRotationAnimation.jnew_2 l_animationInterfaceArray (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "AutoCompoundRotationAnimationInterfaceFactory" "CompoundAnimationInterfaceFactory")


(JR.classPackage "AutoCompoundRotationAnimationInterfaceFactory" "org.allbinary.animation.compound")

