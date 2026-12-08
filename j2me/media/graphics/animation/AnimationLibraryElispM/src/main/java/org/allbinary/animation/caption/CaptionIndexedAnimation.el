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
;;;; package org.allbinary.animation.caption

(defclass CaptionIndexedAnimation (IndexedAnimation)
  ((f_animationInterface :initform nil)
   (f_movieIndexedAnimationInterface :initform nil)
   (f_captionDx :initform 0)
   (f_captionDy :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_time :initform 0)
   (f_END_EVENT :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_player :initform nil)))

    
(defun CaptionIndexedAnimation.jnew_9 (l_animationInterface l_movieIndexedAnimationInterface l_player l_captionDx l_captionDy l_dx l_dy l_time l_animationBehavior)
  (let ((this (make-instance 'CaptionIndexedAnimation)))
    (CaptionIndexedAnimation.jinit_9 this l_animationInterface l_movieIndexedAnimationInterface l_player l_captionDx l_captionDy l_dx l_dy l_time l_animationBehavior)
    this))

(defun CaptionIndexedAnimation.jinit_9 (this l_animationInterface l_movieIndexedAnimationInterface l_player l_captionDx l_captionDy l_dx l_dy l_time l_animationBehavior)
  (let (l_timePerFrame)
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    
    
    
    
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_movieIndexedAnimationInterface) l_movieIndexedAnimationInterface)
        (setf (JR.lexicalField this 'f_captionDx) l_captionDx)
        (setf (JR.lexicalField this 'f_captionDy) l_captionDy)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)
        (setf (JR.lexicalField this 'f_time) l_time)
        (setf (JR.lexicalField this 'f_END_EVENT) (AllBinaryEventObject.jnew_1 this))
        (setf l_timePerFrame (JR.idiv (JR.lexicalField this 'f_time) (jm_getSize_0 this)))
        (setf (JR.lexicalField this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 l_timePerFrame))
        (setf (JR.lexicalField this 'f_player) l_player)
        (jm_start_0 (JR.lexicalField this 'f_player))))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (jm_nextFrame_0 (JR.lexicalField this 'f_movieIndexedAnimationInterface))))
        (if (jm_isLastFrame_0 this)
            (progn
            (jm_fireEvent_1 (AnimationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_END_EVENT)))))))

    
(unless (fboundp 'jm_isLastFrame_0) (cl-defgeneric jm_isLastFrame_0 (this)))
(cl-defmethod jm_isLastFrame_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (if (eq (jm_getFrame_0 (JR.lexicalField this 'f_movieIndexedAnimationInterface)) (JR.i32 (- (jm_getSize_0 this) 1)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_previousFrame_0 (JR.lexicalField this 'f_movieIndexedAnimationInterface)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this CaptionIndexedAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (JR.lexicalField this 'f_movieIndexedAnimationInterface) l_index))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (JR.lexicalField this 'f_movieIndexedAnimationInterface))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (JR.lexicalField this 'f_movieIndexedAnimationInterface))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this CaptionIndexedAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this CaptionIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CaptionIndexedAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))))
        (jm_paintXY_3 (JR.lexicalField this 'f_movieIndexedAnimationInterface) l_graphics (JR.i32 (+ (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.lexicalField this 'f_dx))) (JR.i32 (+ (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) (JR.lexicalField this 'f_dy)))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this CaptionIndexedAnimation) l_graphics l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) l_z)
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_movieIndexedAnimationInterface) l_graphics (JR.i32 (+ (JR.i32 (+ l_x (JR.lexicalField this 'f_captionDx))) (JR.lexicalField this 'f_dx))) (JR.i32 (+ (JR.i32 (+ l_y (JR.lexicalField this 'f_captionDy))) (JR.lexicalField this 'f_dy))) l_z))))
(JR.inheritStatics "CaptionIndexedAnimation" "IndexedAnimation")


(JR.classPackage "CaptionIndexedAnimation" "org.allbinary.animation.caption")

