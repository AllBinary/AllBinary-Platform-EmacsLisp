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

(defclass CaptionAnimationHelper (CaptionAnimationHelperBase)
  ((f_timeHelper :initform nil)
   (f_textAnimation :initform nil)
   (f_captionAnimation :initform nil)
   (f_animation :initform nil)))

    
(defun CaptionAnimationHelper.jnew_5 (l_captionAnimation l_captionDx l_captionDy l_dx l_dy)
  (let ((this (make-instance 'CaptionAnimationHelper)))
    (CaptionAnimationHelper.jinit_5 this l_captionAnimation l_captionDx l_captionDy l_dx l_dy)
    this))

(defun CaptionAnimationHelper.jinit_5 (this l_captionAnimation l_captionDx l_captionDy l_dx l_dy)
  (JR.superInit "CaptionAnimationHelperBase" 0 this)
    (setf (slot-value this 'f_timeHelper) (TimeDelayHelper.jnew_1 620))
    (setf (slot-value this 'f_textAnimation) (TextAnimation.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (AnimationBehavior.jm_getInstance_0)))
    
    (setf (slot-value this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_captionAnimation) (CaptionAnimation.jnew_6 l_captionAnimation (JR.lexicalField this 'f_textAnimation) l_captionDx l_captionDy l_dx l_dy))))
  this)

    
(unless (fboundp 'jm_isShowing_0) (cl-defgeneric jm_isShowing_0 (this)))
(cl-defmethod jm_isShowing_0 ((this CaptionAnimationHelper))
  (let ()
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_animation) (JR.lexicalField this 'f_captionAnimation))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_tick_0) (cl-defgeneric jm_tick_0 (this)))
(cl-defmethod jm_tick_0 ((this CaptionAnimationHelper))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this CaptionAnimationHelper) l_message l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_textAnimation) l_basicColor)
        (jm_setText_1 (JR.lexicalField this 'f_textAnimation) l_message)
        (setf (JR.lexicalField this 'f_animation) (JR.lexicalField this 'f_captionAnimation))
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_timeHelper))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CaptionAnimationHelper) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animation) l_graphics l_x l_y)))))
(JR.inheritStatics "CaptionAnimationHelper" "CaptionAnimationHelperBase")


(JR.classPackage "CaptionAnimationHelper" "org.allbinary.animation.caption")

