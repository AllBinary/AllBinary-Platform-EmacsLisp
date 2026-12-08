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

(defclass IndependentVectorExplosionRotationAnimationFactory (JObject)
  ((f_framePoints :initform nil)
   (f_vectorInfo :initform nil)
   (f_basicColor :initform nil)
   (f_vectorAnimationFactoryInterface :initform nil)
   (f_vectorExplosionGenerator :initform nil)))

(JR.registerInterfaces (quote IndependentVectorExplosionRotationAnimationFactory) (quote (ProceduralAnimationInterfaceFactoryInterface )))

    
(defun IndependentVectorExplosionRotationAnimationFactory.jnew_3 (l_vectorInfo l_basicColor l_vectorAnimationFactoryInterface)
  (let ((this (make-instance 'IndependentVectorExplosionRotationAnimationFactory)))
    (IndependentVectorExplosionRotationAnimationFactory.jinit_3 this l_vectorInfo l_basicColor l_vectorAnimationFactoryInterface)
    this))

(defun IndependentVectorExplosionRotationAnimationFactory.jinit_3 (this l_vectorInfo l_basicColor l_vectorAnimationFactoryInterface)
    (setf (slot-value this 'f_framePoints) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY_ARRAY))
    
    
    
    (setf (slot-value this 'f_vectorExplosionGenerator) (VectorExplosionGenerator.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_vectorInfo) l_vectorInfo)
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)
        (setf (JR.lexicalField this 'f_vectorAnimationFactoryInterface) l_vectorAnimationFactoryInterface)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this IndependentVectorExplosionRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_framePoints) (jm_getInstance_1 (VectorRotationGenerator.jm_getInstance_0) (JR.lexicalField this 'f_vectorInfo))))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this IndependentVectorExplosionRotationAnimationFactory) l_animationInterface)
  (let (l_frame l_rotationAnimationInterface l_points)
    (cl-block jreturn
        (setf l_frame 0)
        (if (not (null l_animationInterface))
            (progn
            (setf l_rotationAnimationInterface l_animationInterface)
            (setf l_frame (jm_getFrame_0 l_rotationAnimationInterface))))
        (setf l_points (jm_getInstance_3 (JR.lexicalField this 'f_vectorExplosionGenerator) (aref (JR.lexicalField this 'f_framePoints) l_frame) 6 (slot-value (JR.lexicalField this 'f_vectorExplosionGenerator) 'f_ROTATION)))
        (cl-return-from jreturn (jm_getInstance_2 (JR.lexicalField this 'f_vectorAnimationFactoryInterface) l_points (JR.lexicalField this 'f_basicColor))))))
(JR.inheritStatics "IndependentVectorExplosionRotationAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "IndependentVectorExplosionRotationAnimationFactory" "org.allbinary.animation")

