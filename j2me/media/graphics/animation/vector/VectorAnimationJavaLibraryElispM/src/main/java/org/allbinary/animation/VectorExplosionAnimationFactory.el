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

(defclass VectorExplosionAnimationFactory (JObject)
  ((f_vectorExplosionGenerator :initform nil)
   (f_basicColor :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote VectorExplosionAnimationFactory) (quote (ProceduralAnimationInterfaceFactoryInterface )))

    
(defun VectorExplosionAnimationFactory.jnew_2 (l_basicColor l_animationBehaviorFactory)
  (let ((this (make-instance 'VectorExplosionAnimationFactory)))
    (VectorExplosionAnimationFactory.jinit_2 this l_basicColor l_animationBehaviorFactory)
    this))

(defun VectorExplosionAnimationFactory.jinit_2 (this l_basicColor l_animationBehaviorFactory)
    (setf (slot-value this 'f_vectorExplosionGenerator) (VectorExplosionGenerator.jm_getInstance_0))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this VectorExplosionAnimationFactory) l_animationInterface)
  (let (l_vectorRotationAnimationInterface l_frame l_framePoints l_points)
    (cl-block jreturn
        (setf l_vectorRotationAnimationInterface l_animationInterface)
        (setf l_frame (jm_getFrame_0 l_vectorRotationAnimationInterface))
        (setf l_framePoints (jm_getPoints_1 l_vectorRotationAnimationInterface l_frame))
        (setf l_points (jm_getInstance_3 (JR.lexicalField this 'f_vectorExplosionGenerator) l_framePoints 6 (slot-value (JR.lexicalField this 'f_vectorExplosionGenerator) 'f_ROTATION)))
        (cl-return-from jreturn (VectorRotationAnimation.jnew_3 l_points (jm_getBasicColorP_0 this) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this VectorExplosionAnimationFactory) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this VectorExplosionAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))
(JR.inheritStatics "VectorExplosionAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "VectorExplosionAnimationFactory" "org.allbinary.animation")

