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

(defclass HackRotationSpriteIndexedAnimation (RotationAnimation)
  ((f_sprite :initform nil)
   (f_image :initform nil)))

    
(defun HackRotationSpriteIndexedAnimation.jnew_4 (l_sprite l_image l_angleInfo l_animationBehavior)
  (let ((this (make-instance 'HackRotationSpriteIndexedAnimation)))
    (HackRotationSpriteIndexedAnimation.jinit_4 this l_sprite l_image l_angleInfo l_animationBehavior)
    this))

(defun HackRotationSpriteIndexedAnimation.jinit_4 (this l_sprite l_image l_angleInfo l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this l_angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv 360 (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo))))) l_animationBehavior)
    
     nil)
        (setf (JR.lexicalField this 'f_sprite) l_sprite)
        (setf (JR.lexicalField this 'f_image) l_image)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_paintFrame_4) (cl-defgeneric jm_paintFrame_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintFrame_4 ((this HackRotationSpriteIndexedAnimation) l_g l_frame l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this l_frame)
        (jm_paintXY_3 this l_g l_x l_y))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this HackRotationSpriteIndexedAnimation) l_g l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) l_x l_y)
        (jm_paint_1 this l_g))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HackRotationSpriteIndexedAnimation) l_g)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_sprite) l_g))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_nextFrame_0 (JR.lexicalField this 'f_sprite)))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_prevFrame_0 (JR.lexicalField this 'f_sprite)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRawFrameCount_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this HackRotationSpriteIndexedAnimation) l_frame)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (JR.lexicalField this 'f_sprite) l_frame))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this HackRotationSpriteIndexedAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this HackRotationSpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
(JR.inheritStatics "HackRotationSpriteIndexedAnimation" "RotationAnimation")


(JR.classPackage "HackRotationSpriteIndexedAnimation" "org.allbinary.animation.image.sprite")

