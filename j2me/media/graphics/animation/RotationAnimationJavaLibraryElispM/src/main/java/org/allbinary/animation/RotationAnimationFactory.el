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

(defclass RotationAnimationFactory (JObject)
  ((f_totalAngle :initform 0)
   (f_angleIncrement :initform 0)))

(JR.registerInterfaces (quote RotationAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

    
(defun RotationAnimationFactory.jm_createFactory_0 ()
  (let (l_totalAngle)
    (cl-block jreturn
        (setf l_totalAngle (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE))
        (cl-return-from jreturn (RotationAnimationFactory.jnew_2 l_totalAngle (JR.i16 (JR.idiv (JR.i32 l_totalAngle) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0)))))))))

    
(defun RotationAnimationFactory.jnew_2 (l_totalAngle l_angleIncrement)
  (let ((this (make-instance 'RotationAnimationFactory)))
    (RotationAnimationFactory.jinit_2 this l_totalAngle l_angleIncrement)
    this))

(defun RotationAnimationFactory.jinit_2 (this l_totalAngle l_angleIncrement)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalAngle) l_totalAngle)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this RotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRotationAnimation.jm_createTotalAngle_3 (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (JR.lexicalField this 'f_totalAngle) (AnimationBehavior.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this RotationAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRotationAnimation.jm_createTotalAngle_3 (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (JR.lexicalField this 'f_totalAngle) (AnimationBehavior.jm_getInstance_0))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this RotationAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "RotationAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "RotationAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "RotationAnimationFactory" "org.allbinary.animation")

