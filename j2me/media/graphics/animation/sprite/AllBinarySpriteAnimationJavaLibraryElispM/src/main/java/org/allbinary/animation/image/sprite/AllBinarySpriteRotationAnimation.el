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
;;;; package org.allbinary.animation.image.sprite

(defclass AllBinarySpriteRotationAnimation (HackRotationSpriteIndexedAnimation)
  ())

    
(defun AllBinarySpriteRotationAnimation.jnew_3 (l_sprite l_image l_animationBehavior)
  (let ((this (make-instance 'AllBinarySpriteRotationAnimation)))
    (AllBinarySpriteRotationAnimation.jinit_3 this l_sprite l_image l_animationBehavior)
    this))

(defun AllBinarySpriteRotationAnimation.jinit_3 (this l_sprite l_image l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HackRotationSpriteIndexedAnimation" 4 this l_sprite l_image (AngleInfo.jm_getInstance_1 (JR.i16 (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getRawFrameCount_0 l_sprite)))) l_animationBehavior) nil)
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 (JR.lexicalField this 'f_sprite)))))
  this)

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this AllBinarySpriteRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_nextFrame_0 (JR.lexicalField this 'f_sprite))
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this AllBinarySpriteRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_prevFrame_0 (JR.lexicalField this 'f_sprite))
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_setFrameByDirection_1) (cl-defgeneric jm_setFrameByDirection_1 (this p1)))
(cl-defmethod jm_setFrameByDirection_1 ((this AllBinarySpriteRotationAnimation) l_direction)
  (let (l_angle)
    (cl-block jreturn
        (setf l_angle (jm_getFrameAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_setFrameToAngle_1) (cl-defgeneric jm_setFrameToAngle_1 (this p1)))
(cl-defmethod jm_setFrameToAngle_1 ((this AllBinarySpriteRotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this AllBinarySpriteRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (JR.lexicalField this 'f_sprite) l_index)
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 this)))))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (cl-defgeneric jm_adjustFrameToAngle_1 (this p1)))
(cl-defmethod jm_adjustFrameToAngle_1 ((this AllBinarySpriteRotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrame_1 this (jm_getValue_0 l_angle)))))

    
(unless (fboundp 'jm_adjustFrame_1) (cl-defgeneric jm_adjustFrame_1 (this p1)))
(cl-defmethod jm_adjustFrame_1 ((this AllBinarySpriteRotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) l_angle (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)))))))))
(JR.inheritStatics "AllBinarySpriteRotationAnimation" "HackRotationSpriteIndexedAnimation")


(JR.classPackage "AllBinarySpriteRotationAnimation" "org.allbinary.animation.image.sprite")

