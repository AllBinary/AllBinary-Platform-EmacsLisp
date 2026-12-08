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

(defclass VectorAnimationInterfaceFactory (JObject)
  ((f_currentPoints :initform nil)
   (f_basicColor :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote VectorAnimationInterfaceFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun VectorAnimationInterfaceFactory.jnew_3 (l_currentPoints l_basicColor l_animationBehaviorFactory)
  (let ((this (make-instance 'VectorAnimationInterfaceFactory)))
    (VectorAnimationInterfaceFactory.jinit_3 this l_currentPoints l_basicColor l_animationBehaviorFactory)
    this))

(defun VectorAnimationInterfaceFactory.jinit_3 (this l_currentPoints l_basicColor l_animationBehaviorFactory)
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentPoints) l_currentPoints)
        (jm_setBasicColorP_1 this l_basicColor)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this VectorAnimationInterfaceFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorAnimation.jnew_3 (JR.lexicalField this 'f_currentPoints) (jm_getBasicColorP_0 this) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this VectorAnimationInterfaceFactory) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this VectorAnimationInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this VectorAnimationInterfaceFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "VectorAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "VectorAnimationInterfaceFactory" "org.allbinary.animation")

