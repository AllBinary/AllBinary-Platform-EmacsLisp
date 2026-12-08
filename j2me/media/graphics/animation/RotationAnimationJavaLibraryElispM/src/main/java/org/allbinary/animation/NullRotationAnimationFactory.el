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
;;;; package org.allbinary.animation

(defclass NullRotationAnimationFactory (JObject)
  ((f_NULL_ROTATION_ANIMATION_ARRAY :initform nil)
   (f_NULL_ANIMATION :initform nil)))

(JR.registerInterfaces (quote NullRotationAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defvar NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY :jnone)
(defun NullRotationAnimationFactory.jstatic_NULL_ROTATION_ANIMATION_FACTORY ()
  (when (eq NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY :jnone) (setq NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY nil) (setq NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY (NullRotationAnimationFactory.jnew_0)))
  NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY)
(defun NullRotationAnimationFactory.jset_NULL_ROTATION_ANIMATION_FACTORY (value) (setq NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY value))
(gv-define-simple-setter NullRotationAnimationFactory.jstatic_NULL_ROTATION_ANIMATION_FACTORY NullRotationAnimationFactory.jset_NULL_ROTATION_ANIMATION_FACTORY)

    
(defun NullRotationAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'NullRotationAnimationFactory)))
    (NullRotationAnimationFactory.jinit_0 this)
    this))

(defun NullRotationAnimationFactory.jinit_0 (this)
    (setf (slot-value this 'f_NULL_ROTATION_ANIMATION_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_NULL_ANIMATION) (NullRotationAnimation2.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullRotationAnimationFactory.jm_getFactoryInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRotationAnimationFactory.jstatic_NULL_ROTATION_ANIMATION_FACTORY)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this NullRotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this NullRotationAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NULL_ANIMATION)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this NullRotationAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullRotationAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "NullRotationAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "NullRotationAnimationFactory" "org.allbinary.animation")

