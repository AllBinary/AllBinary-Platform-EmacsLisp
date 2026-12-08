;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass IndexedAnimationBehavior (AnimationBehavior)
  ((f_frameDelayTime :initform 0)
   (f_loopTotal :initform 0)
   (f_elapsedTime :initform 0)
   (f_loopIndex :initform 0)))

    
(defun IndexedAnimationBehavior.jnew_2 (l_loopTotal l_frameDelayTime)
  (let ((this (make-instance 'IndexedAnimationBehavior)))
    (IndexedAnimationBehavior.jinit_2 this l_loopTotal l_frameDelayTime)
    this))

(defun IndexedAnimationBehavior.jinit_2 (this l_loopTotal l_frameDelayTime)
  (JR.superInit "AnimationBehavior" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loopTotal) l_loopTotal)
        (setf (JR.lexicalField this 'f_frameDelayTime) l_frameDelayTime)))
  this)

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this IndexedAnimationBehavior))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loopIndex) 0))))
(JR.inheritStatics "IndexedAnimationBehavior" "AnimationBehavior")


(JR.classPackage "IndexedAnimationBehavior" "org.allbinary.animation")

