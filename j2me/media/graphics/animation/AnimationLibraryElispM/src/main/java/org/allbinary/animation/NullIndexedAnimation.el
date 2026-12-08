;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass NullIndexedAnimation (IndexedAnimation)
  ())

    
(defun NullIndexedAnimation.jnew_1 (l_animationBehavior)
  (let ((this (make-instance 'NullIndexedAnimation)))
    (NullIndexedAnimation.jinit_1 this l_animationBehavior)
    this))

(defun NullIndexedAnimation.jinit_1 (this l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this NullIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "NullIndexedAnimation" "IndexedAnimation")


(JR.classPackage "NullIndexedAnimation" "org.allbinary.animation")

