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

(defclass IndexedAnimationBehaviorFactory (AnimationBehaviorFactory)
  ((f_frameDelayTime :initform 0)
   (f_loopTotal :initform 0)))

    
(defun IndexedAnimationBehaviorFactory.jnew_2 (l_loopTotal l_frameDelayTime)
  (let ((this (make-instance 'IndexedAnimationBehaviorFactory)))
    (IndexedAnimationBehaviorFactory.jinit_2 this l_loopTotal l_frameDelayTime)
    this))

(defun IndexedAnimationBehaviorFactory.jinit_2 (this l_loopTotal l_frameDelayTime)
  (JR.superInit "AnimationBehaviorFactory" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loopTotal) l_loopTotal)
        (setf (JR.lexicalField this 'f_frameDelayTime) l_frameDelayTime)))
  this)

    
(unless (fboundp 'jm_getOrCreateInstance_0) (cl-defgeneric jm_getOrCreateInstance_0 (this)))
(cl-defmethod jm_getOrCreateInstance_0 ((this IndexedAnimationBehaviorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (IndexedAnimationBehavior.jnew_2 (JR.lexicalField this 'f_loopTotal) (JR.lexicalField this 'f_frameDelayTime))))))
(JR.inheritStatics "IndexedAnimationBehaviorFactory" "AnimationBehaviorFactory")


(JR.classPackage "IndexedAnimationBehaviorFactory" "org.allbinary.animation")

