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
;;;; package org.allbinary.animation.image

(defclass ImageArraySpecialAnimation (ImageArrayAnimation)
  ((f_timeDelayHelper :initform nil)
   (f_loopCount :initform 0)
   (f_loopCountTotal :initform 0)))

(JR.registerInterfaces (quote ImageArraySpecialAnimation) (quote (SpecialAnimationInterface )))

    
(defun ImageArraySpecialAnimation.jnew_2 (l_imageArray l_animationBehavior)
  (let ((this (make-instance 'ImageArraySpecialAnimation)))
    (ImageArraySpecialAnimation.jinit_2 this l_imageArray l_animationBehavior)
    this))

(defun ImageArraySpecialAnimation.jinit_2 (this l_imageArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageArrayAnimation" 2 this l_imageArray l_animationBehavior)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 270))
    (setf (slot-value this 'f_loopCount) 0)
    (setf (slot-value this 'f_loopCountTotal) 1) nil)
        (jm_reset_0 this)))
  this)

    
(unless (fboundp 'jm_getLoopCount_0) (cl-defgeneric jm_getLoopCount_0 (this)))
(cl-defmethod jm_getLoopCount_0 ((this ImageArraySpecialAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_loopCount)))))

    
(unless (fboundp 'jm_setLastFrame_0) (cl-defgeneric jm_setLastFrame_0 (this)))
(cl-defmethod jm_setLastFrame_0 ((this ImageArraySpecialAnimation))
  (let ()
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_circularIndexUtil)) 1))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this ImageArraySpecialAnimation))
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (JR.i32 (- (jm_getSize_0 this) 1)))
        (setf (JR.lexicalField this 'f_loopCount) 0))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ImageArraySpecialAnimation))
  (let ()
    (cl-block jreturn
        (if (> (jm_getFrame_0 this) 0)
            (progn
            (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
                (progn
                (jm_previousFrame_0 this)
                (if (= (jm_getFrame_0 this) 0)
                    (progn
                    (setf (JR.lexicalField this 'f_loopCount) (JR.i32 (+ (JR.lexicalField this 'f_loopCount) 1))))))))))))

    
(unless (fboundp 'jm_isComplete_0) (cl-defgeneric jm_isComplete_0 (this)))
(cl-defmethod jm_isComplete_0 ((this ImageArraySpecialAnimation))
  (let ()
    (cl-block jreturn
        (if (or (< (JR.lexicalField this 'f_loopCount) (JR.lexicalField this 'f_loopCountTotal)) (/= (jm_getFrame_0 this) 0))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageArraySpecialAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf l_x (JR.i32 (- (jm_getLastHalfWidth_0 (DisplayInfoSingleton.jm_getInstance_0)) (ash (jm_getWidth_0 (jm_getImage_1 this (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))) (- (logand 1 31))))))
        (setf l_y 5)
        (JR.superCall (quote ImageArrayAnimation) (function jm_paintXY_3) this l_graphics l_x l_y)))))
(JR.inheritStatics "ImageArraySpecialAnimation" "ImageArrayAnimation")
(JR.inheritStatics "ImageArraySpecialAnimation" "SpecialAnimationInterface")


(JR.classPackage "ImageArraySpecialAnimation" "org.allbinary.animation.image")

