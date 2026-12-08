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

(defclass NullSpecialAnimationFactory (JObject)
  ())

(JR.registerInterfaces (quote NullSpecialAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defvar NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY :jnone)
(defun NullSpecialAnimationFactory.jstatic_NULL_SPECIAL_ANIMATION_FACTORY ()
  (when (eq NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY :jnone) (setq NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY nil) (setq NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY (NullSpecialAnimationFactory.jnew_0)))
  NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY)
(defun NullSpecialAnimationFactory.jset_NULL_SPECIAL_ANIMATION_FACTORY (value) (setq NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY value))
(gv-define-simple-setter NullSpecialAnimationFactory.jstatic_NULL_SPECIAL_ANIMATION_FACTORY NullSpecialAnimationFactory.jset_NULL_SPECIAL_ANIMATION_FACTORY)

    
(defun NullSpecialAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'NullSpecialAnimationFactory)))
    (NullSpecialAnimationFactory.jinit_0 this)
    this))

(defun NullSpecialAnimationFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NullSpecialAnimationFactory.jm_getFactoryInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullSpecialAnimationFactory.jstatic_NULL_SPECIAL_ANIMATION_FACTORY)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this NullSpecialAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpecialAnimation.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this NullSpecialAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpecialAnimation.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this NullSpecialAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullSpecialAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "NullSpecialAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "NullSpecialAnimationFactory" "org.allbinary.animation")

