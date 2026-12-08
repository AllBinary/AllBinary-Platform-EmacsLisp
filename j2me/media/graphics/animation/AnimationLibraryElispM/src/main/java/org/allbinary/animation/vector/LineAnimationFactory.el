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
;;;; package org.allbinary.animation.vector

(defclass LineAnimationFactory (JObject)
  ((f_basicColor :initform nil)))

(JR.registerInterfaces (quote LineAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun LineAnimationFactory.jnew_1 (l_basicColor)
  (let ((this (make-instance 'LineAnimationFactory)))
    (LineAnimationFactory.jinit_1 this l_basicColor)
    this))

(defun LineAnimationFactory.jinit_1 (this l_basicColor)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LineAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LineAnimation.jnew_1 (JR.lexicalField this 'f_basicColor))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this LineAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "LineAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "LineAnimationFactory" "org.allbinary.animation.vector")

