;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass NullRotationAnimation (RotationAnimation)
  ())

    
(defun NullRotationAnimation.jm_createTotalAngle_3 (l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRotationAnimation.jnew_3 l_angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv l_totalAngle (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo)))) l_animationBehavior)))))

    
(defun NullRotationAnimation.jm_createQuarter_1 (l_animationBehavior)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRotationAnimation.jnew_3 (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) l_animationBehavior)))))

    
(defun NullRotationAnimation.jnew_3 (l_angleInfo l_circularIndexUtil l_animationBehavior)
  (let ((this (make-instance 'NullRotationAnimation)))
    (NullRotationAnimation.jinit_3 this l_angleInfo l_circularIndexUtil l_animationBehavior)
    this))

(defun NullRotationAnimation.jinit_3 (this l_angleInfo l_circularIndexUtil l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this l_angleInfo l_circularIndexUtil l_animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this NullRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "NullRotationAnimation" "RotationAnimation")


(JR.classPackage "NullRotationAnimation" "org.allbinary.animation")

