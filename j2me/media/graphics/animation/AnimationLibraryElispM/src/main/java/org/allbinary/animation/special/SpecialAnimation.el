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
;;;; package org.allbinary.animation.special

(defclass SpecialAnimation (IndexedAnimation)
  ())

(JR.registerInterfaces (quote SpecialAnimation) (quote (SpecialAnimationInterface )))

(defvar SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION :jnone)
(defun SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION ()
  (when (eq SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION :jnone) (setq SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION nil) (setq SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION (SpecialAnimation.jnew_1 (IndexedAnimationBehavior.jnew_2 1 250))))
  SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION)
(defun SpecialAnimation.jset_NULL_SPECIAL_ANIMATION (value) (setq SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION value))
(gv-define-simple-setter SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION SpecialAnimation.jset_NULL_SPECIAL_ANIMATION)

    
(defun SpecialAnimation.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION)))))

    
(defun SpecialAnimation.jnew_1 (l_animationBehavior)
  (let ((this (make-instance 'SpecialAnimation)))
    (SpecialAnimation.jinit_1 this l_animationBehavior)
    this))

(defun SpecialAnimation.jinit_1 (this l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this SpecialAnimation))
  (let (l_indexedAnimationBehavior)
    (cl-block jreturn
        (setf l_indexedAnimationBehavior (JR.lexicalField this 'f_animationBehaviorP))
        (setf (slot-value l_indexedAnimationBehavior 'f_loopIndex) (JR.i32 (+ (slot-value l_indexedAnimationBehavior 'f_loopIndex) 1))))))

    
(unless (fboundp 'jm_setLastFrame_0) (cl-defgeneric jm_setLastFrame_0 (this)))
(cl-defmethod jm_setLastFrame_0 ((this SpecialAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isComplete_0) (cl-defgeneric jm_isComplete_0 (this)))
(cl-defmethod jm_isComplete_0 ((this SpecialAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this SpecialAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this SpecialAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this SpecialAnimation))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SpecialAnimation" "IndexedAnimation")
(JR.inheritStatics "SpecialAnimation" "SpecialAnimationInterface")


(JR.classPackage "SpecialAnimation" "org.allbinary.animation.special")

